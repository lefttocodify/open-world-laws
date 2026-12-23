import OWL.Topics.Civic.Conscription.V1

/-!
# Spain's conscription: local facts

One fact beyond the standard question: whether the person reaches, in the year, an age outside
the nineteen to twenty-five years that a general declaration of compulsory reservists reaches. The
law draws no line by sex.
-/

namespace OWL.World.ES.Cells.CivicConscription

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the person reaches, in the year, an age outside «una edad comprendida entre
  diecinueve y veinticinco años», in the terms of article 136.1 of the Law 39/2007. -/
  outsideAges : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicConscription
