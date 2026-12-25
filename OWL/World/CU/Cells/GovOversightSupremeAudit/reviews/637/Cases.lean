import OWL.World.CU.Cells.GovOversightSupremeAudit.Encoding

/-!
# Cuba's supreme audit body: the cases of review 637

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
The cases named `r637_after_` were written after them, and test more of what was read.
-/

namespace OWL.World.CU.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- Whether a step is the National Assembly's choice: an election, a decision, or a majority vote.
-/
def r637assembly : Step → Bool :=
  fun x =>
    Same.same x (.elect .legislature) ||
    Same.same x (.decision .legislature) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
      [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
      [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]) ||
    Same.same x (.vote .legislature
      [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]
      [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }])

/-- On an ordinary day, with the election made by the National Assembly. -/
def r637usual : Local :=
  { setting := .assembly }

/-- The Council of State is to elect in the Assembly's place. -/
def r637council : Local :=
  { setting := .council }

/-- An exceptional situation lasts. -/
def r637exc : Local :=
  { setting := .exceptional }

/-- The cell covers from 1 August 2009, the first day of the Ley 107. -/
theorem r637_day_before_coverage :
    (cell.standard { year := 2009, month := 7, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 107, article 40.1: the President of the Council of State proposes. -/
theorem r637_proposes_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a => a.appointment.nominate.value?.map
          (fun n => Same.same n (.only [.actor .headOfState]))) = some (some true) := by
  and_intros <;> rfl

/-- Constitution of 2019, article 128 f): the President of the Republic proposes. -/
theorem r637_proposes_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a => a.appointment.nominate.value?.map
          (fun n => Same.same n (.only [.actor .headOfState]))) = some (some true) := by
  and_intros <;> rfl

/-- Ley 158, article 44.1: the President of the Republic proposes. -/
theorem r637_proposes_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.appointment.nominate.value?.map
          (fun n => Same.same n (.only [.actor .headOfState]))) = some (some true) := by
  and_intros <;> rfl

/-- Ley 107, article 40.1: the National Assembly elects. -/
theorem r637_elects_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a =>
          a.appointment.appoint.value?.map (fun s => s.any r637assembly)) =
      some (some true) := by
  and_intros <;> rfl

/-- Constitution of 2019, article 109 f): the Assembly elects. -/
theorem r637_elects_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a =>
          a.appointment.appoint.value?.map (fun s => s.any r637assembly)) =
      some (some true) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r637_elects_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a =>
          a.appointment.appoint.value?.map (fun s => s.any r637assembly)) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 107, article 40.1: elected with no term. -/
theorem r637_no_term_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a =>
          a.appointment.term.value?.map (fun t => Same.same t.term none)) =
      some (some true) := by
  and_intros <;> rfl

/-- The Constitution of 2019 sets no term. -/
theorem r637_no_term_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a =>
          a.appointment.term.value?.map (fun t => Same.same t.term none)) =
      some (some true) := by
  and_intros <;> rfl

/-- No other body confirms the election. -/
theorem r637_no_confirmation_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a =>
          a.appointment.confirm.value?.map (fun s => Same.lists s [])) =
      some (some true) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r637_no_confirmation_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a =>
          a.appointment.confirm.value?.map (fun s => Same.lists s [])) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 107, article 5.1: the Contralor General accounts to the Assembly or the Council of State. -/
theorem r637_reports_assembly_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a =>
          a.reports.value?.map (fun l => l.any (fun x => Same.same x .legislature))) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 107, article 46.2: the Contralor General can cease, by the Assembly or the Council. -/
theorem r637_removable_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a => a.appointment.remove.value?.any (fun l => Same.sets l [])) = some false := by
  and_intros <;> rfl

/-- Ley 158, article 44.1: the Assembly may revoke. -/
theorem r637_removable_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.appointment.remove.value?.any (fun l => Same.sets l [])) = some false := by
  and_intros <;> rfl

/-- Where the Council of State elects in the Assembly's place, the Assembly takes no step. -/
theorem r637_council_2010 :
    (cell.fire { year := 2010, month := 6, day := 1 } r637council).2.value?.map
        (fun a => a.appointment.appoint.value?.any (fun s => s.any r637assembly)) = some false := by
  and_intros <;> rfl

/-- In an exceptional situation the National Defence Council takes on the powers of the organs of
the State: the answer is not that the Assembly elects. -/
theorem r637_exceptional_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r637exc).2.value?.map
        (fun a => a.appointment.appoint.value?.any (fun s => s.any r637assembly)) = some false := by
  and_intros <;> rfl

/-- Ley 107, article 33 d): the body also informs the President of the Council of State, the head of
state. -/
theorem r637_after_president_2009 :
    (cell.standard { year := 2009, month := 8, day := 1 }).2.value?.map
        (fun a =>
          a.reports.value?.map (fun l => l.any (fun x => Same.same x .headOfState))) =
      some (some true) := by
  and_intros <;> rfl

/-- From the Constitution of 2019 the place of the Council of State beside the Assembly is left to a
person. -/
theorem r637_after_recipients_open_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (fun a =>
          a.reports.stops.any (fun b => b.isHuman)) =
      some true := by
  and_intros <;> rfl

/-- The same on the last day of the Ley 107. -/
theorem r637_after_recipients_open_2023 :
    (cell.standard { year := 2023, month := 5, day := 29 }).2.value?.map
        (fun a =>
          a.reports.stops.any (fun b => b.isHuman)) =
      some true := by
  and_intros <;> rfl

/-- Ley 158, article 73: the Assembly. -/
theorem r637_after_assembly_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a =>
          a.reports.value?.map (fun l => l.any (fun x => Same.same x .legislature))) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 158, article 74: the President of the Republic. -/
theorem r637_after_president_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a =>
          a.reports.value?.map (fun l => l.any (fun x => Same.same x .headOfState))) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 158, article 78 a): the results also go to the Council of Ministers. -/
theorem r637_after_ministers_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a =>
          a.reports.value?.map (fun l => l.any (fun x => Same.same x .cabinet))) =
      some (some true) := by
  and_intros <;> rfl

/-- The Ley 158 drops the words that set no term, and sets none: no written rule. -/
theorem r637_after_term_silent_2023 :
    (cell.standard { year := 2023, month := 5, day := 30 }).2.value?.map
        (fun a =>
          Same.same a.appointment.term (.noRule ["x"] [])) =
      some true := by
  and_intros <;> rfl

/-- The election by the Council of State has a branch to 9 April 2019. -/
theorem r637_after_branch_council :
    (cell.fire { year := 2019, month := 4, day := 9 } r637council).1 = "elected-by-council" := by
  and_intros <;> rfl

/-- The exceptional situation has a branch from the first day of the Ley 158. -/
theorem r637_after_branch_exceptional :
    (cell.fire { year := 2023, month := 5, day := 30 } r637exc).1 = "exceptional-situation" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightSupremeAudit
