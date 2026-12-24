import OWL.World.CU.Cells.GovPowersConfidence.Encoding

/-!
# Cuba's confidence: the cases of review 541

Each case is a theorem that the kernel checks, written from the text. The cases named `r541_after_`
were written after the cell's `Encoding.lean` was read. The others were written before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- The regulations of the Assembly of 1996 are in force from 27 December 1996. -/
theorem r541_day_before_coverage :
    (cell.standard { year := 1996, month := 12, day := 26 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 75, article 25: the National Defence Council leads the country, and gains no motion. -/
theorem r541_exceptional_no_motion_2002 :
    (cell.fire { year := 2005, month := 6, day := 1 } { exceptional := true }).2.value?.map
      (fun a => a.motion.isDetermined) = some false := by
  and_intros <;> rfl

/-- Ley 131, article 236.1: the Assembly ceases its functions in these situations. -/
theorem r541_exceptional_no_motion_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } { exceptional := true }).2.value?.map
      (fun a => a.motion.isDetermined) = some false := by
  and_intros <;> rfl

/-- So no consequence is settled. -/
theorem r541_exceptional_nothing_follows_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } { exceptional := true }).2.value?.map
      (fun a => a.follows.isDetermined) = some false := by
  and_intros <;> rfl

/-- Written after the encoding. Constitution, article 128 f): the President of the Republic, the
head of state by article 125, proposes the revocation. -/
def proposed : Step :=
  .initiative [.actor .headOfState]

/-- Written after the encoding. The Assembly's vote with a simple majority read over the votes cast,
and the quorum of article 110 c). -/
def onCast : Step :=
  .vote .legislature
    [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- Written after the encoding. The same vote with the majority read over the valid votes. The
words "simple majority" do not say which of the two, and the cases below take either. -/
def onValid : Step :=
  .vote .legislature
    [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- Written after the encoding. From 10 April 2019: the President proposes and the Assembly votes
(Constitution, articles 109 j), 110 and 128 f)). -/
theorem r541_after_steps_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => a.motion.value?.map
        (fun s => Same.sets s [proposed, onCast] || Same.sets s [proposed, onValid])) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. The same two steps in December 2026 (Ley 134, articles 65 and
78). -/
theorem r541_after_steps_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.motion.value?.map
        (fun s => Same.sets s [proposed, onCast] || Same.sets s [proposed, onValid])) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. The revocation itself ends the office. -/
theorem r541_after_follows :
    ((cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.follows.value?.map (fun c => Same.same c .resign)),
      (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.follows.value?.map (fun c => Same.same c .resign))) =
      (some (some true), some (some true)) := by
  and_intros <;> rfl

/-- Written after the encoding. On the first day covered the Constitution of 1976 is not held: both
parts are open for want of a text, not absent. -/
theorem r541_after_gap_1996 :
    (cell.standard { year := 1996, month := 12, day := 27 }).2.value?.map
      (fun a => (a.motion.isDetermined, a.motion.stops.any (fun b => b.isOpen),
        a.follows.isDetermined, a.follows.stops.any (fun b => b.isOpen))) =
      some (false, true, false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. It is still so on 9 April 2019. -/
theorem r541_after_gap_2019 :
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map
      (fun a => (a.motion.isDetermined, a.motion.stops.any (fun b => b.isOpen),
        a.follows.isDetermined, a.follows.stops.any (fun b => b.isOpen))) =
      some (false, true, false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. An exceptional situation leaves a point to a person that an ordinary
day of 2005 does not. -/
theorem r541_after_exceptional_2005 :
    ((cell.fire { year := 2005, month := 6, day := 1 } { exceptional := true }).2.value?.map
        (fun a => (a.motion.stops.any (fun b => b.isHuman),
          a.follows.stops.any (fun b => b.isHuman))),
      (cell.standard { year := 2005, month := 6, day := 1 }).2.value?.map
        (fun a => (a.motion.stops.any (fun b => b.isHuman),
          a.follows.stops.any (fun b => b.isHuman)))) =
      (some (true, true), some (false, false)) := by
  and_intros <;> rfl

/-- Written after the encoding. The same under the Constitution of 2019, article 218. -/
theorem r541_after_exceptional_2019 :
    (cell.fire { year := 2019, month := 4, day := 10 } { exceptional := true }).2.value?.map
      (fun a => (a.motion.stops.any (fun b => b.isHuman),
        a.follows.stops.any (fun b => b.isHuman))) =
      some (true, true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersConfidence
