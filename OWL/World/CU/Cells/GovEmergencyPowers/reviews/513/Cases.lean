import OWL.World.CU.Cells.GovEmergencyPowers.Encoding

/-!
# Cuba's emergency powers: the cases of review 513

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- Ley 75 is in force from 24 February 1995, the day it names. -/
theorem r513_day_before_coverage :
    (cell.standard { year := 1995, month := 2, day := 23 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, article 128 k), and Ley 136, article 61: the President of the Republic declares
it and gives account. -/
theorem r513_declare_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- Ley 75, article 21: the resolution states the term; no text sets a length. -/
theorem r513_lasts_2002 :
    (cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (fun a => (a.lasts.isDetermined, a.lasts.stops)) = some (false, []) := by
  and_intros <;> rfl

/-- The same in December 2026: Ley 136, article 61.3, has the term stated and sets none. -/
theorem r513_lasts_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => (a.lasts.isDetermined, a.lasts.stops)) = some (false, []) := by
  and_intros <;> rfl

/-- No text says that the President of the Republic extends it: Ley 75, article 23, names the
President of the Council of State, an office that the Constitution, article 121, gives to the
Assembly's President, and Ley 136, article 61.4, sends the extension to the special law. -/
theorem r513_renew_2026_not_taken_as_said :
    ¬ ((cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.renew.value?) = some (some [.decision .headOfState])) := by
  decide +kernel

/-- Ley 75, article 23: extensions have no limit. -/
theorem r513_longest_2002 :
    (cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (·.longest.value?) = some (some none) := by
  and_intros <;> rfl

/-- Ley 75, article 10, names rights whose exercise may be regulated differently. -/
theorem r513_rights_2002_spoken_to :
    ¬ ((cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (fun a => (a.rights.isDetermined, a.rights.stops)) = some (false, [])) := by
  decide +kernel

/-- Ley 75, article 10 a): the right to work is one of them, beside the other six. -/
theorem r513_rights_include_work :
    ¬ ((cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (fun a => Same.same a.rights.value?
        (some (.only [.expression, .assembly, .association, .home, .privacy, .liberty]))) =
        some true) := by
  decide +kernel

/-- Ley 75, article 18: the Council of State decrees the general mobilisation. -/
theorem r513_mobilisation_declare_2002_determined :
    (cell.fire { year := 2002, month := 6, day := 1 }
      { situation := .mobilisation, child := false, foreigner := false }).2.value?.map
      (·.declare.isDetermined) = some true := by
  and_intros <;> rfl

/-- It is the Council of State that decrees it, not its President alone. -/
theorem r513_mobilisation_declare_2002_not_one_person :
    ¬ ((cell.fire { year := 2002, month := 6, day := 1 }
      { situation := .mobilisation, child := false, foreigner := false }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState])) := by
  decide +kernel

/-- Constitution, article 128 k): the President of the Republic decrees it. -/
theorem r513_mobilisation_declare_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .mobilisation, child := false, foreigner := false }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- No text read extends a general mobilisation. -/
theorem r513_mobilisation_renew_2026_open :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .mobilisation, child := false, foreigner := false }).2.value?.map
      (·.renew.isDetermined) = some false := by
  and_intros <;> rfl

/-- Ley 75, article 10, covers every exceptional situation, the mobilisation among them. -/
theorem r513_mobilisation_rights :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .mobilisation, child := false, foreigner := false }).2.value?.map
      (fun a => (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun b => Same.same a.rights b.rights)) =
      some (some true) := by
  and_intros <;> rfl

/-- Constitution, articles 128 k) and 223: the President of the Republic declares it. -/
theorem r513_disaster_declare_first_day :
    (cell.fire { year := 2019, month := 4, day := 10 }
      { situation := .disaster, child := false, foreigner := false }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- Constitution, article 224, leaves the rights to the law, and Ley 75, article 10, speaks of the
exceptional situations only, of which article 222 names no disaster. -/
theorem r513_disaster_rights_2026_open :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .disaster, child := false, foreigner := false }).2.value?.map
      (·.rights.isDetermined) = some false := by
  and_intros <;> rfl

/-- Who declares it does not turn on the person's age. -/
theorem r513_child_declare_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .emergency, child := true, foreigner := false }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- Before Ley 178 no text read sets a child apart. -/
theorem r513_child_rights_2021 :
    (cell.fire { year := 2021, month := 6, day := 1 }
      { situation := .emergency, child := true, foreigner := false }).2.value?.map
      (fun a => (cell.standard { year := 2021, month := 6, day := 1 }).2.value?.map
        (fun b => Same.same a.rights b.rights)) =
      some (some true) := by
  and_intros <;> rfl

/-- Who declares it does not turn on the person's citizenship. -/
theorem r513_foreigner_declare_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { situation := .emergency, child := false, foreigner := true }).2.value?.map
      (·.declare.value?) = some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- Before Ley 173 no text read sets a foreigner apart. -/
theorem r513_foreigner_rights_2021 :
    (cell.fire { year := 2021, month := 6, day := 1 }
      { situation := .emergency, child := false, foreigner := true }).2.value?.map
      (fun a => (cell.standard { year := 2021, month := 6, day := 1 }).2.value?.map
        (fun b => Same.same a.rights b.rights)) =
      some (some true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovEmergencyPowers
