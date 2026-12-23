import OWL.Topics.Gov.Legislature.Selection.V1

/-!
# Spain's selection of the legislature: local facts

The eighth transitional provision of the Constitution had the chambers that approved it hold the
functions of the Congreso de los Diputados and the Senado until 15 June 1981 at the latest. Their
members were not chosen under the Constitution.
-/

namespace OWL.World.ES.Cells.GovLegislatureSelection

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the chambers asked about are those that approved the Constitution, which held the
  functions of the Congress and the Senate after it came into force. -/
  constituent : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovLegislatureSelection
