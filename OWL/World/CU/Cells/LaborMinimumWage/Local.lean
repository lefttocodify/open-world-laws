import OWL.Topics.Labor.MinimumWage.V1

/-!
# Cuba's minimum wage: local facts

What the rule turns on, beyond the topic's standard question: the hours of the worker's week,
whether the wage is earned by an hourly rate, and whether the worker is under a regime that the
labour codes set apart.
-/

namespace OWL.World.CU.Cells.LaborMinimumWage

/-- The hours of the worker's week, as far as the texts tell them apart. -/
inductive Week where
  /-- A full week of 44 hours. -/
  | fortyFour
  /-- A full week of 40 hours. -/
  | forty
  /-- A day and week agreed shorter than the full ones. -/
  | partTime
  /-- A shorter day that a medical commission orders for a graduate of special education. -/
  | assessed
  deriving DecidableEq, Repr

/-- The regimes that the labour codes set apart from the common one. -/
inductive Regime where
  /-- The common regime. -/
  | ordinary
  /-- Work in one of the forms of foreign investment. -/
  | foreignInvestment
  /-- Work of a person deprived of liberty. -/
  | prisoner
  /-- Service on a ship of a foreign owner or operator. -/
  | seafarer
  /-- The military and the civilian workers of the Ministerio de las Fuerzas Armadas
  Revolucionarias and the Ministerio del Interior. -/
  | armedInstitutions
  /-- Work of a foreigner or stateless person who is a temporary resident in Cuba and works with a
  permit, whatever the employer. It is set apart until 24 September 2026; from the next day the
  cell answers for it as for the common regime. -/
  | temporaryResident
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The hours of the worker's week. -/
  week : Week
  /-- Whether the wage is earned by an hourly rate, «por tarifa horaria». -/
  hourly : Bool
  /-- The regime the worker is under. -/
  regime : Regime
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborMinimumWage
