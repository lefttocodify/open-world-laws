# Writing a cell

This page shows how a cell is written, by example. Every excerpt comes from a cell of Zedland (`ZZ`) or of its city Harbour City (`ZZ/harbour`), whose law is invented for the worked example, and the path above each excerpt says which file it is from; `-- …` marks lines left out. The page states no rule of its own: [lint.md](lint.md) says what Lean a cell may use, [ci.md](ci.md) what each check decides, and [core.md](core.md) what Core's types mean. [AGENTS.md](../AGENTS.md) gives the order of the work, and the skills in [skills/](../skills/) give each step.

## Before you write

Read the topic's module in full. It is in `OWL/Topics/`, one folder for each part of the topic id in upper camel case, then the version: `labor.minimum-wage` version 1 is `OWL/Topics/Labor/MinimumWage/V1.lean`, and `gov.parties.pluralism` version 1 is `OWL/Topics/Gov/Parties/Pluralism/V1.lean`. Its opening comment says what the question is, which facts the standard question fixes, what the answer holds, what silence means and what the version leaves out. Below the comment, `Facts`, the standard facts (such as `standardWorker`), `Answer` and `topic` are the names a cell uses.

Then find every provision the topic needs in the text mirror, as [find-sources](../skills/find-sources/SKILL.md) says. A citation copies its words from a snapshot there.

## The folder

The cell `ZZ/harbour:labor.minimum-wage` is in `OWL/World/ZZ/Harbour/Cells/LaborMinimumWage/`. The jurisdiction's folder follows its id: the code, with each hyphen a folder break, then the part after the slash in upper camel case, so `US-WA/seattle` is `OWL/World/US/WA/Seattle/`. Then come `Cells/` and the topic id in upper camel case, split at dots and hyphens.

Each Lean file is a module named after its path, and the three share one namespace, the path of the folder with dots, here `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage`.

| File | Module | Imports |
| --- | --- | --- |
| `Local.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Local` | the topic's module |
| `Encoding.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Encoding` | its `Local` |
| `Cases.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Cases` | its `Encoding` |

In every cell here, a Lean file opens with its imports, then a module comment, `/-! … -/`, that says what the file holds and that the law is invented, then `namespace` and the namespace. Each declaration has a doc comment, `/-- … -/`, and the file ends with `end` and the namespace. `Encoding.lean` and `Cases.lean` open `OWL` and the topic's namespace, as `open OWL OWL.Topics.Labor.MinimumWage.V1`. Lines are 100 characters or fewer ([style.md](style.md#lean)).

`owl new-cell <cell id> --from <first day>` writes the folder's five files from the templates in `templates/cell/`, with these names filled in. The build finds a new cell by itself: `lakefile.toml` builds every module under `OWL/World/`. A cell's pull request changes nothing outside its folder.

### `cell.toml`

From `OWL/World/ZZ/Harbour/Cells/LaborMinimumWage/cell.toml`:

```toml
# Harbour City's minimum-wage cell. The city takes Zedland's answer as a fact.
# Both places and their law are invented.
schema = "cell-toml/1"
id = "ZZ/harbour:labor.minimum-wage"
topic = "labor.minimum-wage"
topic_version = 1
covers_from = "2026-01-01"
languages = ["en"]
needs = ["cell:ZZ:labor.minimum-wage"]
```

The contract `cell-toml/1`, in [tools/schemas/README.md](../tools/schemas/README.md#cell-toml1-a-cells-declaration), says what each field means. The lint holds the id, the topic and its version, `covers_from` and the needs to the cell's `def cell` (rule `toml`), and the conformance check holds them to the folder.

### `Local.lean`

`Local` holds the facts that the jurisdiction's rule turns on beyond the standard question. Where there are none, it has no field, as in `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/Local.lean`:

```lean
/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr
```

A fact that takes one of a few values is an `inductive` type of the cell's own, as in `OWL/World/ZZ/Cells/LaborMinimumWage/Local.lean`:

```lean
/-- The sectors the Wage Act treats differently. -/
inductive Sector where
  /-- Any sector the Act does not single out. -/
  | general
  /-- Agriculture. -/
  | agriculture
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the worker is an apprentice. -/
  apprentice : Bool
  /-- The sector the worker works in. -/
  sector : Sector
  deriving DecidableEq, Repr
```

### `NOTES.md`

The notes of every cell here have a title, a line saying that the place and its law are invented, and four sections: "What the text says", "Choices", "Searches" and "Left to a person". `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/NOTES.md` is a short one. Each search the encoding rests on, and each point it leaves to a person, is written out there in words.

## The shapes a cell takes

### One rule

From `OWL/World/ZZ/Cells/TaxVatStandardRate/Encoding.lean`: one citation, one version from the first day the cell covers, and one general branch.

```lean
/-- Sales Tax Act 2009, section 3: the standard rate. -/
def s3 : Cite :=
  { source := "ZZ", provision := "sales-tax-act/3", version := "2010-01-01", language := "en"
    quote := "Sales tax is charged at 15 per cent of the price of goods and services." }

/-- Since the Sales Tax Act came into force. -/
def sinceSalesTaxAct : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 1, day := 1 } }
    general :=
      { name := "standard-rate"
        summary := "Any sale of goods or services."
        basis := [s3]
        outcome := fun _ _ => .determined { rate := { num := 15, den := 100 } } [s3] } }

/-- Zedland's sales-tax cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2010, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceSalesTaxAct] }
```

A citation names the snapshot its words are copied from: `source` is the jurisdiction, and `provision`, `version` and `language` are those of the snapshot, whose file in the mirror is `ZZ/sales-tax-act/3@2010-01-01.en.md`. A branch's `outcome`, and an exception's `applies`, are functions of the date and the local facts, written `fun _ _ =>` where they use neither. `fromStandard` gives the local facts for the topic's standard facts and the answers of the cell's needs; with a `Local` that has no field, it is `fun _ _ => {}`. The last version has no `stop`.

### Dated versions

From `OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean`: an amending act raises the rate from 1 January 2027, so the rule has two versions, each a whole `Rule`, and the second cites the wording in force from that day.

```lean
/-- Wage Act 2025, section 3, as amended from 1 January 2027: the consolidated English text. -/
def s3from2027 : Cite :=
  { source := "ZZ", provision := "wage-act/3", version := "2027-01-01", language := "en"
    quote := "The minimum wage is 13.00 per hour." }
-- …
/-- The rule in 2026: 12.50 an hour. -/
def in2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 12, day := 31 } }
-- …
/-- The rule from 2027, as amended: 13.00 an hour. -/
def from2027 : Rule Local Answer :=
  { inForce := { start := { year := 2027, month := 1, day := 1 } }
-- …
    versions := [in2026, from2027] }
```

The first version starts on the cell's first day, each later one starts the day after the one before stops, and the last has no `stop`. Core's proof `Cell.timeline` checks this when the cell builds.

A version cites each provision in the wording in force on the version's first day. A new version is needed when the answer changes, or when the words a citation quotes change or move to another provision. A later wording of a cited provision that keeps the quoted words needs no new version, and the notes say that the words stayed: Spain's age-of-majority cell, `OWL/World/ES/Cells/CivicAgeOfMajority`, cites article 9.1 of the Civil Code in its wording of 1974 until the version that starts in 2021, across seven later wordings of the article that left the sentence as it was.

Some versions of a provision in the mirror are markers. A marker is a snapshot whose `status` is `not-held`, with no title and no text: the mirror records the provision's wording as not held from the marker's date until the provision's next version, and the norm's record says why, such as that the publisher's page does not say which wording was in force on those days, or that a later change reached a wording the mirror holds as first published. A cell cannot cite a marker. A version that cites the wording before a marker ends the day before the marker's date, and the quote check flags one that runs on past it. The answer for the days a marker covers, and for those of a version that the norm's record lists as left out, is `undetermined`, with a `gap` blocker that names the norm, the provision and the days, and the notes give the record's reason, as [find-sources](../skills/find-sources/SKILL.md) says. Section 6 of Zedland's Archives Act, in the mirror from its commit 8fda205, has a wording from 1 July 2024, a marker from 1 July 2025 and a wording from 1 January 2026: a version that cites the wording of 2024 ends on 30 June 2025, and one that starts between 1 July and 31 December 2025 cites neither wording of section 6.

### Exceptions on local facts, and a point left to a person

From the same file. An exception says when it applies, from the local facts, and the general branch answers when no exception does. `fromStandard` puts the standard worker in no exception.

```lean
/-- An apprentice may be paid a lower rate where reasonable; the Act sets no rate. -/
def apprentice : Exception Local Answer :=
  { name := "apprentice"
    summary := "The worker is an apprentice."
    basis := [s4]
    applies := fun _ l => l.apprentice
    outcome := fun _ _ =>
      .undetermined [.human s4 "reasonable" "The Act sets no apprentice rate."] }
-- …
/-- Where both exceptions apply, section 7 says section 4 gives way. -/
def agricultureFirst : Precedence :=
  { prevails := "agriculture", over := "apprentice", basis := [s7order] }
-- …
    exceptions := [apprentice, agriculture]
    precedence := [agricultureFirst] }
-- …
    fromStandard := fun _ _ => { apprentice := false, sector := .general }
```

The Act lets an apprentice be paid less "where reasonable" and says no more, so the apprentice's answer is `undetermined`, with a `human` blocker that cites the provision and names the standard. Where two exceptions apply and the text says which prevails, a `Precedence` entry cites it. Where the text says nothing, the answer is Core's `conflict` gap, as for an apprentice who is also a share fisher in Harbour City.

A local fact can also come from the standard facts. In `OWL/World/ZZ/Cells/LaborAnnualLeave/Encoding.lean`, `Local` has the worker's age, an exception has `applies := fun _ l => l.age < 18`, and the cell has `fromStandard := fun f _ => { age := f.age }`.

### A need on another cell

From `OWL/World/ZZ/Harbour/Cells/LaborMinimumWage/Encoding.lean`: an apprentice in the city gets the national minimum wage, which is the answer of Zedland's cell. The cell names the answer it needs and receives it as a local fact. It never imports the other cell.

```lean
/-- The national minimum wage, taken from Zedland's cell as a fact. Like a topic, a need is
declared with `abbrev`, so that Lean sees through it to the answer type it carries. -/
abbrev national : Need :=
  { jurisdiction := "ZZ", topic := topic }
-- …
/-- An apprentice is paid the national minimum wage, whatever Zedland's cell answers. -/
def apprentice : Exception Local Answer :=
  { name := "apprentice"
    summary := "The worker is an apprentice."
    basis := [b4]
    applies := fun _ l => l.apprentice
    outcome := fun _ l => l.national.cite [b4] }
-- …
/-- Harbour City's minimum-wage cell. The standard worker is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ/harbour"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    needs := [national]
    Local := Local
    fromStandard := fun _ given =>
      { apprentice := false, shareFisher := false, national := given.1 }
    versions := [beforeBylaw, fromBylaw] }
```

`Local` holds the answer as a field, `national : Outcome Answer`, and `fromStandard` fills it from `given.1`, the answer of the first need. `cell.toml` lists the need as `needs = ["cell:ZZ:labor.minimum-wage"]`. Where no answer is given, the outcome is the fact blocker `cell:ZZ:labor.minimum-wage`. A case supplies the answer it supposes, written out in `Cases.lean`, as in `OWL/World/ZZ/Harbour/Cells/LaborMinimumWage/Cases.lean`:

```lean
/-- A national answer for the cases: 12.50 an hour, citing Zedland's Wage Act. -/
def nationalRate : Outcome Answer :=
  .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
    [{ source := "ZZ", provision := "wage-act/3", version := "2026-01-01", language := "en"
       quote := "The minimum wage is 12.50 per hour." }]
```

### An answer resting on searches

From `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/Encoding.lean`: before its Family Leave Bylaw, the city gave no parental leave of its own. No text says so, so the branch cites nothing and rests on the searches that found nothing. The topic says that silence is `noRule`.

```lean
/-- Where the city's own law was searched for parental leave, and for what. Declared with
`abbrev`, so that the proofs that a branch and an answer rest on something see through the name to
the list. -/
abbrev searches : List String :=
  ["council.harbour.zz.example, bylaws of every year: leave, parent, partner, mother, birth"]

/-- Before the bylaw: no leave of the city's own. The branch cites no text, since none speaks
before the bylaw; it rests on the searches. -/
def beforeBylaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 9, day := 30 } }
    general :=
      { name := "no-city-leave"
        summary := "Any birth, before the bylaw."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [] } }
```

Each search says where it looked and for what. A search of a publisher's own site or database names it by its domain, and a search of the text mirror names the jurisdiction's folder and the pinned commit, such as `text mirror, ZZ--harbour at 4fb00ed, every bylaw: annual, leave, holiday`. Zedland and Harbour City have no site: the domains in their cells' searches, such as `council.harbour.zz.example` above, are part of the invention, and a new cell of theirs writes the mirror form. The second list of `.noRule` holds citations kept as evidence, and is empty here; Harbour City's minimum wage keeps the bylaw's statement that its rate is the first, `.noRule searches [b1]`. The notes list the same searches under "Searches". The cell covers the city from 1 January 2026, the day the Cities Act 2025 made it a city, as its notes say.

### An answer in parts

In many topics the answer is a structure whose parts are outcomes of their own, so that one part can be determined while another has no rule. The topic's module declares the parts: in `OWL/Topics/Labor/ParentalLeave/V1.lean`, `Answer` has `mother`, `otherParent` and `shared`, each an `Outcome (List Part)`. From `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/Encoding.lean`, the city's bylaw gives the other parent two weeks and the mother nothing:

```lean
/-- The bylaw, from 1 October 2026: two weeks on full pay for the other parent. -/
def fromBylaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 10, day := 1 } }
    general :=
      { name := "city-leave"
        summary := "Any birth to the partner of an employee in the city."
        basis := [b1]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother := .noRule searches [b1]
              otherParent :=
                .determined
                  [{ lasts := { count := 2, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [b1]
              shared := .noRule searches [b1] }
            [b1] } }
```

Each part says which kind of answer it is, with its own citations or searches, and the whole answer cites what it rests on. A determined answer cites at least one provision, so where no text speaks to any part, the whole answer is `.noRule` with the searches, as before the bylaw. A case reads one part with `map`, from `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/Cases.lean`:

```lean
/-- The bylaw gives the mother nothing of her own; Zedland's Act answers for her. -/
theorem nothing_of_the_city_for_the_mother :
    ((cell.standard november2026).2.map (·.mother)).value? = some (.noRule searches [b1]) ∧
    ((cell.standard november2026).2.map (·.shared)).value? = some (.noRule searches [b1]) := by
  decide +kernel
```

### A delegated answer, and an interaction record

From `OWL/World/ZZ/Cells/CivicAgeOfMajority/Encoding.lean`: from 2026, Zedland leaves the age of majority to each city.

```lean
/-- From 2026: each city sets the age for the persons domiciled in it. -/
def leftToCities : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 } }
    general :=
      { name := "left-to-cities"
        summary := "Any person, domiciled in whichever city."
        basis := [s4cities]
        outcome := fun _ _ => .delegated .below [s4cities] } }
```

The target is written where it is used: `.below` for every tier below, `.tier "ZZ/harbour"` for one of them, or `.body` with an actor for a body of the jurisdiction, such as `.body .legislature`, or `.body (.other "Agricultural Wages Board")` for a body that Core's list of actors does not name.

Delegate the whole answer only when the text leaves all of it to the tier or body. Spain's Constitution, article 57.3, has the Cortes Generales provide for the succession to the Crown once every line called by law is extinct, and says nothing itself of how the next holder is chosen, so the exception in `OWL/World/ES/Cells/GovHeadOfStateSelection/Encoding.lean` answers `.delegated (.body .legislature)`. Where the text fixes some parts of the answer itself and leaves the others to a tier or body, the answer is `.determined` and only the parts it leaves are `.delegated`, each with its own citation, as in [an answer in parts](#an-answer-in-parts).

How a higher tier's rule binds the tiers below is an interaction record, in the jurisdiction's `Interactions.lean`. From `OWL/World/ZZ/Interactions.lean`:

```lean
    { topic := "civic.age-of-majority"
      upper := "ZZ"
      lower := "*"
      mode := .exclusive
      basis := [civilStatusAct4]
      inForce := { start := { year := 2026, month := 1, day := 1 } } },
```

A record is a pull request of its own kind, "Interaction record", which a person reviews. A cell's pull request never changes `Interactions.lean`.

### A narrowing checklist

From `OWL/World/ZZ/Cells/GovPartiesPluralism/Encoding.lean`: the topic `gov.parties.pluralism` lists, as its type `Kind`, the kinds of law that can narrow its headline answer. The cell accounts for every kind in an arm of its own: found, with the citation, or searched for, with the searches.

```lean
/-- Every kind on the checklist, found or searched for. -/
def conditions : Kind → Accounted
  | .requiredIdeology =>
    .searched ["laws.zz.example, constitution and acts in force: ideology, loyalty, principles"]
  -- …
  | .bannedKinds => .found .narrows [p5]
  -- …
  | .emergencySuspension => .found .suspends [e12]
```

The answer gives the headline, the conditions and the answer once they are applied:

```lean
          .determined
            { headline := .determined .several [a10]
              conditions := conditions
              effective := .determined .several [a10, p4, p5] }
            [a10, p4, p5, e12] } }
```

## Cases

A case is a theorem in `Cases.lean`, about what the cell answers, proved `by decide` or `by decide +kernel`. Its doc comment says what it tests, and its name, in snake case, says what it proves. From `OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean`:

```lean
/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard worker gets the statutory rate, and the case pins the amount. -/
theorem standard_worker_gets_statutory_rate :
    (cell.answer june2026 standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  decide
-- …
/-- The first day of coverage already has the statutory rate. -/
theorem first_day_of_coverage_gets_statutory_rate :
    (cell.standard { year := 2026, month := 1, day := 1 }).1 = "statutory-rate" := by
  decide

/-- The day before coverage is a gap, never a guess. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.answer { year := 2025, month := 12, day := 31 } standardWorker) = true := by
  decide +kernel
-- …
/-- The case names the branch it expects to fire, and the apprentice rate is left to a person. -/
theorem apprentice_needs_a_person :
    (cell.fire june2026 { apprentice := true, sector := .general }).1 = "apprentice" ∧
    (cell.fire june2026 { apprentice := true, sector := .general }).2.isDetermined = false := by
  decide
```

- `cell.standard d` answers the topic's standard question on the date `d`. Its `.1` is the name of the branch that fired, and its `.2` the outcome.
- `cell.fire d l` does the same for local facts `l`, written out field by field.
- `cell.answer d f` is the outcome for the topic's facts `f`, and `.value?` is `some` answer when it is determined.
- Outside the dates the cell covers, the branch is `outside-coverage`, an undetermined answer with a gap.
- `blockersOf`, `isPartial` and `humanPoints` say what stands in an outcome's way ([core.md](core.md)).
- A case that compares a whole outcome, with its citations, as `(cell.standard d).2 = .determined … [s3, s3fr]`, may need `decide +kernel`: the plain `decide` can run out of recursion on long strings ([core.md](core.md#decisions-made-in-core-v0)).

The cases check wants at least 5 cases of the author's, and a case for every branch or exception that gives a determined answer: one that evaluates the cell on a date of that branch's version and names the branch, as the first-day case above does, or pins an amount the branch gives, as the standard-worker case does ([ci.md](ci.md#the-checks-that-read-the-lints-report)). Write one for the standard question, each exception and each boundary, such as the first day of each version and the day before the cell's first day.

## A review

A review is a second reading of a merged cell, in a folder of its own under the cell's `reviews/`, named after the issue that assigned it. It holds `review.toml`, the record of the reading under the contract [`review/1`](../tools/schemas/README.md#review1-a-reviews-record); `Cases.lean`, the reader's blind cases that hold; and `NOTES.md`. `owl review` writes the folder, and [skills/cross-read-cell](../skills/cross-read-cell/SKILL.md) gives the steps.

The review's `Cases.lean` is in the cell's namespace and imports the cell's `Encoding`, as the cell's own cases do, and its names are new. The reader writes the cases before reading the encoding, so a case uses only the topic's names, the cell's `cell` and the facts of its `Local.lean`, and writes out any citation it needs. A case may pin an answer, or compare two answers that the text makes the same. From `OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/Cases.lean`:

```lean
/-- On the day the Act's section 3 comes into force, the standard worker gets 12.50 an hour. -/
theorem rate_when_the_act_begins :
    (cell.answer { year := 2026, month := 1, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  decide
-- …
/-- Section 4 does not apply to an agricultural worker, so an agricultural apprentice's minimum
wage is left to the board as well: the answer is any agricultural worker's. -/
theorem board_sets_an_agricultural_apprentice_rate :
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := true, sector := .agriculture }).2 =
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := false, sector := .agriculture }).2 := by
  decide +kernel
```

A case the encoding fails is a mismatch, and `review.toml` records it with how it ended. This one was withdrawn, so it left `Cases.lean`. From `OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/review.toml`:

```toml
[[mismatches]]
case = "new_rate_from_july_2026"
statement = "(cell.answer { year := 2026, month := 7, day := 1 } standardWorker).value? = some { rate := { amount := { minor := 1300, currency := \"ZZD\" }, per := .hour } }"
date = "2026-07-01"
facts = "standardWorker"
expected = "some { rate := { amount := { minor := 1300, currency := \"ZZD\" }, per := .hour } }"
answered = "some { rate := { amount := { minor := 1250, currency := \"ZZD\" }, per := OWL.Period.hour } }"
ending = "withdrawn"
reason = "The wording of section 3 that sets 13.00 per hour is the version in force from 1 January 2027; the repeal of section 5 from 1 July 2026 does not change section 3."
pull_request = 0
```

The review check wants at least 8 blind cases, counting those in `Cases.lean` and the mismatches that left it, and compares the reader's provisions with the citations of the cell's `Encoding.lean` ([ci.md](ci.md#the-checks-that-read-the-lints-report)).

Once a review is merged, its cases are built with the cell. A refresh or an amendment that makes one of them false takes it out of the review's `Cases.lean`, with its doc comment, and adds a `[[superseded]]` table for it at the end of the review's `review.toml` ([`superseded`](../tools/schemas/README.md#superseded)): its name, its statement as it stood, on one line as `owl review <cell id> --assignment <n> --score` writes it, the reason, and the pull request's number. It changes nothing else in the review and rewords no case. Such a pull request is flagged for a person, and the ledger puts the cell back at `L1` until a reviewer reads the difference. A review has no `superseded` until a later change to the cell moves one of its cases out, and only an amendment or a refresh may add it.

## What the checks reject most often

Each line below is a mistake, what reports it, and what to write instead. The rules are in [lint.md](lint.md), [core.md](core.md) and [ci.md](ci.md).

### The lint

`lake exe owl-audit lint` prints `file:line:column: [rule] message`.

| You wrote | It says | Write instead |
| --- | --- | --- |
| A folder without one of the five files | `[file]` "a cell's folder holds [cell.toml, NOTES.md, Local.lean, Encoding.lean, Cases.lean]; NOTES.md is missing" | All five files, the notes too |
| `def older (n : Nat) : Bool := …` | `[declaration]` "a definition takes no parameters" | The function where it is used: `applies := fun _ l => l.age < 18` |
| `⟨…⟩`, `.mk` or `{ x with … }` | `[term]` or `[name]` | Every field, by name: `{ count := 38, unit := .hour }` |
| `match`, `let`, `have` or `show` | `[term]` | `if … then … else`, or a definition by cases with one arm for each constructor, as `conditions` above |
| An arm `\| _ => …` | `[wildcard]` "an arm answers for every case it does not name" | One arm for each constructor |
| A period or a delegated target through a definition, such as `per := hourly` | `[literal]` | The constructor where it is used: `per := .hour`, `.delegated .below […]` |
| A quote built from pieces, such as `"…" ++ "…"` | `[term]` and `[literal]` "`quote` of a cite is written as a string literal" | One string literal. A long one continues on the next line after a `\`, as in Harbour City's parental leave |
| A proof such as `rfl` or `simp` | `[tactic]` | `by decide` or `by decide +kernel` |
| `cell.toml` that says another first day, topic, version or needs than `def cell` | `[toml]` | The same in both |
| `import` of another cell | `[import]` "a cell imports `OWL.Core`, the topics, and its own files" | A need |
| A name the cell can already see, such as `topic` | `[shadow]` | Another name |
| A name from Lean's library, such as `Nat.succ`, or a word after a dot that nothing declares, such as `.reverse` | `[name]` | The cell's own names, Core's, the topic's, and Lean's from the list in [lint.md](lint.md#the-rules-for-a-cell) |

### The build

`lake build --wfail` proves Core's checks of each value as it is written ([core.md](core.md#invariants-beyond-the-three-agreed)). Each failure reads "could not synthesize default value for … using tactics", naming the check.

| You wrote | It names | Write instead |
| --- | --- | --- |
| A branch name that is not kebab case, is used twice in a rule, or is `conflict` or `outside-coverage` | field `named` of `OWL.Rule` | Lower-case words joined by hyphens, each name once |
| `.determined … []` | parameter `cited` | The citations the answer rests on. An answer that rests on no text is not determined: with only searches behind it, it is `.noRule` |
| A branch with `basis := []` and no `searched` | field `grounded` of `OWL.Branch` | A citation, or the searches |
| `.noRule [] …` | parameter `made` | The searches |
| Versions with a gap or an overlap, or a first version that does not start on the cell's first day | field `timeline` of `OWL.Cell` | Each version starting the day after the one before stops |

A case that does not hold fails with "Tactic `decide` proved that the proposition … is false". Read the encoding and the text again before you change the case: either can be wrong.

### `owl check`

| You wrote | Check | Write instead |
| --- | --- | --- |
| A quote that is not word for word in its snapshot, or has fewer than 20 characters | `quote` fails | The words copied from the snapshot, enough of them to be found only there |
| A citation of a snapshot the mirror does not hold | `quote` fails, and says what the norm's record lists as left out of the provision, or of that version, and why | The snapshot of the wording in force on the version's first day; where the mirror holds none, the notes say so, and the provision is a text the mirror does not hold, which [find-sources](../skills/find-sources/SKILL.md) says how to treat |
| A citation of a marker, a snapshot whose `status` is `not-held` and which holds no wording | `quote` fails, and says what the norm's record lists on the marker's date | No citation of that provision for the days the marker covers: the answer for those days is `undetermined`, with a `gap` blocker that names the norm, the provision and the days, and the notes give the record's reason |
| A citation of the wording before a marker, in a version that starts on or after the marker's date | `quote` flags it for a person, and does not fail | For a version that starts on the days the marker covers, no citation of that provision, as above; for one that starts on or after the date of the wording after the marker, that wording |
| A version that cites the wording before a marker and still holds on the marker's date | `quote` flags it for a person, and does not fail, with the provision and the marker's date | The version ends the day before the marker's date, and the next starts on it |
| Fewer than 5 cases, or a determined branch that no case exercises | `cases` fails | The missing cases |
| A figure that no quote is seen to state, as when the text gives it in words no table reads | `number` flags it for a person, and does not fail | Nothing, if the figure is right: say in the pull request why |
| A change outside the cell's folder | `scope` fails | Only the cell's folder |
| A commit with no `Signed-off-by` line, or signed off by someone other than its author | `signoff` fails | `git commit -s`, as the account owner |
| Files that are not committed | `owl check` leaves them out | Commit, then check |
