import OWL.World.CU.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Cuba's citizenship by birth: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- The first day of the cell, the first day of Decreto-Ley 352/2017. -/
def opening : Date := { year := 2018, month := 1, day := 1 }

/-- The last day before the Constitution of 2019. -/
def eve : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def reform : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Decreto-Ley 352/2017. -/
def close : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172/2024. -/
def current : Date := { year := 2026, month := 11, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 24 }

/-- The day before Decreto-Ley 352/2017 came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 2017, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day, the child of a Cuban mother or father is Cuban on application, and what birth
in Cuba gave waits for the Constitution of 1976 and the Decreto 358. -/
theorem standard_child_on_the_first_day :
    (cell.standard opening).1 = "decree-law-352" ∧
    (cell.standard opening).2 =
      .determined
        { soil := .undetermined [old, oldDecree]
          throughMother := .determined true [d1, d4]
          throughFather := .determined true [d1, d4] }
        [d1, d4] := by
  and_intros <;> rfl

/-- The Constitution of 2019 starts on 10 April 2019: from that day birth in Cuba makes a citizen
on a condition about the parents. -/
theorem constitution_from_10_april_2019 :
    (cell.standard eve).1 = "decree-law-352" ∧
    ((cell.standard eve).2.bind (·.soil)).value? = none ∧
    (cell.standard reform).1 = "constitution-of-2019" ∧
    (cell.standard reform).2 =
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, c34c, d1, d4] := by
  and_intros <;> rfl

/-- Ley 172/2024 starts on 1 November 2026, with the same answer on its own words. -/
theorem citizenship_law_from_1_november_2026 :
    (cell.standard close).1 = "constitution-of-2019" ∧
    (cell.standard current).1 = "citizenship-law" ∧
    (cell.standard current).2 =
      .determined
        { soil := .determined .conditional [c34a, l2soil, l28birth, l28stay]
          throughMother := .determined true [c34c, l2abroad, l30, l33]
          throughFather := .determined true [c34c, l2abroad, l30, l33] }
        [c34a, c34c, l2soil, l2abroad, l28birth, l28stay, l30, l33] := by
  and_intros <;> rfl

/-- Today the standard answer holds no blocker: birth in Cuba counts on a condition, and descent
runs through either parent. -/
theorem nothing_left_open_today :
    blockersOf (cell.standard later).2 = [] ∧
    ((cell.standard later).2.bind (·.soil)).value? = some .conditional ∧
    ((cell.standard later).2.bind (·.throughMother)).value? = some true ∧
    ((cell.standard later).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- Under the Constitution of 2019, birth in Cuba gives nothing to the child of foreigners in the
service of their government or of an international organisation. -/
theorem service_child_from_10_april_2019 :
    (cell.fire reform { family := .service }).1 = "foreign-service" ∧
    (cell.fire reform { family := .service }).2 =
      .determined
        { soil := .determined .none [c34a]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, c34c, d1, d4] ∧
    (cell.fire close { family := .service }).1 = "foreign-service" := by
  and_intros <;> rfl

/-- The same under Ley 172/2024, which says who is in such a service. -/
theorem service_child_from_1_november_2026 :
    (cell.fire current { family := .service }).1 = "foreign-service" ∧
    (cell.fire current { family := .service }).2 =
      .determined
        { soil := .determined .none [c34a, l2soil, l11, l12, l28birth]
          throughMother := .determined true [c34c, l2abroad, l30, l33]
          throughFather := .determined true [c34c, l2abroad, l30, l33] }
        [c34a, c34c, l2soil, l2abroad, l11, l12, l28birth, l30, l33] := by
  and_intros <;> rfl

/-- Before the Constitution of 2019, what birth in Cuba gave the children of foreigners in such a
service, or who were not permanent residents, waits for the same texts as for any child. -/
theorem foreign_parents_before_10_april_2019 :
    (cell.fire eve { family := .service }).1 = "decree-law-352" ∧
    (cell.fire eve { family := .service }).2.bind (·.soil) = .undetermined [old, oldDecree] ∧
    (cell.fire eve { family := .nonresident }).1 = "decree-law-352" ∧
    (cell.fire eve { family := .nonresident }).2.bind (·.soil) =
      .undetermined [old, oldDecree] := by
  and_intros <;> rfl

/-- Until 31 October 2026, what the law asked of the child of foreigners who are not permanent
residents is a gap, and the child of a Cuban parent has the standard answer. -/
theorem nonresident_child_until_31_october_2026 :
    (cell.fire reform { family := .nonresident }).1 = "non-permanent-residents" ∧
    (cell.fire reform { family := .nonresident }).2 =
      .determined
        { soil := .undetermined [decreeSoil]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, c34c, d1, d4] ∧
    (cell.fire close { family := .nonresident }).1 = "non-permanent-residents" := by
  and_intros <;> rfl

/-- From 1 November 2026, Ley 172/2024 gives the requirements for that child, which are part of the
condition of the general answer. -/
theorem nonresident_child_from_1_november_2026 :
    (cell.fire current { family := .nonresident }).1 = "citizenship-law" ∧
    (cell.fire current { family := .nonresident }).2.bind (·.soil) =
      .determined .conditional [c34a, l2soil, l28birth, l28stay] := by
  and_intros <;> rfl

/-- Before the Constitution of 2019, no text read answers for the child of a parent who had lost
Cuban citizenship. -/
theorem former_citizen_child_before_10_april_2019 :
    cell.fire opening { family := .former } =
      ("former-citizen-parent", .undetermined [old, oldDecree]) ∧
    (cell.fire eve { family := .former }).1 = "former-citizen-parent" := by
  and_intros <;> rfl

/-- From 10 April 2019 to 31 October 2026, the Constitution lets that child claim citizenship in
the form that the law gives, and that form is a gap. -/
theorem former_citizen_child_until_31_october_2026 :
    (cell.fire reform { family := .former }).1 = "former-citizen-parent" ∧
    (cell.fire reform { family := .former }).2 =
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .undetermined [decreeClaim]
          throughFather := .undetermined [decreeClaim] }
        [c34a, c34d] ∧
    (cell.fire close { family := .former }).2.bind (·.throughMother) =
      .undetermined [decreeClaim] := by
  and_intros <;> rfl

/-- From 1 November 2026, that child may only apply once of age, so no parent makes the child a
citizen from birth. -/
theorem former_citizen_child_from_1_november_2026 :
    (cell.fire current { family := .former }).1 = "former-citizen-parent" ∧
    (cell.fire current { family := .former }).2 =
      .determined
        { soil := .determined .conditional [c34a, l2soil, l28birth, l28stay]
          throughMother := .determined false [c34d, l2former, l34, l34stay]
          throughFather := .determined false [c34d, l2former, l34, l34stay] }
        [c34a, c34d, l2soil, l2former, l28birth, l28stay, l34, l34stay] := by
  and_intros <;> rfl

/-- Under Decreto-Ley 352, an application is archived for acts against the State, and gives no
citizenship: before the Constitution of 2019. -/
theorem archived_application_from_1_january_2018 :
    (cell.fire opening { family := .opposed }).1 = "archived-application" ∧
    (cell.fire opening { family := .opposed }).2 =
      .determined
        { soil := .undetermined [old, oldDecree]
          throughMother := .determined false [archive]
          throughFather := .determined false [archive] }
        [d1, archive] ∧
    (cell.fire eve { family := .opposed }).1 = "archived-application" := by
  and_intros <;> rfl

/-- And under it, until 31 October 2026. Ley 172/2024 has no such rule, so from 1 November 2026 the
general answer holds. -/
theorem archived_application_until_31_october_2026 :
    (cell.fire reform { family := .opposed }).1 = "archived-application" ∧
    (cell.fire close { family := .opposed }).2 =
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .determined false [c34c, archive]
          throughFather := .determined false [c34c, archive] }
        [c34a, c34c, d1, archive] ∧
    (cell.fire current { family := .opposed }).1 = "citizenship-law" ∧
    ((cell.fire current { family := .opposed }).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipByBirth
