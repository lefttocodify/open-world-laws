"""Read commits as data, with git's plumbing commands only.

The checks read a pull request through this module, locally and in the trusted
verdict alike. It never checks out, merges or builds a commit: it lists trees,
compares them and reads blobs, so no hook, filter, text conversion or diff driver
that a commit could bring ever runs.
"""

from __future__ import annotations

import os
import re
import subprocess
from collections.abc import Iterable, Mapping
from dataclasses import dataclass
from functools import cached_property
from pathlib import Path

REGULAR = "100644"
EXECUTABLE = "100755"
SYMLINK = "120000"
SUBMODULE = "160000"
EMPTY_TREE = "4b825dc642cb6eb9a060e54bf8d69288fbee4904"
# The fields of each header `git cat-file --batch` writes: the name, the type and the size.
BATCH_FIELDS = 3
"""The id of a tree with no file, which git reads without storing it."""
REVISION_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9._/@{}^~-]*")
AUTHOR_RE = re.compile(r"author (?P<name>.*) <(?P<email>[^<>]*)> [0-9]+ [+-][0-9]{4}")


class GitError(Exception):
    """git failed, or gave something this module cannot read."""


def clean_environment(environ: Mapping[str, str] | None = None) -> dict[str, str]:
    """Return the environment with no variable whose name starts with GIT_.

    A git hook, and a command that `git rebase --exec` runs, inherit GIT_DIR,
    GIT_INDEX_FILE and others that name the repository being worked on. A git
    command run under them acts on that repository wherever it runs: `git init`
    in a scratch folder turns it into a bare repository, and `git config` there
    writes its configuration. So every git command of the tools and of their
    tests runs with this environment, and names the folder it works in.
    """
    source = os.environ if environ is None else environ
    return {name: value for name, value in source.items() if not name.startswith("GIT_")}


@dataclass(frozen=True)
class Change:
    """One path that differs between two commits."""

    status: str
    """A for added, D for deleted, M for modified, T for a change of file type."""
    path: str
    old_mode: str
    new_mode: str


@dataclass(frozen=True)
class Commit:
    """A commit's author and message."""

    sha: str
    parents: tuple[str, ...]
    author_name: str
    author_email: str
    message: str


@dataclass(frozen=True)
class Entry:
    """A file in a commit's tree."""

    mode: str
    blob: str


def decode(raw: bytes) -> str:
    """Decode a path as UTF-8, keeping bytes that are not as lone surrogates."""
    return raw.decode("utf-8", "surrogateescape")


class Repository:
    """A git repository, read with plumbing commands."""

    def __init__(self, root: Path) -> None:
        """Read the repository whose work tree or git folder is `root`."""
        self.root = root

    def git(self, *arguments: str, given: bytes | None = None) -> bytes:
        """Run git in the repository, with `given` on its input, and return what it prints.

        Raises:
            GitError: git failed.
        """
        environment = {**clean_environment(), "GIT_TERMINAL_PROMPT": "0", "GIT_OPTIONAL_LOCKS": "0"}
        result = subprocess.run(
            ["git", "-C", str(self.root), "--no-pager", *arguments],
            input=given,
            capture_output=True,
            check=False,
            env=environment,
        )
        if result.returncode != 0:
            message = result.stderr.decode("utf-8", "replace").strip()
            raise GitError(f"git {arguments[0]} failed: {message}")
        return result.stdout

    def resolve(self, revision: str) -> str:
        """Return the commit a revision names, as 40 hexadecimal characters.

        Raises:
            GitError: the revision names no commit.
        """
        if REVISION_RE.fullmatch(revision) is None:
            raise GitError(f"'{revision}' is not a revision")
        try:
            output = self.git("rev-parse", "--verify", "--quiet", f"{revision}^{{commit}}")
        except GitError as error:
            raise GitError(f"'{revision}' names no commit in {self.root}") from error
        return output.decode("ascii").strip()

    def merge_base(self, first: str, second: str) -> str:
        """Return the best common ancestor of two commits.

        Raises:
            GitError: they have none.
        """
        return self.git("merge-base", first, second).decode("ascii").strip()

    def changes(self, base: str, head: str) -> list[Change]:
        """Return every path that differs between two commits, without rename detection."""
        output = self.git(
            "diff-tree", "-r", "-z", "--no-renames", "--no-ext-diff", "--no-textconv", base, head
        )
        fields = output.split(b"\0")
        changes: list[Change] = []
        index = 0
        while index + 1 < len(fields) and fields[index]:
            header = fields[index].decode("ascii")
            if not header.startswith(":"):
                raise GitError(f"unexpected diff-tree output: {header!r}")
            old_mode, new_mode, _, _, status = header[1:].split(" ")
            changes.append(Change(status[:1], decode(fields[index + 1]), old_mode, new_mode))
            index += 2
        return changes

    def blobs(self, names: Iterable[str]) -> dict[str, bytes]:
        """Return the bytes of each blob named, all read by one `git cat-file --batch`.

        Raises:
            GitError: git failed, or a name is not a blob's.
        """
        wanted = sorted(set(names))
        if not wanted:
            return {}
        given = "".join(f"{name}\n" for name in wanted).encode("ascii")
        output = self.git("cat-file", "--batch", given=given)
        found: dict[str, bytes] = {}
        position = 0
        for name in wanted:
            end = output.find(b"\n", position)
            header = output[position:end].decode("ascii", "replace").split(" ")
            if end < 0 or len(header) != BATCH_FIELDS or header[:2] != [name, "blob"]:
                raise GitError(f"{name} is not a blob's name")
            start = end + 1
            size = int(header[2])
            found[name] = output[start : start + size]
            position = start + size + 1
        return found

    def commits(self, base: str, head: str) -> list[Commit]:
        """Return the commits reachable from head and not from base, oldest first."""
        listing = self.git("rev-list", "--reverse", f"{base}..{head}").decode("ascii").split()
        return [self.commit(sha) for sha in listing]

    def commit(self, sha: str) -> Commit:
        """Read one commit object.

        Raises:
            GitError: it is not a commit git can read.
        """
        raw = self.git("cat-file", "commit", sha)
        header, _, message = raw.partition(b"\n\n")
        parents: list[str] = []
        author: re.Match[str] | None = None
        for line in header.decode("utf-8", "replace").split("\n"):
            if line.startswith("parent "):
                parents.append(line.removeprefix("parent "))
            elif line.startswith("author "):
                author = AUTHOR_RE.fullmatch(line)
        if author is None:
            raise GitError(f"commit {sha} has no author that can be read")
        return Commit(
            sha,
            tuple(parents),
            author["name"],
            author["email"],
            message.decode("utf-8", "replace"),
        )

    def tree(self, commit: str) -> Tree:
        """Return the files of a commit."""
        return Tree(self, commit)

    def uncommitted(self) -> bool:
        """Say whether the work tree has changes that are not committed."""
        return bool(self.git("status", "--porcelain", "-z", "--untracked-files=normal").strip())


class Tree:
    """The files of one commit, read without a checkout."""

    def __init__(self, repository: Repository, commit: str) -> None:
        """List the files of `commit` in `repository`."""
        self.repository = repository
        self.commit = commit

    @cached_property
    def entries(self) -> dict[str, Entry]:
        """Map every path of the tree to its mode and blob."""
        listing = self.repository.git("ls-tree", "-r", "-z", "--full-tree", self.commit)
        entries: dict[str, Entry] = {}
        for record in listing.split(b"\0"):
            if not record:
                continue
            header, _, name = record.partition(b"\t")
            mode, _, blob = header.decode("ascii").split(" ")
            entries[decode(name)] = Entry(mode, blob)
        return entries

    def exists(self, path: str) -> bool:
        """Say whether the tree holds a file at `path`."""
        return path in self.entries

    def has_folder(self, folder: str) -> bool:
        """Say whether the tree holds any file below `folder`."""
        prefix = folder.rstrip("/") + "/"
        return any(path.startswith(prefix) for path in self.entries)

    def files(self, folder: str = "") -> list[str]:
        """Return every path below `folder`, or every path when it is empty, sorted."""
        prefix = folder.rstrip("/") + "/" if folder else ""
        return sorted(path for path in self.entries if path.startswith(prefix))

    def read(self, path: str) -> bytes | None:
        """Return the bytes of a regular file, or None when there is none at `path`."""
        entry = self.entries.get(path)
        if entry is None or entry.mode not in (REGULAR, EXECUTABLE):
            return None
        return self.repository.git("cat-file", "blob", entry.blob)
