import OWL.Topics.Labor.ParentalLeave.V1

/-!
# Spain's parental leave: local facts

The facts that lengthen the leave, or keep the cell from giving its pay: how many children are
born, a child's disability, a newborn's stay in hospital, and a parent's pay above the maximum
contribution base. And the facts that give a class of parents an answer of its own: each parent's
kind of employment, since the Workers' Statute leaves out the public staff and gives the special
relationships of employment rules of their own, and the Organic Law of the Judiciary gives judges
their leave; whether a parent dies or is the only parent; and, until 31 December 2016, whether the
family is large or has a member with a disability.
-/

namespace OWL.World.ES.Cells.LaborParentalLeave

/-- A parent's kind of employment. -/
inductive Work where
  /-- An employee under an ordinary contract of the Workers' Statute, as the standard parents
  are; before 8 March 2019, an employee of a public administration too. -/
  | ordinary
  /-- An employee under a special relationship of employment that the wording of article 2.1 of
  the Statute in force on the day asked lists, such as a senior manager, a domestic worker or a
  professional sportsperson. -/
  | special
  /-- A member of the public staff whose relationship article 1.3 a) of the Statute leaves out of
  it: a civil servant, or staff whom administrative or statutory rules govern, such as a
  prosecutor, the court staff and the military, but not a judge. From 8 March 2019, an employee
  of a public administration too, to whom the Statute's twenty-second additional provision
  applies the public staff's leave at a birth. -/
  | statutory
  /-- A judge or a magistrate of the judicial career, whose leave article 373 of the Organic Law
  of the Judiciary gives. -/
  | judge
  deriving DecidableEq, Repr

/-- Which parents the child has during the leave. -/
inductive Parents where
  /-- The mother and the other parent, both living, as in the standard question. -/
  | couple
  /-- The mother alone: she is the child's only parent, «una única persona progenitora». -/
  | single
  /-- The mother dies at the birth or during her leave. -/
  | motherDies
  /-- The other parent dies at the birth or during their leave. -/
  | otherDies
  deriving DecidableEq, Repr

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
  /-- The mother's kind of employment. -/
  motherWork : Work
  /-- The other parent's kind of employment. -/
  otherWork : Work
  /-- Which parents the child has: both, the mother alone, or one who dies. -/
  parents : Parents
  /-- Whether the family is large, «numerosa», or becomes large with the birth, as the Ley
  40/2003, de Protección a las Familias Numerosas, says; the question says it, since the mirror
  does not hold that law. -/
  largeFamily : Bool
  /-- Whether a person in the family other than the children born has a disability. -/
  disabledMember : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborParentalLeave
