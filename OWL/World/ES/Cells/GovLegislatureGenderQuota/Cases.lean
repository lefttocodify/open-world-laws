import OWL.World.ES.Cells.GovLegislatureGenderQuota.Encoding

/-!
# Spain's gender quota in the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- A day in 2015. -/
def day2015 : Date := { year := 2015, month := 6, day := 1 }

/-- A day in December 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The quotas of article 44 bis as first worded. -/
def forty : List Quota :=
  [.share { num := 40, den := 100 } .eachSex, .placement 2 5 .eachBlock .eachSex]

/-- Until the electoral law, no provision read of the decree-law of 1977 sets a quota or reserves
seats: the whole answer is "no rule", on the first day and on the last. The fact that the list is a
short one changes nothing. -/
theorem no_rule_under_the_decree_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "lista" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2 = .noRule earlier [cdt8, d20] ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2 = .noRule earlier [cdt8, d20] ∧
    (cell.fire { year := 1985, month := 6, day := 20 } { short := true }).2 =
      .noRule earlier [cdt8, d20] := by
  and_intros <;> rfl

/-- Until the electoral law nothing stands in the way of the answer. -/
theorem nothing_stands_in_the_way_under_the_decree :
    blockersOf (cell.standard { year := 1978, month := 12, day := 29 }).2 = [] ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 20 }).2 = [] := by
  and_intros <;> rfl

/-- From the electoral law until 23 March 2007 no text read sets a quota or reserves seats: the
whole answer is "no rule", and the branch cites no text and rests on the searches. -/
theorem no_rule_from_21_june_1985_to_23_march_2007 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "lista" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2 = .noRule searches [] ∧
    (cell.standard { year := 2007, month := 3, day := 23 }).2 = .noRule searches [] ∧
    since1985.general.basis = [] := by
  and_intros <;> rfl

/-- From 24 March 2007 a list needs at least 40 per cent of each sex, and two of each in each
block of five places from the top. -/
theorem forty_per_cent_and_two_in_each_five_from_24_march_2007 :
    (cell.standard { year := 2007, month := 3, day := 24 }).1 = "lista" ∧
    (cell.standard { year := 2007, month := 3, day := 24 }).2.value?.map (·.candidates.value?) =
      some (some forty) ∧
    (cell.standard { year := 2024, month := 8, day := 21 }).2.value?.map (·.candidates.value?) =
      some (some forty) := by
  and_intros <;> rfl

/-- Forty per cent is two fifths and the quotas compare as a set, but two in each block of five
is not two in every run of five. -/
theorem two_fifths_in_any_order_and_blocks_not_runs :
    (cell.standard day2015).2.value?.map (fun a => Same.same a
      { candidates :=
          .determined [.placement 2 5 .eachBlock .eachSex, .share { num := 2, den := 5 } .eachSex]
            [b07block]
        reserved := a.reserved }) = some true ∧
    (cell.standard day2015).2.value?.map (fun a => Same.same a
      { candidates :=
          .determined [.share { num := 2, den := 5 } .eachSex, .placement 2 5 .everyRun .eachSex]
            [b07block]
        reserved := a.reserved }) = some false := by
  and_intros <;> rfl

/-- From 24 March 2007 to 21 August 2024 a list for fewer than five seats turns on how many
places it has. -/
theorem a_list_for_fewer_than_five_seats_turns_on_its_places :
    (cell.fire { year := 2007, month := 3, day := 24 } { short := true }).1 = "menos-de-cinco" ∧
    (cell.fire day2015 { short := true }).1 = "menos-de-cinco" ∧
    (cell.fire day2015 { short := true }).2.value?.map (·.candidates) =
      some (.undetermined [places]) ∧
    (cell.fire day2015 { short := true }).2.value?.map (·.reserved) =
      some (.noRule searches []) := by
  and_intros <;> rfl

/-- From 22 August 2024 women and men alternate on every list, a list for fewer than five seats
too. -/
theorem alternate_from_22_august_2024 :
    (cell.standard { year := 2024, month := 8, day := 22 }).1 = "lista" ∧
    (cell.standard { year := 2024, month := 8, day := 22 }).2.value?.map (·.candidates.value?) =
      some (some [.placement 1 2 .everyRun .eachSex]) ∧
    (cell.fire day2026 { short := true }).1 = "lista" ∧
    (cell.fire day2026 { short := true }).2.value?.map (·.candidates.value?) =
      some (some [.placement 1 2 .everyRun .eachSex]) := by
  and_intros <;> rfl

/-- Alternation is one of each sex in every run of two places, not in each block of two counted
from the top. -/
theorem alternation_is_every_run_of_two :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { candidates := .determined [.placement 1 2 .eachBlock .eachSex] [b24]
        reserved := a.reserved }) = some false := by
  and_intros <;> rfl

/-- No text read reserves seats for women: that part is "no rule", resting on the searches. -/
theorem no_seats_reserved :
    (cell.standard day2015).2.value?.map (·.reserved) = some (.noRule searches []) ∧
    (cell.standard day2026).2.value?.map (·.reserved) = some (.noRule searches []) := by
  and_intros <;> rfl

/-- From 24 March 2007 the standard answer is finished: nothing in it is left open or to a
person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2015).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureGenderQuota
