import OWL.World.ES.Cells.CivicCompulsoryVoting.Encoding

/-!
# Spain's compulsory voting: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Under the decree of 1977 voting is voluntary, on the Constitution's first day and on 20 June
1985: the vote is a right, and no text makes a duty of it. -/
theorem voting_is_voluntary_under_the_decree_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "sufragio" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .determined { duty := .voluntary } [d2, d86, df3, c23, c68, cdt8] ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).1 = "sufragio" ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2 =
      .determined { duty := .voluntary } [d2, d86, df3, c23, c68, cdt8] := by
  and_intros <;> rfl

/-- On the electoral law's first day no one may be forced to vote: voting is voluntary, citing
article 5 first. -/
theorem voting_is_voluntary_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "sufragio" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2 =
      .determined { duty := .voluntary } [l5, l2, c23, c68] := by
  and_intros <;> rfl

/-- From 13 November 2015 the Workers' Statute gives time off to vote, which binds the employer
and not the voter: voting stays voluntary. -/
theorem time_off_to_vote_leaves_it_voluntary_from_13_november_2015 :
    (cell.standard { year := 2015, month := 11, day := 13 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On a day in 2026 voting is voluntary, and nothing stands in the way of the answer. -/
theorem voting_is_voluntary_in_2026 :
    (cell.standard day2026).1 = "sufragio" ∧
    (cell.standard day2026).2.value?.map (·.duty) = some .voluntary ∧
    (cell.standard day2026).2.stops = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCompulsoryVoting
