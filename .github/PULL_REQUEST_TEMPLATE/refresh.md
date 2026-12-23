# Refresh

<!-- One merged cell, when a provision it cites has a newer version in the text mirror or its topic's review period has run out. -->

## Cell

- Cell id:
- Why: <!-- a newer version of a provision, or the review period -->

## Provisions with a newer version

<!-- Each provision, its old and new version dates, and whether its text changed. -->

## Search record

<!-- For a cell past its review period: the dated search for new laws that narrow the answer, even where no text changed. -->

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
