"""A thin wrapper of the GitHub CLI, for owl and the jobs of the trusted workflows.

Every call runs `gh` with its arguments as a list, never through a shell, and any
text it writes, such as a comment, goes on standard input as JSON. So a title or a
comment cannot become part of a command. Tests pass a fake runner in place of `gh`.
"""

from __future__ import annotations

import json
import os
import subprocess
import urllib.parse
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass
from typing import Any

REPOSITORY = "lefttocodify/open-world-laws"
PAGE = "100"
PULL_FIELDS = "number,title,isDraft,author,createdAt,files,statusCheckRollup,headRefOid"
"""What `gh pr list` reads of each open pull request. Not its commits: gh asks for up to 100
authors of each of up to 100 commits of each of 100 pull requests a page, which GitHub refuses
as more nodes than a query may reach, however few pull requests are open."""
PULL_LIMIT = "1000"
NOT_FOUND = "HTTP 404"


class GitHubError(Exception):
    """A call to GitHub that failed."""


@dataclass(frozen=True)
class Result:
    """What a run of `gh` returned."""

    status: int
    stdout: str
    stderr: str


Runner = Callable[[Sequence[str], str | None], Result]


def run(arguments: Sequence[str], stdin: str | None) -> Result:
    """Run `gh` with arguments and optional standard input, without a shell.

    Raises:
        GitHubError: the GitHub CLI is not installed.
    """
    environment = os.environ | {"GH_PROMPT_DISABLED": "1", "GH_NO_UPDATE_NOTIFIER": "1"}
    try:
        completed = subprocess.run(
            ["gh", *arguments],
            input=stdin,
            capture_output=True,
            text=True,
            check=False,
            env=environment,
        )
    except FileNotFoundError as error:
        raise GitHubError("the GitHub CLI, gh, is not installed") from error
    return Result(completed.returncode, completed.stdout, completed.stderr)


class GitHub:
    """The calls that owl and the claim job make, on one repository."""

    def __init__(self, repository: str = REPOSITORY, runner: Runner = run) -> None:
        """Make calls on a repository, `owner/name`, through a runner of `gh`."""
        self.repository = repository
        self.runner = runner

    def call(self, *arguments: str, stdin: str | None = None) -> str:
        """Run `gh` and return what it prints.

        Raises:
            GitHubError: it failed.
        """
        result = self.runner(arguments, stdin)
        if result.status != 0:
            detail = result.stderr.strip() or result.stdout.strip() or f"exit {result.status}"
            raise GitHubError(f"gh {' '.join(arguments[:3])}: {detail}")
        return result.stdout

    def path(self, *parts: str | int) -> str:
        """Return a REST path below the repository."""
        quoted = (urllib.parse.quote(str(part), safe="") for part in parts)
        return "/".join((f"repos/{self.repository}", *quoted))

    @staticmethod
    def fields(values: Mapping[str, str]) -> list[str]:
        """Return the `-f` arguments that send each value as a string field."""
        return [argument for key, value in values.items() for argument in ("-f", f"{key}={value}")]

    def get(self, path: str, values: Mapping[str, str] | None = None) -> Any:  # noqa: ANN401
        """Read one REST resource."""
        output = self.call("api", "--method", "GET", path, *self.fields(values or {}))
        return json.loads(output)

    def get_all(self, path: str, values: Mapping[str, str] | None = None) -> list[Any]:
        """Read every page of a REST list."""
        query = self.fields({"per_page": PAGE, **(values or {})})
        output = self.call("api", "--method", "GET", "--paginate", path, *query, "--jq", ".[]")
        return [json.loads(line) for line in output.splitlines() if line.strip()]

    def send(self, method: str, path: str, body: Mapping[str, object]) -> Any:  # noqa: ANN401
        """Write to a REST resource, with the body as JSON on standard input."""
        output = self.call("api", "--method", method, path, "--input", "-", stdin=json.dumps(body))
        return json.loads(output) if output.strip() else None

    def login(self) -> str:
        """Return the login of the account that gh is signed in as."""
        return str(self.get("user")["login"])

    def issues(
        self,
        state: str,
        labels: Iterable[str] = (),
        since: str | None = None,
        creator: str | None = None,
    ) -> list[Any]:
        """Return the issues in a state, with every label given; pull requests are left out.

        With `since`, only those updated since then; with `creator`, only those that
        account opened.
        """
        values = {"state": state}
        if labels:
            values["labels"] = ",".join(labels)
        if since:
            values["since"] = since
        if creator:
            values["creator"] = creator
        return [
            item for item in self.get_all(self.path("issues"), values) if "pull_request" not in item
        ]

    def issue(self, number: int) -> Any | None:  # noqa: ANN401
        """Return an issue or a pull request by its number, or None where there is none.

        Raises:
            GitHubError: the call failed for another reason.
        """
        try:
            return self.get(self.path("issues", number))
        except GitHubError as error:
            if NOT_FOUND in str(error):
                return None
            raise

    def comments(self, number: int) -> list[Any]:
        """Return every comment on an issue, oldest first."""
        return self.get_all(self.path("issues", number, "comments"))

    def timeline(self, number: int) -> list[Any]:
        """Return the events of an issue's or a pull request's timeline, oldest first."""
        return self.get_all(self.path("issues", number, "timeline"))

    def create_issue(self, title: str, body: str) -> Any:  # noqa: ANN401
        """Open an issue and return it."""
        return self.send("POST", self.path("issues"), {"title": title, "body": body})

    def comment(self, number: int, body: str) -> None:
        """Comment on an issue or a pull request."""
        self.send("POST", self.path("issues", number, "comments"), {"body": body})

    def labels(self, number: int) -> set[str]:
        """Return the names of an issue's or a pull request's labels."""
        found = self.get_all(self.path("issues", number, "labels"))
        return {str(label["name"]) for label in found}

    def add_labels(self, number: int, labels: Sequence[str]) -> None:
        """Add labels to an issue or a pull request."""
        self.send("POST", self.path("issues", number, "labels"), {"labels": list(labels)})

    def remove_label(self, number: int, label: str) -> None:
        """Remove a label from an issue or a pull request, if it is there."""
        try:
            self.call("api", "--method", "DELETE", self.path("issues", number, "labels", label))
        except GitHubError as error:
            if NOT_FOUND not in str(error):
                raise

    def close_issue(self, number: int, reason: str) -> None:
        """Close an issue, as completed or as not planned."""
        self.send("PATCH", self.path("issues", number), {"state": "closed", "state_reason": reason})

    def close_pull(self, number: int) -> None:
        """Close a pull request."""
        self.send("PATCH", self.path("pulls", number), {"state": "closed"})

    def open_pulls(self, author: str | None = None) -> list[Any]:
        """Return the open pull requests, with their files, their checks and their head commit."""
        arguments = ["pr", "list", "--repo", self.repository, "--state", "open"]
        if author:
            arguments += ["--author", author]
        output = self.call(*arguments, "--limit", PULL_LIMIT, "--json", PULL_FIELDS)
        return list(json.loads(output))

    def search(self, query: str) -> list[Any]:
        """Return every issue and pull request that a search finds."""
        values = self.fields({"q": query, "per_page": PAGE})
        output = self.call(
            "api", "--method", "GET", "--paginate", "search/issues", *values, "--jq", ".items[]"
        )
        return [json.loads(line) for line in output.splitlines() if line.strip()]

    def account(self, login: str) -> Any:  # noqa: ANN401
        """Return the GitHub account with a login.

        Raises:
            GitHubError: there is none, with HTTP 404 in its message, or the call failed.
        """
        return self.get(f"users/{urllib.parse.quote(login, safe='')}")

    def commit_date(self, sha: str) -> str | None:
        """Return when a commit was made, as its committer's date says; None if it gives none.

        Raises:
            GitHubError: the call failed, as it does for a commit that GitHub cannot find.
        """
        data = self.get(self.path("commits", sha))
        date = ((data.get("commit") or {}).get("committer") or {}).get("date")
        return str(date) if date else None

    def commit_pulls(self, sha: str) -> list[Any]:
        """Return a commit's pull requests: for a commit of main, the one that merged it."""
        return list(self.get(self.path("commits", sha, "pulls")))

    def count(self, query: str) -> int:
        """Return how many issues and pull requests a search finds."""
        result = self.get("search/issues", {"q": query, "per_page": "1"})
        return int(result["total_count"])

    def merged_pulls(self, login: str) -> int:
        """Return how many of an account's pull requests to the repository were merged."""
        return self.count(f"repo:{self.repository} is:pr is:merged author:{login}")

    def set_status(
        self, sha: str, state: str, context: str, description: str, target_url: str
    ) -> None:
        """Set a commit status on a commit."""
        body = {
            "state": state,
            "context": context,
            "description": description,
            "target_url": target_url,
        }
        self.send("POST", self.path("statuses", sha), body)

    def enable_auto_merge(self, number: int, head: str) -> None:
        """Have a pull request merge by rebase once its required checks pass, at `head` only."""
        self.call(
            "pr",
            "merge",
            str(number),
            "--repo",
            self.repository,
            "--auto",
            "--rebase",
            "--match-head-commit",
            head,
        )

    def disable_auto_merge(self, number: int) -> None:
        """Stop a pull request from merging on its own."""
        self.call("pr", "merge", str(number), "--repo", self.repository, "--disable-auto")
