import OWL.World.CU.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Cuba's head-of-state term limit: the cases of review 589

Each case is a theorem that the kernel checks. All were written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read, but the last two, on broken service, which
replace two that were withdrawn and follow the reading of the cell.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- The length of one term the cell answers, where it answers one. -/
def r589_term : Date → Holding → Option Duration :=
  fun d h => (cell.fire d { holding := h, brokenService := false }).2.value?.bind
    (fun a => a.term.value?)

/-- The limit on terms the cell answers, where it answers one. -/
def r589_limit : Date → Holding → Bool → Option Limit :=
  fun d h b => (cell.fire d { holding := h, brokenService := b }).2.value?.bind
    (fun a => a.limit.value?)

/-- Five years, the period of article 126. -/
def r589_five : Duration := { count := 5, unit := .year }

/-- The Constitution's first day. -/
def r589_first : Date := { year := 2019, month := 4, day := 10 }

/-- The first day of Ley 127. -/
def r589_newlaw : Date := { year := 2019, month := 7, day := 13 }

/-- A day within the mandate that the first election filled. -/
def r589_firstterm : Date := { year := 2020, month := 6, day := 1 }

/-- The first day of Ley 136. -/
def r589_law136 : Date := { year := 2020, month := 12, day := 24 }

/-- The first day of article 127 as reformed. -/
def r589_reform : Date := { year := 2025, month := 7, day := 18 }

/-- The day of this reading. -/
def r589_today : Date := { year := 2026, month := 12, day := 24 }

/-- Article 126 has the President of the Republic, the head of state, elected for five years. -/
theorem r589_term_first_case : r589_term r589_first .elected = some r589_five := by
  and_intros <;> rfl

/-- Ley 127 leaves the five years as they are. -/
theorem r589_term_newlaw_case : r589_term r589_newlaw .elected = some r589_five := by
  and_intros <;> rfl

/-- The reform of article 127 changes an age requirement and not the term. -/
theorem r589_term_reform_case : r589_term r589_reform .elected = some r589_five := by
  and_intros <;> rfl

/-- No text at the pin changes the term. -/
theorem r589_term_today_case : r589_term r589_today .elected = some r589_five := by
  and_intros <;> rfl

/-- Article 126 bars a President from the office after two consecutive periods, so the number of
periods is limited. -/
theorem r589_limit_first_case :
    (r589_limit r589_first .elected false == some .unlimited) = false := by
  and_intros <;> rfl

/-- Ley 127, article 11 g), asks besides that a candidate for President has not held the office
for two periods, whether or not they followed one another. -/
theorem r589_limit_newlaw_case : r589_limit r589_newlaw .elected false = some (.total 2) := by
  and_intros <;> rfl

/-- Ley 136, article 11, repeats article 126 of the Constitution and leaves the requirement of
Ley 127 in force. -/
theorem r589_limit_law136_case : r589_limit r589_law136 .elected false = some (.total 2) := by
  and_intros <;> rfl

/-- The same today. -/
theorem r589_limit_today_case : r589_limit r589_today .elected false = some (.total 2) := by
  and_intros <;> rfl

/-- The third transitional provision of Ley 127 has the first President elected for what remains
of the mandate then running, and not for five years. -/
theorem r589_first_election_term_case :
    (r589_term r589_firstterm .firstElection == some r589_five) = false := by
  and_intros <;> rfl

/-- The President elected in the first election is subject to a limit on periods like any other. -/
theorem r589_first_election_limit_case :
    (r589_limit r589_firstterm .firstElection false == some .unlimited) = false := by
  and_intros <;> rfl

/-- Article 131 has the President of the Assembly hold the office in the interim until the
election is held, which is no period of five years. -/
theorem r589_interim_first_case : (r589_term r589_first .interim == some r589_five) = false := by
  and_intros <;> rfl

/-- Ley 136, article 14, keeps the interim to no more than one hundred and eighty days. -/
theorem r589_interim_law136_case : (r589_term r589_law136 .interim == some r589_five) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r589_interim_today_case : (r589_term r589_today .interim == some r589_five) = false := by
  and_intros <;> rfl

/-- Article 132 keeps a President in office until a successor is elected, which gives no further
period and lifts no limit. -/
theorem r589_kept_limit_today_case : r589_limit r589_today .keptOn false = some (.total 2) := by
  and_intros <;> rfl

/-- A President elected under article 131 holds the office that article 126 and article 11 of
Ley 136 limit. -/
theorem r589_replacement_limit_case :
    (r589_limit r589_today .replacement false == some .unlimited) = false := by
  and_intros <;> rfl

/-- Whether the limit for a person whose service was broken is left to a person. -/
def r589_open : Date → Option Bool :=
  fun d => (cell.fire d { holding := .elected, brokenService := true }).2.value?.map
    (fun a => a.limit.stops.any (fun b => b.isHuman))

/-- The term the cell answers for a person whose service was broken. -/
def r589_again : Date → Option Duration :=
  fun d => (cell.fire d { holding := .elected, brokenService := true }).2.value?.bind
    (fun a => a.term.value?)

/-- Written after the reading. Article 126 can be read to allow a second period only where it
follows the first, so the limit after a break is left to a person. -/
theorem r589_broken_open_case : r589_open r589_today = some true := by
  and_intros <;> rfl

/-- Written after the reading. A break changes nothing in the length of a period. -/
theorem r589_broken_term_case : r589_again r589_today = some r589_five := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateTermLimit
