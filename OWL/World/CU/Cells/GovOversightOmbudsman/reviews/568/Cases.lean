import OWL.World.CU.Cells.GovOversightOmbudsman.Encoding

/-!
# Cuba's ombudsman: the cases of review 568

Each case is a theorem that the kernel checks. Those on 13 March 2025 and
24 December 2026 were written from the text before the cell's `Encoding.lean`, `Cases.lean` and
`NOTES.md` were read; those on the earlier days after.
-/

namespace OWL.World.CU.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Whether the cell names a holder chosen in some way on a day. -/
def r568_office : Date → Bool :=
  fun d => (cell.fire d {}).2.isDetermined

/-- Whether something is said to stand in the way on a day. -/
def r568_open : Date → Bool :=
  fun d => (cell.fire d {}).2.stops.any (fun _ => true)

/-- Whether written law or a fact is said to be missing on a day. -/
def r568_missing : Date → Bool :=
  fun d => (cell.fire d {}).2.stops.any (fun b => b.isOpen)

/-- Whether a point is left to a person's judgment on a day. -/
def r568_judged : Date → Bool :=
  fun d => (cell.fire d {}).2.stops.any (fun b => b.isHuman)

/-- The first day of Ley 167. -/
def r568_system : Date := { year := 2025, month := 3, day := 13 }

/-- The day of this reading. -/
def r568_today : Date := { year := 2026, month := 12, day := 24 }

/-- The Constitution's first day. -/
def r568_first : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 83. -/
def r568_lastprosecutor : Date := { year := 2023, month := 5, day := 9 }

/-- The first day of Ley 160. -/
def r568_newprosecutor : Date := { year := 2023, month := 5, day := 10 }

/-- The first day of Ley 158. -/
def r568_newcomptroller : Date := { year := 2023, month := 5, day := 30 }

/-- The day before Ley 167. -/
def r568_lastgap : Date := { year := 2025, month := 3, day := 12 }

/-- After reading: article 61 leaves the procedure on complaints to a law, and the rules then in
force are not held, so the day is a gap and not a point for a person. -/
theorem r568_first_gap :
    r568_office r568_first = false ∧ r568_missing r568_first = true ∧
      r568_judged r568_first = false := by
  and_intros <;> rfl

/-- After reading: Ley 83 and its regulation are held and make no ombudsman, the Fiscalia
deciding by resolution; only the rules on complaints are missing. -/
theorem r568_lastprosecutor_gap :
    r568_office r568_lastprosecutor = false ∧ r568_missing r568_lastprosecutor = true ∧
      r568_judged r568_lastprosecutor = false := by
  and_intros <;> rfl

/-- After reading: the law on the Fiscalia changes, and what is missing does not. -/
theorem r568_newprosecutor_gap :
    r568_office r568_newprosecutor = false ∧ r568_missing r568_newprosecutor = true ∧
      r568_judged r568_newprosecutor = false := by
  and_intros <;> rfl

/-- After reading: the law on the Contraloria changes, and what is missing does not. -/
theorem r568_newcomptroller_gap :
    r568_office r568_newcomptroller = false ∧ r568_missing r568_newcomptroller = true ∧
      r568_judged r568_newcomptroller = false := by
  and_intros <;> rfl

/-- After reading: the last day whose rules on complaints are not held. -/
theorem r568_lastgap_gap :
    r568_office r568_lastgap = false ∧ r568_missing r568_lastgap = true ∧
      r568_judged r568_lastgap = false := by
  and_intros <;> rfl

/-- Ley 167 sends complaints to units inside each body and to one at the seat of the President
and the Government, articles 9 and 12: offices of the administration itself. -/
theorem r568_system_none : r568_office r568_system = false ∧ r568_open r568_system = false := by
  and_intros <;> rfl

/-- No law at the pin of this reading sets up the office, so the whole answer stays no rule. -/
theorem r568_today_none : r568_office r568_today = false ∧ r568_open r568_today = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightOmbudsman
