import OWL.Topics.Gov.Powers.JudicialReview.V1

/-!
# Spain's review of laws: local facts

The kind of statute. The prior appeal of article 79 of the Organic Law of the Constitutional Court
reaches only some kinds: the drafts of organic laws and statutes of autonomy from 25 October 1979
to 7 June 1985, and the drafts of statutes of autonomy and their reforms from 24 September 2015.
-/

namespace OWL.World.ES.Cells.GovPowersJudicialReview

/-- The kind of statute of the Cortes Generales. -/
inductive Statute where
  /-- An ordinary statute: the standard law. -/
  | ordinary
  /-- An organic law that is not a statute of autonomy. -/
  | organic
  /-- A statute of autonomy, or a reform of one. -/
  | autonomy
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The kind of statute. -/
  statute : Statute
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovPowersJudicialReview
