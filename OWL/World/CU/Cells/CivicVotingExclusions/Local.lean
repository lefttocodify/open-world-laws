import OWL.Topics.Civic.VotingExclusions.V1

/-!
# Cuba's exclusion from voting: local facts

The topic's answer lists the groups left out of the vote. One fact more matters: whether the citizen
was sentenced for an offence to which the Penal Code of 1987 still applies once the Penal Code of
2022 is in force.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the citizen was sentenced for an offence to which the Ley No. 62 of 1987, the earlier
  Penal Code, still applies, under article 3.1 of the Ley 151/2022. -/
  earlierCode : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicVotingExclusions
