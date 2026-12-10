import OWL.Topics.Gov.Constitution.Amendment.V1

/-!
# Zedland's constitutional amendment: what the rule turns on

Part 1 of the constitution is harder to amend than the rest, so the rule turns on whether an
amendment changes Part 1. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovConstitutionAmendment

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the amendment changes Part 1 of the constitution. -/
  partOne : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovConstitutionAmendment
