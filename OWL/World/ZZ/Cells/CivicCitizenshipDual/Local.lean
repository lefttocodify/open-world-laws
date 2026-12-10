import OWL.Topics.Civic.Citizenship.Dual.V1

/-!
# Zedland's dual citizenship: what the rule turns on

Whether the law of the applicant's other country lets them give up its nationality. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipDual

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the law of the other country does not allow a person to give up its nationality. -/
  renunciationBarred : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.CivicCitizenshipDual
