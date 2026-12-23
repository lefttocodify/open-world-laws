"""What the tests of owllib share: the mirror fixtures, small git repositories and worlds.

fixtures/texts/ holds the invented Zedland files of the real text mirror, copied
byte for byte from the commit below: manifest.json, the manifest's parts and files
of entries for ZZ and ZZ/harbour, and the thirty snapshot files they list. Its parts
follow texts-manifest-jurisdiction/2, so its lines follow texts-snapshot-entry/2 and
texts-capture-entry/1. One of its snapshots was taken down, and holds its front
matter only. Tests read it at its own pin, FIXTURE_PIN, and never at the one in
texts-pin.toml, which moves.

fixtures/texts-82fc4de/ holds the same files as the mirror held them at commit
82fc4de, with six snapshot files. Its parts follow texts-manifest-jurisdiction/1, and
its lines texts-snapshot-entry/1: it shows that the reader still reads the first
versions.

fixtures/texts-markers/ holds the files of fixtures/texts and ten snapshot files
more, with its parts moved to texts-manifest-jurisdiction/5, as the mirror's own are
at commit 1a74568; its lines follow texts-snapshot-entry/4, texts-norm-entry/2 and
texts-cut-entry/2, and those written under the versions before still read. Three of
the ten are Zedland's archives-act/6, copied byte for byte from commit da24ebd, with
the lines that list them there: a wording, a marker, then a wording. A file of cut
entries is copied from that commit too: the record of the Archives Act, ZZ-A-2024-12,
which lists the wording of archives-act/6 that the marker stands for, which the page
gives for 2026-01-01, and archives-act/7, which the cut left out whole. Five are the
Lighthouses Act, ZZ-A-1976-5, copied byte for byte from commit 1a74568 with the lines
that list them there, its norm entry and its cut entry: a norm held as its gazette
first published it. lighthouses-act/1 is a wording, then a marker from the day of the
change its record lists; lighthouses-act/2 is a marker from the norm's first day,
which a correction of errors corrected; and lighthouses-act/3 is a wording, then a
marker from the day of its repeal. Two snapshot files were made up for these tests
and are in no commit of the mirror: archives-act/8, a wording, then a marker as its
last version, which the record does not list. No commit of the mirror holds the whole
fixture, so its pin names the commit it was last moved to, with the hash of its own
manifest.json.

fixtures/texts-notes/ holds a version 6 manifest for four of the snapshots in
texts-markers, their norms and the note entry for wage-act/3, from the mirror's
invented Zedland at f598589. Two entries give a made-up requester, one with
first_published and one without. The tests add the requester to temporary copies
of those files. The fixture has its own hashes.
"""

from __future__ import annotations

import shutil
import subprocess
from collections.abc import Mapping, Sequence
from pathlib import Path

from owllib import ids
from owllib.gitdata import clean_environment
from owllib.pin import Pin

TOOLS = Path(__file__).resolve().parents[2]

FIXTURES = Path(__file__).resolve().parent / "fixtures"


def snapshot_files(root: Path) -> tuple[str, ...]:
    """Return the paths of the snapshot files in a copy of the mirror, sorted."""
    return tuple(sorted(path.relative_to(root).as_posix() for path in root.rglob("*@*.md")))


FIXTURE = FIXTURES / "texts"
# The mirror commit the fixture was copied from, and the SHA-256 of its manifest.json.
FIXTURE_COMMIT = "349d05dd4997067a55c2ba55bd432cf75f4877df"
FIXTURE_MANIFEST_SHA256 = "a84854cc38e1d0bc3f2d435eea4c177453e748671145099c1c7acee8589c5d85"
FIXTURE_PIN = Pin(
    repo="lefttocodify/open-world-texts",
    commit=FIXTURE_COMMIT,
    manifest_sha256=FIXTURE_MANIFEST_SHA256,
    pinned_at="2026-12-10T13:19:31Z",
)
SNAPSHOTS = snapshot_files(FIXTURE)
# Registry entries, by path, that list the publishers of the fixture's texts, as a world
# needs where every check runs: the publisher check reads each text against them.
FIXTURE_REGISTRY = {
    "OWL/World/ZZ/jurisdiction.toml": (
        'schema = "jurisdiction/1"\nid = "ZZ"\n\n[[publishers]]\n'
        'name = "Zedland Office of Legislation"\ntier = "official"\n'
        'domains = ["laws.zz.example"]\nlicence = "cc-by-4.0"\n'
    ),
    "OWL/World/ZZ/Harbour/jurisdiction.toml": (
        'schema = "jurisdiction/1"\nid = "ZZ/harbour"\n\n[[publishers]]\n'
        'name = "Harbour City Council"\ntier = "official"\n'
        'domains = ["council.harbour.zz.example"]\nlicence = "cc-by-4.0"\n'
    ),
}
# The snapshot whose text was taken down, and the day.
TAKEN_DOWN = "ZZ/archives-act/4@2024-07-01.en.md"
TAKEN_DOWN_ON = "2026-12-10"

# The copy from commit 82fc4de1e09ea3b97150933a5ac86d7c1c0a1284, in the first versions.
FIRST_VERSIONS = FIXTURES / "texts-82fc4de"
FIRST_VERSIONS_MANIFEST_SHA256 = "da3f00da6b3cb7946dd3d3aa817806f17e40a57f8a29b23acd7e5c32527701a3"
FIRST_VERSIONS_SNAPSHOTS = snapshot_files(FIRST_VERSIONS)

# The fixture with markers, cut entries and first-published wordings, in version 5,
# made from commits da24ebd and 1a74568 and fixtures/texts.
MARKERS = FIXTURES / "texts-markers"
MARKERS_MANIFEST_SHA256 = "2fb86fda5600edef17edd92d34339c3f70e9f93e3428db6a50128618985015e0"
MARKERS_PIN = Pin(
    repo="lefttocodify/open-world-texts",
    commit="1a74568e4c3db6a26e34649345a2cf99fe8ce8f0",
    manifest_sha256=MARKERS_MANIFEST_SHA256,
    pinned_at="2026-12-11T17:00:00Z",
)
MARKERS_SNAPSHOTS = snapshot_files(MARKERS)

# A marker between two wordings of archives-act/6, and the wordings on either side.
BEFORE_MARKER = "ZZ/archives-act/6@2024-07-01.en.md"
MARKER = "ZZ/archives-act/6@2025-07-01.en.md"
AFTER_MARKER = "ZZ/archives-act/6@2026-01-01.en.md"
# A wording of archives-act/8, and the marker that is its last version.
BEFORE_LAST_MARKER = "ZZ/archives-act/8@2024-07-01.en.md"
LAST_MARKER = "ZZ/archives-act/8@2026-07-01.en.md"
# The Archives Act, whose record lists the wording a marker stands for, and the section
# that its cut left out whole.
ARCHIVES_ACT = "ZZ-A-2024-12"
LEFT_OUT_WHOLE = "archives-act/7"
# The Lighthouses Act, held as its gazette first published it: section 1, on keepers,
# a wording until the marker from the day of the change its record lists; section 2, a
# marker from the first day, which a correction of errors corrected; and section 3, on
# fog signals, a wording until the marker from the day its repeal took effect.
LIGHTHOUSES_ACT = "ZZ-A-1976-5"
KEEPERS = "ZZ/lighthouses-act/1@1976-03-01.en.md"
KEEPERS_CHANGED = "ZZ/lighthouses-act/1@1982-05-10.en.md"
CORRECTED = "ZZ/lighthouses-act/2@1976-03-01.en.md"
FOG_SIGNALS = "ZZ/lighthouses-act/3@1976-03-01.en.md"
FOG_SIGNALS_REPEALED = "ZZ/lighthouses-act/3@1990-01-01.en.md"

NOTES = FIXTURES / "texts-notes"
NOTES_MANIFEST_SHA256 = "3be0b2f2223910b6d29ed307da6f110e893846e0b771088dae54201c68a4dd33"

AUTHOR = "Test Author"
AUTHOR_EMAIL = "test@example.org"
# Reports of the lint, from the examples of its contract: one that passed, and one that
# found three problems in an annual-leave cell.
LINT_PASSED = TOOLS / "schemas" / "examples" / "lint-report.json"
LINT_REJECTED = TOOLS / "schemas" / "examples" / "lint-report-rejected.json"
LINT_REJECTED_CELL = "OWL/World/ZZ/Cells/LaborAnnualLeave"


GIT = ("git", "-c", "commit.gpgsign=false", "-c", "init.defaultBranch=main")


def git(root: Path, *arguments: str, env: dict[str, str] | None = None) -> str:
    """Run git on the test repository in `root`, with no inherited GIT_ variable."""
    environment = {
        **clean_environment(),
        "GIT_AUTHOR_NAME": AUTHOR,
        "GIT_AUTHOR_EMAIL": AUTHOR_EMAIL,
        "GIT_COMMITTER_NAME": AUTHOR,
        "GIT_COMMITTER_EMAIL": AUTHOR_EMAIL,
        "GIT_AUTHOR_DATE": "2026-12-09T09:00:00Z",
        "GIT_COMMITTER_DATE": "2026-12-09T09:00:00Z",
        **(env or {}),
    }
    return subprocess.run(
        [*GIT, "-C", str(root), *arguments],
        cwd=root,
        env=environment,
        check=True,
        capture_output=True,
        text=True,
    ).stdout


def init(root: Path) -> Path:
    """Create an empty git repository at `root` and return it.

    After a commit, git starts its upkeep in the background, which can still be writing
    to the repository while a test removes it. The test repositories turn it off.
    """
    root.mkdir(parents=True, exist_ok=True)
    git(root, "init", "--quiet", str(root))
    git(root, "config", "maintenance.auto", "false")
    git(root, "config", "gc.auto", "0")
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


def copy_fixture(target: Path, source: Path = FIXTURE) -> Path:
    """Copy a mirror fixture, fixtures/texts unless another is named, to `target`."""
    shutil.copytree(source, target)
    return target


def make_world(  # noqa: PLR0913  (each is one part of the world)
    root: Path,
    *,
    places: Mapping[str, bool] | None = None,
    topics: Sequence[str] = ("labor.minimum-wage", "gov.head-of-state.term-limit"),
    blocked: Mapping[str, Sequence[str]] | None = None,
    merged: Sequence[str] = (),
    guides: Sequence[str] = (),
    publishers: Sequence[str] | None = None,
) -> Path:
    """Write a small world under `root`: registry entries, topics, merged cells and guides.

    `guides` lists the places that have a source guide, and `publishers` those whose
    entry records a publisher, by default the same places. A place with law of its own
    that lacks either must be opened first.
    """
    recorded = guides if publishers is None else publishers
    files: dict[str, str | bytes | None] = {}
    for place, own_law in (places or {"ZZ": True, "ZZ/harbour": True, "AQ": False}).items():
        blocks = "".join(
            f'\n[[blocked]]\ntopic = "{topic}"\nreason = "No source the mirror can import."\n'
            for topic in (blocked or {}).get(place, ())
        )
        publisher = (
            '\n[[publishers]]\nname = "The Gazette"\ntier = "official"\n'
            'domains = ["gazette.example"]\nlicence = "cc-by-4.0"\n'
            if place in recorded
            else "publishers = []\n"
        )
        files[ids.registry_path(place)] = (
            f'schema = "jurisdiction/1"\nid = "{place}"\n'
            f"own_law = {'true' if own_law else 'false'}\n{publisher}{blocks}"
        )
    for topic in topics:
        files[ids.topic_module(topic, 1)] = "-- a topic\n"
    for cell in merged:
        files[f"{ids.cell_folder(cell)}/{ids.CELL_FILE}"] = f'id = "{cell}"\n'
    for place in guides:
        files[f"{ids.jurisdiction_folder(place)}/SOURCES.md"] = f"# {place}: source guide\n"
    write(root, files)
    return root


class Sentinel:
    """A repository with a linked worktree, which no test may change.

    A git hook in the worktree inherits `variables()`; `files()` is everything a
    stray git command could change.
    """

    def __init__(self, folder: Path) -> None:
        self.main = folder / "main"
        self.tree = folder / "tree"
        init(self.main)
        git(self.main, "commit", "--quiet", "--allow-empty", "--message", "sentinel")
        git(self.main, "worktree", "add", "--quiet", "--detach", str(self.tree))
        self.git_dir = Path(git(self.tree, "rev-parse", "--absolute-git-dir").strip())

    def variables(self) -> dict[str, str]:
        """Return what a git hook in the sentinel's worktree inherits."""
        return {
            "GIT_DIR": str(self.git_dir),
            "GIT_WORK_TREE": str(self.tree),
            "GIT_INDEX_FILE": str(self.git_dir / "index"),
        }

    def files(self) -> dict[str, bytes]:
        """Return every file of the sentinel's git folder, with its contents."""
        folder = self.main / ".git"
        return {
            path.relative_to(folder).as_posix(): path.read_bytes()
            for path in sorted(folder.rglob("*"))
            if path.is_file()
        }


def fake_proc(folder: Path, peaks: Mapping[str, int], *, root: str = "/work") -> Path:
    """Write a stand-in for Linux's /proc in `folder`, and return it.

    It holds this process's own status, so that a sampler finds /proc there, and, for
    each module in `peaks`, from its source path, a Lean process that compiles it as
    Lake runs it, in a package at `root`, at that peak, in MiB.
    """
    (folder / "self").mkdir(parents=True)
    (folder / "self" / "status").write_text("Name:\tpython3\nVmHWM:\t  10240 kB\n")
    for number, (module, peak) in enumerate(sorted(peaks.items()), start=100):
        process = folder / str(number)
        process.mkdir()
        compiled = f"{root}/.lake/build/lib/lean/{module.removesuffix('.lean')}.olean"
        arguments = ["lean", f"{root}/{module}", "-o", compiled, "-i", "x.ilean", "--json"]
        (process / "comm").write_text("lean\n")
        (process / "cmdline").write_bytes(b"\0".join(part.encode() for part in arguments) + b"\0")
        (process / "status").write_text(f"Name:\tlean\nVmHWM:\t{peak * 1024:>9} kB\n")
    return folder
