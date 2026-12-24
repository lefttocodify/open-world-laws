import OWL.World.CU.Cells.CivicVotingAge.Encoding

/-!
# Cuba's voting age: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- A day in December 2026, after the first day of every Cuban text that the mirror holds. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The Constitution's first day. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before the electoral law of 2019. -/
def lastDayBefore : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of the electoral law of 2019. -/
def lawDay : Date := { year := 2019, month := 7, day := 13 }

/-- A Cuban votes for the deputies of the only chamber from sixteen. -/
theorem deputies_from_sixteen :
    (cell.standard december2026).1 = "sixteen-for-deputies" ∧
    ((cell.standard december2026).2.map (·.lowerChamber)).value? =
      some (.determined { years := 16 } [c205, c104, e6, e7]) := by
  and_intros <;> rfl

/-- The Assembly elects the President, so no voter elects the head of state directly. -/
theorem no_direct_election_of_the_head_of_state :
    ((cell.standard december2026).2.map (·.headOfState)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular elects the President of the \
        Republic, who is the head of state, from among its deputies." [c125, c126]) := by
  and_intros <;> rfl

/-- There is no upper chamber to elect. -/
theorem no_upper_chamber :
    ((cell.standard december2026).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) := by
  and_intros <;> rfl

/-- Under the electoral law of 2019 nothing in the answer is left open or to a person. -/
theorem nothing_left_open_in_2026 :
    blockersOf (cell.standard december2026).2 = [] ∧
    humanPoints (cell.standard december2026).2 = [] := by
  and_intros <;> rfl

/-- On the first day of the electoral law of 2019, the voter must have reached sixteen by the day
of the vote, and the age for the deputies rests on the law too. -/
theorem first_day_of_the_electoral_law :
    (cell.standard lawDay).1 = "sixteen-for-deputies" ∧
    ((cell.standard lawDay).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [e7, e78, e103, e104, e104list]) ∧
    ((cell.standard lawDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 16 } [c205, c104, e6, e7]) := by
  and_intros <;> rfl

/-- The day before, the age is sixteen by the Constitution and the electoral law of 1992, and the
voter must have reached it by the day of the vote too. -/
theorem day_before_the_electoral_law :
    (cell.standard lastDayBefore).1 = "sixteen-for-deputies" ∧
    ((cell.standard lastDayBefore).2.map (·.lowerChamber)).value? =
      some (.determined { years := 16 } [c205, c104, l5, l6]) ∧
    ((cell.standard lastDayBefore).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [l6, d10, d16, d18]) := by
  and_intros <;> rfl

/-- The Constitution's first day is inside the cell: sixteen for the deputies, reached by the day of
the vote, with nothing left open or to a person. -/
theorem first_day_of_the_constitution :
    (cell.standard firstDay).1 = "sixteen-for-deputies" ∧
    ((cell.standard firstDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 16 } [c205, c104, l5, l6]) ∧
    ((cell.standard firstDay).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [l6, d10, d16, d18]) ∧
    blockersOf (cell.standard firstDay).2 = [] ∧
    humanPoints (cell.standard firstDay).2 = [] := by
  and_intros <;> rfl

/-- No direct election of a head of state or of an upper chamber existed under the Constitution
before the electoral law of 2019 either. -/
theorem only_deputies_elected_on_the_first_day :
    ((cell.standard firstDay).2.map (·.headOfState)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular elects the President of the \
        Republic, who is the head of state, from among its deputies." [c125, c126]) ∧
    ((cell.standard firstDay).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicVotingAge
