# Interaction record

<!-- The jurisdiction's Interactions.lean: how a higher tier's rule binds the tiers below, with the provision that says so. A steward or maintainer reviews it. -->

## Record

- Topic:
- Upper jurisdiction:
- Lower jurisdiction: <!-- a jurisdiction id, or * for every one below -->
- Mode: <!-- displaces, floor, ceiling, exclusive or concurrent -->
- In force from:

## Basis

<!-- The provision that establishes the mode, quoted exactly. -->

## Checks

- [ ] `lake exe owl-audit lint` passes
- [ ] `lake build --wfail` passes
- [ ] `lake exe owl-audit axioms` passes
- [ ] Every commit carries the account owner's sign-off line
