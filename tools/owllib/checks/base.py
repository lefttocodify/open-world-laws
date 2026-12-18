"""What every check shares: the change it reads, and the outcome it returns.

A check reads a change as data: the commits between a base and a head, through
owllib.gitdata, the pinned text mirror, through owllib.mirror, and what the lint
read in the change's Lean files, through owllib.lintreport. It never runs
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

from owllib import lintreport, mirror, pin
from owllib.gitdata import Change, Commit, Repository, Tree

PASSED = "passed"
FAILED = "failed"
FLAGGED = "flagged"
"""Nothing is wrong for certain, but a person must read what the check flags. A flag
never fails a check; it keeps the pull request out of automatic merge."""
NOT_BUILT = "not built"


@dataclass(frozen=True)
class Outcome:
    """How one check went."""

    name: str
    status: str
    problems: tuple[str, ...] = ()
    notes: tuple[str, ...] = ()
    flags: tuple[str, ...] = ()
    """What a person must read, such as a figure no quote is seen to state."""

    @property
    def passed(self) -> bool:
        """Say whether the check ran and found nothing wrong."""
        return self.status == PASSED


def counted(count: int, singular: str, plural: str) -> str:
    """Write a count with its noun in the right number: 1 commit, 2 commits."""
    return f"{count} {singular if count == 1 else plural}"


def outcome(
    name: str, problems: Sequence[str], notes: Sequence[str] = (), flags: Sequence[str] = ()
) -> Outcome:
    """Return a check's outcome: failed, flagged or passed.

    It fails when there is a problem, is flagged when there is only something for a
    person to read, and passes otherwise.
    """
    status = FAILED if problems else FLAGGED if flags else PASSED
    return Outcome(name, status, tuple(problems), tuple(notes), tuple(flags))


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
        lint_report: Path | None = None,
        lint_program: Sequence[str] = lintreport.LINT,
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
            lint_report: read what the lint found in the head from this file, as
                the verdict does with the report of its Lean job, instead of
                running the lint.
            lint_program: the lint to run, from `root`, when no report is given.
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
        self.lint_report = lint_report
        self.lint_program = tuple(lint_program)
        self._mirror: mirror.Mirror | None = None
        self._lint: lintreport.Report | None = None

    @cached_property
    def changes(self) -> list[Change]:
        """Every path the change adds, deletes or modifies."""
        return self.repository.changes(self.base, self.head)

    @cached_property
    def moves_pin(self) -> bool:
        """Say whether the change touches texts-pin.toml, and so moves the text mirror's pin.

        Then the quote, review and schema checks read every citation, review and
        registry entry at the new pin, not only those the change touches: a quote
        that the change leaves alone can fail there.
        """
        return any(change.path == pin.PIN_FILE for change in self.changes)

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

    def lint(self) -> lintreport.Report:
        """Return what the lint read in the head's Lean files, from the report or a run.

        Raises:
            lintreport.LintReportError: there is no valid report, and none could be made.
        """
        if self._lint is None:
            self._lint = (
                lintreport.load(self.lint_report)
                if self.lint_report is not None
                else lintreport.run(self.root, self.head_tree, self.lint_program)
            )
        return self._lint


Check = Callable[[Context], Outcome]


@dataclass(frozen=True)
class Spec:
    """A check: its name, what it establishes, and the code that runs it."""

    name: str
    summary: str
    run: Check | None
    waits_for: str = ""
    """For a check that is not built yet: what it waits for."""
