---
name: encode-cell
description: Write a cell's folder, cell.toml, Local.lean, Encoding.lean and NOTES.md, from the provisions found, and make the lint and the build pass. Use after find-sources, before write-cases.
---

# Encode the cell

## When to use it

You have the provisions the cell rests on, with their exact words, and the searches for what the law does not say. [docs/cells.md](../../docs/cells.md) shows each shape a cell takes, with the file each excerpt comes from, and gives the readings that no check can decide: read the excerpts for the shapes your cell needs before you write.

## Steps

1. Decide before you write any Lean. First list the classes: every class of person or case to which a provision gives a different answer to the topic's question, in each version, with the answer the text gives it. The provisions are all those that your searches found in the mirror and that answer the question for some class, whether or not the standard answer rests on them, as step 3 of [find-sources](../find-sources/SKILL.md) says; where you have not searched for them yet, do so now. Each class is an exception, whether or not the topic's module names it, since the classes it names are examples, not the whole list ([Exceptions on local facts](../../docs/cells.md#exceptions-on-local-facts-and-a-point-left-to-a-person)). Put each class the module names on the list too: with the answer the text gives it, or with the provision read and the words "the text gives this class no different answer". Then write down each decision the cell makes, as [Decide before you encode](../../docs/cells.md#decide-before-you-encode) says: the first day the cell covers; its versions and the day each starts; each part of the answer that waits for a text the mirror does not hold; each fact the topic leaves open; each reading of the text, and each reading not taken; each pair of exceptions that can apply to one person; and what the answer has no form for. For each, write the point, the options the texts leave open, the one chosen and why. The classes go under "Classes" in `NOTES.md` and the decisions under "Choices" (step 6), and the encoding follows them.

2. Make the folder, from the first day you chose. The cell covers from the first day on which the mirror holds a wording of the provision its answer rests on ([The first day the cell covers](../../docs/cells.md#the-first-day-the-cell-covers)), or, for a cell that rests on searches alone, from the first day they speak for, such as the day the jurisdiction came into being. Harbour City's cells start on 1 January 2026, when the city was made:

   ```sh
   owl new-cell ZZ/harbour:labor.annual-leave --from 2026-01-01
   ```

   It writes the five files, `cell.toml`, `Local.lean`, `Encoding.lean`, `Cases.lean` and `NOTES.md`, in `OWL/World/ZZ/Harbour/Cells/LaborAnnualLeave/`, under the namespace `OWL.World.ZZ.Harbour.Cells.LaborAnnualLeave` ([docs/cells.md](../../docs/cells.md#the-folder)). They pass the lint except where the law goes: `Encoding.lean` names `writeTheCitation` and `writeTheOutcome`, which the lint reports until you write the law in their place. `Cases.lean` holds no case: [write-cases](../write-cases/SKILL.md) writes the cases. `owl new-cell` refuses a folder that is there already, a topic that is not defined, a jurisdiction that is not registered or has no law of its own, and one with no `SOURCES.md`.

3. Read `cell.toml`, under the contract `cell-toml/1` ([tools/schemas/README.md](../../tools/schemas/README.md#cell-toml1-a-cells-declaration)). `languages` lists the languages of the texts the cell cites: `owl new-cell` writes the languages that `jurisdiction.toml` marks as authentic, or those you name with `--language`, once for each, so keep only those the cell cites. A cell that cites none still lists one, the language of the texts it searched. `needs` lists the cell's needs, in the order `def cell` gives them (step 5). Say in `NOTES.md` why you chose the first day and the languages.

4. Write `Local.lean`: `structure Local` with a field for each fact the jurisdiction's rule turns on beyond the topic's standard facts, and an `inductive` type of the cell's own where a fact takes one of a few values. With no such fact, `Local` has no field. A need's answer is a field too, of type `Outcome Answer`. A condition that stops only a class of cases is a field of its own, and so is each class of step 1, false for the standard question, which stays in the general branch ([Exceptions on local facts](../../docs/cells.md#exceptions-on-local-facts-and-a-point-left-to-a-person)). Where a later wording widens a class, what it adds is a field of its own, so that the versions before it do not give it the class's answer.

5. Write `Encoding.lean`, in place of `writeTheCitation`, `writeTheOutcome` and the comment that explains them:
   - a `def` of type `Cite` for each citation, written out field by field, its quote copied exactly from the snapshot, at least 20 characters long. A quote too long for a line of 100 characters continues on the next line after a `\`. Quote all the words the branch rests on: never shorten a quote, a note or a gap text to make a build cheaper, since the way a case is proved makes their length cost almost nothing ([How a case is proved](../../docs/cells.md#how-a-case-is-proved));
   - a `def` of type `Blocker` for each blocker that a branch uses, with words that name exactly what stands in the way; a gap that waits for the same text as another cell's gap copies that cell's words ([A text the mirror does not hold](../../docs/cells.md#a-text-the-mirror-does-not-hold));
   - an `abbrev` for the searches that a branch or an answer rests on, and one for each need;
   - a `def` of type `Rule Local Answer` for each version, with its `inForce` dates, its general branch, an exception for each class of step 1 that its wording gives, and precedence entries if the text has them. A class whose answer the cell cannot state is still an exception, with its blocker: never leave it to the general branch. Two exceptions that can apply to one person need a precedence entry that cites the text, or conditions that exclude each other ([Two exceptions for one person](../../docs/cells.md#two-exceptions-for-one-person));
   - `def cell : Cell topic`, with the jurisdiction, the first day it covers, `Local`, `fromStandard`, the versions in order and the needs, if any.

   Give each branch a name in kebab case, a one-line summary, its basis, and the outcome the text gives: `determined` with its citations; `undetermined` with its blockers, such as a `human` blocker that cites the words and names the standard; `notApplicable`, `noRule` with its searches, or `delegated` with its target. [AGENTS.md](../../AGENTS.md#outcomes-and-blockers) says which to use, and [The shapes a cell takes](../../docs/cells.md#the-shapes-a-cell-takes) how each is written, an answer the text gives and a cell cannot write and a procedure's steps among them. Never pick the likely reading of an open text.

6. Write `NOTES.md`. The template gives its title and its sections, "What the text says", "Classes", "Choices", "Searches" and "Left to a person", each with a line that says what to write there, and [NOTES.md](../../docs/cells.md#notesmd) says what each holds. "Classes" lists every class of step 1 with the branch that answers it: none is marked "not encoded", since a class the cell cannot state is a branch with its blocker. Write it in the form [NOTES.md](../../docs/cells.md#notesmd) gives, which `owl check` reads: a line opens with its period where it holds for fewer than every version, and names its branch in backticks. "Choices" starts from the decisions of step 1. Only what does not answer the topic's question, such as another condition or another route to the same end, stays in the notes alone, and they say so for each. For Zedland or Harbour City, the template says under the title that the place and its law are invented, and says it in the module comment of each Lean file and in a comment in `cell.toml`: keep each of those sentences. Change every other comment the template wrote that the cell makes wrong.

7. Run the lint, then the build:

   ```sh
   lake exe owl-audit lint
   lake build --wfail
   ```

   The lint reads the files before anything builds them and prints `file:line:column: [rule] message` for each problem ([docs/lint.md](../../docs/lint.md)). The build proves Core's checks on every value, such as that a determined answer cites a provision and that the versions follow one another. [docs/cells.md](../../docs/cells.md#what-the-checks-reject-most-often) gives the fix for the mistakes both reject most often. If the lint rejects a form the law needs, do not look for a way around it: say so in the pull request.

## Done when

The folder holds the five files, `Cases.lean` still without a case; every class of step 1 has an exception in each version whose wording gives it, with its blocker where the cell cannot state its answer; `NOTES.md` gives every class and every decision of step 1; and `lake exe owl-audit lint` and `lake build --wfail` pass. Go on with [write-cases](../write-cases/SKILL.md).
