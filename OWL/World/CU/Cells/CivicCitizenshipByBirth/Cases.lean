import OWL.World.CU.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Cuba's citizenship by birth: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- The first day of the cell, the first on which the mirror holds the Constitution of 1976. -/
def start : Date := { year := 1992, month := 7, day := 13 }

/-- The last day for which the regulation of the Ley 51 of 1985 is not held. -/
def dusk : Date := { year := 2016, month := 1, day := 3 }

/-- The first day of Resolución 249/2015, the regulation of the Ley 51 of 1985. -/
def dawn : Date := { year := 2016, month := 1, day := 4 }

/-- The last day of the Ley 51 of 1985. -/
def expiry : Date := { year := 2026, month := 9, day := 15 }

/-- The first day of the Ley 180 of 2025. -/
def renewal : Date := { year := 2026, month := 9, day := 16 }

/-- The last day before Decreto-Ley 352/2017. -/
def brink : Date := { year := 2017, month := 12, day := 31 }

/-- The first day of Decreto-Ley 352/2017. -/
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

/-- The day before the mirror holds the Constitution of 1976 is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1992, month := 7, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day, birth in Cuba makes a citizen on a condition about the parents, and whether
the child born abroad had to settle in Cuba is left to a person. -/
theorem standard_child_on_the_first_day :
    (cell.standard start).1 = "constitution-of-1976" ∧
    (cell.standard start).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .undetermined [settling, entry]
          throughFather := .undetermined [settling, entry] }
        [c29a, c29c, r3b, e3, e20] := by
  and_intros <;> rfl

/-- From 4 January 2016 the regulation of the civil registry law is held and settles nothing more,
so the child born abroad is left to a person alone. -/
theorem standard_child_from_4_january_2016 :
    blockersOf (cell.standard dusk).2 = [settling, entry, settling, entry] ∧
    (cell.standard dawn).1 = "constitution-of-1976" ∧
    (cell.standard dawn).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .undetermined [settling]
          throughFather := .undetermined [settling] }
        [c29a, c29c, r3b, e3, e20, g88] ∧
    blockersOf (cell.standard brink).2 = [settling, settling] := by
  and_intros <;> rfl

/-- And so in the other cases that the regulation could have settled before that day. -/
theorem other_children_from_4_january_2016 :
    (cell.fire dawn { family := .service }).1 = "foreign-service" ∧
    ((cell.fire dawn { family := .service }).2.bind (·.soil)).value? = some .none ∧
    (cell.fire dusk { family := .nonresident }).2.bind (·.soil) =
      .undetermined [stay1976, births] ∧
    (cell.fire dawn { family := .nonresident }).1 = "non-permanent-residents" ∧
    (cell.fire dawn { family := .nonresident }).2.bind (·.soil) = .undetermined [stay1976] ∧
    (cell.fire dawn { family := .mission }).1 = "official-mission" ∧
    ((cell.fire dawn { family := .mission }).2.bind (·.throughMother)).value? = some true ∧
    (cell.fire dusk { family := .former }).2.bind (·.throughMother) =
      .undetermined [claim, filing] ∧
    (cell.fire dawn { family := .former }).1 = "former-citizen-parent" ∧
    ((cell.fire dawn { family := .former }).2.bind (·.soil)).value? = some .conditional ∧
    (cell.fire dawn { family := .former }).2.bind (·.throughMother) = .undetermined [claim] := by
  and_intros <;> rfl

/-- The Ley 180 of 2025 takes the place of the Ley 51 on 16 September 2026, and no answer changes.
-/ theorem registry_law_from_16_september_2026 :
    (cell.standard expiry).2 = (cell.standard renewal).2 ∧
    (cell.fire expiry { family := .nonresident }).2 =
      (cell.fire renewal { family := .nonresident }).2 ∧
    (cell.fire renewal { family := .nonresident }).2.bind (·.soil) = .undetermined [stay2019] ∧
    (cell.fire expiry { family := .former }).2 = (cell.fire renewal { family := .former }).2 ∧
    (cell.fire renewal { family := .former }).2.bind (·.throughMother) =
      .undetermined [claim] := by
  and_intros <;> rfl

/-- Decreto-Ley 352/2017 starts on 1 January 2018: from that day the child of a Cuban mother or
father is Cuban on application. -/
theorem decree_law_from_1_january_2018 :
    (cell.standard brink).1 = "constitution-of-1976" ∧
    ((cell.standard brink).2.bind (·.throughMother)).value? = none ∧
    (cell.standard opening).1 = "decree-law-352" ∧
    (cell.standard opening).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .determined true [c29c, d1, d4]
          throughFather := .determined true [c29c, d1, d4] }
        [c29a, c29c, d1, d4] := by
  and_intros <;> rfl

/-- The Constitution of 2019 starts on 10 April 2019, with the same answer on its own words. -/
theorem constitution_from_10_april_2019 :
    (cell.standard eve).1 = "decree-law-352" ∧
    ((cell.standard eve).2.bind (·.soil)).value? = some .conditional ∧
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

/-- Under the Constitution of 1976, birth in Cuba gives nothing to the child of foreigners in such
a service. -/
theorem service_child_under_the_constitution_of_1976 :
    (cell.fire start { family := .service }).1 = "foreign-service" ∧
    (cell.fire start { family := .service }).2 =
      .determined
        { soil := .determined .none [c29a]
          throughMother := .undetermined [settling, entry]
          throughFather := .undetermined [settling, entry] }
        [c29a, c29c, r3b, e3, e20] ∧
    (cell.fire eve { family := .service }).1 = "foreign-service" ∧
    (cell.fire eve { family := .service }).2 =
      .determined
        { soil := .determined .none [c29a]
          throughMother := .determined true [c29c, d1, d4]
          throughFather := .determined true [c29c, d1, d4] }
        [c29a, c29c, d1, d4] := by
  and_intros <;> rfl

/-- Under the Constitution of 1976, no law read sets the requirements for the child of foreigners
who were not permanent residents, so what birth in Cuba gave is left to a person. -/
theorem nonresident_child_under_the_constitution_of_1976 :
    (cell.fire start { family := .nonresident }).1 = "non-permanent-residents" ∧
    (cell.fire start { family := .nonresident }).2 =
      .determined
        { soil := .undetermined [stay1976, births]
          throughMother := .undetermined [settling, entry]
          throughFather := .undetermined [settling, entry] }
        [c29a, r3a, c29c, r3b, e3, e20] ∧
    (cell.fire eve { family := .nonresident }).1 = "non-permanent-residents" ∧
    (cell.fire eve { family := .nonresident }).2 =
      .determined
        { soil := .undetermined [stay1976]
          throughMother := .determined true [c29c, d1, d4]
          throughFather := .determined true [c29c, d1, d4] }
        [c29a, r3a, c29c, d1, d4] := by
  and_intros <;> rfl

/-- The same under the Constitution of 2019, until 31 October 2026. -/
theorem nonresident_child_until_31_october_2026 :
    (cell.fire reform { family := .nonresident }).1 = "non-permanent-residents" ∧
    (cell.fire reform { family := .nonresident }).2 =
      .determined
        { soil := .undetermined [stay2019]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, r3a, c34c, d1, d4] ∧
    (cell.fire close { family := .nonresident }).1 = "non-permanent-residents" := by
  and_intros <;> rfl

/-- From 1 November 2026, Ley 172/2024 gives the requirements for that child, which are part of the
condition of the general answer. -/
theorem nonresident_child_from_1_november_2026 :
    (cell.fire current { family := .nonresident }).1 = "citizenship-law" ∧
    (cell.fire current { family := .nonresident }).2.bind (·.soil) =
      .determined .conditional [c34a, l2soil, l28birth, l28stay] := by
  and_intros <;> rfl

/-- Until 31 December 2017, the child of a Cuban on an official mission is a citizen with no
formality. From the next day the child of any Cuban has the same answer. -/
theorem mission_child_until_31_december_2017 :
    (cell.fire start { family := .mission }).1 = "official-mission" ∧
    (cell.fire start { family := .mission }).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .determined true [c29b]
          throughFather := .determined true [c29b] }
        [c29a, c29b] ∧
    (cell.fire brink { family := .mission }).1 = "official-mission" ∧
    (cell.fire opening { family := .mission }).1 = "decree-law-352" ∧
    ((cell.fire opening { family := .mission }).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- Under the Constitution of 1976, the child of a parent who had lost Cuban citizenship could claim
it in the form that the law gives, and that form is a gap. -/
theorem former_citizen_child_under_the_constitution_of_1976 :
    (cell.fire start { family := .former }).1 = "former-citizen-parent" ∧
    (cell.fire start { family := .former }).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .undetermined [claim, filing]
          throughFather := .undetermined [claim, filing] }
        [c29a, c29ch, r3c, r6] ∧
    (cell.fire eve { family := .former }).1 = "former-citizen-parent" ∧
    (cell.fire eve { family := .former }).2.bind (·.throughMother) = .undetermined [claim] := by
  and_intros <;> rfl

/-- And so under the Constitution of 2019, until 31 October 2026. -/
theorem former_citizen_child_until_31_october_2026 :
    (cell.fire reform { family := .former }).1 = "former-citizen-parent" ∧
    (cell.fire reform { family := .former }).2 =
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .undetermined [claim]
          throughFather := .undetermined [claim] }
        [c34a, c34d, r3c, r6] ∧
    (cell.fire close { family := .former }).2.bind (·.throughMother) =
      .undetermined [claim] := by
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
    (cell.fire brink { family := .opposed }).1 = "constitution-of-1976" ∧
    (cell.fire opening { family := .opposed }).1 = "archived-application" ∧
    (cell.fire opening { family := .opposed }).2 =
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .determined false [c29c, archive]
          throughFather := .determined false [c29c, archive] }
        [c29a, c29c, d1, archive] ∧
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
