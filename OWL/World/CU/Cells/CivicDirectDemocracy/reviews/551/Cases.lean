import OWL.World.CU.Cells.CivicDirectDemocracy.Encoding

/-!
# Cuba's direct democracy: the cases of review 551

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- The Constitution of 2019 is in force from 10 April 2019, its publication. -/
theorem r551_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, articles 164 k) and 227 f): what voters propose goes to the Assembly, and no text
sends it to the voters without the Assembly. -/
theorem r551_no_initiative_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.initiative (.noRule ["a way to force a vote"] [])) =
      some true := by
  and_intros <;> rfl

/-- Ley 131, article 214, lists who may ask for a referendum, and Constitution, article 108 v), who
calls it: no text lets voters force one on a law. -/
theorem r551_no_referendum_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.referendum (.noRule ["a way to force a vote"] [])) =
      some true := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r551_no_referendum_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.referendum (.noRule ["a way to force a vote"] [])) =
      some true := by
  and_intros <;> rfl

/-- Constitution, article 164 k): at least ten thousand electors have the initiative of laws. -/
theorem r551_agenda_signatures_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 10000))) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r551_agenda_signatures_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 10000))) := by
  and_intros <;> rfl

/-- No text read sets a time to gather the signatures. -/
theorem r551_agenda_period_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => Same.same v.period (.noRule ["a time to sign"] []))) =
      some (some true) := by
  and_intros <;> rfl

/-- Constitution, article 227 f): a reform of the Constitution takes fifty thousand electors. -/
theorem r551_reform_signatures_first_day :
    (cell.fire { year := 2019, month := 4, day := 10 }
        { reform := true, rejectedBefore := false, exceptional := false }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 50000))) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r551_reform_signatures_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := true, rejectedBefore := false, exceptional := false }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 50000))) := by
  and_intros <;> rfl

/-- Constitution, articles 226 and 228: the Assembly adopts a reform before any referendum, so
voters cannot by themselves put their own amendment to the voters. -/
theorem r551_reform_no_initiative_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := true, rejectedBefore := false, exceptional := false }).2.value?.map
      (fun a => Same.same a.initiative (.noRule ["a way to force a vote"] [])) =
      some true := by
  and_intros <;> rfl

/-- Constitution, article 228: some reforms need a referendum, whoever proposes them. -/
theorem r551_mandatory_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => a.mandatory.value?.map (fun l => l.any (fun _ => true))) =
      some (some true) := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r551_mandatory_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.mandatory.value?.map (fun l => l.any (fun _ => true))) =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 131, article 248.2: a request of reform that was rejected is not taken up again, so the
voters cannot force that vote. -/
theorem r551_reform_rejected_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := true, rejectedBefore := true, exceptional := false }).2.value?.map
      (fun a => a.agenda.isDetermined) =
      some false := by
  and_intros <;> rfl

/-- Before Ley 131, from 10 April 2019, no text read holds an earlier rejection against the
voters. -/
theorem r551_rejected_before_law_131 :
    (cell.fire { year := 2019, month := 4, day := 10 }
        { reform := true, rejectedBefore := true, exceptional := false }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 50000))) := by
  and_intros <;> rfl

/-- Article 248.2 is about requests of reform: an earlier rejection does not touch a bill. -/
theorem r551_rejected_bill_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := false, rejectedBefore := true, exceptional := false }).2.value?.map
      (fun a => a.agenda.value?.map (fun v => v.signatures.value?)) =
      some (some (some (.number 10000))) := by
  and_intros <;> rfl

/-- Ley 131, article 236: the Assembly ceases its functions in these situations, so whether it must
take a bill up is not settled. -/
theorem r551_exceptional_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := false, rejectedBefore := false, exceptional := true }).2.value?.map
      (fun a => a.agenda.isDetermined) =
      some false := by
  and_intros <;> rfl

/-- Ley 131, article 236.2: no constituent power is exercised in these situations. -/
theorem r551_exceptional_reform_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 }
        { reform := true, rejectedBefore := false, exceptional := true }).2.value?.map
      (fun a => a.agenda.isDetermined) =
      some false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicDirectDemocracy
