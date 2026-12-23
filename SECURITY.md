# Security and takedown requests

## Reporting a vulnerability

Report a security problem privately, through GitHub's [private vulnerability reporting form](https://github.com/lefttocodify/open-world-laws/security/advisories/new) for this repository. Do not open a public issue for it. Only the maintainers can read the report, and they answer in it.

This repository treats every pull request as hostile, so these count as security problems:

- a way for a pull request to run code in a job that holds a secret or can write to the repository, the ledger or the build image;
- a way to forge a check result, a trust level, a check date or credit;
- a way to get law text into the project that was not fetched from an approved publisher;
- a hole in the lint that lets a cell run code while it is built.

A wrong reading of the law is not a security problem: open a dispute with the passage you read differently. Only the latest commit on `main` is supported.

## Takedown requests

A publisher, or anyone else who holds rights in a text, can ask the project to stop holding that text. Send the request privately through the same [reporting form](https://github.com/lefttocodify/open-world-laws/security/advisories/new), or open an issue if it can be public. Say which text you mean, with a link to the official page or to the file in the text mirror, and on what grounds.

The project answers by switching that source to link-only: it keeps the link to the page the text was taken from, the version date and the hash of the text, and stops publishing the text itself. Encodings keep only their short quotes, as they do for every source whose terms do not allow the full text to be stored.

The same form is the private route for reports under the [code of conduct](CODE_OF_CONDUCT.md).
