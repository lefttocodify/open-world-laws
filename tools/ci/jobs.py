"""Run the jobs that the trusted workflows run, from a checkout of main.

    python3 tools/ci/jobs.py claims [--dry-run]
        Decide every claim that waits, every lease and every pull request that has
        failed for 7 days, and apply the decisions. It writes to GitHub only when
        OWL_CLAIMS is "on", the switch that opens claims to every account, or
        "invited", which opens them only to the accounts whose numeric ids
        OWL_INVITED lists, comma- or space-separated, and refuses any other's;
        otherwise it says what it would do. Either way it prints each decision
        with what it writes: the comment on one line, the labels and whether it
        closes. It reads the repository from GITHUB_REPOSITORY, calls GitHub with
        the token in GH_TOKEN, and trusts the grant comments of the accounts in
        OWL_CLAIM_BOTS, comma-separated (default: github-actions[bot]).

    python3 tools/ci/jobs.py reviews [--dry-run]
        Assign each review request a cell or refuse it, and close the assignments
        that are done, have lapsed or were released. It writes to GitHub only when
        OWL_REVIEWS is "on", the switch that opens assignments; otherwise it says
        what it would do. It prints its decisions as the claim job does. While
        OWL_INVITED lists no account, it assigns a cross-read to every account that
        qualifies; while it lists numeric ids, comma- or space-separated, only to
        those accounts and to Reviewers. It reads the repository and the token as
        the claim job does, and fetches the ledger branch, if the repository has
        one, for the revisions, their writers and the cross-reads that stand. It
        trusts only the comments of the account its token writes as, by its
        numeric id. The checkout of main must hold its history.

    python3 tools/ci/jobs.py stage --into FOLDER
        Write main's files, with the Lean changes of the pull request in the event
        on top, to an empty folder, for the Lean job of the verdict. Main's
        lakefile, toolchain and audit program are kept whatever the pull request
        holds. The pull request's head must have been fetched.

    python3 tools/ci/jobs.py lint --main FOLDER --staged FOLDER --out FOLDER [--image IMAGE]
        Run main's lint, already built in the main checkout, over the staged files,
        in the image with no network, and write its report to OUT/lint-report.json.
        Both folders are read-only to it. When the pull request changes Core or a
        topic and the lint finds nothing wrong in those files, it builds them in
        the staged folder, which is read-only to the build but for .lake, and
        reads everything again with their names, still with main's syntax, since
        its cells may use what they add. Nothing else is built.

    python3 tools/ci/jobs.py image --tag TAG
        Make the build image TAG: pull main's published image, with no
        credential, when its label says it was built from this checkout's
        Dockerfile and lean-toolchain; otherwise build it from them.

    python3 tools/ci/jobs.py image-label
        Print the label the image workflow writes on the image it publishes: the
        digest of the Dockerfile and lean-toolchain it was built from.

    python3 tools/ci/jobs.py plan --out FOLDER (--main FOLDER --staged FOLDER | --base REV
            [--checkout FOLDER] | --full WHY) [--image IMAGE]
        Plan the build of what a change can affect (owllib.buildplan), write the
        plan to OUT, print it, and add it to the run summary: whether the build is
        whole and why, or how many modules the change affects, with the first
        twenty, and the cells it marks. For the verdict, the change is what the
        staged folder holds under OWL/ that main's tree does not, byte for byte,
        and main's audit program, built before any file of the pull request was
        present, reads the staged files' imports, read-only. For the check stage,
        it is what the checkout's commit changes from REV, and the checkout's own
        program reads them. With --full, the build is whole, for that reason.

    python3 tools/ci/jobs.py build --staged FOLDER --image IMAGE [--plan FOLDER]
        Build the folder with warnings as errors, in the image with no network.
        The folder is read-only to the build but for .lake, so its sources and
        tooling stay as they were staged. With --plan, a plan of part of the
        package, it builds Core, the topics and the plan's targets. The modules
        over the memory budget of this checkout's tools/ci/memory.toml build first,
        each in a Lake run of its own, and the rest two Lean processes at a time. It
        prints the peak memory of each module it compiled, and fails where one
        breaks the budget (owllib.memory). Where FOLDER is not this checkout, as in
        the verdict, the list is main's and the files are a pull request's, so a
        listed module within the budget only warns.

    python3 tools/ci/jobs.py mutants --main FOLDER --staged FOLDER --work FOLDER --image IMAGE
        The mutation check, on a review pull request. For each cell whose reviews
        the pull request changes, make copies of the staged files in WORK, each
        with one change to the cell's Encoding.lean, read each with main's lint,
        and build each with the cell's cases and its reviews', in the image with
        no network (owllib.mutants). Write the step output word, one of caught,
        survived, nothing and unjudged, which the verdict turns into a flag for a
        person when a change survived or could not be judged, and never into a
        failure. The log names each change and how it ended.

    python3 tools/ci/jobs.py recheck --staged FOLDER [--main FOLDER] --image IMAGE
            [--plan FOLDER]
        Check what the build wrote, as data, in the image with no network, with
        both folders read-only. With --main, the compiled files of Core and the
        topics must be main's, byte for byte, when the pull request does not
        change them, and the audit program is the one main's checkout built.
        With --plan, a plan of part of the package, each module the plan lists
        must have its compiled file and no other module but the audit's may have
        one. Then Lean's kernel replays every compiled module but the audit's, one
        module after another in two processes at once (owl-audit kernel), after the
        modules over the memory budget, one at a time; the axiom audit walks every
        declaration and the compiled-code audit reads
        what each is compiled from; after a plan of part of the package, each
        reads the plan's list, read-only, and checks it again. A step that fails
        says how its program ended: the exit status, the signal that killed it,
        if any, and the end of what it wrote to its error output.

    python3 tools/ci/jobs.py pending
        Set the commit status "verdict" on the head of the pull request in the
        event to pending, before anything is judged, so that a merge never rests
        on a verdict older than the head and description this run reads, and
        write the kind it declares as the step output kind. It leaves a closed
        pull request alone.

    python3 tools/ci/jobs.py verdict --cache FOLDER --lint-report FILE
        Repeat the checks of owl check on the pull request in the event, with
        main's code and rules and the report that main's lint wrote in the Lean
        job, at the pull request's own pin when it moves the pin (check_pull),
        take the Lean job's result from LEAN_RESULT and, on a review, the
        mutation job's result and word from MUTANTS_RESULT and MUTANTS_WORD, give
        the pull request the label of the kind it declares, and set the commit
        status "verdict" on its head. The Lean job's result is not judged when
        the pull request changes the build tooling, which a person then merges.
        It writes the step outputs state, automatic and kind, each from a fixed
        list, and a summary. It leaves a closed pull request alone.

    python3 tools/ci/jobs.py merge
        Have the pull request in the event merge on its own, by rebase and at the
        head the verdict judged, when AUTOMATIC is "yes"; stop it otherwise. It
        does nothing unless OWL_AUTOMERGE is "on", nor on a closed pull request.

    python3 tools/ci/jobs.py data --out FOLDER --inputs FOLDER --cache FOLDER [--image IMAGE]
            [--library FILE | --built FILE | --plan FOLDER]
        Run the export into OUT, in the image with no network, where main's
        lakefile declares it, and check every file it wrote against its contract.
        First it fetches the text mirror's pinned commit into the cache, checks
        it against the pin, and writes its files to INPUTS/texts; and when the
        repository has a ledger branch, it fetches it, writes its files to
        INPUTS/ledger, and writes the points computed from them with the formula
        of tools/points.toml to INPUTS/points/points.json. The export reads them
        read-only. It names the repository from GITHUB_REPOSITORY and the commit
        from the checkout. With --library, once every file passed, it writes the
        compiled library and the export program that the build left in .lake to
        FILE, a tar file. With --built, it writes those that such a file holds
        into the checkout first, and runs the export program with no build.
        Without --built or --plan, it first builds the whole package as the build
        job does, and prints the peak memory of each module, without judging it.
        With
        --plan, a plan of part of the package, it runs the export of the cells
        the plan marks, owl-export-cells, which writes their files and no board
        or matrix, checks those, and says in the log and the run summary which
        cells it exported, or that it exported none, and each need it read as
        missing and each scope it read as unknown for want of another cell.

    python3 tools/ci/jobs.py credit --export FOLDER --cache FOLDER [--no-fetch] [--dry-run]
        Record in the ledger each pull request merged into main that it does not
        hold yet, and the firsts the board shows, on the local ledger branch, one
        commit each (owllib.credit). It reads the files the export wrote in
        FOLDER, each checked against its contract first, for the commit the
        checkout is at; the pull requests from GitHub, with the token in
        GH_TOKEN; main's history from the checkout, which must hold it; and the
        text mirror at the pin, fetched into the cache. It fetches the ledger
        branch first, unless --no-fetch keeps the local one, and writes nothing
        without one. It writes the step outputs base and tip, the branch's
        commits before and after, and recorded and failed, how many merges it
        recorded and could not record, and a summary. It fails when one could
        not be recorded, after it recorded the others. --dry-run commits
        nothing.

    python3 tools/ci/jobs.py batches [--no-fetch] [--dry-run]
        Record on the local ledger branch each batch of findings checked that merged in
        the audits' repository, one commit each, and withdraw the entry of each batch
        taken out there (owllib.batches). It fetches that repository's main with no
        credential, and lists its pull requests with the token in GH_TOKEN. The credit
        job runs before it, so the workflow keeps the local branch with --no-fetch. A
        batch that breaks a rule is a warning, and the others are recorded. It writes
        the step output tip, the branch's commit after, and a summary. --dry-run
        commits nothing.

    python3 tools/ci/jobs.py ledger-push --base SHA
        Push the local ledger branch to GitHub, where it must stand at SHA, with
        a token of the App that this step mints from APP_CLIENT_ID and
        APP_PRIVATE_KEY, once it checked the branch again, and revoke the token
        (owllib.ledgerpush). It pushes nothing when the branch stands at SHA.

    python3 tools/ci/jobs.py upload --from FOLDER
        Check the data files again, and upload them to storage once its settings
        exist; until then, say so and upload nothing.

    python3 tools/ci/jobs.py ledger-withdraw --merged SHA --reverted SHA --reason REASON
            [--date DAY]
        After a maintainer reverted the merge SHA, withdraw every ledger entry it
        made, in every file of the ledger. REASON is invented-source, hidden-gap or
        other, and DAY is today in UTC unless given.

    python3 tools/ci/jobs.py ledger-dispute CELL --issue N --account ID --login LOGIN
            --revision N --checked DAY
        Record a dispute of CELL that a steward or maintainer checked on DAY: the
        issue that holds it, the account that opened it, and the revision disputed.

    python3 tools/ci/jobs.py ledger-decide CELL --issue N --outcome OUTCOME [--date DAY]
        Record the outcome of an open dispute of CELL, upheld or rejected, decided on
        DAY, today in UTC unless given.

    python3 tools/ci/jobs.py ledger-work JURISDICTION --kind KIND --account ID --login LOGIN
            --merged SHA --merged-at TIME [--publisher NAME] [--agent AGENT] [--model MODEL]
        Record a piece of work merged for a jurisdiction outside its cells: a
        source-guide, an interaction-record, or an importer, which is merged in the
        text mirror, with SHA the mirror's merge commit and NAME the publisher as the
        jurisdiction's list of approved publishers gives it.

    python3 tools/ci/jobs.py ledger-firsts --board FILE
        Record the firsts that a board the data job wrote shows and the ledger does
        not record yet.

    The ledger jobs (owllib.ledgerjob) read the checkout's local ledger branch and
    commit to it, leaving the work tree as it is; the workflow fetches the branch
    before and pushes it after, with ledger-push. Without the branch, they write
    nothing and say so.

The jobs on a pull request read it from the event file GitHub writes,
GITHUB_EVENT_PATH, and treat everything in it as data. Each job decides with code in tools/owllib/,
which has tests; the workflow only calls it. The checkout is main's: a job never
runs code from a pull request.
"""

from __future__ import annotations

import argparse
import contextlib
import hashlib
import json
import os
import re
import secrets
import signal
import subprocess
import sys
import tarfile
import tempfile
import time
import tomllib
from collections import deque
from collections.abc import Callable, Iterator, Mapping, Sequence
from dataclasses import dataclass
from datetime import UTC, datetime
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from owllib import (
    assignjob,
    assignments,
    batches,
    buildplan,
    claimjob,
    compiled,
    credit,
    environment,
    exported,
    ledger,
    ledgerjob,
    ledgerpush,
    lintreport,
    memory,
    mirror,
    mutants,
    pin,
    points,
    verdict,
    world,
)
from owllib.checks import base as check_base
from owllib.gitdata import EMPTY_TREE, GitError, Repository, clean_environment
from owllib.github import NOT_FOUND, REPOSITORY, GitHub, GitHubError
from owllib.scaffold import DUAL_MODEL
from owllib.verdict import Request, VerdictError

ROOT = Path(__file__).resolve().parents[2]
FAILED = 1
SWITCH = "OWL_CLAIMS"
REVIEWS = "OWL_REVIEWS"
INVITED = "OWL_INVITED"
AUTOMERGE = "OWL_AUTOMERGE"
ON = "on"
INVITED_ONLY = "invited"
EXPORT_PROGRAM = "owl-export"
# The export of given cells, after a build of part of the package.
EXPORT_CELLS_PROGRAM = "owl-export-cells"
# What the data job keeps of a build for the second export: the compiled library, which the
# export loads, and the export program itself.
LIBRARY_PARTS = (".lake/build/lib/lean", f".lake/build/bin/{EXPORT_PROGRAM}")
# Where the data job writes what the export reads besides main's checkout, in its inputs folder.
TEXTS_FOLDER = "texts"
LEDGER_FOLDER = "ledger"
POINTS_FOLDER = "points"
POINTS_FILE = "points.json"
LEDGER_BRANCH = "refs/heads/ledger"
# git ls-remote --exit-code ends with this status when the remote has no such ref.
NO_SUCH_REF = 2
# The step outputs when the verdict decides nothing: no automatic merge.
UNDECIDED = {"state": verdict.FAILURE, "automatic": verdict.NO, "kind": verdict.MAINTENANCE}
PENDING_DESCRIPTION = "Checking the pull request as it is now."

Runner = Callable[[Sequence[str], Mapping[str, str]], int]
Checker = Callable[[Path, Request, Path, Path | None], verdict.Examined]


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


@contextlib.contextmanager
def commands_stopped() -> Iterator[None]:
    """Print what comes within as plain text, with GitHub's workflow commands stopped.

    The claim and review jobs print the comments they write, and a comment can quote
    an issue, whose text can hold a workflow command; the runner reads none until the
    line that names the token made for this run.
    """
    token = secrets.token_hex(16)
    print(f"::stop-commands::{token}", flush=True)
    try:
        yield
    finally:
        print(f"::{token}::", flush=True)


def command_claims(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Run the claim job."""
    repository = environ.get("GITHUB_REPOSITORY", "")
    if not repository:
        print("jobs.py claims: GITHUB_REPOSITORY is not set")
        return FAILED
    switch = environ.get(SWITCH, "")
    switched_on = switch in (ON, INVITED_ONLY)
    if not switched_on:
        print(
            f"{SWITCH} is neither '{ON}' nor '{INVITED_ONLY}', so claims are not open: "
            "deciding without writing"
        )
    try:
        with commands_stopped():
            allowed = invited(environ) if switch == INVITED_ONLY else None
            if allowed is not None:
                print(
                    f"{SWITCH} is '{INVITED_ONLY}', so claims are open only to the "
                    f"{len(allowed)} accounts that {INVITED} lists"
                )
            return claimjob.run(
                GitHub(repository),
                arguments.root,
                bots=bots(environ),
                now=datetime.now(UTC),
                dry_run=arguments.dry_run or not switched_on,
                invited=allowed,
            )
    except (GitHubError, world.WorldError) as error:
        print(f"jobs.py claims: {error}")
        return FAILED


def invited(environ: Mapping[str, str]) -> frozenset[int]:
    """Return the numeric ids of the invited accounts, and say which entries are not one."""
    found: set[int] = set()
    for entry in re.split(r"[\s,]+", environ.get(INVITED, "")):
        if re.fullmatch(r"[0-9]+", entry):
            found.add(int(entry))
        elif entry:
            print(
                f"{INVITED} holds '{entry}', which is not a numeric account id; it is passed over"
            )
    return frozenset(found)


def command_reviews(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Run the review job, with the ledger branch if the repository has one."""
    repository = environ.get("GITHUB_REPOSITORY", "")
    if not repository:
        print("jobs.py reviews: GITHUB_REPOSITORY is not set")
        return FAILED
    switched_on = environ.get(REVIEWS, "") == ON
    if not switched_on:
        print(f"{REVIEWS} is not '{ON}', so assignments are not open: deciding without writing")
    try:
        with commands_stopped(), tempfile.TemporaryDirectory() as scratch:
            fetched = fetch_ledger(arguments.root, Path(scratch))
            files = assignjob.ledger_files(None if fetched is None else fetched[0])
            if fetched is None:
                print("There is no ledger branch, so the review job reads main alone")
            elif files is None:
                print(
                    f"The ledger at {fetched[1]} holds no cell yet, so the review job reads "
                    "main alone"
                )
            else:
                print(f"The review job reads the ledger at {fetched[1]}")
            allowed = invited(environ)
            if allowed:
                print(
                    f"{INVITED} lists {len(allowed)} accounts, so only they and Reviewers "
                    "are assigned a cross-read"
                )
            return assignjob.run(
                GitHub(repository),
                arguments.root,
                invited=allowed,
                now=datetime.now(UTC),
                dry_run=arguments.dry_run or not switched_on,
                files=files,
            )
    except (GitHubError, world.WorldError, InputError, ledger.LedgerError) as error:
        print(f"jobs.py reviews: {error}")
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


def check_pull(
    root: Path, request: Request, cache: Path, lint_report: Path | None
) -> verdict.Examined:
    """Fetch the pinned mirror, then run every check of owl check on the pull request.

    When the pull request moves the pin, the checks read the mirror at its pin. Its
    texts-pin.toml is read from git as data, and only a pin of the repository of
    main's pin is fetched, from there, with no credential, with the old pin's commit
    and the mirror's main branch, which the hash check reads to check the move. A
    pin of another repository is fetched from nowhere, and the hash check fails it.

    It also finds the build tooling the pull request changes, which leaves the Lean
    job's result unjudged.
    """
    print(environment.fetch_mirror(root, cache).detail)
    move = verdict.pin_move(root, request)
    pinned = None
    try:
        repo = pin.read(root).repo
    except pin.PinError:
        repo = None
    if move is not None and move.old.repo == repo:
        step = environment.fetch_move(move, cache)
        print(step.detail)
        if step.ok:
            pinned = move.new
    return verdict.examine(root, request, cache=cache, pinned=pinned, lint_report=lint_report)


def run_link(environ: Mapping[str, str]) -> str:
    """Return the link to this workflow run, which a commit status points to."""
    return (
        f"{environ.get('GITHUB_SERVER_URL', 'https://github.com')}/"
        f"{environ.get('GITHUB_REPOSITORY', '')}/actions/runs/{environ.get('GITHUB_RUN_ID', '')}"
    )


def command_pending(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    github: Callable[[str], GitHub] = GitHub,
) -> int:
    """Set the verdict's status on the pull request's head to pending, before it is judged.

    A run starts on every push and every edit of the description, which can change
    the kind the pull request declares. An earlier run's success would otherwise
    stand while this run works, and a merge could rest on it.
    """
    del arguments
    try:
        request = read_event(environ)
    except VerdictError as error:
        print(f"jobs.py pending: {error}")
        return FAILED
    if request.closed:
        print(f"#{request.number} is closed, so its status is left as it is")
        return 0
    write_outputs(environ, {"kind": verdict.declared_kind(request.body)[0]})
    try:
        github(environ.get("GITHUB_REPOSITORY", "")).set_status(
            request.head, "pending", verdict.CONTEXT, PENDING_DESCRIPTION, run_link(environ)
        )
    except GitHubError as error:
        print(f"jobs.py pending: {error}")
        return FAILED
    return 0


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
    link = run_link(environ)
    try:
        examined = checker(arguments.root, request, Path(arguments.cache), arguments.lint_report)
        outcomes = examined.outcomes
        if verdict.declared_kind(request.body)[0] == verdict.REVIEW:
            outcomes = (*outcomes, assignment_check(arguments.root, request, examined, calls))
        known = verdict.LOGIN_RE.fullmatch(request.author) is not None
        merged = calls.merged_pulls(request.author) if known else 0
        decided = verdict.judge(
            request,
            outcomes,
            environ.get("LEAN_RESULT", ""),
            merged,
            tooling=examined.tooling,
            mutated=(environ.get("MUTANTS_RESULT", ""), environ.get("MUTANTS_WORD", "")),
        )
        add, remove = decided.labels(calls.labels(request.number))
        for label in remove:
            calls.remove_label(request.number, label)
        if add:
            calls.add_labels(request.number, add)
        calls.set_status(request.head, decided.state, verdict.CONTEXT, decided.description(), link)
    except (
        VerdictError,
        GitError,
        GitHubError,
        InputError,
        world.WorldError,
        ledger.LedgerError,
    ) as error:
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


def assignment_check(
    root: Path, request: Request, examined: verdict.Examined, calls: GitHub
) -> check_base.Outcome:
    """Read from GitHub and the ledger what the assignment check needs, and run it.

    For each cross-read the pull request adds, the issue its record names, with its
    comments; for each dual-model reading, the writers of its cell, from the ledger
    branch if the repository has one.

    Raises:
        GitHubError: a call to GitHub failed.
        InputError: the ledger branch could not be fetched.
        world.WorldError: main's history cannot be read.
        ledger.LedgerError: a file of the ledger breaks a rule.
    """
    issues: dict[int, assignments.Request | None] = {}
    writers: dict[str, tuple[assignments.Account, ...] | None] = {}
    with tempfile.TemporaryDirectory() as scratch:
        files: Mapping[str, Mapping[str, Any]] | None = None
        fetched = False
        for review in examined.reviews:
            if isinstance(review, str):
                continue
            if review.kind == DUAL_MODEL:
                if not fetched:
                    found = fetch_ledger(root, Path(scratch))
                    files = assignjob.ledger_files(None if found is None else found[0])
                    fetched = True
                writers[review.cell] = assignjob.cell_writers(root, calls, review.cell, files)
            elif review.assignment not in issues:
                data = calls.issue(review.assignment)
                issues[review.assignment] = (
                    None
                    if data is None or "pull_request" in data
                    else assignjob.request_from(data, calls.comments(review.assignment))
                )
    return verdict.assignment_outcome(request, examined.reviews, issues, writers)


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


def has_export(root: Path, name: str = EXPORT_PROGRAM) -> bool:
    """Say whether main's lakefile declares the export program, or the program `name`."""
    try:
        package = tomllib.loads((root / "lakefile.toml").read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError):
        return False
    programs = package.get("lean_exe", [])
    return isinstance(programs, list) and any(
        isinstance(program, dict) and program.get("name") == name for program in programs
    )


class InputError(Exception):
    """Something the export reads could not be made ready."""


@dataclass(frozen=True)
class ExportInputs:
    """What the export reads besides main's checkout, and what it records about the checkout."""

    texts: Path
    """A folder that holds the text mirror at the pinned commit."""
    repo: str
    commit: str
    ledger: Path | None = None
    """A folder that holds the ledger branch, when the repository has one."""
    ledger_commit: str | None = None
    points: Path | None = None
    """The points computed from the ledger (points/1), when the repository has one."""

    def describe(self) -> str:
        """Say what the export reads."""
        ledger = (
            f"the ledger at {self.ledger_commit}, with the points computed from it"
            if self.ledger_commit is not None
            else "no ledger, since the repository has no ledger branch yet"
        )
        return (
            f"The export reads {self.repo} at {self.commit}, the pinned text mirror and {ledger}."
        )


def git_text(repository: Sequence[str], *arguments: str) -> subprocess.CompletedProcess[str]:
    """Run git on a repository, named by -C or --git-dir, with no inherited GIT_ variable."""
    return subprocess.run(
        ["git", *repository, *arguments],
        check=False,
        capture_output=True,
        text=True,
        env={**clean_environment(), "GIT_TERMINAL_PROMPT": "0"},
    )


def unpack(repository: Sequence[str], commit: str, into: Path) -> None:
    """Write the files of a commit to a new folder, as `git archive` gives them.

    Only regular files and folders are written, each inside the folder. A commit with no
    file, as the ledger branch starts, gives an empty folder: tarfile cannot read the
    archive that git makes of an empty tree.

    Raises:
        InputError: git could not give the commit's files.
    """
    into.mkdir(parents=True)
    tree = git_text(repository, "rev-parse", "--verify", "--quiet", f"{commit}^{{tree}}")
    if tree.returncode == 0 and tree.stdout.strip() == EMPTY_TREE:
        return
    command = ["git", *repository, "archive", "--format=tar", commit]
    with subprocess.Popen(
        command, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, env=clean_environment()
    ) as process:
        try:
            with tarfile.open(fileobj=process.stdout, mode="r|") as archive:
                archive.extractall(into, filter="data")
        except tarfile.TarError as error:
            process.kill()
            raise InputError(f"the files of {commit} could not be written: {error}") from error
    if process.returncode != 0:
        raise InputError(f"git archive could not give the files of {commit}")


def fetch_ledger(root: Path, into: Path) -> tuple[Path, str] | None:
    """Fetch the ledger branch, if the repository has one, and write its files under `into`.

    Return the folder and the commit, or None when there is no ledger branch. Its last
    commit alone is fetched, into a repository of its own that is then deleted: fetched
    into the checkout, it would make the checkout shallow, and the review job and the
    verdict read main's whole history there.

    Raises:
        InputError: the remote could not be asked, or the branch could not be fetched.
    """
    checkout = ["-C", str(root)]
    listed = git_text(checkout, "ls-remote", "--exit-code", "origin", LEDGER_BRANCH)
    if listed.returncode == NO_SUCH_REF:
        return None
    if listed.returncode != 0:
        raise InputError(f"git ls-remote could not list the ledger branch: {listed.stderr.strip()}")
    commit = listed.stdout.split()[0]
    address = git_text(checkout, "remote", "get-url", "origin").stdout.strip()
    folder = into / LEDGER_FOLDER
    with tempfile.TemporaryDirectory() as scratch:
        # Run in the checkout, as its remote's address may be relative to it.
        own = [*checkout, "--git-dir", scratch]
        for arguments in (
            ("init", "--quiet", "--bare"),
            ("fetch", "--quiet", "--no-tags", "--depth=1", address, commit),
        ):
            done = git_text(own, *arguments)
            if done.returncode != 0:
                raise InputError(f"the ledger branch could not be fetched: {done.stderr.strip()}")
        unpack(own, commit, folder)
    return folder, commit


def write_points(folder: Path, commit: str, into: Path) -> Path:
    """Compute the points from the ledger's files in `folder`, and write them under `into`.

    The formula is the checkout's tools/points.toml. Return the file written.

    Raises:
        InputError: a ledger file or the formula breaks its contract.
    """
    try:
        computed = points.compute(points.read_folder(folder), points.load_formula(), commit)
    except (ledger.LedgerError, points.PointsError) as error:
        raise InputError(f"the points could not be computed from the ledger: {error}") from error
    path = into / POINTS_FOLDER / POINTS_FILE
    path.parent.mkdir(parents=True)
    path.write_text(points.dumps(computed), encoding="utf-8")
    return path


def prepare_inputs(root: Path, into: Path, cache: Path, environ: Mapping[str, str]) -> ExportInputs:
    """Make ready what the export reads besides main's checkout, in the empty folder `into`.

    The text mirror's pinned commit is fetched into the cache, from OWL_TEXTS_URL or
    the pin's repository, and checked against the pin before its files are written.

    Raises:
        InputError: something could not be fetched, checked or written.
    """
    repo = environ.get("GITHUB_REPOSITORY", "")
    if not repo:
        raise InputError("GITHUB_REPOSITORY does not name the repository")
    into.mkdir(parents=True, exist_ok=True)
    if any(into.iterdir()):
        raise InputError(f"{into} is not empty")
    fetched = environment.fetch_mirror(root, cache, environ.get("OWL_TEXTS_URL") or None)
    if not fetched.ok:
        raise InputError(f"the text mirror: {fetched.detail}")
    print(fetched.detail)
    pinned = pin.read(root)
    git_dir = mirror.cache_repository(cache, pinned.repo)
    unpack(["--git-dir", str(git_dir)], pinned.commit, into / TEXTS_FOLDER)
    head = git_text(["-C", str(root)], "rev-parse", "HEAD")
    if head.returncode != 0:
        raise InputError(f"the checkout's commit cannot be read: {head.stderr.strip()}")
    fetched_ledger = fetch_ledger(root, into)
    if fetched_ledger is None:
        return ExportInputs(into / TEXTS_FOLDER, repo, head.stdout.strip())
    folder, commit = fetched_ledger
    scores = write_points(folder, commit, into)
    return ExportInputs(into / TEXTS_FOLDER, repo, head.stdout.strip(), folder, commit, scores)


def export_command(
    root: Path, out: Path, image: str | None, inputs: ExportInputs, *, built: bool = False
) -> list[str]:
    """Return the command that runs the export into `out`: in the image with no network.

    In the image, the checkout is the working folder, and the mirror, the ledger and the
    points are read-only. Where `built`, the export program in .lake runs with no build;
    otherwise Lake builds what it lacks, memory.PROCESSES Lean processes at a time in
    the image, as in_image runs them.
    """
    named = ["--repo", inputs.repo, "--commit", inputs.commit]
    program = ["lake", "env", f"{LIBRARY_PARTS[1]}"] if built else ["lake", "exe", EXPORT_PROGRAM]
    if image is None:
        ledger = (
            ["--ledger", str(inputs.ledger), "--ledger-commit", inputs.ledger_commit]
            if inputs.ledger is not None and inputs.ledger_commit is not None
            else []
        )
        if ledger and inputs.points is not None:
            ledger += ["--points", str(inputs.points)]
        return [*program, str(out), "--texts", str(inputs.texts), *named, *ledger]
    volumes = [
        "--volume",
        f"{root}:/work",
        "--volume",
        f"{out}:/out",
        "--volume",
        f"{inputs.texts}:/texts:ro",
    ]
    ledger = []
    if inputs.ledger is not None and inputs.ledger_commit is not None:
        volumes += ["--volume", f"{inputs.ledger}:/ledger:ro"]
        ledger = ["--ledger", "/ledger", "--ledger-commit", inputs.ledger_commit]
        if inputs.points is not None:
            volumes += ["--volume", f"{inputs.points.parent}:/points:ro"]
            ledger += ["--points", f"/points/{inputs.points.name}"]
    return [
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
        *program,
        "/out",
        "--texts",
        "/texts",
        *named,
        *ledger,
    ]


LINT_REPORT = "lint-report.json"
# The audit program main's checkout builds, the lint and the axiom audit, and the
# build of Core and the topics it reads names from when a pull request changes
# them, as the containers see them.
MAIN_AUDIT = "/main/.lake/build/bin/owl-audit"
STAGED_LIBRARY = "/work/.lake/build/lib/lean"
# The audit program a checkout builds for itself, as the container sees it. Only
# the check stage runs it, which runs the pull request's code anyway.
OWN_AUDIT = "/work/.lake/build/bin/owl-audit"
LIBRARY_PATHS = ("OWL/Core.lean", "OWL/Core/", "OWL/Topics/")
# Where a container sees the folder of the build's plan (owllib.buildplan).
PLAN_MOUNT = "/plan"
# The tag the image workflow publishes from main, the label it writes on the image,
# and the files that label digests: those the image is built from.
PUBLISHED_TAG = "main"
INPUTS_LABEL = "owl.build-inputs"
IMAGE_INPUTS = ("Dockerfile", "lean-toolchain")


def library_files(root: Path) -> dict[str, bytes]:
    """Return the Lean files of Core and the topics in a checkout, with their contents."""
    found: dict[str, bytes] = {}
    for path in sorted((root / "OWL").rglob("*.lean")):
        name = path.relative_to(root).as_posix()
        if name.startswith(LIBRARY_PATHS) and path.is_file() and not path.is_symlink():
            found[name] = path.read_bytes()
    return found


def changes_library(main: Path, staged: Path) -> bool:
    """Say whether the staged files hold another Core or other topics than main's."""
    return library_files(main) != library_files(staged)


def in_image(image: str | None, mounts: Sequence[str], command: Sequence[str]) -> list[str]:
    """Return a command run in the image with no network, as this user, with `mounts`.

    In the image, Lake runs at most memory.PROCESSES Lean processes at once
    (`LEAN_NUM_THREADS`, owllib.memory).
    """
    if image is None:
        return list(command)
    volumes = [part for mount in mounts for part in ("--volume", mount)]
    user = f"{os.getuid()}:{os.getgid()}"
    return [
        *("docker", "run", "--rm", "--network", "none", "--user", user),
        *("--env", f"LEAN_NUM_THREADS={memory.PROCESSES}"),
        *volumes,
        *("--workdir", "/work", image, *command),
    ]


def lint_command(
    main: Path, staged: Path, out: Path, image: str | None, *, names: bool = False
) -> list[str]:
    """Return the command that runs main's lint over the staged files, read-only."""
    if image is None:
        program = str(main / ".lake" / "build" / "bin" / "owl-audit")
        library = str(staged / compiled.LIBRARY)
        root, report = str(staged), str(out / LINT_REPORT)
    else:
        program, library, root, report = MAIN_AUDIT, STAGED_LIBRARY, "/work", f"/out/{LINT_REPORT}"
    mounts = (f"{main}:/main:ro", f"{staged}:/work:ro", f"{out}:/out")
    extra = ["--names", library] if names else []
    return in_image(image, mounts, [program, "lint", "--root", root, "--report", report, *extra])


def build_mounts(staged: Path) -> tuple[str, str]:
    """Return the mounts of a build of the staged files: read-only, but for `.lake`.

    The build writes its compiled files and nothing else, so the sources, the
    lakefile, the toolchain and the audit's sources stay as they were staged.
    The `.lake` folder must exist before the container starts.
    """
    return (f"{staged}:/work:ro", f"{staged / '.lake'}:/work/.lake")


def library_build_command(staged: Path, image: str | None) -> list[str]:
    """Return the command that builds the staged Core and topics."""
    return in_image(image, build_mounts(staged), ["lake", "build", "Core", "Topics"])


def build_commands(
    staged: Path,
    image: str | None,
    targets: Sequence[str] | None = None,
    alone: Sequence[str] = (),
) -> list[list[str]]:
    """Return the commands that build the staged files, with warnings as errors, in order.

    First each module of `alone`, those over the memory budget, in a Lake run of its
    own, with what it imports, so that no two of them build at once; then the rest,
    memory.PROCESSES Lean processes at a time in the image (owllib.memory). Without
    `targets`, the rest is the whole package; with them, Core, the topics and those
    source paths, as a plan gives them (owllib.buildplan).
    """
    mounts = build_mounts(staged)
    parts = [] if targets is None else ["Core", "Topics", *targets]
    return [
        *(in_image(image, mounts, ["lake", "build", "--wfail", module]) for module in alone),
        in_image(image, mounts, ["lake", "build", "--wfail", *parts]),
    ]


def build_in_passes(
    commands: Sequence[Sequence[str]],
    run_one: Callable[[Sequence[str]], int],
    measure: Callable[[], memory.Sampler] = memory.Sampler,
) -> tuple[int, memory.Sampler]:
    """Run a build's commands in order, while the memory of its Lean processes is read.

    Return the status of the last command that ran, which stops the build when it is
    not 0, and what was read. Print each module's peak (memory.lines).
    """
    status = 0
    with measure() as measured:
        for command in commands:
            status = run_one(command)
            if status != 0:
                break
    for line in memory.lines(measured.peaks, available=measured.available):
        print(line)
    return status, measured


def memory_failed(measured: memory.Sampler, budget: memory.Budget, *, own: bool) -> bool:
    """Print each module whose peak breaks the budget; say whether the build fails for it.

    A module that took too much fails (memory.judge). A listed module within the budget
    (memory.within) fails where the list is the change's own, and only warns where the
    list is main's and the files are a pull request's: only the pull request can take the
    module off the list. A module within the budget but above its warning only warns
    (memory.early).
    """
    problems = memory.judge(measured.peaks, budget)
    leaving = memory.within(measured.peaks, budget, own=own)
    for problem in problems + (leaving if own else []):
        print(f"::error::{annotation(problem)}")
    for warning in memory.early(measured.peaks, budget) + ([] if own else leaving):
        print(f"::warning::{annotation(warning)}")
    return bool(problems or (own and leaving))


def alone_line(alone: Sequence[str]) -> str:
    """Say which modules a build compiles one at a time, first."""
    modules = check_base.counted(len(alone), "module", "modules")
    return f"First the {modules} over the memory budget, one at a time: {', '.join(alone)}."


def lint_once(runner: Runner, command: Sequence[str]) -> int | None:
    """Run main's lint; return its status, 0 or 1, or None when it could not run."""
    status = runner(command, {})
    if status in (0, 1):
        return status
    print(f"::error::main's lint could not run (status {status})")
    return None


def library_problem(report: Path) -> str | None:
    """Say why the staged Core and topics must not be built, from the lint's report."""
    try:
        found = lintreport.load(report)
    except lintreport.LintReportError as error:
        return str(error)
    if any(found.files.get(problem.place.file) == "library" for problem in found.problems):
        return "The lint rejected files of Core or the topics, so nothing is built."
    return None


def command_lint(
    arguments: argparse.Namespace, environ: Mapping[str, str], runner: Runner = run
) -> int:
    """Run main's lint over the staged files; read them again with their own Core if it changed.

    It builds the pull request's Core and topics only when the lint found nothing
    wrong in them, so the job never compiles a file the lint rejected.
    """
    del environ
    main, staged, out, image = arguments.main, arguments.staged, arguments.out, arguments.image
    out.mkdir(parents=True, exist_ok=True)
    status = lint_once(runner, lint_command(main, staged, out, image))
    if status is None or not changes_library(main, staged):
        return FAILED if status is None else status
    problem = library_problem(out / LINT_REPORT)
    if problem is not None:
        print(f"::error::{problem}")
        return FAILED
    print("The pull request changes Core or the topics: building them, to read its cells again.")
    (staged / ".lake").mkdir(exist_ok=True)
    if runner(library_build_command(staged, image), {}) != 0:
        print("::error::The pull request's Core and topics do not build.")
        return FAILED
    status = lint_once(runner, lint_command(main, staged, out, image, names=True))
    return FAILED if status is None else status


def planned(arguments: argparse.Namespace) -> buildplan.Plan | None:
    """Read the plan in the folder --plan names, or None without one.

    Raises:
        PlanError: the folder holds no plan that can be read.
    """
    folder = getattr(arguments, "plan", None)
    return None if folder is None else buildplan.read_plan(folder)


def partial(plan: buildplan.Plan | None) -> buildplan.Plan | None:
    """Return a plan of part of the package, or None for a whole build."""
    return None if plan is None or plan.whole else plan


def command_build(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    runner: Runner = run,
    budget: memory.Budget | None = None,
    measure: Callable[[], memory.Sampler] = memory.Sampler,
) -> int:
    """Build the staged files with warnings as errors, where the build can write only `.lake`.

    With --plan, a build of part of the package builds what the plan lists. The
    modules over the memory budget of this checkout, `budget` when given, build
    first, one at a time (build_commands). It prints the peak memory of each module
    it compiled, and fails where one breaks the budget, even when the build passed
    (owllib.memory). Where the staged files are not this checkout's, as in the
    verdict, the budget is main's and the files are a pull request's, so a listed
    module that took no more than the budget only warns (memory_failed).
    """
    del environ
    try:
        plan = partial(planned(arguments))
        budget = memory.load(ROOT) if budget is None else budget
    except (buildplan.PlanError, memory.BudgetError) as error:
        print(f"::error::{annotation(str(error))}")
        return FAILED
    if plan is not None:
        print(
            f"Building Core, the topics and the plan's "
            f"{check_base.counted(len(plan.targets), 'target', 'targets')}: "
            f"{check_base.counted(len(plan.modules), 'module', 'modules')} in all."
        )
    targets = None if plan is None else plan.targets
    alone = budget.alone(None if plan is None else plan.modules)
    if alone:
        print(alone_line(alone))
    (arguments.staged / ".lake").mkdir(exist_ok=True)
    commands = build_commands(arguments.staged, arguments.image, targets, alone)
    status, measured = build_in_passes(commands, lambda command: runner(command, {}), measure)
    own = arguments.staged.resolve() == ROOT
    over = memory_failed(measured, budget, own=own)
    return 0 if status == 0 and not over else FAILED


def main_imports_command(main: Path, staged: Path, out: Path, image: str | None) -> list[str]:
    """Return the command that reads the staged files' imports with main's audit program.

    The program was built in main's checkout before any file of the pull request
    was present. The staged folder is read-only to it; it writes the plan's folder.
    """
    if image is None:
        program = str(main / ".lake" / "build" / "bin" / "owl-audit")
        return [
            program,
            "imports",
            "--root",
            str(staged),
            "--out",
            str(out / buildplan.IMPORTS_FILE),
        ]
    mounts = (f"{main}:/main:ro", f"{staged}:/work:ro", f"{out}:{PLAN_MOUNT}")
    written = f"{PLAN_MOUNT}/{buildplan.IMPORTS_FILE}"
    return in_image(image, mounts, [MAIN_AUDIT, "imports", "--root", "/work", "--out", written])


def own_imports_command(checkout: Path, out: Path, image: str | None) -> list[str]:
    """Return the command that reads a checkout's imports with the audit program it built.

    The lint step built the program; the checkout is read-only to it. Only the
    check stage runs it, which runs the pull request's code anyway.
    """
    if image is None:
        program = str(checkout / ".lake" / "build" / "bin" / "owl-audit")
        written = str(out / buildplan.IMPORTS_FILE)
        return [program, "imports", "--root", str(checkout), "--out", written]
    mounts = (f"{checkout}:/work:ro", f"{out}:{PLAN_MOUNT}")
    written = f"{PLAN_MOUNT}/{buildplan.IMPORTS_FILE}"
    return in_image(image, mounts, [OWN_AUDIT, "imports", "--root", "/work", "--out", written])


def changed_paths(arguments: argparse.Namespace) -> tuple[list[str], list[str]]:
    """Return the paths a change touches and the command that reads the head's imports.

    With --main and --staged, for the verdict: main's tree against the staged
    folder, under OWL/, byte for byte; the stage wrote main's files everywhere
    else. With --base, for the check stage: the commit it names against the
    checkout's.

    Raises:
        PlanError: the options name neither.
        GitError: git cannot read the commits.
    """
    out, image = arguments.out, arguments.image
    if arguments.staged is not None and arguments.main is not None:
        repository = Repository(arguments.main)
        base = buildplan.tree_files(repository, repository.resolve("HEAD"))
        paths = buildplan.differing(base, buildplan.folder_files(arguments.staged))
        return paths, main_imports_command(arguments.main, arguments.staged, out, image)
    if arguments.base is not None and arguments.staged is None and arguments.main is None:
        checkout = arguments.checkout
        repository = Repository(checkout)
        head = repository.resolve("HEAD")
        paths = [
            change.path for change in repository.changes(repository.resolve(arguments.base), head)
        ]
        return paths, own_imports_command(checkout, out, image)
    raise buildplan.PlanError("give --main with --staged, --base, or --full")


def command_plan(
    arguments: argparse.Namespace, environ: Mapping[str, str], runner: Runner = run
) -> int:
    """Plan the build of a change, write the plan to OUT, print it, and add it to the summary.

    With --full, the build is whole, for the reason given. Otherwise the plan
    comes from the paths the change touches (`changed_paths`) and, unless one of
    them asks for a whole build, from the imports the audit program reads in the
    head's headers (owllib.buildplan).
    """
    out: Path = arguments.out
    try:
        if arguments.full is not None:
            plan = buildplan.whole(arguments.full)
        else:
            paths, imports = changed_paths(arguments)
            if reasons := buildplan.full_reasons(paths):
                plan = buildplan.Plan(full=reasons)
            else:
                out.mkdir(parents=True, exist_ok=True)
                if runner(imports, {}) != 0:
                    raise buildplan.PlanError("the audit program could not read the imports")
                found = buildplan.read_imports(out / buildplan.IMPORTS_FILE)
                plan = buildplan.make_plan(paths, found)
    except (buildplan.PlanError, GitError, OSError) as error:
        print(f"::error::The build could not be planned: {annotation(str(error))}")
        return FAILED
    buildplan.write_plan(plan, out)
    text = buildplan.describe(plan)
    print(text)
    append(environ, "GITHUB_STEP_SUMMARY", f"### The build's plan\n\n{text}\n")
    return 0


Capturer = Callable[[Sequence[str]], mutants.Built]


def capture(command: Sequence[str]) -> mutants.Built:
    """Run a command, without a shell, and return its status and the end of what it wrote."""
    try:
        done = subprocess.run(
            command, capture_output=True, text=True, errors="replace", check=False
        )
    except OSError as error:
        return mutants.Built(FAILED, f"{command[0]} could not start: {error}")
    return mutants.Built(done.returncode, mutants.tail(done.stdout + done.stderr))


def copy_lint(main: Path, image: str, runner: Runner = run) -> mutants.Linter:
    """Return main's lint over a copy, in the image with no network: both read-only."""

    def lint(copy: Path) -> lintreport.Report:
        with tempfile.TemporaryDirectory(prefix="owl-lint-") as temporary:
            out = Path(temporary)
            status = runner(lint_command(main, copy, out, image), {})
            if status not in (0, 1):
                raise mutants.MutantError(f"main's lint could not run (status {status})")
            try:
                return lintreport.load(out / LINT_REPORT)
            except lintreport.LintReportError as error:
                raise mutants.MutantError(str(error)) from error

    return lint


def copy_build(image: str, capturer: Capturer = capture) -> mutants.Builder:
    """Return a build of modules in a copy, in the image with no network, with warnings as errors.

    The copy is the job's own, made for the build, so the build may write all of it.
    """

    def build(copy: Path, modules: Sequence[str]) -> mutants.Built:
        return capturer(in_image(image, (f"{copy}:/work",), [*mutants.BUILD, *modules]))

    return build


def command_mutants(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    runner: Runner = run,
    capturer: Capturer = capture,
) -> int:
    """Change copies of each cell whose reviews the pull request changes, and run its cases.

    It writes one word, the step output `word`, and fails only when it cannot read the
    pull request. What it prints comes after a `stop-commands` workflow command, since
    a build's last lines are the pull request's text.
    """
    try:
        request = read_event(environ)
        folders = () if request.closed else verdict.reviewed_cells(arguments.main, request)
    except (VerdictError, GitError) as error:
        print(f"jobs.py mutants: {error}")
        return FAILED
    results: list[mutants.Result] = []
    with commands_stopped():
        if not folders:
            print("The pull request changes no cell's reviews, or is closed: nothing to change.")
        for number, folder in enumerate(folders, start=1):
            try:
                result = mutants.mutate(
                    arguments.staged,
                    folder,
                    arguments.work / str(number),
                    lint=copy_lint(arguments.main, arguments.image, runner),
                    build=copy_build(arguments.image, capturer),
                )
            except mutants.MutantError as error:
                result = mutants.Result(folder, unjudged=str(error))
            print("\n".join(result.lines()))
            results.append(result)
    word = mutants.word(results)
    write_outputs(environ, {"word": word})
    print(f"The mutation check's word for the verdict: {word}")
    return 0


def plan_options(plan: Path | None, image: str | None) -> tuple[tuple[str, ...], list[str]]:
    """Return the mount of a plan's folder, read-only, and the option that names its list.

    Without a plan, there is neither, and a reader reads every module of the package.
    """
    if plan is None:
        return (), []
    if image is None:
        return (), ["--modules", str(plan / buildplan.MODULES_FILE)]
    return (f"{plan}:{PLAN_MOUNT}:ro",), ["--modules", f"{PLAN_MOUNT}/{buildplan.MODULES_FILE}"]


def kernel_command(
    main: Path | None,
    staged: Path,
    image: str,
    plan: Path | None = None,
    alone: Sequence[str] = (),
) -> list[str]:
    """Return the command that replays the staged compiled files through Lean's kernel.

    The audit program's `kernel` command replays every declaration of each compiled
    module under OWL/ but the audit's, against the modules it imports, as Lean's
    `leanchecker` does, but one module after another in each of a few processes,
    memory.PROCESSES here: `leanchecker` replays every module at once, in one
    process, and Lean 4.36's lookup of compiled files then reads memory that another
    module's replay has freed, so it dies of a segmentation fault on some runs. The
    modules `alone`, those over the memory budget, are replayed first, one at a time.
    With `main`, it is main's program; without it, the checkout's own. Both folders
    are read-only. With `plan`, the folder of a plan of part of the package, it reads
    the modules the plan lists, read-only too (`plan_options`).
    """
    return audit_command(main, staged, image, "kernel", plan, options=kernel_options(alone))


def kernel_options(alone: Sequence[str] = ()) -> list[str]:
    """Return the options of the kernel replay: its parts, and the modules it replays alone."""
    return [
        *("--parts", str(memory.PROCESSES)),
        *(part for module in alone for part in ("--alone", module)),
    ]


def audit_command(  # noqa: PLR0913  (each is one input of the command)
    main: Path | None,
    staged: Path,
    image: str,
    audit: str,
    plan: Path | None = None,
    *,
    options: Sequence[str] = (),
) -> list[str]:
    """Return the command that runs one of the audits over the staged build, read-only.

    With `main`, it is main's program, built before any file of the pull request
    was present, in a folder the build never saw; without it, the checkout's own.
    With `plan`, it reads the modules the plan lists (`plan_options`). `options`
    come last.
    """
    mounts, listed = plan_options(plan, image)
    if main is None:
        command = [OWN_AUDIT, audit, *listed, *options]
        return in_image(image, (f"{staged}:/work:ro", *mounts), command)
    command = [MAIN_AUDIT, audit, *listed, *options]
    return in_image(image, (f"{main}:/main:ro", f"{staged}:/work:ro", *mounts), command)


def axioms_command(
    main: Path | None, staged: Path, image: str, plan: Path | None = None
) -> list[str]:
    """Return the command that runs the axiom audit over the staged build, read-only."""
    return audit_command(main, staged, image, "axioms", plan)


def code_command(
    main: Path | None, staged: Path, image: str, plan: Path | None = None
) -> list[str]:
    """Return the command that runs the compiled-code audit over the staged build, read-only.

    The audit refuses a declaration that is compiled from anything but the
    definition the kernel checked: the data export runs compiled code.
    """
    return audit_command(main, staged, image, "code", plan)


@dataclass(frozen=True)
class Ended:
    """How a program ended: its exit status, the seconds it ran and its error output."""

    status: int
    seconds: float
    errors: str


Reporter = Callable[[Sequence[str]], Ended]
# How many of the last lines of a program's error output a failed step repeats.
ERROR_LINES = 12
# The status a container's program gets when a signal kills it is this plus the
# signal's number.
SIGNALLED = 128


def run_reporting(command: Sequence[str]) -> Ended:
    """Run a command, without a shell, and return how it ended.

    Its output goes to the log as it comes, and so does its error output, which is
    also kept, so that a failure can say what the program last wrote there.
    """
    start = time.monotonic()
    kept: deque[str] = deque(maxlen=ERROR_LINES)
    with subprocess.Popen(command, stderr=subprocess.PIPE, text=True, errors="replace") as process:
        assert process.stderr is not None  # noqa: S101  (stderr is a pipe)
        for line in process.stderr:
            sys.stderr.write(line)
            sys.stderr.flush()
            kept.append(line.rstrip("\n"))
        status = process.wait()
    return Ended(status, time.monotonic() - start, "\n".join(kept))


def signal_name(number: int) -> str:
    """Return the name of a signal, such as SIGSEGV, or its number when it has none here."""
    try:
        return signal.Signals(number).name
    except ValueError:
        return f"signal {number}"


def ending(status: int) -> str:
    """Say how a program ended, from its exit status.

    A program run here that a signal killed has the signal's number, negated, as its
    status. In a container, docker gives it 128 plus the number, and gives 125 to
    127 when the container itself could not run the program.
    """
    docker = {
        125: "docker could not run the container",
        126: "the program could not be started",
        127: "the program was not found",
    }
    if status in docker:
        return f"exit status {status}: {docker[status]}"
    if 0 <= status <= SIGNALLED:
        return f"exit status {status}"
    number = -status if status < 0 else status - SIGNALLED
    said = f"exit status {status}: killed by {signal_name(number)}"
    if number == signal.SIGKILL:
        said += ", the signal the kernel's out-of-memory killer sends"
    return said


def annotation(text: str) -> str:
    """Return text as the message of a workflow command, its line breaks kept."""
    return text.replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")


def say_failure(what: str, ended: Ended) -> None:
    """Print a failed step's error, with how its program ended and its last error output."""
    told = f"{what} It ended with {ending(ended.status)}, after {ended.seconds:.0f} s."
    if ended.errors.strip():
        told += f" The end of its error output:\n{ended.errors}"
    else:
        told += " It wrote nothing to its error output."
    print(f"::error::{annotation(told)}")


def library_failed(main: Path | None, staged: Path) -> bool:
    """Print what in the build's library folder fails the re-check; say whether anything did.

    The folder must hold only the package's compiled files. When the pull request
    leaves Core and the topics as they are, their compiled files must be main's,
    byte for byte. The build named the files, so their names are escaped.
    """
    problems = compiled.library_problems(staged)
    for problem in problems:
        print(f"::error::{annotation(problem)}")
    if problems:
        print(
            "::error::The build's library folder holds more than the package's own compiled "
            "files, which the kernel replay checks."
        )
        return True
    if main is None or changes_library(main, staged):
        return False
    problems = compiled.library_differences(main / compiled.LIBRARY, staged / compiled.LIBRARY)
    for problem in problems:
        print(f"::error::{annotation(problem)}")
    if problems:
        print(
            "::error::The pull request leaves Core and the topics as they are, yet its build "
            "wrote other compiled files for them than main's build."
        )
        return True
    print("Core and the topics: the build's compiled files are main's, byte for byte.")
    return False


@dataclass(frozen=True)
class BuildReader:
    """A program that reads the build as data, and what the job says of how it ended.

    It failed when it ended with status 1, and could not run to its end with any
    other status but 0. `passed` is said with the seconds it took.
    """

    command: Callable[[Path | None, Path, str, Path | None, Sequence[str]], list[str]]
    failed: str
    stopped: str
    passed: str


# The programs that read the build, in the order they run. Each is given the main
# checkout, the staged folder, the image, the plan's folder and the modules over the
# memory budget, which only the kernel replay reads.
BUILD_READERS = (
    BuildReader(
        kernel_command,
        "The kernel replay failed: Lean's kernel did not accept a compiled"
        " declaration, a module has no compiled file, a compiled module is not"
        " one the plan lists, or a module imports one that the replay does not"
        " check.",
        "The kernel replay could not run to its end.",
        "Lean's kernel replayed every compiled declaration in {:.0f} s.",
    ),
    BuildReader(
        lambda main, staged, image, plan, alone: axioms_command(main, staged, image, plan),
        "The axiom audit failed: a declaration rests on another axiom, a"
        " module has no compiled file, or a compiled module is not one the plan"
        " lists.",
        "The axiom audit could not run to its end.",
        "The axiom audit read the compiled package in {:.0f} s.",
    ),
    BuildReader(
        lambda main, staged, image, plan, alone: code_command(main, staged, image, plan),
        "The compiled-code audit failed: a declaration is compiled from something"
        " other than the definition the kernel checked, a module has no compiled"
        " file, or a compiled module is not one the plan lists.",
        "The compiled-code audit could not run to its end.",
        "The compiled-code audit read the compiled package in {:.0f} s.",
    ),
)


def plan_failed(plan: buildplan.Plan, staged: Path) -> bool:
    """Print where the build did not compile exactly what its plan lists; say whether it did not.

    Each listed module must have its compiled file, and no other module but the
    audit's may have one (compiled.plan_problems).
    """
    problems = compiled.plan_problems(staged, plan.modules)
    for problem in problems:
        print(f"::error::{annotation(problem)}")
    if problems:
        print(
            "::error::The build did not compile exactly the modules its plan lists, so "
            "nothing reads them."
        )
        return True
    modules = check_base.counted(len(plan.modules), "module", "modules")
    print(f"The build compiled the {modules} its plan lists, and no other.")
    return False


def command_recheck(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    reporter: Reporter = run_reporting,
    budget: memory.Budget | None = None,
) -> int:
    """Check what the build wrote, as data, with programs it could not reach.

    First the library folder (library_failed), and after a build of part of the
    package, whether it compiled exactly what its plan lists (plan_failed). Then
    Lean's kernel replays every compiled module but the audit's, the modules over
    the memory budget of this checkout, `budget` when given, first and one at a
    time, the axiom audit walks every declaration, and the compiled-code audit reads
    what each declaration is compiled from: BUILD_READERS, each run only once the
    one before it passed, and each given the plan's list, which it checks again
    itself.
    """
    del environ
    main, staged, image = arguments.main, arguments.staged, arguments.image
    try:
        plan = partial(planned(arguments))
        budget = memory.load(ROOT) if budget is None else budget
    except (buildplan.PlanError, memory.BudgetError) as error:
        print(f"::error::{annotation(str(error))}")
        return FAILED
    if library_failed(main, staged):
        return FAILED
    if plan is not None and plan_failed(plan, staged):
        return FAILED
    folder = None if plan is None else arguments.plan
    alone = budget.alone(None if plan is None else plan.modules)
    for reader in BUILD_READERS:
        ended = reporter(reader.command(main, staged, image, folder, alone))
        if ended.status != 0:
            say_failure(reader.failed if ended.status == 1 else reader.stopped, ended)
            return FAILED
        print(reader.passed.format(ended.seconds))
    return 0


def published_image(environ: Mapping[str, str]) -> str | None:
    """Return the image the image workflow publishes from main, for this repository."""
    repository = environ.get("GITHUB_REPOSITORY", "").strip().lower()
    return f"ghcr.io/{repository}-build:{PUBLISHED_TAG}" if repository else None


def image_inputs(root: Path) -> str:
    """Return the digest of the files the build image is built from, in a checkout."""
    digest = hashlib.sha256()
    for name in IMAGE_INPUTS:
        data = (root / name).read_bytes()
        digest.update(f"{name}\0{len(data)}\0".encode())
        digest.update(data)
    return digest.hexdigest()


def read_output(command: Sequence[str]) -> str | None:
    """Run a command and return what it prints, or None when it fails."""
    result = subprocess.run(list(command), check=False, capture_output=True, text=True)
    return result.stdout if result.returncode == 0 else None


Reader = Callable[[Sequence[str]], str | None]


def command_image(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    runner: Runner = run,
    reader: Reader = read_output,
) -> int:
    """Make the build image: pull main's published one if it was built from these files.

    The pull holds no credential. The image workflow labels the image it publishes
    with the digest of the Dockerfile and lean-toolchain it was built from, and only
    a push to main publishes it, so a pull request can change neither the image nor
    its label. When the pull fails, or the label is not this checkout's digest, the
    image is built from this checkout's Dockerfile.
    """
    tag, root = arguments.tag, arguments.root
    wanted = image_inputs(root)
    published = published_image(environ)
    if published is None:
        print("No repository is named, so there is no published image to pull.")
    elif runner(["docker", "pull", "--quiet", published], {}) != 0:
        print(
            f"::notice title=Image built::{published} could not be pulled without a credential, "
            "so the image is built from the Dockerfile."
        )
    else:
        label = f'{{{{ index .Config.Labels "{INPUTS_LABEL}" }}}}'
        found = reader(["docker", "image", "inspect", "--format", label, published])
        if found is not None and found.strip() == wanted:
            print(f"Pulled {published}, built from this Dockerfile and lean-toolchain.")
            return 0 if runner(["docker", "tag", published, tag], {}) == 0 else FAILED
        print(
            f"::notice title=Image built::{published} was built from another Dockerfile or "
            "lean-toolchain, so the image is built from this one."
        )
    return 0 if runner(["docker", "build", "--tag", tag, str(root)], {}) == 0 else FAILED


def command_image_label(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Print the label the image workflow writes on the image it publishes."""
    del environ
    print(f"{INPUTS_LABEL}={image_inputs(arguments.root)}")
    return 0


def export_cells_command(
    root: Path, out: Path, image: str | None, inputs: ExportInputs, plan: Path
) -> list[str]:
    """Return the command that runs the export of the cells a plan marks, into `out`.

    As `export_command`, in the image with no network, with the plan's folder
    read-only too. It reads no points, which feed only the board it does not write.
    """
    listed = (
        str(plan / buildplan.CELLS_FILE)
        if image is None
        else f"{PLAN_MOUNT}/{buildplan.CELLS_FILE}"
    )
    named = ["--cells", listed, "--repo", inputs.repo, "--commit", inputs.commit]
    program = ["lake", "exe", EXPORT_CELLS_PROGRAM]
    has_ledger = inputs.ledger is not None and inputs.ledger_commit is not None
    if image is None:
        ledger = ["--ledger", str(inputs.ledger), "--ledger-commit", str(inputs.ledger_commit)]
        return [
            *program,
            str(out),
            "--texts",
            str(inputs.texts),
            *named,
            *(ledger if has_ledger else []),
        ]
    volumes = [
        f"{root}:/work",
        f"{out}:/out",
        f"{inputs.texts}:/texts:ro",
        f"{plan}:{PLAN_MOUNT}:ro",
    ]
    ledger = []
    if has_ledger:
        volumes.append(f"{inputs.ledger}:/ledger:ro")
        ledger = ["--ledger", "/ledger", "--ledger-commit", str(inputs.ledger_commit)]
    return in_image(image, volumes, [*program, "/out", "--texts", "/texts", *named, *ledger])


def cell_notes(folder: Path) -> list[str]:
    """Say where the files of the export of given cells, in `folder`, may not be Publish's.

    A need on a cell the export did not run reads as missing, and a scope that only
    another cell's delegation or an interaction record makes known reads as unknown.
    The files have passed their check before they are read here.
    """
    written: dict[str, dict[str, Any]] = {}
    for path in sorted((folder / "cells").rglob("*.json")):
        data = json.loads(path.read_text(encoding="utf-8"))
        written[str(data["cell"])] = data
    notes: list[str] = []
    for cell, data in sorted(written.items()):
        missing = [str(need) for need in data.get("needs", []) if need not in written]
        if missing:
            notes.append(
                f"{cell} needs {', '.join(missing)}, which this export did not run: its file "
                "reads that answer as missing, as for a cell not written yet."
            )
        if data.get("scope_known") is False:
            notes.append(
                f"{cell}: its scope reads as unknown here. Only another cell's delegation or an "
                "interaction record can make it known, and this export ran neither."
            )
    return notes


def report_files(folder: Path, *, cells_only: bool = False) -> exported.Report:
    """Check the data files in a folder against their contracts, and print what was found."""
    report = exported.check(folder, cells_only=cells_only)
    for problem in report.problems:
        print(f"::error::{problem}")
    files = check_base.counted(report.files, "data file", "data files")
    problems = check_base.counted(len(report.problems), "problem", "problems")
    print(f"{files} checked, {problems}")
    return report


Preparer = Callable[[Path, Path, Path, Mapping[str, str]], ExportInputs]


def write_library(root: Path, into: Path) -> None:
    """Write the compiled library and the export program in the checkout's .lake to a tar file.

    Raises:
        InputError: the build left one of them out.
    """
    missing = [part for part in LIBRARY_PARTS if not (root / part).exists()]
    if missing:
        raise InputError(f"the build left no {', '.join(missing)}")
    into.parent.mkdir(parents=True, exist_ok=True)
    with tarfile.open(into, "w") as archive:
        for part in LIBRARY_PARTS:
            archive.add(root / part, arcname=part)


def kept(arguments: argparse.Namespace) -> bool:
    """Keep the compiled library where --library names a file, and say whether that went well."""
    if arguments.library is None:
        return True
    try:
        write_library(arguments.root, arguments.library)
    except (InputError, OSError, tarfile.TarError) as error:
        print(f"::error::the compiled library could not be kept: {error}")
        return False
    return True


def in_library(member: tarfile.TarInfo) -> bool:
    """Say whether a member of a kept library is a file or a folder of LIBRARY_PARTS.

    Its name must be one of the parts, or below one, with no segment that is empty, `.`
    or `..`, as tarfile writes the names of what it adds.
    """
    segments = member.name.split("/")
    return (
        (member.isfile() or member.isdir())
        and not {"", ".", ".."} & set(segments)
        and any(member.name == part or member.name.startswith(f"{part}/") for part in LIBRARY_PARTS)
    )


def unpack_library(archive: Path, root: Path) -> None:
    """Write the compiled library and the export program that a tar file holds into .lake.

    Only regular files and folders of LIBRARY_PARTS are written (`in_library`).

    Raises:
        InputError: the file cannot be read, or holds anything else.
    """
    try:
        with tarfile.open(archive, "r") as opened:
            members = opened.getmembers()
            strays = [member.name for member in members if not in_library(member)]
            if strays:
                raise InputError(f"{archive} holds more than the build: {', '.join(strays[:3])}")
            opened.extractall(root, members=members, filter="data")
    except (OSError, tarfile.TarError) as error:
        raise InputError(f"{archive} cannot be read: {error}") from error


def data_refused(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int | None:
    """Return the status of a data job that runs no export, having said why; None when it runs one.

    It runs none when OUT is not empty, when main's lakefile declares no export
    yet, which is no failure, or when no cache for the mirror is named.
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
    if not arguments.cache:
        print("jobs.py data: name the mirror's cache with --cache or OWL_CACHE")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    return None


def build_for_export(
    root: Path,
    image: str | None,
    runner: Runner,
    budget: memory.Budget | None,
    measure: Callable[[], memory.Sampler],
) -> bool:
    """Build the whole package for the export, as the build job does; say whether it built.

    The modules over the memory budget build first, one at a time (build_commands),
    and the peak memory of each module is printed. Nothing is judged against the
    budget here: the export runs after the merge, and the build job judged it before;
    the daily check of main judges the whole (docs/ci.md).
    """
    try:
        budget = memory.load(ROOT) if budget is None else budget
    except memory.BudgetError as error:
        print(f"::error::{annotation(str(error))}")
        return False
    alone = budget.alone()
    if alone:
        print(alone_line(alone))
    (root / ".lake").mkdir(exist_ok=True)
    commands = build_commands(root, image, None, alone)
    status, _ = build_in_passes(commands, lambda command: runner(command, {}), measure)
    if status != 0:
        print("::error::The package does not build, so the export does not run.")
    return status == 0


def command_data(  # noqa: PLR0913  (each is one input of the job)
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    runner: Runner = run,
    prepare: Preparer = prepare_inputs,
    *,
    budget: memory.Budget | None = None,
    measure: Callable[[], memory.Sampler] = memory.Sampler,
) -> int:
    """Run the export where main declares it, and check the files it wrote.

    The step output `files` says how many files passed, for the upload job: 0 when
    there is no export yet, or when a file failed. After a build of part of the
    package, it runs the export of the cells the plan marks (`export_cells`). With
    neither a plan nor --built, it builds the whole package first, as the build
    job does (`build_for_export`), with the memory budget of this checkout, `budget`
    when given.
    """
    if (refused := data_refused(arguments, environ)) is not None:
        return refused
    try:
        plan = partial(planned(arguments))
    except buildplan.PlanError as error:
        print(f"::error::{annotation(str(error))}")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    if plan is not None:
        return export_cells(arguments, environ, plan, runner, prepare)
    try:
        if arguments.built is not None:
            unpack_library(arguments.built, arguments.root)
        inputs = prepare(arguments.root, arguments.inputs, Path(arguments.cache), environ)
    except (InputError, pin.PinError) as error:
        print(f"::error::{error}")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    print(inputs.describe())
    built = arguments.built is not None
    unbuilt = not built and getattr(arguments, "plan", None) is None
    command = export_command(arguments.root, arguments.out, arguments.image, inputs, built=built)
    if unbuilt and not build_for_export(arguments.root, arguments.image, runner, budget, measure):
        status = FAILED
    elif (status := runner(command, {})) != 0:
        print(f"::error::{EXPORT_PROGRAM} failed")
    if status != 0:
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    report = report_files(arguments.out)
    passed = report.passed and kept(arguments)
    append(environ, "GITHUB_OUTPUT", f"files={report.files if passed else 0}\n")
    return 0 if passed else FAILED


def export_cells(
    arguments: argparse.Namespace,
    environ: Mapping[str, str],
    plan: buildplan.Plan,
    runner: Runner,
    prepare: Preparer,
) -> int:
    """Run the export of the cells a plan of part of the package marks, and check their files.

    The build compiled those cells whole, and nothing of the other places, so the
    export writes their files alone: no board and no matrix, which count every
    cell. It says in the log and the run summary which cells it exported, or that
    it exported none, and where a file may differ from the one Publish writes
    (`cell_notes`). It keeps no compiled library: the build compiled part of it.
    """
    if arguments.library is not None or arguments.built is not None:
        print("::error::A build of part of the package keeps no library and runs no kept one.")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    if not plan.cells:
        told = "No cell is marked, so the export ran on none and wrote no file."
        print(told)
        append(environ, "GITHUB_STEP_SUMMARY", f"### The export\n\n{told}\n")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return 0
    if not has_export(arguments.root, EXPORT_CELLS_PROGRAM):
        print(f"::error::The lakefile declares no {EXPORT_CELLS_PROGRAM}.")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    try:
        inputs = prepare(arguments.root, arguments.inputs, Path(arguments.cache), environ)
    except (InputError, pin.PinError) as error:
        print(f"::error::{error}")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    print(inputs.describe())
    command = export_cells_command(
        arguments.root, arguments.out, arguments.image, inputs, arguments.plan
    )
    if runner(command, {}) != 0:
        print(f"::error::{EXPORT_CELLS_PROGRAM} failed")
        append(environ, "GITHUB_OUTPUT", "files=0\n")
        return FAILED
    report = report_files(arguments.out, cells_only=True)
    cells = check_base.counted(len(plan.cells), "cell", "cells")
    lines = [f"The export ran the {cells} the plan marks, and wrote no board or matrix:"]
    lines += [f"- {cell}" for cell in buildplan.shown(plan.cells)]
    notes = cell_notes(arguments.out) if report.passed else []
    if notes:
        lines += ["", "Where a file may read otherwise than the one Publish writes:"]
        lines += [f"- {note}" for note in notes]
    elif report.passed:
        lines += ["", "No file reads a need as missing, or a scope as unknown, for want of a cell."]
    text = "\n".join(lines)
    print(text)
    append(environ, "GITHUB_STEP_SUMMARY", f"### The export\n\n{text}\n")
    append(environ, "GITHUB_OUTPUT", f"files={report.files if report.passed else 0}\n")
    return 0 if report.passed else FAILED


def command_upload(
    arguments: argparse.Namespace, environ: Mapping[str, str], runner: Runner = run
) -> int:
    """Check the data files again, and upload them once the storage settings exist.

    After the sync, it says how many files it synced and to which bucket, or that the
    sync failed.
    """
    if not arguments.source.is_dir() or not any(arguments.source.iterdir()):
        print("No data files: nothing to upload.")
        return 0
    report = report_files(arguments.source)
    if not report.passed:
        return FAILED
    try:
        plan = exported.upload_plan(arguments.source, environ)
    except exported.UploadError as error:
        print(f"::error::{error}")
        return FAILED
    if plan is None:
        missing = ", ".join(exported.missing_settings(environ))
        print(f"::notice title=Nothing uploaded::The storage settings are not set yet: {missing}.")
        return 0
    status = runner(plan.command, plan.environment)
    if status != 0:
        print(f"::error::the sync to the bucket {plan.bucket} failed, with exit status {status}")
        return FAILED
    files = check_base.counted(report.files, "data file", "data files")
    print(f"{files} synced to the bucket {plan.bucket}")
    return 0


def today() -> str:
    """Return today's date in UTC, `YYYY-MM-DD`."""
    return datetime.now(UTC).date().isoformat()


def run_ledger(action: Callable[[], ledgerjob.Written]) -> int:
    """Run a ledger job, and say what it wrote or why it refused."""
    try:
        written = action()
    except ledger.LedgerError as error:
        print(f"::error::{error}")
        return FAILED
    if written.commit is None:
        print(written.message)
    else:
        print(f"{written.message}: ledger commit {written.commit}")
    return 0


def command_ledger_withdraw(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Withdraw every ledger entry that a reverted merge made."""
    on = arguments.date or today()
    return run_ledger(
        lambda: ledgerjob.withdraw(
            arguments.root, arguments.merged, arguments.reverted, on, arguments.reason
        )
    )


def command_ledger_dispute(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Record a checked dispute of a cell, open."""
    checked = ledger.Dispute(
        arguments.issue,
        ledger.Account(arguments.account, arguments.login),
        arguments.revision,
        arguments.checked,
    )
    return run_ledger(lambda: ledgerjob.dispute(arguments.root, arguments.cell, checked))


def command_ledger_decide(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Record the outcome of an open dispute of a cell."""
    on = arguments.date or today()
    return run_ledger(
        lambda: ledgerjob.decide(
            arguments.root, arguments.cell, arguments.issue, arguments.outcome, on
        )
    )


def command_ledger_work(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Record a piece of work for a jurisdiction."""
    done = ledger.Work(
        arguments.kind,
        ledger.Account(arguments.account, arguments.login),
        arguments.merged,
        arguments.merged_at,
        arguments.publisher,
        arguments.agent,
        arguments.model,
    )
    return run_ledger(lambda: ledgerjob.work(arguments.root, arguments.jurisdiction, done))


def command_ledger_firsts(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Record the firsts a board shows that the ledger does not record yet."""
    return run_ledger(
        lambda: ledgerjob.firsts(arguments.root, ledgerjob.read_board(arguments.board))
    )


def fetch_ledger_branch(root: Path) -> bool:
    """Fetch the ledger branch from origin to the local branch, and say whether origin has one.

    Raises:
        InputError: the remote could not be asked, or the branch could not be fetched.
    """
    checkout = ["-C", str(root)]
    listed = git_text(checkout, "ls-remote", "--exit-code", "origin", LEDGER_BRANCH)
    if listed.returncode == NO_SUCH_REF:
        return False
    if listed.returncode != 0:
        raise InputError(f"git ls-remote could not list the ledger branch: {listed.stderr.strip()}")
    wanted = f"+{LEDGER_BRANCH}:{LEDGER_BRANCH}"
    fetched = git_text(checkout, "fetch", "--quiet", "--no-tags", "origin", wanted)
    if fetched.returncode != 0:
        raise InputError(f"the ledger branch could not be fetched: {fetched.stderr.strip()}")
    return True


def snapshot_fields(root: Path, cache: Path, environ: Mapping[str, str]) -> credit.Snapshots:
    """Fetch the pinned text mirror into the cache, check it, and return a reader of its entries.

    Raises:
        InputError: the mirror could not be fetched, or does not match the pin.
    """
    fetched = environment.fetch_mirror(root, cache, environ.get("OWL_TEXTS_URL") or None)
    if not fetched.ok:
        raise InputError(f"the text mirror: {fetched.detail}")
    print(fetched.detail)
    reader = mirror.open_pinned(pin.read(root), cache=cache)

    def fields(key: mirror.SnapshotKey) -> Mapping[str, object] | None:
        entry = reader.find(key)
        return None if entry is None else entry.fields

    return fields


def account_lookup(calls: GitHub) -> credit.Accounts:
    """Return a lookup of GitHub accounts by login, which asks GitHub once for each login."""
    known: dict[str, ledger.Account | None] = {}

    def lookup(login: str) -> ledger.Account | None:
        if login not in known:
            try:
                found = calls.account(login)
            except GitHubError as error:
                if NOT_FOUND not in str(error):
                    raise
                known[login] = None
            else:
                known[login] = ledger.Account(int(found["id"]), str(found["login"]))
        return known[login]

    return lookup


CREDIT_OUTPUT_RE = re.compile(r"(?:base|tip)=[0-9a-f]{40}|(?:recorded|failed)=[0-9]+")


def command_credit(
    arguments: argparse.Namespace, environ: Mapping[str, str], github: GitHub | None = None
) -> int:
    """Record each merge on main that the ledger does not hold yet, and the firsts."""
    root = arguments.root
    try:
        export = credit.read_export(arguments.export)
        repository = Repository(root)
        head = repository.resolve("HEAD")
        if export.commit != head:
            raise credit.CreditError(f"the export read {export.commit}, not the checkout's {head}")
        if not arguments.no_fetch and not fetch_ledger_branch(root):
            print(ledgerjob.NO_BRANCH)
            return 0
        calls = github or GitHub(environ.get("GITHUB_REPOSITORY") or REPOSITORY)
        reading = credit.Reading(
            repository,
            export,
            snapshot_fields(root, Path(arguments.cache), environ),
            account_lookup(calls),
        )
        listed = calls.get_all(calls.path("pulls"), {"state": "closed", "base": "main"})
        merges = credit.placed(credit.pulls(listed), credit.history(repository, head))
        written = credit.write(root, merges, reading, dry_run=arguments.dry_run)
    except (
        credit.CreditError,
        InputError,
        ledger.LedgerError,
        GitError,
        GitHubError,
        mirror.MirrorError,
        pin.PinError,
    ) as error:
        print(f"::error::{error}")
        return FAILED
    if written is None:
        print(ledgerjob.NO_BRANCH)
        return 0
    text = credit.summary(written)
    with commands_stopped():
        print(text)
    append(environ, "GITHUB_STEP_SUMMARY", text)
    result = written.result
    lines = [
        f"base={written.base}",
        f"tip={written.tip}",
        f"recorded={len(result.recorded)}",
        f"failed={len(result.failed)}",
    ]
    if any(CREDIT_OUTPUT_RE.fullmatch(line) is None for line in lines):
        print("::error::an output is not a commit or a count")
        return FAILED
    append(environ, "GITHUB_OUTPUT", "".join(f"{line}\n" for line in lines))
    if result.failed:
        print(f"::error::{len(result.failed)} merges could not be recorded; the summary says why.")
        return FAILED
    return 0


def fetch_audits(environ: Mapping[str, str], into: Path) -> Repository:
    """Fetch the main of the audits' repository, with its history, into a bare one at `into`.

    OWL_AUDITS_URL gives another address, for the tests.

    Raises:
        GitError: git could not.
    """
    address = environ.get("OWL_AUDITS_URL") or f"https://github.com/{batches.AUDITS}.git"
    repository = Repository(into)
    repository.git("init", "--quiet", "--bare")
    quiet = ("-c", "maintenance.auto=false", "-c", "gc.auto=0")
    repository.git(*quiet, "fetch", "--quiet", "--no-tags", address, "+main:refs/heads/main")
    return repository


def command_batches(
    arguments: argparse.Namespace, environ: Mapping[str, str], github: GitHub | None = None
) -> int:
    """Record each batch of findings checked that merged in the audits' repository."""
    root = arguments.root
    try:
        if not arguments.no_fetch:
            fetch_ledger_branch(root)
        files = ledger.read_branch(root)
        if files is None:
            print(ledgerjob.NO_BRANCH)
            return 0
        calls = github or GitHub(batches.AUDITS)
        with tempfile.TemporaryDirectory() as scratch:
            audits = fetch_audits(environ, Path(scratch))
            head = audits.resolve("main")
            listed = calls.get_all(calls.path("pulls"), {"state": "closed", "base": "main"})
            merges = credit.placed(credit.pulls(listed), credit.history(audits, head))
            result = batches.record(files, audits, batches.stays(audits, head, merges))
        if not arguments.dry_run:
            for path, record, message in result.changed:
                ledger.commit(root, {path: record}, message)
    except (credit.CreditError, InputError, ledger.LedgerError, GitError, GitHubError) as error:
        print(f"::error::the batches of findings checked could not be read: {error}")
        return FAILED
    text = f"The audits' main stands at `{head[:12]}`.\n\n{batches.summary(result)}"
    with commands_stopped():
        print(text)
    append(environ, "GITHUB_STEP_SUMMARY", text)
    append(environ, "GITHUB_OUTPUT", f"tip={ledger.tip(root)}\n")
    if result.refused:
        print(f"::warning::{len(result.refused)} batches were refused; the summary says why.")
    return 0


def command_ledger_push(arguments: argparse.Namespace, environ: Mapping[str, str]) -> int:
    """Check the local ledger branch again, and push it with a token of the App minted here."""
    server = environ.get("GITHUB_SERVER_URL") or "https://github.com"
    remote = f"{server}/{environ.get('GITHUB_REPOSITORY', '')}.git"
    try:
        done = ledgerpush.push(arguments.root, arguments.base, remote, environ)
    except (ledgerpush.PushError, ledger.LedgerError) as error:
        print(f"::error::{error}")
        return FAILED
    print(done)
    return 0


def add_ledger_jobs(jobs: Any) -> None:  # noqa: ANN401  (argparse's subparsers have no public type)
    """Add the ledger jobs to the parser's subcommands."""
    withdraw = jobs.add_parser("ledger-withdraw", help="withdraw what a reverted merge made")
    withdraw.add_argument("--merged", required=True, help="the merge commit that was reverted")
    withdraw.add_argument("--reverted", required=True, help="the commit that reverted it")
    withdraw.add_argument("--reason", required=True, choices=ledger.REASONS, help="why")
    withdraw.add_argument("--date", help="the day of the withdrawal (default: today, UTC)")
    withdraw.set_defaults(handler=command_ledger_withdraw)
    dispute = jobs.add_parser("ledger-dispute", help="record a checked dispute, open")
    dispute.add_argument("cell", help="the cell disputed")
    dispute.add_argument("--issue", type=int, required=True, help="the issue that holds it")
    dispute.add_argument("--account", type=int, required=True, help="the opener's numeric id")
    dispute.add_argument("--login", required=True, help="the opener's login")
    dispute.add_argument("--revision", type=int, required=True, help="the revision disputed")
    dispute.add_argument("--checked", required=True, help="the day it was checked")
    dispute.set_defaults(handler=command_ledger_dispute)
    decide = jobs.add_parser("ledger-decide", help="record an open dispute's outcome")
    decide.add_argument("cell", help="the cell disputed")
    decide.add_argument("--issue", type=int, required=True, help="the issue that holds it")
    decide.add_argument(
        "--outcome", required=True, choices=(ledger.UPHELD, ledger.REJECTED), help="the outcome"
    )
    decide.add_argument("--date", help="the day it was decided (default: today, UTC)")
    decide.set_defaults(handler=command_ledger_decide)
    work = jobs.add_parser("ledger-work", help="record work merged for a jurisdiction")
    work.add_argument("jurisdiction", help="the jurisdiction")
    work.add_argument(
        "--kind", required=True, choices=ledger.ENTERED_KINDS, help="what the work is"
    )
    work.add_argument("--account", type=int, required=True, help="the account's numeric id")
    work.add_argument("--login", required=True, help="the account's login")
    work.add_argument(
        "--merged", required=True, help="the merge commit, the mirror's for an importer"
    )
    work.add_argument("--merged-at", required=True, help="when it merged, YYYY-MM-DDTHH:MM:SSZ")
    work.add_argument("--publisher", help="for an importer, the publisher it imports from")
    work.add_argument("--agent", help="the agent used, as the account stated it")
    work.add_argument("--model", help="the model used, as the account stated it")
    work.set_defaults(handler=command_ledger_work)
    firsts = jobs.add_parser("ledger-firsts", help="record the firsts a board shows")
    firsts.add_argument("--board", type=Path, required=True, help="the board.json the export wrote")
    firsts.set_defaults(handler=command_ledger_firsts)
    record = jobs.add_parser("credit", help="record each merge on main the ledger does not hold")
    record.add_argument("--export", type=Path, required=True, help="the files the export wrote")
    record.add_argument(
        "--cache", default=os.environ.get("OWL_CACHE", ""), help="where to keep the mirror"
    )
    record.add_argument("--no-fetch", action="store_true", help="keep the local ledger branch")
    record.add_argument("--dry-run", action="store_true", help="say what it would record, only")
    record.set_defaults(handler=command_credit)
    checked = jobs.add_parser("batches", help="record each batch of findings checked")
    checked.add_argument("--no-fetch", action="store_true", help="keep the local ledger branch")
    checked.add_argument("--dry-run", action="store_true", help="say what it would record, only")
    checked.set_defaults(handler=command_batches)
    push = jobs.add_parser("ledger-push", help="push the ledger branch with the App's token")
    push.add_argument("--base", required=True, help="where the branch stands on GitHub")
    push.set_defaults(handler=command_ledger_push)


def build_parser() -> argparse.ArgumentParser:  # noqa: PLR0915  (one statement per argument)
    """Return the parser of the jobs' command line."""
    parser = argparse.ArgumentParser(description=(__doc__ or "").split("\n\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT, help=argparse.SUPPRESS)
    jobs = parser.add_subparsers(dest="job", required=True)
    claims = jobs.add_parser("claims", help="decide claims, leases and failing pull requests")
    claims.add_argument("--dry-run", action="store_true", help="say what it would do, only")
    claims.set_defaults(handler=command_claims)
    reviews = jobs.add_parser("reviews", help="assign review requests, and close assignments")
    reviews.add_argument("--dry-run", action="store_true", help="say what it would do, only")
    reviews.set_defaults(handler=command_reviews)
    stage = jobs.add_parser("stage", help="write main's tooling and the pull request's Lean")
    stage.add_argument("--into", type=Path, required=True, help="an empty folder")
    stage.set_defaults(handler=command_stage)
    lint = jobs.add_parser("lint", help="run main's lint over the staged files")
    lint.add_argument("--main", type=Path, required=True, help="main's checkout, with its build")
    lint.add_argument("--staged", type=Path, required=True, help="the staged files")
    lint.add_argument("--out", type=Path, required=True, help="where to write the report")
    lint.add_argument("--image", help="run in this image, with no network")
    lint.set_defaults(handler=command_lint)
    image = jobs.add_parser("image", help="pull main's published build image, or build it")
    image.add_argument("--tag", required=True, help="the name to give the image")
    image.set_defaults(handler=command_image)
    label = jobs.add_parser("image-label", help="print the label of the image main publishes")
    label.set_defaults(handler=command_image_label)
    plan = jobs.add_parser("plan", help="plan the build of what a change can affect")
    plan.add_argument("--out", type=Path, required=True, help="the folder to write the plan to")
    plan.add_argument("--image", help="read the imports in this image, with no network")
    plan.add_argument("--main", type=Path, help="main's checkout, with its audit program")
    plan.add_argument("--staged", type=Path, help="the staged files, compared with main's")
    plan.add_argument("--base", help="the commit the checkout's is compared with")
    plan.add_argument("--checkout", type=Path, default=ROOT, help="the checkout, with --base")
    plan.add_argument("--full", metavar="WHY", help="build the whole package, for this reason")
    plan.set_defaults(handler=command_plan)
    build = jobs.add_parser("build", help="build the staged files, which only .lake is written to")
    build.add_argument("--staged", type=Path, required=True, help="the staged files")
    build.add_argument("--image", required=True, help="the build image")
    build.add_argument("--plan", type=Path, help="the folder of the build's plan")
    build.set_defaults(handler=command_build)
    mutate = jobs.add_parser("mutants", help="change copies of each reviewed cell, and build each")
    mutate.add_argument("--main", type=Path, required=True, help="main's checkout, with its build")
    mutate.add_argument("--staged", type=Path, required=True, help="the staged files")
    mutate.add_argument("--work", type=Path, required=True, help="an empty folder for the copies")
    mutate.add_argument("--image", required=True, help="the build image")
    mutate.set_defaults(handler=command_mutants)
    recheck = jobs.add_parser("recheck", help="check the compiled files again, as data")
    recheck.add_argument("--main", type=Path, help="main's checkout, with its audit program")
    recheck.add_argument("--staged", type=Path, required=True, help="the built files")
    recheck.add_argument("--image", required=True, help="the build image")
    recheck.add_argument("--plan", type=Path, help="the folder of the build's plan")
    recheck.set_defaults(handler=command_recheck)
    pending = jobs.add_parser("pending", help="mark the verdict pending before it is judged")
    pending.set_defaults(handler=command_pending)
    judge = jobs.add_parser("verdict", help="decide and report the verdict")
    judge.add_argument(
        "--cache", default=os.environ.get("OWL_CACHE", ""), help="where to keep the mirror"
    )
    judge.add_argument(
        "--lint-report", type=Path, help="the report main's lint wrote in the Lean job"
    )
    judge.set_defaults(handler=command_verdict)
    merge = jobs.add_parser("merge", help="turn automatic merge on or off")
    merge.set_defaults(handler=command_merge)
    data = jobs.add_parser("data", help="run the export and check its files")
    data.add_argument("--out", type=Path, required=True, help="an empty folder")
    data.add_argument(
        "--inputs", type=Path, required=True, help="an empty folder for the mirror and the ledger"
    )
    data.add_argument(
        "--cache", default=os.environ.get("OWL_CACHE", ""), help="where to keep the mirror"
    )
    data.add_argument("--image", help="run the export in this image, with no network")
    data.add_argument("--plan", type=Path, help="the folder of the build's plan")
    kept = data.add_mutually_exclusive_group()
    kept.add_argument(
        "--library", type=Path, help="keep the compiled library and export program in this file"
    )
    kept.add_argument(
        "--built", type=Path, help="run the export with the compiled library in this file"
    )
    data.set_defaults(handler=command_data)
    upload = jobs.add_parser("upload", help="check and upload the data files")
    upload.add_argument("--from", dest="source", type=Path, required=True, help="the files")
    upload.set_defaults(handler=command_upload)
    add_ledger_jobs(jobs)
    return parser


def main(argv: Sequence[str] | None = None, environ: Mapping[str, str] | None = None) -> int:
    """Run the job named on the command line and return its exit status."""
    arguments = build_parser().parse_args(argv)
    if arguments.job in ("verdict", "credit") and not arguments.cache:
        print(f"jobs.py {arguments.job}: name the mirror's cache with --cache or OWL_CACHE")
        return FAILED
    return int(arguments.handler(arguments, os.environ if environ is None else environ))


if __name__ == "__main__":
    sys.exit(main())
