# Pull request

<!-- Most pull requests are of one kind, and each kind has its own template in .github/PULL_REQUEST_TEMPLATE/. Open the pull request with ?template=<file> added to its address, or with `gh pr create --template <file>`. CI rejects a pull request that changes more than its kind allows. -->

| Kind | Template | May change |
| --- | --- | --- |
| Source guide | `source-guide.md` | The jurisdiction's `SOURCES.md`, and proposed publisher entries in its `jurisdiction.toml` |
| Cell | `cell.md` | That cell's folder, and nothing else |
| Review | `review.md` | That cell's `reviews/` folder |
| Refresh | `refresh.md` | The cell, when a provision it cites has a newer version or its review period has run out |
| Amendment | `amendment.md` | One merged cell's folder, to fix an error that a review, dispute or audit found |
| Interaction record | `interaction.md` | The jurisdiction's `Interactions.lean` |
| Jurisdiction entry | `jurisdiction.md` | A new jurisdiction's folder and its `jurisdiction.toml` |
| Finding | `finding.md` | The theorem that shows it |
| Query | `query.md` | `OWL/Queries/` |
| Proposal | `proposal.md` | One new file in `rfcs/` |

## What this changes

## How it was checked

- [ ] `uvx --python 3.12 pre-commit run --all-files` passes
- [ ] `lake exe owl-audit lint` passes
- [ ] `lake build --wfail` passes
- [ ] `lake exe owl-audit axioms` passes
- [ ] Every commit carries a sign-off line (`git commit -s`)
