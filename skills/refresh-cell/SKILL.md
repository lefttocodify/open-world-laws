---
name: refresh-cell
description: Bring a merged cell up to a newer version of a provision it cites, found in the pinned text mirror. Use when the mirror holds a wording newer than the one a cell cites.
---

# Refresh a cell

## When to use it

A merged cell cites a provision, and the text mirror at the pinned commit holds a newer version of it. The refresh adds a version of the cell's rule for the new wording; it is a pull request of the kind "Refresh". `owl refresh` will show which provisions have a newer version, but it is not built yet: it waits for the export of each cell's citations as data and the job that moves the pin. The steps below do it by hand. The template also names a cell past its topic's review period, which is refreshed the same way with a dated search for new laws; the ledger that will record when that period runs out is not written yet ([docs/ci.md](../../docs/ci.md#the-ledger)).

## Steps

1. Run [start-here](../start-here/SKILL.md) up to the branch, for the merged cell.

2. List the provisions the cell cites: each `provision`, `version` and `language` in its `Encoding.lean`, and in `Cases.lean` if it writes citations out.

3. For each, list the versions the mirror holds, with `mirror` and `commit` named as in [find-sources](../find-sources/SKILL.md):

   ```sh
   git --git-dir "$mirror" ls-tree -r --name-only "$commit" -- ZZ/wage-act/ | grep '/3@'
   ```

   A file whose date after `@` is later than the version cited is a newer version: a newer wording, or a marker, whose `status` is `not-held` and which has no text ([find-sources](../find-sources/SKILL.md) step 3). Read each newer wording, and the old one, in full.

4. If the wording changed what the cell answers, add a version of the rule from the new version's date, citing the new wording, and give the version before it a `stop` on the day before, as [docs/cells.md](../../docs/cells.md#dated-versions) shows. If the wording changed nothing the cell answers, say so in the notes and change no rule. Add cases for the first day of the new version, proved by `and_intros <;> rfl` ([How a case is proved](../../docs/cells.md#how-a-case-is-proved)), and update `NOTES.md`. Never shorten a quote, a note or a gap text to make a build cheaper; if a file is still heavy, say so in the pull request. A marker ends the cited wording on its date, and the mirror records the provision's wording as not held from then until its next version. The version of the rule that cites the wording ends the day before the marker's date, and the quote check flags one that runs on past it. The answer for the days the marker covers is `undetermined`, with a `gap` blocker that names the norm, the provision and the days, and the notes give the reason the norm's record gives, as [find-sources](../find-sources/SKILL.md) step 5 says.

5. Where the refresh adds a field to the cell's `Local`, it adds that field to each literal of `Local` in every merged review's `Cases.lean`, with the value the standard question has for it, the one the cell's `fromStandard` gives, and changes nothing else in the review: no statement, no doc comment, no other definition, no other file. The cases then say what they said, of the same person, and the build proves that they still hold. It renames, retypes and removes no field that a review's literal writes. Where a new class can be a new value of a fact the cell already has, an enumerated one, prefer that: it touches no review. Then build with `lake build --wfail`. The cases of the cell's merged reviews, in its `reviews/`, are built with the cell, so a case that your change makes false fails the build. Never reword it. Where the new wording gives another answer than the case expects, move the case out of the review:

   ```sh
   tools/owl review <cell id> --assignment <the review's folder name> --score
   ```

   It lists each case of that review that fails, with its statement on one line. Take the theorem, with its doc comment, out of the review's `Cases.lean`. At the end of its `review.toml`, add a `[[superseded]]` table with `case`, its name; `statement`, as `--score` writes it; `reason`, what the new wording changed that the case no longer matches; and `pull_request`, this pull request's number, `0` until the pull request is open. Change nothing else in the review. Where a case fails for any other reason, your change is wrong: fix the change instead.

6. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind refresh` and the template `.github/PULL_REQUEST_TEMPLATE/refresh.md`, whose first line is `# Refresh`. It lists each provision with its old and new version dates, and whether its text changed. `owl submit --kind refresh` fills in each case it moved to `superseded`, each outcome that is not determined, and what could not be checked, from "Left to a person" and each flag: add why each outcome is not determined and why each flag is right. The pull request changes only the cell's folder, and in `reviews/` only the cases step 5 moved and the fields it added to `Local`. Once it is open, write its number in each `pull_request` that step 5 left at `0`, and push again. The review check flags a pull request that moves a case, for a person to confirm. A cell merged before hard rule 15 fails the classes check until its notes have "Classes" with a branch for every class, as [encode-cell](../encode-cell/SKILL.md) step 1 says.

## Done when

Every provision the cell cites has been compared with the newest version in the pinned mirror; the cell has a version for each new wording that changes its answer, with cases on its first day; each case of a merged review that the new wording made false is in that review's `superseded`, with this pull request's number; and the draft pull request is open with no failure in `owl check --kind refresh`.
