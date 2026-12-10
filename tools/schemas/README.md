# Schemas

The contracts between the parts of Open World Laws. A contract fixes a file that one part writes and another reads, so that each part can be built and tested against a made-up example before the real file exists.

Each contract is a JSON Schema (draft 2020-12) in `<name>.schema.json`, with at least one made-up example in `examples/`. The `lint` job checks every schema against its metaschema, and validates each example, and each real file that already exists, against its schema. A contract changes only in a pull request that updates the schema, its examples and the tests of everything that reads it, together.

| Contract | Schema | Examples | Written by | Read by |
| --- | --- | --- | --- | --- |
| `texts-pin/1` | `texts-pin.schema.json` | `examples/texts-pin.toml` | The main repository, and the corpus audit for the commit it read | Every check that reads law text, the export, the corpus audit |

## Conventions

These hold in every contract, in all three repositories.

- Keys are `snake_case`. Schemas are strict: an object accepts no key that its schema does not describe, and the required keys are listed.
- Every JSON or TOML document carries a top-level `schema` field that names its contract and version, such as `"texts-pin/1"`. Lines of a `.jsonl` file do not; the file that accompanies them does.
- A date is `YYYY-MM-DD`. A time is RFC 3339 in UTC with `Z`, to the second: `2026-12-09T14:03:00Z`. In TOML both are written as quoted strings, not as TOML dates.
- A SHA-256 is 64 lowercase hexadecimal characters, in a field whose name ends in `_sha256`. A git commit is its full 40 lowercase hexadecimal characters.
- These names mean the same thing in every contract: `jurisdiction` (a jurisdiction id, such as `ES` or `ZZ`), `norm` (one act or other instrument, under the identifier its publisher gives it, such as `BOE-A-2015-11430`), `provision` (a provision id), `version` (the date a wording came into force), `language` (a BCP 47 tag such as `es`), `raw_sha256` (the hash of the bytes as fetched, which is also their key in the evidence store) and `text_sha256` (the hash of a snapshot's text).
- Each schema's `$id` is `https://lefttocodify.com/schemas/<name>/<major version>.schema.json`. It names the schema. Nothing fetches it, so the address need not exist.
- Every example is made up and says so. Examples use the jurisdiction `ZZ`, which the project reserves for invented law.

## `texts-pin/1`: the text-mirror pin

The commit of the text mirror, `lefttocodify/open-world-texts`, that every check reads. It lives in `texts-pin.toml` at the root of each repository that reads the mirror. `owl setup` fetches that commit, and every quote check compares quotes with the text found there, so a check never needs the network and gives the same result on every machine.

The pin moves forward through a pull request of its own. Because the mirror is append-only, a newer pin never changes a file that a cell already cites.

| Field | Type | Meaning |
| --- | --- | --- |
| `schema` | `"texts-pin/1"` | The contract and its version. |
| `repo` | string, `owner/name` | The text mirror on GitHub. |
| `commit` | git commit | The mirror commit that checks read. |
| `manifest_sha256` | SHA-256 | The hash of the bytes of `manifest.json` at that commit, so a reader can confirm it fetched the manifest the pin names. |
| `pinned_at` | time | When the pin was last moved. |

All zeros in both `commit` and `manifest_sha256` means that no mirror commit is pinned yet. The schema accepts zeros in both or in neither.

`examples/texts-pin.toml` is a made-up pin that names a commit; that commit and its hash do not exist.
