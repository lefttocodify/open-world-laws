import OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Cuba's age of criminal responsibility: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- The Penal Code's first day. -/
def firstDay : Date := { year := 2022, month := 11, day := 29 }

/-- The last day before the Code on childhood, adolescence and youth. -/
def lastDayBefore : Date := { year := 2026, month := 1, day := 27 }

/-- The first day of the Code on childhood, adolescence and youth. -/
def youthCodeDay : Date := { year := 2026, month := 1, day := 28 }

/-- A day in December 2026, after the first day of every Cuban text that the mirror holds. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard question: sixteen for some offences, eighteen for every one, and no
presumption. -/
theorem sixteen_for_some_and_eighteen_for_all :
    (cell.standard december2026).1 = "eighteen-for-every-offence" ∧
    (cell.standard december2026).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases, n95]
          general := .determined { years := 18 } [p18, p18cases]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- Nothing in the standard answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard december2026).2 = [] ∧
    blockersOf (cell.standard firstDay).2 = [] := by
  and_intros <;> rfl

/-- The Penal Code's first day is inside the cell, and rests on article 18 alone. -/
theorem first_day_of_the_penal_code :
    (cell.standard firstDay).1 = "eighteen-for-every-offence" ∧
    (cell.standard firstDay).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases]
          general := .determined { years := 18 } [p18, p18cases]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- The day before the Penal Code is outside the cell. -/
theorem day_before_the_penal_code :
    (cell.standard { year := 2022, month := 11, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2022, month := 11, day := 28 }).2 = true := by
  and_intros <;> rfl

/-- The day before the Code on childhood, the minimum rests on the Penal Code alone. -/
theorem day_before_the_youth_code :
    ((cell.standard lastDayBefore).2.map (·.minimum)).value? =
      some (.determined { years := 16 } [p18, p18cases]) ∧
    ((cell.standard lastDayBefore).2.map (·.general)).value? =
      some (.determined { years := 18 } [p18, p18cases]) := by
  and_intros <;> rfl

/-- From the first day of the Code on childhood, the same minimum rests on its article 95.3
too. -/
theorem first_day_of_the_youth_code :
    ((cell.standard youthCodeDay).2.map (·.minimum)).value? =
      some (.determined { years := 16 } [p18, p18cases, n95]) ∧
    ((cell.standard youthCodeDay).2.map (·.general)).value? =
      some (.determined { years := 18 } [p18, p18cases]) := by
  and_intros <;> rfl

/-- Article 18.2 b), in the first version: with such means, sixteen whatever the offence. -/
theorem contempt_from_sixteen_in_2022 :
    (cell.fire firstDay { contempt := true, reiterative := false }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire firstDay { contempt := true, reiterative := false }).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases]
          general := .determined { years := 16 } [p18, p18cases]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- Article 18.2 c), in the first version: one who offends repeatedly, sixteen whatever the
offence. -/
theorem reiterative_from_sixteen_in_2022 :
    (cell.fire lastDayBefore { contempt := false, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    ((cell.fire lastDayBefore { contempt := false, reiterative := true }).2.map
      (·.general)).value? = some (.determined { years := 16 } [p18, p18cases]) := by
  and_intros <;> rfl

/-- Article 18.2 b), in the second version. -/
theorem contempt_from_sixteen_in_2026 :
    (cell.fire youthCodeDay { contempt := true, reiterative := false }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire youthCodeDay { contempt := true, reiterative := false }).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases, n95]
          general := .determined { years := 16 } [p18, p18cases, n95]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- Article 18.2 c), in the second version. -/
theorem reiterative_from_sixteen_in_2026 :
    (cell.fire december2026 { contempt := false, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    ((cell.fire december2026 { contempt := false, reiterative := true }).2.map
      (·.general)).value? = some (.determined { years := 16 } [p18, p18cases, n95]) := by
  and_intros <;> rfl

/-- A person in both cases at once has the same answer, not a conflict, in each version. -/
theorem both_cases_are_no_conflict :
    (cell.fire december2026 { contempt := true, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire firstDay { contempt := true, reiterative := true }).1 =
      "sixteen-for-every-offence" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
