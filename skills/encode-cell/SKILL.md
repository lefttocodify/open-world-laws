---
name: encode-cell
description: Write a cell's folder, cell.toml, Local.lean, Encoding.lean and NOTES.md, from the provisions found, and make the lint and the build pass. Use after find-sources, before write-cases.
---

# Encode the cell

## When to use it

You have the provisions the cell rests on, with their exact words, and the searches for what the law does not say. [docs/cells.md](../../docs/cells.md) shows each shape a cell takes, with the file each excerpt comes from: read the excerpts for the shapes your cell needs before you write.

## Steps

1. Choose the first day the cell covers: the first day the encoding speaks for, such as the day the first text it cites came into force, or, for a cell that rests on searches alone, the first day they speak for, such as the day the jurisdiction came into being. Harbour City's cells start on 1 January 2026, when the city was made. Then make the folder:

   ```sh
   owl new-cell ZZ/harbour:labor.annual-leave --from 2026-01-01
   ```

   It writes the five files, `cell.toml`, `Local.lean`, `Encoding.lean`, `Cases.lean` and `NOTES.md`, in `OWL/World/ZZ/Harbour/Cells/LaborAnnualLeave/`, under the namespace `OWL.World.ZZ.Harbour.Cells.LaborAnnualLeave` ([docs/cells.md](../../docs/cells.md#the-folder)). They pass the lint except where the law goes: `Encoding.lean` names `writeTheCitation` and `writeTheOutcome`, which the lint reports until you write the law in their place. `Cases.lean` holds no case: [write-cases](../write-cases/SKILL.md) writes the cases. `owl new-cell` refuses a folder that is there already, a topic that is not defined, a jurisdiction that is not registered or has no law of its own, and one with no `SOURCES.md`.

2. Read `cell.toml`, under the contract `cell-toml/1` ([tools/schemas/README.md](../../tools/schemas/README.md#cell-toml1-a-cells-declaration)). `languages` lists the languages of the texts the cell cites: `owl new-cell` writes the languages that `jurisdiction.toml` marks as authentic, or those you name with `--language`, once for each, so keep only those the cell cites. A cell that cites none still lists one, the language of the texts it searched. `needs` lists the cell's needs, in the order `def cell` gives them (step 4). Say in `NOTES.md` why you chose the first day and the languages.

3. Write `Local.lean`: `structure Local` with a field for each fact the jurisdiction's rule turns on beyond the topic's standard facts, and an `inductive` type of the cell's own where a fact takes one of a few values. With no such fact, `Local` has no field. A need's answer is a field too, of type `Outcome Answer`.

4. Write `Encoding.lean`, in place of `writeTheCitation`, `writeTheOutcome` and the comment that explains them:
   - a `def` of type `Cite` for each citation, written out field by field, its quote copied exactly from the snapshot, at least 20 characters long. A quote too long for a line of 100 characters continues on the next line after a `\`;
   - an `abbrev` for the searches that a branch or an answer rests on, and one for each need;
   - a `def` of type `Rule Local Answer` for each version, with its `inForce` dates, its general branch, and its exceptions and precedence entries if the text has them;
   - `def cell : Cell topic`, with the jurisdiction, the first day it covers, `Local`, `fromStandard`, the versions in order and the needs, if any.

   Give each branch a name in kebab case, a one-line summary, its basis, and the outcome the text gives: `determined` with its citations; `undetermined` with its blockers, such as a `human` blocker that cites the words and names the standard; `notApplicable`, `noRule` with its searches, or `delegated` with its target. [AGENTS.md](../../AGENTS.md#outcomes-and-blockers) says which to use. Never pick the likely reading of an open text.

5. Write `NOTES.md`. The template gives its title and its sections, "What the text says", "Choices", "Searches" and "Left to a person", each with a line that says what to write there. For Zedland or Harbour City, the template says under the title that the place and its law are invented, and says it in the module comment of each Lean file and in a comment in `cell.toml`: keep each of those sentences. Change every other comment the template wrote that the cell makes wrong.

6. Run the lint, then the build:

   ```sh
   lake exe owl-audit lint
   lake build --wfail
   ```

   The lint reads the files before anything builds them and prints `file:line:column: [rule] message` for each problem ([docs/lint.md](../../docs/lint.md)). The build proves Core's checks on every value, such as that a determined answer cites a provision and that the versions follow one another. [docs/cells.md](../../docs/cells.md#what-the-checks-reject-most-often) gives the fix for the mistakes both reject most often. If the lint rejects a form the law needs, do not look for a way around it: say so in the pull request.

## Done when

The folder holds the five files, `Cases.lean` still without a case, and `lake exe owl-audit lint` and `lake build --wfail` pass. Go on with [write-cases](../write-cases/SKILL.md).
