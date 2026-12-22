import OWL.World.ES.Cells.GovOversightOmbudsman.Encoding

/-!
# Spain's ombudsman: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- On the Constitution's first day, article 54 leaves each part of the answer to the Cortes
Generales. -/
theorem left_to_the_cortes_from_the_first_day :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "organic-law" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.appoint) =
      some (.delegated (.body .legislature) [a54]) ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.term) =
      some (.delegated (.body .legislature) [a54]) := by
  and_intros <;> rfl

/-- The day before the Organic Law, the answer is still the Constitution's alone. -/
theorem left_to_the_cortes_on_26_may_1981 :
    (cell.standard { year := 1981, month := 5, day := 26 }).1 = "organic-law" ∧
    (cell.standard { year := 1981, month := 5, day := 26 }).2.value?.map (·.nominate) =
      some (.delegated (.body .legislature) [a54]) := by
  and_intros <;> rfl

/-- From 27 May 1981 the two chambers' committees, meeting jointly, propose the candidate. -/
theorem committees_propose_from_27_may_1981 :
    (cell.standard { year := 1981, month := 5, day := 27 }).1 = "defensor-del-pueblo" ∧
    (cell.standard { year := 1981, month := 5, day := 27 }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor (.other "Comisiones del Congreso y del Senado")])) := by
  and_intros <;> rfl

/-- The committees still propose on 25 March 1992. -/
theorem committees_propose_on_25_march_1992 :
    (cell.standard { year := 1992, month := 3, day := 25 }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor (.other "Comisiones del Congreso y del Senado")])) := by
  and_intros <;> rfl

/-- From 26 March 1992 the joint committee proposes the candidate. -/
theorem joint_committee_proposes_from_26_march_1992 :
    (cell.standard { year := 1992, month := 3, day := 26 }).1 = "defensor-del-pueblo" ∧
    (cell.standard { year := 1992, month := 3, day := 26 }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor (.other "Comisión Mixta Congreso-Senado")])) := by
  and_intros <;> rfl

/-- No sooner than ten days after the proposal, the Congress elects by three fifths of its
members. -/
theorem congress_elects_by_three_fifths_after_ten_days :
    (cell.standard day2026).2.value?.map (·.appoint.value?) =
      some (some
        [ .wait { count := 10, unit := .unqualifiedDay },
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }] ]) := by
  and_intros <;> rfl

/-- The Senate ratifies by three fifths of its members within twenty days, or the candidate is
not designated. -/
theorem senate_ratifies_by_three_fifths_within_twenty_days :
    (cell.standard day2026).2.value?.map (·.confirm.value?) =
      some (some
        [ .deadline { count := 20, unit := .unqualifiedDay } .fails,
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }] ]) := by
  and_intros <;> rfl

/-- The same procedure in the Act's first wording. -/
theorem same_procedure_in_1981 :
    (cell.standard { year := 1981, month := 5, day := 27 }).2.value?.map (·.appoint.value?) =
      some (some
        [ .wait { count := 10, unit := .unqualifiedDay },
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }] ]) ∧
    (cell.standard { year := 1981, month := 5, day := 27 }).2.value?.map (·.confirm.value?) =
      some (some
        [ .deadline { count := 20, unit := .unqualifiedDay } .fails,
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }] ]) := by
  and_intros <;> rfl

/-- A term of five years, with no limit on serving again. -/
theorem five_years :
    (cell.standard day2026).2.value?.map (·.term.value?) =
      some (some { term := some { count := 5, unit := .year }, limit := .unlimited }) ∧
    (cell.standard { year := 1981, month := 5, day := 27 }).2.value?.map (·.term.value?) =
      some (some { term := some { count := 5, unit := .year }, limit := .unlimited }) := by
  and_intros <;> rfl

/-- The two chambers may remove the holder for a cause the Act states, each by three fifths of its
members. -/
theorem removed_for_cause_by_both_chambers :
    (cell.standard day2026).2.value?.map (·.remove.value?) =
      some (some
        [ .forCause
            [ .vote .lowerChamber
                [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
              .vote .upperChamber
                [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }] ] ])
    := by
  and_intros <;> rfl

/-- Each answer is finished: nothing in it is left open or to a person. -/
theorem answers_are_finished :
    isPartial (cell.standard { year := 1980, month := 1, day := 1 }).2 = false ∧
    humanPoints (cell.standard { year := 1980, month := 1, day := 1 }).2 = [] ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOversightOmbudsman
