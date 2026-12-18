"""The hash check: a move of the pin keeps the mirror, the mirror matches the pin, snapshots match.

First, a change that moves the pin, from the base's texts-pin.toml to the head's,
must keep the repository, name a commit of the mirror's main branch that descends
from the old one, and find the mirror only grown, but for a takedown that its list
records (owllib.pinmove). The checks must read the mirror at the head's pin, and from
the mirror's commits, not from a folder. Main's history and the commits the move
needs are in the cache when the job that runs the check fetched them, with
environment.fetch_move. A move that fails is said alone.

owl check hash names snapshots by their path in the text mirror, such as
ZZ/wage-act/3@2026-01-01.en.md. Then the mirror itself is checked against the pin:
its manifest.json must hash to the pin's manifest_sha256. Then each snapshot named
must be listed in that manifest, and the file read from the mirror must hash to its
entry's file_sha256 and its text to text_sha256, its front matter must give the
entry's fields, and its text must be in the stored form of its normalisation
version. A snapshot whose text was taken down must hold no text, and its front
matter still gives the hash of the text it held. A marker, whose status is
not-held, must hold no text either, and its hash is that of no bytes.

With no snapshot named, only the move and the manifest are checked. The snapshots a
cell cites will be named for it once each cell's citations are exported as data.
"""

from __future__ import annotations

from owllib import mirror, pin, pinmove
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.mirror import MirrorError, entry_problems

NAME = "hash"


def snapshot_problems(context: Context, path: str) -> list[str]:
    """Say how one snapshot differs from what the pinned mirror lists."""
    reader = context.mirror()
    try:
        entry = reader.snapshot_entry(path)
    except MirrorError as error:
        return [str(error)]
    if entry is None:
        return ["not in the pinned mirror's manifest"]
    data = reader.source.read(path)
    if data is None:
        return [f"listed in the manifest, but missing from {reader.source.describe()}"]
    return entry_problems(entry, data)


def move_problems(context: Context) -> tuple[list[str], list[str]]:
    """Check the move of the pin that the change makes, if it makes one: problems and notes.

    In this order: what the two pins say, that the mirror is read from its commits,
    the new pin's place in main's history, that the checks read the mirror at the new
    pin, and that the mirror only grew. A pin off main's history is said to be so, even
    where the job that fetched the move did not fetch that commit and the checks read
    the mirror at main's pin instead.

    Raises:
        MirrorError: what the move needs cannot be read from the cache.
        PinError: a texts-pin.toml cannot be read.
    """
    move = pinmove.read_move(context.base_tree, context.head_tree)
    if move is None:
        return [], []
    if problems := pinmove.pin_problems(move):
        return problems, []
    if context.mirror_folder is not None:
        return [
            "a move of the pin is checked against the mirror's commits, and a folder holds none"
        ], []
    cache = context.cache or mirror.cache_home()
    if problems := pinmove.history_problems(move, mirror.history_repository(cache, move.new.repo)):
        return problems, []
    read = context.pinned or pin.read(context.root)
    if (read.repo, read.commit, read.manifest_sha256) != (
        move.new.repo,
        move.new.commit,
        move.new.manifest_sha256,
    ):
        return [
            f"the change moves the pin to {move.new.commit}, but the checks read the mirror at "
            f"{read.commit}: they read it at the head's pin"
        ], []
    problems = pinmove.growth(move, cache, context.mirror())
    note = f"the pin moves {move.shown}, along the mirror's main, which only grew between them"
    return problems, [] if problems else [note]


def check(context: Context) -> Outcome:
    """Check the move of the pin, the pinned mirror's manifest, then every snapshot named.

    A move that fails is said alone, before the mirror is read: the checks may then
    read it at another pin than the head's, or not at all.
    """
    problems, notes = move_problems(context)
    if problems:
        return outcome(NAME, problems)
    context.mirror().manifest()
    problems += [
        f"{path}: {problem}"
        for path in context.snapshots
        for problem in snapshot_problems(context, path)
    ]
    count = len(context.snapshots)
    notes += (
        [f"{counted(count, 'snapshot matches', 'snapshots match')} the pinned mirror's manifest"]
        if count
        else ["no snapshot named; the mirror's manifest matches the pin"]
    )
    return outcome(NAME, problems, [] if problems else notes)
