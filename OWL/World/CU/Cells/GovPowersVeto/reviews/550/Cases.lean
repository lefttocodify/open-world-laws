import OWL.World.CU.Cells.GovPowersVeto.Encoding

/-!
# Cuba's veto: the cases of review 550

Each case is a theorem that the kernel checks, written from the text. The cases named `r550_after_`
were written after the cell's `Encoding.lean` was read. The others were written before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- Constitution, article 128 d): the President of the Republic endorses the laws and orders their
publication. -/
def r550_duty : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "refrendar las leyes que emita la Asamblea Nacional del Poder Popular y disponer su \
      publicación en la Gaceta Oficial de la República" }

/-- The Constitution of 2019 is in force from 10 April 2019, its publication. -/
theorem r550_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, article 128 d): the laws are endorsed and published, and no text gives a power to
refuse or return one. -/
theorem r550_no_veto_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (fun a => a.kinds.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- With no veto there is nothing to override. -/
theorem r550_no_override_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.override (.notApplicable "no veto" [r550_duty])) =
      some true := by
  and_intros <;> rfl

/-- Article 128 d) sends to the law, and no text read sets a time on the first day. -/
theorem r550_time_open_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => a.time.isDetermined) = some false := by
  and_intros <;> rfl

/-- Nor on the day before Ley 131. -/
theorem r550_time_open_before_law_131 :
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map
      (fun a => a.time.isDetermined) = some false := by
  and_intros <;> rfl

/-- Still no veto in December 2026. -/
theorem r550_no_veto_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => a.kinds.value?) = some (some []) := by
  and_intros <;> rfl

/-- And nothing to override. -/
theorem r550_no_override_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.override (.notApplicable "no veto" [r550_duty])) =
      some true := by
  and_intros <;> rfl

/-- Written after the encoding. Until 15 January 2020 no text sets a time, which is no rule. -/
theorem r550_after_no_time_before_law_131 :
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map
      (fun a => Same.same a.time (.noRule ["the time to endorse a law"] [])) =
      some true := by
  and_intros <;> rfl

/-- Written after the encoding. Ley 131, article 151.1, gives thirty "días hábiles" and does not
say whether Saturdays count: the time is left to a person from 16 January 2020. -/
theorem r550_after_days_open_2020 :
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map
      (fun a => (a.time.isDetermined, a.time.stops.any (fun b => b.isHuman))) =
      some (false, true) := by
  and_intros <;> rfl

/-- Written after the encoding. Ley 136, article 46.1, says no more about which days they are. -/
theorem r550_after_days_open_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => (a.time.isDetermined, a.time.stops.any (fun b => b.isHuman))) =
      some (false, true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersVeto
