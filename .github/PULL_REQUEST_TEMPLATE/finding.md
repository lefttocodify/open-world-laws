# Finding

<!-- A conflict between tiers or a dead reference, shown by a theorem the Lean kernel checks. A maintainer reviews it. -->

## What it shows

## The theorem

- Name:
- Cells and provisions it rests on:
- Issue: <!-- the finding issue, such as #123 -->

## Checks

- [ ] `lake exe owl-audit lint` passes
- [ ] `lake build --wfail` passes
- [ ] `lake exe owl-audit axioms` passes
- [ ] The theorem depends on no axiom beyond `propext`, `Classical.choice` and `Quot.sound`
- [ ] Every commit carries the account owner's sign-off line
