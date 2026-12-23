---
name: amend-cell
description: Fix a merged cell that a dispute, a review or an audit found wrong, or fill a gap once the mirror holds its text, in an amendment pull request. Use when a dispute names the person as the cell's writer or is upheld, when a dual-model reading finds a mismatch that ends fixed or blocker, or when the mirror now holds a text that a cell names in a gap.
---

# Amend a cell

## When to use it

A merged cell is wrong, or its notes leave out a point a reader needs, and a review, a dispute or an audit found it; or a part of the cell is a gap for a text that the mirror now holds at the commit `texts-pin.toml` pins on `main`, and can be filled. An amendment changes the cell's folder and nothing else; in the cell's `reviews/`, it may only move a case that the change makes false to `superseded`, and add a field that it adds to the cell's `Local` to the reviews' literals of `Local`. A change because the law itself changed is a refresh: [refresh-cell](../refresh-cell/SKILL.md).

An amendment is one of two kinds:

- **A correction**: an answer changes on some day, such as a figure, a first day, a point that becomes a `human` blocker, or a gap filled from a text now in the mirror. The encoding changes, and the cases with it.
- **Notes only**: no answer changes, on any day, and the notes misstate what a text says, or leave out what a reader needs to check the cell, such as the clause behind its first day. Only `NOTES.md` changes.

Any amendment, even of the notes alone, starts a new revision of the cell at L1, whatever level the cell had, and it stays there until someone reads it again ([docs/points.md](../../docs/points.md#when-points-are-paid)). So open none that changes nothing of substance, such as a rewording, or a point that a review's own `NOTES.md` already makes: that can go in with the next amendment that changes an answer.

Whoever writes an amendment is a writer of the new revision, so their own cross-read of it raises no level, and a maintainer's dual-model reading of it raises it only with a model other than that of every writer of the cell, the amendment's writer among them ([GOVERNANCE.md](../../GOVERNANCE.md#cross-reads)). Where a cross-read found the error, any account but the reader's may write the amendment, and the cell's writer is asked first. The reader's review waits for it, so say on the dispute that you are writing it.

## Steps

1. Read the finding: the dispute, the review's folder and its `[[mismatches]]`, or the audit. Then make a branch from `main`, as [start-here](../start-here/SKILL.md) says, and read the cell's five files and every review under its `reviews/`.

2. Find in the text which reading it supports, as [find-sources](../find-sources/SKILL.md) says, and decide what changes, with the readings in [docs/cells.md](../../docs/cells.md). Where the text leaves the point open, the fix is a `human` blocker that names it, not the reading the finding prefers. Where it supports the cell as it stands, say so on the dispute, with the words, and open no amendment.

3. Make the change in the cell's folder:
   - for a correction, change `Encoding.lean`, and `Local.lean` and `cell.toml` where the fix needs it, then the cell's own cases: change each case that pins the old answer, and add one that pins the new, as [write-cases](../write-cases/SKILL.md) says, proved by `and_intros <;> rfl` ([How a case is proved](../../docs/cells.md#how-a-case-is-proved)). Never shorten a quote, a note or a gap text to make a build cheaper; if a file is still heavy, say so in the pull request. Where a new class can be a new value of a fact the cell already has, an enumerated one, prefer that: it touches no review;
   - for notes only, change `NOTES.md` alone, under the section where the point belongs.

   In both, `NOTES.md` says what changed and why, in the section where the point belongs. A cell merged before hard rule 15 may have no "Classes", or mark a class "not encoded": the classes check then fails the amendment until every class has its branch, as [encode-cell](../encode-cell/SKILL.md) step 1 says.

4. Where the amendment adds a field to the cell's `Local`, it adds that field to each literal of `Local` in every merged review's `Cases.lean`, with the value the standard question has for it, the one the cell's `fromStandard` gives, and changes nothing else in the review: no statement, no doc comment, no other definition, no other file. The cases then say what they said, of the same person, and the build proves that they still hold. It renames, retypes and removes no field that a review's literal writes. Where a new class can be a new value of a fact the cell already has, an enumerated one, prefer that: it touches no review. Then run every review's cases against the change, which the build does, since a merged review's cases build with the cell. A case of a review that the change makes false moves out of that review's `Cases.lean`, with its doc comment, into a `[[superseded]]` table at the end of its `review.toml`: its name as `case`, its statement as the review's `Cases.lean` wrote it, with or without the new fields, on one line, as `statement`, the `reason`, and `pull_request = 0` until the pull request is open ([`superseded`](../../tools/schemas/README.md#superseded)). Change nothing else in a review.

5. Run the checks, commit the folder alone, signed off, with a trailer that names the model, and check the commits:

   ```sh
   lake exe owl-audit lint
   lake build --wfail
   lake exe owl-audit axioms
   uvx --python 3.12 pre-commit run --all-files
   git add OWL/World/ES/Cells/GovLegislatureSelection
   git commit -s -m "docs(ES:gov.legislature.selection): take up article 162's arithmetic" \
     -m "<what changes and why, in lines of 72 characters or fewer>" \
     -m "Assisted-by: <agent> (<model>)"
   owl check --kind amendment
   ```

   The message starts `fix(<cell id>):` for a correction and `docs(<cell id>):` for notes only ([docs/style.md](../../docs/style.md#the-message)). A change to a merged cell's folder fits both an amendment and a refresh, so name the kind.

6. If [CONTRIBUTING.md](../../CONTRIBUTING.md) says that the project is being set up and pull requests change only the foundations, stop here: the amendment is done on its branch. Tell the person what you changed and what you could not check.

7. Otherwise, open the pull request as a draft:

   ```sh
   owl submit --kind amendment --dry-run
   owl submit --kind amendment
   ```

   It fills in the template `.github/PULL_REQUEST_TEMPLATE/amendment.md`, whose first line is `# Amendment`, with the cell id, the model, the superseded cases, each branch whose outcome is not determined, as it stands after the change, and what could not be checked, from the cell's "Left to a person" and each flag. Write the rest with `gh pr edit <number> --repo lefttocodify/open-world-laws --body-file <file>`:
   - "Found by": the review, dispute or audit, as a link, and for a review whether its cases held; for a gap filled, the request for the text and the pull request that moved the pin;
   - "The error": what the cell said, or left out, and what the text says;
   - "The fix": each change, and which files are unchanged, as "`Encoding.lean`, `Cases.lean`, `Local.lean` and `cell.toml` are unchanged." for notes only;
   - "Correction": for a correction, each answer that changes, on which days, and why; for notes only, "None. No answer changes, on any day.";
   - "Outcomes that are not determined" and "What could not be checked": add why each outcome is not determined and why each flag is right.

   Write the pull request's number in each `pull_request` that step 4 left at `0`, commit with a sign-off, and push again. Never mark the pull request ready for review: that is the owner's confirmation that they have read it. Watch its checks as [write-cases](../write-cases/SKILL.md) step 7 says.

## Done when

The branch changes only the cell's folder, and in its `reviews/` only cases moved to `superseded` and the fields it adds to `Local`, in each literal of `Local` with the value that `fromStandard` gives them; the lint, the build, the axioms check, pre-commit and `owl check --kind amendment` pass; and the draft pull request gives the error, the fix, the correction or "None", the outcomes that are not determined and what could not be checked, or, while the project is being set up, the amendment is committed on its branch.
