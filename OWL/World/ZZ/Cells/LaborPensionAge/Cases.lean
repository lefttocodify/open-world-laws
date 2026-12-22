import OWL.World.ZZ.Cells.LaborPensionAge.Encoding

/-!
# Zedland's pension age: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The standard person, born on 1 July 1960, may draw the pension in full at 65 years and 6
months, man or woman. -/
theorem standard_person_at_65_and_6_months :
    ((cell.standard day2026).2.map (·.men)).value? =
      some (.determined { years := 65, months := 6 } [s2, s3in1960]) ∧
    ((cell.standard day2026).2.map (·.women)).value? =
      some (.determined { years := 65, months := 6 } [s2, s3in1960]) := by
  and_intros <;> rfl

/-- A person born in 1955 reaches pension age at 65. -/
theorem born_1955_at_65 :
    ((cell.answer day2026 { born := { year := 1955, month := 3, day := 1 }, careerStart := 22 }).map
        (·.men)).value? =
      some (.determined { years := 65 } [s2, s3before]) := by
  and_intros <;> rfl

/-- A person born in 1975 reaches pension age at 66. -/
theorem born_1975_at_66 :
    ((cell.answer day2026 { born := { year := 1975, month := 3, day := 1 }, careerStart := 22 }).map
        (·.women)).value? =
      some (.determined { years := 66 } [s2, s3after]) := by
  and_intros <;> rfl

/-- The rows meet at the turn of each year, with nothing between them: the last day of 1959 is
65, the first and last days of 1960 are 65 and 6 months, and the first day of 1961 is 66. -/
theorem rows_meet_at_the_turn_of_the_year :
    (schedule.outcome { year := 1959, month := 12, day := 31 }).value? = some { years := 65 } ∧
    (schedule.outcome { year := 1960, month := 1, day := 1 }).value? =
      some { years := 65, months := 6 } ∧
    (schedule.outcome { year := 1960, month := 12, day := 31 }).value? =
      some { years := 65, months := 6 } ∧
    (schedule.outcome { year := 1961, month := 1, day := 1 }).value? = some { years := 66 } := by
  and_intros <;> rfl

/-- The age does not turn on the years paid in: a person who started paying in at 30 has the
standard person's answer. -/
theorem years_paid_in_change_nothing :
    cell.answer day2026 { born := { year := 1960, month := 7, day := 1 }, careerStart := 30 } =
      (cell.standard day2026).2 := by
  and_intros <;> rfl

/-- The day before the Pensions Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2004, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborPensionAge
