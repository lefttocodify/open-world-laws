import OWL.World.CU.Cells.CivicCandidacyIndependent.Encoding

/-!
# Cuba's independent candidacy: the cases of review 483

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- Article 103 of the Constitution: the Assembly is the only body with legislative power. -/
def r483_art103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10",
    language := "es",
    quote := "es el único órgano con potestad constituyente y legislativa en la República." }

/-- On 2 November 1992, under the Ley 72. The standing for the Assembly is settled. -/
theorem r483_first_day_is_settled :
    (cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
      (·.lowerChamber.isDetermined) = some true := by
  and_intros <;> rfl

/-- On 2 November 1992, under the Ley 72. A party is not needed. -/
theorem r483_first_day_needs_no_party :
    ¬ ((cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- On 10 April 2019. The standing for the Assembly is settled. -/
theorem r483_constitution_day_is_settled :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.lowerChamber.isDetermined) = some true := by
  and_intros <;> rfl

/-- On 10 April 2019. A party is not needed. -/
theorem r483_constitution_day_needs_no_party :
    ¬ ((cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- There is one Assembly. -/
theorem r483_no_upper_chamber_in_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.upperChamber
        (.notApplicable "not elected" [r483_art103])) = some true := by
  and_intros <;> rfl

/-- Article 126 of the Constitution has the Assembly elect the President. -/
theorem r483_head_of_state_not_voted_in_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.headOfState
        (.notApplicable "not elected" [r483_art103])) = some true := by
  and_intros <;> rfl

/-- On 13 July 2019, under the Ley 127. The standing for the Assembly is settled. -/
theorem r483_electoral_law_day_is_settled :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.lowerChamber.isDetermined) = some true := by
  and_intros <;> rfl

/-- On 13 July 2019, under the Ley 127. A party is not needed. -/
theorem r483_electoral_law_day_needs_no_party :
    ¬ ((cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- On 24 December 2026. The standing for the Assembly is settled. -/
theorem r483_reading_day_is_settled :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.lowerChamber.isDetermined) = some true := by
  and_intros <;> rfl

/-- On 24 December 2026. A party is not needed. -/
theorem r483_reading_day_needs_no_party :
    ¬ ((cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- There is one Assembly. -/
theorem r483_no_upper_chamber_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.upperChamber
        (.notApplicable "not elected" [r483_art103])) = some true := by
  and_intros <;> rfl

/-- The Assembly elects the President. -/
theorem r483_head_of_state_not_voted_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.headOfState
        (.notApplicable "not elected" [r483_art103])) = some true := by
  and_intros <;> rfl

/-- In 1995, a vacant seat filled by the assembly. A party is not needed. -/
theorem r483_college_under_the_1992_law_needs_no_party :
    ¬ ((cell.fire { year := 1995, month := 1, day := 1 }
      { college := true }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- In 2026, a vacant seat filled by delegates. A party is not needed. -/
theorem r483_college_at_the_reading_needs_no_party :
    ¬ ((cell.fire { year := 2026, month := 12, day := 24 }
      { college := true }).2.value?.map
      (·.lowerChamber.value?) = some (some .partyOnly)) := by
  decide +kernel

/-- On 24 December 2026 nothing in the standing for the Assembly waits for a text or a person. -/
theorem r483_nothing_open_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => blockersOf a.lowerChamber) = some [] := by
  and_intros <;> rfl

/-- The day before the Ley 72 came into force is outside what the cell covers. -/
theorem r483_day_before_the_1992_law_is_outside :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCandidacyIndependent
