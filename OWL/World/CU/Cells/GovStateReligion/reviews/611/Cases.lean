import OWL.World.CU.Cells.GovStateReligion.Encoding

/-!
# Cuba's state religion: the cases of review 611

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

def r611_eve : Date := { year := 2019, month := 4, day := 9 }

def r611_first : Date := { year := 2019, month := 4, day := 10 }

def r611_electoral : Date := { year := 2019, month := 7, day := 13 }

def r611_courts : Date := { year := 2022, month := 1, day := 1 }

def r611_families : Date := { year := 2022, month := 9, day := 27 }

def r611_labour : Date := { year := 2026, month := 9, day := 25 }

def r611_today : Date := { year := 2026, month := 12, day := 25 }

def r611_at : Date → Option Answer :=
  fun d => (cell.standard d).2.value?

/-- The official religion on a day, where the cell settles it. -/
def r611_religion : Date → Option (Option String) :=
  fun d => (r611_at d).bind (·.religion.value?)

/-- Whether no office is listed as requiring a belief, however the tests are answered. -/
def r611_noneListed : Date → Option Bool :=
  fun d => (r611_at d).map fun a => a.tests.value?.all fun l => !l.any fun _ => true

/-- Before the Constitution of 2019 the cell covers nothing. -/
theorem r611_nothing_before_2019 :
    (cell.standard r611_eve).2.isDetermined = false := by
  and_intros <;> rfl

theorem r611_answer_on_the_first_day :
    (r611_at r611_first).map (fun _ => true) = some true := by
  and_intros <;> rfl

/-- «El Estado cubano es laico» (Constitution, article 15). -/
theorem r611_no_religion_2019 :
    r611_religion r611_first = some none ∧
    r611_religion r611_electoral = some none := by
  and_intros <;> rfl

theorem r611_no_religion_2022 :
    r611_religion r611_courts = some none ∧
    r611_religion r611_families = some none := by
  and_intros <;> rfl

theorem r611_no_religion_today :
    r611_religion r611_labour = some none ∧
    r611_religion r611_today = some none := by
  and_intros <;> rfl

/-- No text held requires a belief for any office. -/
theorem r611_no_office_listed :
    r611_noneListed r611_first = some true ∧
    r611_noneListed r611_electoral = some true ∧
    r611_noneListed r611_courts = some true ∧
    r611_noneListed r611_today = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovStateReligion
