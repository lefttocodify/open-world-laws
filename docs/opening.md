# Opening the repository

This is what a maintainer does, in order, to open the repository to invited contributors, the closed beta, and later to everyone. Each step is one action. It gives the exact name and value of the setting, variable, secret or label, what to check after it, and how to undo it. [ci.md](ci.md#what-to-switch-on) says what each switch does, and why. The commands use `gh` with an account that administers the repository.

When this was written, on 11 December 2026, no repository variable was set, and no secret was set in the repository or in an environment.

Each switch below is a repository variable that a workflow reads on its next run. Any other value, or no variable at all, leaves the switch off.

## Check what is in place

These are done. Check them before anyone is invited, since every later step relies on them.

### 1. The Actions policy "Verdict on pull_request_target"

It lets `.github/workflows/verdict.yml` start on `pull_request_target`, and no other workflow.

- Check: `gh api repos/lefttocodify/open-world-laws/actions/policies` lists it.
- Undo: none wanted. Without it the verdict never starts, and while branch protection requires `verdict`, nothing can merge.

### 2. Branch protection on `main`

- It requires the checks `lint`, `test`, `build`, `commits`, `image` and `check`, and the status `verdict`, each from GitHub Actions only.
- It requires a pull request, with no approval, a linear history and resolved conversations.
- It applies to administrators.
- It does not require branches to be up to date.
- Check: `gh api repos/lefttocodify/open-world-laws/branches/main/protection --jq '.required_status_checks'` shows `"strict": false` and the seven contexts.
- Undo: none wanted.

### 3. The environment `trusted`

Its deployment branches are limited to `main`.

- Check: `gh api repos/lefttocodify/open-world-laws/environments/trusted --jq '.deployment_branch_policy'` shows `"custom_branch_policies": true`.
- Check: `gh api repos/lefttocodify/open-world-laws/environments/trusted/deployment-branch-policies --jq '.branch_policies[].name'` prints `main` and nothing else.
- Check: `gh secret list --repo lefttocodify/open-world-laws --env trusted` lists no secret. None is needed until the steps under [Later](#later-each-when-what-it-feeds-is-built).
- Undo: none wanted.

### 4. First-time contributors' runs wait for approval

The policy is `first_time_contributors`. Keep it.

- What it means: on a pull request from an account with nothing merged here, the runs of `ci.yml`, `image.yml` and `probes.yml` wait. They start once a maintainer chooses "Approve workflows to run" on the pull request, and the required checks show "Expected" until then.
- Approve them only after reading the change, above all any change under `.github/`.
- The verdict runs on `pull_request_target`, which GitHub starts whatever this setting says.
- Check: `gh api repos/lefttocodify/open-world-laws/actions/permissions/fork-pr-contributor-approval` prints `{"approval_policy":"first_time_contributors"}`.
- Undo, to set it back after a change: `gh api -X PUT repos/lefttocodify/open-world-laws/actions/permissions/fork-pr-contributor-approval -f approval_policy=first_time_contributors`.

### 5. The labels that the review workflow uses

The five labels that `.github/labels.yml` lists for review requests exist, with its colours and descriptions. They were created on 11 December 2026. The review form puts `review` on each request. The review job puts `review: assigned`, `review: refused`, `review: released` or `review: expired` on a request as it decides.

- Check: `gh label list --repo lefttocodify/open-world-laws --search review` lists all five, among the labels whose name or description holds the word. Every other label in `.github/labels.yml` exists too.
- Undo: none wanted. If one is deleted, create it again with its colour and description from `.github/labels.yml`: `gh label create "<name>" --repo lefttocodify/open-world-laws --color <colour> --description "<description>"`.

## Before the beta

### 6. Make the build image public

In the settings of the package `open-world-laws-build`, under the organization's packages, change its visibility to public. The Lean jobs then pull the image that `main` published; today each of them builds it.

- Check: a pull of `ghcr.io/lefttocodify/open-world-laws-build` with no login succeeds.
- Check: the next run of a Lean job, such as `build` in `ci.yml`, says it pulled the image.
- Undo: GitHub cannot make a public package private again. The jobs work either way: a job that cannot pull the image builds it.

### 7. List the invited accounts

List each account by its numeric id, which `gh api users/<login> --jq .id` prints. Separate the ids with commas or spaces. The review job assigns cross-reads to these accounts. While claims are open to invited accounts only, these are also the accounts that may claim.

- Do: `gh variable set OWL_INVITED --repo lefttocodify/open-world-laws --body "<id> <id>"`.
- Check: `gh variable list --repo lefttocodify/open-world-laws` shows it. The review job's next run prints any entry that is not a numeric id, and passes it over.
- Undo: `gh variable delete OWL_INVITED --repo lefttocodify/open-world-laws`. The review job then assigns no one, since no account holds the Reviewer role yet. While `OWL_CLAIMS` is `invited`, the claim job then refuses every claim.

## Open reviews to invited contributors

The beta's first task is to cross-read the merged Spanish cells. The review job assigns a cross-read only to an account that `OWL_INVITED` lists. As [ci.md](ci.md#review-assignments) says, this lasts until the job can read which cells are partial and which reviews stand.

### 8. Read what the review job would do

- Do: `gh workflow run claims.yml --repo lefttocodify/open-world-laws`.
- Check: `gh run view --repo lefttocodify/open-world-laws --log` on that run. The review job prints each decision and what it would write, and writes nothing.
- Undo: nothing to undo.

### 9. Switch reviews on

- Do: `gh variable set OWL_REVIEWS --repo lefttocodify/open-world-laws --body on`.
- Check: run the workflow again, as in step 8. Its decisions are now written: a comment and a label on each request. An invited account's request is assigned a cell. Any other request is refused, and the comment says why.
- Undo: `gh variable set OWL_REVIEWS --repo lefttocodify/open-world-laws --body off`. The job then writes nothing again. Assignments already made keep their comments and labels.

### 10. List the merged cells that have no review yet

The beta opens before every merged Spanish cell has had its second reading, and the reading goes on while the beta runs. A cell's reviews are the folders under its `reviews/` folder on `main`. Each holds a `review.toml` whose `kind` is `cross-read` or `dual-model`, and a dual-model reading never gives a level. Run these commands in a clone of the repository, after `git fetch origin`.

- Check: the merged cells of real law that have no review on `main`:

  ```sh
  git ls-tree -r --name-only origin/main OWL/World |
    sed -n 's#^\(.*/Cells/[^/]*\)/cell\.toml$#\1#p' | grep -v '^OWL/World/ZZ/' |
    while read -r cell; do
      git ls-tree -d "origin/main:$cell/reviews" >/dev/null 2>&1 || echo "$cell"
    done
  ```

- Check: the merged cells of real law that have no cross-read on `main`. The review job chooses among these the cell it assigns:

  ```sh
  git ls-tree -r --name-only origin/main OWL/World |
    sed -n 's#^\(.*/Cells/[^/]*\)/cell\.toml$#\1#p' | grep -v '^OWL/World/ZZ/' |
    while read -r cell; do
      git grep -q '^kind = "cross-read"' origin/main -- "$cell/reviews/" || echo "$cell"
    done
  ```

  On 11 December 2026 the first command listed 6 of the 26 merged Spanish cells, and the second listed all 26: every review of a Spanish cell on `main` was a dual-model reading.
- Say, in the pull request of step 11 and wherever the beta is announced: a merged cell that has no review on `main` is there on a maintainer's reading alone until a review merges.
- Undo: nothing to undo.

### 11. Say that reviews are assigned

Do this in a maintenance pull request. In `CONTRIBUTING.md`, under "What you can contribute today", take out "and reviews are not assigned yet". AGENTS.md tells an agent not to use `owl review-next` while CONTRIBUTING.md says so. An invited contributor's agent can ask for a review only after this pull request merges.

- Check: on `main`, CONTRIBUTING.md no longer says that reviews are not assigned.
- Undo: revert the pull request.

## Open claims to invited contributors

With `OWL_CLAIMS` = `invited`, the claim job grants claims only to the accounts that `OWL_INVITED` lists. It refuses any other account's claim, and its comment says that claims open to every account later. Claims are otherwise decided as [CONTRIBUTING.md](../CONTRIBUTING.md#claims) says.

### 12. Read what the claim job would do

- Do: `gh workflow run claims.yml --repo lefttocodify/open-world-laws`.
- Check: the claim job's log prints each decision on the claims waiting, such as a grant, and writes nothing.
- Undo: nothing to undo.

### 13. Switch claims on for invited accounts

- Do: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body invited`.
- Check: run the workflow again. The claim job's log says that claims are open only to the accounts that `OWL_INVITED` lists, and gives their number.
- Check: an invited account's earliest claim on each cell gets `claim: granted` and a comment. A later claim on that cell gets `claim: refused`. A claim from any other account gets `claim: refused`, with the comment that says claims open to every account later.
- Undo: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body off`. The job then writes nothing at all. Granted claims stay granted. Until claims are switched on again, no claim lapses, no new claim is decided, and no failing pull request is closed.

### 14. Check that the daily run happens

The workflow's schedule, `17 4 * * *`, is the sweep that lets claims and assignments lapse. Each claim or review request also starts a run.

- Check, the day after step 13: `gh run list --repo lefttocodify/open-world-laws --workflow claims.yml --event schedule` lists a run.
- The first scheduled run was due at 04:17 UTC on 11 December 2026. None had run by 17:00 UTC that day.
- Undo: nothing to undo. If no scheduled run happens, run the workflow by hand each day, as in step 12.

### 15. Say that invited accounts can claim cells

Do this in a maintenance pull request.

- In `CONTRIBUTING.md`, under "What you can contribute today", replace "cells cannot be claimed yet" and the sentence on what to do until claims open. Say instead that in the closed beta only invited accounts can claim cells.
- In `README.md`, under "Contribute", do the same with "Cells cannot be claimed yet" and the sentence after it. Under "With an AI agent", take out the sentence that starts "Until claims open".
- The prompt's steps 3 and 6 read CONTRIBUTING.md, and need no change. Once this merges, an agent that follows the prompt claims a cell. An account that is not invited gets the refusal.
- Check: on `main`, neither file says that cells cannot be claimed. `owl submit` from a branch whose claim was granted opens the draft pull request.
- Undo: revert the pull request, then do step 13's undo.

## Open to everyone

### 16. Switch claims on for every account

- Do: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body on`.
- Check: on the next run, the claim job's log no longer says that claims are open only to invited accounts. A claim from an account that `OWL_INVITED` does not list is granted, within the limits in CONTRIBUTING.md.
- A claim refused while claims were for invited accounts stays refused. Its author opens a new one.
- Undo: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body invited`. Claims granted meanwhile keep their leases.

### 17. Say that every account can claim cells

Do this in a maintenance pull request. Take out of `CONTRIBUTING.md` and `README.md` the words from step 15 that only invited accounts can claim cells. Take out of the "Claims" section of `CONTRIBUTING.md` the sentence on the closed beta.

- Check: on `main`, neither file says that only invited accounts can claim.
- Undo: revert the pull request, then do step 16's undo.

Opening reviews to every account is not a switch. Whatever `OWL_REVIEWS` says, the review job assigns only invited accounts. That lasts until it can read which cells are partial and which reviews stand, so that an account can hold the Reviewer role ([ci.md](ci.md#review-assignments)). Keep `OWL_INVITED` until then.

## Later, each when what it feeds is built

### 18. The GitHub App

Create it with these repository permissions, and no others: Contents, read and write; Pull requests, read and write. Install it on this repository only.

- Do: put its client id and its private key in the environment `trusted`, as `APP_CLIENT_ID` and `APP_PRIVATE_KEY`. Use `gh secret set APP_CLIENT_ID --repo lefttocodify/open-world-laws --env trusted` for the id, and the same command for the key, reading it from its file with `< <file>`.
- Check: `gh secret list --repo lefttocodify/open-world-laws --env trusted` lists both names. Only the `merge` job of `verdict.yml` reads them, once `OWL_AUTOMERGE` is `on` (step 22); the ledger's job will read them too.
- Undo: `gh secret delete <name> --repo lefttocodify/open-world-laws --env trusted`, then uninstall or delete the App. After any suspected leak, rotate the key from the App's settings.

### 19. The upload of the data

- Do: put `CLOUDFLARE_ACCOUNT_ID`, `R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY` in the environment `trusted`.
- Do: `gh variable set OWL_DATA_BUCKET --repo lefttocodify/open-world-laws --body <bucket name>`.
- Check: after the next merge, the `upload` job of `publish.yml` runs, and its log ends with how many data files it synced and to which bucket.
- Undo: `gh variable delete OWL_DATA_BUCKET --repo lefttocodify/open-world-laws`. The `upload` job then no longer runs. What it uploaded stays in the bucket.

### 20. The ledger branch

The job that writes the ledger, and the format it writes, `ledger/1`, are being built. Step 6 of [ci.md](ci.md#what-to-switch-on) gives the order:

1. create `ledger` as a branch with no history;
2. protect it so that only the App can push;
3. add the job.

Follow the steps that come with that job's pull request.

## What stays off

### 21. `OWL_CLAIM_BOTS` stays unset

The claim job and the review job trust their own comments, which they post with the workflow's token as `github-actions[bot]`.

- Check: `gh variable list --repo lefttocodify/open-world-laws` shows no `OWL_CLAIM_BOTS`.
- Only if the jobs ever post with another token: set it to that token's login and to `github-actions[bot]`, comma-separated. The list replaces the default, and a claim or an assignment that an unlisted account granted holds nothing and never lapses.
- Undo: `gh variable delete OWL_CLAIM_BOTS --repo lefttocodify/open-world-laws`.

### 22. `OWL_AUTOMERGE` stays unset

Switch it on only once all of these hold:

- the job that judges every open pull request again after `main` changes is built: the open point in [ci.md](ci.md#open-point-a-verdict-goes-stale-when-main-changes);
- every check is built, since a check that is not built keeps every pull request out of automatic merge;
- the App's secrets are in `trusted`, as step 18 says.

Even then, a pull request merges on its own only if all of these hold:

- it passes every check, and no check flags it;
- it declares the kind cell, review, refresh or amendment;
- it changes no build tooling;
- it is not a draft;
- its author has had at least 2 pull requests merged before.

To check and to undo:

- Check: `gh variable list --repo lefttocodify/open-world-laws` shows no `OWL_AUTOMERGE`.
- Undo, if it was switched on: set it to any other value, then turn off each pull request already set to merge. `gh pr list --repo lefttocodify/open-world-laws --json number,autoMergeRequest --jq '.[] | select(.autoMergeRequest != null) | .number'` lists them, and `gh pr merge <number> --repo lefttocodify/open-world-laws --disable-auto` turns each one off.

### 23. Branches need not be up to date before they merge

Keep "Require branches to be up to date before merging" off. With many cell pull requests open, each merge would start the checks of every other one again.

### 24. No merge queue

A merge group runs `ci.yml` on the group's own commit, which holds the pull request's changes. It adds nothing that the verdict trusts.

### 25. No secret outside `trusted`

The check stage runs a pull request's code with a read-only token and no secret.

- Check: `gh secret list --repo lefttocodify/open-world-laws` lists nothing.
- Check: `trusted` is the only environment that holds secrets.
