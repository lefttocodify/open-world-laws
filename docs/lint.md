# The lint

`lake exe owl-audit lint` reads every Lean file under `OWL/` as text and checks it against the rules of what the file is: a cell's file, a jurisdiction's `Interactions.lean`, a file of Core or of a topic, or a query. It parses the files with Lean's own parser and never elaborates, compiles or runs them. Everything it allows is listed in a table, and anything a table does not list is rejected, with the file, the line, the column and the rule broken.

It also writes what it read in each cell, as a report under the contract `lint-report/1` (`tools/schemas/README.md`): the header, every citation, amount, date, branch, exception, precedence entry, outcome, version and case, each with where it is written, and where each exception's condition is written. The checks that need any of that read the report, so the lint is the one program that reads Lean syntax.

```sh
lake exe owl-audit lint [--root DIR] [--report FILE] [--library DIR] [--names DIR]
```

- `--root`: the checkout to read, `.` by default.
- `--report`: where to write the report. Without it, none is written.
- `--library`: the build whose syntax every file is parsed with. By default, the build the program belongs to: `lib/lean` beside the program's `bin`.
- `--names`: the build whose Core and topics the names, topics and imports of cells are resolved against. By default, the same as `--library`.

It prints each problem as `file:line:column: [rule] message`, then a count. It exits with 0 when it finds nothing, 1 when it finds a problem, and 2 when it could not run, so a lint that could not run is never taken for one that ran.

The code is in `OWL/Audit/Lint/`: the tables in `Tables.lean`, the rules in `Check.lean`, the names in `Names.lean`, the files in `Tree.lean`, the report in `Facts.lean` and `Report.lean`.

## Where it runs

It runs wherever the axiom audit runs, and before any build of the files it reads.

- **`owl check`** runs it as the check `lint`. It writes the files under `OWL/` of the commit it checks to a new folder, so files that are not committed are not read, and runs the lint of the repository it runs from over them. `owl check --lint-report FILE` reads a report instead.
- **The check stage** (`ci.yml`): the `build` job runs it in the build image with no network before `lake build --wfail`, and keeps the report for the `check` job, which runs `owl check` with it. These jobs run the pull request's own lint, built with its own Core and topics; like everything in the check stage, their result is advice.
- **Each commit on its own** (`tools/ci/checks.py replay`): before the build of each commit that has the lint. A commit the lint rejects is not built.
- **The verdict** (`verdict.yml`, job `lean`): `main`'s lint, as the next section describes. The `verdict` job reads its report.
- **The daily check** (`daily.yml`): over every Lean file of `main`, before it builds them ([docs/ci.md](ci.md#the-daily-check-of-main)).

## Syntax comes from `main`

Lean parses a file with the syntax of the modules it imports, and loading a module runs its start-up code. So the lint loads syntax only from a build of `main`, and the program that loads it comes from that build too:

1. The `lean` job checks out `main` and builds `owl-audit` there, with Core and the topics, before it fetches anything of the pull request.
2. It writes `main`'s files with the pull request's changes under `OWL/` to a new folder (`jobs.py stage`).
3. It runs that program over the folder, with no network, the folder and `main`'s checkout mounted read-only (`jobs.py lint`). The program loads Lean's library from the toolchain and Core and the topics from `main`'s build, and reads the pull request's files only as text.
4. It keeps the report, then builds the folder, and the job stops at the first step that fails, so a file the lint rejected is never compiled.

### A pull request that changes Core or a topic

Its files of Core and the topics are held to the library rules below. They allow no command, attribute or modifier that adds syntax or runs code while the package builds, so the pull request's syntax is `main`'s, and `main`'s build parses every file of it as Lean will.

Its cells may use names that its Core or topics add, such as a new version of a topic. `main`'s build does not know them, so when the pull request changes a file of Core or of a topic:

- the lint runs first as above, and if it rejects any file of Core or of the topics, the job stops and nothing is built;
- otherwise the job builds the pull request's Core and topics alone, with `main`'s lakefile and toolchain, with no network;
- the lint reads everything again with `--names` naming that build: names, topics and the modules a cell may import come from it, and syntax still from `main`'s build.

Loading that build runs no code of the pull request's, since the library rules keep start-up code out of Core and the topics. What is left is the trust any program puts in a compiled file it loads; [Open](#open) says so.

Such a pull request is a maintenance pull request, which a person merges.

## The files it reads

The lint reads the tree under `OWL/`, except `OWL/Audit/`, which is the lint itself and always comes from `main`. It gives each file a role, or rejects it with the rule `file`. It never follows a link, and rejects one.

| Where | File | Role | Read as |
| --- | --- | --- | --- |
| `OWL/` | `Core.lean` | `library` | Lean, library rules |
| `OWL/Core/`, `OWL/Topics/` | any `.lean` | `library` | Lean, library rules |
| `OWL/Queries/` | any `.lean` | `query` | Lean, library rules |
| a jurisdiction's folder under `OWL/World/` | `jurisdiction.toml` | `registry` | not parsed |
| | `SOURCES.md` | `sources` | not parsed |
| | `Interactions.lean` | `interactions` | Lean, cell rules |
| a cell's folder, `<jurisdiction>/Cells/<Topic>/` | `cell.toml` | `cell-toml` | TOML, against the header |
| | `NOTES.md` | `notes` | not parsed |
| | `Local.lean` | `local` | Lean, cell rules |
| | `Encoding.lean` | `encoding` | Lean, cell rules |
| | `Cases.lean` | `cases` | Lean, cell rules |
| a folder under the cell's `reviews/` | `review.toml` | `review-toml` | not parsed |
| | `Cases.lean` | `review-cases` | Lean, cell rules |
| | `NOTES.md` | `review-notes` | not parsed |

A cell's folder must hold all five of its files. Any other file under `OWL/World/`, or anywhere else under `OWL/`, is rejected: the lint does not know it. A new kind of file needs a line in `Tree.lean`, and a sentence here.

The lint accepts the three files above in each folder under a cell's `reviews/`. It reads a review's `Cases.lean` as one more file of cases, in the cell's namespace, which may import the cell's `Local` and `Encoding`, and it does not parse `review.toml`.

**Bidirectional controls** (rule `bidi`). The lint also reads every file under `OWL/World/` as bytes, whatever its role: a jurisdiction's three files, a cell's five and a review's three, Lean, TOML and Markdown alike. None may hold a bidirectional embedding, override or isolate, U+202A to U+202E or U+2066 to U+2069, in a comment, a string or anywhere else. Such a control changes the order in which the text around it is shown, not what it holds, so a comment can show its words in another order than the one Lean reads, and a quote can look like a law's text while it holds other characters. The marks U+200E and U+200F, and the joiners U+200C and U+200D, are allowed, since text in Arabic, Hebrew and Persian needs them. A file that is not UTF-8 text is read for the same bytes. If the text of a law ever holds one of the refused controls in a quote, the mirror's normal form is where that is settled, not an exception here. `OWL/Audit/Lint/Controls.lean` holds the rule.

## The rules for a cell

A cell's `Local.lean`, `Encoding.lean` and `Cases.lean`, the `Cases.lean` of its reviews, and a jurisdiction's `Interactions.lean` are held to these rules.

**Imports** (rule `import`). Plain `import` lines only: no `module`, `prelude`, `public`, `meta` or `all`. `Local.lean` imports `OWL.Core` and topics; `Encoding.lean` also its own `Local`, which it must import; `Cases.lean` and a review's also its own `Local` and `Encoding`, and must import `Encoding`. `Interactions.lean` imports `OWL.Core` and topics. A topic is any module under `OWL.Topics` of the build the names come from. No cell imports `Lean`, another cell, a query or the audit.

**Commands** (rules `command` and `namespace`). One `namespace`, the one the folder gives, such as `OWL.World.ZZ.Cells.LaborMinimumWage` (and `OWL.World.ZZ` for `Interactions.lean`), with every declaration inside it and nothing after its `end`. `open A B` of `OWL` and of namespaces under `OWL.Topics` that exist, without `hiding`, `renaming`, `scoped` or `( )`. Module and doc comments. Nothing else: `#eval`, `#print`, `macro`, `macro_rules`, `notation`, `infix`, `syntax`, `elab`, `initialize`, `run_cmd`, `set_option`, `open … in`, `section`, `variable`, `attribute`, `export`, `mutual`, `instance`, `axiom`, `opaque`, `example` and `class` are all rejected, as is any command not named here.

**Declarations** (rules `command`, `declaration`, `modifier`, `deriving`). `Local.lean` declares the cell's types, with `structure` and `inductive`, and must declare `Local`. `Encoding.lean` declares values with `def` and `abbrev`, and must declare `cell`. Cases files add `theorem`. `Interactions.lean` declares values and must declare `interactions`. No declaration takes a modifier, only a doc comment: no attribute, `private`, `protected`, `noncomputable`, `unsafe`, `partial`, `nonrec`, `meta` or `public`. An attribute such as `implemented_by`, `extern` or `csimp`, and an `unsafe` or `partial` declaration, would give a declaration compiled code other than its checked definition, which the data export would run; after the build, the compiled-code audit rejects each of them again ([`docs/ci.md`](ci.md#the-re-check-of-the-compiled-files), step 4), so two things stop each. No definition takes parameters, universe parameters, `where`, `termination_by` or `decreasing_by`; a function is written `fun x _ => …`. A structure keeps Lean's constructor and extends nothing, and its fields are written `name : Type`, with no default. An inductive type's constructors take explicit arguments, `(name : Type)`. Types derive only `DecidableEq` and `Repr`, and a definition derives nothing. A type that holds itself inside another type derives nothing: a constructor's argument or a field names the type other than as its whole type, as `(below : List Office)` or `next : Option Deputy` does. Lean 4.36 cannot derive `DecidableEq` for such a type, and derives `Repr` for it with a `partial def`, which the compiled-code audit rejects after the build, so the lint rejects a `deriving` clause on it and says why, as the probe [`barrier/nested-repr`](../probes/barrier/nested-repr.toml) shows. A constructor that takes the type itself, as `(earlier : Terms)` does, is plain recursion, and such a type derives as written.

**Names** (rules `name` and `shadow`). A cell declares names of one plain word, which shadow no name it could already see, and declares each once. Every name it uses is its own, a variable bound by a `fun` around it, Core's or a topic's (under `OWL`), or one of Lean's in the table `leanNames`: `Bool`, `true`, `false`, `Nat`, `Int`, `String`, `List`, `Option`, `some` and `none`. A name must resolve to exactly one of those, as Lean would resolve it; `_root_` is rejected. A cell does not use `Listed`, which is for topics, nor a structure's constructor (`.mk` or `Foo.mk`): it writes `{ field := value, … }`.

**Field words** (rules `name` and `shadow`). The words after the first in a name such as `cell.answer`, the field of a projection such as `(e).isDetermined` or `(·.value?)`, and the word of a leading-dot name such as `.hour`, in a term or in an arm, are where Lean picks a declaration by the type of a value, which the lint does not know. Each such word must be the last word of a name that Core or a topic declares, or of a field or constructor of one of the cell's own types, or a numeral such as the `2` of `.2`. The words of Core and the topics are read from the build the names come from (`declaredWords` in `Names.lean`): the last word of every constructor, structure field and documented declaration under `OWL`, leaving out what Lean makes itself for each type, such as `ctorIdx`, `rec`, `noConfusion`, instances and theorems. A cell's own field or constructor may not take a word that Lean's library uses for its own types, such as `length` of `List.length`, unless Core or a topic declares it too, so a cell cannot open a word of its own choosing.

**Terms** (rule `term`). A term is built from the syntax kinds in `termKinds`: application, parentheses, tuples, type ascriptions, structure instances, lists, holes, the `·` of a section, arrows, `if then else`, comparisons, `&&`, `||`, `!`, `¬`, `∧`, `∨`, `+`, `-` and `*`. Every other form is rejected, among them `match`, `let`, `have`, `show`, `do`, `⟨…⟩`, `@`, named arguments, `sorry`, `..` and `with`. A structure instance names every field it gives, `field := value`, and may leave a field out only to take its default, which is how a proof field such as a date's `ok` or a money's `positive` is left to Core.

**Arms** (rule `wildcard`). A definition by cases names one constructor in each arm, as `| .apprentice => …`. An arm `| _ => …`, or one whose pattern is a variable, answers for every kind it does not name, including kinds a later version of the topic adds, so it is rejected everywhere in a cell, not only in a checklist.

**Proofs** (rules `proof` and `tactic`). A case is proved by `by and_intros <;> rfl`, or, where its statement has a part that `rfl` cannot prove, by `by decide` or `by decide +kernel`, and nothing else; each is one step, on the line of `by` or below it. The lint judges the statement by its shape. It takes it apart at each `∧`, through parentheses, and lets `decide` stand where some part is a negation `¬`, `≠`, a disjunction `∨`, an implication `→` or an order, `<`, `≤`, `>` or `≥` (`notByRfl` in `Tables.lean`). It refuses `decide` for any other statement: an equality, whatever its two sides hold, equalities joined by `∧`, and a value that Lean reads as "it is true", such as `isPartial x`. The rule holds for a cell's cases and a review's, in every jurisdiction, with no exception. A name that stands for a statement, declared with `def` or `abbrev`, is not looked into, so a negation is written out in the case.

All three prove the same statement, checked by the kernel, with no new axiom. The first is asked for because the kernel checks it by meeting the same constants on both sides, while under `decide` it compares long texts in about the square of their length, again in each case: Spain's dual citizenship took 122 s and 8.3 GB under `decide +kernel`, and 0.6 s and 0.44 GB under `and_intros <;> rfl`. No quote, note or gap text is ever shortened for it: [cells.md](cells.md#how-a-case-is-proved) says what to do about a case that still stops or a file that is still heavy. `lakefile.toml` sets how deep Lean may recurse in the World library (`maxRecDepth`), with the reason, since the lint lets no cell raise it.

**Literals** (rules `literal`, `basis`, `header`). The forms in the table `forms` are written out field by field, their text and number fields as literals and their periods written out, so the report can read them without running anything:

| Form | Core's | Fields; literals in **bold** |
| --- | --- | --- |
| `cite` | `Cite` | **source**, **provision**, **version**, **language**, **quote** |
| `date` | `Date` | **year**, **month**, **day**: a day of the calendar, in a year from 1 to 9999 |
| `in-force` | `InForce` | start, optional stop: dates written out or named |
| `money` | `Money` | **minor**, **currency** |
| `rate` | `Rate`, `TimeRate` | amount, per *(a period, never `.unqualifiedDay`)* |
| `ratio` | `Ratio` | **num**, **den** |
| `duration` | `Duration` | **count**, unit *(a period)* |
| `age` | `Age` | **years**, optional **months** |
| `rounding` | `Rounding` | **step**, mode |
| `band` | `Band` | above, rate |
| `schedule` | `Schedule` | bands, marginal |
| `route` | `Route` | seats, appointment |
| `vote-threshold` | `VoteThreshold` | share, base, bound |
| `branch` | `Branch` | **name**, **summary**, basis, outcome, optional searched |
| `exception` | `Exception` | **name**, **summary**, basis, outcome, applies, optional searched |
| `precedence` | `Precedence` | **prevails**, **over**, basis |
| `rule` | `Rule` | inForce, general, optional exceptions and precedence |
| `cell` | `Cell` | **jurisdiction**, covers, Local, fromStandard, versions, optional needs |
| `need` | `Need` | **jurisdiction**, topic, optional facts |
| `interaction` | `Interaction` | **topic**, **upper**, **lower**, mode, basis, inForce |
| `narrowed` | `Narrowed` | headline, conditions, effective |

A period is a constructor of Core's `Period` written out where it is used, with a numeral for each field it takes: `.year`, `Period.week` or `.workingDay 6`, and not a definition of the cell's own or a variable. The lint reads the constructors and their fields from Core's build, so a period Core adds needs no change here; the report writes a period as `{"case", "per_week"}`, and one with a field other than `perWeek` is rejected until the contract can say it. A rate's or a time rate's `per` is never `.unqualifiedDay`, a day as the text counts it, which a duration alone counts in: a rate per day counts no days, so it is per `.day`, whichever day it is ([core.md](core.md#decisions-made-in-core-v0)). The target of a delegated answer is written out the same way: `.tier` with a string literal, `.tier "ZZ/harbour"`; `.body` with an actor written out, a constructor of Core's `Actor` with a string literal for each field, `.body .legislature` or `.body (.other "Agricultural Wages Board")`; or `.below`. A body by its name alone, `.body "Agricultural Wages Board"`, as Core 0.9 took it, is rejected: Core 0.10's `Target.body` takes an `Actor`. A target named through a definition of the cell's own, a variable, or an actor that is not written out, such as `.body board`, is rejected. Structures with no literal field of their own, such as `Tenure`, `Appointment`, `Cohorts` and `Cohort`, need no form: the dates and ages inside a schedule by date of birth are forms of their own.

A basis lists citations, each written out or named by a definition of the cell's own whose value is one; searches are string literals. `cell` is declared `def cell : Cell topic`, where `topic` is a topic's `topic`, written out field by field. A need names a topic's `topic`, and a cell names each other cell once. The header is held to `cell.toml` (rule `toml`): the id, the topic and its version, `covers_from` against the first day of `covers`, and the needs, in the same order.

## The rules for Core, the topics and the queries

These files are not cells: they define what cells use, and a person merges every change to them. The lint holds them to the rules that keep their syntax and their build safe, so that the lint parses them as Lean will, and building them runs no code of theirs.

- **Imports** (rule `import`): Core and topics import only modules of Core and the topics in the same checkout; a query imports any module of the checkout but the audit. Plain `import` lines, as for cells.
- **Commands** (rule `command`): declarations, module and doc comments, `namespace`, `section`, `end`, `variable`, `universe`, `deriving instance`, `attribute` with the attributes below, and `open A B` of namespaces under `OWL`, also before `in`. Nothing that adds syntax, runs code or changes how Lean checks: no `macro`, `syntax`, `notation`, `elab`, `initialize`, `#eval`, `run_cmd` or `set_option`, and no `open` of Lean's namespaces, which could switch on scoped syntax.
- **Declarations** (rule `command`): `def`, `abbrev`, `theorem`, `structure`, `class`, `inductive` and `instance`. No `axiom`, `opaque` or `example`.
- **Modifiers** (rule `modifier`): a doc comment, `private` and `protected`. No `noncomputable`, `meta`, `unsafe`, `partial` or `nonrec`.
- **Attributes** (rule `attribute`): `simp`, `reducible`, `irreducible`, `inline`, `instance` and `match_pattern`. None of them runs code or adds syntax. `implemented_by`, `extern`, `csimp`, `init`, `export` and every other attribute are rejected. Those five, and `unsafe`, `partial` and `opaque` declarations, give a declaration compiled code other than its checked definition, and the compiled-code audit (`owl-audit code`, step 4 of [the re-check](ci.md#the-re-check-of-the-compiled-files)) rejects them again in Core, the topics, the cells and the queries: two things stop each.
- **Tactics** (rule `tactic`): those in `libraryTactics`, proof steps the kernel checks. `native_decide` and `decide +native`, which trust compiled code, are rejected, and so is any tactic not in the list.
- **Terms** (rule `term`): any term but those of `notForLibrary`, which are rejected: `sorry`, which leaves a proof or a value out; `include_str`, which reads a file while the package builds; `by_elab`, which runs compiled code while it builds; and `set_option … in`, which changes how Lean reads and builds the term, as the command would. With `doc.verso`, a doc comment inside the term, such as one on a `let rec`, is read as Verso, and Lean runs the commands in its `lean` code blocks while the package builds. The command `set_option`, alone or before `in`, and the tactic are rejected as a command and as a tactic.

## Extending the tables

Every list above is one table in `Tables.lean`, and no other part of the lint lists forms. A new Core structure that cells write as a literal, and that the report should see, is one entry in `forms`. A new constructor that carries citations is one entry in `constructors`. A new allowed term form, name, class, command, attribute or tactic is one entry in its table. Each change comes with a line here and, for a form the report records, with the contract `lint-report/1`.

## Tests

`OWL/Audit/Lint/Tests.lean` lints the text of cells, and of files of Core and the queries, that it writes out, and checks what the lint finds there against what is written above each test, with `#guard_msgs`: so far, the figures of each determined answer, which the number check looks for, which delegated answers' targets it accepts, where each exception's condition is, which types derive nothing, where it finds bidirectional controls, in text it writes with escapes so that the test file holds none, and which terms it rejects in Core, the topics and the queries. `lake build` builds the module, so a test that fails fails the build, in CI's `build` job and in each commit's replay. A change to what the lint reads comes with a test there.

## Decisions

These were open in the plan and in `docs/core.md`, and are settled here.

- **The cell rules are stricter than `docs/core.md` asks.** Definitions take no parameters. Structures are written field by field, never with `⟨…⟩`, `.mk`, `with` or `..`. A wildcard arm is rejected everywhere in a cell. A cell's names shadow nothing. A cell uses Lean's names only from `leanNames`.
- **Forms the merged cells use that `docs/core.md` does not state.** The lint allows them, and the merged cells win where the two differ:
  - `def cell : Cell topic` after `open OWL OWL.Topics.<…>.V1`, as every merged cell writes it, as well as the topic's full name, which `docs/core.md` names. The lint resolves the name as Lean would and requires it to be exactly one topic's `topic`.
  - A citation written out in a `Cases.lean`, such as Harbour City's `nationalRate`, which the report lists with the cell's citations.
  - `abbrev` for a cell's needs and searches.
  - A top-level definition by cases, such as `def conditions : Kind → Accounted` written with arms.
- **Field words.** A field access or a leading-dot name ends in a word that Core, a topic or the cell declares, or in a numeral. The lint counts the cell's own words only from the fields and constructors of its types, since no field access reaches a definition of its own, and refuses a field or constructor named with a word Lean's library uses for its own types, unless Core or a topic declares it too. Without that, a cell could name a field `length` and reach `List.length` through it, so the words open to a cell would be any it chose, not the list under [Open](#open).
- **Periods and targets are written where they are used.** `docs/core.md` asks for a period and a delegated answer's target written out; the lint also rejects one named through a definition of the cell's own, so a reader sees the unit beside the figure. The working days in a law's week are part of a duration's unit in the report, `per_week`, and not an amount, so the number check does not look for them in a quote.
- **Figures no text states.** The amounts the report gives a determined answer, which the number check looks for in its quotes, leave out a rounding's step, since a rounding is the cell's own statement of how it computes, and the zero a schedule's first band starts at, which Core requires. A zero anywhere else is a figure.
- **Where an exception's condition is.** The report gives each exception's condition as a span, from its first character to the place just after its last, so that the mutation check ([`docs/ci.md`](ci.md#the-mutation-check)) can negate it in a copy of the cell without reading Lean: it writes `!(` before the span and `)` after it. The condition is the body of the `fun` that the exception's `applies` is, in parentheses or not, as `docs/core.md` asks and every merged cell writes it. An `applies` written otherwise, such as the name of a definition, has no body to point to, so its exception's condition is null; the lint does not reject it, since no rule asked for that before the mutation check, whose log says that it cannot negate such a condition.
- **A name is followed once.** To read a period, a list, a constant, a threshold's share or an answer's amounts that a cell names rather than writes out, the lint follows the name to the definition's value, once. No definition can name itself or one declared after it: the lint declares a definition's name only once it has read the value, so a definition such as `def loop : List Cite := loop` is rejected with the rule `name` before Lean builds the cell, as the probe [`lint/self-naming`](../probes/lint/self-naming.toml) shows.
- **Unknown files.** Any file under `OWL/` that the lint does not know is rejected, not only under `OWL/World/`, and so is every link.
- **`NOTES.md` is required** in a cell's folder, with the other four files.
- **Bidirectional controls in every file under `OWL/World/`.** The rule covers a jurisdiction's `jurisdiction.toml`, `SOURCES.md` and `Interactions.lean` as well as the files of cells and reviews, since a contributor writes each of them and a person reads each. Core, the topics and the queries, which a person merges, are not read for it.
- **Need facts.** A need may ask about facts of its own (Core's `Need.facts`), which `cell.toml` does not record; the report says so with `own_facts`. A cell's needs name each cell once, as Core says; the lint rejects a second need of the same cell.
- **A pull request that changes Core or a topic** is read with `main`'s syntax and, once its Core and topics pass the lint, with their names, as described above.
- **Exit status 2** when the lint could not run, so no caller mistakes a crash for a finding.

## Open

- **A compiled file is trusted when it is loaded.** The lint loads Core and the topics from a build: `main`'s, and for a pull request that changes them, the pull request's own, built after its files passed the library rules. It loads them with their extensions and initialisers, since parsing with their syntax needs them, and that runs code a compiled file can name: an initialiser, or a parser, macro or elaborator that an extension's entry names ([`docs/ci.md`](ci.md#what-loading-a-compiled-file-runs)). The library rules keep all of these out of Core and the topics, so a build of files the lint accepted holds none. A build that ran code through a hole in the lint could still write them into the pull request's compiled Core and topics, or write a file crafted against Lean's reader of compiled files, and the lint's second reading would then run code: in a container with no network, where it can write only the report. Such a pull request changes Core or a topic, so a person merges it. The lint looks Lean's own modules up in the toolchain's folder before the build's, so a folder such as `Init` that the build wrote is never loaded in their place. Reading that build for names only, with no extension loaded, would close this; the lint would then read the namespaces and aliases it resolves names with from the stored entries itself.
- **A field word that Lean's library shares with Core.** A field word reaches whatever the value before it has under that word, and the lint does not know the value's type. So a word that Core or a topic declares, and that Lean's library also declares for one of its types, reaches Lean's declaration when the value is of that type: `(cell.standard d).2.value?.map f` is Lean's `Option.map`, since `value?` gives an `Option`, and is allowed because Core declares `Outcome.map`. With Core and the thirty topics on `main`, 51 of the 466 words they declare are such words: `Exception`, `Mode`, `Step`, `all`, `and`, `any`, `below`, `bind`, `body`, `chain`, `compare`, `contains`, `count`, `den`, `direct`, `down`, `endsWith`, `equal`, `fill`, `floor`, `ground`, `group`, `indirect`, `le`, `leading`, `lower`, `lt`, `map`, `minimum`, `minor`, `missing`, `mk`, `name`, `none`, `not`, `num`, `only`, `or`, `other`, `quote`, `scale`, `single`, `start`, `step`, `stop`, `successor`, `term`, `unit`, `up`, `upper` and `wait`; the Names rule refuses `.mk` already. The merged cells use one of them on values of Lean's types: `map`, as `Option.map` after `value?` in the cases of seventeen cells, and as `List.map` in the cases of three. Their other uses of these words are Core's or a topic's own: fields and constructors such as `.minimum`, `.term` and `.none`, and `bind` on the answer of a need, which is Core's `Outcome.bind`. Each new word Core or a topic declares can widen the list. This is left open because it gives a cell no way to run code. A field word can reach only Lean's own definitions in `Init`, the one part of Lean's library a cell's build holds; nothing evaluates a definition while it is compiled; the kernel, which checks a case's `decide`, reduces only pure terms, and runs compiled code only for `Lean.reduceBool`, which no field word names and whose axiom `Lean.ofReduceBool` the axiom audit rejects; and a function of Lean's that does input or output returns an action, such as `IO.wait`'s, that no cell can run, since running one needs `#eval`, `initialize` or `unsafe` code, which the rules above reject. Evaluating such a cell, as the export will, computes a value and nothing else. The probe [`field/core-word-map`](../probes/field/core-word-map.toml) reads an answer with `map` after `value?`, Lean's `Option.map`, and passes every check.
- **The check stage builds its own lint.** In `ci.yml` and in replay, `lake exe owl-audit lint` builds the pull request's Core and topics before it reads anything. That is the pull request's own code in a job that holds nothing; the verdict's lint is the one that counts.
