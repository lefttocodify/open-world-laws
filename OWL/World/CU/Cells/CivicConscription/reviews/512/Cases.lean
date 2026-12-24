import OWL.World.CU.Cells.CivicConscription.Encoding

/-!
# Cuba's conscription: the cases of review 512

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- Ley 75 is in force from 24 February 1995, the day it names. -/
theorem r512_day_before_coverage :
    (cell.standard { year := 1995, month := 2, day := 23 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 75, articles 67 and 71: the duty is put on men, and women may join by their own wish. -/
theorem r512_women_first_day :
    (cell.standard { year := 1995, month := 2, day := 24 }).2.value?.map
      (·.women.value?) = some (some .voluntary) := by
  and_intros <;> rfl

/-- Decreto-Ley 224, article 2: the duty is put on male citizens. -/
theorem r512_women_2002 :
    (cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (·.women.value?) = some (some .voluntary) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r512_women_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.women.value?) = some (some .voluntary) := by
  and_intros <;> rfl

/-- Ley 75, article 67: men must serve. -/
theorem r512_men_first_day_not_voluntary :
    ¬ ((cell.standard { year := 1995, month := 2, day := 24 }).2.value?.map
      (·.men.value?) = some (some .voluntary)) := by
  decide +kernel

/-- No text read suspends the call-up. -/
theorem r512_men_2026_not_suspended :
    ¬ ((cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.men.value?) = some (some .suspended)) := by
  decide +kernel

/-- Two years, from eighteen, the unfit excused: Ley 75, articles 65 and 67, and Decreto-Ley 224,
article 3. -/
theorem r512_men_2002_nothing_open :
    (cell.standard { year := 2002, month := 6, day := 1 }).2.value?.map
      (fun a => blockersOf a.men) = some [] := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r512_men_2026_nothing_open :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => blockersOf a.men) = some [] := by
  and_intros <;> rfl

/-- From 25 October 2001 the duty of men does not change. -/
theorem r512_men_unchanged_since_2001 :
    ((cell.standard { year := 2001, month := 10, day := 25 }).2.value?.bind
      (fun a => (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun b => Same.same a.men b.men))) = some true := by
  and_intros <;> rfl

/-- Decreto-Ley 224, article 3, takes those called only from eighteen, which Ley 75 alone did not
say. -/
theorem r512_decree_changes_call_up :
    ¬ (((cell.standard { year := 2001, month := 10, day := 24 }).2.value?.bind
      (fun a => (cell.standard { year := 2001, month := 10, day := 25 }).2.value?.map
        (fun b => Same.same a.men b.men))) = some true) := by
  decide +kernel

/-- Ley 75, article 67: those of the Youth Labour Army serve two months more. -/
theorem r512_youth_army_differs :
    ¬ (((cell.fire { year := 2026, month := 12, day := 24 }
      { route := .youthArmy, deferred := false }).2.value?.bind
      (fun a => (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun b => Same.same a.men b.men))) = some true) := by
  decide +kernel

/-- The same on the first day. -/
theorem r512_youth_army_differs_first_day :
    ¬ (((cell.fire { year := 1995, month := 2, day := 24 }
      { route := .youthArmy, deferred := false }).2.value?.bind
      (fun a => (cell.standard { year := 1995, month := 2, day := 24 }).2.value?.map
        (fun b => Same.same a.men b.men))) = some true) := by
  decide +kernel

/-- Ley 75, article 11 g): a call-up in an exceptional situation lasts as long as is needed, not two
years. -/
theorem r512_exceptional_differs :
    ¬ (((cell.fire { year := 2026, month := 12, day := 24 }
      { route := .exceptional, deferred := false }).2.value?.bind
      (fun a => (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun b => Same.same a.men b.men))) = some true) := by
  decide +kernel

/-- The fact of the Youth Labour Army puts no duty on women. -/
theorem r512_youth_army_women :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { route := .youthArmy, deferred := false }).2.value?.map
      (·.women.value?) = some (some .voluntary) := by
  and_intros <;> rfl

/-- Decreto-Ley 224, articles 45 and 46: one who leaves a course or breaks a contract serves the two
years. -/
theorem r512_left_career_not_voluntary :
    ¬ ((cell.fire { year := 2026, month := 12, day := 24 }
      { route := .leftCareer, deferred := false }).2.value?.map
      (·.men.value?) = some (some .voluntary)) := by
  decide +kernel

/-- Decreto-Ley 224, article 21: a deferral puts off the call-up and excuses no one. -/
theorem r512_deferred_not_voluntary :
    ¬ ((cell.fire { year := 2026, month := 12, day := 24 }
      { route := .ordinary, deferred := true }).2.value?.map
      (·.men.value?) = some (some .voluntary)) := by
  decide +kernel

end OWL.World.CU.Cells.CivicConscription
