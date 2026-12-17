# Opening the repository

This is what a maintainer does, in order, to open the repository to everyone: cross-reads to every account that qualifies, then claims to every account. Each step is one action. It gives the exact name and value of the setting, variable, secret or label, what to check after it, and how to undo it. [ci.md](ci.md#what-to-switch-on) says what each switch does, and why. The commands use `gh` with an account that administers the repository.

When this was written, on 11 December 2026, no repository variable was set, and no secret was set in the repository or in an environment.

Each switch below is a repository variable that a workflow reads on its next run. Any other value, or no variable at all, leaves the switch off.

## Check what is in place

These are done. Check them before the repository opens, since every later step relies on them.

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

## Before the opening

### 6. Make the build image public

In the settings of the package `open-world-laws-build`, under the organization's packages, change its visibility to public. The Lean jobs then pull the image that `main` published; today each of them builds it.

- Check: a pull of `ghcr.io/lefttocodify/open-world-laws-build` with no login succeeds.
- Check: the next run of a Lean job, such as `build` in `ci.yml`, says it pulled the image.
- Undo: GitHub cannot make a public package private again. The jobs work either way: a job that cannot pull the image builds it.

### 7. Leave `OWL_INVITED` unset

While `OWL_INVITED` lists no account, the review job assigns a cross-read to every account that qualifies, as [GOVERNANCE.md](../GOVERNANCE.md#cross-reads) says: an account at least 60 days old, or one that holds the Reviewer role. While it lists accounts, the review job assigns only those and Reviewers, and, while `OWL_CLAIMS` is `invited`, the claim job grants claims only to those. It is the way to close cross-reads to a list, and the opening does not use it.

- Check: `gh variable list --repo lefttocodify/open-world-laws` shows no `OWL_INVITED`.
- To close cross-reads to a list: list each account by its numeric id, which `gh api users/<login> --jq .id` prints, separated by commas or spaces, with `gh variable set OWL_INVITED --repo lefttocodify/open-world-laws --body "<id> <id>"`. The review job's next run says how many accounts it lists, prints any entry that is not a numeric id, and passes it over.
- Undo: `gh variable delete OWL_INVITED --repo lefttocodify/open-world-laws`. The review job then assigns every account that qualifies again. Assignments already made stay as they are.

## Open reviews to every account that qualifies

The first task is to cross-read the merged Spanish cells. The review job reads the `ledger` branch once it exists, for the revision each cell stands at, who wrote it and the cross-reads that stand. Until then it reads `main` alone ([ci.md](ci.md#review-assignments)). Either way, the verdict fails a review pull request whose cross-read the review job did not assign to its account.

### 8. Read what the review job would do

- Do: `gh workflow run claims.yml --repo lefttocodify/open-world-laws`.
- Check: `gh run view --repo lefttocodify/open-world-laws --log` on that run. The review job says that it reads the ledger, at which commit, or that there is no ledger branch. It does not say that `OWL_INVITED` lists accounts. It prints each decision and what it would write, and writes nothing.
- Undo: nothing to undo.

### 9. Switch reviews on

- Do: `gh variable set OWL_REVIEWS --repo lefttocodify/open-world-laws --body on`.
- Check: run the workflow again, as in step 8. Its decisions are now written: a comment and a label on each request. The request of an account at least 60 days old is assigned a cell, unless the account holds 2 open assignments or no cell is left for it. The request of a younger account is refused, and the comment gives the account's age.
- Undo: `gh variable set OWL_REVIEWS --repo lefttocodify/open-world-laws --body off`. The job then writes nothing again. Assignments already made keep their comments and labels.

### 10. List the merged cells that have no review yet

Reviews open before every merged Spanish cell has had its second reading, and the reading goes on after. A cell's reviews are the folders under its `reviews/` folder on `main`. Each holds a `review.toml` whose `kind` is `cross-read` or `dual-model`. A dual-model reading gives a level only from a maintainer's account, with a model other than that of every writer of the cell ([GOVERNANCE.md](../GOVERNANCE.md#cross-reads)), and it is no cross-read. Run these commands in a clone of the repository, after `git fetch origin`.

- Check: the merged cells of real law that have no review on `main`:

  ```sh
  git ls-tree -r --name-only origin/main OWL/World |
    sed -n 's#^\(.*/Cells/[^/]*\)/cell\.toml$#\1#p' | grep -v '^OWL/World/ZZ/' |
    while read -r cell; do
      git ls-tree -d "origin/main:$cell/reviews" >/dev/null 2>&1 || echo "$cell"
    done
  ```

- Check: the merged cells of real law that have no cross-read on `main`. Until the ledger exists, the review job chooses among these the cell it assigns:

  ```sh
  git ls-tree -r --name-only origin/main OWL/World |
    sed -n 's#^\(.*/Cells/[^/]*\)/cell\.toml$#\1#p' | grep -v '^OWL/World/ZZ/' |
    while read -r cell; do
      git grep -q '^kind = "cross-read"' origin/main -- "$cell/reviews/" || echo "$cell"
    done
  ```

  On 11 December 2026 the first command listed 15 of the 43 merged Spanish cells, and the second listed all 43: every review of a Spanish cell on `main` was a dual-model reading.
- Say, in the pull request of step 11 and wherever the opening is announced: a merged cell that has no review on `main` is there on a maintainer's reading alone until a review merges.
- Undo: nothing to undo.

### 11. Say that reviews are assigned

Do this in a maintenance pull request. In `CONTRIBUTING.md`, under "What you can contribute today", take out "and reviews are not assigned yet". AGENTS.md tells an agent not to use `owl review-next` while CONTRIBUTING.md says so. A contributor's agent can ask for a review only after this pull request merges.

- Check: on `main`, CONTRIBUTING.md no longer says that reviews are not assigned.
- Undo: revert the pull request.

## Open claims to every account

With `OWL_CLAIMS` = `on`, the claim job grants claims to every account, as [CONTRIBUTING.md](../CONTRIBUTING.md#claims) says. The value `invited`, which grants them only to the accounts that `OWL_INVITED` lists, is not used.

### 12. Read what the claim job would do

- Do: `gh workflow run claims.yml --repo lefttocodify/open-world-laws`.
- Check: the claim job's log prints each decision on the claims waiting, such as a grant, and writes nothing.
- Undo: nothing to undo.

### 13. Switch claims on

- Do: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body on`.
- Check: run the workflow again. The claim job's log does not say that claims are open only to the accounts that `OWL_INVITED` lists.
- Check: an account's earliest claim on each cell gets `claim: granted` and a comment, within the limits in CONTRIBUTING.md. A later claim on that cell gets `claim: refused`.
- Undo: `gh variable set OWL_CLAIMS --repo lefttocodify/open-world-laws --body off`. The job then writes nothing at all. Granted claims stay granted. Until claims are switched on again, no claim lapses, no new claim is decided, and no failing pull request is closed.

### 14. Check that the daily run happens

The workflow's schedule, `17 4 * * *`, is the sweep that lets claims and assignments lapse. Each claim or review request also starts a run.

- Check, the day after step 13: `gh run list --repo lefttocodify/open-world-laws --workflow claims.yml --event schedule` lists a run.
- The first scheduled run was due at 04:17 UTC on 11 December 2026. None had run by 17:00 UTC that day.
- Undo: nothing to undo. If no scheduled run happens, run the workflow by hand each day, as in step 12.

### 15. Say that every account can claim cells

Do this in a maintenance pull request.

- In `CONTRIBUTING.md`, under "What you can contribute today", replace "cells cannot be claimed yet" and the sentence on what to do until claims open. Say instead that every account can claim cells. In its "Claims" section, take out the sentences on the closed beta.
- In `README.md`, under "Contribute", do the same with "Cells cannot be claimed yet" and the sentence after it. Under "With an AI agent", take out the sentence that starts "Until claims open".
- The prompt's steps 3 and 6 read CONTRIBUTING.md, and need no change. Once this merges, an agent that follows the prompt claims a cell.
- Check: on `main`, neither file says that cells cannot be claimed, or that only invited accounts can claim them. `owl submit` from a branch whose claim was granted opens the draft pull request.
- Undo: revert the pull request, then do step 13's undo.

## Later, each when what it feeds is built

### 16. The GitHub App

Create it with these repository permissions, and no others: Contents, read and write; Pull requests, read and write. Install it on this repository only.

- Do: put its client id and its private key in the environment `trusted`, as `APP_CLIENT_ID` and `APP_PRIVATE_KEY`. Use `gh secret set APP_CLIENT_ID --repo lefttocodify/open-world-laws --env trusted` for the id, and the same command for the key, reading it from its file with `< <file>`.
- Check: `gh secret list --repo lefttocodify/open-world-laws --env trusted` lists both names. Only two jobs read them: the `merge` job of `verdict.yml`, once `OWL_AUTOMERGE` is `on` (step 20), and the last step of the `ledger` job of `publish.yml` (step 18).
- Undo: `gh secret delete <name> --repo lefttocodify/open-world-laws --env trusted`, then uninstall or delete the App. After any suspected leak, rotate the key from the App's settings.

### 17. The upload of the data

- Do: put `CLOUDFLARE_ACCOUNT_ID`, `R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY` in the environment `trusted`.
- Do: `gh variable set OWL_DATA_BUCKET --repo lefttocodify/open-world-laws --body <bucket name>`.
- Check: after the next merge, the `upload` job of `publish.yml` runs, and its log ends with how many data files it synced and to which bucket.
- Undo: `gh variable delete OWL_DATA_BUCKET --repo lefttocodify/open-world-laws`. The `upload` job then no longer runs. What it uploaded stays in the bucket.

### 18. The ledger branch

The `ledger` job of `publish.yml` records in the ledger what merged on `main`, and pushes it with a token of the App ([ci.md](ci.md#the-ledger)). It needs no variable: it writes once the branch `ledger` exists, and until then it says that there is none. Do these three steps in order, and only once that job is on `main`: an older `main` cannot read a ledger with no file, and every job that reads the ledger then fails, on pull requests too.

First, create the branch as one commit with no parent and no file. Run this in a new shell, with the git credentials you push to GitHub with. Keep the braces in `${commit}`: in zsh, `$commit:refs` would not name the branch.

```sh
cd "$(mktemp -d)" && git init --quiet
commit=$(git commit-tree "$(git hash-object -w -t tree /dev/null)" -m "ledger: start")
git push https://github.com/lefttocodify/open-world-laws.git "${commit}:refs/heads/ledger"
```

- Check: `gh api repos/lefttocodify/open-world-laws/commits/ledger --jq '[.commit.tree.sha, (.parents | length)]'` prints `["4b825dc642cb6eb9a060e54bf8d69288fbee4904",0]`, the empty tree and no parent.
- Undo: undo the next step, if it is done, then `gh api -X DELETE repos/lefttocodify/open-world-laws/git/refs/heads/ledger`.

Second, add the ruleset that lets only the App write to the branch. Branch protection would not do: GitHub lets an account with admin permission push to a branch whose pushes it restricts. 6163419 is the id of the project's App, `open-world-laws-bot`.

```sh
gh api -X POST repos/lefttocodify/open-world-laws/rulesets --input - <<'EOF'
{
  "name": "ledger: only the project's App writes",
  "target": "branch",
  "enforcement": "active",
  "conditions": {"ref_name": {"include": ["refs/heads/ledger"], "exclude": []}},
  "rules": [{"type": "update"}, {"type": "deletion"}, {"type": "non_fast_forward"}],
  "bypass_actors": [{"actor_id": 6163419, "actor_type": "Integration", "bypass_mode": "always"}]
}
EOF
```

- Check: `gh api repos/lefttocodify/open-world-laws/rules/branches/ledger --jq 'map(.type)'` prints `["update","deletion","non_fast_forward"]`.
- Check: a maintainer's own push is declined. In the same shell as the first step:

  ```sh
  refused=$(git commit-tree "${commit}^{tree}" -p "${commit}" -m "ledger: refused")
  git push https://github.com/lefttocodify/open-world-laws.git "${refused}:refs/heads/ledger"
  ```

  GitHub answers `Cannot update this protected ref`. If it accepts the push, undo both steps and start again.
- Undo: `gh api -X DELETE repos/lefttocodify/open-world-laws/rulesets/<id>`, with the id that `gh api repos/lefttocodify/open-world-laws/rulesets --jq '.[] | select(.name | startswith("ledger")).id'` prints.

Third, start the publish stage by hand, so that its first run records everything merged so far: `gh workflow run publish.yml --repo lefttocodify/open-world-laws --ref main`.

- Check: the summary of the run's `ledger` job lists what it recorded and what it left out, and why, and `git ls-remote https://github.com/lefttocodify/open-world-laws.git refs/heads/ledger` no longer prints the commit of the first step.
- Check: the review job's next run says that it reads the ledger, at the branch's commit. While the branch holds no cell, it says so, and reads `main` alone.
- Undo: undo the second step, then the first. The ledger is then gone, and the next run writes none; the data files say that each cell's level is unknown, as they did before.

## What stays off

### 19. `OWL_CLAIM_BOTS` stays unset

The claim job trusts its own comments, which it posts with the workflow's token as `github-actions[bot]`. The review job and the verdict do not read this variable: they tell the review job's comments by that account's numeric id, 41898282.

- Check: `gh variable list --repo lefttocodify/open-world-laws` shows no `OWL_CLAIM_BOTS`.
- Only if the claim job ever posts with another token: set it to that token's login and to `github-actions[bot]`, comma-separated. The list replaces the default, and a claim that an unlisted account granted holds nothing and never lapses. If the review job ever posts with another token, the numeric id of that token's account goes in `JOB_ACCOUNTS` in `tools/owllib/assignments.py`, a change to the tools, beside 41898282 while an assignment it made is open.
- Undo: `gh variable delete OWL_CLAIM_BOTS --repo lefttocodify/open-world-laws`.

### 20. `OWL_AUTOMERGE` stays unset

Switch it on only once all of these hold:

- the job that judges every open pull request again after `main` changes is built: the open point in [ci.md](ci.md#open-point-a-verdict-goes-stale-when-main-changes);
- every check is built, since a check that is not built keeps every pull request out of automatic merge;
- the App's secrets are in `trusted`, as step 16 says.

Even then, a pull request merges on its own only if all of these hold:

- it passes every check, and no check flags it;
- it declares the kind cell, review, refresh or amendment;
- it changes no build tooling;
- it is not a draft;
- its author has had at least 2 pull requests merged before.

To check and to undo:

- Check: `gh variable list --repo lefttocodify/open-world-laws` shows no `OWL_AUTOMERGE`.
- Undo, if it was switched on: set it to any other value, then turn off each pull request already set to merge. `gh pr list --repo lefttocodify/open-world-laws --json number,autoMergeRequest --jq '.[] | select(.autoMergeRequest != null) | .number'` lists them, and `gh pr merge <number> --repo lefttocodify/open-world-laws --disable-auto` turns each one off.

### 21. Branches need not be up to date before they merge

Keep "Require branches to be up to date before merging" off. With many cell pull requests open, each merge would start the checks of every other one again.

### 22. No merge queue

A merge group runs `ci.yml` on the group's own commit, which holds the pull request's changes. It adds nothing that the verdict trusts.

### 23. No secret outside `trusted`

The check stage runs a pull request's code with a read-only token and no secret.

- Check: `gh secret list --repo lefttocodify/open-world-laws` lists nothing.
- Check: `trusted` is the only environment that holds secrets.
