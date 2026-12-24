# The export

`lake exe owl-export` runs the compiled cells and writes the files the site is built from: `board.json`, one `cells/<jurisdiction id>/<topic id>.json` for each merged cell, and one `matrix/<topic id>/<version>.json` for each version of each topic, as the export contracts `board/1`, `cell/1` and `matrix/1` in `tools/schemas/README.md` fix them. The answers in them were computed by running the cells in Lean's interpreter, which is evaluation and not proof, so each says `"method": "evaluated"`. A cell's cases are the proved part.

```sh
lake exe owl-export OUT --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA [--points FILE]] [--claims FILE] [--now YYYY-MM-DDTHH:MM:SSZ]
```

- `OUT`: the folder to write into, absent or empty.
- `--texts`: a folder that holds the text mirror at the commit `texts-pin.toml` pins. The export reads the mirror's manifest, the parts and files of entries of each jurisdiction a cell cites, and the snapshot files the cells cite.
- `--repo` and `--commit`: the main repository and the commit of the checkout, which every file records in `built_from`.
- `--ledger` and `--ledger-commit`: a folder that holds the `ledger` branch (`ledger/1`), and its commit.
- `--points`: the points computed from that commit of the ledger (`points/1`), which the board copies into `contributors`. It is refused without the ledger, or when it names another commit of it.
- `--claims`: a file of the granted claims (`claims/1`).
- `--now`: the time the files are generated at. The cells are asked about its date, in UTC. Without it, the clock gives it.

It runs from the package root, and `lake exe` builds Core, the topics and the jurisdictions first. It prints how many cells it wrote, and each cell or file that failed, with the reason. It exits with 0 when every file was written, 1 when a cell or a file failed, and 2 when it was not understood or could not run. A cell that is in the folders and not in the files is always a failure.

The code is in `OWL/Audit/Export/`: what runs in the interpreter in `Values.lean`, the one rule for every type in `Encode.lean`, the inputs in `Inputs.lean`, the topics and cells in `Cells.lean`, the files in `Files.lean`, the run in `Run.lean`, and the program in `Main.lean`. `CellsMain.lean` is a second program, which runs given cells alone ([below](#the-export-of-given-cells)).

## Where it runs

The publish stage runs it after each merge, with `jobs.py data` ([docs/ci.md](ci.md#the-publish-stage)):

1. It fetches the text mirror's pinned commit into its cache and checks the manifest, each part and each file of entries against the pin, as `owl setup` does, then writes the commit's files to a folder with `git archive`. Git fetched the commit by its hash, so the snapshot files in it are the pinned ones too.
2. When the repository has a `ledger` branch, it fetches the branch's commit and writes its files to a folder, and computes the points from them with the formula of `tools/points.toml` (`owllib.points`, [docs/points.md](points.md)) into a file. Without one, it passes no ledger and no points.
3. It runs the export in the build image with no network. The checkout is the working folder, so the build can write `.lake`; the mirror, the ledger and the points are read-only, and `OUT` is the only other folder it can write.
4. It checks every file the export wrote against its contract with `owllib.exported`, and the upload job checks them again.

The check stage's `build` job runs the same command after the build and the re-check, with the code of the commit it checks ([docs/ci.md](ci.md#the-check-stage)): in the merge queue, and on a pull request whose build is of the whole package, where it is the pull request's own code. The daily check of `main` runs it in the same way ([docs/ci.md](ci.md#the-daily-check-of-main)). On any other pull request, it runs the export of given cells instead, on the cells the plan marks ([below](#the-export-of-given-cells)). So a cell whose files a contract does not allow fails before it merges, and does not stop the publish stage on `main`.

To run it the same way on your machine, without the image: `GITHUB_REPOSITORY=lefttocodify/open-world-laws python3 tools/ci/jobs.py data --out OUT --inputs INPUTS --cache ~/.cache/open-world-laws`, with `OUT` and `INPUTS` empty.

## The export of given cells

A pull request's build compiles only what its change can affect ([docs/ci.md](ci.md#what-a-pull-requests-build-compiles)), so `owl-export`, whose `lake exe` builds every jurisdiction first, cannot run after it without building the whole package. `owl-export-cells` runs the cells the build compiled whole, the cells the plan marks, and writes their files alone:

```sh
lake exe owl-export-cells OUT --cells FILE --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA] [--now YYYY-MM-DDTHH:MM:SSZ]
```

- `--cells`: a file that lists the folders of the cells to run, one a line, such as `OWL/World/ZZ/Cells/LaborMinimumWage`, as the plan's `cells.txt` gives them. A line that is not the folder of a cell of the package stops the program before it runs anything.
- The other options are those of `owl-export`. It takes no `--claims` and no `--points`, which feed only the board.

Its needs in the lakefile are Core and the topics, so `lake exe` builds those and nothing of the jurisdictions: each cell listed must have been built whole before, its `Local`, `Encoding`, `Cases` and every review's `Cases`, and a module of one with no compiled file fails the run. It loads Core, the topics and the modules of the cells listed, after it reads each of them as `owl-export` does ([What it runs](#what-it-runs)), runs each cell, and writes each cell's file under `cell/1`. It writes no board and no matrix, which count every cell: only the publish stage, which runs them all, writes those. It exits with 0 when it wrote the file of every cell listed, 1 when a cell or a file failed, and 2 when it was not understood or could not run.

A cell's file can then differ from the one the publish stage writes in two ways, each of which the contract allows as an unknown:

- **A need on a cell it did not run** reads as missing, as a need on a cell that is not merged does: the answer holds the fact blocker `cell:<id>` where the publish stage fills the answer in.
- **A scope that only another cell or an interaction record makes known** reads as unknown, and the cell is then outside the total: it reads the delegations of the cells it runs, and loads no interaction record. The scope of a cell of an ISO 3166-1 entry is always known ([Choices](#choices)).

`jobs.py data --plan` checks the files against `cell/1` alone, and fails on any other file. The log and the run summary name the cells it ran, or say that the plan marked none and it ran nothing, and name each file that reads a need as missing, or a scope as unknown, for want of a cell it did not run.

## What it runs

The export runs `main`'s code on `main`'s compiled cells, built in the same container. Before it loads anything with its extensions, it reads every module it will load as the compiled-code audit does ([docs/ci.md](ci.md#the-re-check-of-the-compiled-files), step 4), with no extension loaded, and runs nothing when one holds an initialiser, `implemented_by`, `extern`, an unsafe or opaque declaration, or any other form that gives a declaration compiled code other than its checked definition. This matters here because Lean 4.36 switches initialisers on to load a module with its extensions, which the export must do to run the cells. So loading the cells runs no initialiser of theirs, and running them computes the definitions the kernel checked: the lint refuses each of those forms before the build, the re-check after it, and the export once more before it runs anything. Running a merged cell, which the verdict passed, in the container with no network and no credential, could at worst make the export write wrong files, which the contract checks then read as data.

## Topics and cells, found at run time

Nothing committed lists the topics or the cells. The export finds them as the axiom audit finds modules:

- a topic version is a constant of type `OWL.Topic` in a module under `OWL.Topics`;
- a cell is a folder `Cells/<Topic>/` under `OWL/World/` that holds an `Encoding.lean`, and its `cell` in the namespace the folder gives;
- a jurisdiction's interaction records are the `interactions` of its `Interactions.lean`.

It loads the compiled modules of Core, the topics and the jurisdictions with their environment extensions, which runs their start-up code, so that the interpreter can run what they define. So a pull request that adds a cell changes only its folder.

The registry of cells that queries are to import, generated from the folders, is not needed by the export, and this change does not generate it: a query still imports the cells it composes, as `OWL/Queries/ZZ/MinimumWage.lean` does. Generating it would put every cell in one module that each query imports, so a change to any cell would rebuild every query.

## One rule for every type

Answers, facts and the cells' own `Local` types are Lean values of types the export has never seen, so it writes each by one rule, the one `tools/schemas/README.md` gives. For each type it meets, it generates the function that writes its values:

- a structure is an object with one key for each field, in snake_case;
- an inductive type whose constructors have no fields is the constructor's name in kebab-case;
- any other inductive type is an object whose `case` names the constructor in kebab-case, with its fields beside it;
- Lean's `Bool`, `Nat`, `Int`, `String`, `Char`, lists, arrays and options, and Core's `Date`, `Cite` and `Narrowed`, have functions of their own in `Values.lean`, since the contract writes them in a form of their own.

Proofs and instances are left out. A function, a type, an indexed family, or a field whose type depends on another field cannot be written, and the cell that holds one fails with a message that names the type. The generated functions are unsafe definitions added to the loaded environment, compiled, and run in the interpreter, so a type that holds itself, as a tree does, gets a function that calls itself. They are never written to a file, and nothing under `OWL/` outside the audit can import them.

Shapes follow the same rule, with the doc comments of the fields and constructors as descriptions. A shape cannot describe a type that holds itself, and the export refuses one.

## Running a cell

Each cell is placed as `OWL.Placed` places it: each answer it needs is the answer of the cell the need names, itself placed in the same way, on each date; where no such cell is merged, or it implements another version of the topic, the answer is the fact blocker `cell:<id>`, as `Need.missing` gives it. Needs that form a cycle fail. Then, on the export's date:

- **The answer** is what `Cell.fire` gives for the topic's standard facts, put in the cell's terms by its `fromStandard` with the needs filled.
- **The rule** is every dated version, with its branches, exceptions and precedence.
- **The points left to a person** are the human blockers in what each branch of each version says for the standard facts, on the day the version is read: the export's date when the version is in force then, and its first day otherwise. Each is listed once, with its branch.
- **Partial** means the answer, or what a branch of the version in force says, holds a gap or a missing fact (`isPartial`). **A placeholder** is a cell whose every branch of the version in force says nothing but gaps.
- **Settles** means that some branch of some version, read as the points left to a person are, settles an answer (`settlesOutcome`): it says determined, not-applicable, no-rule or delegated, and a determined value settles when some part of it does. A value that holds no outcome settles, and so do an empty list and a missing option; one that holds outcomes settles when one of them does, such as one field of a structure, or the headline or the effective answer of a narrowed answer. So a determined answer whose every part is undetermined does not settle. The trusted stage records it with each revision in the ledger, where the points read it: work on a revision that settles no answer is not paid until a later revision does.
- **Delegated to** is each jurisdiction in the registry that a delegated answer reaches, as `Target.reaches` reads it.
- **The citations** are every citation written with string literals in the cell's `Local.lean` and `Encoding.lean`, and every citation in what running it gave. Each is a source of the cell file, read from the mirror.
- **The cases** are the theorems of the cell's `Cases.lean`, then those of each folder under `reviews/`, in the order of their numbers, each in the order its file declares them. A statement is printed as Lean prints it, in the cell's namespace with `OWL` and the topic's namespace open, on one line.
- **The reviews** are the folders under `reviews/`, one entry each, in the order of their numbers: the number the folder is named after and the `kind` its `review.toml` gives, `cross-read` or `dual-model`. A folder not named by a whole number above zero, written without leading zeros, or whose kind is neither, fails the cell. The export reads nothing else in a review's folder: the level stays the ledger's, and a dual-model reading gives none. The ledger's entry for a review names the review's number in `review`, which the export copies into `contributors` with the rest of the entry, so a reader can tell which review each entry credits, and so which one raised a revision.

## What the inputs give, and what is unknown

| What | From | When the input is absent |
| --- | --- | --- |
| Level, revision, mirror commit, last check, review date, revisions, credit, corrections, disputes | The ledger | Null, or empty for a list. The board's state is `merged`, counted in `unrecorded`; `today.landed` is null. |
| Claims | The claims file | `totals.claimed` and every claim are null. |
| Each account's points, firsts and models | The points, computed from the ledger | `contributors` is null. |
| Names, aliases, Wikidata item, publishers, blocks, population, source guide | The registry, under `OWL/World/` | Always read. |
| Minor units of currencies | `tools/currencies.toml` | Always read. A currency it does not list fails the cell. |
| Sources, including title, publisher, links, licence, tier, status, hashes, text, first publication and requester | The mirror | Always read. A cited snapshot the mirror does not hold fails the cell. |

The ledger branch does not exist yet, and nothing writes a claims file yet, so the files the publish stage writes say that both, and the points, are unknown. A cell the trusted stage has not recorded yet, as just after its merge, is `merged` in the same way while the ledger exists.

## Choices

Each is a choice the contract left open, made here; a later version can change it.

- **Invented jurisdictions** are `ZZ` and every jurisdiction whose id continues `ZZ` with `/` or `-`. The registry has no field for it.
- **The kind of an id**: `EU` or `INT-…` is supranational; an id with `/` is local; one with `-` is ISO 3166-2; any other is ISO 3166-1.
- **Scope** is known for every cell of an ISO 3166-1 entry, `ZZ` among them; for any other, when a merged cell's delegated answer reaches its jurisdiction, or an interaction record in force reaches it or names it as the higher tier for the topic. Harbour City's scope is known for the three topics Zedland's records name.
- **Merged cells.** A jurisdiction's `merged_cells` counts its cells merged at any level or with none recorded yet, over the same cells as its `progress`, those whose scope is known, since the two sit side by side on its page. An invented jurisdiction's count therefore holds its own cells, as its page lists them, and a merged cell whose scope is not known yet is in neither count: Harbour City has four merged cells and a count of 3, since the scope of its ombudsman cell is not known yet. In `totals`, `merged_cells` and `jurisdictions.with_merged_cells` count cells in the total, so they leave invented jurisdictions out, as every other total does.
- **Topic status.** No record says yet that a topic is stable, so every topic is provisional, with a cap of 30 for a launch topic and 12 for a later one (`GOVERNANCE.md`). The launch topics are the 43 defined on Core 0.9, listed in `Files.lean`.
- **The board's topics** are one per topic, at its newest version; the matrices are one per version.
- **Stewards**: no list of stewards is committed yet, so every jurisdiction's is empty.
- **Flags**, in the order of the flag list: `partial` as above; `stale` when the ledger's review date is before the export's date; `restricted-source` when a cited snapshot is under a restricted licence; `disputed` while the ledger records an open dispute of the cell; `checklist-behind` when a newer version of the topic is defined. No record of re-reviews exists yet, so no cell is `under-re-review`. A cell that is disputed is not done.
- **Marks**: `provisional` on every cell, since every topic is; `dual-model` when the ledger credits a `second-model` entry on the revision the cell stands at, and the entry was not withdrawn.
- **The date a level was reached**: for `L1`, the day the revision the cell stands at merged; for `L2`, the day of the first review the ledger credits on that revision that was not withdrawn and raises it: a cross-read not by one of its writers, or a dual-model reading whose entry says that it raises it (`raises`); for `L3`, the day of the first such expert review. It is the day the revision merged when the ledger credits none.
- **What a level rests on** (`rests_on`, in `trust` and on the board): `expert` at `L3`; at `L2`, `cross-read` where a cross-read that stands and is not by one of the revision's writers raised it, and otherwise `dual-model`, for a dual-model reading that raised it; null at `L1` and while the ledger holds no entry for the cell. A cell that a dual-model reading raised first and a cross-read read later rests on the cross-read, and keeps the day the reading raised it.
- **Fresh** means the ledger holds the cell and its review date is not before the export's date, or the topic sets none. **The review backlog's median wait** is in whole days since the date the level was reached, the mean of the two middle values for an even count, rounded down.
- **Corrections** are the revisions the ledger records with a reason. No data release exists yet, so `last_release` is null and `since_release` counts every correction in the total. No audit sample exists yet, so `audit` is null. `disputes` counts the open disputes the ledger records of cells in the total, and the median of the whole days from the check of each decided one to its decision, rounded down as the backlog's is.
- **Languages** are those the cell's `cell.toml` declares. **Notes** are null when `NOTES.md` holds only white space.
- **Currencies** are those of every amount of money, an object with exactly the keys `minor` and `currency`, in a cell's answer, or in a matrix's standard facts and rows.
- **The files** are JSON with two-space indentation and each object's keys in sorted order, so two runs on the same inputs and the same `--now` write the same bytes.

## Changes to the contracts

The export contracts stay at version 1 until the first release. To fit what the merged Core and the cells hold, this change made these changes, with the examples and tests:

- **Before the ledger.** `built_from.ledger_commit` may be null; `trust`'s `level`, `revision`, `texts_commit` and `last_checked` may be null while the ledger holds no entry for a cell; a cell's `contributors` and `revisions` may be empty; the board has the state `merged` and the count `unrecorded` in `level_counts`; `today.landed` may be null.
- **A cell that cites nothing.** Zedland's ombudsman cell rests on searches alone, so `sources` may be empty and `trust.source_tier` may be null.
- **Claims.** A new contract, `claims/1`, for the claims the export reads; `totals.claimed` may be null when it read none.
- **Periods.** Core's `Period` has a constructor with a field, `workingDay`, so by the one rule a rate's `per` and a duration's `unit` are written `{"case": "hour"}`. The README and the examples wrote `"hour"`.
- **Scope.** The description of `scope_known` said it was always known for an invented jurisdiction; the example and the README's own account of the total treat Harbour City by the rules, and so does the export.
- **Review cases.** A review's folder is named by the number of the issue that assigned it, its cases are in the cell's namespace, and they do not by themselves mean a second reading.

Within version 1, `board/1` then gained three keys, which a board written before them does not have, since a contract's version gains only optional keys ([docs/ci.md](ci.md#what-a-pull-request-cannot-do)): `totals.merged_cells`, `totals.jurisdictions.with_merged_cells` and each jurisdiction's `merged_cells`. They count cells merged at any level or with none recorded yet, so that the site can tell a jurisdiction with merged cells but none done from one with nothing merged. The export writes all three in every board.

Within version 1, `trust` in `cell/1` and `matrix/1` then gained `settles`, which the trusted stage records with each revision in the ledger. A file written before it does not have it. With it, `ledger/1` was amended in place, before any ledger file existed: each revision records the snapshots it cites and `settles`, each entry can be withdrawn after a revert, each credit names its merge commit, and the file records the disputes a person checked and the firsts the cell reached. `cell/1` repeats the ledger's `revision`, `contributor`, `cited` and `withdrawal`, which its `revisions` and `contributors` copy, so they gained the same keys; every cell file written before then has both lists empty.

Within version 1, `board/1` then gained `contributors`: each account's points, firsts and models, as the new contract `points/1` gives them, computed from the ledger with the formula of `tools/points.toml` (`points-formula/1`). A board written before it does not have it, and the export writes it in every board, null where it read no ledger.

Within version 1, a source's `title` in `cell/1` may then be null too, as `norm`, `gazette`, `raw_sha256` and `capture_url` already may. The export copies it from the mirror's entry for the snapshot, whose contract gives a provision's heading as the publisher gives it and null where it has none, and the articles of Spain's Constitution have none. `cell/1` had required a string, so the first Spanish cells to merge made the data job fail on `main`. A file written before the change is still valid, and a reader of `cell/1` must allow for a source with no title.

A period then gained a case, from Core 0.11: a day as the text counts it, `Period.unqualifiedDay`, written `{"case": "unqualified-day"}` by the one rule, as `working-day` is, in a duration's `unit`, and so in a time rate's `amount`. It is never a rate's or a time rate's `per`, which the lint refuses, since a rate per day counts no days. It adds no key. A cell uses it where neither the text nor a provision the cell cites says whether the days a duration counts are calendar days or working days ([docs/core.md](core.md#decisions-made-in-core-v0)). A shape that lists a period's cases, such as that of a time rate's `per`, lists it too, since Core's type allows it there, though no cell writes it there.

Within version 1, a source in `cell/1` then gained an optional key, `first_published`, given only as true, as the text mirror's contract `texts-snapshot-entry/4` gives it: for a wording that the mirror took from its official gazette's first publication, not from a consolidated text. It is the one the gazette printed, or a corrected wording: that one with the replacements its correction of errors prints, from the day the correction was published. The export copies it from the mirror's entry for the snapshot, and writes nothing for any other source, so a file written before it is still valid. Such a wording shows only that, from its version's day until the provision's next version in the mirror, the publisher's record of the norm lists no later change that names the provision; a change by a norm that does not name it is not shown. So the site shows either as "from the gazette's first publication, with any correction of errors; the publisher's record lists no later change naming the provision", in these words, and never as the wording in force on a day.

Within version 1, `cell/1` then gained `reviews`: each folder under the cell's `reviews/` on `main`, by number, with the kind of reading its `review.toml` gives, and an empty list when it has none. It lets the site say whether a cell has been reviewed, and how, before the ledger exists: a review's cases alone do not say what kind of reading it was. Unlike the board's counts, `trust.settles` and a source's `first_published`, it is required: no file had been published, so the contract was amended in place, and a cell file written before it is not valid under it. `matrix/1` and `board/1` did not change: a level still comes from the ledger alone.

Within version 1, a source in `cell/1` gained an optional `requested_by` account. When the mirror's `texts-snapshot-entry/5` gives `requested_by_id`, the export copies it to `account_id` and copies the login at the time of the request to `login`. The export runs offline and omits the account for project imports and older snapshots with only a login. The [credit job](ci.md#the-ledger) can look up those older logins.

Within version 1, a contributor in `cell/1` then gained an optional key, `review`, as each entry of `ledger/1` did, which `cell/1` copies: on the entry of a cross-read, an expert's review or a dual-model reading, the number of the review's folder under the cell's `reviews/`. It joins an entry of `contributors` to the review of that number in `reviews`, so that a reader can tell which merged review the ledger credits on which revision, and whether it raised it; until then, a cell with two dual-model readings, such as Spain's dissolution cell, gave no way to tell them apart. The trusted stage records it with each review, and gave it once to each entry recorded before it where `main`'s history gives the folder for certain ([docs/ci.md](ci.md#the-ledger)); an entry it could not give one to has none. The export copies each entry as the ledger holds it, so it writes the key only where the entry has it, and the board and the matrices do not change. A file written before the key is still valid.

## How long it takes

On a laptop, after the build: 2.5 to 2.8 seconds for the 47 cells of Zedland and Harbour City, 43 topic versions and the board. Reading the compiled code first, as the compiled-code audit does, is about 0.3 seconds of it, and so is loading the compiled package to run it.
