import OWL.World.ES.Cells.CivicCandidacyIndependent.Encoding

/-!
# Spain's independent candidacy: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Under the decree of 1977 the voters of a district may put a candidate for the Congreso forward,
with no deposit, and the Provincial board proclaims the candidature; how many voters it takes is
left to a person. On the Constitution's first day. -/
theorem the_congreso_by_voters_of_the_district_from_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "independiente" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.lowerChamber)).value? =
      some
        (.determined
          (.independent (.undetermined [signatures]) (.noRule decreeSearches [d30c])
            (.determined [.formal .electionBody] [d30, d33, d33refuse, d5]))
          [c68, cdt8, d30c]) := by
  and_intros <;> rfl

/-- The Senado the same way on 20 June 1985, the last day of the decree. The number of voters is
the only point left open, once for each chamber. -/
theorem the_senado_by_voters_of_the_district_until_20_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 20 }).1 = "independiente" ∧
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map (·.upperChamber)).value? =
      some
        (.determined
          (.independent (.undetermined [signatures]) (.noRule decreeSearches [d30c])
            (.determined [.formal .electionBody] [d34rules, d33, d33refuse, d5]))
          [c69, cdt8, d34, d30c]) ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 20 }).2 =
      [signatures, signatures] := by
  and_intros <;> rfl

/-- In a district whose election a judgment annulled, no new candidature may stand under the
decree, for either chamber. -/
theorem no_new_candidature_after_an_annulled_election :
    (cell.fire { year := 1980, month := 3, day := 1 }
      { annulled := true, continuesParty := false, signedBefore := false }).1 =
      "eleccion-anulada" ∧
    blockersOf (cell.fire { year := 1980, month := 3, day := 1 }
      { annulled := true, continuesParty := false, signedBefore := false }).2 = [rerun, rerun] := by
  and_intros <;> rfl

/-- The electoral law of 1985 has no such rule for an election held again. -/
theorem an_annulled_election_has_the_general_answer_from_1985 :
    (cell.fire { year := 1985, month := 6, day := 21 }
      { annulled := true, continuesParty := false, signedBefore := false }).1 =
      "independiente" := by
  and_intros <;> rfl

/-- From 29 June 2002 a group of voters that continues a party declared illegal may put no one
forward; the day before, article 44 did not set it apart. -/
theorem a_group_that_continues_an_illegal_party_from_29_june_2002 :
    (cell.fire { year := 2002, month := 6, day := 28 }
      { annulled := false, continuesParty := true, signedBefore := false }).1 = "independiente" ∧
    (cell.fire { year := 2002, month := 6, day := 29 }
      { annulled := false, continuesParty := true, signedBefore := false }).1 = "partido-ilegal" ∧
    blockersOf (cell.fire { year := 2002, month := 6, day := 29 }
      { annulled := false, continuesParty := true, signedBefore := false }).2 =
      [barred2002, barred2002] ∧
    (cell.fire { year := 2011, month := 1, day := 30 }
      { annulled := false, continuesParty := true, signedBefore := false }).1 = "partido-ilegal" ∧
    blockersOf (cell.fire { year := 2011, month := 1, day := 30 }
      { annulled := false, continuesParty := true, signedBefore := false }).2 =
      [barred2011, barred2011] ∧
    blockersOf (cell.fire day2026
      { annulled := false, continuesParty := true, signedBefore := false }).2 =
      [barred2011, barred2011] := by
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

/-- From 2 November 2016 a group with signatures enough at the last general election needs no new
ones in an election called under article 99.5 of the Constitution; the day before it did. The
deposit and the board are those of any group. -/
theorem signatures_serve_again_from_2_november_2016 :
    (cell.fire { year := 2016, month := 11, day := 1 }
      { annulled := false, continuesParty := false, signedBefore := true }).1 =
      "independiente" ∧
    (cell.fire { year := 2016, month := 11, day := 2 }
      { annulled := false, continuesParty := false, signedBefore := true }).1 =
      "firmas-anteriores" ∧
    ((cell.fire { year := 2016, month := 11, day := 2 }
      { annulled := false, continuesParty := false, signedBefore := true }).2.map
        (·.lowerChamber)).value? =
      some
        (.determined
          (.independent (.undetermined [served]) (.noRule depositSearches [l169y2011])
            (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
          [c68, l44y2011, l44cy2011, l7, l7c]) := by
  and_intros <;> rfl

/-- A group that continues a party declared illegal is barred «En todo caso», so its earlier
signatures do not serve. -/
theorem the_bar_comes_before_the_earlier_signatures :
    (cell.fire day2026
      { annulled := false, continuesParty := true, signedBefore := true }).1 =
      "partido-ilegal" := by
  and_intros <;> rfl

/-- For any other group the 1 per cent stays on 28 June and 29 June 2002, with article 44 cited in
the wording of each day. -/
theorem the_congreso_by_1_per_cent_on_both_sides_of_29_june_2002 :
    ((cell.standard { year := 2002, month := 6, day := 28 }).2.map (·.lowerChamber)).value? =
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
          [c68, l44, l44c, l169y1985]) ∧
    ((cell.standard { year := 2002, month := 6, day := 29 }).2.map (·.lowerChamber)).value? =
      some
        (.determined
          (.independent
            (.determined
              [.members .electorate
                (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                          bound := .atLeast })]
              [l44y2002, l44cy2002, l169y1985, l46y1991])
            (.noRule depositSearches [l169y1985])
            (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
          [c68, l44y2002, l44cy2002, l169y1985]) := by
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
              [l44y2002, l44cy2002, l169y1985, l46y1991, l171])
            (.noRule depositSearches [l169y1985])
            (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
          [c69, l44y2002, l44cy2002, l169y1985, l171]) := by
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

/-- On both sides of 2 November 2016 the general answer is the same. -/
theorem the_general_answer_is_the_same_on_2_november_2016 :
    (cell.standard { year := 2016, month := 11, day := 2 }).2 =
      (cell.standard { year := 2016, month := 11, day := 1 }).2 := by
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
