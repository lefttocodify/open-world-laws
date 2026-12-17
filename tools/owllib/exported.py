"""Check the export's data files against their contracts: board/1, cell/1 and matrix/1.

The publish stage runs this twice: in the job that builds the files, and again in
the job that uploads them, which runs no Lean and trusts nothing it did not check.
A folder passes only if every file in it is one the export writes, at the path the
contract fixes, valid against its schema, and not a made-up file: the export never
writes `fixture`, so a file that has it is an example that strayed in.

The export of given cells, which a pull request's build job runs when it built part
of the package, writes the files of those cells and nothing else: no board and no
matrix. Its folder is checked with `cells_only`, which allows a cell's file only and
does not ask for the board.
"""

from __future__ import annotations

import json
import re
from collections.abc import Mapping
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import ids, jsonschema

TOOLS = Path(__file__).resolve().parents[1]
SCHEMAS = TOOLS / "schemas"
CELL_PATH_RE = re.compile(
    rf"cells/(?P<jurisdiction>{ids.JURISDICTION})/(?P<topic>{ids.TOPIC})\.json"
)
MATRIX_PATH_RE = re.compile(rf"matrix/(?P<topic>{ids.TOPIC})/(?P<version>[1-9][0-9]*)\.json")
BOARD_PATH = "board.json"


@dataclass(frozen=True)
class Report:
    """What a check of a folder found: how many files passed, and every problem."""

    files: int
    problems: tuple[str, ...]

    @property
    def passed(self) -> bool:
        """Say whether every file passed."""
        return not self.problems


def contract_of(path: str) -> str | None:
    """Return the contract of a file the export writes, from its path, or None."""
    if path == BOARD_PATH:
        return "board"
    if CELL_PATH_RE.fullmatch(path):
        return "cell"
    if MATRIX_PATH_RE.fullmatch(path):
        return "matrix"
    return None


def path_problems(path: str, data: dict[str, Any]) -> list[str]:
    """Say where a file's path disagrees with what it holds."""
    cell = CELL_PATH_RE.fullmatch(path)
    if cell is not None and data.get("cell") != f"{cell['jurisdiction']}:{cell['topic']}":
        return [f"holds {data.get('cell')}, not the cell its path names"]
    matrix = MATRIX_PATH_RE.fullmatch(path)
    if matrix is not None and (
        data.get("topic") != matrix["topic"] or data.get("topic_version") != int(matrix["version"])
    ):
        return ["holds another topic or version than its path names"]
    return []


def file_problems(path: str, raw: bytes, validators: dict[str, jsonschema.Validator]) -> list[str]:
    """Say how one file breaks its contract."""
    contract = contract_of(path)
    if contract is None:
        return ["not a file the export writes"]
    try:
        data = json.loads(raw.decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError) as error:
        return [f"not JSON in UTF-8: {error}"]
    if not isinstance(data, dict):
        return ["does not hold one JSON object"]
    if "fixture" in data:
        return ["a made-up file: the export never writes fixture"]
    errors = validators[contract].errors(data)
    return errors or path_problems(path, data)


class ExportError(ValueError):
    """Files that are not all what the export writes."""


def _read(folder: Path, *, cells_only: bool = False) -> tuple[dict[str, bytes], list[str]]:
    """Read each plain file below a folder once, and check every file against its contract.

    Return the bytes of each file by its path, and the problems, in the order of the paths.
    With `cells_only`, every file must be a cell's, and there is no board to ask for.
    """
    validators = {
        name: jsonschema.Validator(jsonschema.load(SCHEMAS / f"{name}.schema.json"))
        for name in ("board", "cell", "matrix")
    }
    problems: list[str] = []
    files: dict[str, bytes] = {}
    for item in sorted(folder.rglob("*")):
        path = item.relative_to(folder).as_posix()
        if item.is_symlink() or not (item.is_file() or item.is_dir()):
            problems.append(f"{path}: not a plain file")
            continue
        if item.is_dir():
            continue
        files[path] = item.read_bytes()
        if cells_only and contract_of(path) != "cell":
            problems.append(f"{path}: not a cell's file, the only kind the export of cells writes")
            continue
        problems.extend(f"{path}: {line}" for line in file_problems(path, files[path], validators))
    if files and BOARD_PATH not in files and not cells_only:
        problems.append(f"{BOARD_PATH} is missing")
    return files, problems


def check(folder: Path, *, cells_only: bool = False) -> Report:
    """Check every file below a folder that the export wrote.

    With `cells_only`, the folder is what the export of given cells wrote: cells'
    files alone, with no board.
    """
    files, problems = _read(folder, cells_only=cells_only)
    return Report(len(files), tuple(problems))


def read_checked(folder: Path) -> dict[str, dict[str, Any]]:
    """Return what each file below a folder holds, by its path, once every file passes.

    Each file is read once, and what was read is checked as `check` checks it before it is
    parsed, so nothing is used that was not checked.

    Raises:
        ExportError: a file breaks its contract, or the folder holds no board.
    """
    files, problems = _read(folder)
    if not files:
        problems.append(f"{BOARD_PATH} is missing")
    if problems:
        raise ExportError("; ".join(problems))
    return {path: json.loads(raw.decode("utf-8")) for path, raw in files.items()}


# The upload, once the storage secrets exist.

STORAGE = ("CLOUDFLARE_ACCOUNT_ID", "R2_ACCESS_KEY_ID", "R2_SECRET_ACCESS_KEY")
BUCKET = "OWL_DATA_BUCKET"
ACCOUNT_RE = re.compile(r"[0-9a-f]{32}")
BUCKET_RE = re.compile(r"[a-z0-9][a-z0-9-]{1,61}[a-z0-9]")


class UploadError(ValueError):
    """A storage setting that cannot be right."""


def missing_settings(environ: Mapping[str, str]) -> tuple[str, ...]:
    """Return the storage settings that are not set, in order.

    A secret that does not exist reaches a workflow step as an empty string, so an
    empty setting is as missing as an absent one.
    """
    return tuple(name for name in (*STORAGE, BUCKET) if not environ.get(name))


@dataclass(frozen=True)
class Upload:
    """The command that uploads the data files, the settings it reads, and the bucket."""

    command: tuple[str, ...]
    environment: dict[str, str]
    bucket: str


def upload_plan(folder: Path, environ: Mapping[str, str]) -> Upload | None:
    """Return the upload of a checked folder to storage, or None while a setting is missing.

    The files go to the bucket named by the repository variable OWL_DATA_BUCKET,
    in Cloudflare R2, with the three storage secrets. Until all four exist, there is
    no upload.

    Raises:
        UploadError: the account id or the bucket name is malformed.
    """
    if missing_settings(environ):
        return None
    account, bucket = environ["CLOUDFLARE_ACCOUNT_ID"], environ[BUCKET]
    if ACCOUNT_RE.fullmatch(account) is None:
        raise UploadError("CLOUDFLARE_ACCOUNT_ID is not 32 hexadecimal characters")
    if BUCKET_RE.fullmatch(bucket) is None:
        raise UploadError(f"{BUCKET} is not a bucket name")
    return Upload(
        (
            "aws",
            "s3",
            "sync",
            str(folder),
            f"s3://{bucket}/",
            "--endpoint-url",
            f"https://{account}.r2.cloudflarestorage.com",
            "--only-show-errors",
        ),
        {
            "AWS_ACCESS_KEY_ID": environ["R2_ACCESS_KEY_ID"],
            "AWS_SECRET_ACCESS_KEY": environ["R2_SECRET_ACCESS_KEY"],
            "AWS_DEFAULT_REGION": "auto",
        },
        bucket,
    )
