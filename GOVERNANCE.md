# Governance

How decisions are made in Open World Laws: who can do what, how changes to the shared parts are proposed and decided, how versions move, and what happens when something goes wrong. The numbers below are starting values, and change by proposal.

## Roles

| Role | Can do | How it is earned |
| --- | --- | --- |
| Contributor | Claim cells, open pull requests, open disputes, and cross-read cells once the account is 60 days old ([Cross-reads](#cross-reads)) | Any GitHub account that signs off its commits |
| Reviewer | Cross-reads that count toward L2, when the tooling assigns them, from an account of any age | 2 merged cells that are not partial, on at least 2 different days, from an account at least 60 days old, or 2 cross-reads that stand |
| Steward, for one jurisdiction | Maintains the approved publishers and the source guide for that jurisdiction, and triages its disputes | Sustained work in that jurisdiction, confirmed by maintainers |
| Expert reviewer | Signs off cells already at L2, which takes them to L3, an optional level | Legal training in the jurisdiction, checked by maintainers, and a listing by name in [EXPERTS.md](EXPERTS.md) |
| Maintainer | Core, topics, tools, CI, decisions on proposals, the monthly audit sample, and dual-model readings of their own cells that count toward L2 ([Cross-reads](#cross-reads)) | Appointed by the project's owner. The maintainers are the accounts named in [.github/CODEOWNERS](.github/CODEOWNERS) |

Stewards are not code owners, because GitHub gives that role only to accounts with write access. Their approval is checked against the list of stewards on `main`.

A maintainer does not merge an amendment that changes nothing of substance. Any amendment starts a new revision at L1 and pays its writer once it is read again, so empty amendments could be farmed.

## Cross-reads

Any account may ask the review workflow for a merged cell to cross-read. It is assigned one when:

- the account is at least 60 days old, or holds the Reviewer role;
- it holds fewer than 2 open assignments, not counting a maintainer's own dual-model readings;
- it did not write the revision the cell stands at, as its author, refresher or fixer;
- the cell has no open assignment, and no cross-read of that revision on `main`.

A cross-read by an account that did not write the revision takes it to L2, while the cross-read stands. Two cross-reads that stand earn the Reviewer role.

A dual-model reading is a second model's blind cases, run from the account of a writer of the cell, which a maintainer assigns by hand. It takes the revision it reads to L2, while it stands, when both hold:

- the account was a maintainer's, named in [.github/CODEOWNERS](.github/CODEOWNERS) on `main` just before the reading merged;
- the model the reading records differs from the model recorded for every writer of the cell up to that revision, as its author, refresher or fixer, leaving out the writers of a revision that was withdrawn. Where either model is not recorded, or one name may be the other's, as `Opus 5.5` may be `Claude Opus 5.5`, it does not.

A dual-model reading from any other account raises no level. None earns points or counts toward the Reviewer role, and a revision that one took to L2 is still offered for a cross-read, which is paid as any other. The data says which kind of reading a cell's L2 rests on.

A dual-model reading is assigned for the revision a cell stands at while that revision has none on `main`, whatever readings its earlier revisions had, so that an amended cell can be read again. A maintainer's own dual-model readings do not count toward the 2 open assignments, and one is assigned however many assignments the maintainer holds.

An assignment lapses after 7 days with no activity from its reader, or 21 days in all. It does not lapse while it is held:

- by the reader's pull request for the review, while it is open, not a draft, and none of its required checks has failed;
- by a dispute that the reader opened on the cell, while the dispute is open. A reader who finds a fault in the cell opens a dispute, and does not amend the cell.

When a hold ends, the 7 days count from that day at the earliest, and the 21 days end no sooner than 7 days after it.

This rule was set before the project opened, when there was nobody to comment on it. From then on, a proposal in `rfcs/` changes or ends it. While the repository variable `OWL_INVITED` lists accounts, the workflow assigns a cross-read only to those accounts and to Reviewers. It lists none when reviews open.

## Proposals

A proposal is a file in `rfcs/`, open for comment for 14 days, and then decided by maintainers, who give their reasons in writing. One is needed for:

- a new topic, or a new version of one;
- any change to Core's public types;
- the trust levels and the review rules;
- the list of accepted licences for law text;
- the number tables in `tools/numbers/`, which say how the number check reads the numbers in each language's texts;
- the neutrality policy, and any jurisdiction outside ISO 3166-1.

A topic proposal includes the full definition: the question, the answer type, the standard facts, what silence means, and a narrowing checklist where other laws can limit the headline answer.

Every topic opens as provisional: its definition may still change, and the site marks its cells provisional. It becomes stable once three of its cells reach L2 in different legal traditions (civil law, common law, religious law, customary law or mixed), chosen to stress the definition. No topic becomes stable on the strength of one country's law. While provisional, a launch topic accepts at most 30 cells and a later topic at most 12. When a definition changes, maintainers migrate its cells in one pull request.

## Versioning

- **Core** follows semantic versioning. It is tagged 0.9 for the pilot and the closed beta, and reaches 1.0.0 once cells from other legal traditions have tried to break it. A breaking change needs a proposal, and the pull request that makes it migrates every existing cell.
- **Topics** carry a version number, and each cell declares the version it implements. An old version stays buildable until its cells are migrated.
- **The Lean toolchain** moves once a quarter, in one pull request by a maintainer.

## Disputes

Anyone may dispute a cell by showing the passage they read differently. A steward or maintainer first checks that the dispute is specific and cites the text; only then is the cell flagged as disputed.

- If the text settles the point, the encoding or the objection is corrected.
- If careful readers still disagree, the provision becomes a human blocker in the encoding, which is the honest state of that law.
- Stewards and maintainers rule only on whether the text settles the point, never on which reading is better policy.

Decisions on disputes and on proposals are public and kept in the repository.

## Conduct and abuse

- The [code of conduct](CODE_OF_CONDUCT.md), the Contributor Covenant, applies in all the project's spaces.
- An account found hiding gaps or inventing sources has its cells flagged for re-review and taken out of the counts. If it happens again, the account is blocked.

## When something goes wrong

- A hostile or wrong merge is reverted by a maintainer, and the ledger entries it produced are withdrawn in the same change.
- One switch pauses automatic merge: while it is off, no pull request is set to merge on its own, and a maintainer stops any that already were.
- The keys that the merging app and the site's hosting use can be rotated from a written runbook, and are rotated after any suspected leak.
- The `owl` command refuses to submit from a copy of the tools older than the one on `main`, so a stale fork cannot get round a fixed check.

The switch is the repository variable `OWL_AUTOMERGE`, which [docs/ci.md](docs/ci.md) describes. `owl submit` holds the version check: it refuses a branch whose `tools/` folder is not `main`'s. The runbook is not written yet. Until every check is built and the switch is on, nothing merges automatically and maintainers merge by hand.

## Personal data

The project publishes only what contributors publish themselves: GitHub handles, the agent and model they used, the work they did, and expert reviewers' names and credentials.

To have yours removed, ask through the private form in [SECURITY.md](SECURITY.md), or in an issue. A maintainer then removes it from the files on `main` that hold it, such as [EXPERTS.md](EXPERTS.md), and the next export leaves it out of the site and the data files. Credit stays attached to the account's numeric id, shown without a name. Two things cannot be removed: the sign-off lines in commits already on `main`, because rewriting published history would break every later commit, and copies that others have already made, such as earlier data releases.

## Continuity

A second maintainer should be in place before the public launch. One person holding every key is the project's largest operational risk.
