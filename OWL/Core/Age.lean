import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Ages

An `Age` is a number of whole years and months, such as 66 years and 4 months. Most ages in law are
whole years, and `months` is then left out: `{ years := 18 }`. Its last field is a proof that the
months are fewer than twelve, so an age has one way to be written and two equal ages are equal
values.

Where an age depends on the date of birth, as a pension age that rises with the year of birth, the
law gives a schedule, `Cohorts`. Each row is a `Cohort`: the dates of birth it covers, both ends
included, the age for the people born on them, and the provisions that say so. The first row may
leave out its first date, as in "born before 1 January 1950", and the last row its last date, as
in "born on or after 1 January 1960", so no row needs a date the text does not give.

A schedule carries a proof, found by `decide +kernel`, that it has a row, that no row ends before
it starts, and that the rows follow one another in order of birth with no overlap: each row ends
before the next one starts. No date of birth can then fall in two rows, so no row is chosen over
another silently, as a cell's dated versions and a rate schedule's bands are kept apart too. Rows
may leave a gap between them, where the law does. `Cohorts.outcome` gives the age for a date of
birth, citing the row that covers it, and a gap where no row does.

What a later lint relies on: an age in a cell is a literal structure instance with numerals for
`years` and `months`, so the number check can find it in the quoted text. A schedule is a literal
`Cohorts` instance whose rows are literal `Cohort` instances, with literal dates and ages and with
citations written out or named.
-/

namespace OWL

/-- An age in whole years and months. -/
structure Age where
  /-- The whole years. -/
  years : Nat
  /-- The months beyond the whole years, from 0 to 11. -/
  months : Nat := 0
  /-- The proof that the months are fewer than twelve; `decide` finds it for numerals. -/
  ok : months < 12 := by decide
  deriving DecidableEq, Repr

namespace Age

/-- The age in months. -/
def inMonths (a : Age) : Nat :=
  12 * a.years + a.months

/-- How `a` compares with `b`. -/
def compare (a b : Age) : Ordering :=
  Ord.compare a.inMonths b.inMonths

/-- 66 years and 4 months is 796 months. -/
theorem sixty_six_and_four_months : ({ years := 66, months := 4 } : Age).inMonths = 796 := by
  decide

end Age

/-- One row of a schedule by date of birth: the people born on the dates it covers, and the age
for them. -/
structure Cohort where
  /-- The first date of birth the row covers; `none` where it covers every earlier date. -/
  bornFrom : Option Date := none
  /-- The last date of birth the row covers; `none` where it covers every later date. -/
  bornUntil : Option Date := none
  /-- The age for people born on those dates. -/
  age : Age
  /-- The provisions that set the age for them. -/
  basis : List Cite
  /-- The proof that the row cites something. -/
  cited : basis ≠ [] := by simp
  deriving DecidableEq, Repr

namespace Cohort

/-- Whether the row covers a date of birth. -/
def covers (row : Cohort) (birth : Date) : Bool :=
  (match row.bornFrom with | none => true | some first => first.le birth) &&
    (match row.bornUntil with | none => true | some last => birth.le last)

/-- Whether the row's first date of birth is not after its last. -/
def ordered (row : Cohort) : Bool :=
  match row.bornFrom, row.bornUntil with
  | some first, some last => first.le last
  | _, _ => true

/-- Whether rows follow `last` in order of birth, each starting after the one before ends. A row
with no last date can only be the last row, and a row with no first date only the first. -/
def follow (last : Cohort) : List Cohort → Bool
  | [] => true
  | next :: rest =>
    next.ordered &&
      (match last.bornUntil, next.bornFrom with
       | some ended, some starts => ended.lt starts
       | _, _ => false) &&
      follow next rest

/-- Whether rows make a schedule: at least one, none ending before it starts, and each starting
after the one before ends. -/
def valid : List Cohort → Bool
  | [] => false
  | first :: rest => first.ordered && follow first rest

end Cohort

/-- A schedule of ages by date of birth. -/
structure Cohorts where
  /-- The rows, in order of birth. -/
  rows : List Cohort
  /-- The proof that there is a row, and that the rows follow one another in order of birth with
  no overlap. -/
  ok : Cohort.valid rows = true := by decide +kernel
  deriving DecidableEq, Repr

namespace Cohorts

/-- The age for a person born on a date: the row that covers it, citing that row, and a gap when
no row does. -/
def outcome (s : Cohorts) (birth : Date) : Outcome Age :=
  match s.rows.find? (·.covers birth) with
  | some row => .determined row.age row.basis row.cited
  | none => .undetermined [.gap "the schedule has no row for that date of birth"]

/-- Under a schedule of 65 for people born before 1950, 65 and 6 months for those born in 1950 and
66 for those born later, a person born in July 1950 reaches the age at 65 and 6 months, and one
born in 1980 at 66. -/
theorem rising_with_the_year_of_birth :
    let law : Cite :=
      { source := "ZZ", provision := "pension-act/4", version := "2020-01-01", language := "en"
        quote := "The pension age rises with the year of birth." }
    let s : Cohorts :=
      { rows :=
          [ { bornUntil := some { year := 1949, month := 12, day := 31 }, age := { years := 65 }
              basis := [law] },
            { bornFrom := some { year := 1950, month := 1, day := 1 }
              bornUntil := some { year := 1950, month := 12, day := 31 }
              age := { years := 65, months := 6 }, basis := [law] },
            { bornFrom := some { year := 1951, month := 1, day := 1 }, age := { years := 66 }
              basis := [law] } ] }
    (s.outcome { year := 1949, month := 6, day := 15 }).value? = some { years := 65 } ∧
    (s.outcome { year := 1950, month := 7, day := 1 }).value? = some { years := 65, months := 6 } ∧
    (s.outcome { year := 1980, month := 1, day := 1 }).value? = some { years := 66 } := by
  decide +kernel

/-- Rows that overlap are not a schedule: a person born in July 1950 would fall in both. -/
theorem overlapping_rows_are_refused :
    let law : Cite :=
      { source := "ZZ", provision := "pension-act/4", version := "2020-01-01", language := "en"
        quote := "The pension age rises with the year of birth." }
    Cohort.valid
      [ { bornUntil := some { year := 1950, month := 12, day := 31 }, age := { years := 65 }
          basis := [law] },
        { bornFrom := some { year := 1950, month := 6, day := 1 }, age := { years := 66 }
          basis := [law] } ] = false := by
  decide +kernel

end Cohorts

/-- An age holds no blocker. -/
instance : HasBlockers Age := HasBlockers.plain Age
/-- Ages mean the same when they are equal. -/
instance : Same Age := Same.byEq Age
/-- A row of a schedule holds no blocker. -/
instance : HasBlockers Cohort := HasBlockers.plain Cohort
/-- Rows mean the same when they cover the same dates of birth with the same age; the citations
are not compared. -/
instance : Same Cohort :=
  ⟨fun a b => a.bornFrom == b.bornFrom && a.bornUntil == b.bornUntil && a.age == b.age⟩
/-- A schedule holds no blocker. -/
instance : HasBlockers Cohorts := HasBlockers.plain Cohorts
/-- Schedules mean the same when their rows do, in order. -/
instance : Same Cohorts := ⟨fun a b => Same.same a.rows b.rows⟩

end OWL
