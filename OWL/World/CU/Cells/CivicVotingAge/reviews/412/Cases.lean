import OWL.World.CU.Cells.CivicVotingAge.Encoding

/-!
# Cuba's voting age: the cases of review 412

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- Article 126 of the Constitution: the National Assembly elects the President of the Republic. -/
def r412_art126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126", version := "2019-04-10",
    language := "es",
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder Popular \
      de entre sus diputados" }

/-- Article 103 of the Constitution: the Assembly is the only body with legislative power. -/
def r412_art103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10",
    language := "es",
    quote := "es el único órgano con potestad constituyente y legislativa en la República." }

/-- On 10 April 2019, the day of the Constitution and before the electoral law of that year,
a citizen votes for the National Assembly from sixteen. -/
theorem r412_sixteen_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 12 July 2019, the eve of the electoral law, the age is sixteen. -/
theorem r412_sixteen_before_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 13 July 2019, the first day of the electoral law, the age is sixteen. -/
theorem r412_sixteen_from_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- On 24 December 2026, on the texts the mirror holds, the age is still sixteen. -/
theorem r412_sixteen_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 16 }) := by
  and_intros <;> rfl

/-- The head of state is elected by the Assembly, so no direct election of one exists. -/
theorem r412_no_direct_election_of_the_head_of_state :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.headOfState (.notApplicable "elected by the Assembly" [r412_art126])) =
      some true := by
  and_intros <;> rfl

/-- The same on the first day of the Constitution. -/
theorem r412_no_direct_election_of_the_head_of_state_at_first :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.headOfState (.notApplicable "elected by the Assembly" [r412_art126])) =
      some true := by
  and_intros <;> rfl

/-- The legislature is one Assembly, so no election of an upper chamber exists. -/
theorem r412_no_upper_chamber :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.upperChamber (.notApplicable "one chamber" [r412_art103])) =
      some true := by
  and_intros <;> rfl

/-- The texts name no day by which sixteen must be reached, so it is the day of the vote. -/
theorem r412_reckoned_on_the_day_of_the_vote :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.reckoned.value?) = some (some .onTheDay) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the days the cell covers: the
mirror holds no text that sets the age then. -/
theorem r412_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicVotingAge
