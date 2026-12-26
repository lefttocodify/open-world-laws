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
  /-- Work in one of the forms of foreign investment, for a worker who is in none of
  `suppliedWorker`, `jointVentureHire`, `foreignInvestmentPost`, `mariel` and `marielForeign`, such
  as one whom the Cuban party to an association contract hires with no pay agreed for the supply of
  workers. It is set apart until 27 June 2014 and from 25 September 2026. Between the two the cell
  answers for it as for the common regime. -/
  | foreignInvestment
  /-- Work of a Cuban or a permanent resident whom an employing entity, «entidad empleadora»,
  supplies to a joint venture or to a wholly foreign company, or who serves under an international
  economic association contract whose parties agreed a pay for the supply of workers, outside
  `marielForeign`. It is set apart until 24 September 2026. From the next day the cell answers for
  it as for `foreignInvestment`. -/
  | suppliedWorker
  /-- Work of a Cuban or a permanent resident whom a joint venture hires itself, «empresa mixta
  autorizada a contratar directamente». It is set apart from 1 October 2014 to 30 November 2020.
  Until 27 June 2014 and from 25 September 2026 the cell answers for it as for `foreignInvestment`,
  and on the other days as for the common regime. -/
  | jointVentureHire
  /-- Work of a Cuban or a permanent resident whom a Cuban employing entity hires to serve in a
  foreign company, representation, branch or institution established in Cuba, outside foreign
  investment. -/
  | foreignEntityStaff
  /-- Work for a concessionaire or a user of the Zona Especial de Desarrollo Mariel, or for an
  entity that takes part in building its infrastructure, outside `marielForeign`. It is set apart
  until 30 November 2020 and from 1 October 2021. Between the two the cell answers for it as for the
  common regime. -/
  | mariel
  /-- Work for a foreign concessionaire or user of that zone, by a Cuban or a permanent resident. -/
  | marielForeign
  /-- Work of a person deprived of liberty, outside `armedForcesPrisoner`. -/
  | prisoner
  /-- Work of a person deprived of liberty, military or civilian, to whom the norms that the
  Ministerio de las Fuerzas Armadas Revolucionarias approves under the only special provision of
  Decreto-Ley 81/2023 apply. It is set apart from 17 March 2024. Before, the cell answers for it as
  for `prisoner`. -/
  | armedForcesPrisoner
  /-- Service on a ship of a foreign owner or operator. -/
  | seafarer
  /-- Work in another country under a cooperation agreement, a contract for the export of services
  or the like. It is set apart from 25 September 2026. Before, the cell answers for it as for the
  common regime. -/
  | workingAbroad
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
