import OWL.Topics.Labor.WorkingHours.V1

/-!
# Cuba's working hours: local facts

The worker's age, which the standard question gives, and the arrangement under which the person
works, where the labour codes or the rules beside them give that arrangement an answer of its own.
-/

namespace OWL.World.CU.Cells.LaborWorkingHours

/-- The arrangement under which a person works. A value names a class only in the versions whose
wording gives it; on other days the cell answers for it as for an ordinary arrangement. -/
inductive Arrangement where
  /-- Full-time work under the labour code, in none of the arrangements below: the standard
  question's. A professional driver whom the head of the entity has work without the limits of
  article 105 of the Decreto 326 or, from 25 September 2026, of article 460 of the Ley 189 is
  here too. -/
  | ordinary
  /-- One of the «regímenes de trabajo excepcionales» approved for certain posts or activities
  (Ley 116, article 86), or of the «regímenes de trabajo y descanso excepcionales» (Ley 189,
  article 218.2). -/
  | exceptional
  /-- The reduced working time of those «expuestos de modo prolongado a condiciones que pueden
  afectar su salud» (Ley 116, article 88; Ley 189, article 224.1 a)). -/
  | exposure
  /-- Work for less than the daily and weekly working time, by agreement of the parties (Ley 116,
  article 27; Ley 189, article 54.1), a student's in term time among it. -/
  | partTime
  /-- A graduate of special education whom the medical commissions rule must work a shorter
  working time (Decreto 326, article 14; Ley 189, article 35.2). -/
  | graduate
  /-- A person with a disability, and no graduate of special education, whom the same commissions
  rule must work a shorter working time (Decreto 326, article 14; from 25 September 2026, by Ley
  189, article 35.1, the commissions assess them, and the hours are those agreed). -/
  | disability
  /-- A worker declared partially invalid whose hours the employer reduces (Ley 105, article
  49 c); Ley 189, article 300 c)). -/
  | invalidity
  /-- A professional driver, whose driving is limited to nine hours a day (Decreto 326, article
  105 b); Ley 189, article 460.1 b)). -/
  | driver
  /-- Full-time work for an employer who is a natural person (Ley 116, articles 72 to 74). -/
  | naturalPerson
  /-- A member of the armed forces or of the Ministry of the Interior, or one of their civilian
  workers (Ley 116, fourth final provision; Ley 189, tenth special provision). -/
  | armed
  /-- Work done «por turnos» (Ley 189, article 219.3). -/
  | shifts
  /-- The reduced working time «para realizar actividades profesionales y otras de menor
  complejidad que lo permitan» (Ley 189, article 224.1 c)). -/
  | professional
  /-- The temporary reduction of the working time agreed with the worker for economic reasons (Ley
  189, article 203 c)). -/
  | reduction
  /-- «Gente de Mar» who serve on the ships of foreign shipowners (Ley 189, article 449.1). -/
  | seafarer
  /-- Work in another country under a cooperation agreement, a contract for the export of services
  or the like (Ley 189, articles 441, 444 and 445). -/
  | workingAbroad
  /-- Work of a foreigner or stateless person who is not a permanent resident in Cuba, with or
  without a work permit and whatever the employer, outside the posts of `foreignInvestmentPost`. It
  is set apart until 24 September 2026; from the next day the cell answers for it as for an ordinary
  arrangement, since the person is in one of the classifications that article 3.2 of the Ley 189
  lists. -/
  | notPermanentResident
  /-- Work of the same person, where the migratory classification is none of those that article 3.2
  of the Ley 189 lists. It is set apart on every day. -/
  | unlistedForeigner
  /-- Work of a person who is not a permanent resident in Cuba, in a senior management post or a
  technical post of a joint venture, a wholly foreign company or an international economic
  association contract that article 28.2 of the Ley 118 lets those bodies or parties give to such
  a person. It is set apart from 28 June 2014 to 24 September 2026. Before, the cell answers for it
  as for `notPermanentResident`. From 25 September 2026 it answers as for an ordinary arrangement,
  for a person under one of the classifications that article 3.2 of the Ley 189 lists; who is under
  none has `unlistedForeigner` from that day. -/
  | foreignInvestmentPost
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The worker's age in years, from the standard question. -/
  age : Nat
  /-- The arrangement under which the person works. -/
  arrangement : Arrangement
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.LaborWorkingHours
