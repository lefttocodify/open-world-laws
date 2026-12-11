import OWL.Topics.Labor.ParentalLeave.V1

/-!
# Spain's parental leave: local facts

The facts that lengthen the leave, or keep the cell from giving its pay: how many children are
born, a child's disability, a newborn's stay in hospital, and a parent's pay above the maximum
contribution base.
-/

namespace OWL.World.ES.Cells.LaborParentalLeave

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How many children are born at the birth: one, or more at a multiple birth. -/
  children : Nat
  /-- Whether the child has a disability, as article 48.6 of the Workers' Statute says. -/
  disability : Bool
  /-- Whether the newborn stays in hospital after the birth for more than seven days, born
  prematurely with low weight or for a clinical condition, as article 48.4 says. -/
  hospital : Bool
  /-- Whether a parent's pay exceeds the maximum contribution base of the year, which article
  19.2 of the General Social Security Act leaves to each year's budget law. -/
  aboveCeiling : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborParentalLeave
