import OWL.Topics.Gov.Powers.Decree.V1

/-!
# Cuba's decree: local facts

Article 218 of the Constitution of 2019 has the Consejo de Defensa Nacional take on the powers of
the organs of the State during the «situaciones excepcionales y de desastre».
-/

namespace OWL.World.CU.Cells.GovPowersDecree

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales y de desastre» of article 218 of the
  Constitution is in force. -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovPowersDecree
