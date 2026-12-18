"""Changed copies of the mirror fixtures, and a git repository of the mirror, for tests.

A test copies a fixture, changes it as a commit of the mirror would, or as none may,
with the helpers here, and seals it: each file of entries, each part and
manifest.json get their hashes and counts anew from the files, so that the reader
reads the copy whole, and the pin of the copy gives the new hash of its manifest.
MirrorRepository makes a git repository of such copies, one commit each, on the
main branch or on another, for the tests that fetch the mirror and read its history,
and `history` makes the one those tests share.
"""

from __future__ import annotations

import hashlib
import json
import shutil
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import mirror
from owllib.pin import Pin
from owllib.tests import owl_testing

REPO = "lefttocodify/open-world-texts"
PINNED_AT = "2026-12-15T09:00:00Z"
LISTS = ("snapshot_files", "norm_files", "capture_files", "cut_files", "note_files")
# The invented Zedland snapshots the shared history changes: section 3 of the Wage Act,
# which the example cell cites, and section 7, which its review lists.
WAGE = "ZZ/wage-act/3@2026-01-01.en.md"
SECTION_7 = "ZZ/wage-act/7@2026-01-01.en.md"
TAKEN_DOWN_ON = "2026-12-14"


def sha256(data: bytes) -> str:
    """Return the SHA-256 of some bytes, in hexadecimal."""
    return hashlib.sha256(data).hexdigest()


def read_lines(path: Path) -> list[dict[str, Any]]:
    """Read a file of entries: one JSON object a line."""
    return [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines()]


def write_lines(path: Path, values: list[dict[str, Any]]) -> None:
    """Write a file of entries as the mirror does: keys sorted, no spaces, one a line."""
    text = "".join(
        json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False) + "\n"
        for value in values
    )
    path.write_text(text, encoding="utf-8")


def seal(root: Path) -> str:
    """Give each file of entries, each part and manifest.json its hash anew; return the last.

    A file of entries a part lists and the copy no longer holds is left out of the part.
    """
    path = root / mirror.MANIFEST
    manifest = json.loads(path.read_text(encoding="utf-8"))
    for ref in manifest["jurisdictions"]:
        part_path = root / ref["path"]
        part = json.loads(part_path.read_text(encoding="utf-8"))
        for key in LISTS:
            if key not in part:
                continue
            part[key] = [item for item in part[key] if (root / item["path"]).is_file()]
            for item in part[key]:
                data = (root / item["path"]).read_bytes()
                item["file_sha256"] = sha256(data)
                item["entries"] = data.count(b"\n")
        data = (json.dumps(part, indent=2) + "\n").encode("utf-8")
        part_path.write_bytes(data)
        ref["file_sha256"] = sha256(data)
        ref["snapshots"] = sum(item["entries"] for item in part["snapshot_files"])
        ref["norms"] = sum(item["entries"] for item in part["norm_files"])
    data = (json.dumps(manifest, indent=2) + "\n").encode("utf-8")
    path.write_bytes(data)
    return sha256(data)


def entries_of(root: Path, kind: str, folder: str = "ZZ") -> list[Path]:
    """Return the files of entries of one kind in a jurisdiction's folder of the manifest."""
    return sorted((root / "manifest" / folder / kind).glob("*.jsonl"))


def edit_entry(root: Path, path: str, **fields: object) -> None:
    """Set fields of the entry of the snapshot at `path`."""
    folder = path.split("/", 1)[0]
    for file in entries_of(root, "snapshots", folder):
        values = read_lines(file)
        if any(value["path"] == path for value in values):
            write_lines(file, [{**v, **fields} if v["path"] == path else v for v in values])
            return
    raise AssertionError(f"no entry for {path}")


def without_fields(root: Path, path: str, *names: str) -> None:
    """Leave fields out of the entry of the snapshot at `path`."""
    folder = path.split("/", 1)[0]
    for file in entries_of(root, "snapshots", folder):
        values = read_lines(file)
        for value in values:
            if value["path"] == path:
                for name in names:
                    del value[name]
        write_lines(file, values)


def move_entry(root: Path, path: str, file: str) -> None:
    """Move the entry of the snapshot at `path` to the end of another file of entries."""
    folder = path.split("/", 1)[0]
    moved: list[dict[str, Any]] = []
    for listed in entries_of(root, "snapshots", folder):
        values = read_lines(listed)
        moved += [value for value in values if value["path"] == path]
        write_lines(listed, [value for value in values if value["path"] != path])
    assert moved, f"no entry for {path}"
    write_lines(root / file, [*read_lines(root / file), *moved])


def remove_snapshot(root: Path, path: str) -> None:
    """Remove a snapshot file and its entry, as no commit of the mirror may."""
    (root / path).unlink()
    folder = path.split("/", 1)[0]
    for file in entries_of(root, "snapshots", folder):
        values = [value for value in read_lines(file) if value["path"] != path]
        if values:
            write_lines(file, values)
        else:
            file.unlink()


def change_text(root: Path, path: str, old: bytes, new: bytes) -> None:
    """Change a snapshot's text, with every hash that names it, as no commit of the mirror may."""
    target = root / path
    data = target.read_bytes()
    text = mirror.split(data).text
    changed_text = text.replace(old, new)
    assert changed_text != text, f"{old!r} is not in {path}"
    front = data[: len(data) - len(text)].replace(
        sha256(text).encode("ascii"), sha256(changed_text).encode("ascii")
    )
    target.write_bytes(front + changed_text)
    edit_entry(
        root, path, text_sha256=sha256(changed_text), file_sha256=sha256(front + changed_text)
    )


def record_takedown(root: Path, path: str, day: str) -> None:
    """Add a takedown to the end of takedowns.json, as a commit that takes a text down does."""
    listed = root / mirror.TAKEDOWNS
    value: dict[str, Any] = (
        json.loads(listed.read_text(encoding="utf-8"))
        if listed.exists()
        else {"schema": mirror.TAKEDOWNS_SCHEMA, "takedowns": []}
    )
    value["takedowns"].append({"path": path, "date": day, "reason": "An invented example."})
    listed.write_text(json.dumps(value, indent=2) + "\n", encoding="utf-8")


def take_down(root: Path, path: str, day: str) -> None:
    """Take a snapshot's text down as the mirror's contract says a commit does it.

    The file keeps its front matter byte for byte, its entry gives the day, the list
    records it, and every note of its provision loses its words.
    """
    target = root / path
    data = target.read_bytes()
    kept = data[: len(data) - len(mirror.split(data).text)]
    target.write_bytes(kept)
    edit_entry(root, path, taken_down=day, file_sha256=sha256(kept))
    record_takedown(root, path, day)
    key = mirror.parse_snapshot_path(path)
    for file in entries_of(root, "notes", path.split("/", 1)[0]):
        values = read_lines(file)
        for value in values:
            if (value["jurisdiction"], value["provision"]) == (key.jurisdiction, key.provision):
                value["notes"] = [{**note, "text": None} for note in value["notes"]]
        write_lines(file, values)


def pin_of(commit: str, manifest_sha256: str, repo: str = REPO) -> Pin:
    """Return a pin of a commit of the mirror, with the hash of its manifest."""
    return Pin(repo, commit, manifest_sha256, PINNED_AT)


def pin_text(pinned: Pin) -> str:
    """Write a pin as texts-pin.toml holds it."""
    return (
        'schema = "texts-pin/1"\n'
        f'repo = "{pinned.repo}"\n'
        f'commit = "{pinned.commit}"\n'
        f'manifest_sha256 = "{pinned.manifest_sha256}"\n'
        f'pinned_at = "{pinned.pinned_at}"\n'
    )


class MirrorRepository:
    """A git repository of the mirror, made of copies of the fixtures, one commit each."""

    def __init__(self, folder: Path) -> None:
        """Make the repository, empty, in `folder`."""
        self.root = owl_testing.init(folder)
        self.url = self.root.as_uri()

    def commit(
        self, source: Path, message: str, *, parent: str | None = None, branch: str = "main"
    ) -> str:
        """Commit what `source` holds, in place of all the repository holds, on a branch.

        The commit's parent is `parent`, or none for the first commit; the branch then
        names the new commit.
        """
        if parent is not None:
            owl_testing.git(self.root, "checkout", "--quiet", "-B", branch, parent)
            owl_testing.git(self.root, "rm", "-r", "--quiet", "--cached", ".")
        for item in self.root.iterdir():
            if item.is_dir() and item.name != ".git":
                shutil.rmtree(item)
            elif item.is_file():
                item.unlink()
        shutil.copytree(source, self.root, dirs_exist_ok=True)
        owl_testing.git(self.root, "add", "--all")
        owl_testing.git(self.root, "commit", "--quiet", "--no-verify", "-m", message)
        return owl_testing.git(self.root, "rev-parse", "HEAD").strip()


@dataclass(frozen=True)
class History:
    """A git repository of the mirror, the pin of each of its commits, and their copies."""

    remote: MirrorRepository
    pins: dict[str, Pin]
    copies: dict[str, Path]


def history(folder: Path) -> History:
    """Make the mirror's history the move tests share, in `folder`.

    Main runs from "old", the fixture, to "grown", the fixture with markers, then to
    "missing", which lacks SECTION_7, "changed", whose WAGE says another amount, and
    "taken down", where WAGE is taken down on TAKEN_DOWN_ON, each from the one before.
    "fork" holds what "grown" holds, in a commit off "old" that only a branch other
    than main holds, as a fork would.
    """
    remote = MirrorRepository(folder / "remote")
    copies: dict[str, Path] = {
        "old": owl_testing.copy_fixture(folder / "old"),
        "grown": owl_testing.copy_fixture(folder / "grown", owl_testing.MARKERS),
        "missing": owl_testing.copy_fixture(folder / "missing"),
        "changed": owl_testing.copy_fixture(folder / "changed"),
        "taken down": owl_testing.copy_fixture(folder / "taken down"),
    }
    remove_snapshot(copies["missing"], SECTION_7)
    change_text(copies["changed"], WAGE, b"12.50", b"13.50")
    take_down(copies["taken down"], WAGE, TAKEN_DOWN_ON)
    hashes = {name: seal(root) for name, root in copies.items()}
    pins: dict[str, Pin] = {}
    parent: str | None = None
    for name, root in copies.items():
        parent = remote.commit(root, f"the mirror, {name}", parent=parent)
        pins[name] = pin_of(parent, hashes[name])
    fork = remote.commit(
        copies["grown"], "a fork's commit", parent=pins["old"].commit, branch="fork"
    )
    pins["fork"] = pin_of(fork, hashes["grown"])
    return History(remote, pins, copies)
