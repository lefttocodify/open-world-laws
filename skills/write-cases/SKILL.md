---
name: write-cases
description: Write a cell's cases, run every check, commit with a sign-off, and open the draft pull request. Use after encode-cell, to finish a cell.
---

# Write the cases and submit

## When to use it

The cell's five files pass the lint and the build, with `Cases.lean` still a frame. This skill writes the cases, runs every check, and hands the work to the account's owner.

## Steps

1. Write `Cases.lean`: theorems about what the cell answers, each with a doc comment that says what it tests, and each proved `by and_intros <;> rfl`. The lint refuses `decide` where that form proves the case, and it stays only for a case with a part such as a negation: read [How a case is proved](../../docs/cells.md#how-a-case-is-proved) before the first one. Never shorten a quote, a note or a gap text to make a build cheaper; if a file is still heavy, say so in the pull request. Write at least 5:
   - the standard question, on a date of each version;
   - each exception, with local facts that bring it into play, in each version, pinning each figure it gives: one for each class under "Classes" in `NOTES.md` that has a branch, whether or not the topic names the class, and, where a version adds a class or ends one, a case on each side of that version's first day;
   - each boundary: the first day of each version, the cell's own first day, which is inside the cell, and the day before it, whose branch is `outside-coverage`;
   - a day after the last figure the texts date, such as the last year of a schedule;
   - where a version changes the words a citation quotes and not the answer, a case on each side of its first day that pins the citations, as `(cell.standard d).2 = .determined … [s3]`;
   - for every branch or exception that gives a determined answer, a case on a date of its version that names the branch, as `(cell.standard d).1 = "standard-rate"`, or pins an amount it gives;
   - each overlap of exceptions that the notes leave open, pinned as Core's `conflict` gap ([Two exceptions for one person](../../docs/cells.md#two-exceptions-for-one-person));
   - each pair of classes that can apply to one person where a precedence entry, or conditions written to exclude one another, decide which branch answers: a case that pins the branch and its answer.

   Write each case so that a change to the encoding fails it. Once the cell is merged, the mutation check of each review of it makes up to 8 copies of the encoding, each with one change: an amount one unit up or down, a version's first day one day later, or an exception's condition negated. It asks whether a case notices each ([docs/ci.md](../../docs/ci.md#the-mutation-check)). So:
   - write each figure and date in the case as a literal, not through the encoding's own definitions: a case that takes its figure from the encoding still holds when that figure changes;
   - write a case so that it is false where the cell gives no answer. A case that says only that something is not so, such as that a kind is not found, also holds where the whole answer is undetermined, and pins nothing: pin what the answer is, or name the branch that fires;
   - write each exception's `applies` as a `fun` in the exception, as `applies := fun _ l => l.apprentice`, since the check cannot negate a condition written as the name of a definition.

   A case states only what the notes settle. A point the notes leave to a person is pinned as undetermined, with its blocker, and never as one of its readings. A case that fails tells you the encoding and the case disagree: read the text again before you change either.

2. Stage the folder, then run the checks that need the build. The style kit, the last of them, reads only files that git tracks or has staged, so a new folder that is not staged passes it unread. It holds lines to 100 characters in Lean, which no other check does:

   ```sh
   git add OWL/World/ZZ/Harbour/Cells/LaborAnnualLeave
   lake exe owl-audit lint
   lake build --wfail
   lake exe owl-audit axioms
   uvx --python 3.12 pre-commit run --all-files
   ```

3. Commit the folder as it now is, and nothing else, signed off, with a trailer that names the model ([docs/style.md](../../docs/style.md#the-message)):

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

   It runs scope, schema, signoff, hash, publisher, lint, quote, number, conformance, cases, classes and review, and prints a line for each: passed, failed, flagged for a person, or not built. Fix every failure in the commit it belongs to (`git commit --amend -s`, or `git commit --fixup` and `git rebase --autosquash`), and check again. A flag does not fail the pull request: note why each flag is right, for the pull request. The number check flags a figure that no quote is seen to state, such as a sum of figures the text gives: write the arithmetic in `NOTES.md` under "Choices", with the provisions it rests on, and say in the pull request that the flag is that sum. The classes check reads "Classes" in `NOTES.md`: a line that names no branch and does not say the template's words, an exception that no line names, and the words "not encoded" fail it ([NOTES.md](../../docs/cells.md#notesmd)).

5. If [CONTRIBUTING.md](../../CONTRIBUTING.md) says that cells cannot be claimed yet, stop here: the cell is done on its branch. Tell the person what you made and what you could not check.

6. Otherwise, open the pull request as a draft:

   ```sh
   owl submit --dry-run   # prints the pull request, sends nothing, and says if submit would refuse
   owl submit
   ```

   `owl submit` runs the checks again and refuses while one fails, while you hold no granted claim on the cell, and while `main`'s `tools/` differ from your branch's: then rebase onto `main` and check again. It pushes the branch to `origin` and opens the pull request on the project's repository as a draft, titled with your first commit's subject unless you give `--title`. It fills in the template `.github/PULL_REQUEST_TEMPLATE/cell.md`: the cell id, the topic version and the claim; the model, from each commit's `Assisted-by` or `Co-Authored-By` line; each branch whose outcome is not determined; the choices the encoding makes, from the section "Choices" of `NOTES.md`; and what could not be checked, from its section "Left to a person" and each flag. Read the description it prints, add why each outcome is not determined and why each flag is right, and change it with `gh pr edit <number> --repo lefttocodify/open-world-laws --body-file <file>`.

   Never mark the pull request ready for review: that is the owner's confirmation that they have read it.

7. Watch the pull request's checks, with `gh pr checks`, and fix what fails, in the commit it belongs to, which `git push --force-with-lease` then sends. Do not add a commit for each fix: CI's `commits` job builds and checks each commit on its own, and stops after 105 minutes. A commit that changes `tools/` costs one whole build: the job took 6 min 41 s for one on 23 December 2026. While an account has nothing merged here, only one check, the verdict, starts by itself on its pull requests. It repeats the build and `owl check` with `main`'s code ([docs/ci.md](../../docs/ci.md#the-verdict)). The others wait until a maintainer starts them, and the pull request's page shows each as "Expected". That is not a failure, and nothing you do starts them: fix what the verdict fails, tell the person that the rest waits for a maintainer, and stop.

   While the pull request is a draft, the claim can lapse: after 7 days with no comment from the account on the claim and no change to the pull request, and after 21 days in all. It does not lapse while the pull request is open, not a draft and with no required check failed, even while those checks wait for a maintainer to start them ([CONTRIBUTING.md](../../CONTRIBUTING.md#claims)). Tell the person: marking the pull request ready, once they have read it, is what keeps the claim.

## Done when

- `lake exe owl-audit lint`, `lake build --wfail`, `lake exe owl-audit axioms` and pre-commit pass, and `owl check --kind cell` shows no failure;
- the draft pull request is open with the template filled in, and its checks pass or wait for a maintainer to start them, or, while claims are not open, the cell is committed on its branch;
- you have told the account's owner, who reads it and marks it ready for review.
