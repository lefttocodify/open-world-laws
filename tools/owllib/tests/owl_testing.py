"""What the tests of owllib share: the mirror fixture, small git repositories and worlds.

fixtures/texts/ holds the invented Zedland files of the real text mirror, copied
byte for byte from the commit below: manifest.json, the manifest's parts and files
of entries for ZZ and ZZ/harbour, and the six snapshot files they list. Tests read
it at its own pin, FIXTURE_PIN, and never at the one in texts-pin.toml, which moves.
"""

from __future__ import annotations

import os
import shutil
import subprocess
from collections.abc import Mapping, Sequence
from pathlib import Path

from owllib import ids
from owllib.pin import Pin

TOOLS = Path(__file__).resolve().parents[2]

FIXTURE = Path(__file__).resolve().parent / "fixtures" / "texts"
# The mirror commit the fixture was copied from, and the SHA-256 of its manifest.json.
FIXTURE_COMMIT = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
FIXTURE_MANIFEST_SHA256 = "da3f00da6b3cb7946dd3d3aa817806f17e40a57f8a29b23acd7e5c32527701a3"
FIXTURE_PIN = Pin(
    repo="lefttocodify/open-world-texts",
    commit=FIXTURE_COMMIT,
    manifest_sha256=FIXTURE_MANIFEST_SHA256,
    pinned_at="2026-12-10T04:18:58Z",
)
SNAPSHOTS = (
    "ZZ/wage-act/3@2026-01-01.en.md",
    "ZZ/wage-act/3@2026-01-01.fr.md",
    "ZZ/wage-act/3@2027-01-01.en.md",
    "ZZ/wage-act/4@2026-01-01.en.md",
    "ZZ/wage-act/5@2026-07-01.en.md",
    "ZZ--harbour/wage-bylaw/2@2026-07-01.en.md",
)
AUTHOR = "Test Author"
AUTHOR_EMAIL = "test@example.org"


def git(root: Path, *arguments: str, env: dict[str, str] | None = None) -> str:
    """Run git in a test repository and return what it prints."""
    environment = {
        **os.environ,
        "GIT_AUTHOR_NAME": AUTHOR,
        "GIT_AUTHOR_EMAIL": AUTHOR_EMAIL,
        "GIT_COMMITTER_NAME": AUTHOR,
        "GIT_COMMITTER_EMAIL": AUTHOR_EMAIL,
        "GIT_AUTHOR_DATE": "2026-12-09T09:00:00Z",
        "GIT_COMMITTER_DATE": "2026-12-09T09:00:00Z",
        **(env or {}),
    }
    environment.pop("GIT_DIR", None)
    return subprocess.run(
        ["git", "-c", "commit.gpgsign=false", "-c", "init.defaultBranch=main", *arguments],
        cwd=root,
        env=environment,
        check=True,
        capture_output=True,
        text=True,
    ).stdout


def init(root: Path) -> Path:
    """Create an empty git repository at `root` and return it."""
    root.mkdir(parents=True, exist_ok=True)
    git(root, "init", "--quiet")
    return root


def write(root: Path, files: Mapping[str, bytes | str | None]) -> None:
    """Write files under `root`; None removes one."""
    for path, content in files.items():
        target = root / path
        if content is None:
            target.unlink()
            continue
        target.parent.mkdir(parents=True, exist_ok=True)
        if isinstance(content, str):
            target.write_text(content, encoding="utf-8")
        else:
            target.write_bytes(content)


def commit(root: Path, files: Mapping[str, bytes | str | None], message: str) -> str:
    """Write files, commit them all, and return the new commit."""
    write(root, files)
    git(root, "add", "--all")
    git(root, "commit", "--quiet", "--allow-empty", "--no-verify", "-m", message)
    return git(root, "rev-parse", "HEAD").strip()


def copy_fixture(target: Path) -> Path:
    """Copy the mirror fixture to `target` and return it."""
    shutil.copytree(FIXTURE, target)
    return target


def make_world(
    root: Path,
    *,
    places: Mapping[str, bool] | None = None,
    topics: Sequence[str] = ("labor.minimum-wage", "gov.head-of-state.term-limit"),
    blocked: Mapping[str, Sequence[str]] | None = None,
    merged: Sequence[str] = (),
) -> Path:
    """Write a small world under `root`: registry entries, topics and merged cells."""
    files: dict[str, str | bytes | None] = {}
    for place, own_law in (places or {"ZZ": True, "ZZ/harbour": True, "AQ": False}).items():
        blocks = "".join(
            f'\n[[blocked]]\ntopic = "{topic}"\nreason = "No source the mirror can import."\n'
            for topic in (blocked or {}).get(place, ())
        )
        files[ids.registry_path(place)] = (
            f'schema = "jurisdiction/1"\nid = "{place}"\n'
            f"own_law = {'true' if own_law else 'false'}\n{blocks}"
        )
    for topic in topics:
        files[ids.topic_module(topic, 1)] = "-- a topic\n"
    for cell in merged:
        files[f"{ids.cell_folder(cell)}/{ids.CELL_FILE}"] = f'id = "{cell}"\n'
    write(root, files)
    return root
