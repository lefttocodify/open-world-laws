---
name: cross-read-cell
description: Cross-read a merged cell you were assigned, writing cases from the text alone before you read the encoding, and record the review in the cell's reviews/ folder. Use when a cross-read is assigned to the account.
---

# Cross-read a cell

## When to use it

A cross-read is a second, independent reading of a merged cell. It is assigned: `owl review-next` will assign one and `owl review` will run it, but neither is built yet. They wait for the assignment of cross-reads and the format of a cell's `reviews/` folder, which [docs/lint.md](../../docs/lint.md#the-files-it-reads) says is not settled. Until then, do a cross-read only when the account has been assigned one, and give that assignment in the pull request.

## Steps

1. Run [start-here](../start-here/SKILL.md) up to the branch. Do not open the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md` yet.

2. Read the topic's module, then find the provisions yourself, as [find-sources](../find-sources/SKILL.md) says. Write down the list of provisions you found before you see the author's.

3. Write your cases from the text alone: at least 8, as the template asks. Each states what the cell should answer on a date, for the standard question or for facts that bring an exception into play, as [docs/cells.md](../../docs/cells.md#cases) shows.

4. Make one new folder in the cell's `reviews/`, holding `Cases.lean` and `NOTES.md`, which is all the lint accepts there. The review's `Cases.lean` is in the cell's namespace, imports the cell's `Encoding`, and uses names the cell does not.

5. Now read the encoding, its cases and its notes. Run your cases:

   ```sh
   lake exe owl-audit lint
   lake build --wfail
   ```

   For each case the encoding fails, find out which reading the text supports. The pull request says how each ends: the encoding is fixed in a separate pull request, the case is withdrawn with a reason, or the provision becomes a `human` blocker.

6. Confirm, quote by quote, that each citation supports the rule that rests on it.

7. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind review` and the template `.github/PULL_REQUEST_TEMPLATE/review.md`, whose first line is `# Review`. The pull request changes only the new folder.

## Done when

The draft pull request adds one folder under the cell's `reviews/`, with at least 8 cases written before you read the encoding; it lists the provisions you found, each mismatch and how it ends; and `owl check --kind review` shows no failure.
