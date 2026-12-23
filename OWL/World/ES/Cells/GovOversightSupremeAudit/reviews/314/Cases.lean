import OWL.World.ES.Cells.GovOversightSupremeAudit.Encoding

/-!
# Spain's supreme audit body: the cases of review 314

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are article 136 of the
Constitution of 1978, the Organic Law 2/1982 of the Tribunal de Cuentas and the Law 7/1988 on its
functioning, as the text mirror holds them. The last section holds cases written later.
-/

namespace OWL.World.ES.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r314eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r314first : Date := { year := 1978, month := 12, day := 29 }

/-- 9 June 1982, the day before the Tribunal's organic law came into force. -/
def r314actEve : Date := { year := 1982, month := 6, day := 9 }

/-- 10 June 1982, the first day of the Tribunal's organic law. -/
def r314act : Date := { year := 1982, month := 6, day := 10 }

/-- 26 April 1988, the day before the law on the Tribunal's functioning came into force. -/
def r314lawEve : Date := { year := 1988, month := 4, day := 26 }

/-- 27 April 1988, the first day of the law on the Tribunal's functioning. -/
def r314law : Date := { year := 1988, month := 4, day := 27 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r314late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 29 of the Organic Law, for the citation that a determined outcome carries. -/
def r314act29 : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/articulo-29", version := "1982-06-10"
    language := "es"
    quote := "El Presidente del Tribunal de Cuentas será nombrado de entre sus miembros por" }

/-- Whether, on a day, a statement holds of the answer. -/
def r314says : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether only the Tribunal may put a name forward. -/
def r314proposed : Answer → Bool := fun a =>
  Same.same a.appointment.nominate (.determined (.only [.actor .auditBody]) [r314act29])

/-- Whether the appointment is the King's decision and nothing else. -/
def r314plain : Answer → Bool := fun a =>
  Same.same a.appointment.appoint (.determined [.decision .headOfState] [r314act29])

/-- More than half of all the members. -/
def r314absolute : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Whether the members of the Tribunal elect, as an election or as a vote by an absolute
majority, and the King decides. -/
def r314elected : Answer → Bool := fun a =>
  a.appointment.appoint.value?.map (fun s =>
    s.any (fun x => Same.same x (.elect .auditBody) ||
      Same.same x (.vote .auditBody [r314absolute])) &&
    s.any (fun x => Same.same x (.decision .headOfState))) == some true

/-- Whether no body must approve the choice. -/
def r314unconfirmed : Answer → Bool := fun a =>
  Same.same a.appointment.confirm (.determined [] [r314act29])

/-- Whether the tenure has this property. -/
def r314serves : (Tenure → Bool) → Answer → Bool := fun p a =>
  a.appointment.term.value?.map p == some true

/-- Whether one term lasts three years. -/
def r314three : Tenure → Bool := fun t =>
  Same.same t.term (some { count := 3, unit := .year })

/-- Whether the Tribunal must report to this actor. -/
def r314reports : Actor → Answer → Bool := fun x a =>
  a.reports.value?.map (fun s => s.any (fun y => y == x)) == some true

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r314_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r314eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 136.2 of the Constitution: the Tribunal sends the Cortes Generales a yearly report. -/
theorem r314_reports_to_the_cortes_from_the_first_day :
    r314says r314first (r314reports .legislature) = true := by
  and_intros <;> rfl

/-- Article 136.4 leaves the organization to an organic law, and the law of 1953, in force until
1988, is not in the mirror. -/
theorem r314_who_appoints_in_1978_is_in_a_law_not_held :
    r314says r314first (fun a => a.appointment.appoint.value? == none) = true := by
  and_intros <;> rfl

/-- For the same reason no text gives the President's term. -/
theorem r314_the_term_in_1978_is_in_a_law_not_held :
    r314says r314first (fun a => a.appointment.term.value? == none) = true := by
  and_intros <;> rfl

/-- The day before the Organic Law the mirror still gives nobody who appoints. -/
theorem r314_the_president_on_9_june_1982_is_under_the_law_not_held :
    r314says r314actEve (fun a => a.appointment.appoint.value? == none) = true := by
  and_intros <;> rfl

/-- Article 29 of the Organic Law: «nombrado de entre sus miembros por el Rey, a propuesta del mismo
Tribunal en Pleno». -/
theorem r314_the_tribunal_proposes_and_the_king_appoints_from_10_june_1982 :
    r314says r314act (fun a => r314proposed a && r314plain a) = true := by
  and_intros <;> rfl

/-- Article 29 of the Organic Law: «por un período de tres años». -/
theorem r314_three_years_from_10_june_1982 :
    r314says r314act (r314serves r314three) = true := by
  and_intros <;> rfl

/-- No text asks another body to approve the choice. -/
theorem r314_no_confirmation_in_1982 :
    r314says r314act r314unconfirmed = true := by
  and_intros <;> rfl

/-- Article 36 of the Organic Law gives the causes, and article 35.2 leaves the procedure to a law
that came in 1988. -/
theorem r314_nobody_is_named_to_remove_the_president_in_1982 :
    r314says r314act (fun a => a.appointment.remove.value? == none) = true := by
  and_intros <;> rfl

/-- Articles 12 and 13 of the Organic Law: the yearly report goes to the Cortes Generales and to the
assemblies of the Comunidades Autónomas. -/
theorem r314_reports_to_the_cortes_and_the_regions_in_1982 :
    r314says r314act (fun a => r314reports .legislature a && r314reports .regions a) = true := by
  and_intros <;> rfl

/-- The day before the law on the functioning, the Organic Law's words still answer alone. -/
theorem r314_the_members_do_not_yet_elect_on_26_april_1988 :
    r314says r314lawEve r314elected = false := by
  and_intros <;> rfl

/-- Article 21 of the Law 7/1988 does not say who may put a name before the Consejeros. -/
theorem r314_no_text_says_who_puts_names_before_the_members :
    r314says r314law (fun a => a.appointment.nominate.value? == none) = true := by
  and_intros <;> rfl

/-- Article 21.4 of the Law 7/1988: a period of three years, and a new election at its end. -/
theorem r314_three_years_again_from_27_april_1988 :
    r314says r314law (r314serves r314three) = true := by
  and_intros <;> rfl

/-- Article 21.4 has the Consejeros elect again «por otro periodo igual», and no text bars the same
person. -/
theorem r314_no_limit_on_terms :
    r314says r314law (r314serves (fun t => t.limit == .unlimited)) = true := by
  and_intros <;> rfl

/-- No text gives an age at which the President leaves. -/
theorem r314_no_age_of_retirement :
    r314says r314law (r314serves (fun t => t.retirement == none)) = true := by
  and_intros <;> rfl

/-- Article 36 of the Organic Law: the President leaves only for a listed cause. -/
theorem r314_the_king_does_not_remove_at_will :
    r314says r314law (fun a => a.appointment.remove.value?.map (fun w => w.any
      (fun r => Same.same r (.atWill [.decision .headOfState]))) == some true) = false := by
  and_intros <;> rfl

/-- Article 28.3 of the Law 7/1988: the report goes to the Government too. -/
theorem r314_reports_to_the_government_from_27_april_1988 :
    r314says r314law (fun a => r314reports .legislature a && r314reports .regions a &&
      r314reports .cabinet a) = true := by
  and_intros <;> rfl

/-- Articles 3 c) and 28.1 of the Law 7/1988: in what affects them, to the plenaries of the local
corporations, which no named actor of Core covers. -/
theorem r314_reports_to_local_bodies_from_27_april_1988 :
    r314says r314law (fun a => a.reports.value?.map (fun s => s.any
      (fun y => !(y == .legislature || y == .regions || y == .cabinet || y == .lowerChamber ||
      y == .upperChamber))) == some true) = true := by
  and_intros <;> rfl

/-- No later wording in the mirror changes who appoints. -/
theorem r314_the_same_way_in_2026 :
    r314says r314late (fun a => a.appointment.appoint.value? ==
      (cell.standard r314law).2.value?.bind (fun b => b.appointment.appoint.value?)) = true := by
  and_intros <;> rfl

/-- No later wording in the mirror changes for how long. -/
theorem r314_three_years_in_2026 :
    r314says r314late (r314serves r314three) = true := by
  and_intros <;> rfl

/-- No later wording in the mirror changes who gets the report. -/
theorem r314_the_same_reports_in_2026 :
    r314says r314late (fun a => a.reports.value? ==
      (cell.standard r314law).2.value?.bind (fun b => b.reports.value?)) = true := by
  and_intros <;> rfl

/-! ## Cases written after the encoding was read

These cover the two classes of President that pull request 332 added, on both sides of each day
where their answer changes. -/

/-- The President in office on 10 June 1982. -/
def r314incumbent : Local := { holder := .incumbent }

/-- A President elected on a vacancy, or for a period that a renewal cuts short. -/
def r314remainder : Local := { holder := .remainder }

/-- Whether, on a day and for a President, a statement holds of the answer. -/
def r314holds : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether the answer gives no term. -/
def r314noTerm : Answer → Bool := fun a => a.appointment.term.value? == none

/-- On 9 June 1982 no text ends the time in office of the President, who has no branch yet. -/
theorem r314_the_old_president_on_9_june_1982 :
    (cell.fire r314actEve r314incumbent).1 = "tribunal-de-cuentas" ∧
    r314holds r314actEve r314incumbent r314noTerm = true := by
  and_intros <;> rfl

/-- Second transitional provision of the Organic Law: they leave on the day the appointments of
the Consejeros are published, and not after three years. -/
theorem r314_the_old_president_has_no_three_years :
    (cell.fire r314act r314incumbent).1 = "incumbent" ∧
    r314holds r314act r314incumbent r314noTerm = true ∧
    humanPoints (cell.fire r314act r314incumbent).2 = [outgoing] := by
  and_intros <;> rfl

/-- The King did not appoint them on the plenary's proposal: they came under the earlier law. -/
theorem r314_the_old_president_came_under_the_earlier_law :
    r314holds r314act r314incumbent (fun a => a.appointment.nominate.value? == none &&
      a.appointment.appoint.value? == none && a.appointment.confirm.value? == none &&
      a.appointment.remove.value? == none) = true := by
  and_intros <;> rfl

/-- The Tribunal reports to the same bodies whoever presides. -/
theorem r314_the_old_president_changes_no_report :
    r314holds r314act r314incumbent (fun a => r314reports .legislature a &&
      r314reports .regions a && r314reports .cabinet a) = true := by
  and_intros <;> rfl

/-- The class lasts to the end of the version. -/
theorem r314_the_old_president_on_26_april_1988 :
    (cell.fire r314lawEve r314incumbent).1 = "incumbent" ∧
    r314holds r314lawEve r314incumbent r314noTerm = true := by
  and_intros <;> rfl

/-- On 26 April 1988 article 29 of the Organic Law gives three years on a vacancy too. -/
theorem r314_three_years_on_a_vacancy_on_26_april_1988 :
    r314holds r314lawEve r314remainder (r314serves r314three) = true := by
  and_intros <;> rfl

/-- Article 21.4 of the Law 7/1988: what is left of the three years, or until the renewal. -/
theorem r314_what_is_left_on_a_vacancy_from_27_april_1988 :
    (cell.fire r314law r314remainder).1 = "remainder" ∧
    r314holds r314law r314remainder r314noTerm = true ∧
    humanPoints (cell.fire r314law r314remainder).2 = [rest, incapacity] := by
  and_intros <;> rfl

/-- Article 21.4 sends to «los apartados anteriores»: the same election, and the King. -/
theorem r314_elected_on_a_vacancy_as_any_president :
    r314holds r314law r314remainder (fun a => a.appointment.appoint.value? ==
      (cell.standard r314law).2.value?.bind (fun b => b.appointment.appoint.value?) &&
      a.appointment.nominate.value? == none && r314unconfirmed a) = true := by
  and_intros <;> rfl

/-- No later wording in the mirror changes the period on a vacancy. -/
theorem r314_what_is_left_in_2026 :
    (cell.fire r314late r314remainder).1 = "remainder" ∧
    r314holds r314late r314remainder r314noTerm = true := by
  and_intros <;> rfl

/-- The proposal is the Tribunal's to the last day of the Organic Law alone. -/
theorem r314_the_tribunal_proposes_on_26_april_1988 :
    r314says r314lawEve (fun a => r314proposed a && r314plain a) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOversightSupremeAudit
