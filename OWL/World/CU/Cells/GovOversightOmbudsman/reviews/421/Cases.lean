import OWL.World.CU.Cells.GovOversightOmbudsman.Encoding

/-!
# Cuba's ombudsman: the cases of review 421

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Whether the whole answer is `noRule`, whatever searches it names. -/
def r421_noOffice : Outcome Answer → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.noRule ["the office"] [])

/-- The day before the Constitution came into force. -/
def r421_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day Ley 167/2023 starts, in the mirror. -/
def r421_complaints : Date := { year := 2025, month := 3, day := 13 }

/-- The day the reform of the Constitution starts, in the mirror. -/
def r421_reform : Date := { year := 2025, month := 7, day := 18 }

/-- The day Ley 178/2025 starts, in the mirror. -/
def r421_children : Date := { year := 2026, month := 1, day := 28 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r421_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with the Constitution. -/
theorem r421_before_the_constitution :
    (cell.standard r421_before).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 167/2023, article 9, gives complaints to units inside each body of the State, which are
not an office apart from the administration. -/
theorem r421_the_complaints_law : r421_noOffice (cell.standard r421_complaints).2 = true := by
  and_intros <;> rfl

/-- The reform of the Constitution sets up no such office. -/
theorem r421_the_reform_of_2025 : r421_noOffice (cell.standard r421_reform).2 = true := by
  and_intros <;> rfl

/-- The defenders of Ley 178/2025 act for children alone, a field the topic leaves out. -/
theorem r421_the_childrens_code : r421_noOffice (cell.standard r421_children).2 = true := by
  and_intros <;> rfl

/-- The same on a day after the last dated text the reader read. -/
theorem r421_a_day_in_2026 : r421_noOffice (cell.standard r421_today).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightOmbudsman
