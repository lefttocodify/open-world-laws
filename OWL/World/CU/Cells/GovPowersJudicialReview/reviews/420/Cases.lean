import OWL.World.CU.Cells.GovPowersJudicialReview.Encoding

/-!
# Cuba's judicial review: the cases of review 420

Each case is a theorem that the kernel checks, written from the text before this revision's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. `NOTES.md` says what was not blind.
-/

namespace OWL.World.CU.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- Constitution, article 108 e): the National Assembly controls constitutionality. The
notApplicable cases compare with an outcome that cites it; its words and citation are not
compared. -/
def r420_a108 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-108", version := "2019-04-10",
    language := "es"
    quote := "ejercer el control de constitucionalidad sobre las leyes" }

/-- Whether the whole answer is `notApplicable`. -/
def r420_noCourt : Outcome Answer → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.notApplicable "the Assembly reviews" [r420_a108])

/-- The day before the Constitution came into force. -/
def r420_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r420_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 131/2019 starts, in the mirror. -/
def r420_assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- The last day before Ley 140/2021 is in force. -/
def r420_eve : Date := { year := 2021, month := 12, day := 31 }

/-- The day Ley 140/2021 is in force: its sixth final provision. -/
def r420_courtsLaw : Date := { year := 2022, month := 1, day := 1 }

/-- The last day before Ley 153/2022. -/
def r420_amparoEve : Date := { year := 2022, month := 7, day := 14 }

/-- The day Ley 153/2022 is in force: published, its sole final provision. -/
def r420_amparo : Date := { year := 2022, month := 7, day := 15 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r420_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with the Constitution. -/
theorem r420_day_before_the_constitution : (cell.standard r420_before).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The review the text gives is the National Assembly's, which is no court: article 108 e). -/
theorem r420_first_day_no_court : r420_noCourt (cell.standard r420_first).2 = true := by
  and_intros <;> rfl

/-- The same once Ley 131/2019 says how the Assembly does it, article 152. -/
theorem r420_assembly_law_no_court : r420_noCourt (cell.standard r420_assemblyLaw).2 = true := by
  and_intros <;> rfl

/-- The same on the last day before the courts law. -/
theorem r420_eve_no_court : r420_noCourt (cell.standard r420_eve).2 = true := by
  and_intros <;> rfl

/-- Ley 140/2021, article 13.1 a): whether its «disposiciones normativas» take in a law of the
Assembly is a point a person settles. -/
theorem r420_courts_law_left_to_a_person :
    (humanPoints (cell.standard r420_courtsLaw).2 == []) = false := by
  and_intros <;> rfl

/-- No text is missing on that day. -/
theorem r420_courts_law_nothing_missing : isPartial (cell.standard r420_courtsLaw).2 = false := by
  and_intros <;> rfl

/-- Nor on the day before Ley 153/2022, which did not yet exist. -/
theorem r420_amparo_eve_nothing_missing : isPartial (cell.standard r420_amparoEve).2 = false := by
  and_intros <;> rfl

/-- Ley 153/2022, article 6 b), keeps the declaration of unconstitutionality of laws out of the
amparo courts, and article 7 has courts decide where they see a contrary norm, without saying
whether they apply it. The point stays with a person. -/
theorem r420_amparo_left_to_a_person :
    (humanPoints (cell.standard r420_amparo).2 == []) = false := by
  and_intros <;> rfl

/-- The mirror holds Ley 153/2022 whole, so it is not missing. -/
theorem r420_amparo_nothing_missing : isPartial (cell.standard r420_amparo).2 = false := by
  and_intros <;> rfl

/-- The point is still open on a day after the last dated text the reader read. -/
theorem r420_a_day_in_2026_left_to_a_person :
    (humanPoints (cell.standard r420_today).2 == []) = false := by
  and_intros <;> rfl

/-- And nothing is missing on it. -/
theorem r420_a_day_in_2026_nothing_missing : isPartial (cell.standard r420_today).2 = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersJudicialReview
