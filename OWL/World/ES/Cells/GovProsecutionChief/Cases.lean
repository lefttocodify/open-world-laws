import OWL.World.ES.Cells.GovProsecutionChief.Encoding

/-!
# Spain's chief prosecutor: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- On the Constitution's first day, the Government proposes, the General Council of the
Judiciary is heard and the King appoints, and no other body confirms. -/
theorem king_appoints_on_the_governments_proposal_from_the_first_day :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "fiscal-general" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
        (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some [.consultation .judicialCouncil, .decision .headOfState]) ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
        (·.appointment.confirm.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- The day before the Organic Statute, the term, the removal and the instructions rest on the
Statute of 1926, which the mirror does not hold. -/
theorem the_rest_waits_for_the_statute_of_1926_on_1_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 1 }).2.value?.map (·.appointment.term) =
      some (.undetermined [statute1926]) ∧
    (cell.standard { year := 1982, month := 2, day := 1 }).2.value?.map (·.appointment.remove) =
      some (.undetermined [statute1926]) ∧
    (cell.standard { year := 1982, month := 2, day := 1 }).2.value?.map (·.inCase) =
      some (.undetermined [statute1926]) ∧
    (cell.standard { year := 1982, month := 2, day := 1 }).2.value?.map (·.general) =
      some (.undetermined [statute1926]) ∧
    isPartial (cell.standard { year := 1982, month := 2, day := 1 }).2 = true := by
  and_intros <;> rfl

/-- From 2 February 1982 the King removes the Fiscal General at will, on the Government's
proposal, having first heard the council. -/
theorem removed_at_will_from_2_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 2 }).1 = "fiscal-general" ∧
    (cell.standard { year := 1982, month := 2, day := 2 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some
        [ .atWill
            [.initiative [.actor .cabinet], .consultation .judicialCouncil,
              .decision .headOfState] ]) := by
  and_intros <;> rfl

/-- Until 10 October 2007 no text sets a term, and the holder is still removed at will. -/
theorem no_term_on_10_october_2007 :
    (cell.standard { year := 2007, month := 10, day := 10 }).2.value?.map
        (·.appointment.term) =
      some (.noRule searches [s29]) ∧
    (cell.standard { year := 2007, month := 10, day := 10 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some
        [ .atWill
            [.initiative [.actor .cabinet], .consultation .judicialCouncil,
              .decision .headOfState] ]) := by
  and_intros <;> rfl

/-- From 2 February 1982 no one outside the service may instruct the Fiscal General, in a case
or in general. -/
theorem no_one_outside_the_service_instructs :
    (cell.standard { year := 1982, month := 2, day := 2 }).2.value?.map (·.inCase.value?) =
      some (some []) ∧
    (cell.standard { year := 1982, month := 2, day := 2 }).2.value?.map (·.general.value?) =
      some (some []) ∧
    (cell.standard day2026).2.value?.map (·.inCase.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.general.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 11 October 2007 the term is four years, in a lifetime once, and ends also when the
Government that proposed the holder leaves office. -/
theorem four_years_once_ending_with_the_government_from_11_october_2007 :
    (cell.standard { year := 2007, month := 10, day := 11 }).1 = "fiscal-general" ∧
    (cell.standard { year := 2007, month := 10, day := 11 }).2.value?.map
        (·.appointment.term.value?) =
      some (some
        { term := some { count := 4, unit := .year }, limit := .total 1
          endsWith := some .cabinet }) := by
  and_intros <;> rfl

/-- From 11 October 2007 the Council of Ministers removes the holder, only for a cause the
Statute states. -/
theorem council_of_ministers_removes_for_cause_from_11_october_2007 :
    (cell.standard { year := 2007, month := 10, day := 11 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.forCause [.decision .cabinet]]) := by
  and_intros <;> rfl

/-- In 2026 the appointment is the same, and the candidate's appearance before a committee of the
Congress confirms nothing. -/
theorem same_appointment_in_2026 :
    (cell.standard day2026).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some [.consultation .judicialCouncil, .decision .headOfState]) ∧
    (cell.standard day2026).2.value?.map (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From the Organic Statute each answer is finished: nothing in it is left open or to a
person. -/
theorem answers_are_finished_from_1982 :
    isPartial (cell.standard { year := 1995, month := 1, day := 1 }).2 = false ∧
    humanPoints (cell.standard { year := 1995, month := 1, day := 1 }).2 = [] ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- On 10 October 2007 a holder who has held the office for less than two years is any holder:
no text sets a term, so there is no mandate to renew. -/
theorem under_two_years_is_any_holder_on_10_october_2007 :
    (cell.fire { year := 2007, month := 10, day := 10 }
      { underTwoYears := true, keptOn := false }).1 = "fiscal-general" ∧
    (cell.fire { year := 2007, month := 10, day := 10 }
      { underTwoYears := true, keptOn := false }).2.value?.map (·.appointment.term) =
      some (.noRule searches [s29]) := by
  and_intros <;> rfl

/-- From 11 October 2007 article 31.2 lifts, for a holder who has held the office for less than
two years, the bar on renewing the mandate, and puts no number in its place: the term is four
years, ending also with the Government that proposed the holder, with no limit, and the removal
is any holder's. -/
theorem under_two_years_may_be_renewed_from_11_october_2007 :
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := true, keptOn := false }).1 = "under-two-years" ∧
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := true, keptOn := false }).2.value?.map
        (·.appointment.term.value?) =
      some (some
        { term := some { count := 4, unit := .year }, limit := .unlimited
          endsWith := some .cabinet }) ∧
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := true, keptOn := false }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.forCause [.decision .cabinet]]) := by
  and_intros <;> rfl

/-- In 2026 the mandate of a holder who has held the office for less than two years may still be
renewed with no limit, and the Government still proposes, the council is heard and the King
appoints. -/
theorem under_two_years_may_be_renewed_in_2026 :
    (cell.fire day2026 { underTwoYears := true, keptOn := false }).1 = "under-two-years" ∧
    (cell.fire day2026 { underTwoYears := true, keptOn := false }).2.value?.map
        (·.appointment.term.value?) =
      some (some
        { term := some { count := 4, unit := .year }, limit := .unlimited
          endsWith := some .cabinet }) ∧
    (cell.fire day2026 { underTwoYears := true, keptOn := false }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some [.consultation .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- On 10 October 2007 the holder then in office is any holder, removed at will. -/
theorem holder_in_office_is_any_holder_on_10_october_2007 :
    (cell.fire { year := 2007, month := 10, day := 10 }
      { underTwoYears := false, keptOn := true }).1 = "fiscal-general" ∧
    (cell.fire { year := 2007, month := 10, day := 10 }
      { underTwoYears := false, keptOn := true }).2.value?.map
        (·.appointment.remove.value?) =
      some (some
        [ .atWill
            [.initiative [.actor .cabinet], .consultation .judicialCouncil,
              .decision .headOfState] ]) := by
  and_intros <;> rfl

/-- From 11 October 2007 the ninth transitional provision keeps the holder of that day in office
with no term of four years, until a cause of article 31.1, one of which is the end of the
Government that proposed them; the Council of Ministers finds the others. -/
theorem holder_kept_on_in_2007_has_no_term_from_11_october_2007 :
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := false, keptOn := true }).1 = "kept-on-in-2007" ∧
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := false, keptOn := true }).2.value?.map
        (·.appointment.term.value?) =
      some (some { term := none, limit := .total 1, endsWith := some .cabinet }) ∧
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := false, keptOn := true }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.forCause [.decision .cabinet]]) := by
  and_intros <;> rfl

/-- A holder kept on in 2007 who has held the office for less than two years: the ninth
transitional provision prevails, so the tenure is the one it gives, with no term, and not the four
years that article 31.2 lets be renewed. -/
theorem holder_kept_on_in_2007_prevails_over_under_two_years :
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := true, keptOn := true }).1 = "kept-on-in-2007" ∧
    (cell.fire { year := 2007, month := 10, day := 11 }
      { underTwoYears := true, keptOn := true }).2.value?.map
        (·.appointment.term.value?) =
      some (some { term := none, limit := .total 1, endsWith := some .cabinet }) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovProsecutionChief
