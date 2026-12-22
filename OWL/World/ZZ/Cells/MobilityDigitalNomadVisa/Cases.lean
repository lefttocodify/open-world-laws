import OWL.World.ZZ.Cells.MobilityDigitalNomadVisa.Encoding

/-!
# Zedland's remote work permit: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- A day in August 2026, after the permit was added. -/
def august2026 : Date := { year := 2026, month := 8, day := 1 }

/-- Wage Act 2025, section 3, as in force from 1 January 2026, the text Zedland's minimum-wage
cell cites for the rate. Written out here because a cell never imports another. -/
def nationalRate : Cite :=
  { source := "ZZ", provision := "wage-act/3", version := "2026-01-01", language := "en"
    quote := "The minimum wage is 12.50 per hour." }

/-- The minimum wage that Zedland's minimum-wage cell answers in 2026: 12.50 an hour. -/
def wage2026 : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer :=
  .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
    [nationalRate]

/-- An applicant with 12 months of remote work and the income, with the wage of 2026. -/
def applicant : Local :=
  { monthsRemote := 12, meetsIncome := true, minimumWage := wage2026 }

/-- An applicant with only 3 months of remote work. -/
def threeMonths : Local :=
  { monthsRemote := 3, meetsIncome := true, minimumWage := wage2026 }

/-- An applicant with 12 months of remote work whose income is below the minimum. -/
def lowIncome : Local :=
  { monthsRemote := 12, meetsIncome := false, minimumWage := wage2026 }

/-- An applicant with only 3 months of remote work, whose income is below the minimum too. -/
def neither : Local :=
  { monthsRemote := 3, meetsIncome := false, minimumWage := wage2026 }

/-- An applicant with exactly 6 months of remote work. -/
def sixMonths : Local :=
  { monthsRemote := 6, meetsIncome := true, minimumWage := wage2026 }

/-- Before 1 July 2026 Zedland had no remote work permit, as the list of permits shows. -/
theorem no_permit_before_july_2026 :
    cell.standard { year := 2026, month := 6, day := 30 } =
      ("no-remote-permit", .notApplicable "Zedland has no remote work permit." [r2]) := by
  and_intros <;> rfl

/-- With the minimum wage at 12.50 an hour, the minimum income is 4,000.00 a month, citing
section 9 and then the Wage Act. -/
theorem income_of_4000_a_month :
    ((cell.fire august2026 applicant).2.map (·.income)).value? =
      some
        (.determined { amount := { minor := 400000, currency := "ZZD" }, per := .month }
          [r9income, nationalRate]) := by
  and_intros <;> rfl

/-- On its own, with no minimum wage given, the cell shows the minimum wage as the missing fact,
and the Minister's judgment as the point left to a person. -/
theorem missing_wage_and_the_ministers_judgment :
    (cell.standard august2026).1 = "remote-worker" ∧
    ((cell.standard august2026).2.map (·.mayApply)).value? = some (.determined true [r9apply]) ∧
    gapsOf (cell.standard august2026).2 = [.fact "cell:ZZ:labor.minimum-wage"] ∧
    humanPoints (cell.standard august2026).2 =
      [.human r9grant "considers the applicant's experience sufficient"
        "The Minister judges whether the applicant's experience is sufficient for the work; the \
          Act sets no test of it."] := by
  and_intros <;> rfl

/-- An applicant with 3 months of remote work may not apply, so the grant does not arise. -/
theorem three_months_is_too_short :
    (cell.fire august2026 threeMonths).1 = "short-remote-work" ∧
    ((cell.fire august2026 threeMonths).2.map (·.mayApply)).value? =
      some (.determined false [r9apply]) ∧
    ((cell.fire august2026 threeMonths).2.map (·.granted)).value? =
      some (.notApplicable "The applicant may not apply." [r9apply]) := by
  and_intros <;> rfl

/-- An applicant who may apply, but whose income is below the minimum, does not get the permit,
whatever the Minister thinks of their experience. -/
theorem income_too_low_is_refused :
    (cell.fire august2026 lowIncome).1 = "income-too-low" ∧
    ((cell.fire august2026 lowIncome).2.map (·.granted)).value? =
      some (.determined false [r9income]) := by
  and_intros <;> rfl

/-- The two classes exclude one another: an applicant with 3 months of remote work and too low an
income may not apply, so the income is never weighed. -/
theorem three_months_and_too_low_an_income :
    cell.fire august2026 neither = cell.fire august2026 threeMonths := by
  and_intros <;> rfl

/-- Before the permit neither class had an answer of its own: there was nothing to apply for. -/
theorem classes_begin_with_the_permit :
    (cell.fire { year := 2026, month := 6, day := 30 } threeMonths).1 = "no-remote-permit" ∧
    (cell.fire { year := 2026, month := 6, day := 30 } lowIncome).1 = "no-remote-permit" ∧
    (cell.fire { year := 2026, month := 7, day := 1 } threeMonths).1 = "short-remote-work" ∧
    (cell.fire { year := 2026, month := 7, day := 1 } lowIncome).1 = "income-too-low" := by
  and_intros <;> rfl

/-- Six months is enough: section 9 says "at least". -/
theorem six_months_is_enough :
    (cell.fire august2026 sixMonths).1 = "remote-worker" := by
  and_intros <;> rfl

/-- The day before the Residence Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2018, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.MobilityDigitalNomadVisa
