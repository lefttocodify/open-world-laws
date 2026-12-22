import OWL.World.ZZ.Cells.GovLegislatureGenderQuota.Encoding

/-!
# Zedland's gender quota: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A full list needs at least two women and two men among every five consecutive candidates. -/
theorem two_of_each_sex_in_every_five :
    (cell.standard day2026).1 = "placement" ∧
    (cell.standard day2026).2.value?.map (·.candidates.value?) =
      some (some [.placement 2 5 .everyRun .eachSex]) := by
  and_intros <;> rfl

/-- "Every five consecutive candidates" is every run of five places, not each block of five
counted from the top. -/
theorem every_run_not_each_block :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { candidates := .determined [.placement 2 5 .eachBlock .eachSex] [s6]
        reserved := a.reserved }) = some false := by
  and_intros <;> rfl

/-- No text reserves seats for women: that part is "no rule", resting on the searches. -/
theorem no_seats_reserved :
    (cell.standard day2026).2.value?.map (·.reserved) = some (.noRule searches []) := by
  and_intros <;> rfl

/-- Two in every five places is not a share of two fifths of the whole list. -/
theorem placement_is_not_a_share :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { candidates := .determined [.share { num := 2, den := 5 } .eachSex] [s6]
        reserved := a.reserved }) = some false := by
  and_intros <;> rfl

/-- A list of fewer than five candidates is exempt: it must meet no quota. -/
theorem a_short_list_is_exempt :
    (cell.fire day2026 { short := true }).1 = "short-list" ∧
    (cell.fire day2026 { short := true }).2.value?.map (·.candidates.value?) = some (some []) := by
  and_intros <;> rfl

/-- Short lists are a class of their own only from 1 July 2022, with the quota itself. The day
before, no list had one to meet. -/
theorem short_lists_stand_apart_from_july_2022 :
    (cell.fire { year := 2022, month := 6, day := 30 } { short := true }).1 = "no-quota" ∧
    (cell.fire { year := 2022, month := 7, day := 1 } { short := true }).1 = "short-list" := by
  and_intros <;> rfl

/-- Before 1 July 2022 no text set a quota: the answer is "no rule", keeping article 24 as
evidence, and the branch cites no text and rests on the searches. -/
theorem no_quota_before_july_2022 :
    (cell.standard { year := 2022, month := 6, day := 30 }).1 = "no-quota" ∧
    (cell.standard { year := 2022, month := 6, day := 30 }).2 = .noRule searches [a24] ∧
    beforeQuota.general.basis = [] := by
  and_intros <;> rfl

/-- The quota applies from 1 July 2022. -/
theorem quota_from_july_2022 :
    (cell.standard { year := 2022, month := 7, day := 1 }).1 = "placement" := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovLegislatureGenderQuota
