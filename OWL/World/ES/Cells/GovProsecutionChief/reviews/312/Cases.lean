import OWL.World.ES.Cells.GovProsecutionChief.Encoding

/-!
# Spain's chief prosecutor: the cases of review 312

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are article 124 of the
Constitution of 1978, the Organic Statute of the Public Prosecution Service, Law 50/1981, and the
two organic laws on the General Council of the Judiciary, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r312eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r312first : Date := { year := 1978, month := 12, day := 29 }

/-- 1 February 1982, the day before the Organic Statute came into force. -/
def r312statuteEve : Date := { year := 1982, month := 2, day := 1 }

/-- 2 February 1982, the first day of the Organic Statute. -/
def r312statute : Date := { year := 1982, month := 2, day := 2 }

/-- 10 October 2007, the day before the reform of the Organic Statute. -/
def r312reformEve : Date := { year := 2007, month := 10, day := 10 }

/-- 11 October 2007, the first day of the reform of the Organic Statute. -/
def r312reform : Date := { year := 2007, month := 10, day := 11 }

/-- 31 March 2021, the first day of article 570 bis of the Judiciary Act. -/
def r312limits : Date := { year := 2021, month := 3, day := 31 }

/-- 6 August 2024, the first day of the bar on recent members of a government. -/
def r312bar : Date := { year := 2024, month := 8, day := 6 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r312late : Date := { year := 2026, month := 12, day := 1 }

/-- The standard holder. -/
def r312holder : Local := { underTwoYears := false, keptOn := false }

/-- A holder who has held the office for less than two years. -/
def r312short : Local := { underTwoYears := true, keptOn := false }

/-- The holder of 11 October 2007, whom the ninth transitional provision keeps in office. -/
def r312kept : Local := { underTwoYears := false, keptOn := true }

/-- Article 124.4 of the Constitution, for the citation that a determined outcome carries. -/
def r312law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-124", version := "1978-12-29"
    language := "es"
    quote := "El Fiscal General del Estado será nombrado por el Rey, a propuesta del Gobierno" }

/-- Whether, on a day and for a holder, a statement holds of the answer. -/
def r312says : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether only the Government may put a name forward. -/
def r312proposed : Answer → Bool := fun a =>
  Same.same a.appointment.nominate (.determined (.only [.actor .cabinet]) [r312law])

/-- Whether the council is heard and the King decides, and no body votes or elects: every other
step may only be a further consultation. -/
def r312appointed : Answer → Bool := fun a =>
  a.appointment.appoint.value?.map (fun s =>
    s.any (fun x => Same.same x (.consultation .judicialCouncil)) &&
      s.any (fun x => Same.same x (.decision .headOfState)) &&
      s.all (fun x => Same.same x (.decision .headOfState) ||
        Same.same x (.consultation .judicialCouncil) ||
        Same.same x (.consultation .lowerChamber))) == some true

/-- Whether the appointment is the council's hearing and then the King's decision, and nothing
else. -/
def r312plain : Answer → Bool := fun a =>
  Same.same a.appointment.appoint
    (.determined [.consultation .judicialCouncil, .decision .headOfState] [r312law])

/-- Whether no body must approve the choice. -/
def r312unconfirmed : Answer → Bool := fun a =>
  Same.same a.appointment.confirm (.determined [] [r312law])

/-- Whether the tenure has this property. -/
def r312serves : (Tenure → Bool) → Answer → Bool := fun p a =>
  a.appointment.term.value?.map p == some true

/-- Whether one term lasts four years. -/
def r312four : Tenure → Bool := fun t =>
  Same.same t.term (some { count := 4, unit := .year })

/-- Whether there is a way of removal, and each is one of these. -/
def r312removed : List Removal → Answer → Bool := fun ways a =>
  a.appointment.remove.value?.map (fun w => w.any (fun _ => true) &&
    w.all (fun r => ways.any (fun x => Same.same r x))) == some true

/-- The King dismisses with no cause asked, after the council is heard; the Government's proposal
is a step or is left to the notes. -/
def r312heard : List Removal :=
  [ .atWill [.consultation .judicialCouncil, .decision .headOfState],
    .atWill [.initiative [.actor .cabinet], .consultation .judicialCouncil,
      .decision .headOfState],
    .atWill [.decision .cabinet, .consultation .judicialCouncil, .decision .headOfState] ]

/-- The King dismisses with no cause asked, whether or not the council is written as heard. -/
def r312free : List Removal :=
  [ .atWill [.consultation .judicialCouncil, .decision .headOfState],
    .atWill [.initiative [.actor .cabinet], .consultation .judicialCouncil,
      .decision .headOfState],
    .atWill [.decision .cabinet, .consultation .judicialCouncil, .decision .headOfState],
    .atWill [.decision .headOfState],
    .atWill [.initiative [.actor .cabinet], .decision .headOfState],
    .atWill [.decision .cabinet, .decision .headOfState] ]

/-- The Council of Ministers finds a cause of the law, whether or not the King's act is written
after it. -/
def r312caused : List Removal :=
  [ .forCause [.decision .cabinet],
    .forCause [.decision .cabinet, .decision .headOfState] ]

/-- Whether the text lets nobody outside the service instruct the chief prosecutor in a case. -/
def r312freeInCase : Answer → Bool := fun a =>
  Same.outcomesBy Same.sets a.inCase (.determined [] [r312law])

/-- Whether the text lets nobody outside the service give general instructions. -/
def r312freeInGeneral : Answer → Bool := fun a =>
  Same.outcomesBy Same.sets a.general (.determined [] [r312law])

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r312_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r312eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 124.4 of the Constitution, from 29 December 1978: «a propuesta del Gobierno». -/
theorem r312_the_government_proposes_from_the_first_day :
    r312says r312first r312holder r312proposed = true := by
  and_intros <;> rfl

/-- Article 124.4: «nombrado por el Rey», «oído el Consejo General del Poder Judicial». -/
theorem r312_the_council_is_heard_and_the_king_appoints_from_the_first_day :
    r312says r312first r312holder r312appointed = true := by
  and_intros <;> rfl

/-- Article 124.3 leaves the statute to the law, and the statute then in force, of 1926, is not in
the mirror: no text gives the tenure. -/
theorem r312_the_term_of_1978_is_in_a_law_not_held :
    r312says r312first r312holder (fun a => a.appointment.term.value? == none) = true := by
  and_intros <;> rfl

/-- For the same reason no text gives how the holder was removed. -/
theorem r312_removal_in_1978_is_in_a_law_not_held :
    r312says r312first r312holder (fun a => a.appointment.remove.value? == none) = true := by
  and_intros <;> rfl

/-- On the last day of the Statute of 1926 no text in the mirror says who could instruct. -/
theorem r312_instructions_on_1_february_1982_are_in_a_law_not_held :
    r312says r312statuteEve r312holder
      (fun a => a.inCase.value? == none && a.general.value? == none) = true := by
  and_intros <;> rfl

/-- Article 29.1 of the Organic Statute on its first day: the Government proposes, the council is
heard, and the King appoints. -/
theorem r312_the_statute_repeats_the_appointment :
    r312says r312statute r312holder (fun a => r312proposed a && r312plain a) = true := by
  and_intros <;> rfl

/-- No text asks another body to approve the choice. -/
theorem r312_no_confirmation_in_1982 :
    r312says r312statute r312holder r312unconfirmed = true := by
  and_intros <;> rfl

/-- The Organic Statute sets no term before the reform of 2007. -/
theorem r312_no_term_of_four_years_in_1982 :
    r312says r312statute r312holder (r312serves r312four) = false := by
  and_intros <;> rfl

/-- Article 29.1: «nombrado y cesado por el Rey, a propuesta del Gobierno», with no cause asked. -/
theorem r312_the_king_dismisses_at_will_in_1982 :
    r312says r312statute r312holder (r312removed r312free) = true := by
  and_intros <;> rfl

/-- Article 29.1: «oído previamente el Consejo General del Poder Judicial» goes with «nombrado y
cesado». -/
theorem r312_the_council_is_heard_on_a_dismissal_in_1982 :
    r312says r312statute r312holder (r312removed r312heard) = true := by
  and_intros <;> rfl

/-- Articles 8 and 55: the Government may ask, and the Fiscal General decides whether to act. -/
theorem r312_nobody_outside_instructs_in_a_case_in_1982 :
    r312says r312statute r312holder r312freeInCase = true := by
  and_intros <;> rfl

/-- Articles 8 and 55: no order on how to do the work comes from outside the service. -/
theorem r312_nobody_outside_gives_general_instructions_in_1982 :
    r312says r312statute r312holder r312freeInGeneral = true := by
  and_intros <;> rfl

/-- The day before the reform the King still dismisses with no cause asked. -/
theorem r312_still_at_will_on_10_october_2007 :
    r312says r312reformEve r312holder (r312removed r312free) = true := by
  and_intros <;> rfl

/-- The day before the reform there is no term of four years. -/
theorem r312_no_term_of_four_years_on_10_october_2007 :
    r312says r312reformEve r312holder (r312serves r312four) = false := by
  and_intros <;> rfl

/-- The ninth transitional provision has no effect before 11 October 2007. -/
theorem r312_the_holder_kept_on_is_not_apart_before_the_reform :
    Same.same (cell.fire r312reformEve r312kept).2
      (cell.fire r312reformEve r312holder).2 = true := by
  and_intros <;> rfl

/-- Article 31.1 from 11 October 2007: «una duración de cuatro años». -/
theorem r312_four_years_from_11_october_2007 :
    r312says r312reform r312holder (r312serves r312four) = true := by
  and_intros <;> rfl

/-- Article 31.1 e): «cuando cese el Gobierno que lo hubiera propuesto». -/
theorem r312_the_term_ends_with_the_government :
    r312says r312reform r312holder (r312serves (fun t => t.endsWith == some .cabinet)) = true := by
  and_intros <;> rfl

/-- Article 31.2: «no podrá ser renovado», so there is a limit. -/
theorem r312_the_mandate_is_not_renewed :
    r312says r312reform r312holder (r312serves (fun t => t.limit == .unlimited)) = false := by
  and_intros <;> rfl

/-- Article 31.2 lifts the bar for a holder of less than two years, and leaves no number in its
place. -/
theorem r312_a_holder_of_less_than_two_years_may_be_renewed :
    r312says r312reform r312short (r312serves
      (fun t => r312four t && t.limit == .unlimited)) = true := by
  and_intros <;> rfl

/-- Ninth transitional provision: that holder goes on until one of the causes of article 31.1
occurs, and the end of four years is not one of them. -/
theorem r312_the_holder_of_11_october_2007_has_no_four_years :
    r312says r312reform r312kept (r312serves r312four) = false := by
  and_intros <;> rfl

/-- Ninth transitional provision: cause e), the end of the Government, reaches that holder too. -/
theorem r312_the_holder_of_11_october_2007_leaves_with_the_government :
    r312says r312reform r312kept (r312serves (fun t => t.endsWith == some .cabinet)) = true := by
  and_intros <;> rfl

/-- Ninth transitional provision: that holder leaves only for a cause of article 31.1. -/
theorem r312_the_holder_of_11_october_2007_is_removed_for_cause :
    r312says r312reform r312kept (r312removed r312caused) = true := by
  and_intros <;> rfl

/-- Article 31.1 and 31.3: only for a listed cause, which the Council of Ministers finds. -/
theorem r312_removal_needs_a_cause_from_11_october_2007 :
    r312says r312reform r312holder (r312removed r312caused) = true := by
  and_intros <;> rfl

/-- Article 29.2 from 11 October 2007: Congress may hear the person chosen, and approves nothing. -/
theorem r312_congress_does_not_confirm :
    r312says r312reform r312holder r312unconfirmed = true := by
  and_intros <;> rfl

/-- Article 29.1 from 11 October 2007: the Government proposes, the council is heard, and the King
appoints. -/
theorem r312_the_king_appoints_after_the_reform :
    r312says r312reform r312holder (fun a => r312proposed a && r312appointed a) = true := by
  and_intros <;> rfl

/-- Article 570 bis.1 of the Judiciary Act keeps this hearing for a council past its term. -/
theorem r312_a_council_past_its_term_is_still_heard :
    r312says r312limits r312holder r312appointed = true := by
  and_intros <;> rfl

/-- Article 29.1 from 6 August 2024 bars recent members of a government, and leaves the steps as
they were. -/
theorem r312_the_bar_of_2024_changes_no_step :
    Same.same (cell.fire r312bar r312holder).2 (cell.fire r312limits r312holder).2 = true := by
  and_intros <;> rfl

/-- Articles 8 and 55 stand as they did in 1982. -/
theorem r312_nobody_outside_instructs_in_a_case_in_2026 :
    r312says r312late r312holder r312freeInCase = true := by
  and_intros <;> rfl

/-- Articles 8 and 55 stand as they did in 1982. -/
theorem r312_nobody_outside_gives_general_instructions_in_2026 :
    r312says r312late r312holder r312freeInGeneral = true := by
  and_intros <;> rfl

/-- Article 31 in 2026: four years, and removal only for a listed cause. -/
theorem r312_four_years_and_a_cause_in_2026 :
    r312says r312late r312holder
      (fun a => r312serves r312four a && r312removed r312caused a) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovProsecutionChief
