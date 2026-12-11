import OWL.Topics.Gov.EmergencyPowers.V1

/-!
# Spain's emergency powers: local facts

Article 116.5 of the Constitution has the standing committee of the Congreso de los Diputados take
on the Congress's powers over the states of alarm, exception and siege once the Congress is
dissolved or its term has expired.
-/

namespace OWL.World.ES.Cells.GovEmergencyPowers

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the Congress has been dissolved, or its term has expired. -/
  dissolved : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovEmergencyPowers
