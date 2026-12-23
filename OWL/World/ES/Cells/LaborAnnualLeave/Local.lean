import OWL.Topics.Labor.AnnualLeave.V1

/-!
# Spain's annual leave: local facts

The worker's kind of employment: article 38.1 of the Workers' Statute sets one least length for
every worker under it, the Statute leaves out the public staff and gives the special employment
relationships rules of their own, and the Organic Law of the Judiciary gives judges their leave.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

/-- A worker's kind of employment. -/
inductive Work where
  /-- An employee under an ordinary contract of the Workers' Statute, as the standard worker is,
  an employee of a public administration under such a contract among them. -/
  | ordinary
  /-- An employee under a special employment relationship that the wording of article 2.1 of the
  Statute in force on the day asked lists, such as a senior manager, a domestic worker or a
  professional sportsperson. -/
  | special
  /-- A member of the public staff whose relationship article 1.3 a) of the Statute leaves out of
  it: a civil servant, or staff whom administrative or statutory rules govern, such as a
  prosecutor and the officials at the service of the courts, but not a judge. -/
  | statutory
  /-- A judge or a magistrate of the judicial career, whose leave article 371 of the Organic Law
  of the Judiciary gives. -/
  | judge
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The worker's kind of employment. -/
  work : Work
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborAnnualLeave
