"""Read the numbers a quote states, in digits or in words, for the number check.

An amount in a cell, such as a wage, an age or the share of the votes a decision
needs, must appear in a quote it rests on. This module lists the numbers a quote
states, each with the bound its words put on it, as in "more than half", and says
whether an amount is among them.

Digits are read with the signs the quote's language uses for decimals and
thousands, and words with that language's table, tools/numbers/<language>.toml,
whose format is contract numbers/1. The tables are read from beside this code,
never from the change under check, so a pull request cannot teach the check a
number. They change by proposal.

An amount is found when a quote states it. It is missing when every quote is in a
language with a table and none states it. It is unverified when a quote is in a
language with no table, where it may be written in words, or when only another
reading of ambiguous digits states it; a person reads it then.
"""

from __future__ import annotations

import functools
import re
import tomllib
import unicodedata
from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from fractions import Fraction
from pathlib import Path
from typing import cast

from owllib import jsonschema

TOOLS = Path(__file__).resolve().parents[1]
TABLES = TOOLS / "numbers"
SCHEMA = TOOLS / "schemas" / "numbers.schema.json"

AT_LEAST = "at-least"
MORE_THAN = "more-than"
AT_MOST = "at-most"
LESS_THAN = "less-than"
LOWER_BOUNDS = frozenset({AT_LEAST, MORE_THAN})
"""The bounds a cell's vote thresholds carry: the only ones the check compares."""
BOUND_WORDS = {
    AT_LEAST: "at least",
    MORE_THAN: "more than",
    AT_MOST: "at most",
    LESS_THAN: "less than",
}

FOUND = "found"
MISSING = "missing"
UNVERIFIED = "unverified"

BEFORE = "before"
AFTER = "after"
PLACES = {BEFORE: frozenset({BEFORE}), AFTER: frozenset({AFTER}), "either": {BEFORE, AFTER}}

# What a phrase of a table is.
CARDINAL = "cardinal"
HUNDRED = "hundred"
SCALE = "scale"
JOINER = "joiner"
ONE = "one"
FRACTION = "fraction"
PERCENT = "percent"
MAJORITY = "majority"
QUALIFIED = "qualified majority"
NO_MAJORITY = "no majority"
OF = "of"
FIXED = "fixed"
BOUND = "bound"
SKIP = "skip"
# What a run of text that no phrase covers is.
DIGITS = "digits"
SIGN = "sign"
OTHER = "other"

LANGUAGE_RE = re.compile(r"[a-z]{2,3}(?:-[A-Za-z0-9]{1,8})*")
TOKEN_RE = re.compile(
    r"(?P<digits>[0-9]+(?:[.,'\u2019 \u00a0\u202f\u2009][0-9]+)*(?:/[0-9]+)?)"
    r"|(?P<sign>%)"
    r"|(?P<word>[^\W\d_]+)"
)
# Spaces, hyphens and apostrophes join words into one phrase or one number; any
# other sign between two words keeps them apart.
SOFT_RE = re.compile(r"[\s\-\u2010\u2011'\u2019]*")
DIGIT_RUN_RE = re.compile(r"[0-9]+")
GROUP = 3
"""How many digits each group of thousands after the first has."""
HUNDREDTHS = 100
DECIMALS = 12
"""The most decimals a number is shown with before it is shown as a fraction."""


class NumbersError(ValueError):
    """A table that cannot be read, or a language tag that is not one."""


@dataclass(frozen=True)
class Token:
    """A word, a run of digits or the per cent sign, as a quote writes it."""

    kind: str
    """digits, sign or word."""
    text: str
    """A word in lower case; digits as written."""
    start: int
    end: int
    joined: bool
    """Whether only spaces, hyphens or apostrophes stand between it and the token before."""


def tokens(text: str) -> list[Token]:
    """Split text, in Unicode's composed form, into words, digits and per cent signs."""
    found: list[Token] = []
    previous = -1
    for match in TOKEN_RE.finditer(text):
        kind = match.lastgroup or ""
        joined = previous >= 0 and SOFT_RE.fullmatch(text, previous, match.start()) is not None
        word = match.group()
        found.append(
            Token(kind, word.casefold() if kind == "word" else word, *match.span(), joined)
        )
        previous = match.end()
    return found


def phrase_key(phrase: str) -> tuple[str, ...]:
    """Return the words of a table's phrase, as the reader matches them.

    Raises:
        NumbersError: the phrase is not in lower case and composed form, or signs
            other than spaces, hyphens and apostrophes stand in it.
    """
    if unicodedata.normalize("NFC", phrase).casefold() != phrase:
        raise NumbersError(f"'{phrase}' is not in lower case and composed form")
    found = tokens(phrase)
    if (
        not found
        or found[0].start != 0
        or found[-1].end != len(phrase)
        or not all(token.joined for token in found[1:])
    ):
        raise NumbersError(f"'{phrase}' holds signs other than spaces, hyphens and apostrophes")
    return tuple(token.text for token in found)


@dataclass(frozen=True)
class DigitStyle:
    """One way of writing numbers in digits."""

    decimal: str
    thousands: frozenset[str]

    def read(self, digits: str) -> Fraction | None:
        """Return the number the digits are, written this way, or None if they are not."""
        signs = [sign for sign in digits if not sign.isdigit()]
        whole, decimals = digits, ""
        if self.decimal in signs:
            if signs.count(self.decimal) > 1 or signs[-1] != self.decimal:
                return None
            whole, decimals = digits.rsplit(self.decimal, 1)
        groups = DIGIT_RUN_RE.findall(whole)
        grouping = {sign for sign in whole if not sign.isdigit()}
        if grouping and not (
            len(grouping) == 1
            and grouping <= self.thousands
            and len(groups[0]) <= GROUP
            and not groups[0].startswith("0")
            and all(len(group) == GROUP for group in groups[1:])
        ):
            return None
        value = Fraction(int("".join(groups)))
        if decimals:
            value += Fraction(int(decimals), 10 ** len(decimals))
        return value


def readings(digits: str, styles: Sequence[DigitStyle]) -> list[Fraction]:
    """Return every number the digits can be under the styles, the first style's first.

    A plain run of digits, or two runs with a slash, as in 2/3, reads the same in
    every language. Anything else needs a style that writes it.
    """
    if digits.isdigit():
        return [Fraction(int(digits))]
    if "/" in digits:
        numerator, denominator = digits.split("/")
        if numerator.isdigit() and int(denominator):
            return [Fraction(int(numerator), int(denominator))]
        return []
    found: list[Fraction] = []
    for style in styles:
        value = style.read(digits)
        if value is not None and value not in found:
            found.append(value)
    return found


@dataclass(frozen=True)
class Entry:
    """What one phrase of a table is."""

    kind: str
    value: int = 0
    """For a number word, a hundred or a scale, its value; for a fraction, its parts."""
    share: Fraction = Fraction(0)
    """For a phrase that states a number by itself, the number."""
    bound: str = ""
    places: frozenset[str] = frozenset()
    alone: bool = False
    """For a fraction, whether it states one part with no number before it."""


@dataclass(frozen=True)
class Table:
    """One language's table, ready to read quotes with."""

    language: str
    styles: tuple[DigitStyle, ...]
    phrases: Mapping[tuple[str, ...], Entry]
    longest: int
    """The most words in one phrase."""


class _Builder:
    """Collects a table's phrases, refusing one phrase with two meanings."""

    def __init__(self, name: str) -> None:
        self.name = name
        self.phrases: dict[tuple[str, ...], Entry] = {}
        self.fields: dict[tuple[str, ...], str] = {}

    def add(self, phrase: str, entry: Entry, where: str) -> None:
        try:
            words = phrase_key(phrase)
        except NumbersError as error:
            raise NumbersError(f"{self.name}: {where}: {error}") from error
        if words in self.phrases:
            raise NumbersError(
                f"{self.name}: '{phrase}' is in both {self.fields[words]} and {where}"
            )
        self.phrases[words] = entry
        self.fields[words] = where

    def add_all(self, phrases: object, kind: str, where: str) -> None:
        for phrase in cast("list[str]", phrases):
            self.add(phrase, Entry(kind), where)

    def add_values(self, values: object, kind: str, where: str) -> None:
        for phrase, value in cast("dict[str, int]", values).items():
            self.add(phrase, Entry(kind, value=value), where)


@functools.cache
def _validator() -> jsonschema.Validator:
    return jsonschema.Validator(jsonschema.load(SCHEMA))


def read(path: Path) -> Table:
    """Read and check one table file.

    Raises:
        NumbersError: the file breaks contract numbers/1, is not named after its
            language, or gives one phrase two meanings.
    """
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise NumbersError(f"{path.name}: {error}") from error
    errors = _validator().errors(data)
    if errors:
        raise NumbersError(f"{path.name}: {'; '.join(errors)}")
    if f"{data['language']}.toml" != path.name:
        raise NumbersError(f"{path.name}: the file is not named after its language")
    builder = _Builder(path.name)
    _add_cardinals(builder, cast("dict[str, object]", data["cardinals"]))
    _add_fractions(builder, cast("dict[str, object]", data["fractions"]))
    _add_majority(builder, cast("dict[str, object]", data["majority"]))
    _add_phrases(builder, data["phrases"])
    _add_bounds(builder, cast("dict[str, object]", data["bounds"]))
    styles = tuple(
        DigitStyle(cast("str", style["decimal"]), frozenset(cast("list[str]", style["thousands"])))
        for style in cast("list[dict[str, object]]", data["digits"])
    )
    if any(style.decimal in style.thousands for style in styles):
        raise NumbersError(f"{path.name}: a style groups thousands with its decimal sign")
    longest = max((len(words) for words in builder.phrases), default=0)
    return Table(str(data["language"]), styles, builder.phrases, longest)


def _add_cardinals(builder: _Builder, cardinals: Mapping[str, object]) -> None:
    builder.add_values(cardinals["words"], CARDINAL, "cardinals.words")
    builder.add_values(cardinals["hundreds"], HUNDRED, "cardinals.hundreds")
    builder.add_values(cardinals["scales"], SCALE, "cardinals.scales")
    builder.add_all(cardinals["joiners"], JOINER, "cardinals.joiners")
    builder.add_all(cardinals["ones"], ONE, "cardinals.ones")


def _add_fractions(builder: _Builder, fractions: Mapping[str, object]) -> None:
    words = cast("dict[str, int]", fractions["words"])
    alone = {phrase_key(phrase) for phrase in cast("list[str]", fractions["alone"])}
    unknown = alone - {phrase_key(phrase) for phrase in words}
    if unknown:
        listed = ", ".join(sorted(" ".join(phrase) for phrase in unknown))
        raise NumbersError(f"{builder.name}: fractions.alone lists {listed}, not in words")
    for phrase, parts in words.items():
        entry = Entry(FRACTION, value=parts, alone=phrase_key(phrase) in alone)
        builder.add(phrase, entry, "fractions.words")
    builder.add_all(fractions["percent"], PERCENT, "fractions.percent")


def _add_phrases(builder: _Builder, phrases: object) -> None:
    for phrase in cast("list[dict[str, object]]", phrases):
        share = Fraction(cast("int", phrase["num"]), cast("int", phrase["den"]))
        entry = Entry(FIXED, share=share, bound=cast("str", phrase["bound"]))
        builder.add(cast("str", phrase["words"]), entry, "phrases")


def _add_bounds(builder: _Builder, bounds: Mapping[str, object]) -> None:
    for phrase in cast("list[dict[str, str]]", bounds["phrases"]):
        entry = Entry(BOUND, bound=phrase["bound"], places=frozenset(PLACES[phrase["place"]]))
        builder.add(phrase["words"], entry, "bounds.phrases")
    builder.add_all(bounds["skip"], SKIP, "bounds.skip")


def _add_majority(builder: _Builder, majority: Mapping[str, object]) -> None:
    builder.add_all(majority["words"], MAJORITY, "majority.words")
    builder.add_all(majority["qualified"], QUALIFIED, "majority.qualified")
    builder.add_all(majority["of"], OF, "majority.of")
    builder.add_all(majority["none"], NO_MAJORITY, "majority.none")


@functools.cache
def _read_cached(path: Path) -> Table:
    return read(path)


def table_for(language: str) -> Table | None:
    """Return the table for a language tag, trying it cut at each hyphen: es-MX, then es.

    Raises:
        NumbersError: the tag is not a language tag, or its table cannot be read.
    """
    if not LANGUAGE_RE.fullmatch(language):
        raise NumbersError(f"'{language}' is not a language tag")
    parts = language.split("-")
    while parts:
        path = TABLES / f"{'-'.join(parts)}.toml"
        if path.is_file():
            return _read_cached(path)
        parts.pop()
    return None


@dataclass(frozen=True)
class Mention:
    """A number a quote states."""

    value: Fraction
    bound: str
    """at-least, more-than, at-most or less-than; empty when the words put none."""
    text: str
    """The words or digits that state it, as the quote writes them."""
    others: tuple[Fraction, ...] = ()
    """What its digits would be if written in the language's other ways."""


@dataclass(frozen=True)
class _Item:
    """A phrase of the table, or a token that no phrase covers."""

    kind: str
    entry: Entry
    start: int
    end: int
    joined: bool
    readings: tuple[Fraction, ...] = ()


@dataclass
class _Draft:
    """A number found while reading, with the items it spans."""

    value: Fraction
    others: tuple[Fraction, ...]
    first: int
    last: int
    """The index after its last item."""
    bound: str = ""
    fallback: str = ""
    """The bound it has when no words next to it put one: at least, for a share of a majority."""
    fraction: bool = False
    """Whether words or signs made it a share: two thirds, 2/3, 60 %."""

    @property
    def share(self) -> bool:
        """Say whether it is a share of a whole, which a majority can be of."""
        return 0 < self.value <= 1 and (self.fraction or self.value < 1)


@dataclass
class _Count:
    """A whole number being read from words: groups below a thousand, and scales."""

    total: int = 0
    group: int = 0
    last: int = 0
    multiplied: bool = False
    largest: int = 0
    taken: bool = False

    @property
    def value(self) -> int:
        """The number read so far."""
        return self.total + self.group

    def take(self, item: _Item, following: _Item | None) -> bool:
        """Add an item to the number, or say that it does not continue it."""
        kind, value = item.kind, item.entry.value
        if kind == CARDINAL:
            taken = self._add(value)
        elif kind == ONE:
            taken = not self.taken and following is not None and following.kind in {HUNDRED, SCALE}
            if taken:
                self.group = self.last = 1
        elif kind == HUNDRED:
            taken = self._multiply(value)
        elif kind == SCALE:
            taken = self._scale(value)
        else:
            taken = False
        self.taken = self.taken or taken
        return taken

    def _add(self, value: int) -> bool:
        # Words add up when each is smaller than a multiple of ten before it:
        # treinta y cinco, quatre-vingt-dix, one hundred and five.
        if self.last and not (self.last % 10 == 0 and value < self.last):
            return False
        self.group += value
        self.last = value
        return True

    def _multiply(self, hundred: int) -> bool:
        if self.multiplied or self.group >= hundred:
            return False
        self.group = (self.group or 1) * hundred
        self.last = self.group
        self.multiplied = True
        return True

    def _scale(self, scale: int) -> bool:
        if scale == self.largest:
            return False
        if scale > self.largest:
            # Everything so far is a count of this scale: mil millones.
            self.total = (self.total + (self.group or (0 if self.total else 1))) * scale
        else:
            self.total += (self.group or 1) * scale
        self.largest = max(self.largest, scale)
        self.group = self.last = 0
        self.multiplied = False
        return True


class _Reader:
    """Reads the numbers in one quote with one table."""

    def __init__(self, text: str, table: Table | None) -> None:
        self.text = text
        self.table = table
        self.items = self._scan(tokens(text))
        self.size = len(self.items)

    def _scan(self, found: Sequence[Token]) -> list[_Item]:
        items: list[_Item] = []
        index = 0
        while index < len(found):
            token = found[index]
            size, entry = self._longest(found, index)
            if entry is not None:
                end = found[index + size - 1].end
                items.append(_Item(entry.kind, entry, token.start, end, token.joined))
                index += size
                continue
            if token.kind == DIGITS:
                items.extend(self._digits(token))
            else:
                kind = SIGN if token.kind == SIGN else OTHER
                items.append(_Item(kind, Entry(kind), token.start, token.end, token.joined))
            index += 1
        return items

    def _longest(self, found: Sequence[Token], index: int) -> tuple[int, Entry | None]:
        if self.table is None:
            return 0, None
        for size in range(min(self.table.longest, len(found) - index), 0, -1):
            run = found[index : index + size]
            if all(token.joined for token in run[1:]):
                entry = self.table.phrases.get(tuple(token.text for token in run))
                if entry is not None:
                    return size, entry
        return 0, None

    def _digits(self, token: Token) -> list[_Item]:
        styles = self.table.styles if self.table else ()
        values = readings(token.text, styles)
        if values:
            entry = Entry(DIGITS)
            return [_Item(DIGITS, entry, token.start, token.end, token.joined, tuple(values))]
        # No way of writing digits fits, so each run of digits is a number of its own.
        items: list[_Item] = []
        for run in DIGIT_RUN_RE.finditer(token.text):
            start = token.start + run.start()
            joined = token.joined if run.start() == 0 else False
            value = (Fraction(int(run.group())),)
            items.append(
                _Item(DIGITS, Entry(DIGITS), start, start + len(run.group()), joined, value)
            )
        return items

    def mentions(self) -> list[Mention]:
        """Return every number the quote states, in the order it states them."""
        drafts: list[_Draft] = []
        index = 0
        while index < self.size:
            draft = self._at(index)
            if draft is None:
                index += 1
                continue
            drafts.append(draft)
            index = draft.last
        return [self._mention(draft) for draft in drafts]

    def _mention(self, draft: _Draft) -> Mention:
        bound = (
            draft.bound
            or self._bound_before(draft.first)
            or self._bound_after(draft.last)
            or draft.fallback
        )
        text = self.text[self.items[draft.first].start : self.items[draft.last - 1].end]
        return Mention(draft.value, bound, text, draft.others)

    def _next(self, index: int) -> _Item | None:
        """Return the item at index when it is joined to the one before it."""
        if index < self.size and self.items[index].joined:
            return self.items[index]
        return None

    def _at(self, index: int) -> _Draft | None:
        item = self.items[index]
        if item.kind == FIXED:
            return _Draft(item.entry.share, (), index, index + 1, bound=item.entry.bound)
        if item.kind in {MAJORITY, QUALIFIED}:
            return self._majority(index)
        following = self._next(index + 1)
        if item.kind == ONE and following is not None and following.kind == FRACTION:
            share = Fraction(1, following.entry.value)
            return self._with_majority(_Draft(share, (), index, index + 2, fraction=True))
        if item.kind == FRACTION and item.entry.alone:
            share = Fraction(1, item.entry.value)
            return self._with_majority(_Draft(share, (), index, index + 1, fraction=True))
        quantity = self._quantity(index)
        if quantity is None:
            return None
        return self._with_majority(self._shaped(quantity))

    def _quantity(self, index: int) -> _Draft | None:
        item = self.items[index]
        if item.kind == DIGITS:
            value, others = item.readings[0], item.readings[1:]
            scale = self._next(index + 1)
            if scale is not None and scale.kind == SCALE:
                factor = scale.entry.value
                return _Draft(value * factor, tuple(o * factor for o in others), index, index + 2)
            return _Draft(value, others, index, index + 1)
        count = _Count()
        position = end = index
        while position < self.size:
            current = self.items[position]
            if position > index and not current.joined:
                break
            if current.kind == JOINER and count.taken:
                following = self._next(position + 1)
                if following is None or following.kind not in {CARDINAL, HUNDRED}:
                    break
                position += 1
                continue
            if not count.take(current, self._next(position + 1)):
                break
            position += 1
            end = position
        if end == index:
            return None
        return _Draft(Fraction(count.value), (), index, end)

    def _shaped(self, draft: _Draft) -> _Draft:
        """Read a fraction word or a per cent after a number: two thirds, 50 %."""
        following = self._next(draft.last)
        if following is None:
            return draft
        if following.kind == FRACTION and draft.value.denominator == 1 and draft.value > 0:
            parts = following.entry.value
            others = tuple(other / parts for other in draft.others)
            return _Draft(draft.value / parts, others, draft.first, draft.last + 1, fraction=True)
        if following.kind in {PERCENT, SIGN}:
            others = tuple(other / HUNDREDTHS for other in draft.others)
            value = draft.value / HUNDREDTHS
            return _Draft(value, others, draft.first, draft.last + 1, fraction=True)
        return draft

    def _with_majority(self, draft: _Draft) -> _Draft:
        """Read a majority after a share, which makes it at least that share."""
        following = self._next(draft.last)
        if following is not None and following.kind in {MAJORITY, QUALIFIED} and draft.share:
            draft.fallback = AT_LEAST
            draft.last += 1
        return draft

    def _majority(self, index: int) -> _Draft | None:
        """Read a majority: of a share after it, or more than half on its own."""
        joint = self._next(index + 1)
        if joint is not None and joint.kind == OF:
            position, inner = index + 2, ""
            while (
                position < self.size
                and self.items[position].joined
                and self.items[position].kind in {SKIP, BOUND}
            ):
                bound = self.items[position].entry.bound
                if not inner and bound in LOWER_BOUNDS:
                    inner = bound
                position += 1
            if self._next(position) is not None:
                share = self._at(position)
                if share is not None and share.share:
                    share.first = index
                    share.bound = share.bound or inner or AT_LEAST
                    return share
        if self.items[index].kind == MAJORITY:
            return _Draft(Fraction(1, 2), (), index, index + 1, bound=MORE_THAN)
        return None

    def _bound_before(self, first: int) -> str:
        position = first - 1
        while position >= 0 and self.items[position].kind == SKIP:
            if not self.items[position + 1].joined:
                return ""
            position -= 1
        if position < 0 or not self.items[position + 1].joined:
            return ""
        item = self.items[position]
        return item.entry.bound if item.kind == BOUND and BEFORE in item.entry.places else ""

    def _bound_after(self, last: int) -> str:
        item = self._next(last)
        if item is not None and item.kind == BOUND and AFTER in item.entry.places:
            return item.entry.bound
        return ""


def mentions(text: str, table: Table | None) -> list[Mention]:
    """Return every number a quote states, read with a language's table.

    Without a table, only plain runs of digits and shares written n/d or with % are
    read, since the signs for decimals and thousands are not known.
    """
    return _Reader(unicodedata.normalize("NFC", text), table).mentions()


@dataclass(frozen=True)
class Quote:
    """A quote, and the language its text is in."""

    language: str
    text: str


@dataclass(frozen=True)
class Finding:
    """Whether the quotes state an amount: found, missing or unverified, and why."""

    status: str
    reason: str


def fits(wanted: str, stated: str) -> bool:
    """Say whether a quote's bound fits a cell's.

    The check compares only the bounds of vote thresholds, at least and more than.
    Words that put no bound fit any, and so do an upper bound's, which the check
    reads only so that "more than" in "no more than" is not taken for a bound.
    """
    return not wanted or not stated or stated not in LOWER_BOUNDS or stated == wanted


def show(value: Fraction) -> str:
    """Write a number as a person reads it: 500 and 12.5, and a share below one as 2/3."""
    if value.denominator == 1:
        return str(value.numerator)
    if abs(value) < 1:
        return f"{value.numerator}/{value.denominator}"
    for places in range(1, DECIMALS + 1):
        scaled = value * 10**places
        if scaled.denominator == 1:
            digits = str(abs(scaled.numerator)).rjust(places + 1, "0")
            sign = "-" if value < 0 else ""
            return f"{sign}{digits[:-places]}.{digits[-places:]}"
    return f"{value.numerator}/{value.denominator}"


def described(value: Fraction, bound: str) -> str:
    """Write a number with its bound: more than 1/2."""
    return f"{BOUND_WORDS[bound]} {show(value)}" if bound else show(value)


def find(value: Fraction, bound: str, quotes: Sequence[Quote]) -> Finding:
    """Say whether any of the quotes states a number, with a bound that fits.

    Args:
        value: the number, such as Fraction(25, 2) for 12.50.
        bound: the cell's bound on it: at-least or more-than for a vote threshold,
            or empty.
        quotes: the quotes the number rests on.

    Raises:
        NumbersError: a quote's language tag is not one, or its table cannot be read.
    """
    unsure: list[str] = []
    near: list[Mention] = []
    stated: list[Mention] = []
    for quote in quotes:
        table = table_for(quote.language)
        found = mentions(quote.text, table)
        for mention in found:
            if mention.value == value and fits(bound, mention.bound):
                return Finding(FOUND, f"the {quote.language} quote states {mention.text!r}")
            if value in mention.others and fits(bound, mention.bound):
                unsure.append(
                    f"the {quote.language} quote states it only if {mention.text!r} "
                    "is read with the signs for decimals and thousands the other way"
                )
            elif mention.value == value:
                near.append(mention)
        if table is None:
            unsure.append(
                f"no table of number words exists for {quote.language}, "
                "so the quote may state it in words"
            )
        stated.extend(found)
    wanted = described(value, bound)
    if unsure:
        return Finding(UNVERIFIED, f"{wanted}: {'; '.join(unsure)}")
    if near:
        return Finding(MISSING, f"the quote says {described(value, near[0].bound)}, not {wanted}")
    if not stated:
        return Finding(MISSING, f"no quote states {wanted}, nor any number")
    numbers = ", ".join(
        dict.fromkeys(described(mention.value, mention.bound) for mention in stated)
    )
    return Finding(MISSING, f"no quote states {wanted}; they state {numbers}")
