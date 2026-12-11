"""Run the repository's checks the way CI runs them.

    python tools/ci/checks.py tests
        Run every unit-test folder under tools/, each in its own interpreter.

    python tools/ci/checks.py replay --range BASE..HEAD [--image IMAGE]
        Check out each commit of the range in turn, oldest first, and run there the
        lint, the unit tests and, where the commit has a Lake package, the Lean lint
        where the commit has one, the build, then, where the package declares the
        owl-audit program, Lean's kernel over the compiled modules, the axiom
        audit and the compiled-code audit. The build runs only once the Lean lint
        passed. With --image the Lean steps run in that container image, with no
        network; without it, `lake exe owl-audit lint`, `lake build --wfail`,
        `lake exe owl-audit kernel`, `lake exe owl-audit axioms` and `lake exe
        owl-audit code` run on this machine.

    python tools/ci/checks.py pull --cache FOLDER [--mirror FOLDER] [--lint-report FILE]
        Run owl check on the pull request of the event, as the check stage does: for
        the kind its description declares, from where it left its base to its head,
        against the pinned mirror, which it fetches into the cache first, or reads
        from a checkout of it with --mirror. What the lint found comes from the
        report the build job wrote, with --lint-report; without it, the lint runs
        here. It reads the pull request from the event file GitHub writes,
        GITHUB_EVENT_PATH.

A pull request is replayed so that a commit which does not stand on its own fails.
Ranges longer than REPLAY_LIMIT commits are not replayed, with a notice.
"""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
import tempfile
import tomllib
from collections.abc import Callable, Mapping, Sequence
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from owllib import checks as owl_checks
from owllib import cli, compiled, environment, verdict
from owllib.checks.base import Context
from owllib.gitdata import GitError, Repository, clean_environment

REPLAY_LIMIT = 30
LINT = ("uvx", "--python", "3.12", "pre-commit", "run", "--all-files", "--show-diff-on-failure")
LAKE_BUILD = ("lake", "build", "--wfail")
LAKE_FILES = ("lakefile.toml", "lakefile.lean")
AUDIT_PROGRAM = "owl-audit"
AXIOM_AUDIT = ("lake", "exe", AUDIT_PROGRAM, "axioms")
CODE_AUDIT = ("lake", "exe", AUDIT_PROGRAM, "code")
LEAN_LINT = ("lake", "exe", AUDIT_PROGRAM, "lint")
KERNEL_CHECK = ("lake", "exe", AUDIT_PROGRAM, "kernel")
LINT_SOURCE = "OWL/Audit/Lint.lean"

Runner = Callable[[Sequence[str], Path], int]


def run(command: Sequence[str], cwd: Path) -> int:
    """Run a command in a folder, let it print, and return its exit status.

    It runs with no GIT_ variable, so that unit tests started from a git hook or
    `git rebase --exec` never reach the repository they run in.
    """
    sys.stdout.flush()
    return subprocess.run(list(command), cwd=cwd, check=False, env=clean_environment()).returncode


def git(root: Path, *arguments: str) -> str:
    """Run git on the repository in a folder, with no GIT_ variable, and return what it prints."""
    return subprocess.run(
        ["git", "-C", str(root), *arguments],
        check=True,
        capture_output=True,
        text=True,
        env=clean_environment(),
    ).stdout


def test_folders(root: Path) -> list[Path]:
    """Return every folder named `tests` under tools/ that holds test files, in order."""
    return sorted(
        folder
        for folder in (root / "tools").rglob("tests")
        if folder.is_dir() and any(folder.glob("test_*.py"))
    )


def run_tests(root: Path, runner: Runner = run) -> list[str]:
    """Run each test folder in its own interpreter and return the folders that failed."""
    failed: list[str] = []
    for folder in test_folders(root):
        name = folder.relative_to(root).as_posix()
        print(f"::group::Unit tests in {name}")
        status = runner((sys.executable, "-m", "unittest", "discover", "-s", name), root)
        print("::endgroup::")
        if status != 0:
            failed.append(name)
    return failed


def has_lake_package(root: Path) -> bool:
    """Return whether the folder holds a Lake package."""
    return any((root / name).is_file() for name in LAKE_FILES)


def has_audit(root: Path) -> bool:
    """Return whether the Lake package in the folder declares the owl-audit program."""
    path = root / "lakefile.toml"
    if not path.is_file():
        return False
    try:
        config = tomllib.loads(path.read_text(encoding="utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError):
        return False
    programs = config.get("lean_exe", [])
    return isinstance(programs, list) and any(
        isinstance(program, dict) and program.get("name") == AUDIT_PROGRAM for program in programs
    )


def has_lint(root: Path) -> bool:
    """Return whether the package's audit program has the Lean lint."""
    return has_audit(root) and (root / LINT_SOURCE).is_file()


def build_command(
    root: Path, image: str | None, command: Sequence[str] = LAKE_BUILD
) -> tuple[str, ...]:
    """Return the command that runs a Lake command, by default the build, in `root`.

    With an image, the command runs in a container with no network, as the current
    user, with the folder mounted at /work.
    """
    if image is None:
        return tuple(command)
    return (
        "docker",
        "run",
        "--rm",
        "--network",
        "none",
        "--user",
        f"{os.getuid()}:{os.getgid()}",
        "--volume",
        f"{root.resolve()}:/work",
        "--workdir",
        "/work",
        image,
        *command,
    )


def check_tree(root: Path, image: str | None, runner: Runner = run) -> list[str]:
    """Run the lint, the unit tests, the Lean lint, the build and its re-check in one checkout.

    The Lean lint reads the Lean files before anything builds them, and the build
    runs only once it passed. After a build that passed, where the package declares
    the audit program, the library folder must hold only the package's compiled
    files, then Lean's kernel replays them and the axiom audit runs. Return what
    failed.
    """
    failed: list[str] = []
    if runner(LINT, root) != 0:
        failed.append("lint")
    failed.extend(f"unit tests in {name}" for name in run_tests(root, runner))
    audit = has_audit(root)
    if not has_lake_package(root):
        print("::notice::No Lake package at this commit, so there is nothing to build.")
    elif has_lint(root) and runner(build_command(root, image, LEAN_LINT), root) != 0:
        failed.append("Lean lint")
    elif runner(build_command(root, image), root) != 0:
        failed.append("build")
    elif audit and (problems := compiled.library_problems(root)):
        for problem in problems:
            print(f"::error::{problem}")
        failed.append("library folder")
    elif audit and runner(build_command(root, image, KERNEL_CHECK), root) != 0:
        failed.append("kernel check")
    elif audit and runner(build_command(root, image, AXIOM_AUDIT), root) != 0:
        failed.append("axiom audit")
    elif audit and runner(build_command(root, image, CODE_AUDIT), root) != 0:
        failed.append("compiled-code audit")
    return failed


def replay(root: Path, revisions: str, image: str | None, runner: Runner = run) -> int:
    """Check every commit of a range on its own and return the number that failed."""
    commits = git(root, "rev-list", "--reverse", revisions).split()
    if not commits:
        print(f"::notice::No commits in {revisions}; nothing to replay.")
        return 0
    if len(commits) > REPLAY_LIMIT:
        print(
            f"::notice title=Replay skipped::{len(commits)} commits is more than "
            f"{REPLAY_LIMIT}, so they were not checked one by one."
        )
        return 0
    failures = 0
    with tempfile.TemporaryDirectory(prefix="replay-") as temporary:
        for commit in commits:
            subject = git(root, "log", "-n", "1", "--format=%s", commit).strip()
            tree = Path(temporary) / commit
            git(root, "worktree", "add", "--detach", "--quiet", str(tree), commit)
            try:
                print(f"::group::{commit[:12]} {subject}")
                failed = check_tree(tree, image, runner)
                print("::endgroup::")
            finally:
                git(root, "worktree", "remove", "--force", str(tree))
            if failed:
                failures += 1
                print(f"::error::{commit[:12]} {subject}: {', '.join(failed)} failed")
            else:
                print(f"{commit[:12]} {subject}: passed")
    return failures


def check_pull(
    root: Path,
    environ: Mapping[str, str],
    cache: Path,
    mirror: Path | None = None,
    lint_report: Path | None = None,
) -> int:
    """Run owl check on the pull request of the event, for the kind it declares."""
    try:
        event = json.loads(Path(environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
        pull = event["pull_request"]
        body, base, head = pull.get("body") or "", pull["base"]["sha"], pull["head"]["sha"]
        repository = Repository(root)
        head = repository.resolve(str(head))
        base = repository.merge_base(repository.resolve(str(base)), head)
    except (OSError, ValueError, KeyError, TypeError, AttributeError, GitError) as error:
        print(f"::error::The event names no pull request that can be read: {error}")
        return 1
    kind, declared = verdict.declared_kind(str(body))
    if mirror is None:
        print(environment.fetch_mirror(root, cache).detail)
    print(f"Kind: {kind}" + ("" if declared else ", since the description declares none"))
    context = Context(
        root,
        repository,
        base,
        head,
        kind=kind,
        cache=cache,
        mirror_folder=mirror,
        lint_report=lint_report,
    )
    return cli.report(owl_checks.run(context))


def main(argv: list[str] | None = None) -> int:
    """Run the command named on the command line and return the exit status."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("tests", help="run every unit-test folder under tools/")
    replay_parser = commands.add_parser("replay", help="check each commit of a range")
    replay_parser.add_argument("--range", dest="revisions", required=True, help="BASE..HEAD")
    replay_parser.add_argument("--image", help="build in this container image")
    pull_parser = commands.add_parser("pull", help="run owl check on the event's pull request")
    pull_parser.add_argument("--cache", type=Path, required=True, help="where to keep the mirror")
    pull_parser.add_argument("--mirror", type=Path, help="read the mirror from this folder")
    pull_parser.add_argument("--lint-report", type=Path, help="the report the lint wrote")
    arguments = parser.parse_args(argv)
    root = Path(git(Path.cwd(), "rev-parse", "--show-toplevel").strip())
    if arguments.command == "tests":
        failed = run_tests(root)
        for name in failed:
            print(f"::error::Unit tests failed in {name}")
        return 1 if failed else 0
    if arguments.command == "pull":
        return check_pull(
            root, os.environ, arguments.cache, arguments.mirror, arguments.lint_report
        )
    return 1 if replay(root, arguments.revisions, arguments.image) else 0


if __name__ == "__main__":
    sys.exit(main())
