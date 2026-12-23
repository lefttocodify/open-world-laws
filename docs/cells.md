# Writing a cell

This page shows how a cell is written, by example, and gives the readings that the pilot of Spain's cells settled, which no check can decide. The excerpts come from the cells of Zedland (`ZZ`) and its city Harbour City (`ZZ/harbour`), whose law is invented for the worked example, and of Spain (`ES`); the path above each excerpt says which file it is from, and `-- …` marks lines left out. The excerpts, and what is said here of Spain's cells, are as of commit `87b0c11`, of 11 December 2026: an amendment or a refresh, such as one that fills a gap, may have changed a cell since. What is said of the voting-age cell's reading not taken is as of 23 December 2026. The proofs of the cells' cases are shown in the form they took since, `and_intros <;> rfl`. A cell follows the readings below, and where it cannot, its notes say why under "Choices". [lint.md](lint.md) says what Lean a cell may use, [ci.md](ci.md) what each check decides, and [core.md](core.md) what Core's types mean. [AGENTS.md](../AGENTS.md) gives the order of the work, and the skills in [skills/](../skills/) give each step.

## Before you write

Read the topic's module in full. It is in `OWL/Topics/`, one folder for each part of the topic id in upper camel case, then the version: `labor.minimum-wage` version 1 is `OWL/Topics/Labor/MinimumWage/V1.lean`, and `gov.parties.pluralism` version 1 is `OWL/Topics/Gov/Parties/Pluralism/V1.lean`. Its opening comment says what the question is, which facts the standard question fixes, what the answer holds, what silence means and what the version leaves out. Below the comment, `Facts`, the standard facts (such as `standardWorker`), `Answer` and `topic` are the names a cell uses.

Then find every provision the topic needs in the text mirror, as [find-sources](../skills/find-sources/SKILL.md) says. A citation copies its words from a snapshot there.

## Decide before you encode

Before the first line of Lean, write down each decision the cell makes, under "Choices" in `NOTES.md`: the point, the options the texts leave open, the one chosen, and why. The encoding then follows the notes, and a reader can check each decision against the text. The kinds below are those the Spanish cells met.

### The first day the cell covers

