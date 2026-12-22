import OWL.World.ZZ.Cells.CivicVotingExclusions.Encoding

/-!
# Zedland's exclusion from voting: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The headline gives the vote to every citizen of 18. -/
theorem headline_is_universal :
    ((cell.standard day2026).2.map (·.headline)).value? =
      some (.determined .universal [s2]) := by
  and_intros <;> rfl

/-- Two kinds on the checklist are found, in checklist order: prisoners and citizens abroad. -/
theorem prisoners_and_citizens_abroad_found :
    ((cell.standard day2026).2.map (·.found)).value? = some [.prisoners, .abroad] := by
  and_intros <;> rfl

/-- Once section 3 is applied, those two groups are left out, each beyond a length the section
counts. -/
theorem two_groups_left_out :
    ((cell.standard day2026).2.map (·.effective)).value? =
      some (.determined excluded [s2, s3prison, s3abroad]) := by
  and_intros <;> rfl

/-- The groups left out are a set: listing them the other way round means the same. -/
theorem groups_in_any_order :
    Same.same excluded
      { groups :=
          [{ group := .abroad
             condition :=
               .determined (.beyond { count := 15, unit := .year } .moreThan) [s3abroad] },
            { group := .prisoners
              condition :=
                .determined (.beyond { count := 1, unit := .year } .moreThan) [s3prison] }] } =
      true := by
  and_intros <;> rfl

/-- Fifteen years abroad means the same as 180 months, but "more than" is not "at least". -/
theorem lengths_compare_by_value :
    Same.same (Condition.beyond { count := 15, unit := .year } .moreThan)
      (Condition.beyond { count := 180, unit := .month } .moreThan) = true ∧
    Same.same (Condition.beyond { count := 15, unit := .year } .moreThan)
      (Condition.beyond { count := 15, unit := .year } .atLeast) = false := by
  and_intros <;> rfl

/-- Citizens by naturalisation are accounted for by a search, and no one is left out for it. -/
theorem naturalised_citizens_searched :
    conditions .naturalised =
      .searched
        ["laws.zz.example, constitution and acts in force: naturalised, naturalisation"] := by
  and_intros <;> rfl

/-- The day before the Elections Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2005, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicVotingExclusions
