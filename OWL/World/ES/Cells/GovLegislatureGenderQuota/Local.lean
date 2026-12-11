import OWL.Topics.Gov.Legislature.GenderQuota.V1

/-!
# Spain's gender quota in the legislature: local facts

From 24 March 2007 to 21 August 2024 article 44 bis.1 of the electoral law asks a list for a
constituency that fills fewer than five seats for a proportion of women and men as close as
possible to equal numbers, in place of the share it asks of other lists.
-/

namespace OWL.World.ES.Cells.GovLegislatureGenderQuota

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the list is for a constituency that fills fewer than five seats. -/
  short : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovLegislatureGenderQuota
