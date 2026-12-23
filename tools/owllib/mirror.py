"""Read the text mirror at the commit the pin names, by the mirror's contract 1.

Contract 1 is set out in the mirror's schemas/README.md. A snapshot file holds one
version of one provision in one language, at

    <folder>/<provision>@<version>.<language>.md

and the manifest lists each snapshot file and each norm, capture, cut and note entry
with its hashes:

    manifest.json                            the licences, and each jurisdiction's part
    manifest/<folder>.json                   a jurisdiction's part: its files of entries
    manifest/<folder>/snapshots/<xx>.jsonl   snapshot entries, one per snapshot file
    manifest/<folder>/norms/<xx>.jsonl       norm entries, one per fetch of a norm
    manifest/<folder>/captures/<xx>.jsonl    capture entries, one per later capture
    manifest/<folder>/cuts/<xx>.jsonl        cut entries, one per cut of a raw copy
    manifest/<folder>/notes/<xx>.jsonl       note entries, one per read of a wording's notes

<xx> is the first two hexadecimal characters of the SHA-256 of the provision id for
snapshots and notes, the norm id for norms and cuts, or raw_sha256 for captures.

Each part of the contract has its own version, and the reader reads the old
versions beside the new. A jurisdiction's part names its version, which says what
its lines follow: texts-manifest-jurisdiction/1 lists snapshot entries of
texts-snapshot-entry/1, texts-manifest-jurisdiction/2 lists snapshot entries of
texts-snapshot-entry/2 and capture entries of texts-capture-entry/1,
texts-manifest-jurisdiction/3 lists snapshot entries of texts-snapshot-entry/3 and
capture entries of texts-capture-entry/1, and texts-manifest-jurisdiction/4 lists
the same and cut entries of texts-cut-entry/1. Version 2 of a snapshot entry adds
taken_down: the day the file's text was taken down, or null. A snapshot taken down
is link-only: its file holds its front matter only, and the reader gives its entry,
with its link and its hashes, but no text.

Version 3 of a snapshot entry has the fields of version 2, and its status may be
not-held, which marks a marker: a snapshot with no title and no text, whose text
hash is that of no bytes. A marker is a version like any other, and ends the
wording before it, but it is never a wording: from its version's day until the
provision's next version, the mirror holds no wording of the provision. The reader
gives a marker's entry, and never a text.

A cut entry says what one cut of a norm's raw copy left out: each block of a
provision, and each version of one, that the import did not write, with a reason
and the import's remark. A norm's record is the latest cut entry of the raw copy of
its current norm entry; a norm with none has no record. The reader gives the record,
so that a reader can say why the mirror lacks a provision or a version. It holds no
text, and nothing in it can be cited.

texts-manifest-jurisdiction/5 lists snapshot entries of texts-snapshot-entry/4, norm
entries of texts-norm-entry/2 and cut entries of texts-cut-entry/2, with capture
entries as before. Each adds what a first-published wording needs: a snapshot cut
from a norm as its official gazette first published it, not from a consolidated
text, gives first_published, true, in its front matter
and in its entry; the norm entry of that raw copy gives it too, with related, the
records of other norms that the cut read. Such a wording says no more than this: its
text comes from the gazette's first publication, and from its version's day until the
provision's next version, the publisher's record of the norm lists no later change
that names the provision. That day is the norm's first day. The next version is a
marker or, in a manual import, one of two wordings that give first_published too: the
one that an amending norm printed, which starts on the day that norm gives; or, after
the marker of a provision that a correction of errors corrected, a corrected wording,
which starts on the day the correction was published. A corrected wording is the text
first published with the replacements the correction prints. The gazette printed no
such text in one piece, so it is never called the wording as first published: its
gazette links the correction, and its url the norm's first publication. A change by a
norm that does not name the provision is not shown, so no such wording is shown as the
one in force on a day; FIRST_PUBLISHED is how the tools label each of them, in words
true of all. Version 2 of a cut entry also gives the reasons corrected,
changed-from-start and changed, for the first-published wording that a marker stands
for.

texts-manifest-jurisdiction/6 adds the files of texts-note-entry/1. The reader
checks them with the rest of the manifest. Notes cannot be cited. Snapshot entries
follow texts-snapshot-entry/5. Where requested_by names a login, requested_by_id
gives the account's permanent numeric id in both the entry and the front matter.
An older entry can give the login alone.

Every read is checked against a chain of hashes that starts at the pin. The pin
gives the SHA-256 of manifest.json, manifest.json gives that of each part, each
part gives that of each file of entries, and each snapshot entry gives that of its
file and of its text. A reader that starts from the pin gets exactly the bytes the
pin names, or an error, whatever it reads them from: the cache that `owl setup`
fills, or a folder that holds a copy of the mirror.

takedowns.json, texts-takedowns/1, lists every takedown, oldest first. It is not in
the chain of hashes: the commit that holds it names it. The reader gives it, and
every entry of each kind, for owllib.pinmove, which checks that a move of the pin
keeps what the mirror held. That also reads the mirror's main branch, fetched with
its whole history into a repository of its own in the cache: a pinned commit is
fetched one commit deep, and git reads such a commit as one with no parents. Every
fetch runs git with no credential helper, since the mirror is public.
"""

from __future__ import annotations

import datetime
import enum
import hashlib
import json
import os
import re
import subprocess
import unicodedata
from collections.abc import Iterable, Iterator, Mapping
from dataclasses import dataclass
from pathlib import Path
from typing import Protocol

from owllib import ids
from owllib.gitdata import clean_environment
from owllib.pin import SHA256_RE, TIME_RE, Pin

MANIFEST = "manifest.json"
MANIFEST_SCHEMA = "texts-manifest/1"
TAKEDOWNS = "takedowns.json"
TAKEDOWNS_SCHEMA = "texts-takedowns/1"
MAIN = "refs/heads/main"
"""The mirror's main branch, which every pin must name a commit of."""
HISTORY = "texts-history"
"""The folder of the cache that holds each mirror's main branch with its whole history."""
NO_CREDENTIAL = ("-c", "credential.helper=")
"""Git's options that leave out every credential helper: the mirror is public."""
NO_UPKEEP = ("-c", "maintenance.auto=false", "-c", "gc.auto=0")
"""Git's options that start no upkeep in the background after a fetch.

The upkeep would go on writing into a repository after the command returned,
while the caller reads it, moves it or deletes it.
"""
BATCH_RE = re.compile(r"(?P<blob>[0-9a-f]+) blob (?P<size>[0-9]+)")
"""The line that `git cat-file --batch` writes before each blob it gives."""


@dataclass(frozen=True)
class PartVersion:
    """What one version of a jurisdiction's part lists, and the versions of its lines."""

    snapshots: int
    """The version of texts-snapshot-entry that its snapshot files hold."""
    norms: int
    """The version of texts-norm-entry that its norm files hold."""
    cuts: int
    """The version of texts-cut-entry that its cut files hold, where it lists any."""
    lists: tuple[str, ...]
    """The lists of files of entries that it gives."""


_ALL_FILES = ("snapshot_files", "norm_files", "capture_files", "cut_files", "note_files")
# Each version of a jurisdiction's part that the reader reads.
PART_VERSIONS: dict[str, PartVersion] = {
    "texts-manifest-jurisdiction/1": PartVersion(1, 1, 1, ("snapshot_files", "norm_files")),
    "texts-manifest-jurisdiction/2": PartVersion(2, 1, 1, _ALL_FILES[:3]),
    "texts-manifest-jurisdiction/3": PartVersion(3, 1, 1, _ALL_FILES[:3]),
    "texts-manifest-jurisdiction/4": PartVersion(3, 1, 1, _ALL_FILES[:4]),
    "texts-manifest-jurisdiction/5": PartVersion(4, 2, 2, _ALL_FILES[:4]),
    "texts-manifest-jurisdiction/6": PartVersion(5, 2, 2, _ALL_FILES),
}
FIRST_PUBLISHED = (
    "from the gazette's first publication, with any correction of errors; "
    "the publisher's record lists no later change naming the provision"
)
"""How the tools label a first-published wording, wherever they show one: in these words
and no stronger ones, and never as the wording in force on a day. The words are true of
a wording as the gazette printed it and of one put together with a correction of errors."""

SEGMENT = r"[a-z0-9]+(?:[.-][a-z0-9]+)*"
DATE = r"[0-9]{4}-(?:0[1-9]|1[0-2])-(?:0[1-9]|[12][0-9]|3[01])"
LANGUAGE = r"[a-z]{2,3}(?:-[A-Z][a-z]{3})?(?:-(?:[A-Z]{2}|[0-9]{3}))?"
FOLDER_RE = re.compile(rf"(?:{ids.CODE}(?:--{ids.SLUG})?|INT-{ids.SLUG})")
SEGMENT_RE = re.compile(SEGMENT)
PROVISION_RE = re.compile(rf"[a-z][a-z0-9]*(?:[.-][a-z0-9]+)*(?:/{SEGMENT})*")
FILE_NAME_RE = re.compile(
    rf"(?P<segment>{SEGMENT})@(?P<version>{DATE})\.(?P<language>{LANGUAGE})\.md"
)
PROVISION_MAX = 200
# A path inside the mirror: plain names, forward slashes, nothing that climbs out.
PATH_RE = re.compile(r"[A-Za-z0-9_@][A-Za-z0-9._@-]*(?:/[A-Za-z0-9_@][A-Za-z0-9._@-]*)*")
# A snapshot path has a jurisdiction folder and a file name at least.
SNAPSHOT_DEPTH = 2

OPEN = b"---\n"
CLOSE = b"\n---\n"
LINE_RE = re.compile(r"(?P<key>[a-z][a-z0-9_]*):(?: (?P<value>.*))?")
INTEGER_RE = re.compile(r"0|[1-9][0-9]*")
LOGIN_RE = re.compile(r"[A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38}")
BOM = chr(0xFEFF)

Value = str | bool | int | None


class Kind(enum.Enum):
    """How a front matter field's value is written."""

    BARE = "bare"
    QUOTED = "quoted"
    BOOLEAN = "boolean"
    INTEGER = "integer"


FIELDS: tuple[tuple[str, Kind], ...] = (
    ("provision", Kind.BARE),
    ("version", Kind.BARE),
    ("language", Kind.BARE),
    ("authentic", Kind.BOOLEAN),
    ("gazette", Kind.BARE),
    ("act", Kind.QUOTED),
    ("status", Kind.BARE),
    ("requested_by", Kind.QUOTED),
    ("title", Kind.QUOTED),
    ("publisher", Kind.QUOTED),
    ("url", Kind.BARE),
    ("retrieved", Kind.BARE),
    ("tier", Kind.BARE),
    ("licence", Kind.BARE),
    ("verification", Kind.BARE),
    ("norm", Kind.INTEGER),
    ("extract", Kind.INTEGER),
    ("rank", Kind.BARE),
    ("raw_sha256", Kind.BARE),
    ("fetched_at", Kind.BARE),
    ("capture", Kind.BARE),
    ("capture_url", Kind.BARE),
    ("sha256", Kind.BARE),
)
FIRST_PUBLISHED_FIELD = "first_published"
REQUESTED_BY_ID = "requested_by_id"
OPTIONAL_FIELDS: tuple[tuple[str, Kind], ...] = (
    (FIRST_PUBLISHED_FIELD, Kind.BOOLEAN),
    (REQUESTED_BY_ID, Kind.INTEGER),
)
"""The fields a snapshot's front matter may add after FIELDS, in this order."""
KINDS = dict(FIELDS + OPTIONAL_FIELDS)
# Front matter names that the manifest gives under the names every contract shares.
RENAMED = {"act": "norm", "norm": "normalisation", "sha256": "text_sha256"}

_TEXT = (str,)
_TEXT_OR_NULL = (str, type(None))
_FLAG = (bool,)
_NUMBER = (int,)
SNAPSHOT_ENTRY_1: dict[str, tuple[type, ...]] = {
    "path": _TEXT,
    "jurisdiction": _TEXT,
    "licence_class": _TEXT,
    "file_sha256": _TEXT,
    **{
        RENAMED.get(name, name): {
            Kind.BARE: _TEXT_OR_NULL,
            Kind.QUOTED: _TEXT_OR_NULL,
            Kind.BOOLEAN: _FLAG,
            Kind.INTEGER: _NUMBER,
        }[kind]
        for name, kind in FIELDS
    },
}
# Each version of texts-snapshot-entry: version 2 adds taken_down, version 3 adds no
# field, since what it adds is a status, NOT_HELD. Version 4 adds first_published
# and version 5 adds requested_by_id, each only where the snapshot gives it.
SNAPSHOT_ENTRIES: dict[int, dict[str, tuple[type, ...]]] = {
    1: SNAPSHOT_ENTRY_1,
    2: {**SNAPSHOT_ENTRY_1, "taken_down": _TEXT_OR_NULL},
    3: {**SNAPSHOT_ENTRY_1, "taken_down": _TEXT_OR_NULL},
    4: {**SNAPSHOT_ENTRY_1, "taken_down": _TEXT_OR_NULL},
    5: {**SNAPSHOT_ENTRY_1, "taken_down": _TEXT_OR_NULL},
}
SNAPSHOT_OPTIONAL: dict[int, dict[str, tuple[type, ...]]] = {
    4: {FIRST_PUBLISHED_FIELD: _FLAG},
    5: {FIRST_PUBLISHED_FIELD: _FLAG, REQUESTED_BY_ID: _NUMBER},
}
"""The keys each version of texts-snapshot-entry may give, beyond those it always gives."""
NOT_HELD = "not-held"
"""The status of a marker. It is the mirror's own, never a status the publisher gives
the provision."""
CAPTURE_ENTRY: dict[str, tuple[type, ...]] = {
    "jurisdiction": _TEXT,
    "raw_sha256": _TEXT,
    "url": _TEXT,
    "capture_url": _TEXT,
    "captured_at": _TEXT,
}
NOTE_ENTRY: dict[str, tuple[type, ...]] = {
    "jurisdiction": _TEXT,
    "path": _TEXT,
    "norm": _TEXT,
    "provision": _TEXT,
    "version": _TEXT,
    "raw_sha256": _TEXT,
    "read_at": _TEXT,
    "block": _TEXT_OR_NULL,
    "written_by": _TEXT,
    "page_day": _TEXT,
    "notes": (list,),
}
NOTE: dict[str, tuple[type, ...]] = {
    "class": _TEXT_OR_NULL,
    "text": _TEXT_OR_NULL,
    "quotes_earlier": _FLAG,
    "class_day": _TEXT_OR_NULL,
    "word_days": (list,),
}
NORM_ENTRY: dict[str, tuple[type, ...]] = {
    "jurisdiction": _TEXT,
    "norm": _TEXT,
    "title": _TEXT,
    "rank": _TEXT,
    "dated": _TEXT_OR_NULL,
    "published": _TEXT_OR_NULL,
    "in_force_from": _TEXT_OR_NULL,
    "ended": _TEXT_OR_NULL,
    "updated": _TEXT_OR_NULL,
    "status": _TEXT,
    "publisher": _TEXT,
    "url": _TEXT,
    "raw_sha256": _TEXT,
    "fetched_at": _TEXT,
    "licence": _TEXT,
    "licence_class": _TEXT,
}
NORM_OPTIONAL: dict[int, dict[str, tuple[type, ...]]] = {
    1: {},
    2: {FIRST_PUBLISHED_FIELD: _FLAG, "related": (list,)},
}
"""The keys each version of texts-norm-entry may give, beyond NORM_ENTRY: version 2 gives
first_published and related together, for the raw copy of a first publication."""
RELATED: dict[str, tuple[type, ...]] = {
    "norm": _TEXT,
    "url": _TEXT,
    "raw_sha256": _TEXT,
    "fetched_at": _TEXT,
}
CUT_ENTRY: dict[str, tuple[type, ...]] = {
    "jurisdiction": _TEXT,
    "norm": _TEXT,
    "raw_sha256": _TEXT,
    "cut_at": _TEXT,
    "left_out": (list,),
}
LEFT_OUT: dict[str, tuple[type, ...]] = {
    "block": _TEXT_OR_NULL,
    "title": _TEXT_OR_NULL,
    "provision": _TEXT_OR_NULL,
    "version": _TEXT_OR_NULL,
    "reason": _TEXT,
    "remark": _TEXT,
}
REASONS = frozenset(
    {
        "no-day",
        "before-made",
        "cannot-cut",
        "replaced-by-left-out",
        "same-day",
        "undone",
        "out-of-order",
        "unknown-kind",
        "no-provision-id",
        "shared-id",
        "repeats-taken-down",
    }
)
"""Why a cut left a block or a version out, as texts-cut-entry/1 lists the codes."""
FIRST_PUBLISHED_REASONS = frozenset({"corrected", "changed-from-start", "changed"})
"""The codes texts-cut-entry/2 adds, for a first-published wording that a marker stands
for: one that a correction of errors corrected, or that a later change reaches from the
norm's first day, both marked from that day, and one that a later change ends."""
CUT_REASONS: dict[int, frozenset[str]] = {1: REASONS, 2: REASONS | FIRST_PUBLISHED_REASONS}
"""The codes each version of texts-cut-entry lists."""
WHOLE_BLOCK = frozenset({"before-made", "unknown-kind", "no-provision-id", "shared-id"})
"""The reasons for which a cut leaves out a whole block, as the mirror's contract says.
Each other reason leaves out one version of it."""


class MirrorError(Exception):
    """The mirror cannot be read, or what was read does not match its hashes."""


class TakenDownError(MirrorError):
    """The snapshot is link-only: its text was taken down, and its file holds none."""


class MarkerError(MirrorError):
    """The snapshot is a marker: the mirror holds no wording of the provision from its day."""


def sha256(data: bytes) -> str:
    """Return the SHA-256 of some bytes, as 64 lowercase hexadecimal characters."""
    return hashlib.sha256(data).hexdigest()


def shard(key: str) -> str:
    """Return the file of entries a provision id, a norm id or a raw_sha256 belongs to."""
    return sha256(key.encode("utf-8"))[:2]


def check_path(path: str) -> str:
    """Return a mirror path unchanged, if it is a plain relative path.

    Raises:
        MirrorError: the path is absolute, climbs out with "..", or holds
            characters that no path in the mirror has.
    """
    if PATH_RE.fullmatch(path) is None or ".." in path.split("/"):
        raise MirrorError(f"'{path}' is not a path inside the mirror")
    return path


# Where the files come from.


class Source(Protocol):
    """Somewhere to read the mirror's files from."""

    def read(self, path: str) -> bytes | None:
        """Return a file's bytes, or None when there is no such file."""
        ...

    def read_ahead(self, paths: Iterable[str]) -> None:
        """Read many files at once, where that is quicker, for `read` to give."""
        ...

    def describe(self) -> str:
        """Say where the files come from, for messages."""
        ...


class FolderSource:
    """The mirror's files in a folder, such as a checkout of the mirror."""

    def __init__(self, root: Path) -> None:
        """Read files below `root`."""
        self.root = root

    def read(self, path: str) -> bytes | None:
        """Return a file's bytes, or None when there is no such regular file."""
        target = self.root / check_path(path)
        if target.is_symlink() or not target.is_file():
            return None
        if self.root.resolve() not in target.resolve().parents:
            return None
        return target.read_bytes()

    def read_ahead(self, paths: Iterable[str]) -> None:
        """Do nothing: a file of a folder is read as quickly alone."""

    def describe(self) -> str:
        """Say where the files come from."""
        return f"the folder {self.root}"


def git_command(git_dir: Path | None, *arguments: str) -> list[str]:
    """Return a git command on a bare repository when one is named.

    It runs with no credential and leaves no upkeep running when it returns.
    """
    return [
        "git",
        *NO_CREDENTIAL,
        *NO_UPKEEP,
        *([f"--git-dir={git_dir}"] if git_dir is not None else []),
        *arguments,
    ]


def git(git_dir: Path | None, *arguments: str) -> bytes:
    """Run git, on a bare repository when one is named, and return its output.

    It runs with no credential helper and never prompts for one.

    Raises:
        MirrorError: git failed.
    """
    environment = {**clean_environment(), "GIT_TERMINAL_PROMPT": "0"}
    result = subprocess.run(
        git_command(git_dir, *arguments), capture_output=True, check=False, env=environment
    )
    if result.returncode != 0:
        message = result.stderr.decode("utf-8", "replace").strip()
        raise MirrorError(f"git {arguments[0]} failed: {message}")
    return result.stdout


class GitSource:
    """The mirror's files at one commit of a git repository, read without a checkout."""

    def __init__(self, git_dir: Path, commit: str) -> None:
        """Read the tree of `commit` in the repository at `git_dir`."""
        self.git_dir = git_dir
        self.commit = commit
        self._blobs: dict[str, str] | None = None
        self._ahead: dict[str, bytes] = {}

    def _index(self) -> dict[str, str]:
        """Map each regular file of the commit's tree to its blob."""
        if self._blobs is None:
            listing = git(self.git_dir, "ls-tree", "-r", "-z", "--full-tree", self.commit)
            blobs: dict[str, str] = {}
            for record in listing.split(b"\0"):
                if not record:
                    continue
                header, _, name = record.partition(b"\t")
                mode, kind, blob = header.decode("ascii").split(" ")
                if kind == "blob" and mode in ("100644", "100755"):
                    blobs[name.decode("utf-8", "surrogateescape")] = blob
            self._blobs = blobs
        return self._blobs

    def read(self, path: str) -> bytes | None:
        """Return a file's bytes, or None when the commit has no such regular file."""
        blob = self._index().get(check_path(path))
        if blob is None:
            return None
        if blob in self._ahead:
            return self._ahead.pop(blob)
        return git(self.git_dir, "cat-file", "blob", blob)

    def read_ahead(self, paths: Iterable[str]) -> None:
        """Read many files of the commit with one `git cat-file --batch`, for `read` to give.

        A path that the commit does not hold as a regular file is passed over.

        Raises:
            MirrorError: git failed, or gave other than the blobs asked for.
        """
        index = self._index()
        wanted = sorted({index[name] for name in map(check_path, paths) if name in index})
        if not wanted:
            return
        environment = {**clean_environment(), "GIT_TERMINAL_PROMPT": "0"}
        result = subprocess.run(
            git_command(self.git_dir, "cat-file", "--batch"),
            input="".join(f"{blob}\n" for blob in wanted).encode("ascii"),
            capture_output=True,
            check=False,
            env=environment,
        )
        if result.returncode != 0:
            message = result.stderr.decode("utf-8", "replace").strip()
            raise MirrorError(f"git cat-file failed: {message}")
        output, position = result.stdout, 0
        for blob in wanted:
            end = output.find(b"\n", position)
            header = BATCH_RE.fullmatch(output[position:end].decode("ascii", "replace"))
            if end < 0 or header is None or header["blob"] != blob:
                raise MirrorError(f"git cat-file did not give the blob {blob}")
            start, size = end + 1, int(header["size"])
            self._ahead[blob] = output[start : start + size]
            position = start + size + 1

    def describe(self) -> str:
        """Say where the files come from."""
        return f"commit {self.commit[:12]} in {self.git_dir}"


def cache_home() -> Path:
    """Return the folder where owl keeps what it fetches, outside any repository.

    OWL_CACHE names it; otherwise it is open-world-laws in XDG_CACHE_HOME, or in
    ~/.cache.
    """
    configured = os.environ.get("OWL_CACHE")
    if configured:
        return Path(configured).expanduser()
    xdg = os.environ.get("XDG_CACHE_HOME")
    base = Path(xdg).expanduser() if xdg else Path.home() / ".cache"
    return base / "open-world-laws"


def cache_repository(cache: Path, repo: str) -> Path:
    """Return the bare repository in the cache that holds a mirror's fetched commits."""
    return cache / "texts" / f"{repo.replace('/', '--')}.git"


def has_commit(git_dir: Path, commit: str) -> bool:
    """Say whether a repository holds a commit."""
    if not (git_dir / "HEAD").is_file():
        return False
    try:
        git(git_dir, "cat-file", "-e", f"{commit}^{{commit}}")
    except MirrorError:
        return False
    return True


def fetch(git_dir: Path, url: str, commit: str) -> GitSource:
    """Fetch one commit of the mirror into a bare repository, unless it is there.

    The commit is fetched alone, with depth 1, and kept under refs/pins/<commit>
    so that git's housekeeping never removes it.

    Raises:
        MirrorError: the commit could not be fetched.
    """
    if not (git_dir / "HEAD").is_file():
        git_dir.mkdir(parents=True, exist_ok=True)
        git(None, "init", "--bare", "--quiet", str(git_dir))
    if not has_commit(git_dir, commit):
        git(
            git_dir,
            "fetch",
            "--quiet",
            "--no-tags",
            "--depth=1",
            url,
            f"+{commit}:refs/pins/{commit}",
        )
    if not has_commit(git_dir, commit):
        raise MirrorError(f"{url} did not give commit {commit}")
    return GitSource(git_dir, commit)


def history_repository(cache: Path, repo: str) -> Path:
    """Return the bare repository in the cache that holds a mirror's main branch, whole.

    It is kept apart from the pinned commits, which are fetched one commit deep: git
    reads a commit fetched that way as one with no parents, so no ancestor of it could
    be found there.
    """
    return cache / HISTORY / f"{repo.replace('/', '--')}.git"


def fetch_main(git_dir: Path, url: str) -> str:
    """Fetch the mirror's main branch with its whole history into `git_dir`; return its commit.

    Raises:
        MirrorError: it could not be fetched.
    """
    if not (git_dir / "HEAD").is_file():
        git_dir.mkdir(parents=True, exist_ok=True)
        git(None, "init", "--bare", "--quiet", str(git_dir))
    git(git_dir, "fetch", "--quiet", "--no-tags", url, f"+{MAIN}:{MAIN}")
    return git(git_dir, "rev-parse", "--verify", f"{MAIN}^{{commit}}").decode("ascii").strip()


def is_ancestor(git_dir: Path, older: str, newer: str) -> bool:
    """Say whether `older` is `newer` or an ancestor of it, in a repository that holds both.

    Raises:
        MirrorError: git cannot tell, as when a commit is missing.
    """
    environment = {**clean_environment(), "GIT_TERMINAL_PROMPT": "0"}
    command = git_command(git_dir, "merge-base", "--is-ancestor", older, newer)
    result = subprocess.run(command, capture_output=True, check=False, env=environment)
    if result.returncode not in (0, 1):
        message = result.stderr.decode("utf-8", "replace").strip()
        raise MirrorError(f"git merge-base failed: {message}")
    return result.returncode == 0


def on_main(git_dir: Path, commit: str) -> bool:
    """Say whether a commit is on the main branch that fetch_main fetched into `git_dir`.

    A commit that only a fork holds, or that a rewrite of main left behind, is not.

    Raises:
        MirrorError: the main branch was not fetched into `git_dir`.
    """
    if not has_commit(git_dir, MAIN):
        raise MirrorError(f"the mirror's main branch was not fetched into {git_dir}")
    return has_commit(git_dir, commit) and is_ancestor(git_dir, commit, MAIN)


def open_pinned(
    pinned: Pin,
    *,
    folder: Path | None = None,
    cache: Path | None = None,
    url: str | None = None,
    fetch_missing: bool = False,
) -> Mirror:
    """Open the text mirror at the commit the pin names.

    With a folder, read the files in it, such as a checkout of the mirror.
    Otherwise read the pinned commit from the cache, and fetch it first when it is
    missing and `fetch_missing` is set: from `url`, or OWL_TEXTS_URL, or the pin's
    repository on GitHub. Either way every read is checked against the pin.

    Raises:
        MirrorError: nothing is pinned, or the commit is not in the cache and is not
            to be fetched, or cannot be.
    """
    if not pinned.is_set:
        raise MirrorError("texts-pin.toml pins no mirror commit yet")
    if folder is not None:
        return Mirror(FolderSource(folder), pinned.manifest_sha256)
    git_dir = cache_repository(cache or cache_home(), pinned.repo)
    source: Source
    if has_commit(git_dir, pinned.commit):
        source = GitSource(git_dir, pinned.commit)
    elif fetch_missing:
        address = url or os.environ.get("OWL_TEXTS_URL") or pinned.url
        source = fetch(git_dir, address, pinned.commit)
    else:
        raise MirrorError(
            f"the pinned mirror commit {pinned.commit[:12]} is not in the cache; "
            "run tools/owl setup"
        )
    return Mirror(source, pinned.manifest_sha256)


# Snapshot files.


@dataclass(frozen=True, order=True)
class SnapshotKey:
    """What a snapshot's path says: whose text, which provision, which version, which language."""

    jurisdiction: str
    provision: str
    version: str
    language: str


def is_date(text: str) -> bool:
    """Say whether a string is a real calendar date written YYYY-MM-DD."""
    if re.fullmatch(DATE, text) is None:
        return False
    try:
        datetime.date.fromisoformat(text)
    except ValueError:
        return False
    return True


def snapshot_path(key: SnapshotKey) -> str:
    """Return the path, in the mirror, of the snapshot a key names."""
    folder = ids.mirror_folder(key.jurisdiction)
    return f"{folder}/{key.provision}@{key.version}.{key.language}.md"


def parse_snapshot_path(path: str) -> SnapshotKey:
    """Read a snapshot's jurisdiction, provision, version and language from its path.

    Raises:
        MirrorError: the path is not a snapshot path.
    """
    parts = check_path(path).split("/")
    if len(parts) < SNAPSHOT_DEPTH or FOLDER_RE.fullmatch(parts[0]) is None:
        raise MirrorError(f"'{path}' is not in a jurisdiction folder of the mirror")
    name = FILE_NAME_RE.fullmatch(parts[-1])
    if name is None:
        raise MirrorError(
            f"'{parts[-1]}' is not a snapshot file name: <provision>@<YYYY-MM-DD>.<language>.md"
        )
    if any(SEGMENT_RE.fullmatch(folder) is None for folder in parts[1:-1]):
        raise MirrorError(f"'{path}' has a folder that is not a provision id segment")
    provision = "/".join([*parts[1:-1], name["segment"]])
    if PROVISION_RE.fullmatch(provision) is None or len(provision) > PROVISION_MAX:
        raise MirrorError(f"'{provision}' is not a provision id")
    if not is_date(name["version"]):
        raise MirrorError(f"'{name['version']}' is not a real date")
    jurisdiction = parts[0].replace("--", "/")
    return SnapshotKey(jurisdiction, provision, name["version"], name["language"])


@dataclass(frozen=True)
class Parts:
    """A snapshot file cut into its front matter and its text."""

    front_matter: bytes
    text: bytes
    text_line: int
    """The line of the file on which the text starts."""


def split(data: bytes) -> Parts:
    """Cut a snapshot file into its front matter and its text.

    The file opens with the line "---". The front matter runs to the next line that
    is exactly "---", and the text is every byte after that line.

    Raises:
        MirrorError: the file does not open with "---", or nothing closes the front
            matter.
    """
    if not data.startswith(OPEN):
        raise MirrorError("the file does not start with a line '---'")
    end = data.find(CLOSE, len(OPEN) - 1)
    if end < 0:
        raise MirrorError("no line '---' closes the front matter")
    front = data[len(OPEN) : end + 1]
    return Parts(front, data[end + len(CLOSE) :], front.count(b"\n") + 3)


def _quoted(raw: str) -> tuple[Value, str | None]:
    try:
        parsed = json.loads(raw)
    except json.JSONDecodeError:
        parsed = None
    if not isinstance(parsed, str):
        return None, "is not written as a JSON string in double quotes"
    if json.dumps(parsed, ensure_ascii=False) != raw or not parsed:
        return None, "is not written the one standard way"
    return parsed, None


def _boolean(raw: str) -> tuple[Value, str | None]:
    if raw in ("true", "false"):
        return raw == "true", None
    return None, "must be true or false"


def _integer(raw: str) -> tuple[Value, str | None]:
    if INTEGER_RE.fullmatch(raw):
        return int(raw), None
    return None, "must be a whole number written in digits"


def _bare(raw: str) -> tuple[Value, str | None]:
    if raw.startswith('"') or raw != raw.strip() or not raw.isprintable():
        return None, "is not written bare, without quotes or spaces at its ends"
    return raw, None


READERS = {Kind.QUOTED: _quoted, Kind.BOOLEAN: _boolean, Kind.INTEGER: _integer, Kind.BARE: _bare}


def _front_value(key: str, raw: str | None) -> tuple[Value, str | None]:
    """Read one field, including the restrictions on the two optional fields."""
    value: Value = None
    if raw is not None:
        if not raw:
            return None, "has a space after the colon but no value"
        value, problem = READERS[KINDS[key]](raw)
        if problem is not None:
            return None, problem
    if key == FIRST_PUBLISHED_FIELD and value is not True:
        return None, "is given only as true"
    if key == REQUESTED_BY_ID and (value is None or value == 0):
        return None, "must be a positive whole number"
    return value, None


def parse_front_matter(front: bytes) -> tuple[dict[str, Value], list[str]]:
    """Read front matter into its fields.

    Every field of FIELDS is given, in its order, and the fields of OPTIONAL_FIELDS may
    follow them, in theirs. Either optional field may appear without the other.
    The manifest entry tells us whether a login alone is from an older snapshot.

    Returns:
        The fields that could be read, and the problems found, each naming the
        line of the file it is on. The fields are complete only when there is no
        problem.
    """
    try:
        lines = front.decode("utf-8").split("\n")[:-1]
    except UnicodeDecodeError:
        return {}, ["line 2: the front matter is not UTF-8"]
    tail = {line.partition(":")[0] for line in lines[len(FIELDS) :]}
    order = FIELDS + tuple(field for field in OPTIONAL_FIELDS if field[0] in tail)
    fields: dict[str, Value] = {}
    seen: set[str] = set()
    problems: list[str] = []
    for index, line in enumerate(lines):
        number = index + 2
        match = LINE_RE.fullmatch(line)
        if match is None or match["key"] not in KINDS:
            problems.append(f"line {number}: not a front matter field")
            continue
        key = match["key"]
        if key in seen:
            problems.append(f"line {number}: '{key}' appears twice")
            continue
        seen.add(key)
        expected = order[index][0] if index < len(order) else None
        if key != expected:
            problems.append(f"line {number}: expected '{expected}' here, found '{key}'")
        value, problem = _front_value(key, match["value"])
        if key == REQUESTED_BY_ID:
            login = fields.get("requested_by")
            if not isinstance(login, str) or not LOGIN_RE.fullmatch(login):
                problem = "requires a login in 'requested_by'"
        if problem is not None:
            problems.append(f"line {number}: '{key}' {problem}")
            continue
        fields[key] = value
    problems.extend(
        f"line {len(lines) + 2}: '{name}' is missing" for name, _ in FIELDS if name not in seen
    )
    return fields, problems


def text_problems(text: bytes, normalisation: int, first_line: int = 1) -> list[str]:
    """Say how a snapshot's text breaks the stored form of its normalisation version.

    Version 1 stores UTF-8 in Unicode NFC, with line feeds only, no byte-order mark,
    no space or tab at the end of a line, and one line feed at the end.
    """
    if normalisation != 1:
        return [f"normalisation version {normalisation} is not defined"]
    try:
        decoded = text.decode("utf-8")
    except UnicodeDecodeError:
        return ["the text is not UTF-8"]
    problems: list[str] = []
    if not decoded.strip():
        problems.append("the text is empty")
    if decoded.startswith(BOM):
        problems.append("the text starts with a byte-order mark")
    if "\r" in decoded:
        problems.append("the text has a carriage return")
    if not decoded.endswith("\n") or decoded.endswith("\n\n"):
        problems.append("the text does not end with exactly one line feed")
    problems.extend(
        f"line {first_line + index}: ends with a space or a tab"
        for index, line in enumerate(decoded.split("\n"))
        if line.endswith((" ", "\t"))
    )
    if not unicodedata.is_normalized("NFC", decoded):
        problems.append("the text is not in Unicode normal form NFC")
    return problems


# The matching form, in which a quote is looked for in a text.

WHITE_SPACE = (
    "\t\n\v\f\r \x85\xa0\u1680"
    + "".join(chr(code) for code in range(0x2000, 0x200B))
    + "\u2028\u2029\u202f\u205f\u3000"
)
"""The 25 code points with the Unicode property White_Space."""
WHITE_SPACE_RUN_RE = re.compile(f"[{re.escape(WHITE_SPACE)}]+")
SURROGATE_RE = re.compile("[\ud800-\udfff]")


def matching_form(text: str) -> str | None:
    """Return a text or a quote in the matching form of normalisation version 1.

    The mirror's tools/text/README.md defines it: every byte-order mark at the start
    removed, each carriage return, alone or before a line feed, made a line feed, the
    whole put in NFC, every run of White_Space code points made one space, and a space
    at either end removed. Nothing else is folded. A text with a surrogate code point
    has no matching form, and gives None.
    """
    if SURROGATE_RE.search(text):
        return None
    text = text.lstrip(BOM).replace("\r\n", "\n").replace("\r", "\n")
    return WHITE_SPACE_RUN_RE.sub(" ", unicodedata.normalize("NFC", text)).strip(" ")


def occurs(quote: str, text: str) -> bool:
    """Say whether a quote occurs in a text, as the mirror's contract compares them.

    It occurs when its matching form is not empty and is part of the text's, code point
    by code point. It may start or end inside a word.
    """
    wanted, found = matching_form(quote), matching_form(text)
    if not wanted or found is None:
        return False
    return wanted in found


# The manifest.


@dataclass(frozen=True)
class Licence:
    """A licence the mirror accepts for law text."""

    licence: str
    name: str
    url: str
    licence_class: str


@dataclass(frozen=True)
class EntryFile:
    """A file of entries, as a jurisdiction's part lists it."""

    path: str
    file_sha256: str
    entries: int


@dataclass(frozen=True)
class PartRef:
    """A jurisdiction's part, as manifest.json lists it."""

    jurisdiction: str
    folder: str
    path: str
    file_sha256: str
    snapshots: int
    norms: int


@dataclass(frozen=True)
class Manifest:
    """manifest.json: the licences, and each jurisdiction's part."""

    licences: tuple[Licence, ...]
    jurisdictions: tuple[PartRef, ...]


@dataclass(frozen=True)
class Part:
    """manifest/<folder>.json: a jurisdiction's files of entries."""

    jurisdiction: str
    folder: str
    snapshot_version: int
    """The version of texts-snapshot-entry that its snapshot files hold."""
    snapshot_files: tuple[EntryFile, ...]
    norm_files: tuple[EntryFile, ...]
    capture_files: tuple[EntryFile, ...]
    """Empty in a part of version 1, which lists no capture entries."""
    cut_files: tuple[EntryFile, ...]
    """Empty in a part before version 4, which lists no cut entries."""
    norm_version: int = 1
    """The version of texts-norm-entry that its norm files hold."""
    cut_version: int = 1
    """The version of texts-cut-entry that its cut files hold."""
    note_files: tuple[EntryFile, ...] = ()
    """Empty in a part before version 6, which lists no note entries."""

    def files(self, kind: str) -> tuple[EntryFile, ...]:
        """Return the files of one kind of entry: snapshots, norms, captures, cuts or notes."""
        return {
            "snapshots": self.snapshot_files,
            "norms": self.norm_files,
            "captures": self.capture_files,
            "cuts": self.cut_files,
            "notes": self.note_files,
        }[kind]


@dataclass(frozen=True)
class Listed:
    """An entry of any kind, as the manifest lists it: in whose part, in which file, its value."""

    jurisdiction: str
    """The jurisdiction whose part lists the file of entries."""
    file: str
    value: Mapping[str, object]
    """Every field of the entry, as the JSON object of its line gives it."""


@dataclass(frozen=True)
class SnapshotEntry:
    """One snapshot file, as its manifest entry gives it."""

    path: str
    jurisdiction: str
    provision: str
    version: str
    language: str
    licence: str
    licence_class: str
    url: str
    file_sha256: str
    text_sha256: str
    fields: Mapping[str, object]
    """Every field of the entry, under the names the manifest gives them."""
    taken_down: str | None = None
    """The day the file's text was taken down, or None. Such a snapshot is link-only:
    its file holds its front matter only, and text_sha256 is the hash of the text it
    held."""

    @property
    def marker(self) -> bool:
        """Whether the snapshot is a marker, whose status is not-held.

        A marker holds no wording: it says that the mirror holds none of the provision
        from its version's day until the provision's next version.
        """
        return self.fields.get("status") == NOT_HELD

    @property
    def first_published(self) -> bool:
        """Whether the snapshot was cut from a norm as its official gazette first published it.

        Its wording is the one the gazette printed, or that one with the replacements of
        its correction of errors. Such a wording is shown as FIRST_PUBLISHED says, never
        as the one in force on a day. A marker can give it too, and holds no wording all
        the same.
        """
        return self.fields.get(FIRST_PUBLISHED_FIELD) is True

    @property
    def shown(self) -> str:
        """Return the snapshot's path, as the tools show it to a person.

        A first-published wording's path is followed by FIRST_PUBLISHED, in brackets. A
        marker's is not, since it holds no wording.
        """
        if self.first_published and not self.marker:
            return f"{self.path} ({FIRST_PUBLISHED})"
        return self.path


@dataclass(frozen=True)
class CaptureEntry:
    """A capture of a page in a public web archive, made after the import that fetched it."""

    jurisdiction: str
    raw_sha256: str
    url: str
    capture_url: str
    captured_at: str


@dataclass(frozen=True)
class Related:
    """The record of another norm that the cut of a first publication read."""

    norm: str
    url: str
    """The page its record was fetched from."""
    raw_sha256: str
    """The SHA-256 of that page as fetched, its key in the evidence store."""
    fetched_at: str


@dataclass(frozen=True)
class NormEntry:
    """What the publisher said about one norm when one raw copy of it was fetched."""

    jurisdiction: str
    norm: str
    fetched_at: str
    raw_sha256: str
    fields: Mapping[str, object]
    related: tuple[Related, ...] = ()
    """For the raw copy of a first publication, the records of other norms its cut
    read, by norm; empty otherwise, and when it read none."""

    @property
    def first_published(self) -> bool:
        """Whether the raw copy is the norm as its official gazette first published it."""
        return self.fields.get(FIRST_PUBLISHED_FIELD) is True


@dataclass(frozen=True)
class LeftOut:
    """A block of a provision, or one version of it, that a cut left out, and why."""

    block: str | None
    """The block's id in the publisher's page, or None when the page gives none."""
    title: str | None
    """The block's title in the page, or None when it has none."""
    provision: str | None
    """The provision id that the block's snapshots have or would have, or None when the
    block gets none, which its block and title then name."""
    version: str | None
    """The day the page gives the version left out, or None for the whole block and for
    a version that gives no day. A snapshot of the same provision and day can hold
    another wording: where the page lists wordings out of the order of their days, the
    mirror keeps the page's last wording from the latest of them."""
    reason: str
    """One of the codes CUT_REASONS gives for the version of its entry."""
    remark: str
    """The import's remark on it, in words, which can name more than this item."""

    @property
    def whole(self) -> bool:
        """Whether the cut left out the whole block, not one version of it."""
        return self.reason in WHOLE_BLOCK


@dataclass(frozen=True)
class CutEntry:
    """What one cut of a norm's raw copy left out."""

    jurisdiction: str
    norm: str
    raw_sha256: str
    """The raw copy that was cut, as a norm entry of the same norm names it."""
    cut_at: str
    left_out: tuple[LeftOut, ...]
    """Empty when the cut left out no provision and no version."""


@dataclass(frozen=True)
class Snapshot:
    """A snapshot file that matches its manifest entry."""

    entry: SnapshotEntry
    front_matter: Mapping[str, Value]
    text: bytes


def _object(data: bytes, where: str) -> dict[str, object]:
    """Read a JSON object, refusing a key that appears twice."""

    def no_duplicates(pairs: list[tuple[str, object]]) -> dict[str, object]:
        keys = [key for key, _ in pairs]
        if len(keys) != len(set(keys)):
            raise MirrorError(f"{where}: a key appears twice")
        return dict(pairs)

    try:
        value = json.loads(data.decode("utf-8"), object_pairs_hook=no_duplicates)
    except (UnicodeDecodeError, json.JSONDecodeError) as error:
        raise MirrorError(f"{where}: not a JSON document ({error})") from error
    if not isinstance(value, dict):
        raise MirrorError(f"{where}: not a JSON object")
    return value


def _typed(
    value: dict[str, object],
    spec: Mapping[str, tuple[type, ...]],
    where: str,
    optional: Mapping[str, tuple[type, ...]] | None = None,
) -> None:
    """Check that an object has the keys of a spec, each of its type.

    It has every key of `spec`, and may have those of `optional`, and no other.
    """
    extra = optional or {}
    if not set(spec) <= set(value) <= set(spec) | set(extra):
        raise MirrorError(f"{where}: the keys are not those its contract lists")
    for key, kinds in {**spec, **extra}.items():
        if key not in value:
            continue
        item = value[key]
        wrong_bool = isinstance(item, bool) and bool not in kinds
        if wrong_bool or not isinstance(item, kinds):
            raise MirrorError(f"{where}: '{key}' does not have the type its contract gives")


def _text(value: dict[str, object], key: str) -> str:
    item = value[key]
    if not isinstance(item, str):
        raise MirrorError(f"'{key}' is not a string")
    return item


def _count(value: dict[str, object], key: str) -> int:
    item = value[key]
    if not isinstance(item, int) or isinstance(item, bool):
        raise MirrorError(f"'{key}' is not a whole number")
    return item


def _items(value: dict[str, object], key: str, where: str) -> list[dict[str, object]]:
    items = value.get(key)
    if not isinstance(items, list) or not all(isinstance(item, dict) for item in items):
        raise MirrorError(f"{where}: '{key}' is not a list of objects")
    return items


def parse_manifest(data: bytes) -> Manifest:
    """Read manifest.json.

    Raises:
        MirrorError: it is not a texts-manifest/1 document.
    """
    value = _object(data, MANIFEST)
    if value.get("schema") != MANIFEST_SCHEMA or set(value) != {
        "schema",
        "licences",
        "jurisdictions",
    }:
        raise MirrorError(f"{MANIFEST} is not a {MANIFEST_SCHEMA} document")
    licence_keys = {"licence": _TEXT, "name": _TEXT, "url": _TEXT, "licence_class": _TEXT}
    licences: list[Licence] = []
    for item in _items(value, "licences", MANIFEST):
        _typed(item, licence_keys, f"{MANIFEST}: a licence")
        licences.append(
            Licence(
                licence=_text(item, "licence"),
                name=_text(item, "name"),
                url=_text(item, "url"),
                licence_class=_text(item, "licence_class"),
            )
        )
    part_keys = {
        "jurisdiction": _TEXT,
        "folder": _TEXT,
        "path": _TEXT,
        "file_sha256": _TEXT,
        "snapshots": _NUMBER,
        "norms": _NUMBER,
    }
    parts: list[PartRef] = []
    for item in _items(value, "jurisdictions", MANIFEST):
        _typed(item, part_keys, f"{MANIFEST}: a jurisdiction")
        parts.append(
            PartRef(
                jurisdiction=_text(item, "jurisdiction"),
                folder=_text(item, "folder"),
                path=_text(item, "path"),
                file_sha256=_text(item, "file_sha256"),
                snapshots=_count(item, "snapshots"),
                norms=_count(item, "norms"),
            )
        )
    return Manifest(tuple(licences), tuple(parts))


@dataclass(frozen=True)
class Takedown:
    """A snapshot file whose text was taken down, as takedowns.json records it."""

    path: str
    date: str
    reason: str


def parse_takedowns(data: bytes) -> tuple[Takedown, ...]:
    """Read takedowns.json, texts-takedowns/1: every takedown, oldest first.

    Raises:
        MirrorError: it is not such a document.
    """
    value = _object(data, TAKEDOWNS)
    if value.get("schema") != TAKEDOWNS_SCHEMA or set(value) != {"schema", "takedowns"}:
        raise MirrorError(f"{TAKEDOWNS} is not a {TAKEDOWNS_SCHEMA} document")
    found: list[Takedown] = []
    for item in _items(value, "takedowns", TAKEDOWNS):
        where = f"{TAKEDOWNS}: a takedown"
        _typed(item, {"path": _TEXT, "date": _TEXT, "reason": _TEXT}, where)
        path, date = _text(item, "path"), _text(item, "date")
        parse_snapshot_path(path)
        if not is_date(date):
            raise MirrorError(f"{where}: '{date}' is not a real date")
        found.append(Takedown(path, date, _text(item, "reason")))
    return tuple(found)


def parse_part(data: bytes, where: str) -> Part:
    """Read a jurisdiction's part, manifest/<folder>.json, of a version the reader reads.

    Raises:
        MirrorError: it is not a texts-manifest-jurisdiction document of such a version.
    """
    value = _object(data, where)
    schema = value.get("schema")
    version = PART_VERSIONS.get(schema) if isinstance(schema, str) else None
    if version is None:
        known = " or ".join(PART_VERSIONS)
        raise MirrorError(f"{where} is not a {known} document")
    lists = version.lists
    if set(value) != {"schema", "jurisdiction", "folder", *lists}:
        raise MirrorError(f"{where}: the keys are not those {schema} lists")
    file_keys = {"path": _TEXT, "file_sha256": _TEXT, "entries": _NUMBER}
    found: dict[str, tuple[EntryFile, ...]] = {}
    for key in lists:
        files: list[EntryFile] = []
        for item in _items(value, key, where):
            _typed(item, file_keys, f"{where}: a file of entries")
            files.append(
                EntryFile(_text(item, "path"), _text(item, "file_sha256"), _count(item, "entries"))
            )
        found[key] = tuple(files)
    return Part(
        jurisdiction=_text(value, "jurisdiction"),
        folder=_text(value, "folder"),
        snapshot_version=version.snapshots,
        snapshot_files=found["snapshot_files"],
        norm_files=found["norm_files"],
        capture_files=found.get("capture_files", ()),
        cut_files=found.get("cut_files", ()),
        note_files=found.get("note_files", ()),
        norm_version=version.norms,
        cut_version=version.cuts,
    )


def _date_or_none(value: dict[str, object], key: str, where: str) -> str | None:
    item = value.get(key)
    if item is None:
        return None
    if not isinstance(item, str) or not is_date(item):
        raise MirrorError(f"{where}: '{key}' is not a real date")
    return item


def parse_snapshot_entry(value: dict[str, object], where: str, *, version: int) -> SnapshotEntry:
    """Read one line of a file of snapshot entries, of the version its part names.

    Raises:
        MirrorError: it is not a texts-snapshot-entry of that version.
    """
    spec = SNAPSHOT_ENTRIES.get(version)
    if spec is None:
        raise MirrorError(f"{where}: texts-snapshot-entry/{version} is not a version it reads")
    optional = SNAPSHOT_OPTIONAL.get(version, {})
    _typed(value, spec, where, optional)
    if value.get(FIRST_PUBLISHED_FIELD, True) is not True:
        raise MirrorError(f"{where}: '{FIRST_PUBLISHED_FIELD}' is given only as true")
    if REQUESTED_BY_ID in optional:
        login = value["requested_by"]
        if (login is not None) != (REQUESTED_BY_ID in value):
            raise MirrorError(f"{where}: give 'requested_by' and 'requested_by_id' together")
        if isinstance(login, str) and not LOGIN_RE.fullmatch(login):
            raise MirrorError(f"{where}: 'requested_by' is not a login")
        if REQUESTED_BY_ID in value and _count(value, REQUESTED_BY_ID) < 1:
            raise MirrorError(f"{where}: 'requested_by_id' must be a positive whole number")
    texts = {key: item for key, item in value.items() if isinstance(item, str)}
    required = (
        "path",
        "jurisdiction",
        "provision",
        "version",
        "language",
        "licence",
        "licence_class",
        "url",
        "file_sha256",
        "text_sha256",
    )
    if any(key not in texts for key in required):
        raise MirrorError(f"{where}: a field that every entry gives is empty")
    return SnapshotEntry(
        path=texts["path"],
        jurisdiction=texts["jurisdiction"],
        provision=texts["provision"],
        version=texts["version"],
        language=texts["language"],
        licence=texts["licence"],
        licence_class=texts["licence_class"],
        url=texts["url"],
        file_sha256=texts["file_sha256"],
        text_sha256=texts["text_sha256"],
        fields=dict(value),
        taken_down=_date_or_none(value, "taken_down", where),
    )


def parse_capture_entry(value: dict[str, object], where: str) -> CaptureEntry:
    """Read one line of a file of capture entries.

    Raises:
        MirrorError: it is not a texts-capture-entry/1 entry.
    """
    _typed(value, CAPTURE_ENTRY, where)
    return CaptureEntry(
        jurisdiction=_text(value, "jurisdiction"),
        raw_sha256=_text(value, "raw_sha256"),
        url=_text(value, "url"),
        capture_url=_text(value, "capture_url"),
        captured_at=_text(value, "captured_at"),
    )


def _check_note_entry(value: dict[str, object], where: str, part: Part, path: str) -> None:
    """Check one texts-note-entry/1 line without making its notes available as text."""
    _typed(value, NOTE_ENTRY, where)
    key = parse_snapshot_path(_text(value, "path"))
    if (key.jurisdiction, key.provision, key.version) != (
        value["jurisdiction"],
        value["provision"],
        value["version"],
    ):
        raise MirrorError(f"{where}: the path and the note entry name different snapshots")
    expected = f"manifest/{part.folder}/notes/{shard(key.provision)}.jsonl"
    if key.jurisdiction != part.jurisdiction or path != expected:
        raise MirrorError(f"{where}: the note entry is in the wrong file")
    if not SHA256_RE.fullmatch(_text(value, "raw_sha256")):
        raise MirrorError(f"{where}: 'raw_sha256' is not a SHA-256")
    if not TIME_RE.fullmatch(_text(value, "read_at")):
        raise MirrorError(f"{where}: 'read_at' is not a time")
    _date_or_none(value, "page_day", where)
    for number, note in enumerate(_items(value, "notes", where), start=1):
        at = f"{where}: note {number}"
        _typed(note, NOTE, at)
        _date_or_none(note, "class_day", at)
        days = note["word_days"]
        if not isinstance(days, list) or not all(
            isinstance(day, str) and is_date(day) for day in days
        ):
            raise MirrorError(f"{at}: 'word_days' is not a list of dates")


def parse_norm_entry(value: dict[str, object], where: str, *, version: int = 1) -> NormEntry:
    """Read one line of a file of norm entries, of the version its part names.

    Version 2 adds first_published and related, which an entry gives together or not at
    all: first_published only as true, and related as the records of other norms that the
    cut of its raw copy read.

    Raises:
        MirrorError: it is not a texts-norm-entry of that version.
    """
    optional = NORM_OPTIONAL.get(version)
    if optional is None:
        raise MirrorError(f"{where}: texts-norm-entry/{version} is not a version it reads")
    _typed(value, NORM_ENTRY, where, optional)
    if (FIRST_PUBLISHED_FIELD in value) != ("related" in value):
        raise MirrorError(f"{where}: it gives one of '{FIRST_PUBLISHED_FIELD}' and 'related'")
    if value.get(FIRST_PUBLISHED_FIELD, True) is not True:
        raise MirrorError(f"{where}: '{FIRST_PUBLISHED_FIELD}' is given only as true")
    related: list[Related] = []
    for number, item in enumerate(_items(value, "related", where) if "related" in value else []):
        _typed(item, RELATED, f"{where}: related {number + 1}")
        related.append(
            Related(
                norm=_text(item, "norm"),
                url=_text(item, "url"),
                raw_sha256=_text(item, "raw_sha256"),
                fetched_at=_text(item, "fetched_at"),
            )
        )
    return NormEntry(
        _text(value, "jurisdiction"),
        _text(value, "norm"),
        _text(value, "fetched_at"),
        _text(value, "raw_sha256"),
        fields=dict(value),
        related=tuple(related),
    )


def _text_or_none(value: dict[str, object], key: str) -> str | None:
    return None if value[key] is None else _text(value, key)


def parse_cut_entry(value: dict[str, object], where: str, *, version: int = 1) -> CutEntry:
    """Read one line of a file of cut entries, of the version its part names.

    Version 2 adds the reasons of FIRST_PUBLISHED_REASONS.

    Raises:
        MirrorError: it is not a texts-cut-entry of that version.
    """
    reasons = CUT_REASONS.get(version)
    if reasons is None:
        raise MirrorError(f"{where}: texts-cut-entry/{version} is not a version it reads")
    _typed(value, CUT_ENTRY, where)
    items: list[LeftOut] = []
    for number, item in enumerate(_items(value, "left_out", where), start=1):
        at = f"{where}: left_out {number}"
        _typed(item, LEFT_OUT, at)
        reason = _text(item, "reason")
        if reason not in reasons:
            raise MirrorError(f"{at}: '{reason}' is not a reason its contract lists")
        items.append(
            LeftOut(
                block=_text_or_none(item, "block"),
                title=_text_or_none(item, "title"),
                provision=_text_or_none(item, "provision"),
                version=_date_or_none(item, "version", at),
                reason=reason,
                remark=_text(item, "remark"),
            )
        )
    return CutEntry(
        jurisdiction=_text(value, "jurisdiction"),
        norm=_text(value, "norm"),
        raw_sha256=_text(value, "raw_sha256"),
        cut_at=_text(value, "cut_at"),
        left_out=tuple(items),
    )


def _check_entry(kind: str, value: dict[str, object], where: str, part: Part, path: str) -> None:
    """Check a line of a file of entries against the version of its kind that its part names."""
    if kind == "snapshots":
        parse_snapshot_entry(value, where, version=part.snapshot_version)
    elif kind == "norms":
        parse_norm_entry(value, where, version=part.norm_version)
    elif kind == "captures":
        parse_capture_entry(value, where)
    elif kind == "cuts":
        parse_cut_entry(value, where, version=part.cut_version)
    else:
        _check_note_entry(value, where, part, path)


def record_of(entries: Iterable[CutEntry], current: NormEntry | None) -> CutEntry | None:
    """Return a norm's record, from its cut entries and its current entry.

    The record is the latest cut entry of the raw copy that the current entry, the one
    fetched last, names. A norm with no current entry, or with no cut entry of that raw
    copy, has none: that raw copy was not cut, or was cut before cut entries began.
    """
    if current is None:
        return None
    cuts = [
        entry
        for entry in entries
        if (entry.jurisdiction, entry.norm, entry.raw_sha256)
        == (current.jurisdiction, current.norm, current.raw_sha256)
    ]
    return max(cuts, key=lambda entry: entry.cut_at, default=None)


def left_out_said(record: CutEntry, item: LeftOut, *, another: bool = False) -> str:
    """Say what a norm's record lists as left out, with the reason and the import's remark.

    `another` says that the mirror holds a snapshot of the same provision and day, so
    that the version left out is another wording than the one the snapshot holds. An
    item of FIRST_PUBLISHED_REASONS is the first-published wording from the day of the
    marker that stands for it, which is its version, so `another` does not change it. A
    marker can end a corrected wording, so none is called the wording as first published.
    """
    name = item.provision or "a block that gets no provision id"
    if item.whole:
        what = f"{name} as left out whole"
    elif item.reason in FIRST_PUBLISHED_REASONS and item.version is not None:
        what = (
            f"the wording of {name} taken from the gazette's first publication, from "
            f"{item.version}, as left out"
        )
    elif item.version is None:
        what = f"a version of {name} that gives no day as left out"
    else:
        what = f"{'another' if another else 'a'} version of {name} of {item.version} as left out"
    return (
        f"the mirror's record of the norm {record.norm} lists {what} ({item.reason}): {item.remark}"
    )


def _field_problems(entry: SnapshotEntry, fields: Mapping[str, Value]) -> list[str]:
    """Compare the fields, including the presence of each optional field."""
    problems: list[str] = []
    for name in KINDS:
        key = RENAMED.get(name, name)
        given = name in fields
        if given != (key in entry.fields):
            problems.append(
                f"the front matter {'gives' if given else 'does not give'} "
                f"'{name}', but the manifest entry {'does not' if given else 'does'}"
            )
        elif given and fields[name] != entry.fields[key]:
            problems.append(
                f"front matter '{name}' is {fields[name]!r}, "
                f"but the manifest entry gives {entry.fields[key]!r}"
            )
    return problems


def entry_problems(entry: SnapshotEntry, data: bytes) -> list[str]:
    """Say how a snapshot file's bytes differ from its manifest entry.

    The file must hash to the entry's file_sha256 and its text to text_sha256; its
    front matter must give each optional field exactly where the entry gives it,
    with the same value for every field. Its path must say the same
    provision, version and language; and its text must be in the stored form of
    its normalisation version. A file whose text was taken down holds no text, and
    its front matter still gives the hash of the text it held. A marker never held a
    text: its file holds none, and its hash is that of no bytes. Neither is held to
    the stored form, which only a text has. No problem means the file is the one the
    pinned mirror lists.
    """
    problems: list[str] = []
    actual = sha256(data)
    if actual != entry.file_sha256:
        problems.append(
            f"the file's SHA-256 is {actual}, but its manifest entry gives {entry.file_sha256}"
        )
    try:
        parts = split(data)
    except MirrorError as error:
        return [*problems, str(error)]
    if entry.taken_down is not None:
        if parts.text:
            problems.append(
                f"its manifest entry says its text was taken down on {entry.taken_down}, "
                "but the file still holds a text"
            )
    else:
        text_hash = sha256(parts.text)
        if text_hash != entry.text_sha256:
            problems.append(
                f"the text's SHA-256 is {text_hash}, "
                f"but its manifest entry gives {entry.text_sha256}"
            )
        if entry.marker and parts.text:
            problems.append(
                f"its manifest entry says it is a marker, whose status is {NOT_HELD}, "
                "but the file holds a text"
            )
    fields, found = parse_front_matter(parts.front_matter)
    problems.extend(found)
    if not found:
        problems.extend(_field_problems(entry, fields))
        normalisation = fields["norm"]
        if isinstance(normalisation, int) and entry.taken_down is None and not entry.marker:
            problems.extend(text_problems(parts.text, normalisation, parts.text_line))
    key = parse_snapshot_path(entry.path)
    said = (entry.jurisdiction, entry.provision, entry.version, entry.language)
    if (key.jurisdiction, key.provision, key.version, key.language) != said:
        problems.append("the path and the manifest entry name different snapshots")
    return problems


class Mirror:
    """The text mirror at one commit, read from a source and checked against the pin."""

    def __init__(self, source: Source, manifest_sha256: str) -> None:
        """Read from `source`, trusting nothing that does not hash back to the pin."""
        self.source = source
        self.manifest_sha256 = manifest_sha256
        self._manifest: Manifest | None = None
        self._parts: dict[str, Part | None] = {}
        self._files: dict[str, bytes] = {}

    def _read(self, path: str) -> bytes:
        data = self.source.read(path)
        if data is None:
            raise MirrorError(f"{path} is missing from {self.source.describe()}")
        return data

    def manifest(self) -> Manifest:
        """Return manifest.json, after checking its hash against the pin.

        Raises:
            MirrorError: it is missing, malformed or not the one the pin names.
        """
        if self._manifest is None:
            data = self._read(MANIFEST)
            actual = sha256(data)
            if actual != self.manifest_sha256:
                raise MirrorError(
                    f"{MANIFEST} in {self.source.describe()} has SHA-256 {actual}, "
                    f"not {self.manifest_sha256} as the pin says"
                )
            self._manifest = parse_manifest(data)
        return self._manifest

    def licence(self, licence: str) -> Licence | None:
        """Return a licence the mirror accepts, by its id, or None."""
        return next((item for item in self.manifest().licences if item.licence == licence), None)

    def part(self, jurisdiction: str) -> Part | None:
        """Return a jurisdiction's part, or None when the mirror holds nothing for it.

        Raises:
            MirrorError: the part is missing, malformed or does not match its hash.
        """
        if jurisdiction not in self._parts:
            listed = next(
                (ref for ref in self.manifest().jurisdictions if ref.jurisdiction == jurisdiction),
                None,
            )
            part: Part | None = None
            if listed is not None:
                data = self._checked(listed.path, listed.file_sha256)
                part = parse_part(data, listed.path)
                said = (part.jurisdiction, part.folder, f"manifest/{part.folder}.json")
                if said != (listed.jurisdiction, listed.folder, listed.path) or (
                    ids.mirror_folder(part.jurisdiction) != part.folder
                ):
                    raise MirrorError(f"{listed.path} names another jurisdiction")
            self._parts[jurisdiction] = part
        return self._parts[jurisdiction]

    def _checked(self, path: str, expected: str) -> bytes:
        """Read a file of the manifest and check it against the hash that lists it."""
        if path not in self._files:
            data = self._read(path)
            actual = sha256(data)
            if actual != expected:
                raise MirrorError(f"{path} has SHA-256 {actual}, not {expected} as listed")
            self._files[path] = data
        return self._files[path]

    def _lines(self, jurisdiction: str, kind: str, key: str) -> list[tuple[dict[str, object], str]]:
        """Return the entries of the file that `key` shards to, each with where it is."""
        part = self.part(jurisdiction)
        if part is None:
            return []
        path = f"manifest/{ids.mirror_folder(jurisdiction)}/{kind}/{shard(key)}.jsonl"
        listed = next((item for item in part.files(kind) if item.path == path), None)
        if listed is None:
            return []
        return self._file_lines(listed)

    def _file_lines(self, listed: EntryFile) -> list[tuple[dict[str, object], str]]:
        """Return the entries of a file a part lists, each with where it is."""
        path = listed.path
        lines = self._checked(path, listed.file_sha256).split(b"\n")
        if lines[-1] or len(lines) - 1 != listed.entries:
            raise MirrorError(f"{path} does not hold the {listed.entries} lines listed")
        return [
            (_object(line, f"{path}:{number}"), f"{path}:{number}")
            for number, line in enumerate(lines[:-1], start=1)
        ]

    def snapshot_entries(self, jurisdiction: str, provision: str) -> list[SnapshotEntry]:
        """Return every snapshot entry of one provision: each version, each language."""
        part = self.part(jurisdiction)
        if part is None:
            return []
        entries = [
            parse_snapshot_entry(value, where, version=part.snapshot_version)
            for value, where in self._lines(jurisdiction, "snapshots", provision)
        ]
        return [
            entry
            for entry in entries
            if entry.jurisdiction == jurisdiction and entry.provision == provision
        ]

    def all_snapshot_entries(self, jurisdiction: str) -> Iterator[SnapshotEntry]:
        """Yield every snapshot entry of a jurisdiction, file by file, as its part lists them.

        Raises:
            MirrorError: a file of its entries is missing, malformed or does not match.
        """
        part = self.part(jurisdiction)
        if part is None:
            return
        for listed in part.snapshot_files:
            for value, where in self._file_lines(listed):
                entry = parse_snapshot_entry(value, where, version=part.snapshot_version)
                if entry.jurisdiction == jurisdiction:
                    yield entry

    def snapshot_entry(self, path: str) -> SnapshotEntry | None:
        """Return the manifest entry of a snapshot file, or None when it is not listed.

        Raises:
            MirrorError: the path is not a snapshot path, or the manifest cannot be read.
        """
        key = parse_snapshot_path(path)
        return next(
            (
                entry
                for entry in self.snapshot_entries(key.jurisdiction, key.provision)
                if entry.path == path
            ),
            None,
        )

    def find(self, key: SnapshotKey) -> SnapshotEntry | None:
        """Return the entry of one version of a provision in one language, or None."""
        return self.snapshot_entry(snapshot_path(key))

    def next_version(self, entry: SnapshotEntry) -> SnapshotEntry | None:
        """Return the entry of the provision's next version in the same language, or None.

        It ends the version `entry` names. It may be a marker, which ends a wording as
        any later version does.

        Raises:
            MirrorError: the manifest cannot be read.
        """
        later = [
            other
            for other in self.snapshot_entries(entry.jurisdiction, entry.provision)
            if other.language == entry.language and other.version > entry.version
        ]
        return min(later, key=lambda other: other.version, default=None)

    def days_not_held(self, marker: SnapshotEntry) -> str:
        """Say on which days a marker says the mirror holds no wording of its provision.

        They run from the marker's own day until the provision's next version, or on
        from it, where the marker is the last version.

        Raises:
            MirrorError: the manifest cannot be read.
        """
        following = self.next_version(marker)
        if following is None:
            return f"from {marker.version} on"
        return f"from {marker.version} until its next version, of {following.version}"

    def norm_entries(self, jurisdiction: str, norm: str) -> list[NormEntry]:
        """Return every entry of one norm, oldest fetch first."""
        part = self.part(jurisdiction)
        if part is None:
            return []
        entries = [
            parse_norm_entry(value, where, version=part.norm_version)
            for value, where in self._lines(jurisdiction, "norms", norm)
        ]
        return sorted(
            (
                entry
                for entry in entries
                if (entry.jurisdiction, entry.norm) == (jurisdiction, norm)
            ),
            key=lambda entry: entry.fetched_at,
        )

    def current_norm(self, jurisdiction: str, norm: str) -> NormEntry | None:
        """Return the current entry of a norm, the one fetched last, or None."""
        entries = self.norm_entries(jurisdiction, norm)
        return entries[-1] if entries else None

    def captures(self, jurisdiction: str, raw_sha256: str) -> list[CaptureEntry]:
        """Return the captures made after the import of one raw copy, oldest first.

        A part of version 1 lists none.
        """
        entries = [
            parse_capture_entry(value, where)
            for value, where in self._lines(jurisdiction, "captures", raw_sha256)
        ]
        return sorted(
            (
                entry
                for entry in entries
                if (entry.jurisdiction, entry.raw_sha256) == (jurisdiction, raw_sha256)
            ),
            key=lambda entry: (entry.captured_at, entry.capture_url),
        )

    def cut_entries(self, jurisdiction: str, norm: str) -> list[CutEntry]:
        """Return every cut entry of one norm, the earliest cut first.

        A part before version 4 lists none.
        """
        part = self.part(jurisdiction)
        if part is None:
            return []
        entries = [
            parse_cut_entry(value, where, version=part.cut_version)
            for value, where in self._lines(jurisdiction, "cuts", norm)
        ]
        return sorted(
            (
                entry
                for entry in entries
                if (entry.jurisdiction, entry.norm) == (jurisdiction, norm)
            ),
            key=lambda entry: (entry.cut_at, entry.raw_sha256),
        )

    def record(self, jurisdiction: str, norm: str) -> CutEntry | None:
        """Return a norm's record: the latest cut entry of its current entry's raw copy.

        None when it has none, as record_of says.
        """
        return record_of(
            self.cut_entries(jurisdiction, norm), self.current_norm(jurisdiction, norm)
        )

    def left_out(self, jurisdiction: str, provision: str) -> list[tuple[CutEntry, LeftOut]]:
        """Return each item that a norm's record lists for one provision, with the record.

        A file of cut entries holds those of the norms whose id shards to it, and a
        provision id does not say its norm, so every file of the jurisdiction's cut
        entries is read to find the norms that list the provision. Only a norm's record
        counts: an earlier cut, or a cut of an earlier raw copy, says nothing now.
        """
        part = self.part(jurisdiction)
        if part is None:
            return []
        norms: set[str] = set()
        for listed in part.cut_files:
            for value, where in self._file_lines(listed):
                entry = parse_cut_entry(value, where, version=part.cut_version)
                if entry.jurisdiction == jurisdiction and any(
                    item.provision == provision for item in entry.left_out
                ):
                    norms.add(entry.norm)
        found: list[tuple[CutEntry, LeftOut]] = []
        for norm in sorted(norms):
            record = self.record(jurisdiction, norm)
            if record is not None:
                found.extend(
                    (record, item) for item in record.left_out if item.provision == provision
                )
        return found

    def left_out_of(self, key: SnapshotKey, *, held: bool) -> list[str]:
        """Say what the norms' records list as left out of the version that `key` names.

        For a version that the mirror does not hold, `held` False, that is the provision
        left out whole, a version of it from the key's day, and one that gives no day.
        For one it holds, only a version from the same day: another wording than the
        snapshot's. Nothing in a record changes what may be cited.

        Raises:
            MirrorError: the manifest cannot be read.
        """
        days = (key.version,) if held else (key.version, None)
        return [
            left_out_said(record, item, another=held)
            for record, item in self.left_out(key.jurisdiction, key.provision)
            if item.version in days
        ]

    def stands_for(self, marker: SnapshotEntry) -> list[str]:
        """Say what the norms' records list as left out on a marker's day: what it stands for.

        A first-published wording's record lists each marker of it, with the reason and
        the change that gave its day. A marker that no record lists on its day gets
        nothing: where the page listed wordings out of order, the record lists the
        wording of a later day instead, which left_out_of gives.

        Raises:
            MirrorError: the manifest cannot be read.
        """
        return [
            left_out_said(record, item)
            for record, item in self.left_out(marker.jurisdiction, marker.provision)
            if item.version == marker.version
        ]

    def verify_file(self, path: str, data: bytes) -> list[str]:
        """Say how a file differs from the snapshot the pinned mirror lists at `path`.

        Raises:
            MirrorError: the path is not a snapshot path, or the manifest cannot be read.
        """
        entry = self.snapshot_entry(path)
        if entry is None:
            return [f"{path} is not in the pinned mirror's manifest"]
        return entry_problems(entry, data)

    def read_snapshot(self, path: str) -> Snapshot:
        """Read a snapshot file and check it against its manifest entry.

        Raises:
            TakenDownError: the snapshot is link-only, since its text was taken down. Its
                entry, from snapshot_entry, still gives its link and its hashes.
            MarkerError: the snapshot is a marker, which holds no wording. Its entry,
                from snapshot_entry, still gives its day and its link.
            MirrorError: the snapshot is not listed, missing, or does not match.
        """
        entry = self.snapshot_entry(path)
        if entry is None:
            raise MirrorError(f"{path} is not in the pinned mirror's manifest")
        data = self._read(path)
        problems = entry_problems(entry, data)
        if problems:
            raise MirrorError(f"{path}: {'; '.join(problems)}")
        if entry.taken_down is not None:
            raise TakenDownError(
                f"{path}: its text was taken down on {entry.taken_down}; "
                "the mirror keeps its link and its hashes only"
            )
        if entry.marker:
            raise MarkerError(
                f"{path}: it is a marker, with no text: the mirror holds no wording of the "
                f"provision {self.days_not_held(entry)}"
            )
        parts = split(data)
        fields, _ = parse_front_matter(parts.front_matter)
        return Snapshot(entry, fields, parts.text)

    def verify(self) -> int:
        """Check every file of the manifest against its hash; return the number of entries.

        Raises:
            MirrorError: a file is missing, malformed or does not match its hash.
        """
        count = 0
        for ref in self.manifest().jurisdictions:
            part = self.part(ref.jurisdiction)
            if part is None:
                raise MirrorError(f"{ref.path} could not be read")
            files = (*part.snapshot_files, *part.norm_files, *part.capture_files, *part.cut_files)
            self._read_ahead((*files, *part.note_files))
            for item in files:
                data = self._checked(item.path, item.file_sha256)
                if data.count(b"\n") != item.entries:
                    raise MirrorError(f"{item.path} does not hold the {item.entries} lines listed")
                count += item.entries
            for item in part.note_files:
                if item.entries < 1:
                    raise MirrorError(f"{item.path} must list at least one note entry")
                for value, where in self._file_lines(item):
                    _check_note_entry(value, where, part, item.path)
                    count += 1
        return count

    def parts(self) -> Iterator[Part]:
        """Yield the part of every jurisdiction that manifest.json lists, in its order.

        Raises:
            MirrorError: a part is missing, malformed or does not match its hash.
        """
        for ref in self.manifest().jurisdictions:
            part = self.part(ref.jurisdiction)
            if part is None:
                raise MirrorError(f"{ref.path} could not be read")
            yield part

    def _read_ahead(self, listed: Iterable[EntryFile]) -> None:
        """Have the source read the files of entries it has not given yet, all at once."""
        self.source.read_ahead([item.path for item in listed if item.path not in self._files])

    def every_entry(self, kind: str) -> Iterator[Listed]:
        """Yield every entry of one kind: snapshots, norms, captures, cuts or notes.

        Each is read as the lookups of its kind read it, so one that would stop them is
        an error here too.

        Raises:
            MirrorError: a file of entries is missing, malformed or does not match its hash.
        """
        parts = list(self.parts())
        self._read_ahead(listed for part in parts for listed in part.files(kind))
        for part in parts:
            for listed in part.files(kind):
                for value, where in self._file_lines(listed):
                    _check_entry(kind, value, where, part, listed.path)
                    yield Listed(part.jurisdiction, listed.path, value)

    def takedowns(self) -> tuple[Takedown, ...]:
        """Return the takedowns that takedowns.json records, oldest first; none without it.

        Raises:
            MirrorError: the file is not a texts-takedowns/1 document.
        """
        data = self.source.read(TAKEDOWNS)
        return () if data is None else parse_takedowns(data)
