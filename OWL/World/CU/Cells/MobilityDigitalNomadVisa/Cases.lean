import OWL.World.CU.Cells.MobilityDigitalNomadVisa.Encoding

/-!
# Cuba's remote work visa: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 24 }

/-- The standard applicant finds no visa or permit for remote work: the topic does not apply, and
the answer cites the six lists and rules it rests on. -/
theorem no_permit_for_the_standard_applicant :
    cell.standard december2026 =
      ("no-remote-work-permit",
        .notApplicable
          "Cuba sets up no visa or permit for people who work remotely for employers or clients \
            abroad."
          [m33, m34, m72, r70, r96, r195]) := by
  and_intros <;> rfl

/-- The first day of the migration law is covered, with the same answer. -/
theorem first_day_is_covered :
    (cell.standard { year := 2026, month := 11, day := 1 }).1 = "no-remote-work-permit" ∧
    (cell.standard { year := 2026, month := 11, day := 1 }).2 =
      (cell.standard december2026).2 := by
  and_intros <;> rfl

/-- The day before, under the laws of 1976 that the mirror does not hold, is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2026, month := 10, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2026, month := 10, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- An applicant who is younger, has no degree, little experience, two months of remote work and a
low income gets the same answer: no list turns on any of these. -/
theorem no_permit_whatever_the_applicant_has :
    cell.answer december2026
      { age := 19, monthsRemote := 2, yearsExperience := 0, hasDegree := false
        meetsIncome := false } =
        .notApplicable
          "Cuba sets up no visa or permit for people who work remotely for employers or clients \
            abroad."
          [m33, m34, m72, r70, r96, r195] := by
  and_intros <;> rfl

/-- Nothing in the answer waits for a text or is left to a person, and it is not a determined
answer with terms: there is no permit whose terms could be given. -/
theorem nothing_is_left_open :
    (cell.standard december2026).1 = "no-remote-work-permit" ∧
    blockersOf (cell.standard december2026).2 = [] ∧
    (cell.standard december2026).2.isDetermined = false := by
  and_intros <;> rfl

/-- The last version has no end: the answer is the same on a later day. -/
theorem the_rule_has_no_last_day :
    (cell.standard { year := 2028, month := 1, day := 1 }).1 = "no-remote-work-permit" ∧
    (cell.standard { year := 2028, month := 1, day := 1 }).2 =
      (cell.standard december2026).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.MobilityDigitalNomadVisa
