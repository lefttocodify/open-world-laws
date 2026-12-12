"""Push the ledger branch with a token of the project's GitHub App, minted for that push alone.

Only the App may push to the `ledger` branch, and only the step that pushes holds the App's
client id and private key, in APP_CLIENT_ID and APP_PRIVATE_KEY. Before it mints anything,
that step checks the branch: the local branch has moved on from the commit it started at,
that commit is where the branch stands on GitHub, and every file of the ledger keeps the
ledger's rules. Then it mints a JSON Web Token with openssl, which reads the key from a pipe,
never from a file or an argument, and exchanges it for an installation token that may write
this repository's contents and nothing else. It pushes the branch with that token, as a
fast-forward only, through git's environment and never its command line, and revokes the
token, whether the push worked or not. No other process it starts sees the key or the token.
"""

from __future__ import annotations

import base64
import json
import os
import subprocess
import time
import urllib.error
import urllib.request
from collections.abc import Callable, Mapping
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import ledger
from owllib.gitdata import clean_environment

API = "https://api.github.com"
API_VERSION = "2022-11-28"
CLIENT = "open-world-laws-ledger"
CLIENT_ID = "APP_CLIENT_ID"
PRIVATE_KEY = "APP_PRIVATE_KEY"
# The prefix of the App's secrets, which no process this module starts inherits.
SECRETS = "APP_"
# A JSON Web Token for an App lasts at most ten minutes; it is dated a minute back, as
# GitHub advises, for a clock that runs ahead.
LIFETIME = 540
SKEW = 60
# A pipe holds at least this much without a reader, and a PEM key is far shorter.
KEY_LIMIT = 16384
TIMEOUT = 60
REF = f"refs/heads/{ledger.BRANCH}"


class PushError(Exception):
    """The branch could not be checked, the token could not be minted, or the push failed."""


Signer = Callable[[bytes], bytes]
"""Sign bytes with RS256 under the App's private key."""
Send = Callable[[str, str, str, Mapping[str, object] | None], Any]
"""Send one request to GitHub's REST API: method, path, credential and JSON body, if any;
return the JSON it answers, or None."""


def environment() -> dict[str, str]:
    """Return the environment of a process this module starts: no GIT_ variable, no secret."""
    return {
        name: value for name, value in clean_environment().items() if not name.startswith(SECRETS)
    }


def base64url(data: bytes) -> str:
    """Encode bytes as base64url with no padding, as a JSON Web Token writes each part."""
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode("ascii")


def openssl_signer(key: str) -> Signer:
    """Return a signer that signs with openssl under a PEM private key, read from a pipe.

    A key stored on one line, with each line break escaped, is read too, as the action that
    mints the merge job's token reads the same secret.

    Raises:
        PushError: the key is empty or too long for a pipe.
    """
    raw = key.replace("\\n", "\n").encode("utf-8")
    if not raw.strip() or len(raw) >= KEY_LIMIT:
        raise PushError(f"{PRIVATE_KEY} does not hold a private key")

    def sign(data: bytes) -> bytes:
        reader, writer = os.pipe()
        try:
            os.write(writer, raw)
        finally:
            os.close(writer)
        try:
            result = subprocess.run(
                ["openssl", "dgst", "-sha256", "-sign", f"/dev/fd/{reader}"],
                input=data,
                capture_output=True,
                check=False,
                pass_fds=(reader,),
                env=environment(),
            )
        finally:
            os.close(reader)
        if result.returncode != 0 or not result.stdout:
            raise PushError(f"openssl could not sign with the key in {PRIVATE_KEY}")
        return result.stdout

    return sign


def json_web_token(client_id: str, sign: Signer, now: int) -> str:
    """Return a JSON Web Token that names the App by its client id, valid for nine minutes."""
    header = base64url(json.dumps({"alg": "RS256", "typ": "JWT"}, separators=(",", ":")).encode())
    claims = {"iat": now - SKEW, "exp": now + LIFETIME, "iss": client_id}
    payload = base64url(json.dumps(claims, separators=(",", ":")).encode())
    signing = f"{header}.{payload}".encode("ascii")
    return f"{header}.{payload}.{base64url(sign(signing))}"


def sender(api: str = API) -> Send:
    """Return a sender of requests to GitHub's REST API at `api`, over HTTPS.

    Raises:
        PushError: the address is not HTTPS.
    """
    if not api.startswith("https://"):
        raise PushError(f"{api} is not an HTTPS address")

    def send(method: str, path: str, credential: str, body: Mapping[str, object] | None) -> Any:  # noqa: ANN401
        headers = {
            "Accept": "application/vnd.github+json",
            "Authorization": f"Bearer {credential}",
            "User-Agent": CLIENT,
            "X-GitHub-Api-Version": API_VERSION,
        }
        data = None
        if body is not None:
            data = json.dumps(body).encode("utf-8")
            headers["Content-Type"] = "application/json"
        address = f"{api}/{path}"
        request = urllib.request.Request(address, data, headers, method=method)  # noqa: S310  (HTTPS)
        try:
            with urllib.request.urlopen(request, timeout=TIMEOUT) as response:  # noqa: S310  (HTTPS, checked above)
                answer = response.read()
        except urllib.error.HTTPError as error:
            raise PushError(f"GitHub answered {method} {path} with HTTP {error.code}") from None
        except (urllib.error.URLError, TimeoutError) as error:
            raise PushError(f"GitHub could not be reached for {method} {path}: {error}") from None
        return json.loads(answer) if answer.strip() else None

    return send


def installation_token(send: Send, token: str, repository: str) -> str:
    """Return a token of the App's installation that may write the repository's contents only.

    `token` is the App's JSON Web Token, and `repository` is `owner/name`.

    Raises:
        PushError: GitHub refused, or answered with something that is not a token.
    """
    owner, name = repository.split("/", 1)
    installation = send("GET", f"repos/{owner}/{name}/installation", token, None)
    number = installation.get("id") if isinstance(installation, dict) else None
    if not isinstance(number, int):
        raise PushError(f"GitHub gave no installation of the App on {repository}")
    wanted = {"repositories": [name], "permissions": {"contents": "write"}}
    granted = send("POST", f"app/installations/{number}/access_tokens", token, wanted)
    minted = granted.get("token") if isinstance(granted, dict) else None
    if not isinstance(minted, str) or not minted:
        raise PushError("GitHub gave no installation token")
    return minted


def revoke(send: Send, token: str) -> None:
    """Revoke an installation token."""
    send("DELETE", "installation/token", token, None)


def push_environment(token: str) -> dict[str, str]:
    """Return the environment in which git pushes with a token, and with no other credential."""
    credential = base64.b64encode(f"x-access-token:{token}".encode()).decode("ascii")
    return {
        **environment(),
        "GIT_TERMINAL_PROMPT": "0",
        "GIT_CONFIG_COUNT": "3",
        "GIT_CONFIG_KEY_0": "credential.helper",
        "GIT_CONFIG_VALUE_0": "",
        "GIT_CONFIG_KEY_1": "http.extraheader",
        "GIT_CONFIG_VALUE_1": "",
        "GIT_CONFIG_KEY_2": "http.extraheader",
        "GIT_CONFIG_VALUE_2": f"AUTHORIZATION: basic {credential}",
    }


def git(root: Path, *arguments: str, env: Mapping[str, str] | None = None) -> str:
    """Run git in the checkout and return what it printed.

    Raises:
        PushError: git failed.
    """
    result = subprocess.run(
        ["git", "-C", str(root), *arguments],
        capture_output=True,
        check=False,
        text=True,
        env=dict(env) if env is not None else {**environment(), "GIT_TERMINAL_PROMPT": "0"},
    )
    if result.returncode != 0:
        raise PushError(f"git {arguments[0]} failed: {result.stderr.strip()}")
    return result.stdout.strip()


def checked(root: Path, base: str, remote: str) -> str | None:
    """Check the local ledger branch before anything is minted, and return where it stands.

    It returns None when the branch has not moved from `base`, so there is nothing to push.

    Raises:
        PushError: the branch does not come after `base`, `base` is not where the branch
            stands on the remote, or git failed.
        LedgerError: a file of the branch breaks a rule.
    """
    tip = ledger.tip(root)
    if tip is None:
        raise PushError("the checkout has no ledger branch")
    if tip == base:
        return None
    try:
        git(root, "merge-base", "--is-ancestor", base, tip)
    except PushError as error:
        raise PushError(f"the ledger branch at {tip} does not come after {base}") from error
    ledger.read_branch(root)
    listed = git(root, "ls-remote", "--exit-code", remote, REF).split()
    if not listed or listed[0] != base:
        raise PushError(f"the ledger branch no longer stands at {base} on the remote")
    return tip


@dataclass(frozen=True)
class Minting:
    """How the step mints a token: its signer, its sender and its clock."""

    signer: Callable[[str], Signer] = openssl_signer
    send: Send | None = None
    clock: Callable[[], float] = time.time


def push(
    root: Path, base: str, remote: str, environ: Mapping[str, str], minting: Minting | None = None
) -> str:
    """Check the local ledger branch, then push it to `remote` with a token minted for it.

    `remote` is the repository's address, and GITHUB_REPOSITORY in `environ` names it as
    `owner/name`. Return what was done.

    Raises:
        PushError: the branch, the secrets or the push failed, as `checked` says, or the
            token could not be minted.
        LedgerError: a file of the branch breaks a rule.
    """
    how = minting or Minting()
    tip = checked(root, base, remote)
    if tip is None:
        return f"The ledger branch stands at {base}: nothing to push."
    client_id, key = environ.get(CLIENT_ID, "").strip(), environ.get(PRIVATE_KEY, "")
    repository = environ.get("GITHUB_REPOSITORY", "")
    if not client_id or not key:
        raise PushError(f"{CLIENT_ID} and {PRIVATE_KEY} are not both set in the environment")
    if repository.count("/") != 1:
        raise PushError("GITHUB_REPOSITORY does not name the repository")
    send = how.send or sender(environ.get("GITHUB_API_URL") or API)
    signed = json_web_token(client_id, how.signer(key), int(how.clock()))
    mask(signed, environ)
    token = installation_token(send, signed, repository)
    mask(token, environ)
    try:
        git(root, "push", "--quiet", remote, f"{tip}:{REF}", env=push_environment(token))
    finally:
        try:
            revoke(send, token)
        except PushError as error:
            print(
                f"::warning::The installation token was not revoked, and lapses in an hour: {error}"
            )
    return f"The ledger branch moved from {base} to {tip} on {repository}."


def mask(secret: str, environ: Mapping[str, str]) -> None:
    """Have GitHub Actions hide a secret wherever its log would show it."""
    if environ.get("GITHUB_ACTIONS") == "true":
        print(f"::add-mask::{secret}", flush=True)
