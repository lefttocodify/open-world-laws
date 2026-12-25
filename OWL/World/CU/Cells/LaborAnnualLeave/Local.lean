import OWL.Topics.Labor.AnnualLeave.V1

/-!
# Cuba's annual leave: local facts

What the rule turns on, beyond the topic's standard question: whether the worker works eleven
months, whether the work is part-time, whether the employer keeps the worker at work instead of
the leave, and whether the worker is under a regime that the labour codes set apart.
-/

namespace OWL.World.CU.Cells.LaborAnnualLeave

/-- The regimes that a labour code sets apart, on the leave, from the common one. -/
inductive Regime where
  /-- The common regime, as the standard worker's. -/
  | ordinary
  /-- Work for a natural person authorised to act as an employer. -/
  | naturalPerson
  /-- The military and the civilian workers of the Ministerio de las Fuerzas Armadas
  Revolucionarias and the Ministerio del Interior, reservists in their Servicio Militar Activo
  among them. -/
  | armedInstitutions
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
  or the like. -/
  | workingAbroad
  /-- Work of a Cuban or a permanent resident whom a Cuban employing entity hires to serve in a
  foreign company, representation, branch or institution established in Cuba, outside foreign
  investment. It is set apart from 18 June 2014 to 28 September 2015 and from 31 May 2021 to 24
  September 2026. On the other days the cell answers for it as for the common regime. -/
  | foreignEntityStaff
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
  association contract that article 31.2 of Ley 77/1995, then article 28.2 of Ley 118/2014, lets
  those bodies or parties give to such a person. It is set apart until 24 September 2026. From the
  next day the cell answers for it as for the common regime, for a person under one of the
  classifications that article 3.2 of Ley 189/2026 lists; who is under none has `unlistedForeigner`
  from that day. -/
  | foreignInvestmentPost
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the worker, by the nature of the activity or for other circumstances, does not work
  the eleven months that give a month of leave. -/
  underElevenMonths : Bool
  /-- Whether the agreed day and week are shorter than the full ones. -/
  partTime : Bool
  /-- Whether the worker, by an agreement made in exceptional circumstances of the work, stays at
  work and is paid the leave and the wage at the same time. -/
  keptAtWork : Bool
  /-- The regime the worker is under. -/
  regime : Regime
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborAnnualLeave
