import OWL.World.CU.Cells.GovHeadOfStateRemoval.Encoding

/-!
# Cuba's head of state removal: the cases of review 540

Each case is a theorem that the kernel checks, written from the text. The cases named `r540_after_`
were written after the cell's `Encoding.lean` was read. The others were written before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- Ley 136, article 18: the Assembly declares the incapacity, by the absolute majority of its
deputies. -/
def declared : Removal :=
  .forCause [.vote .legislature
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]

/-- The Constitution of 2019 is in force from 10 April 2019, its publication. -/
theorem r540_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, articles 101 c) and 109 j): the text speaks of the removal from its first day. -/
theorem r540_spoken_on_the_first_day :
    ¬ ((cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => (a.ways.isDetermined, a.ways.stops)) = some (false, [])) := by
  decide +kernel

/-- Ley 135, articles 59 to 63: the removal is not ruled out. -/
theorem r540_a_way_under_the_recall_law :
    (cell.standard { year := 2020, month := 12, day := 23 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [])) =
      some (some false) := by
  and_intros <;> rfl

/-- From 24 December 2020 the revocation stands beside the declaration of incapacity. -/
theorem r540_recall_beside_incapacity :
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [declared])) =
      some (some false) := by
  and_intros <;> rfl

/-- No text read gives that declaration on the day before. -/
theorem r540_no_incapacity_way_before :
    (cell.standard { year := 2020, month := 12, day := 23 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => w.any (fun r => Same.same r declared))) =
      some (some false) := by
  and_intros <;> rfl

/-- Both ways stand in December 2026. -/
theorem r540_recall_beside_incapacity_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [declared])) =
      some (some false) := by
  and_intros <;> rfl

/-- Constitution, article 218: in exceptional and disaster situations the National Defence Council
takes on the powers of the organs of the State. -/
theorem r540_exceptional_spoken_to :
    ¬ ((cell.fire { year := 2026, month := 12, day := 24 } { exceptional := true }).2.value?.map
      (fun a => (a.ways.isDetermined, a.ways.stops)) = some (false, [])) := by
  decide +kernel

/-- So the Assembly's way is not the answer while one lasts. -/
theorem r540_exceptional_differs_2019 :
    ¬ ((cell.fire { year := 2019, month := 6, day := 1 } { exceptional := true }).2.value?.map
      (fun a => (cell.standard { year := 2019, month := 6, day := 1 }).2.value?.map
        (fun x => Same.same a.ways x.ways)) =
      some (some true)) := by
  decide +kernel

/-- The same in December 2026: Ley 131, article 236.1, has the Assembly cease its functions. -/
theorem r540_exceptional_differs_2026 :
    ¬ ((cell.fire { year := 2026, month := 12, day := 24 } { exceptional := true }).2.value?.map
      (fun a => (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun x => Same.same a.ways x.ways)) =
      some (some true)) := by
  decide +kernel

/-- Written after the encoding. More than half of all the deputies: the quorum of article 110 c)
of the Constitution, and the absolute majority of the deputies who make up the Assembly. -/
def seated : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Written after the encoding. More than half of the valid votes, as articles 60.2, 62.2 and 63.2
of Ley 135 ask. -/
def tally : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- Written after the encoding. Ley 135: a third of the deputies promote the revocation (articles 9
and 59), and three votes of the Assembly follow: to open it (article 60.2), whether it proceeds
(article 62.2) and the last, by secret ballot (article 63.2). The commission of article 61 is the
Assembly's own, and no step. -/
def recalled : Removal :=
  .forCause
    [.initiative [.members .legislature
        (.share { share := { num := 1, den := 3 }, base := .allMembers, bound := .atLeast })],
      .vote .legislature [tally] [seated],
      .vote .legislature [tally] [seated],
      .vote .legislature [tally] [seated]]

/-- Written after the encoding. Ley 136, article 18, with the quorum of article 110 c) of the
Constitution. -/
def unfit : Removal :=
  .forCause [.vote .legislature [seated] [seated]]

/-- Written after the encoding. On 23 December 2020 there is the revocation only. -/
theorem r540_after_revocation_only :
    (cell.standard { year := 2020, month := 12, day := 23 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [recalled])) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. From 24 December 2020 the revocation keeps its steps. -/
theorem r540_after_revocation :
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => w.any (fun r => Same.same r recalled))) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. From 24 December 2020 the Assembly may declare the incapacity. -/
theorem r540_after_incapacity :
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => w.any (fun r => Same.same r unfit))) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. Those are then the two ways, and there is no other. -/
theorem r540_after_two_ways :
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [recalled, unfit])) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. The same two ways in December 2026. -/
theorem r540_after_two_ways_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.ways.value?.map (fun w => Same.sets w [recalled, unfit])) =
      some (some true) := by
  and_intros <;> rfl

/-- Written after the encoding. Article 109 of the Constitution leaves the procedure to the law,
and no law set it for the President before Ley 135: on the first day covered the point is left to
a person. -/
theorem r540_after_open_2019 :
    ((cell.standard { year := 2019, month := 4, day := 10 }).2.isDetermined,
      (cell.standard { year := 2019, month := 4, day := 10 }).2.stops.any (fun b => b.isHuman)) =
      (false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. It is still left to a person on 22 December 2020. -/
theorem r540_after_open_before_ley_135 :
    ((cell.standard { year := 2020, month := 12, day := 22 }).2.isDetermined,
      (cell.standard { year := 2020, month := 12, day := 22 }).2.stops.any (fun b => b.isHuman)) =
      (false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. During an exceptional situation, with the revocation otherwise
settled, the point is left to a person. -/
theorem r540_after_exceptional_2020 :
    ((cell.fire { year := 2020, month := 12, day := 23 }
          { exceptional := true }).2.isDetermined,
      (cell.fire { year := 2020, month := 12, day := 23 }
          { exceptional := true }).2.stops.any (fun b => b.isHuman)) =
      (false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. The same in December 2026. -/
theorem r540_after_exceptional_2026 :
    ((cell.fire { year := 2026, month := 12, day := 24 }
          { exceptional := true }).2.isDetermined,
      (cell.fire { year := 2026, month := 12, day := 24 }
          { exceptional := true }).2.stops.any (fun b => b.isHuman)) =
      (false, true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateRemoval
