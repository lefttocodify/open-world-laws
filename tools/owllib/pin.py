"""Read texts-pin.toml: the commit of the text mirror that every check reads.

The file follows contract texts-pin/1, in tools/schemas/. A commit and a manifest
hash of all zeros mean that nothing is pinned yet.
"""

from __future__ import annotations

import re
import tomllib
from dataclasses import dataclass
from pathlib import Path

PIN_FILE = "texts-pin.toml"
SCHEMA = "texts-pin/1"
UNPINNED_COMMIT = "0" * 40
REPO_RE = re.compile(r"[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?/[A-Za-z0-9._-]+")
COMMIT_RE = re.compile(r"[0-9a-f]{40}")
SHA256_RE = re.compile(r"[0-9a-f]{64}")
TIME_RE = re.compile(r"[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z")


class PinError(ValueError):
    """A pin file that cannot be read."""


@dataclass(frozen=True)
class Pin:
    """The mirror commit that checks read, and the hash of its manifest."""

    repo: str
    commit: str
    manifest_sha256: str
    pinned_at: str

    @property
    def is_set(self) -> bool:
        """Say whether a mirror commit is pinned at all."""
        return self.commit != UNPINNED_COMMIT

    @property
    def url(self) -> str:
        """Return the address the mirror is fetched from."""
        return f"https://github.com/{self.repo}.git"


def parse(text: str) -> Pin:
    """Read a pin from the text of texts-pin.toml.

    Raises:
        PinError: the text is not a valid texts-pin/1 document.
    """
    try:
        data = tomllib.loads(text)
    except tomllib.TOMLDecodeError as error:
        raise PinError(f"{PIN_FILE} is not valid TOML: {error}") from error
    expected = {"schema", "repo", "commit", "manifest_sha256", "pinned_at"}
    if set(data) != expected:
        raise PinError(f"{PIN_FILE} must have exactly the keys {', '.join(sorted(expected))}")
    values = {key: data[key] for key in expected}
    if not all(isinstance(value, str) for value in values.values()):
        raise PinError(f"every value in {PIN_FILE} is a string")
    rules = {
        "repo": REPO_RE,
        "commit": COMMIT_RE,
        "manifest_sha256": SHA256_RE,
        "pinned_at": TIME_RE,
    }
    if values["schema"] != SCHEMA:
        raise PinError(f'{PIN_FILE} must say schema = "{SCHEMA}"')
    for key, rule in rules.items():
        if rule.fullmatch(values[key]) is None:
            raise PinError(f"{PIN_FILE}: {key} = {values[key]!r} is not well formed")
    pin = Pin(values["repo"], values["commit"], values["manifest_sha256"], values["pinned_at"])
    if pin.is_set != (pin.manifest_sha256 != "0" * 64):
        raise PinError(f"{PIN_FILE}: a commit and a manifest hash are all zeros only together")
    return pin


def read(root: Path) -> Pin:
    """Read the pin of the repository at `root`.

    Raises:
        PinError: the file is missing or not valid.
    """
    path = root / PIN_FILE
    try:
        return parse(path.read_text(encoding="utf-8"))
    except FileNotFoundError as error:
        raise PinError(f"{PIN_FILE} is missing from {root}") from error
