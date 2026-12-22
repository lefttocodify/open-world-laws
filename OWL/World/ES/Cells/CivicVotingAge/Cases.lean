import OWL.World.ES.Cells.CivicVotingAge.Encoding

/-!
# Spain's voting age: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- No election chooses the head of state: the King is a hereditary monarch. -/
theorem no_election_of_the_head_of_state :
    ((cell.standard day2026).2.map (·.headOfState)).value? =
      some (.notApplicable "The head of state is the King, a hereditary monarch."
        [a1, a56, a57]) := by
  and_intros <;> rfl

/-- A Spaniard votes for the Congress from eighteen: the electoral law gives the vote to those who
are of age, and article 12 of the Constitution sets the age. -/
theorem congress_from_eighteen :
    ((cell.standard day2026).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [l1y1987, l2, a12]) := by
  and_intros <;> rfl

/-- The same age for the Senate, whose senators of each province article 69.2 has the voters
elect. -/
theorem senate_from_eighteen :
    ((cell.standard day2026).2.map (·.upperChamber)).value? =
      some (.determined { years := 18 } [l1y1987, l2, a12, a69]) := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open_today :
    blockersOf (cell.standard day2026).2 = [] ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- From 15 March 1991 the lists of voters hold only those who are of age on the date of the
vote. -/
theorem reckoned_on_the_day_from_1991 :
    (cell.standard { year := 1991, month := 3, day := 15 }).1 = "general-election" ∧
    ((cell.standard { year := 1991, month := 3, day := 15 }).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [l85y1991]) := by
  and_intros <;> rfl

/-- The day before, a voter whom the register holds as a minor votes if they have turned eighteen
on the date of the vote, as article 85.2 said in 1985. -/
theorem reckoned_on_the_day_until_1991 :
    ((cell.standard { year := 1991, month := 3, day := 14 }).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [l85]) := by
  and_intros <;> rfl

/-- On the electoral law's first day, the age for the Congress rests on the law and article 12,
and the day of the vote is the day by which it is reached. -/
theorem first_day_of_the_electoral_law :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "general-election" ∧
    ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [l1, l2, a12]) ∧
    ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.reckoned)).value? =
      some (.determined .onTheDay [l85]) := by
  and_intros <;> rfl

/-- On the Constitution's first day, eighteen for both chambers: the eighth transitional provision
leaves the age for the vote to the Constitution, article 12 is the only age it sets, and the
repealing provision removes an earlier rule that says otherwise. -/
theorem eighteen_from_the_constitution :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "general-election" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [t8, a12, repeal]) ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.upperChamber)).value? =
      some (.determined { years := 18 } [t8, a12, repeal, a69]) := by
  and_intros <;> rfl

/-- Until the electoral law, by which day the age had to be reached is a gap: the decree of 1977
names no day and sends the census to rules that are not in the mirror. It is the answer's only
blocker. -/
theorem reckoning_open_before_the_electoral_law :
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map (·.reckoned)).value? =
      some (.undetermined [census]) ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 20 }).2 = [census] := by
  and_intros <;> rfl

/-- The whole answer on the Constitution's first day: no election of the head of state, eighteen
for both chambers on the Constitution's provisions, and the day of reckoning a gap for the rules on
the census. The answer cites article 2 of the decree of 1977, which gives the vote to the
Spaniards of age who are in the census, and its fourth transitional provision, which keeps the
rules on the census. -/
theorem whole_answer_under_the_decree :
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .determined
        { headOfState :=
            .notApplicable "The head of state is the King, a hereditary monarch." [a1, a56, a57]
          lowerChamber := .determined { years := 18 } [t8, a12, repeal]
          upperChamber := .determined { years := 18 } [t8, a12, repeal, a69]
          reckoned := .undetermined [census] }
        [a1, a56, a57, t8, a12, repeal, a69, d2, dt4] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicVotingAge
