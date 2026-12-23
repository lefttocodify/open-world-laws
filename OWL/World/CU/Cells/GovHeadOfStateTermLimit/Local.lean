import OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-!
# Cuba's head-of-state term limit: local facts

How the person came to hold the office, or to stay in it, and whether their periods as President of
the Republic follow one another.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateTermLimit

/-- How the person holds the office of President of the Republic. -/
inductive Holding where
  /-- Elected by the National Assembly under article 126, and within the period of that election. -/
  | elected
  /-- Elected in the first election, which the second transitional provision orders. -/
  | firstElection
  /-- Elected under article 131 as the new President, once the absence of the one before is
  definitive. -/
  | replacement
  /-- Elected under article 126, and kept in office by article 132 after the five years, until a
  successor is elected. -/
  | keptOn
  /-- The President of the National Assembly, who holds the office in the interim under
  article 131. -/
  | interim
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How the person holds the office. -/
  holding : Holding
  /-- Whether the person served one period as President of the Republic, left the office, and would
  serve again after the break. -/
  brokenService : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovHeadOfStateTermLimit
