import OWL.World.CU.Cells.GovLegislatureStructure.Encoding

/-!
# Cuba's structure of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- The Constitution's first day. -/
def first : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 127/2019 came into force. -/
def eve : Date := { year := 2019, month := 7, day := 12 }

/-- The day Ley 127/2019 came into force. -/
def law : Date := { year := 2019, month := 7, day := 13 }

/-- The last day before Ley 131/2019 came into force. -/
def last : Date := { year := 2020, month := 1, day := 15 }

/-- The day Ley 131/2019 came into force. -/
def rules : Date := { year := 2020, month := 1, day := 16 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The term of the deputy asked about, for the facts on a day. -/
def lowerTerm : Date → Local → Option (Outcome Tenure) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.term)

/-- The Assembly's seats, for the facts on a day. -/
def lowerSeats : Date → Local → Option (Outcome Size) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.seats)

/-- The Assembly is elected for five years from the Constitution's first day, and the law says so
of the deputies: Ley 72/1992 until 12 July 2019, and then Ley 127/2019. From 16 January 2020 Ley
131/2019 makes five years the length of each legislature. -/
theorem five_years_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, e11]) ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, e11]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, l12]) ∧
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, l12]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, l12, n9]) ∧
    (cell.standard day2026).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- There is no upper chamber in any version, and the answer cites articles 103 and 104 for it.
-/
theorem a_single_chamber :
    (cell.standard first).2.value?.map (·.upper) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    (cell.standard law).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) ∧
    (cell.standard day2026).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) := by
  and_intros <;> rfl

/-- The number of deputies turns on which municipalities there are in the ten provinces that Ley
110/2010 does not list, on whether its division is already fully in force, and on the
inhabitants of every one, by article 14 of Ley 72/1992 until 12 July 2019 and by article 21 of
Ley 127/2019 from then on. Nothing in the standard answer is left to a person. -/
theorem the_seats_turn_on_the_municipalities :
    lowerSeats first { ninth := false, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    lowerSeats eve { ninth := false, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    lowerSeats law { ninth := false, extended := false, vacancy := false } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) ∧
    blockersOf (cell.standard first).2 = [divisions, fullEffect, population] ∧
    humanPoints (cell.standard first).2 = [] ∧
    blockersOf (cell.standard day2026).2 = [municipalities, fullEffect, inhabitants] ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The constitutional reform of 18 July 2025 changes article 127 alone, so the answer is the same
on each side of its first day. -/
theorem the_reform_of_2025_changes_nothing :
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- Until 12 July 2019 the IX Legislatura has the general answer: Ley 72/1992 gives its deputies
five years and still counts them. -/
theorem the_ninth_legislature_before_ley_127 :
    (cell.fire first { ninth := true, extended := false, vacancy := false }).1 =
      "asamblea-nacional" ∧
    lowerTerm first { ninth := true, extended := false, vacancy := false } =
      some (.determined { term := some { count := 5, unit := .year } } [c105, e11]) ∧
    lowerSeats first { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire eve { ninth := true, extended := false, vacancy := false }).1 =
      "asamblea-nacional" ∧
    lowerTerm eve { ninth := true, extended := false, vacancy := false } =
      some (.determined { term := some { count := 5, unit := .year } } [c105, e11]) := by
  and_intros <;> rfl

/-- From 13 July 2019 the IX Legislatura keeps the count of Ley 72/1992, and its mandate is of five
years: by the rules of 1996 until 15 January 2020, and by article 9 of Ley 131/2019 from the next
day. -/
theorem the_ninth_legislature :
    (cell.fire law { ninth := true, extended := false, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := false, vacancy := false } =
      some (.determined { term := some { count := 5, unit := .year } } [sp1, r3]) ∧
    lowerSeats law { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire last { ninth := true, extended := false, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm last { ninth := true, extended := false, vacancy := false } =
      some (.determined { term := some { count := 5, unit := .year } } [sp1, r3]) ∧
    lowerSeats last { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire rules { ninth := true, extended := false, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm rules { ninth := true, extended := false, vacancy := false } =
      some (.determined { term := some { count := 5, unit := .year } } [sp1, n9, n9order]) ∧
    lowerSeats rules { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) := by
  and_intros <;> rfl

/-- An extended period lasts while the circumstances subsist, which is left to a person. -/
theorem an_extended_period :
    (cell.fire eve { ninth := false, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    lowerSeats eve { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire law { ninth := false, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm law { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    lowerSeats law { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) ∧
    (cell.fire rules { ninth := false, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm rules { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    lowerSeats rules { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) := by
  and_intros <;> rfl

/-- The laws say who elects a deputy to a vacant seat and not for how long, which is left to a
person on every day. -/
theorem a_vacant_seat :
    (cell.fire eve { ninth := false, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm eve { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [remainder1992]) ∧
    lowerSeats eve { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire law { ninth := false, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm law { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [remainder]) ∧
    lowerSeats law { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) ∧
    (cell.fire rules { ninth := false, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm rules { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [remainder2020]) ∧
    lowerSeats rules { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) := by
  and_intros <;> rfl

/-- A vacant seat in an extended period has that period's branch, and the blockers of both classes.
-/
theorem a_vacant_seat_in_an_extended_period :
    (cell.fire eve { ninth := false, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder1992]) ∧
    lowerSeats eve { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [divisions, fullEffect, population]) ∧
    (cell.fire law { ninth := false, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm law { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder]) ∧
    lowerSeats law { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) ∧
    (cell.fire rules { ninth := false, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm rules { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder2020]) ∧
    lowerSeats rules { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [municipalities, fullEffect, inhabitants]) := by
  and_intros <;> rfl

/-- In the IX Legislatura the other classes keep their blockers: in their own branches until 12
July 2019, and in its branch from then on. -/
theorem the_ninth_legislature_with_the_other_classes :
    (cell.fire eve { ninth := true, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := true, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    (cell.fire eve { ninth := true, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm eve { ninth := true, extended := false, vacancy := true } =
      some (.undetermined [remainder1992]) ∧
    (cell.fire eve { ninth := true, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := true, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder1992]) ∧
    (cell.fire law { ninth := true, extended := true, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    (cell.fire law { ninth := true, extended := false, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := false, vacancy := true } =
      some (.undetermined [remainder]) ∧
    (cell.fire law { ninth := true, extended := true, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder]) ∧
    (cell.fire rules { ninth := true, extended := true, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm rules { ninth := true, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    (cell.fire rules { ninth := true, extended := false, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm rules { ninth := true, extended := false, vacancy := true } =
      some (.undetermined [remainder2020]) ∧
    (cell.fire rules { ninth := true, extended := true, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm rules { ninth := true, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder2020]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureStructure
