import OWL.World.ES.Cells.CivicCandidacyIndependent.Encoding

/-!
# Spain's independent candidacy: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the electoral law, elections follow the earlier electoral rules, which the mirror does
not hold: both chambers are a gap on the Constitution's first day and on 20 June 1985. -/
theorem the_earlier_rules_are_a_gap_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "independiente" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map
      (·.lowerChamber)).value? = some (.undetermined [decree1977]) ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map
      (·.upperChamber)).value? = some (.undetermined [decree1977]) ∧
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map
      (·.lowerChamber)).value? = some (.undetermined [decree1977]) := by
  and_intros <;> rfl

/-- The King is the head of state and the Crown is hereditary, so the voters elect no head of
state, in every version. -/
theorem no_one_stands_for_head_of_state :
    [((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.headOfState)).value?,
      ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.headOfState)).value?,
      ((cell.standard day2026).2.map (·.headOfState)).value?] =
    [some (.notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]),
      some (.notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]),
      some (.notApplicable "The head of state is the King, a hereditary monarch." [a56, a57])] := by
  and_intros <;> rfl

/-- On the electoral law's first day a group of voters puts a candidate for the Congreso forward
with the signatures of 1 per cent of the constituency's registered voters, with no deposit, and
the Provincial board proclaims a candidature that meets the requirements. -/
theorem the_congreso_by_1_per_cent_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "independiente" ∧
    ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.lowerChamber)).value? =
      some
        (.determined
          (.independent
            (.determined
              [.members .electorate
                (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                          bound := .atLeast })]
              [l44, l44c, l169y1985, l46])
            (.noRule depositSearches [l169y1985])
            (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
          [c68, l44, l44c, l169y1985]) := by
  and_intros <;> rfl

/-- The Senado the same way, its candidatures individual, on 29 January 2011, the last day of
article 169.3's first wording. -/
theorem the_senado_by_1_per_cent_until_29_january_2011 :
    (cell.standard { year := 2011, month := 1, day := 29 }).1 = "independiente" ∧
    ((cell.standard { year := 2011, month := 1, day := 29 }).2.map (·.upperChamber)).value? =
      some
        (.determined
          (.independent
            (.determined
              [.members .electorate
                (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                          bound := .atLeast })]
              [l44, l44c, l169y1985, l46, l171])
            (.noRule depositSearches [l169y1985])
            (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
          [c69, l44, l44c, l169y1985, l171]) := by
  and_intros <;> rfl

/-- From 30 January 2011 article 169.3 writes the same share as "1 %", and the cell cites each
provision in its wording of that day. -/
theorem the_congreso_by_1_per_cent_from_30_january_2011 :
    (cell.standard { year := 2011, month := 1, day := 30 }).1 = "independiente" ∧
    ((cell.standard { year := 2011, month := 1, day := 30 }).2.map (·.lowerChamber)).value? =
      some
        (.determined
          (.independent
            (.determined
              [.members .electorate
                (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                          bound := .atLeast })]
              [l44y2011, l44cy2011, l169y2011, l46y2003])
            (.noRule depositSearches [l169y2011])
            (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
          [c68, l44y2011, l44cy2011, l169y2011]) := by
  and_intros <;> rfl

/-- On a day in 2026 a person stands for the Senado without a party in the same way, and nothing
stands in the way of the answer. -/
theorem the_senado_by_1_per_cent_in_2026 :
    (cell.standard day2026).1 = "independiente" ∧
    ((cell.standard day2026).2.map (·.upperChamber)).value? =
      some
        (.determined
          (.independent
            (.determined
              [.members .electorate
                (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                          bound := .atLeast })]
              [l44y2011, l44cy2011, l169y2011, l46y2003, l171y2010])
            (.noRule depositSearches [l169y2011])
            (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
          [c69, l44y2011, l44cy2011, l169y2011, l171y2010]) ∧
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- A board bound to proclaim a candidature that meets the requirements is not one free to refuse
a candidate on its own judgment. -/
theorem the_board_checks_and_does_not_judge :
    Same.same (Vetting.formal .electionBody) (Vetting.judgment .electionBody) = false := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCandidacyIndependent
