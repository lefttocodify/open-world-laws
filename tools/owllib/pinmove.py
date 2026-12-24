"""A move of the text mirror's pin: the mirror may only have grown.

texts-pin.toml names the commit of the text mirror that every check reads. A change
that touches it moves the pin from the base's commit to the head's, and the move
must keep all that a cell, a review or a registry entry could read at the old one:

- the repository is the old pin's, so the mirror is only fetched from it, and both
  pins name a commit;
- the new commit is on the mirror's main branch, and the old commit is the new one
  or an ancestor of it, both read in main's whole history. A commit that only a fork
  of the mirror holds can be fetched through the mirror's address by its id, so the
  manifest's hash alone does not show that a commit is the mirror's. So main's
  history is fetched first, and the new commit only once it is seen there;
- every entry that the manifest lists at the old commit, of a snapshot, a norm, a
  capture, a cut or a note, is listed at the new one, once, in the same file of
  entries, with every field as it was. That is where a reader looks for it, so each
  reads there what it read before. The list of takedowns only grows. A snapshot's
  entry gives the hash of its file, which whoever reads the file checks, as the quote
  check does for every citation at the new pin.

Two changes are allowed. One is a takedown that the new commit's takedowns.json adds. The
snapshot's file keeps its front matter byte for byte and loses its text; its entry
changes in the hash of that file and in the day, which is the one the list gives; and
the notes of its provision may lose their words, and nothing else. A takedown that
the list adds for a snapshot the old commit held, and that was not carried out so,
fails as well.

The other is a wording that takes the place of a marker. A marker holds no text and no
cell can quote it, so the wording breaks no citation. The old entry says not-held, with
the hash of no bytes, and the new one gives a wording of the same path, jurisdiction,
provision, version and language, whose file matches it.

The rule is the one the mirror's own append-only check applies to each of its commits
(its README, "Only added, never changed"), applied here from the old commit to the new
one, to the entries a reader of the mirror reads. So a version of the mirror's contract
that adds a field to the entries it already holds fails here too, until the pull
request that teaches the reader that version teaches this module what it adds.

A move that breaks a rule fails, and nothing builds the package whole in its place.
A takedown passes here and fails the quote check of every cell that cites the text,
so the commit that moves the pin amends those cells: each commit of a pull request
is checked on its own.

Both pins are read as data, from the commits' texts-pin.toml through owllib.pin,
whose commit is a full hexadecimal id and nothing else.
"""

from __future__ import annotations

from collections.abc import Iterable, Iterator, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import mirror, pin
from owllib.gitdata import Tree
from owllib.mirror import Listed, Mirror

Entry = Mapping[str, object]
SNAPSHOTS = "snapshots"
NOTES = "notes"
# Each kind of entry: the fields that name one within its file, as the mirror's contract
# says that no two share them, and how a problem names it, from its jurisdiction and them.
KINDS: Mapping[str, tuple[tuple[str, ...], str]] = {
    SNAPSHOTS: (("path",), "{1}"),
    "norms": (("norm", "fetched_at"), "norm entry {1} of {0}, fetched {2}"),
    "captures": (("raw_sha256", "capture_url"), "capture entry {2} of raw copy {1} of {0}"),
    "cuts": (("norm", "raw_sha256", "cut_at"), "cut entry of {1} of {0}, raw copy {2}, cut at {3}"),
    NOTES: (("path", "read_at"), "note entry of {1}, read at {2}"),
}
SHOWN = 20
"""How many problems a move gives before a count: a commit that shares nothing with the old one
would give one for each of its entries."""


@dataclass(frozen=True)
class Move:
    """A change of texts-pin.toml: the pin at the base, and the pin at the head."""

    old: pin.Pin
    new: pin.Pin

    @property
    def shown(self) -> str:
        """Say where the pin moves, as a person reads it."""
        return f"from {self.old.commit[:12]} to {self.new.commit[:12]} of {self.new.repo}"


def parse(data: bytes) -> pin.Pin:
    """Read a pin from the bytes of a texts-pin.toml, as data.

    Raises:
        PinError: the bytes are not a texts-pin/1 document in UTF-8.
    """
    try:
        text = data.decode("utf-8")
    except UnicodeDecodeError as error:
        raise pin.PinError(f"{pin.PIN_FILE} is not UTF-8") from error
    return pin.parse(text)


def read_move(base: Tree, head: Tree) -> Move | None:
    """Return the move of the pin from one tree to another; None when the file is the same.

    Raises:
        PinError: a file cannot be read as texts-pin/1, or only one of the trees holds
            one, so that there is no move to check.
    """
    before, after = base.read(pin.PIN_FILE), head.read(pin.PIN_FILE)
    if before == after:
        return None
    if before is None:
        raise pin.PinError(
            f"the change starts from a commit with no {pin.PIN_FILE}, so there is no old pin "
            "to check the new one against"
        )
    if after is None:
        raise pin.PinError(f"the change removes {pin.PIN_FILE}")
    return Move(parse(before), parse(after))


def pin_problems(move: Move) -> list[str]:
    """Check what the two pins say themselves: the repository, and that each names a commit."""
    if move.new.repo != move.old.repo:
        return [
            f"the pin names the repository {move.new.repo}, not {move.old.repo}: a move keeps "
            "the mirror's repository"
        ]
    if not (move.old.is_set and move.new.is_set):
        return [
            f"{pin.PIN_FILE} names no mirror commit before the change or after it: a move goes "
            "from one commit to another"
        ]
    return []


def history_problems(move: Move, git_dir: Path) -> list[str]:
    """Check the move against the mirror's main branch, as fetch_main fetched it into `git_dir`.

    Raises:
        MirrorError: main was not fetched there, or git cannot read it.
    """
    if not mirror.on_main(git_dir, move.new.commit):
        return [
            f"the new pin's commit {move.new.commit} is not on the main branch of "
            f"{move.new.repo}: a pin names a commit of the mirror's main"
        ]
    if not (
        mirror.has_commit(git_dir, move.old.commit)
        and mirror.is_ancestor(git_dir, move.old.commit, move.new.commit)
    ):
        return [
            f"the new pin's commit {move.new.commit} does not descend from the old one, "
            f"{move.old.commit}: a pin only moves forward along the mirror's main"
        ]
    return []


def named(entries: Iterable[Listed], key: Sequence[str]) -> dict[tuple[str, ...], list[Entry]]:
    """Group entries by where a reader looks for each, and by the fields that name it.

    A reader finds an entry in a file of entries of its jurisdiction's part. Where a
    pin lists one more than once, its group holds each.
    """
    found: dict[tuple[str, ...], list[Entry]] = {}
    for entry in entries:
        name = (entry.jurisdiction, entry.file, *(str(entry.value.get(field)) for field in key))
        found.setdefault(name, []).append(entry.value)
    return found


@dataclass(frozen=True)
class Compared:
    """An entry of the old pin: how a problem names it, its file, and its listings at each pin."""

    label: str
    file: str
    held: list[Entry]
    found: list[Entry]
    """Each listing of the entry at the new pin, in the same file: none where it is gone."""


def compared(old: Mirror, new: Mirror, kind: str) -> Iterator[Compared]:
    """Yield each entry of one kind at the old pin, with its listings at the new one.

    Raises:
        MirrorError: a file of entries cannot be read, at either pin.
    """
    key, label = KINDS[kind]
    later = named(new.every_entry(kind), key)
    for name, held in named(old.every_entry(kind), key).items():
        jurisdiction, file, *fields = name
        yield Compared(label.format(jurisdiction, *fields), file, held, later.get(name, []))


def times(count: int) -> str:
    """Write how often: once, 2 times."""
    return "once" if count == 1 else f"{count} times"


def joined(names: Sequence[str]) -> str:
    """Write names in quotes, as a person reads a list: 'a', 'b' and 'c'."""
    quoted = [f"'{name}'" for name in names]
    return " and ".join([", ".join(quoted[:-1]), quoted[-1]] if len(quoted) > 1 else quoted)


def fault(entry: Compared) -> str:
    """Say how the new pin fails to list an entry as the old pin does, given that it fails to."""
    held, found = entry.held, entry.found
    if not found:
        return f"{entry.label}: the old pin lists it in {entry.file}, and the new one does not"
    if len(found) != len(held):
        return (
            f"{entry.label}: the old pin lists it {times(len(held))} in {entry.file}, the new "
            f"one {times(len(found))}"
        )
    changed = sorted(
        {
            field
            for before, after in zip(held, found, strict=True)
            for field in before.keys() | after.keys()
            if field not in before or field not in after or before[field] != after[field]
        }
    )
    return f"{entry.label}: the new pin changes {joined(changed)}, and no takedown allows that"


def taken_down(old: Mirror, new: Mirror, path: str, day: str) -> bool:
    """Say whether the new pin holds a snapshot of the old one as a takedown on `day` leaves it.

    The old file holds a text, which the new one has cut out, with the front matter
    kept byte for byte; each file matches its entry; and the entry changes in the hash
    of its file and in the day, and in nothing else.

    Raises:
        MirrorError: an entry or a file cannot be read.
    """
    entry, later = old.snapshot_entry(path), new.snapshot_entry(path)
    before, after = old.source.read(path), new.source.read(path)
    if entry is None or later is None or before is None or after is None:
        return False
    if later.fields != {**entry.fields, "file_sha256": later.file_sha256, "taken_down": day}:
        return False
    if mirror.entry_problems(entry, before) or mirror.entry_problems(later, after):
        return False
    text = mirror.split(before).text
    return bool(text) and after == before[: len(before) - len(text)]


def filled(old: Mirror, new: Mirror, path: str) -> bool:
    """Say whether the new pin holds a wording where the old one holds a marker.

    Both are of one path, jurisdiction, provision, version and language, and each file
    matches its entry, so the marker holds no text and its hash is that of no bytes.

    Raises:
        MirrorError: an entry or a file cannot be read.
    """
    entry, later = old.snapshot_entry(path), new.snapshot_entry(path)
    if entry is None or later is None or not entry.marker or later.marker:
        return False
    if any(
        entry.fields.get(field) != later.fields.get(field)
        for field in ("path", "jurisdiction", "provision", "version", "language")
    ):
        return False
    before, after = old.source.read(path), new.source.read(path)
    if before is None or after is None:
        return False
    if entry.text_sha256 != mirror.sha256(b"") or mirror.entry_problems(entry, before):
        return False
    return bool(mirror.split(after).text) and not mirror.entry_problems(later, after)


def without_words(entry: Entry) -> Entry:
    """Return a note entry with the words of each of its notes set to null."""
    notes = entry[NOTES]
    assert isinstance(notes, list)  # noqa: S101  (the reader checked the entry's shape)
    return {**entry, NOTES: [{**note, "text": None} for note in notes]}


def growth_problems(old: Mirror, new: Mirror) -> list[str]:
    """Say how the mirror at the new pin fails to hold all that it held at the old one.

    Raises:
        MirrorError: either commit cannot be read.
    """
    before, after = old.takedowns(), new.takedowns()
    if after[: len(before)] != before:
        return [
            f"{mirror.TAKEDOWNS} changes or removes a takedown that the old pin records: "
            "takedowns are only added, at the end"
        ]
    recorded = {item.path: item.date for item in after[len(before) :]}
    problems: list[str] = []
    withdrawn: set[tuple[object, object]] = set()
    for entry in compared(old, new, SNAPSHOTS):
        path, held, found = entry.label, entry.held, entry.found
        if path not in recorded:
            if found != held and not (len(held) == len(found) == 1 and filled(old, new, path)):
                problems.append(fault(entry))
        elif len(held) == len(found) == 1 and taken_down(old, new, path, recorded[path]):
            withdrawn.add((held[0]["jurisdiction"], held[0]["provision"]))
        else:
            problems.append(
                f"{path}: {mirror.TAKEDOWNS} records its takedown, but the new pin does not "
                "hold the old file with its text cut out, its front matter kept byte for byte, "
                "and an entry that changes in its hash and in the day the list gives alone"
            )
    for kind in KINDS:
        if kind not in (SNAPSHOTS, NOTES):
            problems += [
                fault(entry) for entry in compared(old, new, kind) if entry.found != entry.held
            ]
    for entry in compared(old, new, NOTES):
        held, found = entry.held, entry.found
        taken = (held[0]["jurisdiction"], held[0]["provision"]) in withdrawn
        if found != held and not (taken and found == [without_words(note) for note in held]):
            problems.append(fault(entry))
    return capped(problems)


def capped(problems: Sequence[str]) -> list[str]:
    """Return the first SHOWN problems, and a line with how many more there are."""
    more = len(problems) - SHOWN
    if more <= 0:
        return list(problems)
    return [*problems[:SHOWN], f"and {more} more {'entry' if more == 1 else 'entries'}"]


def growth(move: Move, cache: Path, new: Mirror) -> list[str]:
    """Say how the mirror at the new pin fails to hold all that it held at the old one.

    `new` is the mirror at the new pin, as the other checks read it. The old pin's
    commit is read from `cache`, where environment.fetch_move put it.

    Raises:
        MirrorError: the old pin's commit is not in the cache, or cannot be read.
    """
    return growth_problems(mirror.open_pinned(move.old, cache=cache), new)
