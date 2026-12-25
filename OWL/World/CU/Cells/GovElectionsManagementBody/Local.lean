import OWL.Topics.Gov.Elections.ManagementBody.V1

/-!
# Cuba's election management body: local facts

When the members of the Consejo Electoral Nacional are elected: while the National Assembly sits,
between two of its sessions, in 2019 for the first council, or during an exceptional or disaster
situation.
-/

namespace OWL.World.CU.Cells.GovElectionsManagementBody

/-- When the members of the body are elected. -/
inductive Setting where
  /-- On an ordinary day, while the National Assembly sits. -/
  | session
  /-- On an ordinary day, «entre uno y otro período de sesiones» of the National Assembly
  (Constitution, article 122 k). -/
  | recess
  /-- In 2019, as the first Consejo Electoral Nacional (Ley Electoral of 2019, first transitional
  provision). -/
  | founding
  /-- While one of the «situaciones excepcionales y de desastre» lasts, in which the Consejo de
  Defensa Nacional takes on the powers of the organs of the State (Constitution, article 218).
  Until 9 April 2019, while a «situación excepcional» lasts, in which that council directs the
  country: a state of war or a war, a general mobilisation or a state of emergency (Constitution of
  1976, article 101, and Ley No. 75, article 9). -/
  | exceptional
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- When the members of the body are elected. -/
  setting : Setting
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovElectionsManagementBody
