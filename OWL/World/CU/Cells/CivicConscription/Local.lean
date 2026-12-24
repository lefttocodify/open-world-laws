import OWL.Topics.Civic.Conscription.V1

/-!
# Cuba's conscription: local facts

Two facts beyond the standard question: under which provision the person serves, and whether the
person's recruitment was deferred.
-/

namespace OWL.World.CU.Cells.CivicConscription

/-- The provision under which the person serves. -/
inductive ServiceRoute where
  /-- The active service of article 67 of the Ley No. 75, in the general forces. -/
  | ordinary
  /-- Designated for the Ejército Juvenil del Trabajo, article 67 of the Ley No. 75. -/
  | youthArmy
  /-- Left a course for professional soldiers before its end, or broke the contract of one, in the
  terms of articles 45 and 46 of the Decreto-Ley No. 224. -/
  | leftCareer
  /-- Called up by a measure taken in an exceptional situation, article 11 g) of the Ley No. 75. -/
  | exceptional
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The provision under which the person serves. -/
  route : ServiceRoute
  /-- Whether a recruitment commission deferred the person's recruitment, in the terms of
  article 21 of the Decreto-Ley No. 224. -/
  deferred : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicConscription
