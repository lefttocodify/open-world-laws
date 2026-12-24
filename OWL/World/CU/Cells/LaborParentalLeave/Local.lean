import OWL.Topics.Labor.ParentalLeave.V1
import OWL.Topics.Labor.MinimumWage.V1

/-!
# Cuba's parental leave: local facts

What Decreto-Ley 56/2021 makes the leave turn on, beyond the topic's standard question: the
mother's tie to work, a birth of more than one child, when the birth comes, the death of the mother
or of the child, a pregnancy that keeps the mother from working, the other parent's scheme of
social security, and how the parents' pay compares with the minimum wage, which Cuba's
minimum-wage cell answers.
-/

namespace OWL.World.CU.Cells.LaborParentalLeave

open OWL

/-- The mother's tie to work when her leave would begin. -/
inductive Work where
  /-- An employee whose benefit is counted from her pay, as the standard mother is. -/
  | employee
  /-- A worker of the non-state sector who contributes to a special scheme of social security,
  whose benefit article 36 counts from her contribution base. -/
  | contributor
  /-- A pregnant woman with no employment, whose last contract ended no more than three months
  before the prenatal leave would begin, after more than a year of contracts, as article 21
  says. -/
  | ended
  /-- A student who does not work. -/
  | student
  deriving DecidableEq, Repr

/-- When the birth comes, against the prenatal leave. -/
inductive Birth where
  /-- By the end of the prenatal leave, once it has begun, as in the standard question. -/
  | inTime
  /-- Before the prenatal leave begins. -/
  | beforeLeave
  /-- After the prenatal leave ends, by one week or less. -/
  | weekLate
  /-- After the prenatal leave ends, by more than one week. -/
  | later
  deriving DecidableEq, Repr

/-- What happens to the child, or to every child of the birth. -/
inductive Child where
  /-- The child lives, as in the standard question. -/
  | lives
  /-- The child dies before the birth, at it, or in the first four weeks, by the accident or
  illness that article 22.1 describes. -/
  | diesEarly
  /-- The child dies after the first four weeks and before the postnatal leave ends. -/
  | diesLater
  deriving DecidableEq, Repr

/-- What happens to the mother. -/
inductive Mother where
  /-- The mother lives, as in the standard question. -/
  | survives
  /-- The mother dies at the birth. -/
  | diesAtBirth
  /-- The mother dies during the postnatal leave. -/
  | diesOnLeave
  deriving DecidableEq, Repr

/-- How the average pay, or the contribution base, of the parent who receives a benefit compares
with the minimum wage. -/
inductive Earns where
  /-- Sixty per cent of it reaches the minimum wage, as the cell takes the standard parents. -/
  | above
  /-- It reaches the minimum wage, and sixty per cent of it does not. -/
  | between
  /-- It does not reach the minimum wage. -/
  | below
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The mother's tie to work. -/
  work : Work
  /-- Whether the pregnancy is of more than one child, «múltiple». -/
  multiple : Bool
  /-- When the birth comes. -/
  birth : Birth
  /-- What happens to the child. -/
  child : Child
  /-- What happens to the mother. -/
  mother : Mother
  /-- Whether the mother stops work before the prenatal leave, because a medical certificate says
  that she cannot work in the pregnancy or because she cannot be moved to another post, as
  articles 11.2 and 35 say. -/
  unfit : Bool
  /-- Whether the other parent works in the non-state sector and contributes to a special scheme of
  social security, so that a benefit is counted from their contribution base. -/
  otherContributes : Bool
  /-- How the pay of the parent who receives a benefit compares with the minimum wage. -/
  earns : Earns
  /-- The minimum wage, from Cuba's minimum-wage cell. -/
  minimum : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborParentalLeave
