import OWL.World.CU.Cells.GovPowersConfidence.Encoding

/-!
# Cuba's confidence: the cases of review 626

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
The cases named `r626_after_` were written after them, and test more of what was read.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- No exceptional or disaster situation. -/
def r626calm : Local :=
  { exceptional := false }

/-- An exceptional situation lasts. -/
def r626exc : Local :=
  { exceptional := true }

/-- More than half of the votes cast. -/
def r626cast : Step :=
  .vote .legislature [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]

/-- The same, at a session with more than half of all the deputies. -/
def r626castQuorum : Step :=
  .vote .legislature [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- More than half of the valid votes. -/
def r626valid : Step :=
  .vote .legislature [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]

/-- The same, at a session with more than half of all the deputies. -/
def r626validQuorum : Step :=
  .vote .legislature [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- The Constitution of 1976 is held from 13 July 1992. -/
theorem r626_day_before_coverage :
    (cell.standard { year := 1992, month := 7, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution of 1976, articles 73 o) and 97: the Council of Ministers answers to the Assembly,
which revokes those it designates, so they leave office. -/
theorem r626_follows_first_day :
    (cell.standard { year := 1992, month := 7, day := 13 }).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- The same in 2005. -/
theorem r626_follows_2005 :
    (cell.standard { year := 2005, month := 6, day := 1 }).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- The same on the last day of the Constitution of 1976. -/
theorem r626_follows_last_day_of_1976 :
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- Constitution of 2019, articles 109 j), 136 and 142. -/
theorem r626_follows_first_day_of_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- Article 110 a): a simple majority. -/
theorem r626_majority_first_day_of_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x r626cast || Same.same x r626castQuorum ||
            Same.same x r626valid || Same.same x r626validQuorum))) =
      some (some true) := by
  and_intros <;> rfl

/-- Article 128 f): the President of the Republic proposes the revocation. -/
theorem r626_president_proposes_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x (.initiative [.actor .headOfState])))) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 134, articles 65 and 78: the same. -/
theorem r626_president_proposes_2021 :
    (cell.standard { year := 2021, month := 6, day := 1 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x (.initiative [.actor .headOfState])))) =
      some (some true) := by
  and_intros <;> rfl

/-- The same Constitution in December 2026. -/
theorem r626_follows_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- The same majority in December 2026. -/
theorem r626_majority_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x r626cast || Same.same x r626castQuorum ||
            Same.same x r626valid || Same.same x r626validQuorum))) =
      some (some true) := by
  and_intros <;> rfl

/-- The same proposal in December 2026. -/
theorem r626_president_proposes_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x (.initiative [.actor .headOfState])))) =
      some (some true) := by
  and_intros <;> rfl

/-- Constitution of 1976, article 101: a defence council directs the country in the states it names.
-/
theorem r626_exceptional_1993 :
    (cell.fire { year := 1993, month := 6, day := 1 } r626exc).2.value?.all
        (fun a => a.motion.isDetermined == false) = true := by
  and_intros <;> rfl

/-- Ley 75, article 25: the council is then the highest organ of state power. -/
theorem r626_exceptional_2005 :
    (cell.fire { year := 2005, month := 6, day := 1 } r626exc).2.value?.all
        (fun a => a.motion.isDetermined == false) = true := by
  and_intros <;> rfl

/-- Constitution of 2019, article 218: the council takes on the powers of the organs of the State.
-/
theorem r626_exceptional_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r626exc).2.value?.all
        (fun a => a.motion.isDetermined == false) = true := by
  and_intros <;> rfl

/-- The Constitution of 1976 names no one who may propose a revocation: the motion is left to a
person. -/
theorem r626_after_proposer_open_1992 :
    (cell.standard { year := 1992, month := 7, day := 13 }).2.value?.map
        (fun a => a.motion.stops.any (fun b => b.isHuman)) = some true := by
  and_intros <;> rfl

/-- The same on its last day. -/
theorem r626_after_proposer_open_2019 :
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map
        (fun a => a.motion.stops.any (fun b => b.isHuman)) = some true := by
  and_intros <;> rfl

/-- Constitution of 2019, article 110 c): the Assembly sits with more than half of the deputies. -/
theorem r626_after_quorum_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x r626castQuorum || Same.same x r626validQuorum))) =
      some (some true) := by
  and_intros <;> rfl

/-- The same quorum in December 2026. -/
theorem r626_after_quorum_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.motion.value?.map (fun s => s.any
          (fun x => Same.same x r626castQuorum || Same.same x r626validQuorum))) =
      some (some true) := by
  and_intros <;> rfl

/-- With no exceptional situation, a revoked Government leaves office. -/
theorem r626_after_ordinary_day_2005 :
    (cell.fire { year := 2005, month := 6, day := 1 } r626calm).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r626_after_ordinary_day_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r626calm).2.value?.map
        (fun a => a.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- The exceptional situation has its own branch the day before the Ley 75. -/
theorem r626_after_branch_1995 :
    (cell.fire { year := 1995, month := 2, day := 23 } r626exc).1 = "exceptional-situation" ∧
      (cell.fire { year := 1995, month := 2, day := 23 } r626exc).2.value?.map
          (fun a => a.follows.isDetermined) = some false := by
  and_intros <;> rfl

/-- It has its own branch on the first day of the Constitution of 2019. -/
theorem r626_after_branch_2019 :
    (cell.fire { year := 2019, month := 4, day := 10 } r626exc).1 = "exceptional-situation" ∧
      (cell.fire { year := 2019, month := 4, day := 10 } r626exc).2.value?.map
          (fun a => a.follows.isDetermined) = some false := by
  and_intros <;> rfl

/-- It has its own branch on the first day of the Ley 134. -/
theorem r626_after_branch_2021 :
    (cell.fire { year := 2021, month := 1, day := 22 } r626exc).1 = "exceptional-situation" ∧
      (cell.fire { year := 2021, month := 1, day := 22 } r626exc).2.value?.map
          (fun a => a.follows.isDetermined) = some false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersConfidence
