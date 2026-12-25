import OWL.World.CU.Cells.CivicCandidacyIndependent.Encoding

/-!
# Cuba's independent candidacy: the cases of review 639

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
The cases named `r639_after_` were written after them, and test more of what was read.
-/

namespace OWL.World.CU.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- Constitution of 2019, article 103: the Assembly is the only chamber. -/
def r639single : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- An office that no election by the voters fills. Two such answers mean the same whatever each
says and cites. -/
def r639none : Outcome Standing :=
  .notApplicable "no election by the voters" [r639single]

/-- A seat that the electors fill. -/
def r639voters : Local :=
  { college := false }

/-- A vacant seat that the municipal delegates fill as an electoral college. -/
def r639college : Local :=
  { college := true }

/-- The cell covers from 2 November 1992, the first day of the Ley 72. -/
theorem r639_day_before_coverage :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 72, articles 86 and 92: any citizen with electoral rights may be proposed as a candidate,
and the municipal assembly nominates. No party is needed. -/
theorem r639_deputy_1992 :
    (cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s .partyOnly)) =
      some false := by
  and_intros <;> rfl

/-- The same on the last day of the Ley 72. -/
theorem r639_deputy_last_day_72 :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s .partyOnly)) =
      some false := by
  and_intros <;> rfl

/-- Ley 127, articles 180 and 196: the same from its first day. -/
theorem r639_deputy_127 :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s .partyOnly)) =
      some false := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r639_deputy_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s .partyOnly)) =
      some false := by
  and_intros <;> rfl

/-- The voters elect no head of state: the Assembly elects. -/
theorem r639_president_1992 :
    (cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
        (fun a => Same.same a.headOfState r639none) =
      some true := by
  and_intros <;> rfl

/-- The voters elect no head of state: the Assembly elects. -/
theorem r639_president_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => Same.same a.headOfState r639none) =
      some true := by
  and_intros <;> rfl

/-- The voters elect no head of state: the Assembly elects. -/
theorem r639_president_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => Same.same a.headOfState r639none) =
      some true := by
  and_intros <;> rfl

/-- The voters elect no head of state: the Assembly elects. -/
theorem r639_president_college_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r639college).2.value?.map
        (fun a => Same.same a.headOfState r639none) =
      some true := by
  and_intros <;> rfl

/-- The Assembly has one chamber. -/
theorem r639_upper_1992 :
    (cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
        (fun a => Same.same a.upperChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The Assembly has one chamber. -/
theorem r639_upper_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => Same.same a.upperChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The Assembly has one chamber. -/
theorem r639_upper_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => Same.same a.upperChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The Assembly has one chamber. -/
theorem r639_upper_college_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r639college).2.value?.map
        (fun a => Same.same a.upperChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- A person without a party may stand: the municipal assembly nominates, no deposit is written,
the national candidacy commission may leave a person out on its own judgment, and the electoral
body checks the requirements. -/
def r639open : Standing :=
  .independent
    (.determined [.actor (.other "Asamblea Municipal del Poder Popular")] [r639single])
    (.noRule ["not compared"] [])
    (.determined
      [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
      [r639single])

/-- Ley 72, articles 68, 86, 88 and 92, in full. -/
theorem r639_after_standing_1992 :
    (cell.standard { year := 1992, month := 11, day := 2 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s r639open)) =
      some (some true) := by
  and_intros <;> rfl

/-- The same under the Constitution of 2019, with the Ley 72 still in force. -/
theorem r639_after_standing_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s r639open)) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 127, from its first day. -/
theorem r639_after_standing_2019_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s r639open)) =
      some (some true) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r639_after_standing_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.lowerChamber.value?.map (fun s => Same.same s r639open)) =
      some (some true) := by
  and_intros <;> rfl

/-- A seat the electoral college fills: the voters do not elect it. -/
theorem r639_after_college_1992 :
    (cell.fire { year := 1992, month := 11, day := 2 } r639college).2.value?.map
        (fun a => Same.same a.lowerChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The same on the last day of the Ley 72. -/
theorem r639_after_college_2019 :
    (cell.fire { year := 2019, month := 7, day := 12 } r639college).2.value?.map
        (fun a => Same.same a.lowerChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r639_after_college_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r639college).2.value?.map
        (fun a => Same.same a.lowerChamber r639none) =
      some true := by
  and_intros <;> rfl

/-- The vacant seat has a branch of its own. -/
theorem r639_after_branch_college :
    (cell.fire { year := 2019, month := 7, day := 13 } r639college).1 = "vacant-seat" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCandidacyIndependent
