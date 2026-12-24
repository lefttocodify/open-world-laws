import OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Cuba's age of criminal responsibility: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- The first day on which the mirror holds a wording of article 16 of the Penal Code of 1987. -/
def oldFirstDay : Date := { year := 1997, month := 8, day := 25 }

/-- The last day of the Penal Code of 1987. -/
def oldLastDay : Date := { year := 2022, month := 11, day := 28 }

/-- The first day of the Penal Code of 2022. -/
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
    blockersOf (cell.standard firstDay).2 = [] ∧
    blockersOf (cell.standard oldFirstDay).2 = [] := by
  and_intros <;> rfl

/-- The first day of the cell: sixteen for every offence, under article 16.2 of the Penal Code of
1987, and no presumption. -/
theorem first_day_of_the_cell :
    (cell.standard oldFirstDay).1 = "sixteen-under-the-code-of-1987" ∧
    (cell.standard oldFirstDay).2.value? =
      some
        { minimum := .determined { years := 16 } [p16]
          general := .determined { years := 16 } [p16]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- The day before, for which the mirror holds no wording of article 16, is outside the cell. -/
theorem day_before_the_cell :
    (cell.standard { year := 1997, month := 8, day := 24 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1997, month := 8, day := 24 }).2 = true := by
  and_intros <;> rfl

/-- The last day of the Penal Code of 1987 has the same answer as its first day in the cell. -/
theorem last_day_of_the_code_of_1987 :
    (cell.standard oldLastDay).1 = "sixteen-under-the-code-of-1987" ∧
    (cell.standard oldLastDay).2.value? =
      some
        { minimum := .determined { years := 16 } [p16]
          general := .determined { years := 16 } [p16]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- The two facts of article 18.2 of the Penal Code of 2022 change nothing under that of 1987. -/
theorem facts_change_nothing_under_the_code_of_1987 :
    (cell.fire oldLastDay { contempt := true, reiterative := true }).1 =
      "sixteen-under-the-code-of-1987" ∧
    ((cell.fire oldLastDay { contempt := true, reiterative := true }).2.map
      (·.general)).value? = some (.determined { years := 16 } [p16]) := by
  and_intros <;> rfl

/-- On the first day of the Penal Code of 2022, the age for every offence goes up to eighteen, on
article 18 alone. -/
theorem first_day_of_the_penal_code :
    (cell.standard firstDay).1 = "eighteen-for-every-offence" ∧
    (cell.standard firstDay).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases]
          general := .determined { years := 18 } [p18, p18cases]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- The day before the Code on childhood, the minimum rests on the Penal Code of 2022 alone. -/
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

/-- Article 18.2 b), under the Penal Code of 2022 alone: with such means, sixteen whatever the
offence. -/
theorem contempt_from_sixteen_in_2022 :
    (cell.fire firstDay { contempt := true, reiterative := false }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire firstDay { contempt := true, reiterative := false }).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases]
          general := .determined { years := 16 } [p18, p18cases]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- Article 18.2 c), under the Penal Code of 2022 alone: one who offends repeatedly, sixteen
whatever the offence. -/
theorem reiterative_from_sixteen_in_2022 :
    (cell.fire lastDayBefore { contempt := false, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    ((cell.fire lastDayBefore { contempt := false, reiterative := true }).2.map
      (·.general)).value? = some (.determined { years := 16 } [p18, p18cases]) := by
  and_intros <;> rfl

/-- Article 18.2 b), with the Code on childhood, adolescence and youth. -/
theorem contempt_from_sixteen_in_2026 :
    (cell.fire youthCodeDay { contempt := true, reiterative := false }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire youthCodeDay { contempt := true, reiterative := false }).2.value? =
      some
        { minimum := .determined { years := 16 } [p18, p18cases, n95]
          general := .determined { years := 16 } [p18, p18cases, n95]
          presumption := .noRule searches [] } := by
  and_intros <;> rfl

/-- Article 18.2 c), with the Code on childhood, adolescence and youth. -/
theorem reiterative_from_sixteen_in_2026 :
    (cell.fire december2026 { contempt := false, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    ((cell.fire december2026 { contempt := false, reiterative := true }).2.map
      (·.general)).value? = some (.determined { years := 16 } [p18, p18cases, n95]) := by
  and_intros <;> rfl

/-- A person in both cases at once has the same answer, not a conflict, in each version that
has them. -/
theorem both_cases_are_no_conflict :
    (cell.fire december2026 { contempt := true, reiterative := true }).1 =
      "sixteen-for-every-offence" ∧
    (cell.fire firstDay { contempt := true, reiterative := true }).1 =
      "sixteen-for-every-offence" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
