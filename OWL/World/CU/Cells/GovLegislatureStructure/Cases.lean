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

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The term of the deputy asked about, for the facts on a day. -/
def lowerTerm : Date → Local → Option (Outcome Tenure) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.term)

/-- The Assembly's seats, for the facts on a day. -/
def lowerSeats : Date → Local → Option (Outcome Size) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.seats)

/-- The Assembly is elected for five years from the Constitution's first day. From 13 July 2019
article 12 of Ley 127/2019 says so of the deputies too. -/
theorem five_years_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105]) ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.lower.term) =
      some (.determined { term := some { count := 5, unit := .year } } [c105, l12]) ∧
    (cell.standard day2026).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- There is no upper chamber in either version, and the answer cites articles 103 and 104 for it.
-/
theorem a_single_chamber :
    (cell.standard first).2.value?.map (·.upper) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    (cell.standard day2026).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) := by
  and_intros <;> rfl

/-- The number of deputies waits for the Ley 72 of 1992 until 12 July 2019. From 13 July 2019 it
turns on which municipalities there are and on their inhabitants, and nothing is left to a person.
-/
theorem the_seats_turn_on_the_law_and_then_on_the_municipalities :
    lowerSeats eve { ninth := false, extended := false, vacancy := false } =
      some (.undetermined [electoral]) ∧
    lowerSeats law { ninth := false, extended := false, vacancy := false } =
      some (.undetermined [municipalities, inhabitants]) ∧
    blockersOf (cell.standard day2026).2 = [municipalities, inhabitants] ∧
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

/-- The IX Legislatura's seats and term rest on the law before the Constitution, in each version. -/
theorem the_ninth_legislature :
    (cell.fire first { ninth := true, extended := false, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm first { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [former]) ∧
    lowerSeats first { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [former]) ∧
    (cell.fire law { ninth := true, extended := false, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [former]) ∧
    lowerSeats law { ninth := true, extended := false, vacancy := false } =
      some (.undetermined [former]) := by
  and_intros <;> rfl

/-- An extended period lasts while the circumstances subsist, which is left to a person. -/
theorem an_extended_period :
    (cell.fire eve { ninth := false, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    lowerSeats eve { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [electoral]) ∧
    (cell.fire law { ninth := false, extended := true, vacancy := false }).1 =
      "extended-period" ∧
    lowerTerm law { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [extension]) ∧
    lowerSeats law { ninth := false, extended := true, vacancy := false } =
      some (.undetermined [municipalities, inhabitants]) := by
  and_intros <;> rfl

/-- The term of a deputy elected to a vacant seat waits for the Ley 72 until 12 July 2019. From 13
July 2019 the law says who elects the deputy and not for how long, which is left to a person. -/
theorem a_vacant_seat :
    (cell.fire eve { ninth := false, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm eve { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [filling]) ∧
    lowerSeats eve { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [electoral]) ∧
    (cell.fire law { ninth := false, extended := false, vacancy := true }).1 =
      "vacant-seat" ∧
    lowerTerm law { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [remainder]) ∧
    lowerSeats law { ninth := false, extended := false, vacancy := true } =
      some (.undetermined [municipalities, inhabitants]) := by
  and_intros <;> rfl

/-- A vacant seat in an extended period has that period's branch, and the blockers of both classes.
-/
theorem a_vacant_seat_in_an_extended_period :
    (cell.fire eve { ninth := false, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm eve { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [extension, filling]) ∧
    (cell.fire law { ninth := false, extended := true, vacancy := true }).1 =
      "extended-period" ∧
    lowerTerm law { ninth := false, extended := true, vacancy := true } =
      some (.undetermined [extension, remainder]) := by
  and_intros <;> rfl

/-- The IX Legislatura's branch takes in the other classes, and lists their blockers after its own.
-/
theorem the_ninth_legislature_with_the_other_classes :
    (cell.fire eve { ninth := true, extended := true, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm eve { ninth := true, extended := true, vacancy := false } =
      some (.undetermined [former, extension]) ∧
    (cell.fire eve { ninth := true, extended := false, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm eve { ninth := true, extended := false, vacancy := true } =
      some (.undetermined [former, filling]) ∧
    (cell.fire eve { ninth := true, extended := true, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm eve { ninth := true, extended := true, vacancy := true } =
      some (.undetermined [former, extension, filling]) ∧
    (cell.fire law { ninth := true, extended := true, vacancy := false }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := true, vacancy := false } =
      some (.undetermined [former, extension]) ∧
    (cell.fire law { ninth := true, extended := false, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := false, vacancy := true } =
      some (.undetermined [former, remainder]) ∧
    (cell.fire law { ninth := true, extended := true, vacancy := true }).1 =
      "ninth-legislature" ∧
    lowerTerm law { ninth := true, extended := true, vacancy := true } =
      some (.undetermined [former, extension, remainder]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureStructure
