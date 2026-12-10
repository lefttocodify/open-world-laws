"""Run the jobs that the trusted workflows run, from a checkout of main.

    python3 tools/ci/jobs.py claims [--dry-run]
        Decide every claim that waits, every lease and every pull request that has
        failed for 7 days, and apply the decisions. It writes to GitHub only when
        OWL_CLAIMS is "on", the switch that opens claims; otherwise it says what
        it would do. It reads the repository from GITHUB_REPOSITORY, calls GitHub
        with the token in GH_TOKEN, and trusts the grant comments of the accounts
        in OWL_CLAIM_BOTS, comma-separated (default: github-actions[bot]).

    python3 tools/ci/jobs.py stage --into FOLDER
        Write main's files, with the Lean changes of the pull request in the event
        on top, to an empty folder, for the Lean job of the verdict. Main's
        lakefile, toolchain and audit program are kept whatever the pull request
        holds. The pull request's head must have been fetched.

    python3 tools/ci/jobs.py verdict
        Repeat the checks of owl check on the pull request in the event, with
        main's code and rules, take the Lean job's result from LEAN_RESULT, give
        the pull request the label of the kind it declares, and set the commit
        status "verdict" on its head. The Lean job's result is not judged when
        the pull request changes the build tooling, which a person then merges.
        It writes the step outputs state, automatic and kind, each from a fixed
        list, and a summary. It leaves a closed pull request alone.

    python3 tools/ci/jobs.py merge
        Have the pull request in the event merge on its own, by rebase and at the
        head the verdict judged, when AUTOMATIC is "yes"; stop it otherwise. It
        does nothing unless OWL_AUTOMERGE is "on", nor on a closed pull request.

    python3 tools/ci/jobs.py data --out FOLDER [--image IMAGE]
        Run the export into FOLDER, in the image with no network, where main's
        lakefile declares it, and check every file it wrote against its contract.

    python3 tools/ci/jobs.py upload --from FOLDER
        Check the data files again, and upload them to storage once its settings
        exist; until then, say so and upload nothing.

The jobs on a pull request read it from the event file GitHub writes,
GITHUB_EVENT_PATH, and treat everything in it as data. Each job decides with code in tools/owllib/,
which has tests; the workflow only calls it. The checkout is main's: a job never
runs code from a pull request.
"""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys
import tomllib
from collections.abc import Callable, Mapping, Sequence
from datetime import UTC, datetime
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from owllib import claimjob, environment, exported, verdict, world
from owllib.gitdata import GitError
from owllib.github import GitHub, GitHubError
from owllib.verdict import Request, VerdictError

ROOT = Path(__file__).resolve().parents[2]
FAILED = 1
SWITCH = "OWL_CLAIMS"
AUTOMERGE = "OWL_AUTOMERGE"
ON = "on"
EXPORT_PROGRAM = "owl-export"
# The step outputs when the verdict decides nothing: no automatic merge.
UNDECIDED = {"state": verdict.FAILURE, "automatic": verdict.NO, "kind": verdict.MAINTENANCE}

Runner = Callable[[Sequence[str], Mapping[str, str]], int]
Checker = Callable[[Path, Request, Path], verdict.Examined]


def run(command: Sequence[str], extra: Mapping[str, str]) -> int:
    """Run a command, without a shell, with extra environment variables."""
    return subprocess.run(command, check=False, env={**os.environ, **extra}).returncode


def bots(environ: Mapping[str, str] | None = None) -> tuple[str, ...]:
    """Return the accounts whose grant comments the claim job trusts."""
    named = (os.environ if environ is None else environ).get("OWL_CLAIM_BOTS", "")
    return tuple(name.strip() for name in named.split(",") if name.strip()) or claimjob.BOTS


def read_event(environ: Mapping[str, str]) -> Request:
    """Read the pull request of the event that started the workflow.

    Raises:
        VerdictError: there is no event file, or no pull request in it to trust.
    """
    path = environ.get("GITHUB_EVENT_PATH", "")
    if not path:
        raise VerdictError("GITHUB_EVENT_PATH is not set")
    try:
        data: Any = json.loads(Path(path).read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, json.JSONDecodeError) as error:
        raise VerdictError(f"the event file cannot be read: {error}") from error
    if not isinstance(data, dict):
        raise VerdictError("the event file does not hold an object")
    return Request.from_event(data)


def append(environ: Mapping[str, str], name: str, text: str) -> None:
    """Append text to the file a GitHub variable names, such as GITHUB_OUTPUT, if it is set."""
    path = environ.get(name, "")
    if path:
        with Path(path).open("a", encoding="utf-8") as handle:
            handle.write(text)


def write_outputs(environ: Mapping[str, str], values: Mapping[str, str]) -> None:
    """Write step outputs, one `key=value` line each, each checked against its list.

    Raises:
        VerdictError: a value is outside its list.
    """
    lines = [f"{key}={value}" for key, value in values.items()]
    if any(verdict.OUTPUT_RE.fullmatch(line) is None for line in lines):
        raise VerdictError("an output is outside its list")
    append(environ, "GITHUB_OUTPUT", "".join(f"{line}\n" for line in lines))


def command_claims(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Run the claim job."""
    repository = environ.get("GITHUB_REPOSITORY", "")
    if not repository:
        print("jobs.py claims: GITHUB_REPOSITORY is not set")
        return FAILED
    switched_on = environ.get(SWITCH, "") == ON
    if not switched_on:
        print(f"{SWITCH} is not '{ON}', so claims are not open: deciding without writing")
    try:
        return claimjob.run(
            GitHub(repository),
            arguments.root,
            bots=bots(environ),
            now=datetime.now(UTC),
            dry_run=arguments.dry_run or not switched_on,
        )
    except (GitHubError, world.WorldError) as error:
        print(f"jobs.py claims: {error}")
        return FAILED


def command_stage(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Write main's files and the pull request's Lean changes, for the Lean job."""
    try:
        request = read_event(environ)
        problems = verdict.stage(arguments.root, request, arguments.into)
    except (VerdictError, GitError) as error:
        print(f"jobs.py stage: {error}")
        return FAILED
    for problem in problems:
        print(f"::error::{problem}")
    if problems:
        return FAILED
    print(f"Staged main's tooling and the Lean changes of {request.head[:12]} in {arguments.into}")
    return 0


def check_pull(root: Path, request: Request, cache: Path) -> verdict.Examined:
    """Fetch the pinned mirror, then run every check of owl check on the pull request.

    It also finds the build tooling the pull request changes, which leaves the Lean
    job's result unjudged.
    """
    print(environment.fetch_mirror(root, cache).detail)
    return verdict.examine(root, request, cache=cache)


def command_verdict(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    github: Callable[[str], GitHub] = GitHub,
    checker: Checker = check_pull,
) -> int:
    """Decide the verdict on the pull request in the event, and report it.

    The job fails only when it could not decide. A pull request that fails its
    checks gets the status "failure", and the job itself passes. The status is set
    last, once the pull request carries its kind's label.
    """
    repository = environ.get("GITHUB_REPOSITORY", "")
    try:
        request = read_event(environ)
    except VerdictError as error:
        print(f"jobs.py verdict: {error}")
        write_outputs(environ, UNDECIDED)
        return FAILED
    if request.closed:
        print(f"#{request.number} is closed, so the verdict decides nothing on it")
        write_outputs(environ, UNDECIDED)
        return 0
    calls = github(repository)
    link = (
        f"{environ.get('GITHUB_SERVER_URL', 'https://github.com')}/{repository}"
        f"/actions/runs/{environ.get('GITHUB_RUN_ID', '')}"
    )
    try:
        examined = checker(arguments.root, request, Path(arguments.cache))
        known = verdict.LOGIN_RE.fullmatch(request.author) is not None
        merged = calls.merged_pulls(request.author) if known else 0
        decided = verdict.judge(
            request,
            examined.outcomes,
            environ.get("LEAN_RESULT", ""),
            merged,
            tooling=examined.tooling,
        )
        add, remove = decided.labels(calls.labels(request.number))
        for label in remove:
            calls.remove_label(request.number, label)
        if add:
            calls.add_labels(request.number, add)
        calls.set_status(request.head, decided.state, verdict.CONTEXT, decided.description(), link)
    except (VerdictError, GitError, GitHubError) as error:
        print(f"jobs.py verdict: {error}")
        write_outputs(environ, UNDECIDED)
        try:
            calls.set_status(
                request.head, "error", verdict.CONTEXT, "The verdict could not run.", link
            )
        except GitHubError as failure:
            print(f"jobs.py verdict: {failure}")
        return FAILED
    write_outputs(environ, decided.outputs())
    summary = decided.summary(request.number, request.head)
    append(environ, "GITHUB_STEP_SUMMARY", summary)
    print(summary)
    return 0


def command_merge(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    github: Callable[[str], GitHub] = GitHub,
) -> int:
    """Turn the pull request's automatic merge on or off, as the verdict decided."""
    del arguments
    if environ.get(AUTOMERGE, "") != ON:
        print(f"{AUTOMERGE} is not '{ON}', so nothing merges on its own")
        return 0
    try:
        request = read_event(environ)
        if request.closed:
            print(f"#{request.number} is closed, so there is nothing to merge")
            return 0
        calls = github(environ.get("GITHUB_REPOSITORY", ""))
        if environ.get("AUTOMATIC", "") == verdict.YES:
            calls.enable_auto_merge(request.number, request.head)
            print(f"#{request.number} merges by rebase once its checks pass, at {request.head}")
            return 0
    except (VerdictError, GitHubError) as error:
        print(f"jobs.py merge: {error}")
        return FAILED
    try:
        calls.disable_auto_merge(request.number)
    except GitHubError as error:
        print(f"#{request.number} was not set to merge on its own: {error}")
    print(f"#{request.number} waits for a person to merge it")
    return 0


def has_export(root: Path) -> bool:
    """Say whether main's lakefile declares the export program."""
    try:
        package = tomllib.loads((root / "lakefile.toml").read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError):
        return False
    programs = package.get("lean_exe", [])
    return isinstance(programs, list) and any(
        isinstance(program, dict) and program.get("name") == EXPORT_PROGRAM for program in programs
    )


def export_command(root: Path, out: Path, image: str | None) -> list[str]:
    """Return the command that runs the export into `out`: in the image with no network."""
    if image is None:
        return ["lake", "exe", EXPORT_PROGRAM, str(out)]
    return [
        "docker",
        "run",
        "--rm",
        "--network",
        "none",
        "--user",
        f"{os.getuid()}:{os.getgid()}",
        "--volume",
        f"{root}:/work",
        "--volume",
        f"{out}:/out",
        "--workdir",
        "/work",
        image,
        "lake",
        "exe",
        EXPORT_PROGRAM,
        "/out",
    ]


def report_files(folder: Path) -> exported.Report:
    """Check the data files in a folder against their contracts, and print what was found."""
    report = exported.check(folder)
    for problem in report.problems:
        print(f"::error::{problem}")
    print(f"{report.files} data files checked, {len(report.problems)} problems")
    return report


def command_data(
    arguments: argparse.Namespace, environ: Mapping[str, str], runner: Runner = run
) -> int:
    """Run the export where main declares it, and check the files it wrote.

    The step output `files` says how many files passed, for the upload job: 0 when
    there is no export yet, or when a file failed.
    """
    arguments.out.mkdir(parents=True, exist_ok=True)
    if any(arguments.out.iterdir()):
        print(f"jobs.py data: {arguments.out} is not empty")
        return FAILED
    if not has_export(arguments.root):
        print(
            f"::notice title=Export not built yet::main's lakefile declares no {EXPORT_PROGRAM}, "
            "so there are no data files to build or upload."
        )
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return 0
    command = export_command(arguments.root, arguments.out, arguments.image)
    if runner(command, {}) != 0:
        print(f"::error::{EXPORT_PROGRAM} failed")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    report = report_files(arguments.out)
    append(environ, "GITHUB_OUTPUT", f"files={report.files if report.passed else 0}\n")
    return 0 if report.passed else FAILED


def command_upload(
    arguments: argparse.Namespace, environ: Mapping[str, str], runner: Runner = run
) -> int:
    """Check the data files again, and upload them once the storage settings exist."""
    if not arguments.source.is_dir() or not any(arguments.source.iterdir()):
        print("No data files: nothing to upload.")
        return 0
    if not report_files(arguments.source).passed:
        return FAILED
    try:
        plan = exported.upload_plan(arguments.source, environ)
    except exported.UploadError as error:
        print(f"::error::{error}")
        return FAILED
    if plan is None:
        missing = ", ".join(sorted({*exported.STORAGE, exported.BUCKET} - set(environ)))
        print(f"::notice title=Nothing uploaded::The storage settings are not set yet: {missing}.")
        return 0
    return 0 if runner(plan.command, plan.environment) == 0 else FAILED


def build_parser() -> argparse.ArgumentParser:
    """Return the parser of the jobs' command line."""
    parser = argparse.ArgumentParser(description=(__doc__ or "").split("\n\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT, help=argparse.SUPPRESS)
    jobs = parser.add_subparsers(dest="job", required=True)
    claims = jobs.add_parser("claims", help="decide claims, leases and failing pull requests")
    claims.add_argument("--dry-run", action="store_true", help="say what it would do, only")
    claims.set_defaults(handler=command_claims)
    stage = jobs.add_parser("stage", help="write main's tooling and the pull request's Lean")
    stage.add_argument("--into", type=Path, required=True, help="an empty folder")
    stage.set_defaults(handler=command_stage)
    judge = jobs.add_parser("verdict", help="decide and report the verdict")
    judge.add_argument(
        "--cache", default=os.environ.get("OWL_CACHE", ""), help="where to keep the mirror"
    )
    judge.set_defaults(handler=command_verdict)
    merge = jobs.add_parser("merge", help="turn automatic merge on or off")
    merge.set_defaults(handler=command_merge)
    data = jobs.add_parser("data", help="run the export and check its files")
    data.add_argument("--out", type=Path, required=True, help="an empty folder")
    data.add_argument("--image", help="run the export in this image, with no network")
    data.set_defaults(handler=command_data)
    upload = jobs.add_parser("upload", help="check and upload the data files")
    upload.add_argument("--from", dest="source", type=Path, required=True, help="the files")
    upload.set_defaults(handler=command_upload)
    return parser


def main(argv: Sequence[str] | None = None, environ: Mapping[str, str] | None = None) -> int:
    """Run the job named on the command line and return its exit status."""
    arguments = build_parser().parse_args(argv)
    if arguments.job == "verdict" and not arguments.cache:
        print("jobs.py verdict: name the mirror's cache with --cache or OWL_CACHE")
        return FAILED
    return int(arguments.handler(arguments, os.environ if environ is None else environ))


if __name__ == "__main__":
    sys.exit(main())
