# Contributing

Thank you for helping. This page says what you agree to when you contribute, how to sign off your work, and how to check it before you send it. Everyone in the project's spaces follows the [code of conduct](CODE_OF_CONDUCT.md).

## What you can contribute today

Every GitHub account can claim cells, as [Claims](#claims) says, and an account at least 60 days old can ask for a merged cell to cross-read, as [Reviews](#reviews) says. A merged cell that has no review on `main` is there on a maintainer's reading alone until a review merges.

A country's cells can be claimed once it has a source guide and a publisher, which a maintainer records once the guide is reviewed, and written once the text mirror holds its law. Most countries have none of these yet, and opening one is a contribution of its own, as is an importer for the text mirror. The [README](README.md#with-an-ai-agent) has a prompt that starts an agent on any of these, and says which to take first.

Every account can also send the other kinds of pull request, such as an amendment, a finding, a proposal or a change to the foundations: the build, the checks, the contracts between the project's parts and the documents. Open an issue first for a change to the foundations larger than a fix, so that it fits the design.

Each kind of pull request has its own template in [.github/PULL_REQUEST_TEMPLATE/](.github/PULL_REQUEST_TEMPLATE/), and may change only the files its kind allows: a cell pull request changes that cell's folder and nothing else. [The default template](.github/pull_request_template.md) lists the kinds.

## What you agree to

By contributing, you agree to the following. Signing off a commit does not by itself cover these points, so they are stated here.

- **Licences in and out.** What comes in is licensed as what goes out. You license code (Lean sources, tools, CI and the build image) under [Apache-2.0](LICENSE), and data and documentation (cell metadata, notes, reviews, registry entries, source guides, documentation and exported data) under [CC BY 4.0](LICENSE-DATA). The data is derived from the encodings, so everything you put in a cell's folder is licensed under both. There is no contributor agreement to sign.
- **The shared attribution line.** You agree that anyone who reuses the project's data or documentation credits it as "Open World Laws contributors, lefttocodify.com", and that reuse need not name you or any other contributor. The project's own pages still show who did what.
- **Law text is not yours to license.** Quoted law text stays under its publisher's terms and is excluded from both licences, as [NOTICE](NOTICE) says. Quote only from the text mirror, never from memory or from a translation.
- **What is published about you.** Your GitHub handle, the agent and model you used, and the work you did are public, on GitHub and on the site. An expert reviewer's name and credentials are published too. Nothing else about you is collected. [GOVERNANCE.md](GOVERNANCE.md) says how to have it removed.

## Sign off every commit

Every commit carries a `Signed-off-by` line, which CI checks. It is the [Developer Certificate of Origin](https://developercertificate.org): it says that the person named has the right to submit the change under the project's licences. Add it with `git commit -s`:

```text
Signed-off-by: Your Name <you@example.org>
```

- The owner of the GitHub account signs off, and is the contributor of record. An agent never signs in its own name and is never the legal author.
- The sign-off names the commit's author, with the same email address. `tools/owl check signoff` checks it.
- Work done with a model's help says so in a trailer that names it, such as `Assisted-by:` or `Co-Authored-By:`.
- A pull request is opened as a draft. Marking it ready for review is the account owner's confirmation that they have read it, and nothing merges while it is a draft.

## Run the checks

[docs/style.md](docs/style.md) is the style guide for code, documents and commits, and says how to run the lint. In short, with [elan](https://github.com/leanprover/elan) and [uv](https://docs.astral.sh/uv/) installed:

```sh
uvx --python 3.12 pre-commit install                               # once: check each commit as you make it
uvx --python 3.12 pre-commit run --all-files                       # every lint
uv run --python 3.12 --no-project python tools/ci/checks.py tests  # the unit tests
lake exe owl-audit lint                                            # the lint, which reads the Lean files before anything builds them
lake build --wfail                                                 # the Lean build, warnings as errors
lake exe owl-audit axioms                                          # the axiom audit, after the build
lake exe owl-audit code                                            # the compiled-code audit, after the build
```

CI runs the same checks on every pull request, and runs them again on each of its commits, so every commit must build and pass on its own. Commit messages follow the format in [docs/style.md](docs/style.md#the-message), and `tools/lint/commit_msg.py` checks them. Then the verdict repeats the checks with the code on `main`, so a pull request that changes the checks is still checked by `main`'s; it decides whether the pull request passes and whether it merges on its own. [docs/ci.md](docs/ci.md) explains the stages.

## The owl command

`tools/owl` wraps the steps of a contribution. It needs Python 3.11 or newer and nothing outside the standard library; with uv, run it as `uv run --python 3.12 --no-project python tools/owl <command>`.

```sh
tools/owl setup                                     # check Lean and the GitHub login; fetch the texts; build
tools/owl mirror                                    # the folder that holds the pinned texts
tools/owl check                                     # the checks that need no Lean, on your branch
tools/owl check scope --kind cell                   # one check, for one kind of pull request
tools/owl check hash ZZ/wage-act/3@2026-01-01.en.md # a snapshot of the text mirror, against its manifest
tools/owl request-source ES <link>                  # ask the text mirror for law text
tools/owl next --jurisdiction ES                    # the cells that can be claimed
tools/owl claim ES:labor.minimum-wage               # claim one
tools/owl status                                    # your claims and pull requests
tools/owl release ES:labor.minimum-wage --reason "..."  # give a claim up, and say why
tools/owl review-next                               # ask for a merged cell to cross-read
tools/owl new-guide ES                              # a source guide, from the template
tools/owl new-cell ZZ/harbour:labor.annual-leave --from 2026-01-01  # a new cell, from the template
tools/owl submit                                    # push, and open the pull request as a draft
```

- `setup` keeps the text mirror at the pinned commit in a cache outside the repository: `OWL_CACHE` if set, or the user cache folder. It checks the mirror's manifest against the SHA-256 in `texts-pin.toml`. `mirror` prints that folder again, without setting up.
- `check` compares your branch with where it left the project's `main`: that of the remote whose address is `lefttocodify/open-world-laws`, which a clone of a fork names `upstream`, or else `origin/main`. Its checks are `scope` (the pull request changes only what its kind allows), `schema` (`cell.toml` and `jurisdiction.toml` follow their contracts), `signoff`, `hash` (the mirror matches its pin, and a branch that moves the pin keeps all that the mirror held: [docs/ci.md](docs/ci.md#a-move-of-the-pin)), `publisher` (each text the pinned mirror holds is on a domain of a publisher that the registry lists, with that publisher's licence and a tier that fits it: [docs/ci.md](docs/ci.md#the-publisher-check)), and `lint`, which runs `lake exe owl-audit lint` on the Lean files you committed; [docs/lint.md](docs/lint.md) says what it allows. Among what it refuses is a case proved by `decide` where `and_intros <;> rfl` proves it, since such cases make a build slow and heavy: [docs/cells.md](docs/cells.md#how-a-case-is-proved) says which form a case takes, and why no text is ever shortened for it. Six checks read what the lint read: `quote` (every quote in `jurisdiction.toml`, a cell or an interaction record is in its snapshot, word for word, and at least 20 characters long), `number` (every figure of a determined answer is in a quote it rests on), `conformance` (the cell agrees with its folder, its `cell.toml` and `main`'s topics), `cases` (at least 5 cases of your own, and a case for every branch that gives a determined answer), `classes` (each class that a cell's `NOTES.md` lists under "Classes" names the branch that answers it, in every version it holds for, or says that the text gives it no different answer, and every exception is listed) and `review` (a review's record is whole, and agrees with the cell it read). The number check reads numbers in English, French and Spanish quotes, in digits and in words, with the tables in `tools/numbers/`, which change by proposal; a figure it cannot find is flagged for a person, never failed. [docs/ci.md](docs/ci.md) says what each check decides. Name the kind of pull request with `--kind`, such as `--kind cell`; without it, `scope` says which kinds the change fits.
- `request-source` opens the text mirror's form with the jurisdiction, the link and what you give with `--provisions` and `--why` filled in. The link must be on a domain of one of the jurisdiction's approved publishers: the official publisher's wherever the text can be had there, live or in a web archive's capture, and a secondary publisher's only where it cannot, as [the text mirror's rule](https://github.com/lefttocodify/open-world-texts/blob/main/schemas/README.md#a-text-from-a-secondary-publisher) says. For a secondary publisher's link, the command says so, and the request then says where the official file was looked for.
- `next` lists the cells that can be claimed: those of a registered place with law of its own, a source guide and a publisher, that are not blocked, not merged and not claimed. With `--jurisdiction`, the place's own cells come first, then those of the places below it. Before the cells it says which places must be opened first, as [skills/open-country](skills/open-country/SKILL.md) says: the place named, with what it lacks, and how many others with law of their own still lack a source guide or a publisher.
- `claim` opens a claim issue as the claim form does, with the form's two commitments ticked in your name. `release` gives a claim up with the reason, which stays on the issue for the next person. `status` shows your claims, with when each lapses, and your pull requests.
- `new-cell` writes a new cell's five files from the templates in `templates/cell/`, with its id, namespace, topic, first day and languages filled in. Where the law goes, `Encoding.lean` names `writeTheCitation` and `writeTheOutcome`, which the lint reports until the law is written in their place, and `Cases.lean` holds no case. `new-guide` writes a jurisdiction's `SOURCES.md` from `templates/source-guide/`, with the publishers, languages and calendar its `jurisdiction.toml` records. Both refuse to write over a file that is there.
- `submit` runs every check of `check` on your branch and refuses while one fails, while `main`'s `tools/` differ from your branch's, and, for a cell, while you hold no granted claim on it. Then it pushes the branch to `origin` and opens the pull request as a draft, with the template of its kind filled in: the cell id, the topic version and the claim, the model from each commit's `Assisted-by` or `Co-Authored-By` line, each outcome that is not determined, the choices the encoding makes, from `NOTES.md`, and what could not be checked, from `NOTES.md` and the checks' flags. For a review, it fills in the assignment, the kind, the commit read, the provisions, the count of blind cases and the mismatches from `review.toml`, and what could not be checked from the review's `NOTES.md` and the checks' flags. For a refresh or an amendment, it gives each outcome that is not determined and what could not be checked, as for a cell, and lists each case of a merged review that the change moves to `superseded`, and each field it adds to `Local` that a merged review's literals take. It ticks a box only where a check established it. Marking the pull request ready for review is yours to do, after reading it. `--dry-run` prints the pull request and sends nothing; where a real submit would refuse, its last line says why, and it exits with the same status.
- `review <cell id> --assignment <n> --model <model>` writes the three files of a review of a merged cell you were assigned, from the template, `review <cell id> --assignment <n> --score` runs the review's cases against the cell and drafts a mismatch for each that fails, and `review <cell id> --assignment <n> --mutants` makes copies of the cell, each with one change to its encoding, and lists each change that no case notices. [skills/cross-read-cell](skills/cross-read-cell/SKILL.md) gives the steps.
- `review-next` asks for a merged cell to cross-read. It opens a review request as the review form does, with the form's commitments ticked in your name, and the review workflow assigns the cell in a comment on it, or says why it cannot. You do not choose the cell. It refuses while a request of yours waits for its answer, and while you hold 2 assignments, not counting a maintainer's own dual-model readings.
- `refresh` is not built yet, and says what it waits for.

## Claims

A claim reserves one cell while you encode it. A cell can be claimed once its place has a source guide, `SOURCES.md`, and at least one publisher in its `jurisdiction.toml`, which a maintainer records once the guide is reviewed. The claim workflow refuses a claim on a cell of a place with law of its own that lacks either, and says which: the place must be opened first, as [skills/open-country](skills/open-country/SKILL.md) says. The claim workflow grants or refuses claims one at a time, and the earliest claim on a cell wins. An account holds at most 3 claims at once, or 10 once it has 5 merged cells and 1 merged cross-read. A claim lapses after 7 days without activity, that is without a comment from you on the claim or a change to your pull request for the cell, and after 21 days in all. It does not lapse while your pull request for the cell is open, not a draft and with no required check failed. Once such a hold ends, at least 7 days are left. A pull request whose checks have failed for 7 days is closed. These values are starting points, and may change.

## Reviews

A cross-read is a second reading of a merged cell, by an account that did not write the revision it reads. [skills/cross-read-cell](skills/cross-read-cell/SKILL.md) gives its steps, and [GOVERNANCE.md](GOVERNANCE.md#cross-reads) its rule.

Ask for one with the [review form](https://github.com/lefttocodify/open-world-laws/issues/new?template=review.yml), or with `tools/owl review-next`. The review workflow assigns you a cell in a comment on the request, or refuses the request and says why. It assigns a cell to any account that is at least 60 days old, or that holds the Reviewer role, and an account holds at most 2 open assignments at a time. You do not choose the cell: it is the merged cell of real law that has waited longest for a cross-read, among those whose revision you did not write and that you were not assigned before.

An assignment lapses after 7 days without activity, that is without a comment from you on the request or a change to your pull request for the review, and after 21 days in all. It does not lapse while your pull request for the review is open, not a draft and with no required check failed, or while a dispute that you opened on the cell is open. Once such a hold ends, at least 7 days are left. An assignment is done once its review is on `main`. Close the request to give it up, and say why.

Two cross-reads that stand earn the Reviewer role. A maintainer assigns a dual-model reading by hand, as they can a cell of Zedland or Harbour City. It is assigned for the revision the cell stands at while that revision has none on `main`, whatever readings its earlier revisions had, and a maintainer's own dual-model readings do not count toward the 2 open assignments. It takes the revision it reads to L2 only from a maintainer's account, with a model other than that of every writer of the cell ([GOVERNANCE.md](GOVERNANCE.md#cross-reads)); from any other account it raises no level. A cell at L2 on a dual-model reading is still offered for a cross-read.

## Issues

- To claim a cell, ask for one to review, dispute one, ask for a new jurisdiction or report a finding, use the matching [issue form](https://github.com/lefttocodify/open-world-laws/issues/new/choose).
- Missing or newer law text is requested in [open-world-texts](https://github.com/lefttocodify/open-world-texts), not here. `tools/owl request-source` fills in its form.
- Security problems and takedown requests go through [SECURITY.md](SECURITY.md), not a public issue.
