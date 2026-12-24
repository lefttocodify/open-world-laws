import OWL.World.CU.Cells.GovOversightSupremeAudit.Encoding

/-!
# Cuba's supreme audit body: the cases of review 497

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- 31 July 2009, the day before Law 107 of 2009 is approved and in force. -/
def r497_eve : Date := { year := 2009, month := 7, day := 31 }

/-- 1 August 2009, the day of Law 107. -/
def r497_first : Date := { year := 2009, month := 8, day := 1 }

/-- A day in 2015, before the Constitution of 2019. -/
def r497_in2015 : Date := { year := 2015, month := 6, day := 1 }

/-- A day in 2021: the Constitution of 2019, the law of the President and Law 107. -/
def r497_in2021 : Date := { year := 2021, month := 6, day := 1 }

/-- 30 May 2023, the day the mirror dates Law 158. -/
def r497_new : Date := { year := 2023, month := 5, day := 30 }

/-- A day in 2024. -/
def r497_in2024 : Date := { year := 2024, month := 6, day := 1 }

/-- An ordinary day, the National Assembly electing. -/
def r497_assembly : Local := { setting := .assembly }

/-- The Council of State in the place of the Assembly. -/
def r497_council : Local := { setting := .council }

/-- An exceptional or disaster situation. -/
def r497_exceptional : Local := { setting := .exceptional }

/-- The day before is outside the cell. -/
theorem r497_before_the_law :
    (cell.standard r497_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Elected by the National Assembly, with no one to confirm. -/
theorem r497_first_day_election :
    (cell.fire r497_first r497_assembly).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.fire r497_first r497_assembly).2.value?.map
      (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- «Sin sujeción a término»: no term, no age and no limit. -/
theorem r497_no_term :
    (cell.fire r497_first r497_assembly).2.value?.map (·.appointment.term.value?) =
      some (some { term := none }) := by
  and_intros <;> rfl

/-- Article 5.1 of Law 107: the account is given to the Assembly. -/
theorem r497_reports_to_the_assembly_2009 :
    (cell.fire r497_first r497_assembly).2.value?.map (fun a =>
      a.reports.value?.map (fun s => s.any (fun x => x == .legislature))) = some (some true) := by
  and_intros <;> rfl

/-- Articles 46.1 d) and 46.2: there is a way to remove the holder. -/
theorem r497_removable_2015 :
    (cell.fire r497_in2015 r497_assembly).2.value?.map
      (·.appointment.remove.isDetermined) = some true ∧
    ((cell.fire r497_in2015 r497_assembly).2.value?.map (·.appointment.remove.value?) !=
      some (some [])) = true := by
  and_intros <;> rfl

/-- The ninth special provision of Law 107 leaves this to special legislation and to the Defence
Council: something stays open. -/
theorem r497_exceptional_2015 :
    isPartial (cell.fire r497_in2015 r497_exceptional).2 = true := by
  and_intros <;> rfl

/-- Article 128 f) of the Constitution of 2019: the President of the Republic proposes. -/
theorem r497_proposal_2021 :
    (cell.fire r497_in2021 r497_assembly).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) := by
  and_intros <;> rfl

/-- Article 109 f): the Assembly elects. -/
theorem r497_election_2021 :
    (cell.fire r497_in2021 r497_assembly).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) := by
  and_intros <;> rfl

/-- Article 122 k): between sessions the Council of State may only suspend the Contralor General, so
the Assembly still elects. -/
theorem r497_council_cannot_elect_2021 :
    (cell.fire r497_in2021 r497_council).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) := by
  and_intros <;> rfl

/-- Article 44.1 of Law 158: on the proposal of the President of the Republic. -/
theorem r497_proposal_2023 :
    (cell.fire r497_new r497_assembly).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) := by
  and_intros <;> rfl

/-- Elected by the Assembly, with no one to confirm. -/
theorem r497_election_2023 :
    (cell.fire r497_new r497_assembly).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.fire r497_new r497_assembly).2.value?.map
      (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- Articles 73 and 74 of Law 158: to the Assembly and to the President. -/
theorem r497_reports_to_both_2023 :
    (cell.fire r497_new r497_assembly).2.value?.map (fun a =>
      a.reports.value?.map (fun s => s.any (fun x => x == .legislature))) = some (some true) ∧
    (cell.fire r497_new r497_assembly).2.value?.map (fun a =>
      a.reports.value?.map (fun s => s.any (fun x => x == .headOfState))) = some (some true) := by
  and_intros <;> rfl

/-- Article 44.1 of Law 158: only the Assembly elects and removes; the Council of State suspends. -/
theorem r497_council_cannot_elect_2024 :
    (cell.fire r497_in2024 r497_council).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) := by
  and_intros <;> rfl

/-- The second special provision of Law 158 and article 218 of the Constitution: something stays
open. -/
theorem r497_exceptional_2024 :
    isPartial (cell.fire r497_in2024 r497_exceptional).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightSupremeAudit
