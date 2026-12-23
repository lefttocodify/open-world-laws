import OWL.World.ES.Cells.GovOversightSupremeAudit.Encoding

/-!
# Spain's supreme audit body: the cases of review 137

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
article 136, the Organic Law 2/1982 of the Tribunal de Cuentas, articles 12, 13, 21, 29 and 36,
and Law 7/1988 on its functioning, articles 21, 25 and 28 and its first final provision, as the
text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r137eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r137first : Date := { year := 1978, month := 12, day := 29 }

/-- The day before the mirror holds the Organic Law 2/1982 from, 9 June 1982. -/
def r137old : Date := { year := 1982, month := 6, day := 9 }

/-- The day from which the mirror holds the Organic Law 2/1982, 10 June 1982. -/
def r137organic : Date := { year := 1982, month := 6, day := 10 }

/-- The day before the mirror holds Law 7/1988 from, 26 April 1988. -/
def r137before : Date := { year := 1988, month := 4, day := 26 }

/-- The day from which the mirror holds Law 7/1988, 27 April 1988. -/
def r137law : Date := { year := 1988, month := 4, day := 27 }

/-- A day in 2026. -/
def r137late : Date := { year := 2026, month := 12, day := 1 }

/-- The law that the first final provision of Law 7/1988 repeals first, «la Ley de 3 de diciembre
de 1953 sobre Organización, Funciones y Procedimientos del Tribunal de Cuentas del Reino», which
the mirror does not hold. -/
def r137gap : Blocker :=
  .gap "Ley de 3 de diciembre de 1953 sobre Organización, Funciones y Procedimientos del \
    Tribunal de Cuentas del Reino"

/-- Article 29 of the Organic Law 2/1982: «será nombrado de entre sus miembros por el Rey». -/
def r137king : Step := .decision .headOfState

/-- Article 21.2 of Law 7/1988: «la mayoría absoluta de los Consejeros». -/
def r137half : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Article 21.2 of the Organic Law 2/1982, «dos tercios de sus componentes», and article 21.3 of
Law 7/1988, «las dos terceras partes de los Consejeros»: those who must be present. -/
def r137thirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Article 21.2 of the Organic Law 2/1982: «sus acuerdos serán adoptados por mayoría de
asistentes». -/
def r137present : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- Whether a step is the Plenary's agreement of its proposal by the general rule of article 21.2
of the Organic Law 2/1982, with or without the quorum written beside it. -/
def r137plenary : Step → Bool := fun s =>
  Same.same s (.vote .auditBody [r137present] [r137thirds]) ||
    Same.same s (.vote .auditBody [r137present])

/-- Whether a step is the choice of the President by the members under article 21 of Law 7/1988:
a vote by more than half of all of them, with or without the two thirds who must be present, or
an election among them. -/
def r137chosen : Step → Bool := fun s =>
  Same.same s (.vote .auditBody [r137half]) ||
    Same.same s (.vote .auditBody [r137half] [r137thirds]) || Same.same s (.elect .auditBody)

/-- Whether a nomination names no one outside the court: no rule on who puts a name before the
members, or the court itself, on whose proposal the King appoints. -/
def r137inside : Outcome Nomination → Bool := fun n =>
  Same.same n (.noRule ["candidatos"] []) ||
    n.value?.map (fun v => Same.same v (.only [.actor .auditBody])) == some true

/-- Whether a statement holds for the answer on a day. -/
def r137on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r137_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r137eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day the Constitution was published is inside the cell. -/
theorem r137_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r137first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 136.2 of the Constitution: the court «remitirá a las Cortes Generales un informe
anual». From the first day it reports to the legislature. -/
theorem r137_reports_to_the_cortes_from_the_constitution :
    r137on r137first (fun a =>
      a.reports.value?.map (·.any (fun x => x == .legislature)) == some true) = true := by
  and_intros <;> rfl

/-- Article 136 of the Constitution does not say how the President is chosen, and leaves the
court's composition to an organic law. The law of 1953 was then in force, which the mirror does
not hold: on the first day who puts a name forward, who appoints and who confirms are gaps. -/
theorem r137_choosing_the_president_waits_for_the_law_of_1953 :
    r137on r137first (fun a =>
      Same.same a.appointment.nominate (.undetermined [r137gap]) &&
        Same.same a.appointment.appoint (.undetermined [r137gap]) &&
        Same.same a.appointment.confirm (.undetermined [r137gap])) = true := by
  and_intros <;> rfl

/-- Nor does article 136 give the President a term or say who may remove the holder: on the
first day each is a gap. -/
theorem r137_term_and_removal_wait_for_the_law_of_1953 :
    r137on r137first (fun a =>
      Same.same a.appointment.term (.undetermined [r137gap]) &&
        Same.outcomesBy Same.sets a.appointment.remove (.undetermined [r137gap])) = true := by
  and_intros <;> rfl

/-- The day before the Organic Law 2/1982, 9 June 1982, the steps that appoint are still a gap
and the term is too. -/
theorem r137_nothing_changes_before_the_organic_law :
    r137on r137old (fun a =>
      Same.same a.appointment.appoint (.undetermined [r137gap]) &&
        Same.same a.appointment.term (.undetermined [r137gap])) = true := by
  and_intros <;> rfl

/-- Article 29 of the Organic Law 2/1982: the President «será nombrado de entre sus miembros por
el Rey». From 10 June 1982 the King's decision is a step that appoints. -/
theorem r137_king_appoints_from_the_organic_law :
    r137on r137organic (fun a =>
      a.appointment.appoint.value?.map (·.any (fun s => Same.same s r137king)) == some true) =
      true := by
  and_intros <;> rfl

/-- Article 29: «a propuesta del mismo Tribunal en Pleno». Until Law 7/1988 no text says how the
Plenary settles its proposal but the general rule of article 21.2: every step is the Plenary's
agreement by that rule or the King's decision. -/
theorem r137_nobody_but_the_plenary_and_the_king_under_the_organic_law :
    r137on r137organic (fun a =>
      a.appointment.appoint.value?.map (·.all (fun s => Same.same s r137king || r137plenary s))
        == some true) = true := by
  and_intros <;> rfl

/-- Under the Organic Law 2/1982 no one outside the court puts a name forward: the proposal is
the Plenary's, and what an older text said of candidates before it the mirror does not hold. -/
theorem r137_nobody_outside_the_court_proposes_under_the_organic_law :
    r137on r137organic (fun a =>
      r137inside a.appointment.nominate ||
        Same.same a.appointment.nominate (.undetermined [r137gap])) = true := by
  and_intros <;> rfl

/-- No other body must approve the President under the Organic Law 2/1982. -/
theorem r137_nobody_confirms_under_the_organic_law :
    r137on r137organic (fun a => a.appointment.confirm.value? == some []) = true := by
  and_intros <;> rfl

/-- Article 29: «por un período de tres años». -/
theorem r137_three_years_from_the_organic_law :
    r137on r137organic (fun a =>
      a.appointment.term.value?.map (fun t =>
        Same.same t.term (some { count := 3, unit := .year })) == some true) = true := by
  and_intros <;> rfl

/-- No text of the Organic Law 2/1982 limits how many times a member may be President. -/
theorem r137_no_limit_on_serving_again_from_the_organic_law :
    r137on r137organic (fun a =>
      a.appointment.term.value?.map (·.limit) == some .unlimited) = true := by
  and_intros <;> rfl

/-- Article 36 of the Organic Law 2/1982 names the causes for which the President may be removed,
and article 35.2 leaves the disciplinary responsibility to the law on the court's functioning. No
text in the mirror says who removes, or how, before Law 7/1988: the removal is not determined on
10 June 1982. -/
theorem r137_who_removes_is_not_settled_under_the_organic_law :
    r137on r137organic (fun a => a.appointment.remove.isDetermined) = false := by
  and_intros <;> rfl

/-- Article 12.1 of the Organic Law 2/1982: the reports «se elevarán a las Cortes Generales». -/
theorem r137_reports_to_the_cortes_from_the_organic_law :
    r137on r137organic (fun a =>
      a.reports.value?.map (·.any (fun x => x == .legislature)) == some true) = true := by
  and_intros <;> rfl

/-- Article 13.2 of the Organic Law 2/1982: «Idéntico informe será remitido anualmente a las
Asambleas Legislativas de las Comunidades Autónomas». From 10 June 1982 the court reports to the
regions too. -/
theorem r137_reports_to_the_regions_from_the_organic_law :
    r137on r137organic (fun a =>
      a.reports.value?.map (·.any (fun x => x == .regions)) == some true) = true := by
  and_intros <;> rfl

/-- The day before Law 7/1988, 26 April 1988, the appointment is that of 10 June 1982. -/
theorem r137_appointment_is_unchanged_on_26_april_1988 :
    (cell.standard r137before).2.value?.map (fun a =>
      (cell.standard r137organic).2.value?.map (fun b =>
        Same.same a.appointment b.appointment)) = some (some true) := by
  and_intros <;> rfl

/-- Article 21.1 and 21.2 of Law 7/1988: the members elect the President in a secret vote, in
the first vote by «la mayoría absoluta de los Consejeros». From 27 April 1988 the members'
choice is a step that appoints. -/
theorem r137_members_choose_the_president_from_27_april_1988 :
    r137on r137law (fun a =>
      a.appointment.appoint.value?.map (·.any r137chosen) == some true) = true := by
  and_intros <;> rfl

/-- Article 21.5 of Law 7/1988 has the proposal raised to the King, who appoints under article 29
of the Organic Law. -/
theorem r137_king_still_appoints_from_27_april_1988 :
    r137on r137law (fun a =>
      a.appointment.appoint.value?.map (·.any (fun s => Same.same s r137king)) == some true) =
      true := by
  and_intros <;> rfl

/-- No chamber, no committee and no member of the Government takes a step: from 27 April 1988
every step is the members' choice, the Plenary's check of it under article 21.5, or the King's
decision. -/
theorem r137_nobody_but_the_court_and_the_king_from_27_april_1988 :
    r137on r137law (fun a =>
      a.appointment.appoint.value?.map (·.all (fun s =>
        r137chosen s || Same.same s (.decision .auditBody) || Same.same s r137king))
        == some true) = true := by
  and_intros <;> rfl

/-- From 27 April 1988 no text names anyone who puts candidates before the members, and no one
outside the court puts a name forward. -/
theorem r137_nobody_outside_the_court_proposes_from_27_april_1988 :
    r137on r137law (fun a => r137inside a.appointment.nominate) = true := by
  and_intros <;> rfl

/-- No other body must approve the President from 27 April 1988: the President of the Congress
raises the proposal to the King and approves nothing. -/
theorem r137_nobody_confirms_from_27_april_1988 :
    r137on r137law (fun a => a.appointment.confirm.value? == some []) = true := by
  and_intros <;> rfl

/-- Article 21.4 of Law 7/1988: «Finalizado el periodo de tres años por el que es elegido». The
term is still three years. -/
theorem r137_three_years_from_27_april_1988 :
    r137on r137law (fun a =>
      a.appointment.term.value?.map (fun t =>
        Same.same t.term (some { count := 3, unit := .year })) == some true) = true := by
  and_intros <;> rfl

/-- Article 28.1 of Law 7/1988: the annual report is sent «a las Cortes Generales». -/
theorem r137_reports_to_the_cortes_from_27_april_1988 :
    r137on r137law (fun a =>
      a.reports.value?.map (·.any (fun x => x == .legislature)) == some true) = true := by
  and_intros <;> rfl

/-- Article 28.1 of Law 7/1988: and «a las Asambleas Legislativas de las Comunidades
Autónomas». -/
theorem r137_reports_to_the_regions_from_27_april_1988 :
    r137on r137law (fun a =>
      a.reports.value?.map (·.any (fun x => x == .regions)) == some true) = true := by
  and_intros <;> rfl

/-- Article 28.3 of Law 7/1988: «El Tribunal de Cuentas remitirá, asimismo, el Informe o Memoria
al Gobierno de la Nación». From 27 April 1988 the court reports to the Government too. -/
theorem r137_reports_to_the_government_from_27_april_1988 :
    r137on r137law (fun a =>
      a.reports.value?.map (·.any (fun x => x == .cabinet)) == some true) = true := by
  and_intros <;> rfl

/-- No later wording in the mirror changes article 29 or 36 of the Organic Law 2/1982 or article
21, 25 or 28 of Law 7/1988: the answer in 2026 is the answer of 27 April 1988. -/
theorem r137_answer_in_2026_is_that_of_27_april_1988 :
    (cell.standard r137late).2.value?.map (fun a =>
      (cell.standard r137law).2.value?.map (fun b => Same.same a b)) = some (some true) := by
  and_intros <;> rfl

/-- In 2026 the members choose the President and the King appoints. -/
theorem r137_members_choose_and_the_king_appoints_in_2026 :
    r137on r137late (fun a =>
      a.appointment.appoint.value?.map (fun l =>
        l.any r137chosen && l.any (fun s => Same.same s r137king)) == some true) = true := by
  and_intros <;> rfl

/-- In 2026 the term is three years. -/
theorem r137_three_years_in_2026 :
    r137on r137late (fun a =>
      a.appointment.term.value?.map (fun t =>
        Same.same t.term (some { count := 3, unit := .year })) == some true) = true := by
  and_intros <;> rfl

/-- In 2026 the court reports to the legislature. -/
theorem r137_reports_to_the_cortes_in_2026 :
    r137on r137late (fun a =>
      a.reports.value?.map (·.any (fun x => x == .legislature)) == some true) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOversightSupremeAudit
