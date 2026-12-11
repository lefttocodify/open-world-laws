import OWL.Topics.Gov.Powers.Decree.V1

/-!
# Spain's decree: local facts

Article 78.2 of the Constitution has the standing committee of the Congreso de los Diputados take
on the Congress's powers under article 86 once the Congress is dissolved or its term has expired.
-/

namespace OWL.World.ES.Cells.GovPowersDecree

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the Congress has been dissolved, or its term has expired. -/
  dissolved : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovPowersDecree
