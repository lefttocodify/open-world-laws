---
name: start-here
description: Set up a checkout of Open World Laws, choose a cell and claim it. Use at the start of every contribution, before any other skill.
---

# Start here

## When to use it

At the start of a contribution, in a fresh checkout or before a new cell. Read [AGENTS.md](../../AGENTS.md) in full first: its hard rules hold at every step.

## Steps

1. Choose how to run `owl`. It needs Python 3.11 or newer: check with `python3 --version`. If it is older, every `owl` in these skills means `uv run --python 3.12 --no-project python tools/owl`, which needs [uv](https://docs.astral.sh/uv/); otherwise it means `tools/owl`. Run it from the root of the checkout.

2. Check the git identity. Each commit is signed off by its author, who is the person whose GitHub account submits the work:

   ```sh
   git config user.name
   git config user.email
   ```

   If either is empty or is not that person's, ask them to set it. Never sign off in your own name.

3. Set up, and have every commit checked as it is made:

   ```sh
   owl setup
   uvx --python 3.12 pre-commit install
   ```

   `owl setup` checks Lean, Lake and the GitHub CLI, fetches the text mirror at the commit that `texts-pin.toml` pins, and builds; the first `lake exe owl-audit lint` after it builds the audit program too, so it takes longer than later runs. Each line starts with `ok` or says what is wrong, and the last says whether setup passed. Lean comes from [elan](https://github.com/leanprover/elan), which installs the version `lean-toolchain` names. If the GitHub CLI, `gh`, is not signed in, ask the person to run `gh auth login`; the other steps run without it. Keep the folder that the line `text mirror` names: the law text is there, and [find-sources](../find-sources/SKILL.md) reads it.

4. List the cells that can be taken:

   ```sh
   owl next --jurisdiction ZZ/harbour
   ```

   A cell id is the jurisdiction id, a colon and the topic id, such as `ZZ/harbour:labor.annual-leave`. `owl next` lists 20 cells at most: its last line says how many can be claimed, and when it left some out, the `--limit` that lists them all. `--topic` lists one topic's cells.

5. Find the jurisdiction's folder, as [docs/cells.md](../../docs/cells.md#the-folder) says: `ZZ/harbour` is `OWL/World/ZZ/Harbour/`. If it holds no `SOURCES.md`, the jurisdiction needs a source guide first: follow [write-source-guide](../write-source-guide/SKILL.md) instead, and stop there. Otherwise read its `SOURCES.md` and `jurisdiction.toml`.

6. Read the topic's module in full. It is in `OWL/Topics/`, a folder for each part of the topic id in upper camel case, then the version: `labor.annual-leave` version 1 is `OWL/Topics/Labor/AnnualLeave/V1.lean`. Its opening comment is the topic's guide: the question, the standard facts, the answer, what silence means and what the version leaves out.

7. Claim the cell, if claims are open. While [CONTRIBUTING.md](../../CONTRIBUTING.md) says that cells cannot be claimed yet, skip this step, and do not submit the cell either: write it on a branch, make every check pass, and stop. Once claims are open:

   ```sh
   owl claim ZZ/harbour:labor.annual-leave
   owl status
   ```

   `owl claim` opens a claim issue in the account's name. The claim workflow grants or refuses it, and `owl status` shows which. Start once it is granted. If you cannot finish, give it up with `owl release <cell id> --reason "…"`.

8. Make a branch from `main` as it is now on `lefttocodify/open-world-laws`. `git remote -v` shows what `origin` is. In a clone of the project's own repository, `origin` is the project:

   ```sh
   git switch main
   git pull --ff-only origin main
   git switch -c cell/ZZ-harbour-labor.annual-leave
   ```

   In a clone of a fork, such as `gh repo fork --clone` makes, `origin` is the fork and `upstream` is the project. `owl check` compares the branch with where it left `origin/main`, the fork's own `main`, so bring that up to date too, and the checks see only your changes:

   ```sh
   git switch main
   git pull --ff-only upstream main
   git push origin main
   git switch -c cell/ZZ-harbour-labor.annual-leave
   ```

## Done when

- `owl setup` printed `setup passed`;
- the jurisdiction has a `SOURCES.md`, and you have read it and the topic's module;
- the claim is granted, or claims are not open yet;
- you are on a new branch from an up-to-date `main`.

Go on with [find-sources](../find-sources/SKILL.md).
