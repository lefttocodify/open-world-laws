import OWL.Topics.Gov.Legislature.GenderQuota.V1

/-!
# Zedland's gender quota: what the rule turns on

Section 6 of the Representation Act does not apply to a list of fewer than five candidates, so the
rule turns on the length of the list. The standard list is a full list for a constituency. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureGenderQuota

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the list has fewer than five candidates. -/
  short : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovLegislatureGenderQuota
