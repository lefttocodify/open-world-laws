import OWL.Topics.Civic.CompulsoryVoting.V1

/-!
# Zedland's compulsory voting: what the rule turns on

Whether the voter who did not vote gives an excuse. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCompulsoryVoting

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The voter gives an excuse for not voting. -/
  excuse : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.CivicCompulsoryVoting