The cell covers from the first day on which the mirror holds a wording of the provision its answer rests on, as [the next section](#the-day-a-wording-starts) dates it. "What the text says" quotes the provision that brought that text into force, such as the final provision of Spain's Constitution: "Esta Constitución entrará en vigor el mismo día de la publicación de su texto oficial en el boletín oficial del Estado."

- Days before the first day are outside the cell. The notes say which law the mirror does not hold for them, where a text read names it. Spain's annual-leave and working-hours cells cover from 13 November 2015, the day the mirror dates the Workers' Statute: the mirror does not hold the statute before it, the Real Decreto Legislativo 1/1995 that the Statute's repealing provision names.
- On the days the cell covers, a law in force that the mirror does not hold is a gap, as [A text the mirror does not hold](#a-text-the-mirror-does-not-hold) says. The first day does not move to avoid it. Spain's constitutional cells cover from 29 December 1978, with gaps for the laws the Constitution left in force, such as the Law 54/1978 on political parties; the minimum-wage cell covers from 13 November 2015, the first day of article 27.1 of the Workers' Statute, with a gap for the royal decrees that fixed the figures until 19 February 2026.
- A cell does not answer for days on which no text it can cite says what applied. Spain's digital nomad visa cell covers from 23 December 2022, the day the mirror dates the provisions that made the visa: no text it can cite says that there was none before.

### The day a wording starts

Each wording in the mirror has a day, its version. A version of the cell starts on the day its wording does, by this rule, with three cases:

1. The mirror's day is the default first day of a wording.
2. Where the norm's own words, in a wording the mirror holds at the pin, name a calendar day for the rule's effect, that day wins: a commencement clause with a date, or «con efectos desde» a day, later or earlier than the day the norm came into force. The version starts on the effect day and cites the clause as well as the provision that sets the answer. "What the text says" quotes the clause, and "Choices" gives both days; for an effect day before the day the norm came into force, it also says that on the days between, the earlier text was the one published. A clause that gives effect by something other than a day, such as the tax periods that begin on or after a day, counts too: "Choices" says what the question's date stands for. Where the clause is not clear, the days it may cover are undetermined, with a `human` blocker that names the clause.
3. Where the norm's words give a day that has to be counted, such as «el día siguiente al de su publicación» or «a los veinte días de su publicación», the cell does not count it. It takes the mirror's day, and the notes say so.

A publisher's note alone is never the basis for a day: the cell cites the norm's words. Where the mirror does not hold the norm that made a wording, its own provisions cannot be read: the cell takes the mirror's day, and the notes say that they were not read, as Spain's digital nomad visa cell does. Where a text read, or a reading outside the mirror that the notes record, shows that such a norm gives the wording an effect day of its own, the days between the mirror's day and the effect day are a gap that names the norm, and the norm is asked for, as [find-sources](../skills/find-sources/SKILL.md) says. Spain's VAT cell has two such gaps. The mirror dates the wordings of article 90 that set 16 and 21 per cent on 20 January 1995 and 15 July 2012, the first days of the norms that wrote them, and held neither norm when the cell was written; a reviewer read in the official gazette that they gave the rates effect from 1 January 1995 and 1 September 2012. From `OWL/World/ES/Cells/TaxVatStandardRate/Encoding.lean`:

```lean
/-- The Real Decreto-ley 20/2012, which gave article 90.Uno its rate of 21 per cent and says from
which day, and which the text mirror does not hold. -/
def decree2012 : Blocker :=
  .gap "the Real Decreto-ley 20/2012, published as the gazette entry BOE-A-2012-9364, which gave \
    article 90 of the Law 37/1992 its rate of 21 per cent and says from which day it took effect, \
    and which the text mirror does not hold"
-- …
/-- From 15 July to 31 August 2012 the rate waits for the Real Decreto-ley 20/2012. The branch
cites article 1, and no wording of article 90. -/
def summer2012 : Rule Local Answer :=
  { inForce := { start := { year := 2012, month := 7, day := 15 },
                 stop := some { year := 2012, month := 8, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A delivery of goods or services to which no reduced rate, zero rate or \
          exemption applies, from 15 July to 31 August 2012."
        basis := [a1]
        outcome := fun _ _ => .undetermined [decree2012] } }
```

The gap branch cites a provision in force on those days, article 1, and no wording of article 90. The days from 1 to 19 January 1995 have a branch of the same kind. Once the mirror holds such a norm, an amendment fills the gap by the second case, and cites the clause.

A cell that rests on a dated figure, a scale or a transitional schedule lists each of them under "Left to a person", with the amending norms whose own provisions were read for its days. `owl submit` copies that section into the pull request.

### A fact that fits two ways, and a reading not taken

- Where the text gives one rule in two forms and the standard question does not say which applies, "Choices" says which the general branch takes, and why. Article 1 of Spain's minimum-wage decrees gives one minimum by the day or by the month, "según el salario esté fijado por días o por meses": the cell's general branch takes the month, and the day is an exception on the local fact `byDays`.
- Where the topic does not fix a fact the answer turns on, the cell takes one and says so under "Choices" and under "Left to a person". Spain's digital nomad visa cell takes the standard applicant to be abroad, applying for the visa, since the topic does not say where the applicant is.
- A reading that the cell does not take goes under "Choices", with why, and the point goes under "Left to a person". Spain's voting-age cell, for the days before the electoral law of 1985, gives the reading under which a voter must reach the age by the day of the vote, since the decree then in force names no day. It says why it does not take it: "The cell does not, because the decree leaves who is in the census to rules the cell could not read."
- Where the text gives two readings and neither prevails, the answer is `undetermined`, with a `human` blocker that names the point, and the notes give both readings, as [Exceptions on local facts](#exceptions-on-local-facts-and-a-point-left-to-a-person) shows. Do not pick the likely reading.

### What the answer has no form for

Where the text sets something that the topic's answer has no form for, the cell leaves it out, and "Choices" says what and why. Spain's gender-quota cell leaves out the last stretch of fewer than five places of a list, which article 44 bis.2 of the electoral law asks to be as close as possible to equal numbers. What the topic's module says its version leaves out goes in the notes too, as the date of the new election does in Spain's dissolution cell. The classes of person or case that the module names for cells to encode as exceptions are not left out: each is a branch, and so is every other class to which the text gives a different answer, even one whose answer the topic has no form for, as [Exceptions on local facts](#exceptions-on-local-facts-and-a-point-left-to-a-person) says.

## The folder

The cell `ZZ/harbour:labor.minimum-wage` is in `OWL/World/ZZ/Harbour/Cells/LaborMinimumWage/`. The jurisdiction's folder follows its id: the code, with each hyphen a folder break, then the part after the slash in upper camel case, so `US-WA/seattle` is `OWL/World/US/WA/Seattle/`. Then come `Cells/` and the topic id in upper camel case, split at dots and hyphens.

Each Lean file is a module named after its path, and the three share one namespace, the path of the folder with dots, here `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage`.

| File | Module | Imports |
| --- | --- | --- |
| `Local.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Local` | the topic's module |
| `Encoding.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Encoding` | its `Local` |
| `Cases.lean` | `OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Cases` | its `Encoding` |

In every cell here, a Lean file opens with its imports, then a module comment, `/-! … -/`, that says what the file holds and, for Zedland and Harbour City, that the law is invented, then `namespace` and the namespace. Each declaration has a doc comment, `/-- … -/`, and the file ends with `end` and the namespace. `Encoding.lean` and `Cases.lean` open `OWL` and the topic's namespace, as `open OWL OWL.Topics.Labor.MinimumWage.V1`. Lines are 100 characters or fewer ([style.md](style.md#lean)).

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

Several requirements that the answer treats alike may be one fact: Spain's digital nomad visa cell has one local fact, `unmet`, for an applicant who fails any of five requirements of articles 62.3 and 74 ter, since the answer is the same whichever fails.

### `NOTES.md`

The notes have a title, for Zedland and Harbour City a line saying that the place and its law are invented, and five sections. `OWL/World/ZZ/Harbour/Cells/LaborParentalLeave/NOTES.md` is a short one, and `OWL/World/ES/Cells/LaborParentalLeave/NOTES.md` a long one. `owl submit` copies "Choices" into a new cell's pull request, and "Left to a person" into the part "What could not be checked", in a refresh or an amendment too, so write both sections for the person who reads the pull request.

- **What the text says**: each provision the cell rests on, with its versions, the words that matter quoted, and what it says; the provision behind the cell's first day; and each clause that gives a version its day. End with the provisions near the topic that change no part of the answer, one line each with the reason, so that a reader sees they were read, under a line such as "These are near the topic and change no part of the answer:". A suspension, a request that the holder resolves, and an act that follows the choice, such as its publication, are often among them. A provision that gives a class of person or case a different answer is never among them: the class goes under "Classes".
- **Classes**: every class of person or case to which a provision gives a different answer to the topic's question, one line each: the versions and the provision, the class in the text's words, the answer the text gives it, and the branch that gives that answer, in backticks. The provisions are all those that the cell's searches find in the mirror and that answer the question for some class, whether or not the standard answer rests on them. Each class the topic's module names has a line too: with its branch, or with the provision read and the words "the text gives this class no different answer"; where the module names none, a line says "The topic's module names no class." Where the provisions give no class, the section says so in one line that names the provisions read and says "no provision read gives a class a different answer". The `classes` check reads the section, in the form below.
- **Choices**: each decision, as [Decide before you encode](#decide-before-you-encode) says; then each branch and what it answers, each outcome that is not determined and why, each precedence and each overlap left open, and each reading of the text that is the cell's own. Arithmetic drawn from quoted provisions is written out here, with the provisions it rests on, as the number of provinces in `OWL/World/ES/Cells/GovLegislatureSelection/NOTES.md`.
- **Searches**: numbered, each with where it looked, at which commit, for which words, and what it found, the hits read and set aside included. The encoding's searches say the same. The list also holds the searches for provisions that answer the topic's question for some class of person or case, as [find-sources](../skills/find-sources/SKILL.md) says, each with the classes it found, or none.
- **Left to a person**: each point the text leaves to a person's judgment; each gap, with what it waits for; each reading that is the cell's own and that another reader could take otherwise; each dated figure, scale or transitional schedule the cell rests on; and what could not be checked. End it with two lines, as most of Spain's cells do: where the mirror holds a publisher's consolidated texts, that it does not hold the official editions and the cell could not compare them; and that the cell uses the days the mirror dates each wording, save where the notes say otherwise. Where the publisher merges a correction of errors into its consolidated text without showing it as a change, as Spain's does, the first line says too that the figures were not checked against a correction.

"Classes" is a Markdown list, which the `classes` check reads against the branches of each version ([docs/ci.md](ci.md#the-checks-that-read-the-lints-report)). An item with items under it is a heading, such as "The classes the topic names:", and a paragraph is free; every other item is a class line. A class line holds for the period it opens with: "From 1 July 2022", "Since 2022-07-01", "Until 30 June 2026", "Before 1 January 2001", "In 2025", "From 1 July 1990 to 31 December 2014" or "In each version". One that opens with none holds for the period its nearest heading opens with, and with none there, for every version. The line names in backticks the branch that answers its class, an exception or a general branch, and that branch is one of each version the line holds for; a branch of fewer versions is followed by its own period, as in "`apprentice` from 1 July 2026". A name in backticks after "on", as in "`spouse`, on `married`", and each name joined to it by a comma, "or" or "and", is a local fact, and a name that no branch has, such as `human`, is not read. A line that names no branch says one of the three sentences above. Every exception of every version is named by a line that holds for that version. Nowhere do the notes say that a class is "not encoded", that the cell "does not encode" it, that it was "not asked" about, or that the cell "asks no fact" on it: the check refuses those words. `OWL/World/ZZ/Cells/LaborMinimumWage/NOTES.md` shows the form.

A fact that someone read outside the mirror, such as in the official gazette, is never cited. The notes may say who read it, where, and what it showed, as `OWL/World/ES/Cells/TaxVatStandardRate/NOTES.md` does, and the days it bears on stay a gap until the mirror holds the text.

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

A version cites each provision in the wording in force on the version's first day, with one exception: a version that starts on the effect day that a norm's own words give, as [The day a wording starts](#the-day-a-wording-starts) says, cites the wording that norm wrote, with the clause that gives the day. A new version is needed when the answer changes, or when the words a citation quotes change or move to another provision. A later wording of a cited provision that keeps the quoted words needs no new version, and the notes say that the words stayed: Spain's age-of-majority cell, `OWL/World/ES/Cells/CivicAgeOfMajority`, cites article 9.1 of the Civil Code in its wording of 1974 until the version that starts in 2021, across seven later wordings of the article that left the sentence as it was.

The words a publisher shows can lag behind a repeal that the mirror holds. The repealing provision of Spain's Penal Code of 1995 took the words «activo y» out of article 137 of the electoral law from 24 May 1996, and the publisher's wording of article 137 kept them until 6 July 2021. Spain's voting-exclusions cell follows the repeal, and its notes say so under "Choices" and "Left to a person".

Some versions of a provision in the mirror are markers. A marker is a snapshot whose `status` is `not-held`, with no title and no text: the mirror records the provision's wording as not held from the marker's date until the provision's next version, and the norm's record says why, such as that the publisher's page does not say which wording was in force on those days, or that a correction of errors or a later change reached a wording from the gazette's first publication. A cell cannot cite a marker. A version that cites the wording before a marker ends the day before the marker's date, and the quote check flags one that runs on past it. The answer for the days a marker covers, and for those of a version that the norm's record lists as left out, is `undetermined`, with a `gap` blocker that names the norm, the provision and the days, and the notes give the record's reason, as [find-sources](../skills/find-sources/SKILL.md) says. Section 6 of Zedland's Archives Act, in the mirror from its commit 8fda205, has a wording from 1 July 2024, a marker from 1 July 2025 and a wording from 1 January 2026: a version that cites the wording of 2024 ends on 30 June 2025, and one that starts between 1 July and 31 December 2025 cites neither wording of section 6. Article 599 of Spain's Judiciary Act has a marker from 6 to 21 August 2024, so Spain's apex-court cell has a version of its own for those days, whose parts that rest on article 599 are a gap that names the wording of those days.

A snapshot whose front matter gives `first_published: true` holds a wording from the official gazette's first publication, not from a consolidated text. The mirror holds the wording as printed from the norm's first day until the provision's next version: a marker or, in a text imported by hand, the wording that an amending norm printed. That later wording gives `first_published: true` too, and the mirror holds it from the day the amending norm gives for it. In article 127 of Cuba's Constitution, the mirror holds the wording of 2019 from 10 April 2019 and, from 18 July 2025, the one that a reform law printed. Where a correction of errors corrected the provision, the mirror has a marker from the norm's first day and may then hold a corrected wording, from the day the correction was published: the text first published with the replacements the correction prints, which the gazette never printed in one piece. It gives `first_published: true` too, and its `gazette` links the correction. A cell quotes a corrected wording as any other, but never quotes words that the norm's cut entry lists as differing from the printed page. The notes call each of these the wording "from the gazette's first publication, with any correction of errors; the publisher's record lists no later change naming the provision", never the wording in force, and say what it shows and what it does not: from its own date until the provision's next version, the publisher's record of the norm lists no later change that names the provision, and a change by a norm that does not name it would not show. Such a wording may carry a determined answer, as a consolidated text may, on two conditions: that note in "What the text says" or "Choices", and one line under "Left to a person" that names the provision and the days. A day that a marker covers stays a gap.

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

The Act lets an apprentice be paid less "where reasonable" and says no more, so the apprentice's answer is `undetermined`, with a `human` blocker that cites the provision and names the standard. Where the text gives two readings and neither prevails, the blocker names the point and the notes give both readings: Spain's apex-court cell leaves to a person of whom the three fifths of article 599.1.1.ª of the Judiciary Act are counted, and its cell for citizenship by birth whether the Constitution's repeal of «cuantas disposiciones se opongan» took away a condition of the Civil Code.

Where two exceptions apply and the text says which prevails, a `Precedence` entry cites it, as `agricultureFirst` does. Where the text says nothing, the answer is Core's `conflict` gap, as for an apprentice who is also a share fisher in Harbour City. [Two exceptions for one person](#two-exceptions-for-one-person) says how to write each.

A local fact can also come from the standard facts. In `OWL/World/ZZ/Cells/LaborAnnualLeave/Encoding.lean`, `Local` has the worker's age, an exception has `applies := fun _ l => l.age < 18`, and the cell has `fromStandard := fun f _ => { age := f.age }`.

A condition that stops only a class of cases is an exception on a local fact, and the standard question stays in the general branch. Article 134.6 of Spain's Constitution makes a proposal that would raise the budget's credits or lower its revenue need the Government's consent, and the standard question does not say whether a proposal would. From `OWL/World/ES/Cells/CivicDirectDemocracy/Local.lean`:

```lean
structure Local where
  /-- Whether the proposal would raise the budget's credits or lower its revenue, in the terms of
  article 134.6 of the Constitution. -/
  budgetary : Bool
  deriving DecidableEq, Repr
```

The exception `government-consent` applies when `l.budgetary` holds, and `fromStandard` makes it false. Such an exception may carry a blocker of its own. Spain's parental-leave cell gives the pay of a parent above the yearly ceiling as an exception, `above-ceiling`, with a gap for the budget laws that fix the ceiling. Spain's gender-quota cell gives a list for a constituency of fewer than five seats as an exception, `menos-de-cinco`, with a `fact` blocker that names what the answer turns on. From `OWL/World/ES/Cells/GovLegislatureGenderQuota/Encoding.lean`:

```lean
/-- The number of places on a list for fewer than five seats, on which the proportion turns. -/
def places : Blocker :=
  .fact "the number of places on a list for a constituency that fills fewer than five seats, for \
    which article 44 bis.1 of the electoral law asks a proportion of women and men as close as \
    possible to equal numbers"
```

Where a foreign law decides, the point is a `fact` blocker in the same way, since Core has no target for a foreign law: Spain's age-of-majority cell names "the person's nationality, whose law article 9.1 of the Civil Code makes govern their capacity".

A cell has an exception for every class of person or case to which the law gives a different answer to the topic's question, in every version the cell covers. The classes come from every provision that the cell's searches find in the mirror and that answers the question for some class, whether or not the standard answer rests on it, so a cell cannot leave a class out by not citing its provision: the class's branch cites it. The classes a topic's module names, such as those it says cells encode as exceptions, are examples and not a closed list, and each has a line under "Classes", with its branch, or with the provision read and the words "the text gives this class no different answer". The naturalisation topic names spouses, refugees, people born in the jurisdiction and nationals of favoured countries. Article 22.2 of Spain's Civil Code as worded from 7 January 1991, which Spain's naturalisation cell cites, gives one year of residence to six classes, of which the topic names two, one born in Spain and a spouse; the other four are one who did not opt in time, a ward of a Spanish citizen or institution, a widow or widower of a Spaniard, and one born abroad to a parent Spanish by origin. Article 20 as worded in 1975 gives five years to one who rendered «señalados servicios» and two to a foreigner adopted as a minor by Spaniards, which the topic does not name at all. The cell needs an exception for each of them, on a local fact that is false for the standard applicant, in each version whose wording gives it. Where a later wording widens a class, what it adds is a local fact of its own, so that the versions before it do not give it the class's answer: the wording of article 22.2 c) of 3 September 2021 adds the «curatela con facultades de representación plena».

A class whose answer the cell cannot state is still a branch, with the blocker that the readings above give it: a `human` blocker where the text gives two readings or leaves the answer to a person, a `gap` where the answer rests on a text the mirror does not hold, and, where the topic's answer has no form for it, a `human` blocker that says the text gives an answer the cell cannot write, as in [An answer the text gives and a cell cannot write](#an-answer-the-text-gives-and-a-cell-cannot-write). It is never left to the general branch, which would give it the standard answer.

Only what does not answer the topic's question stays out of the encoding: the other conditions the text sets, such as the conduct, the year of marriage and the oath that Spain's Civil Code asks of an applicant for naturalisation, and the other routes to the same end, such as its carta de naturaleza and its options. The notes name each, and say that it does not answer the question.

No pull request that writes or changes a cell, whether a new cell, an amendment or a refresh, leaves a class marked "not encoded". A class the cell cannot state is a branch with its blocker, as above, so "Classes" gives every class its branch ([NOTES.md](#notesmd)). The mark "not encoded" is only for a reader's list, where a class has no branch, and for the notes of a cell merged before this rule, until the amendment that gives the class its branch: the `classes` check fails any pull request that changes such a cell's own files while its notes keep the mark or have no "Classes".

### Two exceptions for one person

Two exceptions that can apply to one person need a precedence entry that cites the text, or conditions that exclude each other. Otherwise the answer for that person is Core's `conflict` gap. Write the precedence even where the two give the same figures: Spain's working-hours cell ranks workers under eighteen over night workers, citing article 6.2 of the Workers' Statute, which keeps them out of night work. From `OWL/World/ES/Cells/LaborMinimumWage/Encoding.lean`:

```lean
/-- 2026: article 4.1 gives the short contract the article 1 figure together with its own parts,
so its figure prevails over the daily one. -/
def shortOverDays2026 : Precedence :=
  { prevails := "short-contract", over := "by-days", basis := [short2026] }

/-- 2026: article 4.2 fixes the hourly minimum of a domestic employee who works by the hour and
lives out with no condition on how the salary is fixed, so its figure prevails over the daily
one. -/
def domesticOverDays2026 : Precedence :=
  { prevails := "hourly-domestic", over := "by-days", basis := [domestic2026] }
```

Where the text ranks nothing, conditions written to exclude each other say which exception applies: Spain's naturalisation cell writes `applies := fun _ l => l.spouse && !l.bornHere` and `fun _ l => l.iberoamerican && !l.bornHere && !l.spouse`, in the order of the shortest period first. Where neither is written, the overlap stays a conflict, the notes say why, and a case pins it. From `OWL/World/ES/Cells/LaborMinimumWage/Cases.lean`:

```lean
/-- A domestic employee by the hour on a short contract: article 4 does not say which figure
prevails, so the answer is Core's conflict gap. -/
theorem short_domestic_is_a_conflict :
    (cell.fire june2026 { byDays := false, shortContract := true, hourlyDomestic := true }).1 =
      "conflict" ∧
    isPartial
      (cell.fire june2026 { byDays := false, shortContract := true, hourlyDomestic := true }).2 =
      true := by
  and_intros <;> rfl
```

Where two clauses each yield to the other, take the reading under which both apply to someone, and say so under "Choices" and "Left to a person". Two sentences that would otherwise cover the same days are read as two periods in a row where reading them together would leave the first with no effect, as Spain's judge-selection cell reads transitional provision 36. Where neither reading leaves a provision with no effect, the overlap is undetermined, with a `human` blocker that names it.

### An answer the text gives and a cell cannot write

The lint lets a cell write an age, a period or an amount only as a literal, so a cell cannot work out an answer that the text gives by a calculation, such as an age that turns on the year in which another age is reached. Write every answer that can be stated with literal values as exceptions on local facts, and leave only the rest to a `human` blocker whose text, and the notes, say that the text gives the answer. Spain's pension-age cell shows each part:

- Where the law sets an age by date of birth, the cell uses Core's `Cohorts`, with one exception for each class of person, on conditions that exclude each other: here, the age at which a career starts and the year of birth.
- The notes give the working for each window of dates of birth, and say how the windows were worked out, so that a reader can work them out again.
- The reading that makes the working possible, that the table's year is the year in which the age is reached, is stated under "Choices" and under "Left to a person".
- People for whom the table has no row stay a `human` blocker of their own, apart from the one for answers the cell cannot write.

From `OWL/World/ES/Cells/LaborPensionAge/Encoding.lean`:

```lean
/-- The age for a career that starts at 53 or later, which the cell does not write. -/
def working : Blocker :=
  .human fifteen "un período mínimo de cotización de quince años"
    "A career that starts at 53 or later has fifteen years paid in only after 67, the highest age \
    of article 205.1 a) and of every row of the table, so the pension starts at the age at which \
    fifteen years are paid in: the age at which the career starts, plus fifteen years. That is one \
    age for each age at which a career starts, and a cell writes an age only as a literal. Core \
    has no kind for an answer the text gives and a cell cannot write, so `human` stands in for it."
-- …
/-- A career from 27, by date of birth. -/
def ages27 : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1948, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 65 }, basis := [entitled, counting, gradual, table] },
-- …
/-- A career from 27: 38 whole years paid in by 65. -/
def career27 : Exception Local Answer :=
  { name := "career-from-27"
    summary := "A person born in 1948 or later who has paid in since 27."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 27 && 1947 < l.born.year
    outcome := fun _ l =>
      .determined { men := ages27.outcome l.born, women := ages27.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }
```

Its cases pin both sides of every window's edge. A sum that the text makes and the lint cannot write, such as two extensions of a leave that add up, stays the `conflict` gap, and a case pins it, as in Spain's parental-leave cell.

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

Where the topic's module does not say what silence on a part means, the part is `noRule` with the searches, and "Choices" says so. `notApplicable` is not a kind of silence: the text, or the topic's module, has to say that the thing does not exist here. It takes one sentence that says what does not exist, then at least one citation, of the text that says so or that sets up what exists instead, as for the upper chamber in `OWL/World/ZZ/Cells/GovLegislatureStructure/Encoding.lean`:

```lean
              upper := .notApplicable "The Assembly has a single chamber." [a20] }
```

Where no text read says that there is one chamber, there is nothing for it to cite, and the part is `noRule`.

A text that is evidence, such as the inviolability of a head of state, does not make an empty list: a list of ways to remove a holder is empty only where the text rules removal out in so many words, and otherwise the answer is `noRule`, with the text kept as evidence, as in Spain's cell for the removal of the head of state.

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
  and_intros <;> rfl
```

### A delegated answer, and an interaction record

From `OWL/World/ZZ/Cells/CivicAgeOfMajority/Encoding.lean`: from 2026, Zedland leaves the age of majority to each city.

```lean
/-- From 2026: each city sets the age for the persons domiciled in it. -/
def leftToCities : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 } }
    general :=
      { name := "left-to-cities"
        summary := "Any person domiciled in a city, whichever it is."
        basis := [s4cities]
        outcome := fun _ _ => .delegated .below [s4cities] }
    exceptions := [noCity] }
```

The section leaves the age to each city for the persons domiciled in it, and to no one for a person domiciled in no city, so that person is the exception `no-city`, which answers `noRule` with the searches.

The target is written where it is used: `.below` for every tier below, `.tier "ZZ/harbour"` for one of them, or `.body` with an actor for a body of the jurisdiction, such as `.body .legislature`, or `.body (.other "Agricultural Wages Board")` for a body that Core's list of actors does not name.

Delegate the whole answer only when the text leaves all of it to the tier or body. Spain's Constitution, article 57.3, has the Cortes Generales provide for the succession to the Crown once every line called by law is extinct, and says nothing itself of how the next holder is chosen, so the exception in `OWL/World/ES/Cells/GovHeadOfStateSelection/Encoding.lean` answers `.delegated (.body .legislature)`. Where the text fixes some parts of the answer itself and leaves the others to a tier or body, the answer is `.determined` and only the parts it leaves are `.delegated`, each with its own citation, as in [an answer in parts](#an-answer-in-parts). A clause that leaves "the other matters" of a subject to a law is a delegation of those matters, not silence.

A part that the text leaves to a law not yet made is delegated, not a gap: the text says who makes the rule ([core.md](core.md#the-government-topics)). Spain's ombudsman and direct-democracy cells answer so until the first day the mirror dates the organic law that each waits for. A part that a law in force governs, which the mirror does not hold, is a gap, not delegated: Spain's cell for the chief prosecutor has a gap for the Statute of 1926 until the Organic Statute of 1982 came into force.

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

### A text the mirror does not hold

A gap is for a part of the answer that the texts the mirror holds leave open. A law in force on a day that the mirror does not hold, and that could change the answer, is a gap that names it, for the part it governs. A text that might add to an answer the texts held already give whole is not a gap, and the notes say why: article 90 of Spain's VAT law gives the rate in full, so the regimes of the Basque Country and Navarre that article 2 names are no gap; the Constitution settles each pair of offices in the incompatibility cell, so the laws on incompatibilities are none either.

- **Name a law only from a text read in the mirror**, such as a later law's repealing provision or a norm record of the manifest, and say for which days it applies: "so far as it was in force", "before 6 June 1981".
- **Where no text read names it**, the gap says what is missing and for which days, as Spain's minimum-wage cell does for "the Real Decretos by which the Government fixed the salario mínimo interprofesional, under article 27.1 of the Workers' Statute, for each day from 13 November 2015 to 19 February 2026, which the text mirror does not hold".
- **Where no text read gives the day a law came into force**, the gap names the law and that day, and a gap for the law itself starts on the law's own date. Spain's parental-leave cell waits for "the day the Ley 9/2009, de 6 de octubre, … came into force", and its apex-court cell starts its gap for the Organic Law 1/1980 of 10 January on 10 January 1980.
- **Name exactly what is missing**: a gap's words say which part waits for which text, no more.
- **Cells that wait for the same text use the same words**, copied from the first cell that wrote them, so that a query finds every cell that waits for it. Spain's cells on the structure and on the selection of the legislature both wait for the Statutes of Autonomy in these words, from `OWL/World/ES/Cells/GovLegislatureStructure/Encoding.lean`:

```lean
/-- The Statutes of Autonomy, which make each Autonomous Community and set its designation. -/
def statutes : Blocker :=
  .gap "the Statutes of Autonomy, which make each Autonomous Community and set how it designates \
    its Senators under article 69.5 of the Constitution, and which the text mirror does not hold"
```

A later law may replace a regime without amending the words of the text the mirror holds, so that the publisher's consolidated text still shows the old regime. Where a text read shows that it did, the part it governs is a gap that names that law, for the days from its change until the mirror holds a wording to cite. Where a text the mirror holds shows that a provision of another law was in force on those days, the cell reads that law's own additional and transitional provisions, which a consolidated text does not show. From `OWL/World/ES/Cells/GovPartiesPluralism/Encoding.lean`, a gap that names four laws, each from a repealing provision read in the mirror, and the days of each:

```lean
/-- The law on parties in force before the Organic Law 6/2002, the public order law's articles
in force before 6 June 1981, and the Penal Code in force before 24 May 1996, which the text
mirror does not hold. -/
def earlier : Blocker :=
  .gap "the Law 54/1978 of 4 December on Political Parties and the articles of the Law 21/1976 \
    of 14 June then in force, which the repealing provision of the Organic Law 6/2002 names; \
    before 6 June 1981, the Law 45/1959 of 30 July on Public Order, whose articles 25 to 51 the \
    repealing provision of the Organic Law 4/1981 repeals from that day; and, before 24 May \
    1996, the Penal Code published by the Decreto 3096/1973 of 14 September, so far as each was \
    in force, which the text mirror does not hold"
```

Ask for each missing text that the mirror could hold, as [find-sources](../skills/find-sources/SKILL.md) says.

### A count that turns on facts the texts do not give

Where the law fixes a number by a rule and facts that the texts do not give, such as so many seats for each province, the answer is undetermined, with blockers that name what is missing, and not `noRule`: the text does give the rule. From `OWL/World/ES/Cells/GovLegislatureStructure/Encoding.lean`, the Senate's seats from 1985:

```lean
              upper :=
                .determined
                  { seats := .undetermined [provinces, statutes, census]
                    term := .determined { term := some { count := 4, unit := .year } } [c69term] }
```

`provinces` and `statutes` are gaps for the norms that fix which the provinces are and for the Statutes of Autonomy, and `census` is a `fact` blocker for the population of each Autonomous Community, by which article 165.4 of the electoral law counts the Senators it designates. Arithmetic that the quoted provisions allow is written out in the notes, with why it does or does not settle the count, as the number of provinces that article 162 of the electoral law gives.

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

A kind is searched for only where every law in force that could hold it was read. Where a law in force on those days is not in the mirror, the kind can be neither found nor searched for, and an answer cannot say that a law was not read: the whole answer for those days is undetermined, with the gap that names the law. Spain's pluralism cell answers so until 28 June 2002, with the gap `earlier` above, and its voting-exclusions cell until 23 May 1996, with a gap for the Penal Code of 1973.

### Procedures

Where a topic answers with Core's steps ([core.md](core.md#decisions-made-in-core-v0)), these readings hold:

- **An act the text obliges, and which chooses nothing, is not a step**: the head of state's sanction or promulgation, a decree that declares what a vote decided, a communication, a signature, a publication, an oath, the taking of office, a bureau's admission of what meets the requirements. The exception is the act the topic asks about: where the head of state appoints on a body's proposal, the appointment is the last step even when the proposal binds, as core.md says.
- **A consultation** is a body, other than the one that decides, that the provision setting the act requires to be heard, to report or to deliberate before the act, and whose view does not bind. The word the text uses, «oído», «previo informe», «previa deliberación» or «audiencia», does not decide it; those three conditions do. Spain's cell for the chief prosecutor writes «oído el Consejo General del Poder Judicial» as `.consultation .judicialCouncil`, and its dissolution cell writes the Council of Ministers' deliberation before a dissolution as a consultation of the `cabinet`.
- **Not a consultation**: the hearing of the person the act concerns, such as a candidate, a holder or the promoters; a report or a draft prepared inside the file by or for the deciding body itself, such as a committee's report to its own chamber; an admission; a request; and any step whose result binds, such as a proposal the decider cannot depart from, a required favourable report, an agreement or a vote, which go to the field the topic has for them, or to the notes. Spain's apex-court cell lists such hearings, reports and admissions under "Choices".
- **Two texts that set different requirements for the same act** both apply, where meeting one does not break the other, and the cell does not judge which is valid. Spain's amendment cell gives the new Senate's ratification of an amendment the majority of all its members that article 159 of the Senate's Standing Orders sets, since a vote that meets it also meets article 79.2 of the Constitution. Its apex-court cell applies both article 16.1 of the Organic Law of the Constitutional Court, under which the Senate elects among the candidates that the regional assemblies present, and the Senate's Standing Orders, under which each parliamentary group may present candidates.
- **A majority the text does not define**, such as «mayoría simple», is read through the provision that sets the ordinary rule for that body, and the notes say that it is the cell's reading. Spain's cells read the chambers' «mayoría simple de los miembros presentes» with article 79 of the Constitution: more than half of the members present, `{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }`, with a quorum of more than half of all the members. Spain's amendment cell reads a chamber's majority that the Constitution states as a fraction above one half, with no base, as a share of all the chamber's members. Where the texts read support two bases, as for the three fifths of article 599.1.1.ª of the Judiciary Act, the base is a `human` blocker, as [above](#exceptions-on-local-facts-and-a-point-left-to-a-person).
- **A period that a lower text restates** keeps the unit of the higher text. Where the Standing Orders count «en días hábiles» a period that the Constitution or an Act sets, cite the higher text alone, with `Period.unqualifiedDay`. A period in working days, where no text read says which days those are, stays out of the steps: it goes in the notes and under "Left to a person". Do not borrow a counting rule from another field of law.
- **A body that Core has no actor for** is `.other` with a run of the text's own words, as short as names it: `.other "Diputación Permanente"` in `OWL/World/ES/Cells/GovEmergencyPowers/Encoding.lean`:

```lean
/-- The Congress's standing committee authorises, by its Standing Orders' majority and quorum. -/
def committeeVote : Step :=
  .vote (.other "Diputación Permanente") [majorityOfPresent] [majorityOfAllMembers]
```

- **Removals**: a way to remove a holder ends the holder's time against the holder's will ([core.md](core.md#the-government-topics)). A suspension is not one, and neither are a resignation or the holder's own request, the end of a term, death or a renunciation. An age at which the holder must leave is the tenure's `retirement`, and an end that comes with another actor's term is its `endsWith`, as for Spain's chief prosecutor, whose term ends with the Government's.
- **Instructions**: words that frame an office's work are not an instruction to its holder, and a request that the holder resolves is not an instruction either. Spain's cell for the chief prosecutor reads so the «directrices de política exterior emanadas del Gobierno», within which a unit of the service works, and the Government's «solicitud», which the Fiscal General resolves.
- **Bodies kept on for a time**: a cell answers for the bodies that the text sets up from its first day. Bodies that a transitional provision kept until they were replaced, such as the chambers that approved Spain's Constitution, go in the notes.

## Cases

A case is a theorem in `Cases.lean`, about what the cell answers, proved `by and_intros <;> rfl`; the lint refuses `decide` where that proves it ([below](#how-a-case-is-proved)). Its doc comment says what it tests, and its name, in snake case, says what it proves. From `OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean`:

```lean
/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard worker gets the statutory rate, and the case pins the amount. -/
theorem standard_worker_gets_statutory_rate :
    (cell.answer june2026 standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl
-- …
/-- The first day of coverage already has the statutory rate. -/
theorem first_day_of_coverage_gets_statutory_rate :
    (cell.standard { year := 2026, month := 1, day := 1 }).1 = "statutory-rate" := by
  and_intros <;> rfl

/-- The day before coverage is a gap, never a guess. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.answer { year := 2025, month := 12, day := 31 } standardWorker) = true := by
  and_intros <;> rfl
-- …
/-- The case names the branch it expects to fire, and the apprentice rate is left to a person. -/
theorem apprentice_needs_a_person :
    (cell.fire june2026 { apprentice := true, sector := .general }).1 = "apprentice" ∧
    (cell.fire june2026 { apprentice := true, sector := .general }).2.isDetermined = false := by
  and_intros <;> rfl
```

- `cell.standard d` answers the topic's standard question on the date `d`. Its `.1` is the name of the branch that fired, and its `.2` the outcome.
- `cell.fire d l` does the same for local facts `l`, written out field by field.
- `cell.answer d f` is the outcome for the topic's facts `f`, and `.value?` is `some` answer when it is determined. It is `none` for every other outcome, so a case that says `none` does not say which: compare the outcome itself, as `cell.standard { year := 2026, month := 3, day := 1 } = ("no-city-leave", .noRule searches [])` does in Harbour City's parental leave.
- Outside the dates the cell covers, the branch is `outside-coverage`, an undetermined answer with a gap.
- `blockersOf`, `isPartial` and `humanPoints` say what stands in an outcome's way ([core.md](core.md)).
- A case that compares a whole outcome, with its citations, as `(cell.standard d).2 = .determined … [s3, s3fr]`, is proved by `and_intros <;> rfl` like any other.
- `Cases.lean` may declare `def` and `abbrev` as well as `theorem`, such as the date `june2026` above.

The cases check wants at least 5 cases of the author's, and a case for every branch or exception that gives a determined answer: one that evaluates the cell on a date of that branch's version and names the branch, as the first-day case above does, or pins an amount the branch gives, as the standard-worker case does ([ci.md](ci.md#the-checks-that-read-the-lints-report)). Write one for the standard question, each exception and each boundary, such as the first day of each version and the day before the cell's first day. [write-cases](../skills/write-cases/SKILL.md) says which cases a cell needs beyond those, so that a change to the encoding fails one.

### How a case is proved

Write `by and_intros <;> rfl`. `and_intros` splits a statement at each `∧`, and `rfl` proves each part by working out both sides and finding them the same. The lint refuses any other proof of an equality, or of equalities joined by `∧`, in a cell's cases and in a review's.

`by decide` and `by decide +kernel` are only for a statement with a part that `rfl` cannot prove: a negation `¬`, `≠`, a disjunction `∨`, an implication `→`, or an order such as `<`. Give such a part a case of its own, so that the equalities beside it keep the first form. Where the plain `decide` runs out of recursion on long texts, write `decide +kernel` ([core.md](core.md#decisions-made-in-core-v0)).

**Why it matters.** An answer carries its citations and blockers with it, with all their quotes and notes. `rfl` meets the same quote on both sides, sees one name for it, and does not open it. `decide` opens every text and compares it letter by letter, and its work grows with about the square of the text's length, again in every case. The cases of Spain's dual citizenship took 122 s and 8.3 GB under `decide +kernel`, and 0.6 s and 0.44 GB under `and_intros <;> rfl`. Three such cells broke the build of `main` from 18 to 22 December 2026.

Wrong, and refused by the lint, since both parts are equalities:

```lean
theorem apprentice_needs_a_person :
    (cell.fire june2026 { apprentice := true, sector := .general }).1 = "apprentice" ∧
    (cell.fire june2026 { apprentice := true, sector := .general }).2.isDetermined = false := by
  decide +kernel
```

Right, the same statement with the other proof:

```lean
theorem apprentice_needs_a_person :
    (cell.fire june2026 { apprentice := true, sector := .general }).1 = "apprentice" ∧
    (cell.fire june2026 { apprentice := true, sector := .general }).2.isDetermined = false := by
  and_intros <;> rfl
```

Right too, since `rfl` cannot prove a negation:

```lean
theorem apprentice_rate_is_not_the_statutory_one :
    ¬ (cell.fire june2026 { apprentice := true, sector := .general }).1 = "statutory-rate" := by
  decide +kernel
```

- **Never shorten a quote, a note or a gap text to make a build cheaper.** They are what the cell is for, and under the first form their length costs almost nothing.
- **If Lean stops with "maximum recursion depth has been reached"**, the case compares more at once than Lean goes into. Compare the parts of the answer in separate conjuncts, or in separate cases. If that does not help, tell a maintainer in the pull request.
- **If a file is still heavy**, slow to build or large in memory, with every case in the first form, leave the texts and the cases as they are and say so in the pull request ([ci.md](ci.md#the-memory-a-module-may-take)).

## A review

A review is a second reading of a merged cell, in a folder of its own under the cell's `reviews/`, named after the issue that assigned it. It holds `review.toml`, the record of the reading under the contract [`review/1`](../tools/schemas/README.md#review1-a-reviews-record); `Cases.lean`, the reader's blind cases that hold; and `NOTES.md`. `owl review` writes the folder, and [skills/cross-read-cell](../skills/cross-read-cell/SKILL.md) gives the steps.

The review's `Cases.lean` is in the cell's namespace and imports the cell's `Encoding`, as the cell's own cases do, and its names are new. The reader writes the cases before reading the encoding, so a case uses only the topic's names, the cell's `cell` and the facts of its `Local.lean`, and writes out any citation it needs. A case may pin an answer, or compare two answers that the text makes the same. From `OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/Cases.lean`:

```lean
/-- On the day the Act's section 3 comes into force, the standard worker gets 12.50 an hour. -/
theorem rate_when_the_act_begins :
    (cell.answer { year := 2026, month := 1, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl
-- …
/-- Section 4 does not apply to an agricultural worker, so an agricultural apprentice's minimum
wage is left to the board as well: the answer is any agricultural worker's. -/
theorem board_sets_an_agricultural_apprentice_rate :
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := true, sector := .agriculture }).2 =
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := false, sector := .agriculture }).2 := by
  and_intros <;> rfl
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

The reader also lists, under "Classes" in the review's `NOTES.md`, every class of person or case to which a provision gives a different answer to the topic's question, from the provisions the reader's own searches find as well as those the cell cites, with the branch that answers it, or "not encoded" where the cell has none. A class with no branch is a finding, even where the cell's notes name it, and the reader takes it up as [cross-read-cell](../skills/cross-read-cell/SKILL.md) says.

Once a review is merged, its cases are built with the cell. A refresh or an amendment that makes one of them false takes it out of the review's `Cases.lean`, with its doc comment, and adds a `[[superseded]]` table for it at the end of the review's `review.toml` ([`superseded`](../tools/schemas/README.md#superseded)): its name, its statement as it stood, on one line as `owl review <cell id> --assignment <n> --score` writes it, the reason, and the pull request's number. Where a refresh or an amendment adds a field to the cell's `Local`, it adds that field to each literal of `Local` in every merged review's `Cases.lean`, with the value the standard question has for it, the one the cell's `fromStandard` gives, and changes nothing else in the review: no statement, no doc comment, no other definition, no other file. The cases then say what they said, of the same person, and the build proves that they still hold. It renames, retypes and removes no field that a review's literal writes. Where a new class can be a new value of a fact the cell already has, an enumerated one, prefer that: it touches no review. Beyond the cases it moves and the fields it adds, a refresh or an amendment changes nothing in a review and rewords no case. A pull request that moves a case is flagged for a person, and the ledger puts the cell back at `L1` until a reviewer reads the difference. A review has no `superseded` until a later change to the cell moves one of its cases out, and only an amendment or a refresh may add it. [amend-cell](../skills/amend-cell/SKILL.md) gives the steps of an amendment.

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
| A proof such as `by rfl`, `:= rfl` or `simp` | `[tactic]` or `[proof]` | `by and_intros <;> rfl` |
| `by decide` for an equality, or for equalities joined by `∧` | `[proof]` "a case that is an equality, or equalities joined by `∧`, is proved by `by and_intros <;> rfl`, not by `decide`" | `by and_intros <;> rfl`, with every text as it is ([How a case is proved](#how-a-case-is-proved)) |
| `cell.toml` that says another first day, topic, version or needs than `def cell` | `[toml]` | The same in both |
| `import` of another cell | `[import]` "a cell imports `OWL.Core`, the topics, and its own files" | A need |
| A name the cell can already see, such as `topic` | `[shadow]` | Another name |
| A name used twice, such as a review's case named like one of the cell's | `[name]` "`…` is declared twice" | A new name |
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

A case that does not hold fails: under `and_intros <;> rfl` with "Tactic `rfl` failed: The left-hand side … is not definitionally equal to the right-hand side", which shows the two sides of the part that does not hold, and under `decide` with "Tactic `decide` proved that the proposition … is false". Read the encoding and the text again before you change the case: either can be wrong.

### `owl check`

| You wrote | Check | Write instead |
| --- | --- | --- |
| A quote that is not word for word in its snapshot, or has fewer than 20 characters | `quote` fails | The words copied from the snapshot, enough of them to be found only there |
| A citation of a snapshot the mirror does not hold | `quote` fails, and says what the norm's record lists as left out of the provision, or of that version, and why | The snapshot of the wording in force on the version's first day; where the mirror holds none, the notes say so, and the provision is a text the mirror does not hold, as [A text the mirror does not hold](#a-text-the-mirror-does-not-hold) says |
| A citation of a marker, a snapshot whose `status` is `not-held` and which holds no wording | `quote` fails, and says what the norm's record lists on the marker's date | No citation of that provision for the days the marker covers: the answer for those days is `undetermined`, with a `gap` blocker that names the norm, the provision and the days, and the notes give the record's reason |
| A citation of the wording before a marker, in a version that starts on or after the marker's date | `quote` flags it for a person, and does not fail | For a version that starts on the days the marker covers, no citation of that provision, as above; for one that starts on or after the date of the wording after the marker, that wording |
| A version that cites the wording before a marker and still holds on the marker's date | `quote` flags it for a person, and does not fail, with the provision and the marker's date | The version ends the day before the marker's date, and the next starts on it |
| A citation of a wording from the gazette's first publication | `quote` gives a note, which fails nothing | The note in `NOTES.md` that [Dated versions](#dated-versions) asks for |
| Fewer than 5 cases, or a determined branch that no case exercises | `cases` fails | The missing cases |
| A figure that no quote is seen to state, as when the text gives it in words no table reads, or a sum such as the seats of two chambers | `number` flags it for a person, and does not fail | Nothing, if the figure is right: the notes give the arithmetic, and the pull request says why the flag is right |
| A change outside the cell's folder | `scope` fails | Only the cell's folder |
| A commit with no `Signed-off-by` line, or signed off by someone other than its author | `signoff` fails | `git commit -s`, as the account owner |
| Files that are not committed | `owl check` leaves them out | Commit, then check |
