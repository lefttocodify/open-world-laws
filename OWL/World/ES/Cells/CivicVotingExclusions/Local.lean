import OWL.Topics.Civic.VotingExclusions.V1

/-!
# Spain's exclusion from voting: local facts

Who lacks the vote turns on the groups the topic's answer lists, and on one fact more: whether the
citizen was sentenced under the Penal Code of 1973, which went on being applied to the offences
committed while it was in force.
-/

namespace OWL.World.ES.Cells.CivicVotingExclusions

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the citizen was sentenced for an offence to which the Penal Code of 1973 still
  applies, under the first transitional provision of the Penal Code of 1995. -/
  earlierCode : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicVotingExclusions
