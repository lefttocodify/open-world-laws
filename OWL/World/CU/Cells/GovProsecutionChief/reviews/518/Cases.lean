import OWL.World.CU.Cells.GovProsecutionChief.Encoding

/-!
# Cuba's chief prosecutor: the cases of review 518

Each case is a theorem that the kernel checks, written from the text before the amended
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The reader had read earlier revisions of
the cell, so no case is blind to them. The last case, `r518e_removal_by_one_vote`, is not of that
set: it was added after the encoding was read, in place of a withdrawn one.

"Open" below means that the part carries a blocker.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- No exceptional situation, and a Fiscal General elected under the law of the day. -/
def r518e_normal : Local := { exceptional := false, holder := .elected }

/-- A situation that is exceptional or of disaster. -/
def r518e_alarm : Local := { exceptional := true, holder := .elected }

/-- A holder kept from before 1998 and chosen since 13 July 1992. -/
def r518e_kept : Local := { exceptional := false, holder := .keptSince1992 }

/-- A holder chosen before 13 July 1992. -/
def r518e_older : Local := { exceptional := false, holder := .keptBefore1992 }

/-- The first day of the cell. -/
def r518e_d1998 : Date := { year := 1998, month := 1, day := 1 }

/-- A day after the Constitution of 2019 and before the Assembly's law of 2020. -/
def r518e_d2019 : Date := { year := 2019, month := 5, day := 1 }

/-- A day under the Assembly's law of 2020 and the prosecution law of 1997. -/
def r518e_d2021 : Date := { year := 2021, month := 3, day := 1 }

/-- A day under the prosecution law of 2022 and its regulation. -/
def r518e_d2024 : Date := { year := 2024, month := 3, day := 1 }

/-- The nomination of the answer on a day. -/
def r518e_nominate : Date → Local → Option (Outcome Nomination) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.appointment.nominate)

/-- The appointing steps of the answer on a day. -/
def r518e_appoint : Date → Local → Option (Outcome (List Step)) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.appointment.appoint)

/-- The confirming steps of the answer on a day. -/
def r518e_confirm : Date → Local → Option (Outcome (List Step)) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.appointment.confirm)

/-- The term of the answer on a day. -/
def r518e_term : Date → Local → Option (Outcome Tenure) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.appointment.term)

/-- The removals of the answer on a day. -/
def r518e_remove : Date → Local → Option (Outcome (List Removal)) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.appointment.remove)

/-- Who may give general instructions on a day. -/
def r518e_general : Date → Local → Option (Outcome (List Actor)) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.general)

/-- Who may instruct in a case on a day. -/
def r518e_incase : Date → Local → Option (Outcome (List Actor)) :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.inCase)

/-- Only the head of state proposes. -/
def r518e_byHead : Outcome Nomination → Bool :=
  fun o => o.value?.any (fun n => Same.same n (.only [.actor .headOfState]))

/-- One step, in which the legislature elects. -/
def r518e_elected : Outcome (List Step) → Bool :=
  fun o => o.value?.any (fun s =>
    Same.same s [.elect .legislature] || Same.same s [.decision .legislature])

/-- One way to remove the holder is stated. -/
def r518e_oneWay : Outcome (List Removal) → Bool :=
  fun o => o.value?.any (fun r =>
    r.any (fun _ => true) && !(r.any (fun a => r.any (fun b => !(Same.same a b)))))

/-- A list of actors is open, or names at least two. -/
def r518e_openOrTwo : Outcome (List Actor) → Bool :=
  fun o => o.stops.any (fun _ => true) ||
    o.value?.any (fun l => l.any (fun a => l.any (fun b => !(Same.same a b))))

/-- A list of actors is open, or names at least one. -/
def r518e_openOrSome : Outcome (List Actor) → Bool :=
  fun o => o.stops.any (fun _ => true) || o.value?.any (fun l => l.any (fun _ => true))

/-- A list of actors is open, or names the head of state among others. -/
def r518e_openOrHead : Outcome (List Actor) → Bool :=
  fun o => o.stops.any (fun _ => true) ||
    o.value?.any (fun l =>
      l.any (fun x => Same.same x .headOfState) &&
        l.any (fun x => !(Same.same x .headOfState)))

/-- Ley 83, article 29.1: the President of the Council of State proposes. -/
theorem r518e_nomination_1998 :
    (r518e_nominate r518e_d1998 r518e_normal).map r518e_byHead = some true := by
  and_intros <;> rfl

/-- The Constitution of 1976, article 129 as printed: the National Assembly elects. -/
theorem r518e_election_1998 :
    (r518e_appoint r518e_d1998 r518e_normal).map r518e_elected = some true := by
  and_intros <;> rfl

/-- No text gives another body a part after the Assembly elects. -/
theorem r518e_no_confirmation_1998 :
    (r518e_confirm r518e_d1998 r518e_normal).map
      (fun o => o.value?.map (fun s => Same.same s [])) = some (some true) := by
  and_intros <;> rfl

/-- No text of 1998 gives the Fiscal General a term of a stated length. -/
theorem r518e_no_stated_term_1998 :
    (r518e_term r518e_d1998 r518e_normal).map
      (fun o => (o.value?.bind (fun t => t.term)).map (fun _ => true)) = some none := by
  and_intros <;> rfl

/-- Ley 83, article 35: the Assembly may revoke at any time, on a proposal. -/
theorem r518e_removal_1998 :
    (r518e_remove r518e_d1998 r518e_normal).map r518e_oneWay = some true := by
  and_intros <;> rfl

/-- The Council of State instructs, and the regulation of 1996 names the Assembly's
instructions too. -/
theorem r518e_general_1998 :
    (r518e_general r518e_d1998 r518e_normal).map r518e_openOrTwo = some true := by
  and_intros <;> rfl

/-- «Instrucciones directas» is not limited to general ones, so a case is not left empty. -/
theorem r518e_in_a_case_1998 :
    (r518e_incase r518e_d1998 r518e_normal).map r518e_openOrSome = some true := by
  and_intros <;> rfl

/-- The first day of the cell is covered. -/
theorem r518e_first_day_is_covered :
    ((cell.standard r518e_d1998).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- From the Constitution of 2019 a head of state proposes, whoever holds that office. -/
theorem r518e_nomination_2019 :
    (r518e_nominate r518e_d2019 r518e_normal).map
      (fun o => o.stops.any (fun _ => true) || r518e_byHead o) = some true := by
  and_intros <;> rfl

/-- The Constitution of 2019, article 158: the Assembly elects. -/
theorem r518e_election_2019 :
    (r518e_appoint r518e_d2019 r518e_normal).map r518e_elected = some true := by
  and_intros <;> rfl

/-- Subordination to the President stands beside the law of 1997 and the regulation of 1996. -/
theorem r518e_general_2019 :
    (r518e_general r518e_d2019 r518e_normal).map r518e_openOrTwo = some true := by
  and_intros <;> rfl

/-- The President proposes to the Assembly. -/
theorem r518e_nomination_2021 :
    (r518e_nominate r518e_d2021 r518e_normal).map r518e_byHead = some true := by
  and_intros <;> rfl

/-- The Assembly still elects. -/
theorem r518e_election_2021 :
    (r518e_appoint r518e_d2021 r518e_normal).map r518e_elected = some true := by
  and_intros <;> rfl

/-- The Council of State may only suspend, so the removal stays one way. -/
theorem r518e_removal_2021 :
    (r518e_remove r518e_d2021 r518e_normal).map r518e_oneWay = some true := by
  and_intros <;> rfl

/-- The President, and the Assembly's «indicaciones» of article 227 c) of Ley 131. -/
theorem r518e_general_2021 :
    (r518e_general r518e_d2021 r518e_normal).map r518e_openOrHead = some true := by
  and_intros <;> rfl

/-- No text rules out the President's instructions in a case. -/
theorem r518e_in_a_case_2021 :
    (r518e_incase r518e_d2021 r518e_normal).map r518e_openOrSome = some true := by
  and_intros <;> rfl

/-- Ley 160, article 22.1: the President proposes. -/
theorem r518e_nomination_2024 :
    (r518e_nominate r518e_d2024 r518e_normal).map r518e_byHead = some true := by
  and_intros <;> rfl

/-- Ley 160, article 22.1: the Assembly elects. -/
theorem r518e_election_2024 :
    (r518e_appoint r518e_d2024 r518e_normal).map r518e_elected = some true := by
  and_intros <;> rfl

/-- Ley 160 gives no term either. -/
theorem r518e_no_stated_term_2024 :
    (r518e_term r518e_d2024 r518e_normal).map
      (fun o => (o.value?.bind (fun t => t.term)).map (fun _ => true)) = some none := by
  and_intros <;> rfl

/-- The regulation of 2023, article 3.1: the President's «indicaciones», beside the
Assembly's of article 227 c) of Ley 131. -/
theorem r518e_general_2024 :
    (r518e_general r518e_d2024 r518e_normal).map r518e_openOrHead = some true := by
  and_intros <;> rfl

/-- «Indicaciones» is not limited to general ones. -/
theorem r518e_in_a_case_2024 :
    (r518e_incase r518e_d2024 r518e_normal).map r518e_openOrSome = some true := by
  and_intros <;> rfl

/-- In an exceptional situation of 1998 the National Defence Council instructs too. -/
theorem r518e_general_in_an_emergency_1998 :
    (r518e_general r518e_d1998 r518e_alarm).map r518e_openOrTwo = some true := by
  and_intros <;> rfl

/-- The Constitution of 2019, article 218: the Defence Council takes the Assembly's powers, so
the Assembly is not stated to elect. -/
theorem r518e_election_in_an_emergency_2021 :
    (r518e_appoint r518e_d2021 r518e_alarm).all (fun o => !(r518e_elected o)) = true := by
  and_intros <;> rfl

/-- The same article leaves the Assembly's removal aside too. -/
theorem r518e_removal_in_an_emergency_2021 :
    (r518e_remove r518e_d2021 r518e_alarm).all (fun o =>
      o.value?.all (fun r =>
        !(some (some r) ==
          (r518e_remove r518e_d2021 r518e_normal).map (fun n => n.value?)))) = true := by
  and_intros <;> rfl

/-- The Defence Council directs the country beside the President's subordination. -/
theorem r518e_general_in_an_emergency_2021 :
    (r518e_general r518e_d2021 r518e_alarm).map r518e_openOrTwo = some true := by
  and_intros <;> rfl

/-- A holder kept since 1992 was elected by the Assembly under the same article 129. -/
theorem r518e_kept_holder_election :
    (r518e_appoint r518e_d1998 r518e_kept).map
      (fun o => o.stops.any (fun _ => true) || r518e_elected o) = some true := by
  and_intros <;> rfl

/-- A holder chosen before 1992 is removed as any other. -/
theorem r518e_older_holder_removal :
    (r518e_remove r518e_d1998 r518e_older).map r518e_oneWay = some true := by
  and_intros <;> rfl

/-- And is instructed as any other. -/
theorem r518e_older_holder_general :
    (r518e_general r518e_d1998 r518e_older).map r518e_openOrTwo = some true := by
  and_intros <;> rfl

/-- More than half of a base. -/
def r518e_half : VoteBase → VoteThreshold :=
  fun b => { share := { num := 1, den := 2 }, base := b, bound := .moreThan }

/-- One vote of the Assembly by more than half, of the votes or of those present, with or
without the quorum of more than half of all the deputies. -/
def r518e_votes : List Step :=
  [.vote .legislature [r518e_half .votesCast] [],
    .vote .legislature [r518e_half .validVotes] [],
    .vote .legislature [r518e_half .membersPresent] [],
    .vote .legislature [r518e_half .votesCast] [r518e_half .allMembers],
    .vote .legislature [r518e_half .validVotes] [r518e_half .allMembers],
    .vote .legislature [r518e_half .membersPresent] [r518e_half .allMembers]]

/-- Added after the encoding was read: the President proposes, and one vote of the Assembly
removes. The base of the vote is left out. -/
theorem r518e_removal_by_one_vote :
    (r518e_remove r518e_d2024 r518e_normal).map (fun o =>
      r518e_oneWay o && o.value?.any (fun r => r.any (fun x =>
        r518e_votes.any (fun v =>
          Same.same x (.atWill [.initiative [.actor .headOfState], v]))))) = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovProsecutionChief
