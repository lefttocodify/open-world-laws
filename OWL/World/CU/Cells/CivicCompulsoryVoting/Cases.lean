import OWL.World.CU.Cells.CivicCompulsoryVoting.Encoding

/-!
# Cuba's compulsory voting: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- A day in December 2026, after the first day of every Cuban text that the mirror holds. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard voter does not have to vote, and nothing stands in the way of the answer. -/
theorem voting_is_voluntary_in_2026 :
    (cell.standard december2026).1 = "voluntary-vote" ∧
    (cell.standard december2026).2.value? = some { duty := .voluntary } ∧
    (cell.standard december2026).2.stops = [] := by
  and_intros <;> rfl

/-- On the Constitution's first day voting is voluntary, citing article 205 first. -/
theorem voting_is_voluntary_from_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "voluntary-vote" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2 =
      .determined { duty := .voluntary } [a205, a204] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The electoral law of 2019, held from 13 July 2019, changes nothing: voting is voluntary on the
day before it, under the earlier electoral law, and on its first day. -/
theorem the_electoral_law_changes_nothing :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value? =
      some { duty := .voluntary } ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value? =
      some { duty := .voluntary } := by
  and_intros <;> rfl

/-- The Penal Code, held from 29 November 2022, punishes whoever induces others to abstain, and not
the voter who abstains: voting stays voluntary on both sides of that day. -/
theorem the_offence_of_inducing_abstention_leaves_the_vote_voluntary :
    (cell.standard { year := 2022, month := 11, day := 28 }).2.value? =
      some { duty := .voluntary } ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value? =
      some { duty := .voluntary } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCompulsoryVoting
