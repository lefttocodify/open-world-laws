import OWL.Topics.Gov.HeadOfState.Selection.V1

/-!
# Cuba's selection of the head of state: local facts

How the person comes to hold the office of President of the Republic, and whether an exceptional
or disaster situation lasts in the country when the President would be elected.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateSelection

/-- How the person comes to hold the office of President of the Republic. -/
inductive Holding where
  /-- By election, for a full period, for the rest of a mandate or to replace another President. -/
  | elected
  /-- In the interim, as President of the National Assembly, while the offices of President and
  Vice President of the Republic are both vacant (Constitution, article 131). -/
  | interim
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How the person comes to hold the office. -/
  holding : Holding
  /-- Whether one of the «situaciones excepcionales y de desastre», in which the Consejo de Defensa
  Nacional takes on the powers of the organs of the State (Constitution, article 218), lasts when
  the President would be elected. -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovHeadOfStateSelection
