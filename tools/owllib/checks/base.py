"""What every check shares: the change it reads, and the outcome it returns.

A check reads a change as data: the commits between a base and a head, through
owllib.gitdata, and the pinned text mirror, through owllib.mirror. It never runs
anything the change brings. Its rules come from the repository the tools run from,
`root`: the schemas in tools/schemas/ and the pin in texts-pin.toml. In the trusted
verdict, `root` is a checkout of main, so a pull request cannot change the rules it
is checked by.
"""

from __future__ import annotations

from collections.abc import Callable, Sequence
from dataclasses import dataclass
from functools import cached_property
from pathlib import Path

from owllib import mirror, pin
from owllib.gitdata import Change, Commit, Repository, Tree

PASSED = "passed"
FAILED = "failed"
NOT_BUILT = "not built"


@dataclass(frozen=True)
class Outcome:
    """How one check went."""

    name: str
    status: str
    problems: tuple[str, ...] = ()
    notes: tuple[str, ...] = ()

    @property
    def passed(self) -> bool:
        """Say whether the check ran and found nothing wrong."""
        return self.status == PASSED


def counted(count: int, singular: str, plural: str) -> str:
    """Write a count with its noun in the right number: 1 commit, 2 commits."""
    return f"{count} {singular if count == 1 else plural}"


def outcome(name: str, problems: Sequence[str], notes: Sequence[str] = ()) -> Outcome:
    """Return a check's outcome: passed when there is no problem, failed otherwise."""
    return Outcome(name, FAILED if problems else PASSED, tuple(problems), tuple(notes))


class Context:
    """The change the checks read, and where their rules come from."""

    def __init__(  # noqa: PLR0913  (each is one thing a check may need)
        self,
        root: Path,
        repository: Repository,
        base: str,
        head: str,
        *,
        kind: str | None = None,
        snapshots: Sequence[str] = (),
        mirror_folder: Path | None = None,
        cache: Path | None = None,
        everything: bool = False,
        pinned: pin.Pin | None = None,
    ) -> None:
        """Check the commits from `base` (excluded) to `head` in `repository`.

        Args:
            root: the repository the tools run from, whose rules apply.
            repository: the repository that holds the commits.
            base: the commit the change starts from.
            head: the commit the change ends at.
            kind: the kind of pull request the change declares, if any.
            snapshots: mirror paths of snapshots named for the hash check.
            mirror_folder: read the mirror from this folder, not from the cache.
            cache: the cache that holds the pinned mirror.
            everything: check every file a check applies to, not only those changed.
            pinned: read the mirror at this pin, not at the one in root's
                texts-pin.toml.
        """
        self.root = root
        self.repository = repository
        self.base = base
        self.head = head
        self.kind = kind
        self.snapshots = tuple(snapshots)
        self.mirror_folder = mirror_folder
        self.cache = cache
        self.everything = everything
        self.pinned = pinned
        self._mirror: mirror.Mirror | None = None

    @cached_property
    def changes(self) -> list[Change]:
        """Every path the change adds, deletes or modifies."""
        return self.repository.changes(self.base, self.head)

    @cached_property
    def base_tree(self) -> Tree:
        """The files as they were before the change."""
        return self.repository.tree(self.base)

    @cached_property
    def head_tree(self) -> Tree:
        """The files as the change leaves them."""
        return self.repository.tree(self.head)

    @cached_property
    def commits(self) -> list[Commit]:
        """The change's commits, oldest first."""
        return self.repository.commits(self.base, self.head)

    def mirror(self) -> mirror.Mirror:
        """Return the text mirror at the pinned commit: `pinned`, or the pin in `root`.

        Raises:
            mirror.MirrorError: the pinned commit is not in the cache, or nothing is
                pinned.
            pin.PinError: the pin cannot be read.
        """
        if self._mirror is None:
            self._mirror = mirror.open_pinned(
                self.pinned or pin.read(self.root), folder=self.mirror_folder, cache=self.cache
            )
        return self._mirror


Check = Callable[[Context], Outcome]


@dataclass(frozen=True)
class Spec:
    """A check: its name, what it establishes, and the code that runs it."""

    name: str
    summary: str
    run: Check | None
    waits_for: str = ""
    """For a check that is not built yet: what it waits for."""
