---
name: start-here
description: Set up a checkout of Open World Laws and choose the work - a cross-read, opening a country, an importer or a new cell - and, for a new cell, choose it and claim it. Use at the start of every contribution, before any other skill.
---

# Start here

## When to use it

At the start of a contribution, in a fresh checkout or before a new cell. Read [AGENTS.md](../../AGENTS.md) in full first: its hard rules hold at every step.

## Choose the work

Every kind of work starts with steps 1 to 3 below. Then, unless the person named the work or a place, propose the first of these that is open to them. [CONTRIBUTING.md](../../CONTRIBUTING.md) says what is open today:

1. **Cross-read one of Spain's cells**: the second, independent reading that takes a merged cell from L1 to L2. Follow [cross-read-cell](../cross-read-cell/SKILL.md).
2. **Open a country**: write its source guide, propose its publishers and bring in its first texts, so that its cells can be written. Ask the person which country, and follow [open-country](../open-country/SKILL.md).
3. **Write an importer**, which reads one publisher's pages into the text mirror. It is a contribution to [open-world-texts](https://github.com/lefttocodify/open-world-texts), whose [importer skill](https://github.com/lefttocodify/open-world-texts/blob/main/tools/importer/SKILL.md) gives its steps. It can start once the country's `jurisdiction.toml` here names the publisher, so opening the country comes first.
4. **Write a cell**, in a place that has a source guide and whose law the text mirror holds. Go on with step 4.

Where the person named a place, go on with step 4, which lists its cells: step 5 says when the place has to be opened first. Where every cell there is written, as in Spain, tell them, and propose a cross-read.

## Steps

1. Choose how to run `owl`. It needs Python 3.11 or newer: check with `python3 --version`. If it is older, every `owl` in these skills means `uv run --python 3.12 --no-project python tools/owl`, which needs [uv](https://docs.astral.sh/uv/); otherwise it means `tools/owl`. Run it from the root of the checkout.

2. Check the git identity. Each commit is signed off by its author, who is the person whose GitHub account submits the work:

   ```sh
   git config user.name
   git config user.email
   ```

   If either is empty or is not that person's, ask them to set it. Never sign off in your own name. The address is published in every commit and in its sign-off, on a public repository. A person who would keep their own address out of it can use the one GitHub gives the account for commits, which this prints, and set it for this checkout with `git config user.email`:

   ```sh
   gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"'
   ```

3. Set up, and have every commit checked as it is made:

   ```sh
   owl setup
   uvx --python 3.12 pre-commit install
   ```

   `owl setup` checks Lean, Lake and the GitHub CLI, fetches the text mirror at the commit that `texts-pin.toml` pins, and builds; the first `lake exe owl-audit lint` after it builds the audit program too, so it takes longer than later runs. Each line starts with `ok` or says what is wrong, and the last says whether setup passed. Lean comes from [elan](https://github.com/leanprover/elan), which installs the version `lean-toolchain` names. Where setup says that `lean` is not on the PATH but elan's bin folder holds it, add that folder to the PATH of the shell you run commands in, as `export PATH="$HOME/.elan/bin:$PATH"`, and run setup again; do the same in each new shell. If the GitHub CLI, `gh`, is not signed in, ask the person to run `gh auth login`; the other steps run without it. Keep the folder that the line `text mirror` names: the law text is there, and [find-sources](../find-sources/SKILL.md) reads it.

4. List the cells that can be taken:

   ```sh
   owl next --jurisdiction ZZ/harbour
   ```

   A cell id is the jurisdiction id, a colon and the topic id, such as `ZZ/harbour:labor.annual-leave`. `owl next` lists 20 cells at most: its last line says how many can be claimed, and when it left some out, the `--limit` that lists them all. `--topic` lists one topic's cells. Where it says that the country has no source guide or no publisher yet, step 5 says what to do. Where it lists none for another reason, every topic there is written, claimed or blocked, or the place has no law of its own: tell the person, who can choose another place or other work.

5. Find the jurisdiction's folder, as [docs/cells.md](../../docs/cells.md#the-folder) says: `ZZ/harbour` is `OWL/World/ZZ/Harbour/`. A place can be registered long before anyone can write its cells. If the folder holds no `SOURCES.md`, its `jurisdiction.toml` records no publisher, or the text mirror holds no text of the place, as step 2 of [find-sources](../find-sources/SKILL.md) lists them, no cell there can be written yet, whatever `owl next` lists: follow [open-country](../open-country/SKILL.md) instead, which leads through the source guide, the publisher, the first texts and the first cell, and stops at each pull request. If the place is not registered, follow [add-jurisdiction](../add-jurisdiction/SKILL.md). Otherwise read its `SOURCES.md` and `jurisdiction.toml`.

6. Read the topic's module in full. It is in `OWL/Topics/`, a folder for each part of the topic id in upper camel case, then the version: `labor.annual-leave` version 1 is `OWL/Topics/Labor/AnnualLeave/V1.lean`. Its opening comment is the topic's guide: the question, the standard facts, the answer, what silence means and what the version leaves out. The classes of person or case it names are examples: a cell has an exception for every class that a provision in the mirror answers differently, whether or not the cell cites it ([AGENTS.md](../../AGENTS.md#hard-rules)). Then see what the mirror holds on the topic, with steps 2 and 3 of [find-sources](../find-sources/SKILL.md), before you claim the cell. Where its whole answer, on every day, would wait for texts that the mirror does not hold, do not claim it: the texts go into the mirror first, and the cell is claimed after. Ask for them, as step 7 there says, and choose another cell.

7. Claim the cell. While [CONTRIBUTING.md](../../CONTRIBUTING.md) says that cells cannot be claimed yet, skip this step, and do not submit the cell either: write it on a branch, make every check pass, and stop. Otherwise:

   ```sh
   owl claim ZZ/harbour:labor.annual-leave
   owl status
   ```

   `owl claim` opens a claim issue in the account's name and prints its address, or says why the cell cannot be claimed, such as that someone else has claimed it. The claim workflow then grants or refuses the claim. Until it has, `owl status` says that the claim is waiting for it, which can take a while when many runs are queued. Start once the claim is granted. If you cannot finish, give it up with `owl release <cell id> --reason "…"`.

   A refused claim is closed, with the label `claim: refused` and a comment that starts "Refused:" and says why, so `owl status` no longer lists it. Then stop: give the person the comment's own words, which `gh issue view <number> --repo lefttocodify/open-world-laws --comments` shows, and what they can do next. Where the cell is merged, blocked or held by an earlier claim, they can choose another, from `owl next`. Where the place has no source guide or no publisher yet, the country has to be opened first, as step 5 says. Where the account holds as many claims as it may, they can finish one or release it. [Choose the work](#choose-the-work) lists what else they can do. Do not work on a cell without a granted claim.

8. Make a branch from `main` as it is now on `lefttocodify/open-world-laws`. `git remote -v` shows which remote that is. In a clone of the project's own repository, `origin` is the project:

   ```sh
   git switch main
   git pull --ff-only origin main
   git switch -c cell/ZZ-harbour-labor.annual-leave
   ```

   In a clone of a fork, such as `gh repo fork --clone` makes, `origin` is the fork and `upstream` is the project. Take `main` from `upstream`:

   ```sh
   git switch main
   git pull --ff-only upstream main
   git switch -c cell/ZZ-harbour-labor.annual-leave
   ```

   `owl check` compares the branch with where it left the `main` of the remote whose address is the project's, `upstream/main` here, so the checks see only your changes, and the fork's own `main` need not be brought up to date. Do not push to it to bring it up to date: once the project has changed one of its workflows since the fork was made, GitHub refuses that push unless the token has the `workflow` scope, which `gh auth login` does not ask for by default.

## Done when

- `owl setup` printed `setup passed`, and the work is chosen;
- for a cell, the jurisdiction has a `SOURCES.md`, and you have read it and the topic's module;
- for a cell, the claim is granted, or claims are not open yet;
- you are on a new branch from an up-to-date `main`.

For a cell, go on with [find-sources](../find-sources/SKILL.md); for other work, with its own skill.
