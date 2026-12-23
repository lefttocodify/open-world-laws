# Amendment

<!-- One merged cell's folder, to fix an error that a review, a dispute or an audit found. An amendment of any kind, even to NOTES.md alone, starts a new revision at L1: a cell at L2 goes back to L1 until the new revision is cross-read. -->

## Cell

- Cell id:
- Found by: <!-- the review, dispute or audit, as a link -->

## The error

## The fix

## Correction

<!-- If a determined answer changes, this is a correction: give its reason. The ledger records it and the corrections feed shows it. Otherwise write "None". -->

## Superseded cases

<!-- Each case of a merged review that this change makes false, moved whole from that review's Cases.lean to superseded in its review.toml, with the reason and this pull request's number; and each field that this change adds to Local, which it adds to each literal of Local in every merged review's Cases.lean, with the value the cell's fromStandard gives; or "None". Nothing else in a review changes. Where a new class can be a new value of a fact the cell already has, an enumerated one, prefer that: it touches no review. -->

## Outcomes that are not determined

<!-- Every branch whose outcome is undetermined, not applicable, no rule or delegated, and why. -->

## What could not be checked

<!-- What NOTES.md leaves to a person after the change, and why each flag of the checks is right. A file of cases that is still slow or heavy to build is named here; no text is ever shortened for it. -->

## Model

<!-- The agent and the model used. -->

## Checks

- [ ] `tools/owl check` passes on this cell
- [ ] This pull request changes only this cell's folder
- [ ] Every commit carries the account owner's sign-off line
