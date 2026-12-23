import OWL.World.ES.Cells.GovConstitutionAmendment.Encoding

/-!
# Spain's constitutional amendment: the cases of review 309

Each case is a theorem that the kernel checks. The first eleven were written from the text before
the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading "After
the amendments" were written once the encoding, amended by pull requests 330, 355 and 356, had
been read.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r309_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the Constitution. -/
def r309_first : Date := { year := 1978, month := 12, day := 29 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r309_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The day before the Constitution is outside the cell. -/
theorem r309_eve_is_outside :
    (cell.standard r309_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 167.2: an absolute majority of the Senate and two thirds of the Congress are other
votes. -/
theorem r309_the_other_way_is_another_in_1978 :
    Same.same
      (cell.fire r309_first
        { part := .ordinary, passage := .override, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_first).2 = false := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r309_the_other_way_is_another_in_2026 :
    Same.same
      (cell.fire r309_in2026
        { part := .ordinary, passage := .override, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_in2026).2 = false := by
  and_intros <;> rfl

/-- Article 167.3: a tenth of the members of either chamber may ask for a referendum, one step
more. -/
theorem r309_a_referendum_asked_for_in_1978 :
    Same.same
      (cell.fire r309_first
        { part := .ordinary, passage := .agreed, referendum := true, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_first).2 = false := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r309_a_referendum_asked_for_in_2026 :
    Same.same
      (cell.fire r309_in2026
        { part := .ordinary, passage := .agreed, referendum := true, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_in2026).2 = false := by
  and_intros <;> rfl

/-- Article 168: a total revision needs two thirds, a dissolution, and two thirds again. -/
theorem r309_a_revision_is_harder_in_1978 :
    Same.same
      (cell.fire r309_first
        { part := .revision, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_first).2 = false := by
  and_intros <;> rfl

/-- Article 168 names Title II, the Crown. -/
theorem r309_title_two_is_harder_in_2026 :
    Same.same
      (cell.fire r309_in2026
        { part := .crown, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.standard r309_in2026).2 = false := by
  and_intros <;> rfl

/-- Article 168.1 names the preliminary title beside a total revision. -/
theorem r309_preliminary_as_a_revision :
    Same.same
      (cell.fire r309_in2026
        { part := .preliminary, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.fire r309_in2026
        { part := .revision, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2 =
      true := by
  and_intros <;> rfl

/-- Article 168.1 names the first section of the second chapter of Title I beside a total
revision. -/
theorem r309_fundamental_as_a_revision :
    Same.same
      (cell.fire r309_in2026
        { part := .fundamental, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.fire r309_in2026
        { part := .revision, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2 =
      true := by
  and_intros <;> rfl

/-- Article 168.1 names Title II beside a total revision. -/
theorem r309_crown_as_a_revision :
    Same.same
      (cell.fire r309_in2026
        { part := .crown, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.fire r309_in2026
        { part := .revision, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2 =
      true := by
  and_intros <;> rfl

/-- Article 168 has one way for the chambers, and its referendum is held whether asked for or
not. -/
theorem r309_a_revision_has_one_way :
    Same.same
      (cell.fire r309_in2026
        { part := .revision, passage := .override, referendum := true, brought := .bill
          emergency := false, budgetary := false }).2
      (cell.fire r309_in2026
        { part := .revision, passage := .agreed, referendum := false, brought := .bill
          emergency := false, budgetary := false }).2 =
      true := by
  and_intros <;> rfl

/-! ## After the amendments

These cases were written after the encoding, amended by pull requests 330, 355 and 356, had been
read. -/

/-- 23 February 1982, the last day before the Congress's Standing Orders. -/
def r309_beforeOrders : Date := { year := 1982, month := 2, day := 23 }

/-- 24 February 1982, the first day of the Congress's Standing Orders. -/
def r309_congressDay : Date := { year := 1982, month := 2, day := 24 }

/-- 9 May 1994, the last day before the Senate's Standing Orders the mirror holds. -/
def r309_beforeSenate : Date := { year := 1994, month := 5, day := 9 }

/-- 10 May 1994, the first day of those Standing Orders. -/
def r309_senateDay : Date := { year := 1994, month := 5, day := 10 }

/-- A bill of the Government, passed by three fifths of each chamber. -/
def r309_bill : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .bill
    emergency := false, budgetary := false }

/-- A bill passed on the joint committee's text. -/
def r309_billJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .bill
    emergency := false, budgetary := false }

/-- A bill passed as article 167.2 says. -/
def r309_billOther : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .bill
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, passed by three fifths of each chamber. -/
def r309_deputies : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, passed on the joint committee's text. -/
def r309_deputiesJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .congress
    emergency := false, budgetary := false }

/-- A proposal put to the Congress, passed as article 167.2 says. -/
def r309_deputiesOther : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .congress
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed by three fifths of each chamber. -/
def r309_senators : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed on the joint committee's text. -/
def r309_senatorsJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .senate
    emergency := false, budgetary := false }

/-- A proposal of Senators, passed as article 167.2 says. -/
def r309_senatorsOther : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .senate
    emergency := false, budgetary := false }

/-- A bill to be started in time of war, or of a state of article 116. -/
def r309_billInWar : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .bill
    emergency := true, budgetary := false }

/-- A proposal put to the Congress in such a time. -/
def r309_deputiesInWar : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress
    emergency := true, budgetary := false }

/-- A proposal of Senators in such a time. -/
def r309_senatorsInWar : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate
    emergency := true, budgetary := false }

/-- A total revision in such a time, with a referendum asked for. -/
def r309_revisionInWar : Local :=
  { part := .revision, passage := .agreed, referendum := true, brought := .bill
    emergency := true, budgetary := false }

/-- Article 89.1 leaves how a proposal goes to the chambers' Standing Orders, and article 166
brings one of reform under article 87. Until 23 February 1982 those of the Congress are not in the
mirror. -/
theorem r309_congress_proposal_open_before_1982 :
    (cell.fire r309_first r309_deputies).2.value? = none ∧
    (cell.fire r309_first r309_deputiesJoint).2.value? = none ∧
    (cell.fire r309_first r309_deputiesOther).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_deputies).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_deputiesJoint).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_deputiesOther).2.value? = none := by
  and_intros <;> rfl

/-- Article 89.2 has the Senate take a proposal of its own into consideration, and until 23
February 1982 its rules are not in the mirror. -/
theorem r309_senate_proposal_open_before_1982 :
    (cell.fire r309_first r309_senators).2.value? = none ∧
    (cell.fire r309_first r309_senatorsJoint).2.value? = none ∧
    (cell.fire r309_first r309_senatorsOther).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_senators).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_senatorsJoint).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_senatorsOther).2.value? = none := by
  and_intros <;> rfl

/-- The two chambers had rules of their own, so the two proposals wait for different texts. -/
theorem r309_the_two_gaps_before_1982_differ :
    (cell.fire r309_beforeOrders r309_deputies).1 = "congress-proposal" ∧
    (cell.fire r309_beforeOrders r309_senators).1 = "senate-proposal" := by
  and_intros <;> rfl

/-- Article 167 gives a bill of the Government its votes, so nothing is open for it on either side
of 24 February 1982, and its answer is the same. -/
theorem r309_a_bill_is_settled_before_1982 :
    isPartial (cell.fire r309_beforeOrders r309_bill).2 = false ∧
    isPartial (cell.fire r309_beforeOrders r309_billJoint).2 = false ∧
    isPartial (cell.fire r309_beforeOrders r309_billOther).2 = false ∧
    Same.same (cell.fire r309_beforeOrders r309_bill).2
      (cell.fire r309_congressDay r309_bill).2 = true ∧
    Same.same (cell.fire r309_beforeOrders r309_billJoint).2
      (cell.fire r309_congressDay r309_billJoint).2 = true ∧
    Same.same (cell.fire r309_beforeOrders r309_billOther).2
      (cell.fire r309_congressDay r309_billOther).2 = true := by
  and_intros <;> rfl

/-- From 24 February 1982 article 126 of the Congress's Standing Orders says how its proposals go,
on each of the three ways. -/
theorem r309_congress_proposal_settled_from_1982 :
    isPartial (cell.fire r309_congressDay r309_deputies).2 = false ∧
    isPartial (cell.fire r309_congressDay r309_deputiesJoint).2 = false ∧
    isPartial (cell.fire r309_congressDay r309_deputiesOther).2 = false ∧
    isPartial (cell.fire r309_senateDay r309_deputies).2 = false ∧
    isPartial (cell.fire r309_senateDay r309_deputiesJoint).2 = false ∧
    isPartial (cell.fire r309_senateDay r309_deputiesOther).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_deputies).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_deputiesJoint).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_deputiesOther).2 = false := by
  and_intros <;> rfl

/-- The Congress first takes such a proposal into consideration, article 126.5, which a bill does
not need. -/
theorem r309_congress_proposal_is_not_a_bill :
    Same.same (cell.fire r309_congressDay r309_deputies).2
      (cell.fire r309_congressDay r309_bill).2 = false ∧
    Same.same (cell.fire r309_congressDay r309_deputiesJoint).2
      (cell.fire r309_congressDay r309_billJoint).2 = false ∧
    Same.same (cell.fire r309_congressDay r309_deputiesOther).2
      (cell.fire r309_congressDay r309_billOther).2 = false ∧
    Same.same (cell.fire r309_in2026 r309_deputies).2
      (cell.fire r309_in2026 r309_bill).2 = false ∧
    Same.same (cell.fire r309_in2026 r309_deputiesJoint).2
      (cell.fire r309_in2026 r309_billJoint).2 = false ∧
    Same.same (cell.fire r309_in2026 r309_deputiesOther).2
      (cell.fire r309_in2026 r309_billOther).2 = false := by
  and_intros <;> rfl

/-- From 24 February 1982 to 9 May 1994 the Senate's Standing Orders are not in the mirror. -/
theorem r309_senate_proposal_open_until_1994 :
    (cell.fire r309_congressDay r309_senators).2.value? = none ∧
    (cell.fire r309_congressDay r309_senatorsJoint).2.value? = none ∧
    (cell.fire r309_congressDay r309_senatorsOther).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_senators).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_senatorsJoint).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_senatorsOther).2.value? = none := by
  and_intros <;> rfl

/-- From 10 May 1994 articles 108 and 153 of the Senate's Standing Orders have the Senate take it
into consideration, which is neither a bill's way nor that of a proposal put to the Congress. -/
theorem r309_senate_proposal_settled_from_1994 :
    isPartial (cell.fire r309_senateDay r309_senators).2 = false ∧
    isPartial (cell.fire r309_senateDay r309_senatorsJoint).2 = false ∧
    isPartial (cell.fire r309_senateDay r309_senatorsOther).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_senators).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_senatorsJoint).2 = false ∧
    isPartial (cell.fire r309_in2026 r309_senatorsOther).2 = false ∧
    Same.same (cell.fire r309_senateDay r309_senators).2
      (cell.fire r309_senateDay r309_bill).2 = false ∧
    Same.same (cell.fire r309_senateDay r309_senators).2
      (cell.fire r309_senateDay r309_deputies).2 = false := by
  and_intros <;> rfl

/-- Article 169 lets no amendment begin in such a time, whoever brings it and whatever it touches.
-/
theorem r309_no_start_in_war_or_emergency :
    (cell.fire r309_first r309_billInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_first r309_deputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_first r309_senatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_first r309_revisionInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_beforeOrders r309_billInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_beforeOrders r309_deputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_beforeOrders r309_senatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_beforeOrders r309_revisionInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_billInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_deputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_senatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_revisionInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_billInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_deputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_senatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_revisionInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_billInWar).2.value? = none := by
  and_intros <;> rfl

/-- 14 November 2025, the last day of the Senate's articles 108 and 151 as first worded. -/
def r309_lastRefusal : Date := { year := 2025, month := 11, day := 14 }

/-- 15 November 2025, the first day on which the Bureau of the Senate may reject a refusal. -/
def r309_bureauDay : Date := { year := 2025, month := 11, day := 15 }

/-- A proposal put to the Congress that would raise the budget's credits. -/
def r309_costDeputies : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress
    emergency := false, budgetary := true }

/-- The same, passed on the joint committee's text. -/
def r309_costDeputiesJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .congress
    emergency := false, budgetary := true }

/-- The same, passed as article 167.2 says. -/
def r309_costDeputiesOther : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .congress
    emergency := false, budgetary := true }

/-- A proposal of Senators that would raise the budget's credits. -/
def r309_costSenators : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate
    emergency := false, budgetary := true }

/-- The same, passed on the joint committee's text. -/
def r309_costSenatorsJoint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .senate
    emergency := false, budgetary := true }

/-- The same, passed as article 167.2 says. -/
def r309_costSenatorsOther : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .senate
    emergency := false, budgetary := true }

/-- A bill of the Government that would raise the budget's credits. -/
def r309_costBill : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .bill
    emergency := false, budgetary := true }

/-- A proposal put to the Congress that would raise the budget's credits, in time of war. -/
def r309_costDeputiesInWar : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .congress
    emergency := true, budgetary := true }

/-- A proposal of Senators that would raise the budget's credits, in time of war. -/
def r309_costSenatorsInWar : Local :=
  { part := .ordinary, passage := .agreed, referendum := false, brought := .senate
    emergency := true, budgetary := true }

/-- A proposal put to the Congress that would raise the budget's credits, with a referendum
asked for. -/
def r309_costReferendum : Local :=
  { part := .ordinary, passage := .agreed, referendum := true, brought := .congress
    emergency := false, budgetary := true }

/-- A proposal of Senators on Title II that would raise the budget's credits. -/
def r309_costCrown : Local :=
  { part := .crown, passage := .agreed, referendum := false, brought := .senate
    emergency := false, budgetary := true }

/-- Article 126.2: the Government is asked for its view. -/
def r309_heard : Step := .consultation .cabinet

/-- Article 134.6 of the Constitution: the Government consents. -/
def r309_consents : Step := .decision .cabinet

/-- The Congress takes a proposal into consideration, by article 79's quorum and majority. -/
def r309_congressTakes : Step :=
  .vote .lowerChamber
    [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- The Senate takes a proposal into consideration, by the same. -/
def r309_senateTakes : Step :=
  .vote .upperChamber
    [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- Three fifths of the Congress, article 167.1. -/
def r309_congressPasses : Step :=
  .vote .lowerChamber
    [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }]

/-- Three fifths of the Senate. -/
def r309_senatePasses : Step :=
  .vote .upperChamber
    [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }]

/-- From 24 February 1982 article 126.2 has the Government asked for its view before the Congress
votes on taking a proposal into consideration, article 126.5, on each of the three ways. -/
theorem r309_the_government_is_heard_from_1982 :
    (cell.fire r309_congressDay r309_deputies).2.value?.map (·.steps) =
      some [r309_heard, r309_congressTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_congressDay r309_deputiesJoint).2.value?.map (·.steps) =
      some
        [r309_heard, r309_congressTakes, jointCommittee, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_congressDay r309_deputiesOther).2.value?.map (·.steps) =
      some
        [r309_heard, r309_congressTakes, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] ∧
    (cell.fire r309_beforeSenate r309_deputies).2.value?.map (·.steps) =
      some [r309_heard, r309_congressTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_deputies).2.value?.map (·.steps) =
      some [r309_heard, r309_congressTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_in2026 r309_deputies).2.value?.map (·.steps) =
      some [r309_heard, r309_congressTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_deputiesJoint).2.value?.map (·.steps) =
      some
        [r309_heard, r309_congressTakes, jointCommittee, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_senateDay r309_deputiesOther).2.value?.map (·.steps) =
      some
        [r309_heard, r309_congressTakes, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] := by
  and_intros <;> rfl

/-- Article 151.1 of the Senate's Standing Orders asks the Government for its consent and for no
view, so a proposal of Senators that touches no budget starts with the Senate's vote. -/
theorem r309_the_senate_hears_no_view :
    (cell.fire r309_senateDay r309_senators).2.value?.map (·.steps) =
      some [r309_senateTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_senatorsJoint).2.value?.map (·.steps) =
      some [r309_senateTakes, jointCommittee, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_senatorsOther).2.value?.map (·.steps) =
      some [r309_senateTakes, jointCommittee, senateMajority, congressTwoThirds, fifteenDays] := by
  and_intros <;> rfl

/-- Until 23 February 1982 the rules by which such a proposal goes are not in the mirror. -/
theorem r309_consent_open_before_1982 :
    (cell.fire r309_first r309_costDeputies).2.value? = none ∧
    (cell.fire r309_first r309_costDeputiesJoint).2.value? = none ∧
    (cell.fire r309_first r309_costDeputiesOther).2.value? = none ∧
    (cell.fire r309_first r309_costSenators).2.value? = none ∧
    (cell.fire r309_first r309_costSenatorsJoint).2.value? = none ∧
    (cell.fire r309_first r309_costSenatorsOther).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costDeputies).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costDeputiesJoint).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costDeputiesOther).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costSenators).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costSenatorsJoint).2.value? = none ∧
    (cell.fire r309_beforeOrders r309_costSenatorsOther).2.value? = none := by
  and_intros <;> rfl

/-- From 24 February 1982 article 126.2 asks for the Government's view and, where the budget is
touched, its consent. -/
theorem r309_consent_in_the_congress_from_1982 :
    (cell.fire r309_congressDay r309_costDeputies).1 = "government-consent" ∧
    (cell.fire r309_congressDay r309_costDeputiesJoint).1 = "government-consent" ∧
    (cell.fire r309_congressDay r309_costDeputiesOther).1 = "government-consent" ∧
    (cell.fire r309_congressDay r309_costDeputies).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_congressDay r309_costDeputiesJoint).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, jointCommittee, r309_congressPasses,
          r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_congressDay r309_costDeputiesOther).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, jointCommittee, senateMajority,
          congressTwoThirds, fifteenDays] ∧
    (cell.fire r309_beforeSenate r309_costDeputies).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_in2026 r309_costDeputies).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_senateDay r309_costDeputies).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, r309_congressPasses, r309_senatePasses,
          fifteenDays] ∧
    (cell.fire r309_senateDay r309_costDeputiesJoint).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, jointCommittee, r309_congressPasses,
          r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_costDeputiesOther).2.value?.map (·.steps) =
      some
        [r309_heard, r309_consents, r309_congressTakes, jointCommittee, senateMajority,
          congressTwoThirds, fifteenDays] := by
  and_intros <;> rfl

/-- From 24 February 1982 to 9 May 1994 the Senate's Standing Orders are not in the mirror. -/
theorem r309_consent_of_senators_open_until_1994 :
    (cell.fire r309_congressDay r309_costSenators).2.value? = none ∧
    (cell.fire r309_congressDay r309_costSenatorsJoint).2.value? = none ∧
    (cell.fire r309_congressDay r309_costSenatorsOther).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_costSenators).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_costSenatorsJoint).2.value? = none ∧
    (cell.fire r309_beforeSenate r309_costSenatorsOther).2.value? = none := by
  and_intros <;> rfl

/-- From 10 May 1994 article 151.1 of the Senate's Standing Orders asks for the consent, before the
Senate takes the proposal into consideration. -/
theorem r309_consent_of_senators_from_1994 :
    (cell.fire r309_senateDay r309_costSenators).1 = "government-consent" ∧
    (cell.fire r309_senateDay r309_costSenatorsJoint).1 = "government-consent" ∧
    (cell.fire r309_senateDay r309_costSenatorsOther).1 = "government-consent" ∧
    (cell.fire r309_senateDay r309_costSenators).2.value?.map (·.steps) =
      some [r309_consents, r309_senateTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_costSenatorsJoint).2.value?.map (·.steps) =
      some
        [r309_consents, r309_senateTakes, jointCommittee, r309_congressPasses,
          r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_senateDay r309_costSenatorsOther).2.value?.map (·.steps) =
      some
        [r309_consents, r309_senateTakes, jointCommittee, senateMajority, congressTwoThirds,
          fifteenDays] := by
  and_intros <;> rfl

/-- From 15 November 2025 the Bureau of the Senate may reject a refusal that is not well founded.
Article 134.6 of the Constitution still asks for the consent. -/
theorem r309_the_bureau_changes_no_step :
    (cell.fire r309_lastRefusal r309_costSenators).2.value?.map (·.steps) =
      some [r309_consents, r309_senateTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_bureauDay r309_costSenators).2.value?.map (·.steps) =
      some [r309_consents, r309_senateTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    (cell.fire r309_in2026 r309_costSenators).2.value?.map (·.steps) =
      some [r309_consents, r309_senateTakes, r309_congressPasses, r309_senatePasses, fifteenDays] ∧
    Same.same (cell.fire r309_lastRefusal r309_costSenatorsJoint).2
      (cell.fire r309_bureauDay r309_costSenatorsJoint).2 = true ∧
    Same.same (cell.fire r309_lastRefusal r309_costSenatorsOther).2
      (cell.fire r309_bureauDay r309_costSenatorsOther).2 = true := by
  and_intros <;> rfl

/-- Article 134.6 speaks of a proposal or an amendment to a text, and not of a bill of the
Government. -/
theorem r309_a_bill_needs_no_consent :
    Same.same (cell.fire r309_first r309_costBill).2
      (cell.fire r309_first r309_bill).2 = true ∧
    Same.same (cell.fire r309_congressDay r309_costBill).2
      (cell.fire r309_congressDay r309_bill).2 = true ∧
    Same.same (cell.fire r309_senateDay r309_costBill).2
      (cell.fire r309_senateDay r309_bill).2 = true ∧
    Same.same (cell.fire r309_in2026 r309_costBill).2
      (cell.fire r309_in2026 r309_bill).2 = true := by
  and_intros <;> rfl

/-- Article 169 bars such a proposal too, and a referendum asked for or a part that article 168
names gives it the answer of its own branch. -/
theorem r309_the_consent_yields_to_the_others :
    (cell.fire r309_first r309_costDeputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_first r309_costSenatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_costDeputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_costSenatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_senateDay r309_costDeputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_senateDay r309_costSenatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_costDeputiesInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_in2026 r309_costSenatorsInWar).1 = "war-or-emergency" ∧
    (cell.fire r309_congressDay r309_costReferendum).1 = "referendum" ∧
    (cell.fire r309_senateDay r309_costReferendum).1 = "referendum" ∧
    (cell.fire r309_congressDay r309_costCrown).1 = "protected-part" ∧
    (cell.fire r309_senateDay r309_costCrown).1 = "protected-part" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovConstitutionAmendment
