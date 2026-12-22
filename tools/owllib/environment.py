"""owl setup: check what a contributor needs, fetch the pinned mirror, and build.

Setup checks that Lean is the version lean-toolchain pins and that Lake belongs to
it, and that the GitHub CLI is signed in. Where lean or lake is not on the PATH, it
says whether elan's bin folder holds it, since the shell that runs owl need not
have that folder on its PATH. It fetches the text mirror's pinned
commit into the cache, outside the repository, and checks every file of its
manifest against the pin. Then it builds the Lean package's default targets, Core
among them.
"""

from __future__ import annotations

import os
import re
import subprocess
from collections.abc import Callable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import mirror, pin, pinmove
from owllib.gitdata import Repository

TOOLCHAIN_FILE = "lean-toolchain"
TOOLCHAIN_RE = re.compile(r"leanprover/lean4:v(?P<version>[0-9]+\.[0-9]+\.[0-9]+)")
LEAN_RE = re.compile(r"Lean \(version (?P<version>[0-9]+\.[0-9]+\.[0-9]+)[,)]")
LAKE_RE = re.compile(r"Lake version (?P<version>\S+) \(Lean version (?P<lean>[0-9.]+)\)")
INSTALL_ELAN = "install elan, https://github.com/leanprover/elan"
INSTALL_GH = "install the GitHub CLI, https://cli.github.com, and run 'gh auth login'"
NOT_FOUND = 127
SHOWN_LINES = 20


class SetupError(Exception):
    """Something setup needs is missing or malformed."""


@dataclass(frozen=True)
class Result:
    """How a command ended, and what it printed."""

    status: int
    output: str


Runner = Callable[[Sequence[str], Path], Result]


def run(command: Sequence[str], cwd: Path) -> Result:
    """Run a command in a folder and return how it ended and what it printed."""
    try:
        completed = subprocess.run(
            list(command), cwd=cwd, capture_output=True, text=True, check=False
        )
    except FileNotFoundError:
        return Result(NOT_FOUND, f"{command[0]}: command not found")
    return Result(completed.returncode, completed.stdout + completed.stderr)


@dataclass(frozen=True)
class Step:
    """One thing setup checked or did, and how it went."""

    name: str
    ok: bool
    detail: str


def elan_bin(environ: Mapping[str, str]) -> Path:
    """Return the folder where elan keeps lean and lake: bin under ELAN_HOME, or ~/.elan/bin."""
    home = environ.get("ELAN_HOME")
    return (Path(home) if home else Path.home() / ".elan") / "bin"


def not_on_path(program: str, environ: Mapping[str, str]) -> str:
    """Say that lean or lake is not on the PATH, and where elan keeps it, if it does."""
    folder = elan_bin(environ)
    if any((folder / name).is_file() for name in (program, f"{program}.exe")):
        return (
            f"{program} is not on the PATH, but elan's bin folder holds it: "
            f"add {folder} to the PATH"
        )
    return f"{program} is not on the PATH, nor in elan's bin folder {folder}: {INSTALL_ELAN}"


def pinned_lean(root: Path) -> str:
    """Return the Lean version that lean-toolchain pins, such as 4.36.0.

    Raises:
        SetupError: the file is missing or does not name a Lean release.
    """
    try:
        text = (root / TOOLCHAIN_FILE).read_text(encoding="utf-8").strip()
    except FileNotFoundError as error:
        raise SetupError(f"{TOOLCHAIN_FILE} is missing") from error
    match = TOOLCHAIN_RE.fullmatch(text)
    if match is None:
        raise SetupError(f"{TOOLCHAIN_FILE} does not name a Lean release: {text!r}")
    return match["version"]


def check_lean(root: Path, runner: Runner = run, environ: Mapping[str, str] | None = None) -> Step:
    """Check that `lean` runs, in the version lean-toolchain pins."""
    try:
        wanted = pinned_lean(root)
    except SetupError as error:
        return Step("Lean", ok=False, detail=str(error))
    result = runner(("lean", "--version"), root)
    if result.status == NOT_FOUND:
        return Step(
            "Lean",
            ok=False,
            detail=not_on_path("lean", os.environ if environ is None else environ),
        )
    match = LEAN_RE.search(result.output)
    if result.status != 0 or match is None:
        return Step("Lean", ok=False, detail=f"'lean --version' failed: {result.output.strip()}")
    if match["version"] != wanted:
        return Step(
            "Lean",
            ok=False,
            detail=f"Lean {match['version']} runs here, but {TOOLCHAIN_FILE} pins {wanted}; "
            "run owl from the repository so that elan picks the pinned toolchain",
        )
    return Step("Lean", ok=True, detail=f"Lean {wanted}, the version {TOOLCHAIN_FILE} pins")


def check_lake(root: Path, runner: Runner = run, environ: Mapping[str, str] | None = None) -> Step:
    """Check that `lake` runs and belongs to the pinned Lean."""
    try:
        wanted = pinned_lean(root)
    except SetupError as error:
        return Step("Lake", ok=False, detail=str(error))
    result = runner(("lake", "--version"), root)
    if result.status == NOT_FOUND:
        return Step(
            "Lake",
            ok=False,
            detail=not_on_path("lake", os.environ if environ is None else environ),
        )
    match = LAKE_RE.search(result.output)
    if result.status != 0 or match is None:
        return Step("Lake", ok=False, detail=f"'lake --version' failed: {result.output.strip()}")
    if match["lean"] != wanted:
        return Step(
            "Lake", ok=False, detail=f"Lake {match['version']} belongs to Lean {match['lean']}"
        )
    return Step("Lake", ok=True, detail=f"Lake {match['version']}")


def check_github(root: Path, runner: Runner = run) -> Step:
    """Check that the GitHub CLI is installed and signed in to github.com."""
    status = runner(("gh", "auth", "status", "--hostname", "github.com"), root)
    if status.status == NOT_FOUND:
        return Step("GitHub", ok=False, detail=f"gh is not installed: {INSTALL_GH}")
    if status.status != 0:
        return Step("GitHub", ok=False, detail=f"gh is not signed in: {INSTALL_GH}")
    login = runner(("gh", "api", "user", "--jq", ".login"), root)
    name = login.output.strip() if login.status == 0 else ""
    return Step("GitHub", ok=True, detail=f"gh signed in as {name}" if name else "gh signed in")


def outside(root: Path, folder: Path) -> bool:
    """Say whether a folder lies outside the repository at `root`."""
    repository = root.resolve()
    target = folder.resolve()
    return target != repository and repository not in target.parents


def fetch_mirror(root: Path, cache: Path, url: str | None = None) -> Step:
    """Fetch the pinned mirror commit into the cache and check it against the pin."""
    try:
        pinned = pin.read(root)
    except pin.PinError as error:
        return Step("text mirror", ok=False, detail=str(error))
    if not pinned.is_set:
        return Step("text mirror", ok=False, detail=f"{pin.PIN_FILE} pins no mirror commit yet")
    if not outside(root, cache):
        return Step("text mirror", ok=False, detail=f"the cache {cache} is inside the repository")
    try:
        reader = mirror.open_pinned(pinned, cache=cache, url=url, fetch_missing=True)
        entries = reader.verify()
    except mirror.MirrorError as error:
        return Step("text mirror", ok=False, detail=str(error))
    return Step(
        "text mirror",
        ok=True,
        detail=f"{pinned.repo} at {pinned.commit[:12]}, every manifest file matches the pin "
        f"({entries} entries), in {mirror.cache_repository(cache, pinned.repo)}",
    )


def fetch_move(move: pinmove.Move, cache: Path, url: str | None = None) -> Step:
    """Fetch what the check of a move of the pin reads into the cache.

    First the mirror's main branch with its whole history, then both pins' commits,
    each checked against its pin's manifest hash. All come from the old pin's
    repository, from `url` or OWL_TEXTS_URL where given, with no credential. A pin of
    another repository has nothing fetched for it, and the new pin's commit is
    fetched only once main's history is seen to hold it, after the old one, so one
    that only a fork holds never is. Then the step fails, and the hash check says why.
    """
    if problems := pinmove.pin_problems(move):
        return Step("pin move", ok=False, detail=f"{problems[0]}; nothing is fetched for it")
    address = url or os.environ.get("OWL_TEXTS_URL") or move.old.url
    history = mirror.history_repository(cache, move.old.repo)
    try:
        main = mirror.fetch_main(history, address)
        if problems := pinmove.history_problems(move, history):
            return Step("pin move", ok=False, detail=f"{problems[0]}; it is not fetched")
        for pinned in (move.old, move.new):
            mirror.open_pinned(pinned, cache=cache, url=address, fetch_missing=True).manifest()
    except mirror.MirrorError as error:
        return Step("pin move", ok=False, detail=str(error))
    return Step(
        "pin move",
        ok=True,
        detail=f"the pin moves {move.shown}: both commits and main's history, at "
        f"{main[:12]}, fetched into {cache}",
    )


def fetch_for_move(repository: Repository, base: str, head: str, cache: Path) -> Step | None:
    """Fetch what the check of a move of the pin reads, when the change moves it.

    None when the change from `base` to `head` leaves texts-pin.toml as it was, and
    when a texts-pin.toml cannot be read, which the hash check reports.
    """
    try:
        move = pinmove.read_move(repository.tree(base), repository.tree(head))
    except pin.PinError:
        return None
    return None if move is None else fetch_move(move, cache)


def build(root: Path, runner: Runner = run) -> Step:
    """Build the Lean package's default targets."""
    result = runner(("lake", "build"), root)
    if result.status != 0:
        tail = "\n".join(result.output.strip().splitlines()[-SHOWN_LINES:])
        return Step("build", ok=False, detail=f"'lake build' failed:\n{tail}")
    return Step("build", ok=True, detail="lake build")


def setup(  # noqa: PLR0913  (each is one input of setup)
    root: Path,
    cache: Path,
    *,
    build_package: bool = True,
    runner: Runner = run,
    url: str | None = None,
    environ: Mapping[str, str] | None = None,
) -> list[Step]:
    """Run every step of setup and return how each went.

    The build is skipped when Lean or Lake is not ready, or when asked to. `environ`
    is where ELAN_HOME is read, the process's environment by default.
    """
    steps = [
        check_lean(root, runner, environ),
        check_lake(root, runner, environ),
        check_github(root, runner),
    ]
    steps.append(fetch_mirror(root, cache, url))
    if not build_package:
        steps.append(Step("build", ok=True, detail="skipped, as asked"))
    elif all(step.ok for step in steps[:2]):
        steps.append(build(root, runner))
    else:
        steps.append(Step("build", ok=False, detail="skipped: Lean or Lake is not ready"))
    return steps
