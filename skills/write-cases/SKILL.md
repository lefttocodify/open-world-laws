---
name: write-cases
description: Write a cell's cases, run every check, commit with a sign-off, and open the draft pull request. Use after encode-cell, to finish a cell.
---

# Write the cases and submit

## When to use it

The cell's five files pass the lint and the build, with `Cases.lean` still a frame. This skill writes the cases, runs every check, and hands the work to the account's owner.

## Steps

1. Write `Cases.lean`: theorems about what the cell answers, each with a doc comment that says what it tests, and each proved `by decide` or `by decide +kernel` ([docs/cells.md](../../docs/cells.md#cases) shows the forms). Write at least 5:
   - the standard question, on a date of each version;
   - each exception, with local facts that bring it into play;
   - each boundary: the first day of each version, and the day before the cell's first day, whose branch is `outside-coverage`;
   - for every branch or exception that gives a determined answer, a case on a date of its version that names the branch, as `(cell.standard d).1 = "standard-rate"`, or pins an amount it gives.

   A case that fails tells you the encoding and the case disagree: read the text again before you change either.

2. Run the checks that need the build:

   ```sh
   lake exe owl-audit lint
   lake build --wfail
   lake exe owl-audit axioms
   uvx --python 3.12 pre-commit run --all-files
   ```

3. Commit the folder, and nothing else, signed off, with a trailer that names the model ([docs/style.md](../../docs/style.md#the-message)):

   ```sh
   git add OWL/World/ZZ/Harbour/Cells/LaborAnnualLeave
   git commit -s -m "feat(ZZ/harbour:labor.annual-leave): encode the city's annual leave" \
     -m "<what the cell answers, in lines of 72 characters or fewer>" \
     -m "Assisted-by: <agent> (<model>)"
   ```

   `-s` adds the `Signed-off-by` line after the trailer.

4. Run the checks of CI on the commits:

   ```sh
   owl check --kind cell
   ```

   It runs scope, schema, signoff, hash, lint, quote, number, conformance, cases and review, and prints a line for each: passed, failed, flagged for a person, or not built. Fix every failure in the commit it belongs to (`git commit --amend -s`, or `git commit --fixup` and `git rebase --autosquash`), and check again. A flag does not fail the pull request: note why each flag is right, for the pull request.

5. If [CONTRIBUTING.md](../../CONTRIBUTING.md) says that cells cannot be claimed yet, stop here: the cell is done on its branch. Tell the person what you made and what you could not check.

6. Otherwise, open the pull request as a draft:

   ```sh
   owl submit --dry-run   # prints the pull request, sends nothing, and says if submit would refuse
   owl submit
   ```

   `owl submit` runs the checks again and refuses while one fails, while you hold no granted claim on the cell, and while `main`'s `tools/` differ from your branch's: then rebase onto `main` and check again. It pushes the branch to `origin` and opens the pull request on the project's repository as a draft, titled with your first commit's subject unless you give `--title`. It fills in the template `.github/PULL_REQUEST_TEMPLATE/cell.md`: the cell id, the topic version and the claim; the model, from each commit's `Assisted-by` or `Co-Authored-By` line; each branch whose outcome is not determined; and what could not be checked, from the section "Left to a person" of `NOTES.md` and each flag. Read the description it prints, add why each outcome is not determined and why each flag is right, and change it with `gh pr edit <number> --repo lefttocodify/open-world-laws --body-file <file>`.

   Never mark the pull request ready for review: that is the owner's confirmation that they have read it.

7. Watch the pull request's checks, with `gh pr checks`, and fix what fails, in the commit it belongs to.

## Done when

- `lake exe owl-audit lint`, `lake build --wfail`, `lake exe owl-audit axioms` and pre-commit pass, and `owl check --kind cell` shows no failure;
- the draft pull request is open with the template filled in and its checks pass, or, while claims are not open, the cell is committed on its branch;
- you have told the account's owner, who reads it and marks it ready for review.
