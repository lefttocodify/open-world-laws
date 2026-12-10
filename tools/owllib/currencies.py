"""Read the table of currencies, tools/currencies.toml, by contract currencies/1.

Core keeps money in a currency's minor unit, so 1250 in a currency whose minor unit
has two digits is 12.50. The number check needs the digits to find the figure a
quote states, and the export to show it. The table is read from beside this code,
never from the change under check, so a pull request cannot change how its own
amounts are read.
"""

from __future__ import annotations

import functools
import tomllib
from fractions import Fraction
from pathlib import Path
from typing import cast

from owllib import jsonschema

TOOLS = Path(__file__).resolve().parents[1]
TABLE = TOOLS / "currencies.toml"
SCHEMA = TOOLS / "schemas" / "currencies.schema.json"


class CurrencyError(ValueError):
    """The table cannot be read, or breaks its contract."""


@functools.cache
def _validator() -> jsonschema.Validator:
    return jsonschema.Validator(jsonschema.load(SCHEMA))


def read(path: Path) -> dict[str, int]:
    """Read and check a table, and return each currency code with its minor digits.

    Raises:
        CurrencyError: the file cannot be read, or breaks contract currencies/1.
    """
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise CurrencyError(f"{path.name}: {error}") from error
    errors = _validator().errors(data)
    if errors:
        raise CurrencyError(f"{path.name}: {'; '.join(errors)}")
    return dict(cast("dict[str, int]", data["minor_digits"]))


@functools.cache
def table() -> dict[str, int]:
    """Return the table the tools read, tools/currencies.toml.

    Raises:
        CurrencyError: the table cannot be read, or breaks its contract.
    """
    return read(TABLE)


def figure(minor: int, currency: str) -> Fraction | None:
    """Return a sum in minor units as the figure a text states: 1250 ZZD is 12.5.

    None for a currency the table does not list.

    Raises:
        CurrencyError: the table cannot be read, or breaks its contract.
    """
    digits = table().get(currency)
    return None if digits is None else Fraction(minor, 10**digits)
