import OWL.World.ES.Cells.GovPowersVeto.Encoding

/-!
# Spain's veto: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The King has no veto: every law must be sanctioned and promulgated. -/
theorem no_veto :
    ((cell.standard day2026).2.value?.map (·.kinds.value?)) = some (some []) := by
  decide

/-- With no veto, there is nothing for the Cortes Generales to override. -/
theorem nothing_to_override :
    ((cell.standard day2026).2.value?.map (·.override)) =
      some (.notApplicable
        "The King must sanction and promulgate every law, so there is no veto to override."
        [a91]) := by
  decide +kernel

/-- How the fifteen days are counted is left to a person. -/
theorem counting_the_days_is_left_to_a_person :
    ((cell.standard day2026).2.value?.map (·.time.stops)) =
      some [.human a91 "quince días"
        "Whether the fifteen days are calendar days or working days: article 91 does not say, \
          and article 90.3 says días naturales where it means calendar days."] := by
  decide +kernel

/-- Nothing in the answer is a gap: the one open point is a person's. -/
theorem answer_has_no_gap :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 ≠ [] := by
  decide +kernel

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "royal-sanction" := by
  decide

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  decide +kernel

end OWL.World.ES.Cells.GovPowersVeto
