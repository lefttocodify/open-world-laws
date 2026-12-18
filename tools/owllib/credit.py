"""The credit job: record each merge on main in the ledger.

The publish stage builds main once and runs the export. Then its `ledger` job, in the
environment `trusted`, records in the ledger every pull request merged into main that the
ledger does not hold yet, in the order main merged them (tools/ci/jobs.py credit), and pushes
the branch with the App's token (owllib.ledgerpush). Its first run records everything merged
before the branch existed, so the ledger does not start empty. A run over merges that the
ledger holds writes nothing, since every entry names the commit that merged it.

What a merge brings depends on the kind the verdict labelled it with:

    cell                revision 1 of a new cell, with its author's credit
    refresh             a new revision, with its refresher's credit
    amendment           a new revision, with its fixer's credit and the correction that its
                        description gives under "Correction", or none where it says None
    review              on the revision the cell stands at, the credit of a cross-read's
                        reviewer, or of a dual-model reading's second model, which says
                        whether the reading raises the revision to L2
    source guide        an entry of its jurisdiction's file
    interaction record  an entry of its jurisdiction's file

Any other kind records nothing, and so does a merge with no kind label, such as the kit's
own: maintenance records nothing, even where it changes a cell.

The credit goes to the account that opened the pull request, by its numeric id, with the
agent and the model that its commits' Assisted-by or Co-Authored-By lines name most. The rest
is read as data, and nothing of it is run:

- main's history, with git's plumbing only: the merge's changes, which must fit its kind as
  the scope check reads them, and at the merge commit the cell's or the jurisdiction's id, a
  review's kind and the pinned mirror commit; and for a dual-model reading,
  .github/CODEOWNERS as main held it before the merge, never the pull request's own files;
- the files the export wrote for the commit the run reads, each checked against its contract
  before it is read: the snapshots each cell cites, whether it settles some answer, and the
  board;
- each cited snapshot's entry in the text mirror at the pin: its publisher, tier, fetch time
  and requester. The mirror's numeric id identifies the requester even if the login
  changes hands. For older snapshots the job takes the id from the export or, if
  neither gives one, looks up the login. A login that GitHub does not know leaves
  the snapshot with no requester, and the run names it.

The export reads each cell as it stands at the commit the run reads. Where a later merge
changed the cell's Local.lean or Encoding.lean, or those of a cell it needs, before a run
recorded the revision, the revision's sources and whether it settles some answer are read at
that later commit, which the revision names in `sources_commit`.

A merge that is not recorded is tried again by every run:

- a refresh, an amendment or a review of a cell that the ledger does not hold, such as the
  invented cells that came with the kit, and the merge of a cell that is no longer on main,
  are left out, and the run says so;
- a merge whose changes do not fit its kind, whose files cannot be read, or that does not fit
  the cell's history is an error. The run records the others, and the later merges of the same
  cell or jurisdiction wait behind it.

Before the merges, once the board was built from the ledger as the run finds it, the run
records the firsts that the board shows and the ledger does not hold yet.

A dual-model reading raises its revision to L2 when its account was a maintainer, named in
.github/CODEOWNERS on main before the reading merged, and its model differs from every
writer's (ledger.other_model). The account's login, as GitHub lists the account the credit
names by its numeric id, must be one that the file names; a login that no longer matches, or
none, fails closed. The run records the decision with the reading. After the firsts, and
before the merges, it also decides each reading already in the ledger that does not say
whether it raises its revision, by the same rule, with the file as main held it before that
reading merged, and works each level out again: one commit for every file it changes. A
reading whose merge is not among main's merges stays undecided, raising nothing, and the run
says so.

A review's credit names the review's folder under the cell's reviews/, by its number, which is
that of the issue that assigned it (ledger.REVIEW). After the readings, and before the merges,
the run gives that number to each review's entry already in the ledger that does not name it,
from the folder under the cell's reviews/ that the entry's merge changed: one commit for every
file it changes. Where the merge is not among main's merges, or changed no such folder or more
than one, or one not named by a number above zero, the entry stays without it, nothing is
guessed, and the run says which entry and why; so does a file whose numbers would break the
ledger's rules, which stays as it is. A second run changes nothing.
"""

from __future__ import annotations

import re
import tomllib
from collections import Counter
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass, field
from functools import cached_property
from pathlib import Path
from typing import Any

from owllib import exported, ids, ledger, ledgerjob, maintainers, pin
from owllib.checks import scope
from owllib.gitdata import EMPTY_TREE, Change, Commit, Repository, Tree
from owllib.ledger import Account, Cited, Credit, LedgerError, Merge, Record, Work
from owllib.mirror import REQUESTED_BY_ID, SnapshotKey
from owllib.submission import EMAIL_RE, TRAILER_RE, section
from owllib.verdict import KIND_LABELS

LABELS = {label: kind for kind, label in KIND_LABELS.items()}
CELL, REFRESH, AMENDMENT, REVIEW = "cell", "refresh", "amendment", "review"
# The kinds that make a revision: the change it is, and the role of its writer.
REVISIONS = {
    CELL: (ledger.NEW, "author"),
    REFRESH: ("refresh", "refresher"),
    AMENDMENT: ("amendment", "fixer"),
}
REVIEW_ROLES = {"cross-read": ledger.REVIEWER, "dual-model": ledger.SECOND_MODEL}
WORK = {"source-guide": ledger.SOURCE_GUIDE, "interaction": ledger.INTERACTION_RECORD}
RECORDED = frozenset({*REVISIONS, REVIEW, *WORK})
LEAN_FILES = ("Local.lean", "Encoding.lean")
REVIEW_FILE = "review.toml"
NEED_PREFIX = "cell:"
COMMIT_RE = re.compile(r"[0-9a-f]{40}")
COMMENT_RE = re.compile(r"<!--.*?-->", re.DOTALL)
NONE_RE = re.compile(r"None\b")
AGENT_RE = re.compile(r"(?P<agent>[^()]+?)[ \t]*\((?P<model>[^()]+)\)")
DECIDED = "ledger: say whether each dual-model reading raises its revision"
NUMBERED = "ledger: name the folder of each review recorded without it"
NUMBER_RE = re.compile(r"[1-9][0-9]*")


class CreditError(Exception):
    """Something that a merge or the run needs could not be read, or does not fit."""


@dataclass(frozen=True)
class Pull:
    """A pull request merged into main, as GitHub lists it."""

    number: int
    commit: str
    """The commit that merged it: the last commit of the merge on main."""
    merged_at: str
    account: Account
    """The account that opened it."""
    kind: str | None
    """The kind that its one kind label names, as the verdict labelled it, or None."""
    body: str


def _pull(item: Mapping[str, Any]) -> Pull:
    number, commit = item.get("number"), item.get("merge_commit_sha")
    merged_at, user = item.get("merged_at"), item.get("user") or {}
    account_id, login = user.get("id"), user.get("login")
    if not (
        isinstance(number, int)
        and isinstance(commit, str)
        and COMMIT_RE.fullmatch(commit)
        and isinstance(merged_at, str)
        and pin.TIME_RE.fullmatch(merged_at)
        and isinstance(account_id, int)
        and isinstance(login, str)
    ):
        raise CreditError(f"GitHub lists a merged pull request that cannot be read: #{number}")
    names = {label.get("name") for label in item.get("labels") or []}
    kinds = sorted(LABELS[name] for name in names if name in LABELS)
    body = item.get("body")
    return Pull(
        number,
        commit,
        merged_at,
        Account(account_id, login),
        kinds[0] if len(kinds) == 1 else None,
        body if isinstance(body, str) else "",
    )


def pulls(listed: Iterable[Mapping[str, Any]]) -> list[Pull]:
    """Return the merged pull requests among those that GitHub's REST API lists as closed.

    Raises:
        CreditError: one that merged lacks something the job needs, or gives it malformed.
    """
    return [_pull(item) for item in listed if item.get("merged_at") is not None]


@dataclass(frozen=True)
class Placed:
    """A pull request merged into main's history, after the merge before it."""

    pull: Pull
    base: str
    """Where main stood before the merge's own commits, or the empty tree for the first."""


def placed(merged: Sequence[Pull], history: Sequence[str]) -> list[Placed]:
    """Return the pull requests merged into main's history, in the order main merged them.

    `history` is main's first-parent history, oldest first, up to the commit the run reads.
    A merge's commits are those after the merge before it. A pull request merged after that
    commit, or not into that history, is left to a later run.
    """
    where = {commit: index for index, commit in enumerate(history)}
    ordered = sorted(
        (pull for pull in merged if pull.commit in where), key=lambda pull: where[pull.commit]
    )
    bases = [EMPTY_TREE, *(pull.commit for pull in ordered)]
    return [Placed(pull, base) for pull, base in zip(ordered, bases, strict=False)]


def history(repository: Repository, commit: str) -> list[str]:
    """Return main's first-parent history up to a commit, oldest first."""
    listed = repository.git("rev-list", "--first-parent", "--reverse", commit)
    return listed.decode("ascii").split()


@dataclass(frozen=True)
class Export:
    """The files the export wrote, each checked against its contract."""

    commit: str
    """The commit of main it read."""
    ledger_commit: str | None
    """The commit of the ledger branch it read, or None."""
    board: Mapping[str, Any]
    cells: Mapping[str, Mapping[str, Any]]
    """Each cell's file, by its id."""


def read_export(folder: Path) -> Export:
    """Read the files the export wrote, each checked against its contract before it is read.

    Raises:
        CreditError: a file breaks its contract, or the folder holds no export.
    """
    try:
        files = exported.read_checked(folder)
    except exported.ExportError as error:
        raise CreditError(f"the export's files break their contracts: {error}") from error
    board = files[exported.BOARD_PATH]
    cells = {
        str(data["cell"]): data
        for path, data in files.items()
        if exported.contract_of(path) == "cell"
    }
    built = board["built_from"]
    return Export(str(built["commit"]), built["ledger_commit"], board, cells)


Snapshots = Callable[[SnapshotKey], Mapping[str, object] | None]
"""The fields of a snapshot's entry in the text mirror at the pin, or None where it has none."""
Accounts = Callable[[str], Account | None]
"""The GitHub account with a login, or None where GitHub has none."""


@dataclass(frozen=True)
class Reading:
    """Where a run reads what it records, besides each merge's own commits."""

    repository: Repository
    export: Export
    snapshots: Snapshots
    accounts: Accounts

    @cached_property
    def exported(self) -> Tree:
        """Return the files of the commit that the export read."""
        return self.repository.tree(self.export.commit)


@dataclass(frozen=True)
class Recorded:
    """A merge the run recorded: the ledger file it changed, as the merge leaves it."""

    pull: Pull
    path: str
    record: Record
    message: str


@dataclass
class Result:
    """What a run did with the merges it read, each with its pull request's number."""

    recorded: list[Recorded] = field(default_factory=list)
    left: list[str] = field(default_factory=list)
    """The merges left out, which record nothing now, and why."""
    failed: list[str] = field(default_factory=list)
    """The merges that could not be recorded, and why."""
    notes: list[str] = field(default_factory=list)
    """What a person should know of the merges recorded."""


@dataclass(frozen=True)
class Merging:
    """One merge being read: its pull request, its changes and its trees, before and after."""

    pull: Pull
    kind: str
    changes: tuple[Change, ...]
    before: Tree
    after: Tree
    agent: str | None
    model: str | None

    def credit(self, role: str, *, maintainer: bool = False, review: int | None = None) -> Credit:
        """Return the credit the merge brings to the account that opened it, in a role."""
        return Credit(role, self.pull.account, self.agent, self.model, maintainer, review)

    @property
    def words(self) -> str:
        """Return what the merge is, in words, as its kind's template names it."""
        return scope.KINDS[self.kind].heading.lower()


def stated(commits: Sequence[Commit]) -> tuple[str | None, str | None]:
    """Return the agent and the model that a merge's commits name, as the account stated them.

    A line `Assisted-by: <agent> (<model>)` names both; any other Assisted-by or
    Co-Authored-By line names a model alone, its email address left out. Where the lines
    name several, the one that most lines name counts, and of those the first named.
    """
    named: Counter[str] = Counter()
    for commit in commits:
        for match in TRAILER_RE.finditer(commit.message):
            value = EMAIL_RE.sub("", match["value"]).strip()
            if value:
                named[value] += 1
    if not named:
        return None, None
    value = named.most_common(1)[0][0]
    both = AGENT_RE.fullmatch(value)
    return (both["agent"], both["model"]) if both else (None, value)


def correction(body: str) -> str | None:
    """Return the correction an amendment's description gives, or None where it gives none.

    It is the text under the heading "Correction", without the template's comment. None, or
    no text, says that no determined answer changed.
    """
    text = COMMENT_RE.sub("", section(body, "Correction")).strip()
    return None if not text or NONE_RE.match(text) else text


def merge_commits(repository: Repository, base: str, commit: str) -> list[Commit]:
    """Return a merge's own commits on main, oldest first."""
    if base == EMPTY_TREE:
        listed = repository.git("rev-list", "--reverse", commit).decode("ascii").split()
        return [repository.commit(sha) for sha in listed]
    return repository.commits(base, commit)


def toml_at(tree: Tree, path: str) -> dict[str, Any]:
    """Read a TOML file at a commit.

    Raises:
        CreditError: the commit has no such file, or it is not TOML.
    """
    raw = tree.read(path)
    if raw is None:
        raise CreditError(f"{path} is not in {tree.commit[:12]}")
    try:
        return tomllib.loads(raw.decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise CreditError(f"{path} in {tree.commit[:12]} is not TOML: {error}") from error


def id_at(tree: Tree, path: str, valid: Callable[[str], bool]) -> str:
    """Return the `id` that a cell's or a jurisdiction's file gives at a commit.

    Raises:
        CreditError: the file cannot be read, or gives no id that is valid.
    """
    value = toml_at(tree, path).get("id")
    if not isinstance(value, str) or not valid(value):
        raise CreditError(f"{path} in {tree.commit[:12]} gives no id that can be read")
    return value


def is_cell(text: str) -> bool:
    """Say whether a string is a cell id."""
    return ids.CELL_RE.fullmatch(text) is not None


def texts_commit(tree: Tree) -> str:
    """Return the mirror commit that main pinned at a commit.

    Raises:
        CreditError: the pin cannot be read.
    """
    raw = tree.read(pin.PIN_FILE)
    if raw is None:
        raise CreditError(f"{pin.PIN_FILE} is not in {tree.commit[:12]}")
    try:
        return pin.parse(raw.decode("utf-8")).commit
    except (UnicodeDecodeError, pin.PinError) as error:
        raise CreditError(f"{pin.PIN_FILE} in {tree.commit[:12]}: {error}") from error


def needs_of(tree: Tree, folder: str) -> list[str]:
    """Return the folders of the cells that a cell needs, as its cell.toml lists them.

    Raises:
        CreditError: the file is not TOML, or lists a need that names no cell.
    """
    if not tree.exists(f"{folder}/{ids.CELL_FILE}"):
        return []
    needs = toml_at(tree, f"{folder}/{ids.CELL_FILE}").get("needs", [])
    if not isinstance(needs, list):
        raise CreditError(f"{folder}/{ids.CELL_FILE} lists its needs malformed")
    try:
        return [ids.cell_folder(str(need).removeprefix(NEED_PREFIX)) for need in needs]
    except ids.IdError as error:
        raise CreditError(f"{folder}/{ids.CELL_FILE}: {error}") from error


def own_sources(merged: Tree, read: Tree, folder: str) -> bool:
    """Say whether a reading of `read` gives the sources that the merge `merged` made.

    It does when the cell's Local.lean and Encoding.lean, and those of each cell it needs, in
    turn, are the same in both.
    """
    seen: set[str] = set()
    waiting = [folder]
    while waiting:
        current = waiting.pop()
        if current in seen:
            continue
        seen.add(current)
        for name in LEAN_FILES:
            path = f"{current}/{name}"
            if merged.entries.get(path) != read.entries.get(path):
                return False
        waiting += needs_of(merged, current)
    return True


def requester(
    source: Mapping[str, Any],
    entry: Mapping[str, object],
    accounts: Accounts,
    shown: str,
    notes: list[str],
) -> Account | None:
    """Return the account that asked for a snapshot, or None.

    Only a snapshot without a recorded id can need a login lookup. Never use a
    later owner of the login in place of the account that asked for the import.
    """
    login = entry.get("requested_by")
    if login is None and REQUESTED_BY_ID not in entry:
        return None
    if not isinstance(login, str) or not login:
        raise CreditError(f"the mirror's entry of {shown} gives a malformed requester")
    if REQUESTED_BY_ID in entry:
        number = entry[REQUESTED_BY_ID]
        if not isinstance(number, int) or isinstance(number, bool) or number < 1:
            raise CreditError(f"the mirror's entry of {shown} gives a malformed requester")
        return Account(number, login)
    given = source.get("requested_by")
    if isinstance(given, Mapping) and isinstance(given.get("account_id"), int):
        name = given.get("login")
        return Account(given["account_id"], name if isinstance(name, str) else None)
    account = accounts(login)
    if account is None:
        notes.append(f"GitHub has no account {login}, who asked for {shown}: no requester")
    return account


def cited(source: Mapping[str, Any], reading: Reading, notes: list[str]) -> Cited:
    """Return a snapshot a revision cites: the export's source, with the mirror's entry of it.

    Raises:
        CreditError: the mirror holds no such snapshot, or its entry gives a field malformed.
    """
    key = SnapshotKey(
        str(source["jurisdiction"]),
        str(source["provision"]),
        str(source["version"]),
        str(source["language"]),
    )
    shown = f"{key.jurisdiction} {key.provision} of {key.version} in {key.language}"
    entry = reading.snapshots(key)
    if entry is None:
        raise CreditError(f"the text mirror holds no snapshot of {shown}")
    publisher, tier = entry.get("publisher"), entry.get("tier")
    fetched_at = entry.get("fetched_at")
    if not (
        isinstance(publisher, str) and isinstance(tier, str) and isinstance(fetched_at, str | None)
    ):
        raise CreditError(f"the mirror's entry of {shown} gives a field malformed")
    return Cited(
        key.jurisdiction,
        key.provision,
        key.version,
        key.language,
        publisher,
        tier,
        fetched_at,
        requester(source, entry, reading.accounts, shown, notes),
    )


def cell_folder(merging: Merging) -> str:
    """Return the one cell folder that a merge changes, which its kind's rules ensure."""
    folders = {place[0] for change in merging.changes if (place := scope.cell_of(change.path))}
    return folders.pop()


def review_folders(changes: Iterable[Change], folder: str) -> set[str]:
    """Return the names of the folders under a cell's reviews/ whose files some changes touch."""
    names: set[str] = set()
    for change in changes:
        place = scope.cell_of(change.path)
        inner = place[1].split("/") if place is not None and place[0] == folder else []
        if len(inner) >= scope.REVIEW_DEPTH and inner[0] == scope.REVIEWS:
            names.add(inner[1])
    return names


def review_number(names: Iterable[str], folder: str) -> int | str:
    """Return the number of the one folder a merge changed under a cell's reviews/, or why not.

    `names` are the names of the folders it changed there. There must be one, named by a
    number above zero.
    """
    listed = sorted(names)
    where = f"{folder}/{scope.REVIEWS}/"
    if not listed:
        return f"the merge changes no folder under {where}"
    if len(listed) > 1:
        return f"the merge changes {len(listed)} folders under {where}: {', '.join(listed)}"
    if NUMBER_RE.fullmatch(listed[0]) is None:
        return f"{where}{listed[0]} is not named by a number above zero"
    return int(listed[0])


def review_folder(merging: Merging, folder: str) -> tuple[str, int]:
    """Return the folder that a review's merge adds under the cell's reviews/, and its number.

    Raises:
        CreditError: the merge changes no such folder or more than one, or the folder is not
            named by a number above zero.
    """
    names = review_folders(merging.changes, folder)
    number = review_number(names, folder)
    if isinstance(number, str):
        raise CreditError(number)
    return f"{folder}/{scope.REVIEWS}/{names.pop()}", number


def review_role(merging: Merging, review: str) -> str:
    """Return the role of a review's reader: from its kind, as its review.toml gives it.

    Raises:
        CreditError: the record cannot be read, or gives a kind that is not a reading.
    """
    path = f"{review}/{REVIEW_FILE}"
    kind = toml_at(merging.after, path).get("kind")
    role = REVIEW_ROLES.get(kind) if isinstance(kind, str) else None
    if role is None:
        raise CreditError(f"{path} gives no kind of reading the ledger knows")
    return role


def revision_merge(
    merging: Merging, cell: str, folder: str, reading: Reading, notes: list[str]
) -> Merge | str:
    """Return the merge of a new revision, or why it records nothing.

    Raises:
        CreditError: what it needs cannot be read.
    """
    found = exported_cell(merging, cell, reading)
    if isinstance(found, str):
        return found
    pull = merging.pull
    change, role = REVISIONS[merging.kind]
    read: list[str] = []
    sources = tuple(cited(source, reading, read) for source in found["sources"])
    later = None
    if not own_sources(merging.after, reading.exported, folder):
        later = reading.export.commit
        read.append(
            f"{cell}'s revision is recorded with its sources read at {later[:12]}, since a "
            "later merge changed it first"
        )
    notes += [f"#{pull.number}: {note}" for note in read]
    return Merge(
        cell,
        change,
        pull.commit,
        pull.merged_at,
        texts_commit(merging.after),
        (merging.credit(role),),
        settles=bool(found["trust"]["settles"]),
        sources=sources,
        correction=correction(pull.body) if merging.kind == AMENDMENT else None,
        sources_commit=later,
    )


def maintainer_logins(tree: Tree) -> frozenset[str]:
    """Return the maintainers' logins, in lower case, as .github/CODEOWNERS gives them.

    The file is read in a tree of main. Where the tree has no such file, or one that is not
    text, it names no one.
    """
    raw = tree.read(maintainers.CODEOWNERS)
    if raw is None:
        return frozenset()
    try:
        return maintainers.logins(raw.decode("utf-8"))
    except UnicodeDecodeError:
        return frozenset()


def is_maintainer(login: str | None, tree: Tree) -> bool:
    """Say whether an account's login is a maintainer's, as main held .github/CODEOWNERS."""
    return login is not None and login.lower() in maintainer_logins(tree)


def review_merge(merging: Merging, cell: str, folder: str, reading: Reading) -> Merge | str:
    """Return the merge of a review, or why it records nothing.

    For a dual-model reading, the credit says whether its account was a maintainer: named in
    .github/CODEOWNERS as main held it before the merge.

    Raises:
        CreditError: what it needs cannot be read.
    """
    found = exported_cell(merging, cell, reading)
    if isinstance(found, str):
        return found
    review, number = review_folder(merging, folder)
    role = review_role(merging, review)
    maintainer = role == ledger.SECOND_MODEL and is_maintainer(
        merging.pull.account.login, merging.before
    )
    return Merge(
        cell,
        None,
        merging.pull.commit,
        merging.pull.merged_at,
        texts_commit(merging.after),
        (merging.credit(role, maintainer=maintainer, review=number),),
        settles=bool(found["trust"]["settles"]),
    )


def exported_cell(merging: Merging, cell: str, reading: Reading) -> Mapping[str, Any] | str:
    """Return the export's file of a cell, or why a merge of it records nothing without one."""
    found = reading.export.cells.get(cell)
    if found is None:
        commit = reading.export.commit[:12]
        return f"{cell} is not on main at {commit}, so its {merging.words} records nothing"
    return found


def cell_change(
    files: Mapping[str, Record], merging: Merging, reading: Reading, notes: list[str]
) -> Recorded | str:
    """Return what a merge of a cell records, or why it records nothing.

    Raises:
        CreditError: what it needs cannot be read.
        LedgerError: it does not fit the cell's history.
    """
    folder = cell_folder(merging)
    cell = id_at(merging.after, f"{folder}/{ids.CELL_FILE}", is_cell)
    path = ledger.path_for(cell)
    previous = files.get(path)
    if merging.kind != CELL and previous is None:
        return f"{cell} is not in the ledger, so its {merging.words} records nothing"
    if merging.kind == REVIEW:
        merge = review_merge(merging, cell, folder, reading)
    else:
        merge = revision_merge(merging, cell, folder, reading, notes)
    if isinstance(merge, str):
        return merge
    message = f"ledger: #{merging.pull.number}, the {merging.words} of {cell}"
    return Recorded(merging.pull, path, ledger.record(previous, merge), message)


def work_change(files: Mapping[str, Record], merging: Merging) -> Recorded:
    """Return what a source guide or an interaction record records.

    Raises:
        CreditError: the jurisdiction's id cannot be read.
        LedgerError: the entry does not fit the jurisdiction's file.
    """
    folders = {
        place[0] for change in merging.changes if (place := scope.jurisdiction_file(change.path))
    }
    registry = f"{folders.pop()}/{ids.REGISTRY_FILE}"
    jurisdiction = id_at(merging.after, registry, ids.is_jurisdiction)
    path = ledger.jurisdiction_path(jurisdiction)
    pull = merging.pull
    done = Work(
        WORK[merging.kind],
        pull.account,
        pull.commit,
        pull.merged_at,
        agent=merging.agent,
        model=merging.model,
    )
    message = f"ledger: #{pull.number}, the {merging.words} of {jurisdiction}"
    return Recorded(pull, path, ledger.worked(files.get(path), jurisdiction, done), message)


def read_merge(
    placed_merge: Placed, kind: str, changes: Sequence[Change], reading: Reading
) -> Merging:
    """Read one merge's trees and commits, once its changes fit its kind.

    Raises:
        CreditError: its changes do not fit its kind.
    """
    repository = reading.repository
    pull = placed_merge.pull
    before, after = repository.tree(placed_merge.base), repository.tree(pull.commit)
    problems = scope.problems_for(kind, changes, before, after)
    if problems:
        raise CreditError(f"its changes do not fit its kind, {kind}: {'; '.join(problems)}")
    agent, model = stated(merge_commits(repository, placed_merge.base, pull.commit))
    return Merging(pull, kind, tuple(changes), before, after, agent, model)


def touched(changes: Sequence[Change]) -> set[str]:
    """Return the cell and jurisdiction folders whose files a merge changes."""
    found: set[str] = set()
    for change in changes:
        place = scope.cell_of(change.path) or scope.jurisdiction_file(change.path)
        if place is not None:
            found.add(place[0])
    return found


def recorded_commits(files: Mapping[str, Record]) -> set[str]:
    """Return every merge commit that an entry of the ledger names."""
    found: set[str] = set()
    for path, record in files.items():
        if path.startswith(f"{ledger.FOLDER}/"):
            entries = [*record["revisions"], *record["contributors"]]
        else:
            entries = record["work"]
        found.update(entry["commit"] for entry in entries)
    return found


def record(files: Mapping[str, Record], merges: Sequence[Placed], reading: Reading) -> Result:
    """Record in turn each merge that the ledger does not hold, on top of the ledger's files.

    `files` is every file of the ledger branch, by path. Each merge recorded gives the file
    it changed, as the merge leaves it, and a later merge of the same cell builds on it.
    After a merge that could not be recorded, the later merges that change the same cell or
    jurisdiction wait.

    Raises:
        GitError: git could not read main's history.
    """
    current = dict(files)
    held = recorded_commits(files)
    result = Result()
    waiting: dict[str, int] = {}
    for merge in merges:
        pull = merge.pull
        if pull.commit in held or pull.kind is None or pull.kind not in RECORDED:
            continue
        changes = reading.repository.changes(merge.base, pull.commit)
        folders = touched(changes)
        behind = sorted(waiting[folder] for folder in folders if folder in waiting)
        if behind:
            result.left.append(f"#{pull.number} waits behind #{behind[0]}")
            continue
        try:
            merging = read_merge(merge, pull.kind, changes, reading)
            if pull.kind in WORK:
                done: Recorded | str = work_change(current, merging)
            else:
                done = cell_change(current, merging, reading, result.notes)
        except (CreditError, LedgerError, ids.IdError) as error:
            result.failed.append(f"#{pull.number}: {error}")
            waiting.update(dict.fromkeys(folders, pull.number))
            continue
        if isinstance(done, str):
            result.left.append(f"#{pull.number}: {done}")
            continue
        current[done.path] = done.record
        result.recorded.append(done)
    return result


@dataclass(frozen=True)
class Decided:
    """What a run decided of the entries that the ledger recorded before a rule.

    They are the dual-model readings that did not say whether they raise a level, or the
    reviews that did not name their folder.
    """

    files: dict[str, Record] = field(default_factory=dict)
    """Each ledger file it changed, by path, as the decisions leave it."""
    lines: list[str] = field(default_factory=list)
    """What it decided for each entry, and each it could not decide, and why."""


def decide_readings(
    files: Mapping[str, Record], merges: Sequence[Placed], repository: Repository
) -> Decided:
    """Decide each dual-model reading of the ledger that does not say whether it raises a level.

    Its account was a maintainer when .github/CODEOWNERS, as main held it before the merge
    that the entry names, names the login the entry records. A merge that is not among
    `merges` leaves its reading undecided.

    Raises:
        LedgerError: a file breaks a rule, before or after.
    """
    bases = {merge.pull.commit: merge.base for merge in merges}
    named: dict[str, frozenset[str]] = {}

    def maintainer(entry: Mapping[str, Any]) -> bool | None:
        base = bases.get(entry["commit"])
        if base is None:
            return None
        if base not in named:
            named[base] = maintainer_logins(repository.tree(base))
        login = entry["account"]["login"]
        return login is not None and login.lower() in named[base]

    done = Decided()
    for path, record in sorted(files.items()):
        if not path.startswith(f"{ledger.FOLDER}/") or not ledger.undecided_readings(record):
            continue
        after = ledger.readings_decided(record, maintainer)
        pairs = zip(record["contributors"], after["contributors"], strict=True)
        for entry, now in pairs:
            if entry["role"] != ledger.SECOND_MODEL or ledger.RAISES in entry:
                continue
            what = f"{record['cell']}, revision {entry['revision']}, read in {entry['commit'][:12]}"
            if ledger.RAISES not in now:
                done.lines.append(f"{what}: its merge is not among main's merges, so undecided")
            else:
                done.lines.append(
                    f"{what}: {'raises it to L2' if now[ledger.RAISES] else 'raises nothing'}"
                )
        if after != record:
            done.files[path] = after
    return done


def numbered_review(
    entry: Mapping[str, Any], folder: str, bases: Mapping[str, str], repository: Repository
) -> int | str:
    """Return the number of the folder that a review's merge added, or why it is not certain.

    The merge is the one whose commit the entry names. It must be one of main's merges, whose
    base `bases` holds, and change exactly one folder under the cell's reviews/, named by a
    number above zero.
    """
    base = bases.get(entry["commit"])
    if base is None:
        return "its merge is not among main's merges"
    return review_number(review_folders(repository.changes(base, entry["commit"]), folder), folder)


def number_reviews(
    files: Mapping[str, Record], merges: Sequence[Placed], repository: Repository
) -> Decided:
    """Name the folder of each review's entry in the ledger that does not name it.

    The folder is the one under the cell's reviews/ that the entry's merge changed, as main's
    history gives it (`numbered_review`). An entry whose folder cannot be read for certain is
    left as it is, and so is every entry of a file that the numbers would make break a rule.
    Nothing is guessed: each line says what an entry was given, or why it was given nothing.

    Raises:
        GitError: git could not read main's history.
    """
    bases = {merge.pull.commit: merge.base for merge in merges}
    done = Decided()
    for path, record in sorted(files.items()):
        unnamed = ledger.unnumbered_reviews(record) if path.startswith(f"{ledger.FOLDER}/") else []
        if not unnamed:
            continue
        folder = ids.cell_folder(record["cell"])
        numbers: dict[str, int] = {}
        lines: list[str] = []
        for entry in unnamed:
            what = f"{record['cell']}, the {entry['role']} entry of {entry['commit'][:12]}"
            found = numbered_review(entry, folder, bases, repository)
            if isinstance(found, str):
                lines.append(f"{what}: {found}, so it names none")
            else:
                numbers[entry["commit"]] = found
                lines.append(f"{what}: {scope.REVIEWS}/{found}")
        try:
            after = ledger.reviews_numbered(record, numbers)
        except LedgerError as error:
            done.lines.append(
                f"{record['cell']}: the folders its reviews' merges changed would break a rule, "
                f"so none is named: {error}"
            )
            continue
        done.lines.extend(lines)
        if after != record:
            done.files[path] = after
    return done


@dataclass(frozen=True)
class Written:
    """What a run wrote on the local ledger branch: where it started and ended, and why."""

    base: str
    tip: str
    firsts: str
    """What became of the firsts: the commit's message, or why none was recorded."""
    result: Result
    readings: list[str] = field(default_factory=list)
    """What it decided of the dual-model readings that did not say whether they raise a level."""
    reviews: list[str] = field(default_factory=list)
    """What it named of the folders of the reviews whose entries did not name them."""


def write(
    root: Path, merges: Sequence[Placed], reading: Reading, *, dry_run: bool = False
) -> Written | None:
    """Record the firsts, the decisions on earlier entries and the merges on the ledger branch.

    Each is one commit: the firsts the board shows, then each dual-model reading that does
    not say whether it raises its revision decided, then the folder of each review whose
    entry does not name it, then each merge. It returns None when the checkout has no ledger
    branch. A dry run commits nothing.

    Raises:
        LedgerError: a file of the branch breaks a rule, or git failed.
        GitError: git could not read main's history.
    """
    base = ledger.tip(root)
    if base is None:
        return None
    files = ledger.read_branch(root) or {}
    export = reading.export
    if export.ledger_commit != base:
        built = (
            "with no ledger branch"
            if export.ledger_commit is None
            else f"from ledger commit {export.ledger_commit[:12]}"
        )
        firsts = (
            f"The board was built {built}, and the branch stands at {base[:12]}, so its firsts "
            "wait for the next run."
        )
    elif (found := ledgerjob.found_firsts(files, export.board)) is None:
        firsts = ledgerjob.NO_FIRST
    else:
        changed, firsts = found
        files = {**files, **changed}
        if not dry_run:
            ledger.commit(root, changed, firsts)
    decided = decide_readings(files, merges, reading.repository)
    if decided.files:
        files = {**files, **decided.files}
        if not dry_run:
            ledger.commit(root, decided.files, DECIDED)
    numbered = number_reviews(files, merges, reading.repository)
    if numbered.files:
        files = {**files, **numbered.files}
        if not dry_run:
            ledger.commit(root, numbered.files, NUMBERED)
    result = record(files, merges, reading)
    if not dry_run:
        for done in result.recorded:
            ledger.commit(root, {done.path: done.record}, done.message)
    tip = ledger.tip(root) or base
    return Written(base, tip, firsts, result, decided.lines, numbered.lines)


def summary(written: Written) -> str:
    """Return what a run wrote, in Markdown, for the run's summary."""
    result = written.result
    base, tip = written.base[:12], written.tip[:12]
    lines = [
        f"The ledger branch moved from `{base}` to `{tip}`."
        if written.tip != written.base
        else f"The ledger branch stays at `{base}`.",
        "",
        f"- Firsts: {written.firsts}",
        f"- Dual-model readings to decide: {len(written.readings)}",
        *(f"  - {line}" for line in written.readings),
        f"- Reviews whose folder to name: {len(written.reviews)}",
        *(f"  - {line}" for line in written.reviews),
        f"- Recorded: {len(result.recorded)}",
        *(f"  - {done.message.removeprefix('ledger: ')}" for done in result.recorded),
        f"- Left out: {len(result.left)}",
        *(f"  - {line}" for line in result.left),
        f"- Not recorded, for a person to look at: {len(result.failed)}",
        *(f"  - {line}" for line in result.failed),
        f"- Notes: {len(result.notes)}",
        *(f"  - {line}" for line in result.notes),
    ]
    return "\n".join(lines) + "\n"
