# Points

Points count the work each account has done for the project. They are computed from the ledger alone ([docs/ci.md](ci.md#the-ledger)), with the formula in `tools/points.toml`, the one file that holds the numbers. Nothing that a pull request says about itself counts, and nothing is read from GitHub. The same ledger always gives the same points. They are not the board's human points, which count the points a cell leaves to a person's judgment.

Points go to the GitHub account that submitted the work. The ledger names it by its permanent number, and the board shows its login, with the agent and the model it named for the work beside it.

## What earns points

| Rule | Points | For | Paid when |
| --- | --- | --- | --- |
| `cell` | 10 | Writing a cell: to the author of its first revision | That revision, or a later one, is settled at L2 |
| `cross_read` | 15 | The first cross-read of a revision by someone who did not write it: to its reviewer | That revision, or a later one, is settled at L2, and not before the day of the cross-read |
| `refresh` | 5 | A refresh: to its writer | Its revision, or a later one, is settled at L2 |
| `amendment` | 5 | An amendment: to its writer | Its revision, or a later one, is settled at L2 |
| `scan` | 5 | Extra, to a cell's author, where its first revision cites a text that exists only as scans, typed out (`official-transcribed`) | With the cell |
| `first_done` | 5 | Extra, to the author of a jurisdiction's first done cell | With the cell, and not before the board shows the cell done |
| `provision` | 3 | Each provision brought into the text mirror: once, to the account that asked for it | The first revision that cites it is settled at L2 |
| `dispute` | 10 | A dispute upheld: to the account that opened it | The dispute is upheld |
| `source_guide` | 15 | A jurisdiction's first source guide: to its writer | It merges, after a person reviewed it |
| `interaction_record` | 5 | An interaction record: to its writer | It merges |
| `importer` | 30 | A publisher's importer in the text mirror: once for each publisher of a jurisdiction, to its writer | The first revision that cites a text of that publisher, fetched after the importer merged, is settled at L2 |
| `finding_check` | 1 | A batch of findings of the [audits](https://github.com/lefttocodify/open-world-audits), checked: to the account that checked it | It merges there, after a maintainer had some of its answers read again |
| `misreading` | 3 | Extra, once for a batch, where at least one of its findings is withdrawn because the parser misread the text | With the batch: each withdrawal was read again before the merge |

A revision is settled at L2 when a cross-read by someone who did not write it takes it to L2, a maintainer's dual-model reading takes it to L2, or an expert's review takes it to L3, and some answer it gives, on some day, is settled: determined, not applicable, no rule or delegated. A dual-model reading takes a revision to L2 only when it came from a maintainer's account, named in `.github/CODEOWNERS`, with a model other than that of every writer of the cell, each model recorded ([GOVERNANCE.md](../GOVERNANCE.md#cross-reads)). The day is that of the first review that took the revision to its level. A cell with gaps for some days or some parts counts in full. A revision whose every answer is undetermined is not settled, and its work waits until a later revision is settled at L2.

## When points are paid

- Points are pending from the day the ledger records the work, and paid from the day the rule's condition is met. The board shows both, and only paid points set its order.
- A refresh or an amendment of any kind, even one that changes only `NOTES.md`, starts a new revision at L1, so a cell at L2 goes back to L1 until the new revision is read again. Points already paid stay paid; the new revision's writer and its cross-reader wait for its own review. A reading takes to L2 only the revision it read. A maintainer does not merge an amendment that changes nothing of substance.
- A dispute is pending while it is open. A maintainer records it once a steward or maintainer has checked that it is specific and cites text, and records the decision.
- The points are computed again from the whole ledger each time, so a change to the formula applies to past work too.

## What earns nothing

- Reading your own revision. A cross-read by the revision's author, refresher or fixer raises no level and earns nothing.
- A dual-model reading, even one that takes its revision to L2. A cross-read of the same revision is still paid to its reviewer, from the day of the cross-read, when it is the first cross-read of the revision by someone who did not write it and no expert's review came before it.
- An expert's review: experts earn named credit, not points. Where an expert's review comes first, no cross-read is paid for that revision.
- A migration, and the credit of importers and transcribers on a cell.
- A dispute rejected, or a dispute of a revision that its opener wrote.
- Anything about Zedland and Harbour City, whose law is invented.
- Work whose merge was reverted. A maintainer withdraws its ledger entries, and its points go, even once paid. A cell reverted for an invented source loses its points this way, and so does the cross-read of the revision withdrawn. The ledger job itself withdraws the entry of a batch of findings that was taken out of the audits' repository.

## Firsts

The board shows each account's firsts, which stay once reached: a jurisdiction's first done cell, the cell that completes a country, with every launch topic done, and the cell that completes a topic, with every cell of the topic in the total done. Each is shown with the author of the cell, and only the first done cell earns points. A first goes only if the revision it names is withdrawn.

## The order of the board

Accounts are ordered by points paid, most first. With the same points, the account whose last points were paid first comes first, then the lower account number. Accounts with the same points share a place, and the places after them are skipped.

## Where it is

- The formula: `tools/points.toml`, contract `points-formula/1`. A change to a number is a change to that file and to this page, in a pull request of its own; a test fails when the two differ.
- The points: `tools/owllib/points.py`, which writes a `points/1` file from the ledger. The board copies its accounts into `contributors` ([docs/export.md](export.md)).
- `tools/owl points [ACCOUNT] [--ledger DIR]` prints an account's points, and why, from a local copy of the ledger.
- The contracts, and what the ledger records for each rule: `tools/schemas/README.md`.
