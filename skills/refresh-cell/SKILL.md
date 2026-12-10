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

   A file whose date after `@` is later than the version cited is a newer wording. Read it, and the old one, in full.

4. If the wording changed what the cell answers, add a version of the rule from the new version's date, citing the new wording, and give the version before it a `stop` on the day before, as [docs/cells.md](../../docs/cells.md#dated-versions) shows. If the wording changed nothing the cell answers, say so in the notes and change no rule. Add cases for the first day of the new version, and update `NOTES.md`.

5. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind refresh` and the template `.github/PULL_REQUEST_TEMPLATE/refresh.md`, whose first line is `# Refresh`. It lists each provision with its old and new version dates, and whether its text changed. The pull request changes only the cell's folder, outside `reviews/`.

## Done when

Every provision the cell cites has been compared with the newest version in the pinned mirror; the cell has a version for each new wording that changes its answer, with cases on its first day; and the draft pull request is open with no failure in `owl check --kind refresh`.
