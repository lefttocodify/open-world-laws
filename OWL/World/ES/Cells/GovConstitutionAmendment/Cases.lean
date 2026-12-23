import OWL.World.ES.Cells.GovConstitutionAmendment.Encoding

/-!
# Spain's constitutional amendment: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A day in 1980, under the Constitution alone. -/
def day1980 : Date := { year := 1980, month := 6, day := 1 }

/-- A day in 1990, under the Congress's Standing Orders and before the Senate's. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A bill of the Government, passed on a joint committee's text, with no referendum. -/
def joint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A bill of the Government, passed as article 167.2 says, with no referendum. -/
def second : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A bill of the Government, passed by three fifths of each chamber, and a referendum asked
for. -/
def asked : Local :=
  { part := .ordinary, passage := .agreed, referendum := true, brought := .bill,
    emergency := false, budgetary := false }

/-- A bill of the Government, passed on a joint committee's text, and a referendum asked for. -/
def jointAsked : Local :=
  { part := .ordinary, passage := .committee, referendum := true, brought := .bill,
    emergency := false, budgetary := false }

/-- A bill of the Government, passed as article 167.2 says, and a referendum asked for. -/
def secondAsked : Local :=
  { part := .ordinary, passage := .override, referendum := true, brought := .bill,
    emergency := false, budgetary := false }

/-- A total revision. -/
def revision : Local :=
  { part := .revision, passage := .agreed, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- An amendment to the preliminary title, with a referendum asked for. -/
def preliminary : Local :=
  { part := .preliminary, passage := .committee, referendum := true, brought := .bill,
    emergency := false, budgetary := false }

/-- An amendment to the fundamental rights. -/
def fundamental : Local :=
  { part := .fundamental, passage := .override, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- An amendment to title II, with a referendum asked for. -/
def crownAsked : Local :=
  { part := .crown, passage := .agreed, referendum := true, brought := .bill, emergency := false,
    budgetary := false }

/-- An amendment to title II. -/
def crown : Local :=
  { part := .crown, passage := .agreed, referendum := false, brought := .bill, emergency := false,
    budgetary := false }

/-- A bill of the Government to be started in time of war or of a state of article 116. -/
def wartime : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .bill,
    emergency := true, budgetary := false }

/-- A total revision, by a proposal of Senators, to be started in time of war or of a state of
article 116, with a referendum asked for. -/
def wartimeRevision : Local :=
  { part := .revision, passage := .agreed, referendum := true, brought := .senate,
    emergency := true, budgetary := false }

/-- A proposal put to the Congress, passed by three fifths of each chamber, with no referendum. -/
def deputies : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress,
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, passed on a joint committee's text, with no referendum. -/
def deputiesJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .congress,
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, passed as article 167.2 says, with no referendum. -/
def deputiesSecond : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .congress,
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, and a referendum asked for. -/
def deputiesAsked : Local :=
  { part := .ordinary, passage := .agreed, referendum := true, brought := .congress,
    emergency := false, budgetary := false }

/-- A proposal put to the Congress that touches title II. -/
def deputiesCrown : Local :=
  { part := .crown, passage := .agreed, referendum := false, brought := .congress,
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed by three fifths of each chamber, with no referendum. -/
def senators : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate,
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed on a joint committee's text, with no referendum. -/
def senatorsJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .senate,
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed as article 167.2 says, with no referendum. -/
def senatorsSecond : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .senate,
    emergency := false, budgetary := false }

/-- A proposal put to the Congress that would raise the budget's credits, passed by three fifths
of each chamber, with no referendum. -/
def budget : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress,
    emergency := false, budgetary := true }

/-- A proposal put to the Congress that would raise the budget's credits, passed on a joint
committee's text, with no referendum. -/
def budgetJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .congress,
    emergency := false, budgetary := true }

/-- A proposal put to the Congress that would raise the budget's credits, passed as article 167.2
says, with no referendum. -/
def budgetSecond : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .congress,
    emergency := false, budgetary := true }

/-- A proposal of Senators that would lower the budget's revenue, passed by three fifths of each
chamber, with no referendum. -/
def senatorsBudget : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate,
    emergency := false, budgetary := true }

/-- A proposal of Senators that would lower the budget's revenue, passed on a joint committee's
text, with no referendum. -/
def senatorsBudgetJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .senate,
    emergency := false, budgetary := true }

/-- A proposal of Senators that would lower the budget's revenue, passed as article 167.2 says,
with no referendum. -/
def senatorsBudgetSecond : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .senate,
    emergency := false, budgetary := true }

/-- The standard amendment passes each chamber by three fifths of all its members, then fifteen
days pass, as the text counts them. -/
theorem three_fifths_of_each_chamber_then_fifteen_days :
    (cell.standard day2026).1 = "three-fifths" ∧
    (cell.standard day2026).2.value?.map (·.steps) =
      some
        [ .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- The joint committee presents a text, and it passes each chamber by three fifths. -/
theorem the_joint_committee_text :
    (cell.fire day2026 joint).1 = "committee" ∧
    (cell.fire day2026 joint).2.value?.map (·.steps) =
      some
        [ .initiative
            [.actor (.other "Comisión de composición paritaria de Diputados y Senadores")],
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- Under article 167.2, the joint committee's text, the Senate's absolute majority, then the
Congress's two thirds. -/
theorem the_committee_text_then_the_senate_majority_then_the_congress_two_thirds :
    (cell.fire day2026 second).1 = "override" ∧
    (cell.fire day2026 second).2.value?.map (·.steps) =
      some
        [ .initiative
            [.actor (.other "Comisión de composición paritaria de Diputados y Senadores")],
          .vote .upperChamber
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .vote .lowerChamber
            [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- Article 167.2 is the same way under the Constitution alone and under the Congress's Standing
Orders. -/
theorem the_override_in_1980_and_1990 :
    (cell.fire day1980 second).1 = "override" ∧
    (cell.fire day1990 second).1 = "override" ∧
    (cell.fire day1990 second).2.value?.map (·.steps) =
      (cell.fire day2026 second).2.value?.map (·.steps) := by
  and_intros <;> rfl

/-- On each way through article 167, a referendum asked for leaves its majority to a person. -/
theorem a_referendum_asked_for_is_left_to_a_person :
    (cell.fire day2026 asked).1 = "referendum" ∧
    (cell.fire day2026 jointAsked).1 = "committee-referendum" ∧
    (cell.fire day2026 secondAsked).1 = "override-referendum" ∧
    (cell.fire day2026 asked).2.value? = none ∧
    humanPoints (cell.fire day2026 secondAsked).2 = [ratify167] := by
  and_intros <;> rfl

/-- Every part that article 168 names takes its procedure, whatever the other facts, and its
referendum leaves the majority to a person. -/
theorem the_protected_parts_take_article_168 :
    (cell.fire day2026 revision).1 = "protected-part" ∧
    (cell.fire day2026 preliminary).1 = "protected-part" ∧
    (cell.fire day2026 fundamental).1 = "protected-part" ∧
    (cell.fire day2026 crownAsked).1 = "protected-part" ∧
    humanPoints (cell.fire day1980 crown).2 =
      [ratify168] := by
  and_intros <;> rfl

/-- Under the Constitution alone, the same ways, up to the day before the Congress's Standing
Orders. -/
theorem the_constitution_alone_until_23_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 23 }).1 = "three-fifths" ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2.value?.map (·.steps) =
      (cell.standard day2026).2.value?.map (·.steps) ∧
    (cell.fire day1980 joint).1 = "committee" := by
  and_intros <;> rfl

/-- From 24 February 1982 the standard answer also cites article 146.2 of the Congress's Standing
Orders, and the day before it cites the Constitution alone. -/
theorem the_standing_orders_of_the_congress_from_24_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "three-fifths" ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, a167referendum] ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] } [a167, a167referendum] ∧
    (cell.standard { year := 1994, month := 5, day := 9 }).2.value?.map (·.steps) =
      (cell.standard day2026).2.value?.map (·.steps) ∧
    (cell.fire day1990 joint).1 = "committee" ∧
    (cell.fire day1990 joint).2.value?.map (·.steps) =
      (cell.fire day2026 joint).2.value?.map (·.steps) := by
  and_intros <;> rfl

/-- From 10 May 1994 the standard answer also cites article 156.1 of the Senate's Standing Orders,
and the day before it does not. -/
theorem the_standing_orders_of_the_senate_from_10_may_1994 :
    (cell.standard { year := 1994, month := 5, day := 10 }).1 = "three-fifths" ∧
    (cell.standard { year := 1994, month := 5, day := 10 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, rs156, a167referendum] ∧
    (cell.standard { year := 1994, month := 5, day := 9 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, a167referendum] ∧
    (cell.fire { year := 1994, month := 5, day := 10 } joint).1 = "committee" := by
  and_intros <;> rfl

/-- From 10 May 1994 the way of article 167.2 also cites article 156.4 of the Senate's Standing
Orders, and the day before it cites the Constitution alone. -/
theorem the_override_cites_the_senate_from_10_may_1994 :
    (cell.fire { year := 1994, month := 5, day := 10 } second).2 =
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, rs156override, a167referendum] ∧
    (cell.fire { year := 1994, month := 5, day := 9 } second).2 =
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, a167referendum] := by
  and_intros <;> rfl

/-- Article 169: an amendment to be started in time of war or of a state of article 116 is left
to a person, who reads that none may begin, in each version. -/
theorem none_may_begin_in_war_or_a_state_of_article_116 :
    (cell.fire { year := 1978, month := 12, day := 29 } wartime).1 = "war-or-emergency" ∧
    (cell.fire day1980 wartime).1 = "war-or-emergency" ∧
    (cell.fire day1990 wartime).1 = "war-or-emergency" ∧
    (cell.fire day2026 wartime).1 = "war-or-emergency" ∧
    (cell.fire day2026 wartime).2 = .undetermined [noStart] ∧
    humanPoints (cell.fire day1980 wartime).2 = [noStart] := by
  and_intros <;> rfl

/-- Article 169 prevails whatever the amendment touches, whoever brings it, and whether or not a
referendum was asked for. -/
theorem article_169_prevails_over_every_other_branch :
    (cell.fire day1980 wartimeRevision).1 = "war-or-emergency" ∧
    (cell.fire day1990 wartimeRevision).1 = "war-or-emergency" ∧
    (cell.fire day2026 wartimeRevision).1 = "war-or-emergency" ∧
    (cell.fire day2026 wartimeRevision).2 = .undetermined [noStart] := by
  and_intros <;> rfl

/-- A proposal put to the Congress goes to the Government for its view, then is taken into
consideration there, by more than half of
the members present with more than half of all the members there, from 24 February 1982. -/
theorem a_proposal_put_to_the_congress_is_taken_into_consideration_first :
    (cell.fire day2026 deputies).1 = "congress-proposal" ∧
    (cell.fire day2026 deputies).2.value?.map (·.steps) =
      some
        [ .consultation .cabinet,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] ∧
    (cell.fire day1990 deputies).1 = "congress-proposal" ∧
    (cell.fire day1990 deputies).2.value?.map (·.steps) =
      (cell.fire day2026 deputies).2.value?.map (·.steps) := by
  and_intros <;> rfl

/-- The vote to take a proposal put to the Congress into consideration comes before the joint
committee's way and before the way of article 167.2. -/
theorem a_proposal_put_to_the_congress_on_the_other_ways :
    (cell.fire day2026 deputiesJoint).1 = "congress-proposal" ∧
    (cell.fire day2026 deputiesJoint).2.value?.map (·.steps) =
      some [view, congressTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] ∧
    (cell.fire day2026 deputiesSecond).1 = "congress-proposal" ∧
    (cell.fire day2026 deputiesSecond).2.value?.map (·.steps) =
      some [view, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds, fifteenDays] ∧
    (cell.fire day1990 deputiesJoint).2.value?.map (·.steps) =
      some [view, congressTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] ∧
    (cell.fire day1990 deputiesSecond).2.value?.map (·.steps) =
      some
        [view, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] := by
  and_intros <;> rfl

/-- The Congress's Standing Orders take a proposal into consideration from 24 February 1982. The
day before, article 89.1 leaves how a proposal goes to the Congress's provisional Standing Orders
of 1977, which the mirror does not hold. -/
theorem a_proposal_put_to_the_congress_from_24_february_1982 :
    (cell.fire { year := 1982, month := 2, day := 24 } deputies).1 = "congress-proposal" ∧
    (cell.fire { year := 1982, month := 2, day := 24 } deputies).2 =
      .determined { steps := [view, congressTakesUp, congressVote, senateVote, fifteenDays] }
        [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167, rc146,
          a167referendum] ∧
    (cell.fire { year := 1982, month := 2, day := 23 } deputies).1 = "congress-proposal" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } deputies).2 =
      .undetermined [congress1977] := by
  and_intros <;> rfl

/-- Under the Constitution alone, a proposal put to the Congress waits for the provisional
Standing Orders of 1977 whichever way the chambers went, from the first day. -/
theorem a_proposal_put_to_the_congress_before_24_february_1982 :
    (cell.fire { year := 1978, month := 12, day := 29 } deputies).1 = "congress-proposal" ∧
    (cell.fire { year := 1978, month := 12, day := 29 } deputies).2 =
      .undetermined [congress1977] ∧
    (cell.fire day1980 deputiesJoint).1 = "congress-proposal" ∧
    (cell.fire day1980 deputiesJoint).2 = .undetermined [congress1977] ∧
    (cell.fire day1980 deputiesSecond).1 = "congress-proposal" ∧
    (cell.fire day1980 deputiesSecond).2 = .undetermined [congress1977] := by
  and_intros <;> rfl

/-- Before 24 February 1982 a proposal of Senators waits for the rules the Senate followed before
its Standing Orders of 1982; from that day, for those Standing Orders too. -/
theorem a_proposal_of_senators_before_24_february_1982 :
    (cell.fire { year := 1982, month := 2, day := 23 } senators).1 = "senate-proposal" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } senators).2 = .undetermined [senate1977] ∧
    (cell.fire day1980 senatorsJoint).2 = .undetermined [senate1977] ∧
    (cell.fire day1980 senatorsSecond).1 = "senate-proposal" ∧
    (cell.fire { year := 1982, month := 2, day := 24 } senators).2 =
      .undetermined [senate1982] := by
  and_intros <;> rfl

/-- In the first version article 169 prevails over a proposal too. -/
theorem a_proposal_in_wartime_before_24_february_1982 :
    (cell.fire day1980
        { part := .ordinary, passage := .agreed, referendum := false, brought := .congress,
          emergency := true, budgetary := false }).1 = "war-or-emergency" ∧
    (cell.fire day1980
        { part := .ordinary, passage := .committee, referendum := false, brought := .senate,
          emergency := true, budgetary := false }).2 = .undetermined [noStart] := by
  and_intros <;> rfl

/-- In the first version the joint committee's way and the way of article 167.2 are those of a
bill of the Government. -/
theorem the_ways_of_a_bill_in_1980 :
    (cell.fire day1980 joint).1 = "committee" ∧
    (cell.fire day1980 second).1 = "override" := by
  and_intros <;> rfl

/-- From 24 February 1982 to 9 May 1994, a proposal of Senators waits for the Senate's earlier
rules, by which the Senate took it into consideration. -/
theorem a_proposal_of_senators_before_10_may_1994_is_a_gap :
    (cell.fire { year := 1982, month := 2, day := 24 } senators).1 = "senate-proposal" ∧
    (cell.fire day1990 senatorsJoint).1 = "senate-proposal" ∧
    (cell.fire { year := 1994, month := 5, day := 9 } senatorsSecond).1 = "senate-proposal" ∧
    (cell.fire day1990 senators).2 = .undetermined [senate1982] := by
  and_intros <;> rfl

/-- From 10 May 1994 a proposal of Senators is first taken into consideration by the Senate, by
more than half of the Senators present with more than half of all of them there, and the Congress
does not take it into consideration again. -/
theorem a_proposal_of_senators_from_10_may_1994 :
    (cell.fire { year := 1994, month := 5, day := 10 } senators).1 = "senate-proposal" ∧
    (cell.fire { year := 1994, month := 5, day := 10 } senators).2 =
      .determined { steps := [senateTakesUp, congressVote, senateVote, fifteenDays] }
        [a79quorum, a79majority, rs93, rs153, rc125, a167, rc146, rs156, a167referendum] ∧
    (cell.fire day2026 senators).2.value?.map (·.steps) =
      some
        [ .vote .upperChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] ∧
    (cell.fire day2026 senatorsJoint).2.value?.map (·.steps) =
      some [senateTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] ∧
    (cell.fire day2026 senatorsSecond).2.value?.map (·.steps) =
      some [senateTakesUp, jointCommittee, senateMajority, congressTwoThirds, fifteenDays] := by
  and_intros <;> rfl

/-- A proposal put to the Congress that would raise the budget's credits goes to the Government
for its view and its consent, then the steps of any proposal put to the Congress, on each way. -/
theorem the_government_consents_to_a_proposal_put_to_the_congress :
    (cell.fire day2026 budget).1 = "government-consent" ∧
    (cell.fire day2026 budget).2.value?.map (·.steps) =
      some
        [ .consultation .cabinet, .decision .cabinet,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] ∧
    (cell.fire day2026 budgetJoint).1 = "government-consent" ∧
    (cell.fire day2026 budgetJoint).2.value?.map (·.steps) =
      some [view, consent, congressTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] ∧
    (cell.fire day2026 budgetSecond).2.value?.map (·.steps) =
      some
        [view, consent, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] ∧
    (cell.fire day1990 budgetJoint).1 = "government-consent" ∧
    (cell.fire day1990 budgetSecond).2.value?.map (·.steps) =
      (cell.fire day2026 budgetSecond).2.value?.map (·.steps) := by
  and_intros <;> rfl

/-- The Government's consent to a proposal put to the Congress runs from 24 February 1982. The day
before, such a proposal waits for the Congress's provisional Standing Orders of 1977. -/
theorem the_government_consent_in_the_congress_from_24_february_1982 :
    (cell.fire { year := 1982, month := 2, day := 24 } budget).1 = "government-consent" ∧
    (cell.fire { year := 1982, month := 2, day := 24 } budget).2 =
      .determined
        { steps := [view, consent, congressTakesUp, congressVote, senateVote, fifteenDays] }
        [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126, rc127,
          a167, rc146, a167referendum] ∧
    (cell.fire { year := 1982, month := 2, day := 23 } budget).1 = "congress-proposal" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } budget).2 =
      .undetermined [congress1977] := by
  and_intros <;> rfl

/-- A proposal of Senators that would lower the budget's revenue needs the Government's consent
from 10 May 1994, before the Senate takes it into consideration, with no view asked for. The day
before, such a proposal waits for the Senate's earlier rules. -/
theorem the_government_consents_to_a_proposal_of_senators_from_10_may_1994 :
    (cell.fire { year := 1994, month := 5, day := 10 } senatorsBudget).1 = "government-consent" ∧
    (cell.fire { year := 1994, month := 5, day := 10 } senatorsBudget).2 =
      .determined { steps := [consent, senateTakesUp, congressVote, senateVote, fifteenDays] }
        [a134, rs151, rs151silence, a79quorum, a79majority, rs93, rs153, rc125, a89senate, a167,
          rc146, rs156, a167referendum] ∧
    (cell.fire { year := 1994, month := 5, day := 9 } senatorsBudget).1 = "senate-proposal" ∧
    (cell.fire { year := 1994, month := 5, day := 9 } senatorsBudget).2 =
      .undetermined [senate1982] ∧
    (cell.fire day2026 senatorsBudgetJoint).2.value?.map (·.steps) =
      some [consent, senateTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] ∧
    (cell.fire day2026 senatorsBudgetSecond).1 = "government-consent" ∧
    (cell.fire day2026 senatorsBudgetSecond).2.value?.map (·.steps) =
      some
        [consent, senateTakesUp, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] := by
  and_intros <;> rfl

/-- Article 169 prevails over the Government's consent. -/
theorem article_169_prevails_over_the_government_consent :
    (cell.fire day1990
        { part := .ordinary, passage := .agreed, referendum := false, brought := .congress,
          emergency := true, budgetary := true }).1 = "war-or-emergency" ∧
    (cell.fire day2026
        { part := .ordinary, passage := .committee, referendum := false, brought := .senate,
          emergency := true, budgetary := true }).2 = .undetermined [noStart] := by
  and_intros <;> rfl

/-- A bill of the Government that would raise the budget's credits takes the standard answer, and
a budgetary proposal with a referendum asked for, or on a part article 168 names, takes the branch
of the referendum or of article 168. -/
theorem the_consent_leaves_a_bill_and_the_other_branches_alone :
    (cell.fire day2026
        { part := .ordinary, passage := .agreed, referendum := false, brought := .bill,
          emergency := false, budgetary := true }).2 = (cell.standard day2026).2 ∧
    (cell.fire day2026
        { part := .ordinary, passage := .agreed, referendum := true, brought := .congress,
          emergency := false, budgetary := true }).1 = "referendum" ∧
    (cell.fire day2026
        { part := .crown, passage := .agreed, referendum := false, brought := .senate,
          emergency := false, budgetary := true }).1 = "protected-part" := by
  and_intros <;> rfl

/-- A proposal with a referendum asked for, or one that touches a part article 168 names, takes
the branch of the referendum or of article 168, as a bill does. -/
theorem a_proposal_with_a_referendum_or_on_a_protected_part :
    (cell.fire day2026 deputiesAsked).1 = "referendum" ∧
    humanPoints (cell.fire day2026 deputiesAsked).2 = [ratify167] ∧
    (cell.fire day2026 deputiesCrown).1 = "protected-part" ∧
    humanPoints (cell.fire day1990 deputiesCrown).2 = [ratify168] := by
  and_intros <;> rfl

/-- Nothing in the standard answer is left to a person. -/
theorem nothing_in_the_standard_answer_is_left_to_a_person :
    humanPoints (cell.standard day2026).2 = [] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "three-fifths" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovConstitutionAmendment
