# Review

<!-- A reading of one merged cell, assigned by an issue. It adds one folder under the cell's reviews/, named after the issue's number, with review.toml, Cases.lean and NOTES.md, as skills/cross-read-cell says. A fix to the encoding is an amendment pull request of its own. -->

## Cell

- Cell id:
- Assignment: <!-- the issue that assigned the reading, such as #41 -->
- Kind: <!-- cross-read, or dual-model -->
- Commit read: <!-- the commit of main at which the cell was read, as review.toml records it -->

## Model

<!-- The agent and the model used. For a dual-model reading, each commit's Assisted-by or Co-Authored-By line names the model: the trusted stage reads it there, and the reading takes the cell to L2 only from a maintainer's account, with a model other than that of every writer of the cell. -->

## Provisions found

<!-- The provisions your own search found, listed in review.toml before you read the cell's encoding, cases and notes; and each that only one side found, with why. -->

## Blind cases

<!-- How many cases you wrote from the text alone, at least 8: those in Cases.lean, and the mismatches that left it. -->

## Mismatches

<!-- Each case the encoding failed, and how it ended: fixed or blocker, with the amendment pull request, or withdrawn, with the reason. Or "None". -->

## What could not be checked

<!-- What NOTES.md says you could not check, and why each flag of the checks is right. A file of cases that is still slow or heavy to build is named here; no text is ever shortened for it. -->

## Checks

- [ ] I confirmed, quote by quote, that each rule is supported by its citation
- [ ] I listed every class that the provisions I found or the cell cites answer differently, and took up each that has no branch
- [ ] This pull request changes only the cell's `reviews/` folder
- [ ] Every commit carries the account owner's sign-off line
