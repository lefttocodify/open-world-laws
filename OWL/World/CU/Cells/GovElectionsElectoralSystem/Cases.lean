import OWL.World.CU.Cells.GovElectionsElectoralSystem.Encoding

/-!
# Cuba's electoral system: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- The first day of Ley 72/1992, and of the cell. -/
def first : Date := { year := 1992, month := 11, day := 2 }

/-- The last day before the Constitution of 2019. -/
def before2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def constitution : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 72/1992. -/
def eve : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127/2019. -/
def law : Date := { year := 2019, month := 7, day := 13 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Under Ley 72/1992 the law gives a formula that the topic cannot write, on the first and the last
day of the version. -/
theorem majority_under_ley_72 :
    (cell.standard first).1 = "asamblea-nacional" ∧
    (cell.standard first).2 =
      .determined { parts := .undetermined [majority1992] } [e14, e92, e124, e125] ∧
    (cell.standard before2019).1 = "asamblea-nacional" ∧
    (cell.standard before2019).2 =
      .determined { parts := .undetermined [majority1992] } [e14, e92, e124, e125] := by
  and_intros <;> rfl

/-- From 10 April 2019 the Constitution asks for the same majority, beside Ley 72/1992. -/
theorem majority_under_the_constitution_and_ley_72 :
    (cell.standard constitution).1 = "asamblea-nacional" ∧
    (cell.standard constitution).2 =
      .determined { parts := .undetermined [majority1992] }
        [c210, c210vacant, e14, e92, e124, e125] ∧
    (cell.standard eve).1 = "asamblea-nacional" ∧
    (cell.standard eve).2 =
      .determined { parts := .undetermined [majority1992] }
        [c210, c210vacant, e14, e92, e124, e125] := by
  and_intros <;> rfl

/-- From 13 July 2019 the formula is that of Ley 127/2019, and it still is in 2026. -/
theorem majority_under_ley_127 :
    (cell.standard law).1 = "asamblea-nacional" ∧
    (cell.standard law).2 =
      .determined { parts := .undetermined [majority2019] }
        [c210, c210vacant, l21, l21two, l192, l208, l211] ∧
    (cell.standard day2026).1 = "asamblea-nacional" ∧
    (cell.standard day2026).2 =
      .determined { parts := .undetermined [majority2019] }
        [c210, c210vacant, l21, l21two, l192, l208, l211] := by
  and_intros <;> rfl

/-- The formula is an answer that the law gives and the cell cannot write, so no gap and no missing
fact stands in its way. -/
theorem no_gap_in_the_formula :
    isPartial (cell.standard first).2 = false ∧
    isPartial (cell.standard constitution).2 = false ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- What follows for a seat left unfilled is for the Consejo de Estado to choose, in each
version. -/
theorem vacant_seat_waits_for_the_consejo :
    (cell.fire first { filling := .undecided }).1 = "vacant-seat" ∧
    (cell.fire before2019 { filling := .undecided }).2 =
      .determined { parts := .undetermined [choice1992] } [e125] ∧
    (cell.fire constitution { filling := .undecided }).1 = "vacant-seat" ∧
    (cell.fire eve { filling := .undecided }).2 =
      .determined { parts := .undetermined [choice1992] } [c210vacant, e125] ∧
    (cell.fire law { filling := .undecided }).1 = "vacant-seat" ∧
    (cell.fire day2026 { filling := .undecided }).2 =
      .determined { parts := .undetermined [choice2019] } [c210vacant, l211] := by
  and_intros <;> rfl

/-- Where the municipal delegates fill a seat left unfilled, the majority is left to a person in
each version. -/
theorem college_after_the_vote :
    (cell.fire first { filling := .collegeAfterVote }).1 = "college-after-vote" ∧
    (cell.fire before2019 { filling := .collegeAfterVote }).2 =
      .determined { parts := .undetermined [college1992] } [e125, e125college, e124] ∧
    (cell.fire constitution { filling := .collegeAfterVote }).1 = "college-after-vote" ∧
    (cell.fire eve { filling := .collegeAfterVote }).2 =
      .determined { parts := .undetermined [college1992] }
        [c210, c210vacant, e125, e125college, e124] ∧
    (cell.fire law { filling := .collegeAfterVote }).1 = "college-after-vote" ∧
    (cell.fire day2026 { filling := .collegeAfterVote }).2 =
      .determined { parts := .undetermined [college2019] }
        [c210, c210vacant, l211, l211college, l208] := by
  and_intros <;> rfl

/-- Where the municipal delegates fill a seat that fell vacant during the mandate, the majority is
left to a person under Ley 72/1992, and is given by Ley 127/2019 from its first day. -/
theorem college_in_the_mandate :
    (cell.fire first { filling := .collegeInMandate }).1 = "college-in-mandate" ∧
    (cell.fire before2019 { filling := .collegeInMandate }).2 =
      .determined { parts := .undetermined [mandate1992] } [e153, e154, e124] ∧
    (cell.fire constitution { filling := .collegeInMandate }).1 = "college-in-mandate" ∧
    (cell.fire eve { filling := .collegeInMandate }).2 =
      .determined { parts := .undetermined [mandate1992] }
        [c210, c210vacant, e153, e154, e124] ∧
    (cell.fire law { filling := .collegeInMandate }).1 = "college-in-mandate" ∧
    (cell.fire law { filling := .collegeInMandate }).2 =
      .determined { parts := .undetermined [mandate2019] } [c210vacant, l232, l235] := by
  and_intros <;> rfl

/-- The day before Ley 72/1992 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovElectionsElectoralSystem
