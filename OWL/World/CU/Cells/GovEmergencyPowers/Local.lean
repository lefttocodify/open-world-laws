import OWL.Topics.Gov.EmergencyPowers.V1

/-!
# Cuba's emergency powers: local facts

Cuban law answers apart for the general mobilisation and, from 10 April 2019, for the disaster
situation. In 2026 two laws add rules on the rights, during these situations, of children and
adolescents and of foreigners.
-/

namespace OWL.World.CU.Cells.GovEmergencyPowers

/-- The situations short of war that Cuban law has declared or decreed. -/
inductive Situation where
  /-- The state of emergency, "estado de emergencia": the standard question. -/
  | emergency
  /-- The general mobilisation, "movilización general". -/
  | mobilisation
  /-- The disaster situation, "situación de desastre", which the law has from 10 April 2019. -/
  | disaster
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Which situation is declared. -/
  situation : Situation
  /-- Whether the person whose rights are at stake is under eighteen, as article 3.1 of the Ley
  No. 178/2025 counts children and adolescents. -/
  child : Bool
  /-- Whether that person is a foreigner, or a stateless person, whom article 2.3 of the Ley No.
  173/2024 treats as one. -/
  foreigner : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovEmergencyPowers
