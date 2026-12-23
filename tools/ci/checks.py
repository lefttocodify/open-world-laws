"""Run the repository's checks the way CI runs them.

    python tools/ci/checks.py tests
        Run every unit-test folder under tools/, each in its own interpreter.

    python tools/ci/checks.py replay --range BASE..HEAD [--image IMAGE]
        Check out each commit of the range in turn, oldest first, and run there the
        lint, the unit tests and, where the commit has a Lake package, the Lean lint
        where the commit has one, the build, then, where the package declares the
        owl-audit program, Lean's kernel over the compiled modules, the axiom
        audit and the compiled-code audit. The build runs only once the Lean lint
        passed. It builds what the commit can affect, from where the range left
        BASE (the merge base of BASE and HEAD), as owllib.buildplan plans it with
        the imports the commit's own audit program reads; a commit whose program
        cannot read them, or that changes the build tooling, is built whole. The
        plan of each commit is printed and added to the run summary. The modules
        over the commit's own memory budget, tools/ci/memory.toml, build first,
        each in a Lake run of its own, and the rest after them. The build prints
        the peak memory of each module it compiled, and fails where one breaks the
        budget (owllib.memory). A commit whose change from there moves the text
        mirror's pin also runs the checks that read the mirror, schema, hash,
        publisher, quote and review, at the pin it names, over every registry entry,
        cell and review, with the report its Lean lint wrote; the mirror is fetched
        into a cache of the replay's own, and the kind is the one the event's
        description declares. With --image the Lean steps run in that container
        image, with no network; without it, `lake exe owl-audit lint`, `lake build
        --wfail`, `lake exe owl-audit kernel`, `lake exe owl-audit axioms` and `lake
        exe owl-audit code` run on this machine.

    python tools/ci/checks.py pull --cache FOLDER [--mirror FOLDER] [--lint-report FILE]
        Run owl check on the pull request of the event, as the check stage does: for
        the kind its description declares, from where it left its base to its head,
        against the pinned mirror, which it fetches into the cache first, or reads
        from a checkout of it with --mirror. When the pull request moves the pin,
        it also fetches the old pin's commit and the mirror's main branch, which
        the hash check reads to check the move. What the lint found comes from the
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

from owllib import buildplan, cli, compiled, environment, memory, pin, verdict
from owllib import checks as owl_checks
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
IMPORTS_SOURCE = "OWL/Audit/Imports.lean"
IMPORTS = ("lake", "exe", AUDIT_PROGRAM, "imports")
# Where the container sees the folder of a commit's plan.
PLAN_MOUNT = "/plan"
# What reads the memory of a build's Lean processes while it runs.
SAMPLER: Callable[[], memory.Sampler] = memory.Sampler
LINT_REPORT = "lint-report.json"
CACHE = "owl-cache"
"""The folder of the replay's own that holds the text mirror, beside each commit's tree."""
MIRROR_CHECKS = ("schema", "hash", "publisher", "quote", "review")
"""The checks that read the text mirror, which a commit that moves the pin runs at its pin."""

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


def has_imports(root: Path) -> bool:
    """Return whether the package's audit program reads the imports and takes a module list."""
    return has_audit(root) and (root / IMPORTS_SOURCE).is_file()


def build_command(
    root: Path, image: str | None, command: Sequence[str] = LAKE_BUILD, mounts: Sequence[str] = ()
) -> tuple[str, ...]:
    """Return the command that runs a Lake command, by default the build, in `root`.

    With an image, the command runs in a container with no network, as the current
    user, with the folder mounted at /work, and `mounts` besides, and Lake runs at
    most memory.PROCESSES Lean processes at once (`LEAN_NUM_THREADS`, owllib.memory).
    """
    if image is None:
        return tuple(command)
    volumes = [
        part for mount in (f"{root.resolve()}:/work", *mounts) for part in ("--volume", mount)
    ]
    return (
        "docker",
        "run",
        "--rm",
        "--network",
        "none",
        "--user",
        f"{os.getuid()}:{os.getgid()}",
        "--env",
        f"LEAN_NUM_THREADS={memory.PROCESSES}",
        *volumes,
        "--workdir",
        "/work",
        image,
        *command,
    )


def build_commands(
    root: Path, image: str | None, targets: Sequence[str], alone: Sequence[str]
) -> list[tuple[str, ...]]:
    """Return the commands of a build, in order, with warnings as errors.

    First each module of `alone`, those over the memory budget, in a Lake run of its
    own, with what it imports, so that no two of them build at once; then the rest:
    the whole package without `targets`, or those targets.
    """
    return [
        *(build_command(root, image, (*LAKE_BUILD, module)) for module in alone),
        build_command(root, image, (*LAKE_BUILD, *targets)),
    ]


def add_to_summary(text: str) -> None:
    """Add Markdown to the run summary, when the job has one."""
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with Path(summary).open("a", encoding="utf-8") as file:
            file.write(f"{text}\n")


def plan_commit(
    root: Path, base: str | None, image: str | None, runner: Runner, folder: Path
) -> buildplan.Plan | None:
    """Plan the build of the commit checked out in `root`, write it to `folder`, and say it.

    The change is what the commit changes from `base`, where the range left its
    base. Unless a path asks for a whole build, the commit's own audit program,
    which its Lean lint step built, reads the imports. Without a base, or with a
    program that cannot read them, the build is whole. None when it could not be
    planned, which it then says.
    """
    try:
        if base is None:
            plan = buildplan.whole("the range names no base to compare with")
        elif not has_imports(root):
            plan = buildplan.whole("this commit's audit program cannot read the imports")
        else:
            repository = Repository(root)
            paths = [change.path for change in repository.changes(base, repository.resolve("HEAD"))]
            if reasons := buildplan.full_reasons(paths):
                plan = buildplan.Plan(full=reasons)
            else:
                written = f"{PLAN_MOUNT if image else folder}/{buildplan.IMPORTS_FILE}"
                command = (*IMPORTS, "--root", "/work" if image else ".", "--out", written)
                mounts = (f"{folder}:{PLAN_MOUNT}",)
                if runner(build_command(root, image, command, mounts), root) != 0:
                    raise buildplan.PlanError("the audit program could not read the imports")
                imports = buildplan.read_imports(folder / buildplan.IMPORTS_FILE)
                plan = buildplan.make_plan(paths, imports)
    except (buildplan.PlanError, GitError, OSError) as error:
        print(f"::error::The build could not be planned: {error}")
        return None
    buildplan.write_plan(plan, folder)
    text = buildplan.describe(plan)
    print(text)
    add_to_summary(text)
    return plan


def audit_steps(
    root: Path, image: str | None, plan: buildplan.Plan, folder: Path, alone: Sequence[str] = ()
) -> list[tuple[str, tuple[str, ...]]]:
    """Return the readers of a build, each with the name its failure goes by.

    After a build of part of the package, each takes the plan's list of modules,
    from the plan's folder, read-only. The kernel replay runs in memory.PROCESSES
    parts, after the modules `alone`, those over the memory budget, one at a time.
    """
    listed: tuple[str, ...] = ()
    mounts: tuple[str, ...] = ()
    if not plan.whole:
        listed = ("--modules", f"{PLAN_MOUNT if image else folder}/{buildplan.MODULES_FILE}")
        mounts = (f"{folder}:{PLAN_MOUNT}:ro",)
    replay = (
        *KERNEL_CHECK,
        *("--parts", str(memory.PROCESSES)),
        *(part for module in alone for part in ("--alone", module)),
    )
    return [
        (name, build_command(root, image, (*command, *listed), mounts))
        for name, command in (
            ("kernel check", replay),
            ("axiom audit", AXIOM_AUDIT),
            ("compiled-code audit", CODE_AUDIT),
        )
    ]


def has_budget(root: Path) -> bool:
    """Return whether the checkout holds a memory budget, tools/ci/memory.toml."""
    return (root / memory.FILE).is_file()


def build_in_passes(
    root: Path, image: str | None, runner: Runner, plan: buildplan.Plan
) -> tuple[list[str], tuple[str, ...]]:
    """Build a checkout as its plan says, the modules over its memory budget first.

    The budget is the checkout's own tools/ci/memory.toml; a checkout without one
    builds with none, and says so. It prints the peak memory of each module the
    build compiled, and each module whose peak breaks the budget, a listed module
    within it too, since the list is the commit's own (owllib.memory). A module within
    the budget but above its warning gets a warning, and fails nothing.
    Return what failed, the build or the budget, and the modules over the budget
    that the build compiled, which the kernel replays one at a time.
    """
    budget = None
    if not has_budget(root):
        print(f"::notice::No {memory.FILE} at this commit, so no module is held to a budget.")
    else:
        try:
            budget = memory.load(root)
        except memory.BudgetError as error:
            print(f"::error::{error}")
            return ["memory budget"], ()
    alone = () if budget is None else budget.alone(None if plan.whole else plan.modules)
    if alone:
        print(f"First the modules over the memory budget, one at a time: {', '.join(alone)}.")
    targets = () if plan.whole else ("Core", "Topics", *plan.targets)
    status = 0
    with SAMPLER() as measured:
        for command in build_commands(root, image, targets, alone):
            status = runner(command, root)
            if status != 0:
                break
    for line in memory.lines(measured.peaks, available=measured.available):
        print(line)
    problems: list[str] = []
    if budget is not None:
        problems = memory.judge(measured.peaks, budget)
        problems += memory.within(measured.peaks, budget, own=True)
        for warning in memory.early(measured.peaks, budget):
            print(f"::warning::{warning}")
    for problem in problems:
        print(f"::error::{problem}")
    failed = (["build"] if status != 0 else []) + (["memory budget"] if problems else [])
    return failed, alone


def build_and_read(
    root: Path, image: str | None, runner: Runner, plan: buildplan.Plan, folder: Path
) -> list[str]:
    """Build a checkout as its plan says, then read the build as data; return what failed.

    The build runs in passes, and its memory is held to the budget (build_in_passes).
    Where the package declares the audit program, the library folder must hold
    only the package's compiled files, and after a build of part of the package,
    exactly those of the modules the plan lists. Then Lean's kernel replays them,
    the axiom audit and the compiled-code audit run, each once the one before
    passed.
    """
    failed, alone = build_in_passes(root, image, runner, plan)
    if failed:
        return failed
    if not has_audit(root):
        return []
    problems = compiled.library_problems(root)
    if not plan.whole:
        problems += compiled.plan_problems(root, plan.modules)
    if problems:
        for problem in problems:
            print(f"::error::{problem}")
        return ["library folder"]
    for name, command in audit_steps(root, image, plan, folder, alone):
        if runner(command, root) != 0:
            return [name]
    return []


def moves_pin(root: Path, base: str | None) -> bool:
    """Say whether the commit checked out in `root` moves the pin, from `base`."""
    if base is None:
        return False
    repository = Repository(root)
    changes = repository.changes(base, repository.resolve("HEAD"))
    return any(change.path == pin.PIN_FILE for change in changes)


def mirror_checks(
    root: Path, base: str, report: Path, cache: Path, kind: str | None = None
) -> list[str]:
    """Run the checks that read the mirror on the commit in `root`, at the pin it names.

    The commit's change from `base` moves the pin, so the checks read every registry
    entry, cell and review there, and the hash check reads the move. The pinned
    commits and the mirror's main branch are fetched into `cache` first. Return what
    failed.
    """
    repository = Repository(root)
    head = repository.resolve("HEAD")
    print(environment.fetch_mirror(root, cache).detail)
    if step := environment.fetch_for_move(repository, base, head, cache):
        print(step.detail)
    context = Context(root, repository, base, head, kind=kind, cache=cache, lint_report=report)
    if cli.report(owl_checks.run(context, MIRROR_CHECKS)) != 0:
        return ["checks at the pin"]
    return []


def check_tree(  # noqa: PLR0913  (each is one input of the replay of a commit)
    root: Path,
    image: str | None,
    runner: Runner = run,
    base: str | None = None,
    *,
    cache: Path | None = None,
    kind: str | None = None,
) -> list[str]:
    """Run the lint, the unit tests, the Lean lint, the build and its re-check in one checkout.

    The Lean lint reads the Lean files before anything builds them, and the build
    runs only once it passed, as the commit's plan says (plan_commit, from `base`).
    After a build that passed, the build is read as data (build_and_read). Given a
    cache, a commit that moves the pin from `base` has its Lean lint write a report,
    and the checks that read the mirror run at its pin with it (mirror_checks).
    Return what failed.
    """
    failed: list[str] = []
    if runner(LINT, root) != 0:
        failed.append("lint")
    failed.extend(f"unit tests in {name}" for name in run_tests(root, runner))
    if not has_lake_package(root):
        print("::notice::No Lake package at this commit, so there is nothing to build.")
        return failed
    moved = cache is not None and has_lint(root) and moves_pin(root, base)
    with tempfile.TemporaryDirectory(prefix="plan-") as temporary:
        folder = Path(temporary)
        if has_lint(root):
            written = f"{PLAN_MOUNT if image else folder}/{LINT_REPORT}"
            lint = (*LEAN_LINT, "--report", written) if moved else LEAN_LINT
            mounts = (f"{folder}:{PLAN_MOUNT}",) if moved else ()
            if runner(build_command(root, image, lint, mounts), root) != 0:
                return [*failed, "Lean lint"]
        plan = plan_commit(root, base, image, runner, folder)
        if plan is None:
            return [*failed, "build plan"]
        failed.extend(build_and_read(root, image, runner, plan, folder))
        if moved and base is not None and cache is not None:
            failed.extend(mirror_checks(root, base, folder / LINT_REPORT, cache, kind))
        return failed


def range_base(root: Path, revisions: str) -> str | None:
    """Return where a range BASE..HEAD left BASE: the merge base of the two, or None.

    Each commit of the range is planned from there, so a commit's change is the
    pull request's own up to it, whatever its base has done since.
    """
    first, separator, last = revisions.partition("..")
    if not separator or not first or not last or last.startswith("."):
        return None
    try:
        return Repository(root).merge_base(first, last)
    except GitError:
        return None


def replay(
    root: Path,
    revisions: str,
    image: str | None,
    runner: Runner = run,
    kind: str | None = None,
) -> int:
    """Check every commit of a range on its own and return the number that failed.

    The commits share a cache for the text mirror, which a commit that moves the pin
    fetches, and are checked as the kind given.
    """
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
    base = range_base(root, revisions)
    with tempfile.TemporaryDirectory(prefix="replay-") as temporary:
        for commit in commits:
            subject = git(root, "log", "-n", "1", "--format=%s", commit).strip()
            tree = Path(temporary) / commit
            git(root, "worktree", "add", "--detach", "--quiet", str(tree), commit)
            try:
                print(f"::group::{commit[:12]} {subject}")
                add_to_summary(f"#### {commit[:12]} {subject}\n")
                cache = Path(temporary) / CACHE
                failed = check_tree(tree, image, runner, base, cache=cache, kind=kind)
                print("::endgroup::")
            finally:
                git(root, "worktree", "remove", "--force", str(tree))
            if failed:
                failures += 1
                print(f"::error::{commit[:12]} {subject}: {', '.join(failed)} failed")
            else:
                print(f"{commit[:12]} {subject}: passed")
    return failures


def event_kind(environ: Mapping[str, str]) -> str | None:
    """Return the kind that the description of the event's pull request declares, if any.

    None where GITHUB_EVENT_PATH names no event that holds a pull request.
    """
    try:
        event = json.loads(Path(environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
        body = event["pull_request"].get("body") or ""
    except (OSError, ValueError, KeyError, TypeError, AttributeError):
        return None
    return verdict.declared_kind(str(body))[0]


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
        if step := environment.fetch_for_move(repository, base, head, cache):
            print(step.detail)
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
    kind = event_kind(os.environ)
    return 1 if replay(root, arguments.revisions, arguments.image, kind=kind) else 0


if __name__ == "__main__":
    sys.exit(main())
