import OWL.Topics.Labor.MinimumWage.V1

/-!
# Cuba's minimum wage: local facts

What the rule turns on, beyond the topic's standard question: the hours of the worker's week,
whether the wage is earned by an hourly rate, and whether the worker is under a regime that the
labour codes or the rules on wages set apart.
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

/-- The regimes that the labour codes or the rules on wages set apart from the common one. -/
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
  /-- Work of a foreigner or stateless person who is not a permanent resident in Cuba, with or
  without a work permit and whatever the employer, outside the posts of `foreignInvestmentPost`. It
  is set apart until 24 September 2026; from the next day the cell answers for it as for the common
  regime, since the person is in one of the classifications that article 3.2 of Ley 189/2026 lists.
  -/
  | notPermanentResident
  /-- Work of the same person, where the migratory classification is none of those that article 3.2
  of Ley 189/2026 lists. It is set apart on every day. -/
  | unlistedForeigner
  /-- Work of a person who is not a permanent resident in Cuba, in a senior management post or a
  technical post of a joint venture, a wholly foreign company or an international economic
  association contract that article 28.2 of Ley 118/2014 lets those bodies or parties give to such a
  person. Until 27 June 2014 article 31.2 of Ley 77/1995 says the same. It is set apart until 24
  September 2026. From 25 September 2026 it answers as for `foreignInvestment`, for a person under
  one of the classifications that article 3.2 of Ley 189/2026 lists; who is under none has
  `unlistedForeigner` from that day. -/
  | foreignInvestmentPost
  /-- Work in a budgeted unit, «unidad presupuestada», which is the budgeted sector, «sector
  presupuestado», of Resolución 15/2026. It is set apart from 1 July 2019 to 30 November 2020 and,
  for a week of 40 hours, from 1 July 2026; otherwise the cell answers for it as for the common
  regime. -/
  | budgetedUnit
  /-- Work in a company in the «perfeccionamiento empresarial», for which item Tercero of Resolución
  11/2005 and item Cuarto of Resolución 30/2005 say what it pays over the scale. It is set apart
  until 30 November 2020; from the next day the cell answers for it as for the common regime, since
  item Octavo of Resolución 29/2020 ends that payment. -/
  | improvement
  /-- Work in a company, group or sector whose wage system or scale was approved by a resolution of
  its own, such as those that the first final provision of Resolución 29/2020 lists. It is set apart
  until 30 November 2020; from the next day the cell answers for it as for the common regime. -/
  | ownSystem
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
