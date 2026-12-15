"""The maintainers: the accounts that .github/CODEOWNERS names.

GOVERNANCE.md makes the maintainers the accounts named in .github/CODEOWNERS. Two trusted
jobs read the file on main with this parser, as data: the review job, which lets only a
maintainer name the cell, the reader and the kind of a review by hand (owllib.assignjob),
and the ledger job, which records whether the account of a dual-model reading was a
maintainer when the reading merged (owllib.credit). Neither reads a pull request's copy.
"""

from __future__ import annotations

import re

CODEOWNERS = ".github/CODEOWNERS"
OWNER_RE = re.compile(r"@([A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38})")


def logins(text: str) -> frozenset[str]:
    """Return the logins that a CODEOWNERS file names as owners, in lower case.

    A comment, a team such as @org/team and an email address name no login.
    """
    found: set[str] = set()
    for line in text.splitlines():
        for owner in line.split("#", 1)[0].split()[1:]:
            match = OWNER_RE.fullmatch(owner)
            if match is not None:
                found.add(match[1].lower())
    return frozenset(found)
