# Schemas

The contracts between the parts of Open World Laws. A contract fixes a file that one part writes and another reads, so that each part can be built and tested against a made-up example before the real file exists.

Each contract is a JSON Schema (draft 2020-12) in `<name>.schema.json`, with at least one made-up example in `examples/`. The `lint` job checks every schema against its metaschema, and validates each example, and each real file that already exists, against its schema. A unit test in `tests/` checks what a metaschema cannot: that every object is strict and every field described, that a definition repeated in several schemas is the same in each, that every contract has an example, and that this file explains every field. A contract changes only in a pull request that updates the schema, its examples and the tests of everything that reads it, together.

| Contract | Schema | Examples | Written by | Read by |
| --- | --- | --- | --- | --- |
| `texts-pin/1` | `texts-pin.schema.json` | `examples/texts-pin.toml` | The main repository, and the corpus audit for the commit it read | Every check that reads law text, the export, the corpus audit |
| `board/1` | `board.schema.json` | `examples/board.json` | The export, in the main repository | The site |
| `cell/1` | `cell.schema.json` | `examples/cell.json` | The export | The site |
| `matrix/1` | `matrix.schema.json` | `examples/matrix.json` | The export | The site, and anyone who downloads a comparison |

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

## The export: `board/1`, `cell/1` and `matrix/1`

The files the site is built from. The export, a Lean program in `OWL/Audit/` that runs in the build job of the `publish` stage, writes them. The deploy job, which runs no Lean, validates each file against its schema before it uploads it, and each monthly data release carries a copy.

The export reads three things and nothing else: the main repository at one commit (the compiled cells and topic definitions, the jurisdiction registry and the list of stewards), the `ledger` branch at one commit (levels, flags, revisions, credit, claims and disputes), and the text mirror at the pinned commit. Nothing in these files is written by hand. Every number the site shows is computed once, here, so two pages cannot disagree about a count. The site needs no other file, except the corpus audit's own files for its statute health tab.

### Files

| File | Contract | One for each |
| --- | --- | --- |
| `board.json` | `board/1` | Export: the whole board. |
| `cells/<jurisdiction id>/<topic id>.json` | `cell/1` | Merged cell. A jurisdiction id with a slash gives a deeper path, such as `cells/US-WA/seattle/labor.minimum-wage.json`. |
| `matrix/<topic id>/<topic version>.json` | `matrix/1` | Version of a topic defined on `main`, such as `matrix/labor.minimum-wage/1.json`. |

The three examples describe one made-up world: Zedland, `ZZ`, and a city in it, `ZZ/harbour`, with seven topics. `examples/cell.json` is Zedland's minimum-wage cell, an invented wage act with one hourly rate and an apprentice exception that the act leaves to a person. `examples/matrix.json` compares that cell with the city's.

### Values used in several files

| Name | Written as |
| --- | --- |
| date | `YYYY-MM-DD`. |
| time | RFC 3339 in UTC with `Z`, to the second. |
| commit | A git commit: 40 lowercase hexadecimal characters. |
| SHA-256 | 64 lowercase hexadecimal characters. |
| jurisdiction id | An ISO 3166-1 code such as `ZZ`; an ISO 3166-2 code such as `US-WA`; either of those, a slash and a lowercase slug for a place below, such as `US-WA/seattle`; `EU`; or `INT-` and a slug for another supranational body, such as `INT-ohada`. |
| topic id | Lowercase and dotted: a domain, a subject and an optional aspect, such as `labor.minimum-wage`. |
| cell id | The jurisdiction id, a colon and the topic id, such as `ZZ:labor.minimum-wage`. |
| language tag | BCP 47, such as `en` or `pt-BR`. |
| level | `L1`, drafted: one reading. `L2`, cross-read: two independent readings. `L3`: reviewed by a named expert. |
| flag | `partial`, `stale`, `disputed`, `restricted-source`, `under-re-review` or `checklist-behind`. |
| mark | `provisional`, which belongs to the topic, or `dual-model`: checked by a second model, not by a second person. |
| source tier | `official`; `official-transcribed`, official scans typed out and read again by a second person; or `secondary`, a recognised database that is not the publisher. |
| value | A Lean value written as JSON, as the next sections describe. |

### What every export file holds

| Field | Type | Meaning |
| --- | --- | --- |
| `schema` | string | The contract and its version: `"board/1"`, `"cell/1"` or `"matrix/1"`. |
| `generated_at` | time | When the export wrote the file. |
| `built_from` | `built_from` | What the file was generated from. |
| `notice` | fixed text | The notice that every data file carries. |
| `licence` | `licence` | The terms of the file. |
| `fixture` | string | Only in a made-up file, such as an example in this repository: says what is made up. The export never writes it. |

`notice` is always the same text: *Not legal advice and not an official statement of any law. This project encodes what written texts say. It says nothing about how courts or officials apply them.* It and the three fields of `licence` are fixed in the schema, so a file that leaves them out or changes them fails validation. `fixture` appears only in made-up files, such as the examples here, so a site built from them can say so on every page.

#### `built_from`

What the file was generated from. With these, anyone can generate it again.

| Field | Type | Meaning |
| --- | --- | --- |
| `repo` | string | The main repository on GitHub, as owner/name. |
| `commit` | commit | The commit of the main repository that the export ran on. |
| `ledger_commit` | commit | The commit of the ledger branch that the export read. |
| `texts_pin` | `texts_pin` | The text-mirror pin at that commit. |

#### `texts_pin`

A text-mirror pin, as texts-pin.toml holds it (contract texts-pin/1), without the time it was moved.

| Field | Type | Meaning |
| --- | --- | --- |
| `repo` | string | The text mirror on GitHub, as owner/name. |
| `commit` | commit | The mirror commit; all zeros while nothing is pinned. |
| `manifest_sha256` | SHA-256 | The hash of manifest.json at that commit; all zeros while nothing is pinned. |

#### `licence`

The terms of the file. They are fixed, so no export can drop them.

| Field | Type | Meaning |
| --- | --- | --- |
| `data` | `"CC-BY-4.0"` | The licence of the data: Creative Commons Attribution 4.0. |
| `attribution` | fixed text | The credit line that reuse must give. |
| `law_text` | fixed text | Quoted law text is not covered by the licence. |

`attribution` is always `Open World Laws contributors, lefttocodify.com`, and `law_text` is always *Law text quoted in this file is excluded from this licence and stays under its publisher's terms.*

### How Lean values are written

Answers and facts are Lean values, written as JSON by one rule, so that the export needs no code for any one topic. There are no fractional numbers anywhere: Core keeps money in minor units and shares as ratios.

| Lean | JSON | Example |
| --- | --- | --- |
| `Bool` | `true` or `false` | `false` |
| `Nat`, `Int` | An integer | `1250` |
| `String` | A string | `"statutory-rate"` |
| Core's `Date` | A date | `"2026-01-01"` |
| `Option α` | `null`, or the value | `null` |
| `List α` | An array | `[]` |
| A structure | An object, one key per field, named in `snake_case`. Proofs are left out. | `{"apprentice": false}` |
| An inductive type whose constructors have no fields | The constructor's name in kebab-case | `"hour"`, `"votes-cast"` |
| Any other inductive type, `Outcome` and `Blocker` among them | An object: `case` names the constructor in kebab-case, and its fields sit beside it | `{"case": "gap", "what": "the youth rate"}` |
| Core's `Money` | A structure | `{"minor": 1250, "currency": "ZZD"}` |
| Core's `Rate` | A structure | `{"amount": {"minor": 1250, "currency": "ZZD"}, "per": "hour"}` |
| Core's `Ratio` | A structure | `{"num": 2, "den": 3}` |
| Core's `Duration` | A structure | `{"count": 5, "unit": "year"}` |
| Core's `VoteThreshold` | A structure | `{"share": {"num": 2, "den": 3}, "base": "all-members"}` |
| Core's `Actor` | An inductive type with fields | `{"case": "head-of-state"}`, `{"case": "independent-body", "name": "Electoral Board"}` |
| Core's `Cite` | A `citation`, below | |
| Core's `Narrowed` | An object: `headline` and `effective` are outcomes, and `conditions` lists every kind on the topic's checklist, in order, as `{"kind": ..., "accounted": ...}`. `accounted` is `{"case": "found", "effect": "narrows", "basis": [...]}`, where `effect` is `narrows`, `suspends` or `overrides`, or `{"case": "searched", "terms": [...]}`. | |

An amount of money is shown with its currency's minor unit: each file that holds money lists, in `currencies`, how many digits that unit has.

Two kinds of result appear, and the site labels them differently. The answers in `answer` in a cell file and in the rows of a matrix were computed by running the compiled encodings, which is evaluation and not proof; both say `"method": "evaluated"`. A cell's `cases` are the proved part: each is a theorem the Lean kernel checked.

### Shapes

A shape says what a value is, so that the site can show, sort and compare answers without knowing the topic. A cell file and a matrix carry the shape of the topic's answer in `answer_type`; a cell file also carries the shape of its own `Local` type in `local_type`. The key `type` says which shape it is.

| `type` | Other keys | Lean type |
| --- | --- | --- |
| `boolean`, `integer`, `string`, `date` | None | `Bool`; `Nat` or `Int`; `String`; Core's `Date` |
| `money`, `rate`, `ratio`, `duration`, `vote-threshold`, `actor` | None | The Core type of that name |
| `outcome`, `option`, `list` | `item`, the shape of what it holds | `Outcome α`, `Option α`, `List α` |
| `enumeration` | `values`, an array of `choice` | An inductive type whose constructors have no fields |
| `structure` | `fields`, an array of `field` | A structure |
| `variant` | `cases`, an array of `variant_case` | Any other inductive type |
| `narrowed` | `kinds`, an array of `choice`: the topic's narrowing checklist. `headline` and `effective`: the shapes of the two outcomes' determined values | Core's `Narrowed` |

#### `field`

One field of a structure or of a constructor.

| Field | Type | Meaning |
| --- | --- | --- |
| `key` | string | The field's key in values: its Lean name in snake_case. |
| `description` | string | The field's doc comment in the Lean source, or empty. |
| `shape` | shape | The shape of the field's value. |

#### `choice`

One value of an enumeration, or one kind on a narrowing checklist.

| Field | Type | Meaning |
| --- | --- | --- |
| `value` | string | The value as it is written: the constructor's Lean name in kebab-case. |
| `description` | string | The constructor's doc comment in the Lean source, or empty. |

#### `variant_case`

One constructor of a variant.

| Field | Type | Meaning |
| --- | --- | --- |
| `case` | string | The value of case: the constructor's Lean name in kebab-case. |
| `description` | string | The constructor's doc comment in the Lean source, or empty. |
| `fields` | array of `field` | Its fields, in order; empty for a constructor without fields. |

### Objects used in several files

#### `account`

A GitHub account. The numeric id identifies it, because a login can be renamed and reused; the login is for display.

| Field | Type | Meaning |
| --- | --- | --- |
| `account_id` | integer | GitHub's permanent numeric id for the account. |
| `login` | string or null | The account's login when the file was generated, or null where its owner asked for it to be removed. |

#### `count_of`

A count out of a total, kept as two integers so that no share is rounded.

| Field | Type | Meaning |
| --- | --- | --- |
| `count` | integer | How many. |
| `of` | integer | Out of how many. |

#### `trust`

Where a merged cell stands, from the ledger. No file a contributor edits holds any of it.

| Field | Type | Meaning |
| --- | --- | --- |
| `level` | level | The cell's trust level. |
| `done` | boolean | Whether the cell counts as done: at L2 or above, and not partial, disputed or under re-review. |
| `flags` | array of flag | The flags that apply, in the order the flag list gives. |
| `marks` | array of mark | The marks that apply. |
| `placeholder` | boolean | Whether the cell answers every question with a gap. A placeholder is also partial. |
| `revision` | integer | The revision of the cell that the level belongs to. |
| `texts_commit` | commit | The text-mirror commit that this revision was checked against. |
| `last_checked` | time | When the trusted CI stage last checked this revision. |
| `review_due` | date or null | When the topic's review period runs out for this revision, or null if the topic sets none. |
| `source_tier` | source tier | The lowest tier among the snapshots the cell cites. |

#### `citation`

A citation: one version of one provision in one language, and the exact words relied on. Core's Cite, with its field source written as jurisdiction.

| Field | Type | Meaning |
| --- | --- | --- |
| `jurisdiction` | jurisdiction id | The jurisdiction whose folder in the text mirror holds the snapshot. |
| `provision` | string | The provision id: the publisher's citation form as a slug, with slashes for subdivisions. |
| `version` | date | The date this wording came into force. |
| `language` | language tag | The language of the snapshot, as a BCP 47 tag. |
| `quote` | string | The words relied on, exactly as they are in the snapshot. |

#### `outcome`

Core's `Outcome`: the answer to a question under an encoding. `case` says which of the five it is.

| `case` | Other fields | Says |
| --- | --- | --- |
| `determined` | `value`, a value; `basis`, an array of `citation`, never empty | The text settles it. |
| `undetermined` | `blockers`, an array of `blocker`, never empty | Something specific stands in the way, and every blocker is listed. |
| `not-applicable` | `why`, a string; `basis`, an array of `citation` | The institution the question is about does not exist here, as the text that sets up what exists instead shows. |
| `no-rule` | `searched`, the official indexes searched and the search terms used; `evidence`, an array of `citation` | No written rule on this at this tier. |
| `delegated` | `to`, a `target`; `basis`, an array of `citation` | Another tier or body sets the rule. |

#### `blocker`

Core's `Blocker`: what stands between a question and its answer.

| `case` | Other fields | Says |
| --- | --- | --- |
| `human` | `cite`, a `citation`; `standard`, the open standard in the text's own words; `note` | The text leaves the point to a person's judgment. |
| `fact` | `name`: the fact, or `cell:` and a cell id for another cell's answer | The answer depends on a fact the question does not supply. |
| `gap` | `what` | Written law exists, but this encoding does not cover it. |
| `outside` | `kind`: `case-law`, `convention`, `custom` or `religious`; `what` | The answer rests on law that is not written, which the project does not encode. |

#### `target`

Core's `Target`: who sets a rule that this tier leaves to someone else.

| `case` | Other fields | Says |
| --- | --- | --- |
| `tier` | `jurisdiction`, a jurisdiction id | Another jurisdiction sets it, such as a region, a city or a union. |
| `body` | `name`, as the text names it | A body of this jurisdiction sets it, such as a wage board. |

#### `in_force`

A period of dates: Core's InForce.

| Field | Type | Meaning |
| --- | --- | --- |
| `start` | date | The first day. |
| `stop` | date or null | The last day, or null when no end is set. |

#### `currency`

How to show amounts in one currency.

| Field | Type | Meaning |
| --- | --- | --- |
| `code` | string | The currency code that Money values carry: ISO 4217, or an invented code such as ZZD. |
| `minor_digits` | integer | How many digits the minor unit has: with 2, minor 1250 is 12.50. |

### `board/1`: the board

One file. It lists every topic and every jurisdiction in the registry, and under each jurisdiction one cell per topic, merged or not. A cell is in one of five states, `open`, `blocked`, `L1`, `L2` or `L3`; flags and marks sit beside the state and never replace it.

A cell is **in the total**, the number the headline is measured against, when its scope is known and its jurisdiction is not invented. Every cell of an ISO 3166-1 entry has a known scope from the start. Any other cell's scope becomes known when its parent's cell answers `delegated`, or when an interaction record says that the topic is set or varied at that tier; until then it is counted in `scope_unknown`. A jurisdiction without law of its own has no cells. Invented jurisdictions, such as `ZZ`, are never in the total, so the counts measure real law only; that is why every count in the example is zero.

A cell is **done** when it is at `L2` or above and is neither partial, disputed nor under re-review. A stale cell, or one whose checklist is behind, still counts as done.

| Field | Type | Meaning |
| --- | --- | --- |
| `totals` | `totals` | The counts about the whole board. |
| `topics` | array of `board_topic` | Every topic, sorted by id. |
| `jurisdictions` | array of `board_jurisdiction` | Every jurisdiction in the registry, sorted by id. |
| `corrections` | array of `correction` | Every correction, newest first. |

#### `totals`

Every count the site shows about the whole board, computed once, here. Each counts cells in the total unless it says otherwise; a jurisdiction that is invented is never in the total.

| Field | Type | Meaning |
| --- | --- | --- |
| `cells` | integer | Cells in the total. |
| `done` | integer | Of those, how many are done. |
| `left` | integer | Cells left to codify, the headline: cells minus done. |
| `country_tier` | object | The same count for ISO 3166-1 entries alone. |
| `country_tier`.`cells` | integer | Country-tier cells in the total. |
| `country_tier`.`done` | integer | Of those, how many are done. |
| `levels` | `level_counts` | Merged cells, by level. |
| `partial` | integer | Merged cells that are partial. |
| `placeholder` | integer | Merged cells that are placeholders. |
| `open` | integer | Cells with nothing merged that are not blocked. |
| `claimed` | integer | Of the open cells, how many are claimed. |
| `blocked` | integer | Cells that are blocked. |
| `scope_unknown` | integer | Cells outside the total because their scope is not known yet: below country tier, or of a supranational body. |
| `jurisdictions` | object | Counts of jurisdictions. |
| `jurisdictions`.`in_total` | integer | Jurisdictions with at least one cell in the total. |
| `jurisdictions`.`started` | integer | Of those, how many have at least one cell done. |
| `jurisdictions`.`completed` | integer | Of those, how many have the cell of every launch topic done. |
| `jurisdictions`.`without_own_law` | integer | Jurisdictions outside the total because they have no law of their own. |
| `freshness` | `count_of` | Merged cells re-checked within their topic's review period, of all merged cells. |
| `review_backlog` | object | Cells waiting for a second reading. |
| `review_backlog`.`waiting` | integer | Cells at L1, which wait for a cross-read. |
| `review_backlog`.`median_wait_days` | integer or null | How many days they have waited since reaching L1, the median; null when none waits. |
| `human_points` | integer | Human blockers in the encodings of merged cells. |
| `disputes` | object | Disputes, as the ledger records them. |
| `disputes`.`open` | integer | Disputes checked by a steward or maintainer and not yet resolved. |
| `disputes`.`median_days_to_resolve` | integer or null | Days from a dispute being checked to its resolution, the median; null before the first is resolved. |
| `corrections` | object | Corrections: changes to a determined answer after merge. |
| `corrections`.`since_release` | integer | Corrections recorded since the last data release. |
| `corrections`.`last_release` | string or null | The tag of the last data release, data-YYYY.MM, or null before the first. |
| `source_tiers` | object | Merged cells by the lowest tier among the snapshots they cite. |
| `source_tiers`.`official` | integer | Cells that cite official text only. |
| `source_tiers`.`official_transcribed` | integer | Cells whose lowest tier is official-transcribed. |
| `source_tiers`.`secondary` | integer | Cells that cite at least one secondary source. |
| `audit` | `audit` or null | The latest monthly audit sample, or null before the first. |
| `today` | object | The day the file was generated, in UTC. |
| `today`.`date` | date | The date of generated_at. |
| `today`.`landed` | integer | Cells merged for the first time on that date. |

#### `level_counts`

Merged cells by level.

| Field | Type | Meaning |
| --- | --- | --- |
| `l1` | integer | Cells at L1. |
| `l2` | integer | Cells at L2. |
| `l3` | integer | Cells at L3. |

#### `audit`

The latest monthly re-reading, from scratch, of a random sample of L2 cells.

| Field | Type | Meaning |
| --- | --- | --- |
| `month` | string | The month the sample was drawn, YYYY-MM. |
| `sampled` | integer | Cells re-read. |
| `found_wrong` | integer | Of those, how many were found wrong. Over sampled, this is the audit error rate. |
| `self_audit` | boolean | Whether only maintainers re-read them, so that the rate is a self-audit. |

#### `board_topic`

Each entry of `topics`. One topic, with its counts.

| Field | Type | Meaning |
| --- | --- | --- |
| `topic` | topic id | The topic. |
| `topic_version` | integer | The version of the topic's definition. |
| `topic_status` | `provisional` or `stable` | Whether the topic's definition may still change. |
| `title` | string | The topic's name, for display. |
| `question` | string | The topic's standard question, in words, from its definition. |
| `launch` | boolean | Whether the topic is one of the launch topics. |
| `provisional_cap` | integer or null | While the topic is provisional, the most cells it accepts; null once it is stable. |
| `merged` | integer | Merged cells of the topic in jurisdictions that are not invented, in the total or not. The provisional cap limits this number. |
| `cells` | integer | The topic's cells in the total. |
| `done` | integer | Of those, how many are done. |
| `levels` | `level_counts` | The topic's merged cells in the total, by level. |
| `partial` | integer | Of those, how many are partial. |
| `human_points` | integer | Human blockers in the topic's merged cells in the total. |
| `population_covered` | `count_of` | People living where the topic's cell is done, of the people living in every country-tier jurisdiction with a population figure. Where the cell answers delegated, only people whose lower-tier cell is also done count. |

#### `board_jurisdiction`

Each entry of `jurisdictions`. One jurisdiction in the registry, with its cells.

| Field | Type | Meaning |
| --- | --- | --- |
| `jurisdiction` | jurisdiction id | The jurisdiction id. |
| `kind` | one of `iso-3166-1`, `iso-3166-2`, `local`, `supranational` | Which kind of id it is: iso-3166-1, iso-3166-2, local (a place below either) or supranational. A fact about codes, never about status. |
| `name` | string | The name in English, as the jurisdiction's own official publisher gives it. |
| `native_names` | array of `name` | The name in the jurisdiction's own languages. |
| `aliases` | array of jurisdiction id | Other ids that lead to this one. |
| `wikidata` | string or null | The Wikidata item, such as Q29, or null where none is recorded. |
| `invented` | boolean | Whether the jurisdiction and its law are invented, as ZZ is. An invented jurisdiction is never in the total. |
| `own_law` | boolean | Whether it has law of its own. One without is not shown, has no cells and is outside the total. |
| `blocked_reason` | string or null | Why no official source can be imported for the jurisdiction as a whole yet, or null. |
| `folder` | string | The jurisdiction's folder in the main repository. |
| `source_guide` | boolean | Whether its source guide, SOURCES.md, is merged. Without one the site shows a needs-a-source-guide badge. |
| `publishers` | array of `publisher` | The approved publishers of its law. |
| `stewards` | array of `account` | Its stewards. |
| `population` | `population` or null | Its population, or null where the registry records none. |
| `human_points` | integer | Human blockers in its merged cells. |
| `progress` | `count_of` | Its cells that are done, of its cells whose scope is known. This is what its tile and progress ring show. |
| `cells` | array of `board_cell` | One per topic, sorted by topic id; empty for a jurisdiction without law of its own. |

#### `board_cell`

Each entry of a jurisdiction's `cells`. One cell: one topic in one jurisdiction, merged or not.

| Field | Type | Meaning |
| --- | --- | --- |
| `cell` | cell id | The cell id. |
| `topic` | topic id | The topic. |
| `state` | one of `open`, `blocked`, `L1`, `L2`, `L3` | The one state the board shows: open, blocked, L1, L2 or L3. |
| `scope_known` | boolean | Whether the cell is known to be in scope: always for an ISO 3166-1 entry or an invented jurisdiction; for any other, once its parent's cell answers delegated or an interaction record says the topic is set or varied at that tier. |
| `in_total` | boolean | Whether the cell is in the total: its scope is known and its jurisdiction is not invented. |
| `done` | boolean | Whether the cell is done: at L2 or above, and not partial, disputed or under re-review. |
| `since` | date or null | For a merged cell, the date it reached its level; null otherwise. |
| `flags` | array of flag | A merged cell's flags; empty otherwise. |
| `marks` | array of mark | A merged cell's marks; empty otherwise. |
| `placeholder` | boolean | Whether the merged cell answers every question with a gap. |
| `human_points` | integer | Human blockers in the merged cell's encoding. |
| `claim` | `claim` or null | The claim on an open cell, or null. |
| `blocked_reason` | string or null | Why the cell is blocked, when its state is blocked; null otherwise. |

#### `claim`

A granted claim on an open cell, as the claim workflow recorded it in the ledger.

| Field | Type | Meaning |
| --- | --- | --- |
| `account` | `account` | The account that holds it. |
| `since` | date | When it was granted. |

#### `publisher`

An approved publisher, from the jurisdiction's registry entry.

| Field | Type | Meaning |
| --- | --- | --- |
| `name` | string | The publisher's name. |
| `domains` | array of string | The web domains its pages are on. |
| `official` | boolean | Whether the publisher is official. False for a secondary source. |

#### `name`

A name in one language.

| Field | Type | Meaning |
| --- | --- | --- |
| `language` | language tag | The language, as a BCP 47 tag. |
| `name` | string | The name, in that language's own script. |

#### `population`

A population figure, from the one public source the registry names.

| Field | Type | Meaning |
| --- | --- | --- |
| `count` | integer | The number of people. |
| `source` | string | The source of the figure. |
| `as_of` | date | The date the figure is for. |

#### `correction`

Each entry of `corrections`. A change to a determined answer after merge, with the reason the ledger records for it.

| Field | Type | Meaning |
| --- | --- | --- |
| `cell` | cell id | The cell. |
| `revision` | integer | The revision that made the change. |
| `merged_at` | time | When it was merged. |
| `reason` | string | Why the answer changed. |

### `cell/1`: one cell

One file for each merged cell, with everything its page shows. The rule is rendered from `rule`: each branch's summary beside the quotes in its `basis`. Every quote can be found in the `text` of the snapshot it cites once each run of whitespace, on both sides, is collapsed to one space, as the quote check does; that is how the page highlights the quote in the official text. A restricted source has no `text`, and the page links to the publisher instead.

| Field | Type | Meaning |
| --- | --- | --- |
| `cell` | cell id | The cell id. |
| `jurisdiction` | jurisdiction id | The jurisdiction. |
| `invented` | boolean | Whether the jurisdiction and its law are invented, as ZZ is. |
| `topic` | topic id | The topic. |
| `topic_version` | integer | The version of the topic's definition. |
| `topic_status` | `provisional` or `stable` | Whether the topic's definition may still change. |
| `title` | string | The topic's name, for display. |
| `question` | string | The topic's standard question, in words, from its definition. |
| `folder` | string | The cell's folder in the main repository. |
| `covers` | `in_force` | The dates the encoding speaks for. Outside them every answer is a gap. |
| `languages` | array of language tag | The languages of the texts the cell cites, as BCP 47 tags. |
| `needs` | array of cell id | The cells whose answers this cell takes as facts. |
| `scope_known` | boolean | Whether the cell is known to be in scope, as on the board. |
| `in_total` | boolean | Whether the cell is in the total, as on the board. |
| `trust` | `trust` | The cell's level, flags and marks. |
| `answer_type` | shape | The shape of the topic's answer. |
| `local_type` | shape | The shape of the cell's Local type: what its rule turns on beyond the standard question. |
| `answer` | `answer` | The answer to the standard question on the day the file was generated. |
| `rule` | array of `rule_version` | The rule's dated versions, oldest first. |
| `human_points` | array of `human_point` | Every point the encoding leaves to a person. |
| `cases` | array of `case` | The worked examples. |
| `sources` | array of `source` | Every snapshot the cell cites. |
| `notes` | string or null | NOTES.md, the author's reading notes, as Markdown; null if the file is empty. The site shows them as the author's. |
| `contributors` | array of `contributor` | Every ledger entry for the cell. |
| `revisions` | array of `revision` | Every revision, oldest first. |
| `currencies` | array of `currency` | How to show each currency that a value in this file uses. |

#### `answer`

The cell's answer to the topic's standard question, on one date. It was computed by running the compiled encoding: evaluated, not proved.

| Field | Type | Meaning |
| --- | --- | --- |
| `method` | `"evaluated"` | How the answer was obtained: evaluated. |
| `as_of` | date | The date the question was asked for. |
| `standard_facts` | value | The topic's standard facts: the inputs of its standard question. |
| `local` | value | The standard facts put in this jurisdiction's own terms: a value of local_type. |
| `branch` | string | The branch that fired: a branch name, outside-coverage or conflict. |
| `outcome` | outcome | The answer. Its determined value has the shape answer_type. |

#### `rule_version`

Each entry of `rule`. One dated version of the cell's rule.

| Field | Type | Meaning |
| --- | --- | --- |
| `in_force` | `in_force` | When this version is in force. |
| `general` | `branch` | The general case. |
| `exceptions` | array of `branch` | The named exceptions, in order. |
| `precedence` | array of `precedence` | Which exception prevails where two apply, as the text says. |

#### `branch`

One branch of a rule: its name, when it applies in words, and what it rests on.

| Field | Type | Meaning |
| --- | --- | --- |
| `name` | string | The branch's name, which cases and answers refer to. |
| `summary` | string | A short plain-language summary of when the branch applies, written in the encoding, for display only. |
| `basis` | array of `citation` | The citations the branch rests on. |

#### `precedence`

Which of two exceptions prevails where both apply.

| Field | Type | Meaning |
| --- | --- | --- |
| `prevails` | string | The exception that prevails. |
| `over` | string | The exception it prevails over. |
| `basis` | array of `citation` | The citations that say so. |

#### `human_point`

Each entry of `human_points`. A point the encoding leaves to a person: a human blocker, and the branch it is in.

| Field | Type | Meaning |
| --- | --- | --- |
| `branch` | string | The branch whose outcome holds it. |
| `cite` | `citation` | The clause that leaves it to judgment. |
| `standard` | string | The open standard, in the text's own words. |
| `note` | string | What a person would have to decide. |

#### `case`

Each entry of `cases`. One worked example: a theorem the Lean kernel has checked.

| Field | Type | Meaning |
| --- | --- | --- |
| `theorem` | string | The theorem's full Lean name. |
| `doc` | string | Its doc comment: what the case shows. |
| `statement` | string | Its statement, as Lean prints it. |
| `origin` | one of `author`, `review` | Who wrote it: author, in the cell's Cases.lean, or review, in a folder under reviews/. |
| `review` | string or null | For a review case, the folder under reviews/ it is in; null otherwise. |

#### `source`

Each entry of `sources`. One snapshot the cell cites, as the text mirror holds it at the commit the revision was checked against.

| Field | Type | Meaning |
| --- | --- | --- |
| `jurisdiction` | jurisdiction id | The jurisdiction whose folder in the mirror holds it. |
| `provision` | string | The provision id. |
| `version` | date | The date this wording came into force. |
| `language` | language tag | The language of the text, as a BCP 47 tag. |
| `norm` | string or null | The act or other instrument the provision belongs to, under its publisher's identifier; null where the publisher gives none. |
| `title` | string | The provision's title, as the publisher gives it. |
| `publisher` | string | The publisher's name. |
| `url` | URL | The official page the text was taken from. |
| `retrieved` | date | When the page was fetched. |
| `tier` | source tier | How the text was obtained. |
| `licence` | string | The publisher's terms, as an id from the list of accepted licences. |
| `licence_class` | one of `open`, `restricted` | open: the mirror holds the full text. restricted: the mirror holds only the link and the hash. |
| `verification` | one of `fetched`, `manual` | fetched: the import workflow found the text in the page it fetched. manual: a person copied or typed the text, and it was checked by hand. |
| `authentic` | boolean | Whether this text is legally authoritative. False for a consolidated text that is informative only. |
| `gazette` | URL or null | For a consolidated text, the gazette issue this version came from; null otherwise. |
| `rank` | one of `constitution`, `treaty`, `statute`, `regulation`, `decree`, `notice`, `agreement`, `other` | The rank of the instrument. |
| `status` | one of `in-force`, `repealed`, `not-yet-in-force` | Whether the provision is in force, as the publisher states it. |
| `text_sha256` | SHA-256 | The hash of the snapshot's text. |
| `raw_sha256` | SHA-256 or null | The hash of the page as fetched, which is its key in the evidence store; null where no copy was kept. |
| `archive_url` | URL or null | The public web-archive capture of the page; null while there is none. |
| `text` | string or null | The snapshot's text, for an open source; null for a restricted one. It stays under its publisher's terms. |

#### `contributor`

Each entry of `contributors`. One ledger entry for the cell: an account, a role and the revision it worked on.

| Field | Type | Meaning |
| --- | --- | --- |
| `role` | one of `author`, `reviewer`, `refresher`, `fixer`, `importer`, `transcriber`, `expert`, `second-model` | What the account did: author, reviewer, refresher, fixer, importer, transcriber or expert; second-model for the second model's blind cases on a dual-model cell. |
| `account` | `account` | The account that answers for the work. |
| `revision` | integer | The revision of the cell the entry is for. |
| `agent` | string or null | The agent used, as the account stated it, or null. |
| `model` | string or null | The model used, as the account stated it, or null. |
| `date` | date | When the work was merged. |

#### `revision`

Each entry of `revisions`. One revision of the cell's content, as the ledger records it.

| Field | Type | Meaning |
| --- | --- | --- |
| `revision` | integer | The revision number. |
| `commit` | commit | The commit on main that merged it. |
| `merged_at` | time | When it was merged. |
| `change` | one of `new`, `refresh`, `amendment`, `migration` | What made it: new, refresh, amendment or migration. |
| `level` | level | The highest level the revision reached. |
| `correction` | string or null | Where the revision changed a determined answer, the reason recorded for the correction; null otherwise. |

### `matrix/1`: one topic compared

One file for each version of each topic defined on `main`: every merged cell's answer to the topic's standard question on one date, for the Compare page and for download. Only merged cells have rows. A cell with nothing merged is counted in `coverage` and never appears as a row, so a missing cell cannot be read as "no" or as no rule, and a comparison built on a few cells says so.

| Field | Type | Meaning |
| --- | --- | --- |
| `topic` | topic id | The topic. |
| `topic_version` | integer | The version of the topic's definition. |
| `topic_status` | `provisional` or `stable` | Whether the topic's definition may still change. |
| `title` | string | The topic's name, for display. |
| `question` | string | The topic's standard question, in words, from its definition. |
| `method` | `"evaluated"` | How the answers were obtained: evaluated. |
| `as_of` | date | The date the question was asked for. |
| `standard_facts` | value | The topic's standard facts: the inputs of its standard question. |
| `answer_type` | shape | The shape of the topic's answer. |
| `coverage` | `coverage` | How much of the total the rows cover. |
| `rows` | array of `row` | One per merged cell of this topic version, sorted by jurisdiction id. |
| `currencies` | array of `currency` | How to show each currency that a value in this file uses. |

#### `coverage`

How much of the total the rows cover, so that a comparison built on a few cells says so.

| Field | Type | Meaning |
| --- | --- | --- |
| `covered` | integer | Cells of the topic in the total that have a row here. |
| `done` | integer | Of those, how many are done. |
| `open` | integer | Cells of the topic in the total with nothing merged that are not blocked. |
| `blocked` | integer | Cells of the topic in the total that are blocked. |
| `other_versions` | integer | Cells of the topic in the total merged under another version of the topic. |

#### `row`

Each entry of `rows`. One merged cell's answer to the standard question.

| Field | Type | Meaning |
| --- | --- | --- |
| `cell` | cell id | The cell. |
| `jurisdiction` | jurisdiction id | The jurisdiction. |
| `invented` | boolean | Whether the jurisdiction is invented, as ZZ is. |
| `scope_known` | boolean | Whether the cell is known to be in scope, as on the board. |
| `in_total` | boolean | Whether the cell is in the total, as on the board. |
| `trust` | `trust` | The cell's level, flags and marks. |
| `branch` | string | The branch that fired: a branch name, outside-coverage or conflict. |
| `outcome` | outcome | The answer. Its determined value has the shape answer_type. |

### Choices made in version 1

Where the design left a point open, version 1 settles it as follows. Each can change in a later version, in a pull request that changes the schema, the examples and the site together.

- **Where the files are.** The paths in the table above are part of the contract, because the site finds files by them. Counts that could have gone into a separate coverage file are in `board.json`, so that every count lives in one file.
- **The total.** `left` counts every cell in the total, including the cells below country tier whose scope is known. `country_tier` gives the same count for ISO 3166-1 entries alone, for a headline that leaves the tiers below out.
- **Invented jurisdictions.** Invented jurisdictions, such as `ZZ`, are exported, so that the worked example has its pages, but they are marked `invented` and never counted. A jurisdiction's own `progress` still counts its cells, because its page shows them.
- **Scope.** Each cell says whether its scope is known, so the site can show "scope unknown" without working it out.
- **Claims and disputes come from the ledger.** The board shows claims and dispute counts, and the files are generated from the repository and the ledger alone. The claim workflow and the dispute check therefore record each grant, release, expiry, check and resolution in the ledger.
- **Accounts.** An account is its numeric GitHub id, with the login beside it for display. The login is null once its owner has asked for it to be removed; the id keeps the credit.
- **The dual-model check.** The second model's work is a ledger entry with the role `second-model`, so the site never shows it as a second reading.
- **Values.** Every inductive type with fields, `Outcome` included, is written with a `case` key, so one rule covers them all. Core's `Cite` keeps its jurisdiction in a field named `source`; JSON names it `jurisdiction`, the name every contract uses for it.
- **Money.** Values keep Core's form, the amount in minor units and a currency code. `currencies` says how to show it, from ISO 4217's minor units; the invented `ZZD` has two.
- **Fixed text.** The notice and the licence terms are constants in the schemas, so no file can leave them out.
- **Self-contained schemas.** Each schema holds every definition it uses, so each file can be validated alone. A definition used by several schemas is repeated, and a unit test checks that the copies are the same.
- **Review cases.** Cases from a review are listed like the author's, as theorems, with the folder under `reviews/` that holds them.

### Left out of version 1

- **The leaderboard and contributor pages.** Points are computed from the ledger by a formula that is fixed only before the closed beta. They will have a contract of their own.
- **The live feed** of merges, claims and reviews as they happen.
- **The contributor funnel and cost per cell.** They need pull-request data and agents' time and token counts, which the ledger does not hold.
- **Proved results.** Invariants and named comparisons from `OWL/Queries/` come with the first query.
- **Relations between jurisdictions**, such as "territory of" or "member of". The board never infers a parent from an id.
- **Answers on other dates.** A matrix asks its question for one date, the day of the export.
- **The CSV and Parquet forms** of a data release, which are made from these files.
