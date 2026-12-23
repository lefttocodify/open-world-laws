---
name: cross-read-cell
description: Ask for a merged cell to cross-read, write your provisions and cases from the text alone before you read the encoding, and record the reading in a new folder under the cell's reviews/. Use when the person wants to cross-read a cell, or when a cross-read or a dual-model reading is assigned to the account.
---

# Cross-read a cell

## When to use it

A cross-read is a second, independent reading of a merged cell, by an account that did not write the revision it reads. Each amendment or refresh of a cell is a new revision, so an account that wrote the cell may cross-read a revision that another account made. An issue assigns the reading, and the issue's number names the review's folder. [CONTRIBUTING.md](../../CONTRIBUTING.md#reviews) and the [review form](https://github.com/lefttocodify/open-world-laws/issues/new?template=review.yml) say who may ask for one, how its cell is chosen and how many an account may hold. Do a cross-read only when an issue has assigned one to the account.

A dual-model reading is a weaker check, which a maintainer assigns by hand: a second model reads the cell from the account of a writer of the cell, in a session that has not seen the cell's encoding, its cases or its notes. A model of another family than the author's is preferred where one is available, and is not required; the record names the model, so a reader sees when both readings are of one family, which is the weaker case: where they agree, `NOTES.md` says that the agreement of two models of one family is weaker evidence than that of two families. It takes the same steps, with `--dual-model`. It takes the revision it reads to L2 only when the account is a maintainer's and its model differs from that of every writer of the cell, as [GOVERNANCE.md](../../GOVERNANCE.md#cross-reads) says; from any other account it gives the cell no level. Name the model in the commit's trailer, as `Assisted-by: Claude Code (Claude Fable 5.2)`: the trusted stage reads it from there, and a reading whose model it cannot read raises nothing. A cell at L2 on a dual-model reading can still be cross-read.

## Steps

1. Where an issue has assigned the account a review already, go on to the branch. Otherwise, while [CONTRIBUTING.md](../../CONTRIBUTING.md) says that reviews are not assigned yet, tell the person, and stop. Once it no longer says so, ask for one:

   ```sh
   tools/owl review-next
   ```

   It opens a review request in the account's name, with the commitments of the review form. The review workflow answers in a comment on it, which can take a while when many runs are queued: it assigns the cell, or says "Refused:" and why. Go on once the cell is assigned. Where the request is refused, stop: give the person the comment's own words, which `gh issue view <number> --repo lefttocodify/open-world-laws --comments` shows, and propose the next of the kinds of work that [start-here](../start-here/SKILL.md#choose-the-work) lists. The request's number is the assignment. If you cannot finish, close the issue and say why.

   Do steps 1 to 3 of [start-here](../start-here/SKILL.md), if you have not, and make a branch from `main` as its step 8 says, such as `review/ES-labor.annual-leave-<issue number>`.

   Keep the reading blind until step 5. Until then, do not open the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md`, or an earlier review in its `reviews/`; do not read its pull requests, their descriptions or their commit messages, or list `main`'s log; and do not read what the project's site or data files say of it. [docs/cells.md](../../docs/cells.md) and the skills take examples from Spain's cells: pass over what they say of this one, and where you have read it already, say in `NOTES.md` what you knew before you began.

2. Write the review's folder:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --model "<agent and model>"
   ```

   It writes `review.toml`, `Cases.lean` and `NOTES.md` in a new folder, `reviews/<issue number>/`, in the cell's folder. `review.toml` records the commit of `main` at which you read the cell: where your branch left it. Add `--dual-model` for a dual-model reading.

3. Read the topic's module, and the cell's `cell.toml` and `Local.lean`, which give the facts its rule turns on. Then find the provisions yourself, as [find-sources](../find-sources/SKILL.md) says. List each in `review.toml`, under `[[provisions]]`, with the jurisdiction, provision, version and language of its snapshot in the mirror, before you see the author's list. A marker, a snapshot whose `status` is `not-held`, holds no wording, so it is never one of them; the review check fails a list that names one. Write in `NOTES.md` what you read and what each provision says, and each class of person or case to which a provision gives a different answer to the topic's question, with that answer. Search for those provisions as find-sources says, whether or not the standard answer rests on them: the classes the topic's module names are examples, not the whole list.

4. Write your cases in the review's `Cases.lean`, from the text alone: at least 8. Each is a `theorem` proved by `and_intros <;> rfl`, since the lint refuses `decide` where that form proves the case ([How a case is proved](../../docs/cells.md#how-a-case-is-proved)), with a name the cell's own files do not use, such as one that starts with the assignment's number, `r171_`. Each states what the cell should answer on a date, for the standard question or for facts that bring an exception into play: each version, each exception, each class of step 3 that `Local.lean` has a fact for, each boundary. A case states the law on a date you have text for; a case about a later date says so in its doc comment, because a later text can end it. A case states only what your notes settle: where they leave a point open, no case pins one reading of it. Write each case as [write-cases](../write-cases/SKILL.md) says, so that it is false where the cell gives no answer, and give each date or boundary that could differ a case of its own, since a case that fails leaves `Cases.lean` whole. [docs/cells.md](../../docs/cells.md#a-review) shows a review's cases.

   Run `lake exe owl-audit lint` and read all of its output: a case named like one of the cell's is "declared twice", and takes another name. Then commit the provisions, the cases and your notes so far, on your branch, before you go on, so the history shows them written first. Do not push yet: step 8 says what the pushed history holds.

5. Now read the cell's encoding, cases and notes, and run your cases against the encoding:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --score
   ```

   It builds the cell, runs each case, and lists each that fails with what the encoding answered. A case that fails is a mismatch: find which reading the text supports. It ends one of three ways:

   - `fixed`: the encoding is wrong, and an amendment pull request of its own corrects it. The case stays in `Cases.lean`, where it holds once the amendment is merged.
   - `withdrawn`: the case is wrong. It leaves `Cases.lean`.
   - `blocker`: the text leaves the point to a person's judgment, and an amendment pull request makes it a `human` blocker. The case leaves `Cases.lean`.

   Who writes that amendment depends on the reading:

   - **In a cross-read, any account but yours.** Whoever writes an amendment is a writer of the cell's new revision, and a cross-read by a writer of the revision raises no level and [earns nothing](../../docs/points.md#what-earns-nothing). Open a dispute instead, one for each fault, with the [dispute form](https://github.com/lefttocodify/open-world-laws/issues/new?template=dispute.yml). It asks for the cell, the passage, what the encoding says and how you read the text. Give your assignment in it too, which waits for the amendment, and name the cell's writer, who is asked first to write it: the account that opened the pull request that added the cell, which this lists.

     ```sh
     gh pr list --repo lefttocodify/open-world-laws --state merged \
       --search '"ES:labor.annual-leave" in:title' --json number,title,author
     ```

     Write the words for each field, and ask the person to read them and send the form. The review waits on your machine until the amendment is on `main`. Where the dispute is rejected, the case ends `withdrawn`. The assignment does not lapse while the dispute is open: the review workflow knows the dispute by the cell in the form's Cell field, so give it there. Once the dispute closes, at least 7 days are left, and then the assignment can lapse as before ([CONTRIBUTING.md](../../CONTRIBUTING.md#reviews)). Tell the person, so that the review is sent in that time.
   - **In a dual-model reading, you**, as [amend-cell](../amend-cell/SKILL.md) says.

   What `NOTES.md` says from before you read the encoding stays as written: a correction goes under a later heading, such as "After reading the encoding". A point that the cell's notes should say and do not, where no answer changes, goes there too. Open no amendment for it alone, since any amendment, even of the notes, puts the cell back at L1 until it is read again.

   `--score` drafts a `[[mismatches]]` table for each. Copy it into `review.toml` and write in its date, its facts, the provision it relies on, its ending, the reason and, for `fixed` and `blocker`, the number of the pull request that changed the cell. The review builds and merges only once every mismatch has ended, and every amendment it names is on `main`.

   Then see what the cases would miss:

   ```sh
   tools/owl review <cell id> --assignment <issue number> --mutants
   ```

   It makes copies of the cell, each with one change to its encoding: an amount one unit up or down, a version's first day one day later, or an exception's condition negated. It runs the cell's cases and every review's against each, and lists each change that no case notices. The verdict makes the same changes on your pull request, and flags each change that survives for a person. Say in `NOTES.md` what the text says at the place of each.

6. Compare your provisions with those the cell's `Encoding.lean` cites. List under `[[unmatched]]` each that only one side has, with `found_by`, `reviewer` or `author`, and one sentence on why it bears on the cell or does not. Two languages of one version of a provision count as one.

7. Confirm, quote by quote, that each of the cell's citations quotes words that are in its snapshot and supports the part of the rule that rests on it. Write in `NOTES.md` what you found, and what you could not check.

   Then check the classes. For each provision your searches found and each the cell cites, list under "Classes" in `NOTES.md` every class of person or case to which it gives a different answer to the topic's question, in each version, and the branch of the cell that answers it, or "not encoded" where the cell has none ([Exceptions on local facts](../../docs/cells.md#exceptions-on-local-facts-and-a-point-left-to-a-person)). A class with no branch is a finding, even where the cell's notes name it and mark it "not encoded", since the cell gives it the general branch's answer. Take it up as step 5 takes up a mismatch that ends `fixed`: in a cross-read, a dispute for each class, which gives the provision, the class in the text's words and the answer the text gives it; in a dual-model reading, an amendment, as [amend-cell](../amend-cell/SKILL.md) says. Name the dispute or the amendment beside the class.

8. Check, commit and open the pull request as a draft, as in [write-cases](../write-cases/SKILL.md), with `owl check --kind review` and `owl submit`, which fills in the template `.github/PULL_REQUEST_TEMPLATE/review.md`, whose first line is `# Review`, from `review.toml` and the review's `NOTES.md`. Every commit you push must build, since CI's `commits` job runs the checks on each commit on its own ([docs/ci.md](../../docs/ci.md#the-check-stage)). Where every blind case holds, push two commits: the blind provisions and cases, then the record. Where one fails, the blind commit does not build: squash the two into one commit before the first push, and `NOTES.md` says that the cases were written before the encoding was read. Where a mismatch ends `fixed` or `blocker`, keep the work on your machine until the amendment is on `main`, then rebase onto `main` and push one commit. Do not push a branch of the project's repository only to keep the blind commit. The pull request changes only the new folder. The verdict fails a cross-read unless the review workflow assigned that cell to the account on the issue that `review.toml` names, and that issue is still open, so do not close it before the review is merged. The review check flags every new review for a person, who confirms that a cross-read's account did not write the revision it reads, and that each pull request a mismatch names is merged.

## Done when

The draft pull request adds one folder under the cell's `reviews/`, named after the assignment, with `review.toml`, `Cases.lean` and `NOTES.md`. Your provisions and cases were written before you read the encoding, and the cases with the mismatches that left `Cases.lean` number at least 8. Every mismatch has ended, every provision that only one side has is explained, every class the provisions give is listed with its branch or with the dispute or amendment that takes it up, and `owl check --kind review` shows no failure.
