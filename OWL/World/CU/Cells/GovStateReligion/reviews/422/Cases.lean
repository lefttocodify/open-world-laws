import OWL.World.CU.Cells.GovStateReligion.Encoding

/-!
# Cuba's state religion: the cases of review 422

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- Whether the text settles that there is no official religion. -/
def r422_secular : Outcome Answer → Bool :=
  fun o => o.value?.map (fun a => a.religion.value?) == some (some none)

/-- The day before the Constitution came into force. -/
def r422_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r422_first : Date := { year := 2019, month := 4, day := 10 }

/-- The cell starts with the Constitution. -/
theorem r422_before_the_constitution :
    (cell.standard r422_before).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 15: the Cuban State is secular, and religious institutions are separate from it. -/
theorem r422_first_day_secular :
    r422_secular (cell.standard r422_first).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovStateReligion
