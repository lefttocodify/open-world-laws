import OWL.World.CU.Cells.CivicCompulsoryVoting.Encoding

/-!
# Cuba's compulsory voting: the cases of review 413

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- On 10 April 2019, the first day of the Constitution, voting is voluntary. -/
theorem r413_voluntary_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 12 July 2019, the eve of the electoral law, voting is voluntary. -/
theorem r413_voluntary_before_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 13 July 2019, the first day of the electoral law, voting is still voluntary. -/
theorem r413_voluntary_from_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 29 November 2022, when the Penal Code came into force, not voting is still no offence. -/
theorem r413_voluntary_from_the_penal_code :
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 18 July 2025, the day of the constitutional reform, which rewords article 127 alone. -/
theorem r413_voluntary_after_the_reform :
    (cell.standard { year := 2025, month := 7, day := 18 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 24 December 2026, on the texts the mirror holds, voting is voluntary. -/
theorem r413_voluntary_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (·.duty) =
      some .voluntary := by
  and_intros <;> rfl

/-- On 10 April 2019 the answer leaves no blocker, since the Constitution says it outright. -/
theorem r413_nothing_is_left_open_at_first :
    isPartial (cell.standard { year := 2019, month := 4, day := 10 }).2 = false := by
  and_intros <;> rfl

/-- On 24 December 2026 the answer leaves no blocker. -/
theorem r413_nothing_is_left_open_at_the_reading :
    isPartial (cell.standard { year := 2026, month := 12, day := 24 }).2 = false := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the days the cell covers: the
mirror holds no earlier text on the vote. -/
theorem r413_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCompulsoryVoting
