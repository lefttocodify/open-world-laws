"""A fake of the GitHub CLI for the tests of claims and of the trusted jobs.

FakeGitHub answers the `gh` calls that owllib.github makes, from issues, comments
and pull requests held in memory, in the shapes that the REST API and `gh pr list`
give. Every call is recorded, with its standard input, so tests can check what was
written and that no text from an issue ever reached a command's arguments.
"""

from __future__ import annotations

import json
import urllib.parse
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass, field
from typing import Any

from owllib.github import GitHub, Result

REPOSITORY = "lefttocodify/open-world-laws"
BOT = {"login": "github-actions[bot]", "id": 41898282, "type": "Bot"}
NOW = "2026-12-10T12:00:00Z"
TOO_MANY_NODES = (
    "GraphQL: By the time this query traverses to the authors connection, it is requesting"
    " up to 1,000,000 possible nodes which exceeds the maximum limit of 500,000."
)
"""What GitHub answers to `gh pr list` asked for commits, whatever the number of pull requests."""


def user(login: str) -> dict[str, str]:
    """Return a REST user that is a person."""
    return {"login": login, "type": "User"}


@dataclass
class Call:
    """One run of the fake `gh`."""

    arguments: tuple[str, ...]
    stdin: str | None

    @property
    def method(self) -> str:
        """Return the HTTP method of an api call, or the command of another."""
        if self.arguments[:1] == ("api",) and "--method" in self.arguments:
            return self.arguments[self.arguments.index("--method") + 1]
        return " ".join(self.arguments[:2])


@dataclass
class FakeGitHub:
    """The state of a repository on GitHub, and the calls made to it."""

    login: str = "ana"
    actor: dict[str, Any] = field(default_factory=lambda: dict(BOT))
    issues: dict[int, dict[str, Any]] = field(default_factory=dict)
    comments: dict[int, list[dict[str, Any]]] = field(default_factory=dict)
    pulls: list[dict[str, Any]] = field(default_factory=list)
    closed_pulls: list[int] = field(default_factory=list)
    counts: dict[str, int] = field(default_factory=dict)
    searches: dict[str, list[dict[str, Any]]] = field(default_factory=dict)
    accounts: dict[str, dict[str, Any]] = field(default_factory=dict)
    """The accounts that `users/<login>` finds, by login."""
    account_ids: dict[str, int] = field(default_factory=dict)
    """The numeric id of each issue author's account; 0 where none is given."""
    commit_pulls: dict[str, list[dict[str, Any]]] = field(default_factory=dict)
    commit_dates: dict[str, str] = field(default_factory=dict)
    """The committer's date of each commit that `commits/<sha>` finds, by its hash."""
    timelines: dict[int, list[dict[str, Any]]] = field(default_factory=dict)
    """The events of each pull request's timeline, by its number."""
    statuses: list[dict[str, Any]] = field(default_factory=list)
    listed_pulls: list[dict[str, Any]] = field(default_factory=list)
    """The pull requests that `pulls` lists, as the REST API gives them, whatever is asked."""
    merges: list[tuple[str, ...]] = field(default_factory=list)
    calls: list[Call] = field(default_factory=list)

    def github(self) -> GitHub:
        """Return the GitHub calls, made on this fake."""
        return GitHub(REPOSITORY, self)

    def add_issue(  # noqa: PLR0913  (each is one field of the issue)
        self,
        title: str,
        *,
        body: str = "",
        author: str = "ana",
        created_at: str = NOW,
        labels: Iterable[str] = (),
        state: str = "open",
    ) -> int:
        """Add an issue and return its number."""
        number = len(self.issues) + len(self.pulls) + 1
        self.issues[number] = {
            "number": number,
            "title": title,
            "body": body,
            "user": {**user(author), "id": self.account_ids.get(author, 0)},
            "created_at": created_at,
            "updated_at": created_at,
            "state": state,
            "labels": [{"name": label} for label in labels],
            "html_url": f"https://github.com/{REPOSITORY}/issues/{number}",
        }
        self.comments[number] = []
        return number

    def add_comment(
        self, number: int, body: str, *, author: dict[str, Any] | None = None, at: str = NOW
    ) -> None:
        """Add a comment to an issue."""
        self.comments[number].append({"user": author or dict(BOT), "created_at": at, "body": body})

    def labels(self, number: int) -> set[str]:
        """Return the names of an issue's labels."""
        return {label["name"] for label in self.issues[number]["labels"]}

    def writes(self) -> list[Call]:
        """Return the calls that changed something."""
        return [call for call in self.calls if call.method in ("POST", "PATCH", "DELETE")]

    def timelines_read(self) -> list[str]:
        """Return the path of each timeline that was read, wherever the call gives it."""
        return [
            argument
            for call in self.calls
            for argument in call.arguments
            if argument.endswith("/timeline")
        ]

    def __call__(self, arguments: Sequence[str], stdin: str | None) -> Result:
        """Answer one run of `gh`."""
        self.calls.append(Call(tuple(arguments), stdin))
        if tuple(arguments[:2]) == ("pr", "list"):
            return self.pr_list(arguments)
        if tuple(arguments[:2]) == ("pr", "merge"):
            self.merges.append(tuple(arguments[2:]))
            return Result(0, "", "")
        if tuple(arguments[:1]) != ("api",):
            return Result(1, "", f"unknown command: {arguments}")
        return self.api(arguments, stdin)

    def pr_list(self, arguments: Sequence[str]) -> Result:
        """Answer `gh pr list` with the fields it asks for, and refuse commits as GitHub does."""
        asked = arguments[arguments.index("--json") + 1].split(",")
        if "commits" in asked:
            return Result(1, "", TOO_MANY_NODES)
        author = arguments[arguments.index("--author") + 1] if "--author" in arguments else None
        found = [pull for pull in self.pulls if author is None or pull["author"]["login"] == author]
        return Result(0, json.dumps([{key: pull[key] for key in asked} for pull in found]), "")

    def api(self, arguments: Sequence[str], stdin: str | None) -> Result:
        """Answer `gh api`."""
        method = arguments[arguments.index("--method") + 1]
        values: dict[str, str] = {}
        rest = list(arguments[1:])
        path = ""
        index = 0
        while index < len(rest):
            item = rest[index]
            if item in ("--method", "--jq", "--input"):
                index += 2
                continue
            if item == "-f":
                key, _, value = rest[index + 1].partition("=")
                values[key] = value
                index += 2
                continue
            if not item.startswith("-"):
                path = item
            index += 1
        body = json.loads(stdin) if stdin else {}
        answer = self.route(method, path, values, body)
        if isinstance(answer, Result):
            return answer
        if "--jq" in arguments:
            items = answer["items"] if path == "search/issues" else answer
            return Result(0, "".join(json.dumps(item) + "\n" for item in items), "")
        return Result(0, json.dumps(answer), "")

    def route(  # noqa: PLR0911, PLR0912  (one branch per endpoint)
        self, method: str, path: str, values: Mapping[str, str], body: Mapping[str, Any]
    ) -> Any:  # noqa: ANN401
        """Answer one REST call."""
        if path == "user":
            return {"login": self.login}
        if path == "search/issues":
            found = self.searches.get(values["q"], [])
            return {"total_count": self.counts.get(values["q"], len(found)), "items": found}
        if path.startswith("users/"):
            account = self.accounts.get(urllib.parse.unquote(path.removeprefix("users/")))
            return account if account else Result(1, "", "gh: Not Found (HTTP 404)")
        prefix = f"repos/{REPOSITORY}/"
        if not path.startswith(prefix):
            return Result(1, "", f"gh: Not Found (HTTP 404) {path}")
        parts = [urllib.parse.unquote(part) for part in path.removeprefix(prefix).split("/")]
        if parts == ["issues"] and method == "GET":
            return self.list_issues(values)
        if parts == ["issues"] and method == "POST":
            number = self.add_issue(body["title"], body=body["body"], author=self.login)
            return self.issues[number]
        if parts[0] == "commits" and parts[2:] == ["pulls"] and method == "GET":
            return self.commit_pulls.get(parts[1], [])
        if parts[0] == "commits" and len(parts) == 2 and method == "GET":
            return self.commit(parts[1])
        if parts == ["pulls"] and method == "GET":
            return self.listed_pulls
        if parts[0] == "statuses" and method == "POST":
            self.statuses.append({"sha": parts[1], **body})
            return body
        number = int(parts[1])
        if parts[0] == "issues" and parts[2:] == ["timeline"] and method == "GET":
            return self.timelines.get(number, [])
        if parts[0] == "pulls" and method == "PATCH":
            self.closed_pulls.append(number)
            self.pulls = [pull for pull in self.pulls if pull["number"] != number]
            return {}
        issue = self.issues.get(number)
        if issue is None:
            return Result(1, "", "gh: Not Found (HTTP 404)")
        tail = parts[2:]
        if not tail and method == "GET":
            return issue
        if not tail and method == "PATCH":
            issue.update(body)
            return issue
        if tail == ["comments"] and method == "GET":
            return self.comments[number]
        if tail == ["comments"] and method == "POST":
            self.add_comment(number, body["body"], author=dict(self.actor))
            return self.comments[number][-1]
        if tail == ["labels"] and method == "GET":
            return issue["labels"]
        if tail == ["labels"] and method == "POST":
            issue["labels"] += [{"name": name} for name in body["labels"]]
            return issue["labels"]
        if len(tail) == 2 and tail[0] == "labels" and method == "DELETE":
            if tail[1] not in self.labels(number):
                return Result(1, "", "gh: Label does not exist (HTTP 404)")
            issue["labels"] = [label for label in issue["labels"] if label["name"] != tail[1]]
            return issue["labels"]
        return Result(1, "", f"gh: Not Found (HTTP 404) {method} {path}")

    def commit(self, sha: str) -> dict[str, Any] | Result:
        """Answer a commit, as `commits/<sha>` gives it, or the error for one not found."""
        if sha not in self.commit_dates:
            return Result(1, "", f"gh: No commit found for SHA: {sha} (HTTP 422)")
        date = self.commit_dates[sha]
        return {"sha": sha, "commit": {"committer": {"name": "ana", "date": date}}}

    def list_issues(self, values: Mapping[str, str]) -> list[dict[str, Any]]:
        """Answer a list of issues, filtered as the REST API filters it."""
        wanted = {label for label in values.get("labels", "").split(",") if label}
        found = []
        for issue in self.issues.values():
            names = {label["name"] for label in issue["labels"]}
            if values.get("state", "open") not in ("all", issue["state"]):
                continue
            if not wanted <= names:
                continue
            if "since" in values and issue["updated_at"] < values["since"]:
                continue
            if "creator" in values and issue["user"]["login"] != values["creator"]:
                continue
            found.append(issue)
        return found


def head(number: int) -> str:
    """Return the hash of the head commit of a pull request that `pull` makes."""
    return f"{number:040x}"


def pull(  # noqa: PLR0913  (each is one field of the pull request)
    number: int,
    *,
    author: str = "ana",
    files: Sequence[str] = (),
    created: str = NOW,
    checks: Sequence[Mapping[str, Any]] = (),
    bot: bool = False,
    draft: bool = False,
) -> dict[str, Any]:
    """Return an open pull request in the shape `gh pr list` gives, with the fields it asks."""
    return {
        "number": number,
        "title": f"Pull request {number}",
        "isDraft": draft,
        "author": {"login": author, "is_bot": bot},
        "createdAt": created,
        "files": [{"path": path} for path in files],
        "statusCheckRollup": list(checks),
        "headRefOid": head(number),
    }


def check_run(name: str, conclusion: str, completed: str) -> dict[str, Any]:
    """Return a check run in the shape `gh pr list` gives."""
    return {
        "__typename": "CheckRun",
        "name": name,
        "status": "COMPLETED",
        "conclusion": conclusion,
        "completedAt": completed,
    }


def running(name: str, started: str) -> dict[str, Any]:
    """Return a check run that has not completed, in the shape `gh pr list` gives."""
    return {
        "__typename": "CheckRun",
        "name": name,
        "status": "IN_PROGRESS",
        "conclusion": "",
        "startedAt": started,
        "completedAt": "0001-01-01T00:00:00Z",
    }


def status(context: str, state: str, started: str) -> dict[str, Any]:
    """Return a commit status in the shape `gh pr list` gives."""
    return {
        "__typename": "StatusContext",
        "context": context,
        "state": state,
        "startedAt": started,
    }
