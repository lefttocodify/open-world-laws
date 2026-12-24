"""Tests of the ledger's push: what it checks before it mints a token, the token, and the push."""

from __future__ import annotations

import base64
import contextlib
import io
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import ledger, ledgerpush
from owllib.ledger import Account, LedgerError, Work
from owllib.ledgerpush import Minting, PushError
from owllib.tests.owl_testing import TOOLS, commit, git, init

CLIENT_ID = "Iv23liExampleClient"
KEY = "a made-up key, which only the made-up signer sees\n"
MINTED = "ghs_madeUpInstallationToken"
INSTALLATION = 4200
REPOSITORY = "example-owner/example-laws"
NOW = 1_800_000_000
ENVIRON = {
    ledgerpush.CLIENT_ID: CLIENT_ID,
    ledgerpush.PRIVATE_KEY: KEY,
    "GITHUB_REPOSITORY": REPOSITORY,
}


def decoded(part: str) -> Any:  # noqa: ANN401
    """Return the JSON of one part of a JSON Web Token."""
    return json.loads(base64.urlsafe_b64decode(part + "=" * (-len(part) % 4)))


def replies(answers: list[object]) -> ledgerpush.Send:
    """Return a sender that answers each request with the next of `answers`."""
    waiting = list(answers)

    def send(method: str, path: str, credential: str, body: Mapping[str, object] | None) -> object:
        return waiting.pop(0)

    return send


def openssl(*arguments: str) -> bytes:
    """Run openssl and return what it printed."""
    return subprocess.run(["openssl", *arguments], capture_output=True, check=True).stdout


def run_git(root: Path, *arguments: str, given: str) -> str:
    """Run git in a test repository with text on its standard input, and return its output."""
    return subprocess.run(
        ["git", "-C", str(root), *arguments],
        input=given,
        capture_output=True,
        check=True,
        text=True,
    ).stdout.strip()


class GitHub:
    """A made-up GitHub's REST API, which records each request it is sent."""

    def __init__(self, *, revoked: bool = True) -> None:
        self.calls: list[tuple[str, str, str, Mapping[str, object] | None]] = []
        self.revoked = revoked

    def __call__(
        self, method: str, path: str, credential: str, body: Mapping[str, object] | None
    ) -> object:
        """Answer one request as GitHub would."""
        self.calls.append((method, path, credential, body))
        if method == "GET":
            return {"id": INSTALLATION, "account": {"login": "example-owner"}}
        if method == "POST":
            return {"token": MINTED, "expires_at": "2027-01-15T07:00:00Z"}
        if not self.revoked:
            raise PushError("GitHub answered DELETE installation/token with HTTP 500")
        return None


class Signer:
    """A made-up signer, which records the key it was given and what it signed."""

    def __init__(self) -> None:
        self.keys: list[str] = []
        self.signed: list[bytes] = []

    def __call__(self, key: str) -> ledgerpush.Signer:
        """Return a signer under a key."""
        self.keys.append(key)

        def sign(data: bytes) -> bytes:
            self.signed.append(data)
            return b"made-up signature"

        return sign


class TestToken(unittest.TestCase):
    def test_the_json_web_token_names_the_app_for_nine_minutes(self) -> None:
        signer = Signer()
        token = ledgerpush.json_web_token(CLIENT_ID, signer(KEY), NOW)
        header, claims, signature = token.split(".")
        self.assertEqual(decoded(header), {"alg": "RS256", "typ": "JWT"})
        self.assertEqual(decoded(claims), {"iat": NOW - 60, "exp": NOW + 540, "iss": CLIENT_ID})
        self.assertEqual(signer.signed, [f"{header}.{claims}".encode("ascii")])
        self.assertEqual(signature, ledgerpush.base64url(b"made-up signature"))
        self.assertNotIn("=", token)

    def test_the_installation_token_may_write_this_repositorys_contents_alone(self) -> None:
        github = GitHub()
        self.assertEqual(ledgerpush.installation_token(github, "the-jwt", REPOSITORY), MINTED)
        self.assertEqual(
            github.calls,
            [
                ("GET", "repos/example-owner/example-laws/installation", "the-jwt", None),
                (
                    "POST",
                    f"app/installations/{INSTALLATION}/access_tokens",
                    "the-jwt",
                    {"repositories": ["example-laws"], "permissions": {"contents": "write"}},
                ),
            ],
        )

    def test_an_answer_that_is_not_a_token_is_refused(self) -> None:
        answers: list[list[object]] = [[None], [{"id": "4200"}], [{"id": 1}, {}], [{"id": 1}, []]]
        for given in answers:
            with self.subTest(given), self.assertRaises(PushError):
                ledgerpush.installation_token(replies(given), "the-jwt", REPOSITORY)

    def test_github_is_reached_over_https_only(self) -> None:
        with self.assertRaisesRegex(PushError, "not an HTTPS address"):
            ledgerpush.sender("http://api.github.com")

    def test_a_key_that_cannot_be_one_is_refused_before_openssl_runs(self) -> None:
        for key in ("", "  \n", "k" * ledgerpush.KEY_LIMIT):
            with self.subTest(len(key)), self.assertRaises(PushError):
                ledgerpush.openssl_signer(key)

    @unittest.skipUnless(shutil.which("openssl"), "openssl is not installed")
    def test_openssl_signs_with_the_key_it_reads_from_a_pipe(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            folder = Path(temporary)
            private, public = folder / "key.pem", folder / "public.pem"
            generate = ["genpkey", "-algorithm", "RSA", "-pkeyopt", "rsa_keygen_bits:2048"]
            private.write_bytes(openssl(*generate))
            public.write_bytes(openssl("pkey", "-in", str(private), "-pubout"))
            sign = ledgerpush.openssl_signer(private.read_text(encoding="ascii"))
            data = b"header.claims"
            (folder / "data").write_bytes(data)
            (folder / "signature").write_bytes(sign(data))
            signature, signed = str(folder / "signature"), str(folder / "data")
            verified = subprocess.run(
                [
                    "openssl",
                    "dgst",
                    "-sha256",
                    "-verify",
                    str(public),
                    "-signature",
                    signature,
                    signed,
                ],
                capture_output=True,
                check=False,
                text=True,
            )
            self.assertEqual(verified.returncode, 0, verified.stdout + verified.stderr)
            # The secret may hold the key on one line, with each line break escaped.
            on_one_line = private.read_text(encoding="ascii").replace("\n", "\\n")
            self.assertEqual(ledgerpush.openssl_signer(on_one_line)(data), sign(data))
            with self.assertRaisesRegex(PushError, "could not sign"):
                ledgerpush.openssl_signer(KEY)(data)

    def test_no_process_it_starts_sees_a_secret_or_gits_own_variables(self) -> None:
        given = {"APP_PRIVATE_KEY": KEY, "APP_CLIENT_ID": CLIENT_ID, "GIT_DIR": "/elsewhere"}
        with mock.patch.dict(os.environ, given):
            started = ledgerpush.environment()
            pushing = ledgerpush.push_environment(MINTED)
        for name in given:
            self.assertNotIn(name, started)
            self.assertNotIn(name, pushing)
        self.assertEqual(pushing["GIT_CONFIG_VALUE_0"], "")
        header = pushing["GIT_CONFIG_VALUE_2"].removeprefix("AUTHORIZATION: basic ")
        self.assertEqual(base64.b64decode(header).decode(), f"x-access-token:{MINTED}")


class Branches(unittest.TestCase):
    """A checkout whose ledger branch has moved on from where the remote's stands."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        folder = Path(self.temporary.name)
        self.root = init(folder / "checkout")
        commit(self.root, {"README.md": "main\n"}, "chore: start")
        self.remote = folder / "remote.git"
        git(folder, "init", "--quiet", "--bare", str(self.remote))
        empty = git(self.root, "hash-object", "-t", "tree", "/dev/null").strip()
        self.base = git(self.root, "commit-tree", empty, "-m", "ledger: start").strip()
        git(self.root, "branch", ledger.BRANCH, self.base)
        git(self.root, "push", "--quiet", str(self.remote), f"{self.base}:{ledgerpush.REF}")
        work = Work(
            "source-guide", Account(9000000001, "aa-author"), "a" * 40, "2027-01-02T10:00:00Z"
        )
        changed = {ledger.jurisdiction_path("AA"): ledger.worked(None, "AA", work)}
        self.tip = ledger.commit(self.root, changed, "ledger: #2, the source guide of AA")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def remote_tip(self) -> str:
        """Return where the remote's ledger branch stands."""
        return git(self.remote, "rev-parse", ledgerpush.REF).strip()

    def push(self, github: GitHub, signer: Signer, environ: Mapping[str, str] = ENVIRON) -> str:
        """Push the branch with a made-up GitHub and signer."""
        minting = Minting(signer=signer, send=github, clock=lambda: float(NOW))
        return ledgerpush.push(self.root, self.base, str(self.remote), environ, minting)


class TestPush(Branches):
    def test_the_branch_is_pushed_with_a_token_minted_for_it_and_then_revoked(self) -> None:
        github, signer = GitHub(), Signer()
        shown = io.StringIO()
        with contextlib.redirect_stdout(shown):
            padded = {ledgerpush.CLIENT_ID: f"{CLIENT_ID}\n", "GITHUB_ACTIONS": "true"}
            said = self.push(github, signer, {**ENVIRON, **padded})
        self.assertEqual(
            said, f"The ledger branch moved from {self.base} to {self.tip} on {REPOSITORY}."
        )
        self.assertEqual(self.remote_tip(), self.tip)
        self.assertEqual(signer.keys, [KEY])
        jwt = github.calls[0][2]
        self.assertEqual(decoded(jwt.split(".")[1])["iss"], CLIENT_ID)
        self.assertEqual(
            [(method, path, credential) for method, path, credential, _ in github.calls],
            [
                ("GET", "repos/example-owner/example-laws/installation", jwt),
                ("POST", f"app/installations/{INSTALLATION}/access_tokens", jwt),
                ("DELETE", "installation/token", MINTED),
            ],
        )
        self.assertEqual(
            shown.getvalue().splitlines(), [f"::add-mask::{jwt}", f"::add-mask::{MINTED}"]
        )

    def test_the_token_is_revoked_when_the_push_fails(self) -> None:
        hook = self.remote / "hooks" / "pre-receive"
        hook.write_text("#!/bin/sh\necho 'protected branch' >&2\nexit 1\n", encoding="utf-8")
        hook.chmod(0o755)
        github = GitHub()
        with self.assertRaisesRegex(PushError, "git push failed"):
            self.push(github, Signer())
        self.assertEqual(github.calls[-1][:3], ("DELETE", "installation/token", MINTED))
        self.assertEqual(self.remote_tip(), self.base)

    def test_a_token_that_could_not_be_revoked_is_named_and_the_push_stands(self) -> None:
        shown = io.StringIO()
        with contextlib.redirect_stdout(shown):
            self.push(GitHub(revoked=False), Signer())
        self.assertEqual(self.remote_tip(), self.tip)
        self.assertIn("::warning::The installation token was not revoked", shown.getvalue())


class TestRefusals(Branches):
    """Each refusal comes before anything is signed or sent: nothing is minted."""

    def refused(self, pattern: str, environ: Mapping[str, str] = ENVIRON) -> None:
        github, signer = GitHub(), Signer()
        with self.assertRaisesRegex((PushError, LedgerError), pattern):
            self.push(github, signer, environ)
        self.assertEqual((github.calls, signer.keys), ([], []))

    def test_a_branch_that_has_not_moved_pushes_nothing(self) -> None:
        git(self.root, "update-ref", ledgerpush.REF, self.base)
        github, signer = GitHub(), Signer()
        said = self.push(github, signer)
        self.assertEqual(said, f"The ledger branch stands at {self.base}: nothing to push.")
        self.assertEqual((github.calls, signer.keys), ([], []))

    def test_a_remote_branch_that_moved_meanwhile_is_left_as_it_stands(self) -> None:
        git(self.root, "push", "--quiet", str(self.remote), f"{self.tip}:{ledgerpush.REF}")
        later = ledger.commit(self.root, {}, "ledger: nothing")
        self.assertIsNotNone(later)
        self.refused("no longer stands at")

    def test_a_branch_that_does_not_come_after_the_base_is_refused(self) -> None:
        empty = git(self.root, "hash-object", "-t", "tree", "/dev/null").strip()
        other = git(self.root, "commit-tree", empty, "-m", "ledger: another start").strip()
        git(self.root, "update-ref", ledgerpush.REF, other)
        self.refused("does not come after")

    def test_a_file_that_breaks_the_ledgers_rules_is_never_pushed(self) -> None:
        blob = run_git(self.root, "hash-object", "-w", "--stdin", given='{"schema": "x"}\n')
        folder = run_git(self.root, "mktree", given=f"100644 blob {blob}\tAA.json\n")
        tree = run_git(self.root, "mktree", given=f"040000 tree {folder}\tjurisdictions\n")
        broken = git(self.root, "commit-tree", tree, "-p", str(self.tip), "-m", "ledger: broken")
        git(self.root, "update-ref", ledgerpush.REF, broken.strip())
        self.refused("jurisdictions/AA.json|schema")

    def test_the_secrets_and_the_repository_must_be_given(self) -> None:
        for name in (ledgerpush.CLIENT_ID, ledgerpush.PRIVATE_KEY, "GITHUB_REPOSITORY"):
            with self.subTest(name):
                self.refused("not both set|does not name", {**ENVIRON, name: ""})
        self.assertEqual(self.remote_tip(), self.base)


class Workflow(unittest.TestCase):
    """What publish.yml gives each job and each step, read as text."""

    def setUp(self) -> None:
        path = TOOLS.parent / ".github" / "workflows" / "publish.yml"
        whole = path.read_text(encoding="utf-8")
        # What a comment says is not what a step is given.
        self.text = "".join(
            line for line in whole.splitlines(keepends=True) if not line.lstrip().startswith("#")
        )
        self.top, _, body = self.text.partition("\njobs:\n")
        parts = re.split(r"^  ([a-z]+):\n", body, flags=re.MULTILINE)
        self.jobs = dict(zip(parts[1::2], parts[2::2], strict=True))
        self.settings: str
        self.steps: list[str]
        self.settings, *self.steps = self.jobs["ledger"].split("\n      - name: ")

    def test_only_the_last_step_of_the_ledger_job_is_given_the_apps_key(self) -> None:
        *before, last = self.steps
        self.assertIn('run: python3 tools/ci/jobs.py ledger-push --base "$BASE"', last)
        for name in (ledgerpush.CLIENT_ID, ledgerpush.PRIVATE_KEY):
            with self.subTest(name):
                self.assertIn(f"{name}: ${{{{ secrets.{name} }}}}", last)
                self.assertEqual(self.text.count(f"secrets.{name}"), 1)
        self.assertNotIn("secrets", "".join([self.top, self.settings, *before]))
        self.assertNotIn("toJSON(", self.text)

    def test_the_ledger_job_runs_for_main_alone_with_a_read_only_token(self) -> None:
        # A schedule runs on the default branch alone, with its own files.
        daily = '  schedule:\n    - cron: "17 4 * * *"\n'
        starts = f"\non:\n  push:\n    branches: [main]\n{daily}  workflow_dispatch:\n\n"
        self.assertIn(starts, self.top)
        self.assertIn("\npermissions: {}\n", self.top)
        self.assertIn("if: github.ref == 'refs/heads/main' && ", self.settings)
        self.assertIn("\n    environment: trusted\n", self.settings)
        self.assertNotIn("write", self.text)

    def test_the_batches_step_cannot_stop_the_push_of_what_main_merged(self) -> None:
        *_, credit, batches, push = self.steps
        self.assertIn("jobs.py credit ", credit)
        self.assertIn("jobs.py batches --no-fetch", batches)
        self.assertIn("\n        continue-on-error: true\n", batches)
        self.assertIn("!cancelled()", push)
        self.assertIn("steps.batches.outputs.tip || steps.credit.outputs.tip", push)

    def test_the_ledger_job_downloads_the_data_files_and_nothing_compiled(self) -> None:
        given = "".join(self.steps)
        self.assertEqual(
            re.findall(r"uses: actions/([a-z-]+)@", given), ["checkout", "download-artifact"]
        )
        self.assertIn("\n          name: export\n", given)
        self.assertNotIn("library", given)
        self.assertNotIn("lake", given)
        self.assertNotIn("docker", given)

    def test_every_action_is_pinned_by_commit(self) -> None:
        used = re.findall(r"uses: (\S+)", self.text)
        self.assertTrue(used)
        for action in used:
            with self.subTest(action):
                self.assertRegex(action, r"@[0-9a-f]{40}$")


if __name__ == "__main__":
    unittest.main()
