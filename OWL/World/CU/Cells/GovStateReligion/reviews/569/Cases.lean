import OWL.World.CU.Cells.GovStateReligion.Encoding

/-!
# Cuba's state religion: the cases of review 569

Each case is a theorem that the kernel checks. Those on the official religion
were written from the text before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were
read; those on the requirements of belief after.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- The official religion on a day, `some none` where the state has none. -/
def r569_religion : Date → Option (Option String) :=
  fun d => (cell.fire d {}).2.value?.bind (fun a => a.religion.value?)

/-- Whether a requirement of belief is left to a person on a day. -/
def r569_judged : Date → Option Bool :=
  fun d => (cell.fire d {}).2.value?.map (fun a => a.tests.stops.any (fun b => b.isHuman))

/-- Whether written law on the requirements of an office is said to be missing on a day. -/
def r569_missing : Date → Option Bool :=
  fun d => (cell.fire d {}).2.value?.map (fun a => a.tests.stops.any (fun b => b.isOpen))

/-- The Constitution's first day. -/
def r569_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day before Ley 127. -/
def r569_electoral_before : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127. -/
def r569_electoral_after : Date := { year := 2019, month := 7, day := 13 }

/-- The first day of Ley 140. -/
def r569_courts : Date := { year := 2022, month := 1, day := 1 }

/-- The first day of Ley 160. -/
def r569_prosecutor : Date := { year := 2023, month := 5, day := 10 }

/-- The first day of the Labour Code of 2026. -/
def r569_labour : Date := { year := 2026, month := 9, day := 25 }

/-- The day of this reading. -/
def r569_today : Date := { year := 2026, month := 12, day := 24 }

/-- Article 15 declares the Cuban State secular and separates religious institutions from it, so
there is no official religion. -/
theorem r569_first_religion_answer : r569_religion r569_first = some none := by
  and_intros <;> rfl

/-- No later text at the pin changes article 15. -/
theorem r569_today_religion_answer : r569_religion r569_today = some none := by
  and_intros <;> rfl

/-- After reading: article 42 forbids discrimination for religious belief and no article speaks
of a belief as a requirement for an office, so the point is a person's, and laws on some
offices are not held. -/
theorem r569_first_tests_open :
    r569_judged r569_first = some true ∧ r569_missing r569_first = some true := by
  and_intros <;> rfl

/-- After reading: the electoral law of 1992 requires no belief and forbids none, which leaves
the point where it was. -/
theorem r569_electoral_before_tests_open :
    r569_judged r569_electoral_before = some true ∧ r569_missing r569_electoral_before =
      some true := by
  and_intros <;> rfl

/-- After reading: Ley 127 leaves the point where it was. -/
theorem r569_electoral_after_tests_open :
    r569_judged r569_electoral_after = some true ∧ r569_missing r569_electoral_after =
      some true := by
  and_intros <;> rfl

/-- After reading: Ley 140 asks a judge for good morals, which names no belief, and forbids no
requirement of one. -/
theorem r569_courts_tests_open :
    r569_judged r569_courts = some true ∧ r569_missing r569_courts = some true := by
  and_intros <;> rfl

/-- After reading: the requirements of a prosecutor name no belief, and forbid none. -/
theorem r569_prosecutor_tests_open :
    r569_judged r569_prosecutor = some true ∧ r569_missing r569_prosecutor = some true := by
  and_intros <;> rfl

/-- After reading: the bar of the Labour Code of 2026 reaches designated and elected posts only
where their own law is not opposed, so it settles no office. -/
theorem r569_labour_tests_open :
    r569_judged r569_labour = some true ∧ r569_missing r569_labour = some true := by
  and_intros <;> rfl

/-- After reading: nothing later settles the point. -/
theorem r569_today_tests_open :
    r569_judged r569_today = some true ∧ r569_missing r569_today = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovStateReligion
