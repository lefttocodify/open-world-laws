import OWL.World.CU.Cells.CivicVotingAge.Encoding

/-!
# Cuba's voting age: the cases of review 504

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- Article 126 of the Constitution: the Assembly elects the President. -/
def r504_art126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126", version := "2019-04-10",
    language := "es",
    quote := "El Presidente de la República es elegido por la Asamblea Nacional \
      del Poder Popular" }

/-- Article 104 of the Constitution: the voters elect the deputies of the one Assembly. -/
def r504_art104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10",
    language := "es",
    quote := "está integrada por diputados elegidos por el voto libre, igual, directo y secreto" }

/-- The cell covers from 10 April 2019. -/
theorem r504_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On 10 April 2019, under article 205 of the Constitution and articles 5 and 6 of Ley 72. The age
for the Assembly is sixteen. -/
theorem r504_constitution_day_age :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 10 April 2019, under article 205 of the Constitution and articles 5 and 6 of Ley 72. No day
is named, so it is the day of the vote. -/
theorem r504_constitution_day_reckoned :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- In June 2019, still under Ley 72. The age for the Assembly is sixteen. -/
theorem r504_ley72_june_age :
    (cell.standard { year := 2019, month := 6, day := 1 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- In June 2019, still under Ley 72. No day is named, so it is the day of the vote. -/
theorem r504_ley72_june_reckoned :
    (cell.standard { year := 2019, month := 6, day := 1 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- On 12 July 2019, the last day of Ley 72. The age for the Assembly is sixteen. -/
theorem r504_ley72_last_day_age :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 12 July 2019, the last day of Ley 72. No day is named, so it is the day of the vote. -/
theorem r504_ley72_last_day_reckoned :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- On 13 July 2019, under articles 6 and 7 of Ley 127. The age for the Assembly is sixteen. -/
theorem r504_ley127_day_age :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 13 July 2019, under articles 6 and 7 of Ley 127. No day is named, so it is the day of the
vote. -/
theorem r504_ley127_day_reckoned :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- On 24 December 2026. The age for the Assembly is sixteen. -/
theorem r504_december_2026_age :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 24 December 2026. No day is named, so it is the day of the vote. -/
theorem r504_december_2026_reckoned :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- The Assembly elects the President. -/
theorem r504_ley72_june_head_not_voted :
    (cell.standard { year := 2019, month := 6, day := 1 }).2.value?.map
      (fun a => Same.same a.headOfState
        (.notApplicable "not elected" [r504_art126])) = some true := by
  and_intros <;> rfl

/-- There is one Assembly. -/
theorem r504_ley72_june_upper_not_voted :
    (cell.standard { year := 2019, month := 6, day := 1 }).2.value?.map
      (fun a => Same.same a.upperChamber
        (.notApplicable "not elected" [r504_art104])) = some true := by
  and_intros <;> rfl

/-- The Assembly elects the President. -/
theorem r504_december_2026_head_not_voted :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.headOfState
        (.notApplicable "not elected" [r504_art126])) = some true := by
  and_intros <;> rfl

/-- There is one Assembly. -/
theorem r504_december_2026_upper_not_voted :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.upperChamber
        (.notApplicable "not elected" [r504_art104])) = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicVotingAge
