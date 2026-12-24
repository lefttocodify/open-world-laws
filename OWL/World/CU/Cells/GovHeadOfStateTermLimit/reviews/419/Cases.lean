import OWL.World.CU.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Cuba's head-of-state term limit: the cases of review 419

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- Article 126: a period of five years. -/
def r419_five : Duration := { count := 5, unit := .year }

/-- The first day of the Constitution. -/
def r419_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 127/2019 starts. -/
def r419_electoral : Date := { year := 2019, month := 7, day := 13 }

/-- A day in October 2019, after the Electoral Law and before the law on the President. -/
def r419_autumn : Date := { year := 2019, month := 10, day := 10 }

/-- The day Ley 136/2020 starts. -/
def r419_presidentLaw : Date := { year := 2020, month := 12, day := 24 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r419_today : Date := { year := 2026, month := 12, day := 24 }

/-- A President elected in the first election. -/
def r419_firstElection : Local := { holding := .firstElection, brokenService := false }

/-- The President of the National Assembly, who holds the office in the interim. -/
def r419_interim : Local := { holding := .interim, brokenService := false }

/-- A President kept in office until a successor is elected. -/
def r419_keptOn : Local := { holding := .keptOn, brokenService := false }

/-- The day before the Constitution came into force is outside the cell. -/
theorem r419_day_before_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day, one period is five years. -/
theorem r419_first_day_term :
    (cell.standard r419_first).2.value?.map (fun a => a.term.value?) = some (some r419_five) := by
  and_intros <;> rfl

/-- From the Electoral Law, no one holds the office for more than two periods (article 11 g)). -/
theorem r419_electoral_law_limit :
    (cell.standard r419_electoral).2.value?.map (fun a => a.limit.value?) =
      some (some (.total 2)) := by
  and_intros <;> rfl

/-- On the same day, one period is still five years. -/
theorem r419_electoral_law_term :
    (cell.standard r419_electoral).2.value?.map (fun a => a.term.value?) =
      some (some r419_five) := by
  and_intros <;> rfl

/-- Under Ley 136/2020, five years and two periods. -/
theorem r419_president_law :
    (cell.standard r419_presidentLaw).2.value?.map (fun a => a.term.value?) =
        some (some r419_five) ∧
      (cell.standard r419_presidentLaw).2.value?.map (fun a => a.limit.value?) =
        some (some (.total 2)) := by
  and_intros <;> rfl

/-- The same on a later date. -/
theorem r419_today_standard :
    (cell.standard r419_today).2.value?.map (fun a => a.term.value?) = some (some r419_five) ∧
      (cell.standard r419_today).2.value?.map (fun a => a.limit.value?) =
        some (some (.total 2)) := by
  and_intros <;> rfl

/-- The first election was for what was left of the mandate, not for five years. -/
theorem r419_first_election_is_not_five_years :
    ((cell.fire r419_autumn r419_firstElection).1 == (cell.standard r419_autumn).1) = false ∧
      ((cell.fire r419_autumn r419_firstElection).2.value?.map (fun a => a.term.value?) ==
        some (some r419_five)) = false := by
  and_intros <;> rfl

/-- The interim holder of article 131 holds no period of five years, under the Constitution. -/
theorem r419_interim_is_not_five_years :
    ((cell.fire r419_electoral r419_interim).1 == (cell.standard r419_electoral).1) = false ∧
      ((cell.fire r419_electoral r419_interim).2.value?.map (fun a => a.term.value?) ==
        some (some r419_five)) = false := by
  and_intros <;> rfl

/-- Nor under Ley 136/2020, which lets the substitution last 180 days at most. -/
theorem r419_interim_today_is_not_five_years :
    ((cell.fire r419_today r419_interim).1 == (cell.standard r419_today).1) = false ∧
      ((cell.fire r419_today r419_interim).2.value?.map (fun a => a.term.value?) ==
        some (some r419_five)) = false := by
  and_intros <;> rfl

/-- A President kept in office past the five years may still serve no more than two periods. -/
theorem r419_kept_on_limit :
    (cell.fire r419_today r419_keptOn).2.value?.map (fun a => a.limit.value?) =
      some (some (.total 2)) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateTermLimit
