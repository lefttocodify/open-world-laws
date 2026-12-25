import OWL.Topics.Civic.VotingExclusions.V1

/-!
# Cuba's exclusion from voting: local facts

The topic's answer lists the groups left out of the vote. One fact more matters: which Penal Code
applies to the offence a citizen was sentenced for. Each code keeps the offences committed while it
was in force, unless the later one is more favourable, and each has its own rule on the loss of the
vote.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

/-- The Penal Code that applies to the offence a citizen was sentenced for. -/
inductive Code where
  /-- The code in force on the day of the question, or no sentence at all: the standard citizen. -/
  | current
  /-- The Ley No. 62 of 1987, which applies to an offence committed from 30 April 1988 to 28
  November 2022, unless the Ley 151/2022 is more favourable. Until 28 November 2022 it is the code
  in force, and this value answers as `current`. -/
  | of1987
  /-- The Ley No. 21 of 1979, which applies to an offence committed while it was in force, from 1
  November 1979 to 29 April 1988, unless a later code is more favourable. -/
  | of1979
  /-- The Código de Defensa Social of 1936, with the other penal laws that the Ley No. 21 repealed.
  It applies to an offence committed while it was in force, before 1 November 1979, unless a later
  code is more favourable. The Ley No. 21 also kept it for a time for those from 14 to 16. -/
  | of1936
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The Penal Code that applies to the offence the citizen was sentenced for. The standard
  question takes the code in force. -/
  code : Code
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicVotingExclusions
