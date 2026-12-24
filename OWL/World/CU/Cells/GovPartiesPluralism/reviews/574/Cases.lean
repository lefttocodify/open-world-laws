import OWL.World.CU.Cells.GovPartiesPluralism.Encoding

/-!
# Cuba's party pluralism: the cases of review 574

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

def r574_headline : Date → Option (Option Pluralism) :=
  fun d => (cell.standard d).2.value?.map fun n => n.headline.value?

def r574_effective : Date → Option (Option Pluralism) :=
  fun d => (cell.standard d).2.value?.map fun n => n.effective.value?

def r574_found : Date → Kind → Option Bool :=
  fun d k => (cell.standard d).2.value?.map fun n => (n.conditions k).isFound

/-- The cell starts with the Constitution of 2019: the day before is outside it. -/
theorem r574_before_constitution :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- From the Constitution's first day, article 5 names one party. -/
theorem r574_first_day :
    r574_headline { year := 2019, month := 4, day := 10 } = some (some .single) ∧
    r574_effective { year := 2019, month := 4, day := 10 } = some (some .single) := by
  and_intros <;> rfl

/-- The Ley Electoral of 2019 adds no party. -/
theorem r574_electoral_law :
    r574_headline { year := 2019, month := 7, day := 13 } = some (some .single) ∧
    r574_effective { year := 2019, month := 7, day := 13 } = some (some .single) := by
  and_intros <;> rfl

/-- The last day of the Penal Code of 1987. -/
theorem r574_eve_penal_code :
    r574_headline { year := 2022, month := 11, day := 28 } = some (some .single) ∧
    r574_effective { year := 2022, month := 11, day := 28 } = some (some .single) := by
  and_intros <;> rfl

/-- The first day of the Penal Code of 2022. -/
theorem r574_penal_code :
    r574_headline { year := 2022, month := 11, day := 29 } = some (some .single) ∧
    r574_effective { year := 2022, month := 11, day := 29 } = some (some .single) := by
  and_intros <;> rfl

/-- The reform of 2025 changes article 127 only. -/
theorem r574_reform :
    r574_headline { year := 2025, month := 7, day := 18 } = some (some .single) ∧
    r574_effective { year := 2025, month := 7, day := 18 } = some (some .single) := by
  and_intros <;> rfl

/-- A day late in 2026. -/
theorem r574_late_2026 :
    r574_headline { year := 2026, month := 12, day := 1 } = some (some .single) ∧
    r574_effective { year := 2026, month := 12, day := 1 } = some (some .single) := by
  and_intros <;> rfl

/-- Article 5 makes the one party the leading force of society and the State. -/
theorem r574_leading_party_is_found :
    r574_found { year := 2019, month := 4, day := 10 } .leadingParty = some true ∧
    r574_found { year := 2026, month := 12, day := 1 } .leadingParty = some true := by
  and_intros <;> rfl

/-- No text read makes a party belong to a front or a coalition. -/
theorem r574_no_compulsory_front :
    r574_found { year := 2019, month := 4, day := 10 } .compulsoryFront = some false ∧
    r574_found { year := 2026, month := 12, day := 1 } .compulsoryFront = some false := by
  and_intros <;> rfl

/-- Every kind on the checklist is accounted for, in its order. -/
theorem r574_every_kind_is_accounted_for :
    (cell.standard { year := 2026, month := 12, day := 1 }).2.value?.map
        (fun n => n.accounted.map fun p => p.1) =
      some [.requiredIdeology, .leadingParty, .bannedKinds, .compulsoryFront,
        .registrationThreshold, .dissolutionGrounds, .emergencySuspension] := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPartiesPluralism
