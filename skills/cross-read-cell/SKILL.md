---
name: cross-read-cell
description: Cross-read a merged cell you were assigned, writing your provisions and cases from the text alone before you read the encoding, and record the reading in a new folder under the cell's reviews/. Use when a cross-read, or a dual-model reading, is assigned to the account.
---

# Cross-read a cell

## When to use it

A cross-read is a second, independent reading of a merged cell, by an account that did not write it. An issue assigns it, and the issue's number names the review's folder. `owl review-next` asks for one, and the review workflow assigns the cell: the reader never chooses it. Do a cross-read only when an issue has assigned one to the account. A dual-model reading is the pilot's weaker check, which a maintainer assigns by hand: a second model reads the cell from the author's own account, in a session that has not seen the cell's encoding, its cases or its notes. A model of another family than the author's is preferred where one is available, and is not required; the record names the model, so a reader sees when both readings are of one family, which is the weaker case. It takes the same steps, with `--dual-model`, and never gives the cell a level.

## Steps

1. Unless an issue has assigned the account a review already, ask for one, once [CONTRIBUTING.md](../../CONTRIBUTING.md) says that reviews are assigned:

   ```sh
   tools/owl review-next
   ```

   It opens a review request in the account's name. The review workflow comments on it with the cell, or with why it cannot assign one. The request's number is the assignment. Then run [start-here](../start-here/SKILL.md) up to the branch, from `main`. Do not open the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md` until step 5.

2. Write the review's folder:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --model "<agent and model>"
   ```

   It writes `review.toml`, `Cases.lean` and `NOTES.md` in a new folder, `reviews/<issue number>/`, in the cell's folder. `review.toml` records the commit of `main` at which you read the cell: where your branch left it. Add `--dual-model` for a dual-model reading.

3. Read the topic's module, and the cell's `cell.toml` and `Local.lean`, which give the facts its rule turns on. Then find the provisions yourself, as [find-sources](../find-sources/SKILL.md) says. List each in `review.toml`, under `[[provisions]]`, with the jurisdiction, provision, version and language of its snapshot in the mirror, before you see the author's list. A marker, a snapshot whose `status` is `not-held`, holds no wording, so it is never one of them; the review check fails a list that names one. Write in `NOTES.md` what you read and what each provision says.

4. Write your cases in the review's `Cases.lean`, from the text alone: at least 8. Each is a `theorem` proved by `decide` or `decide +kernel`, with a name the cell's own files do not use. Each states what the cell should answer on a date, for the standard question or for facts that bring an exception into play: each version, each exception, each boundary. A case states the law on a date you have text for; a case about a later date says so in its doc comment, because a later text can end it. [docs/cells.md](../../docs/cells.md#a-review) shows a review's cases. Commit the provisions and the cases before you go on, so the history shows them written first.

5. Now read the cell's encoding, cases and notes, and run your cases against the encoding:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --score
   ```

   It builds the cell, runs each case, and lists each that fails with what the encoding answered. A case that fails is a mismatch: find which reading the text supports. It ends one of three ways:

   - `fixed`: the encoding is wrong. Fix it in an amendment pull request of its own, with the template `.github/PULL_REQUEST_TEMPLATE/amendment.md`. The case stays in `Cases.lean`, where it holds once the amendment is merged.
   - `withdrawn`: the case is wrong. It leaves `Cases.lean`.
   - `blocker`: the text leaves the point to a person's judgment, and an amendment pull request makes it a `human` blocker. The case leaves `Cases.lean`.

   `--score` drafts a `[[mismatches]]` table for each. Copy it into `review.toml` and write in its date, its facts, the provision it relies on, its ending, the reason and, for `fixed` and `blocker`, the number of the pull request that changed the cell. The review builds and merges only once every mismatch has ended, and every amendment it names is on `main`.

   Then see what the cases would miss:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --mutants
   ```

   It makes copies of the cell, each with one change to its encoding: an amount one unit up or down, a version's first day one day later, or an exception's condition negated. It runs the cell's cases and every review's against each, and lists each change that no case notices. The verdict makes the same changes on your pull request, and flags each change that survives for a person. Say in `NOTES.md` what the text says at the place of each.

6. Compare your provisions with those the cell's `Encoding.lean` cites. List under `[[unmatched]]` each that only one side has, with `found_by`, `reviewer` or `author`, and one sentence on why it bears on the cell or does not. Two languages of one version of a provision count as one.

7. Confirm, quote by quote, that each of the cell's citations quotes words that are in its snapshot and supports the part of the rule that rests on it. Write in `NOTES.md` what you found, and what you could not check.

8. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind review` and `owl submit`. It fills in the template `.github/PULL_REQUEST_TEMPLATE/review.md`, whose first line is `# Review`, from `review.toml` and the review's `NOTES.md`. The pull request changes only the new folder. The review check flags every new review, since no check reads GitHub or the ledger yet: a person confirms that the issue assigned the cell to the account and, for a cross-read, that the account did not write it.

## Done when

The draft pull request adds one folder under the cell's `reviews/`, named after the assignment, with `review.toml`, `Cases.lean` and `NOTES.md`. Your provisions and cases were written before you read the encoding, and the cases with the mismatches that left `Cases.lean` number at least 8. Every mismatch has ended, every provision that only one side has is explained, and `owl check --kind review` shows no failure.
