import OWL.World.CU.Cells.GovEmergencyPowers.Encoding

/-!
# Cuba's emergency powers: the cases of review 650

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The classes are those of the cell's
`Local.lean`, which the reading allows. The one case whose name has `after_reading` was
written after those three files were read.
-/

namespace OWL.World.CU.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

def r650_emergency : Local :=
  { situation := .emergency, child := false, foreigner := false }

def r650_mobilisation : Local :=
  { situation := .mobilisation, child := false, foreigner := false }

def r650_disaster : Local :=
  { situation := .disaster, child := false, foreigner := false }

def r650_child : Local :=
  { situation := .emergency, child := true, foreigner := false }

def r650_foreigner : Local :=
  { situation := .emergency, child := false, foreigner := true }

def r650_head : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a =>
    a.declare.value? == some [.decision .headOfState])

def r650_another : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a =>
    a.declare.value?.any (fun s => s != [.decision .headOfState]))

def r650_again : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a =>
    a.renew.value? == some [.decision .headOfState])

def r650_open : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a => !a.lasts.isDetermined)

def r650_endless : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a => a.longest.value? == some none)

def r650_rights : Date → Local → Option (Option (Among Right)) :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.rights.value?)

def r650_listed : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a => a.rights.isDetermined)

/-- Ley 75 article 21: the President of the Council of State declares it, alone. -/
theorem r650_declared_first_day :
    r650_head { year := 1995, month := 2, day := 24 } r650_emergency = true := by
  and_intros <;> rfl

/-- The same in 1996: the Assembly is told and does not approve. -/
theorem r650_declared_1996 :
    r650_head { year := 1996, month := 6, day := 1 } r650_emergency = true := by
  and_intros <;> rfl

/-- The same on the last day of the Constitution of 1976. -/
theorem r650_declared_last_day_of_1976 :
    r650_head { year := 2019, month := 4, day := 9 } r650_emergency = true := by
  and_intros <;> rfl

/-- Article 128 k): the President of the Republic declares it. -/
theorem r650_declared_first_day_of_2019 :
    r650_head { year := 2019, month := 4, day := 10 } r650_emergency = true := by
  and_intros <;> rfl

/-- The same today, and no body approves. -/
theorem r650_declared_today :
    r650_head { year := 2026, month := 12, day := 24 } r650_emergency = true := by
  and_intros <;> rfl

/-- The declaration sets its own term, and no text a longest. -/
theorem r650_no_length_1996 :
    r650_open { year := 1996, month := 6, day := 1 } r650_emergency = true := by
  and_intros <;> rfl

/-- The same today. -/
theorem r650_no_length_today :
    r650_open { year := 2021, month := 6, day := 1 } r650_emergency = true ∧
    r650_open { year := 2026, month := 12, day := 24 } r650_emergency = true := by
  and_intros <;> rfl

/-- Ley 75 article 23: the same officer may extend it. -/
theorem r650_extended_by_the_same_1996 :
    r650_again { year := 1996, month := 6, day := 1 } r650_emergency = true ∧
    r650_again { year := 2019, month := 4, day := 9 } r650_emergency = true := by
  and_intros <;> rfl

/-- No text limits the extensions. -/
theorem r650_no_longest_1996 :
    r650_endless { year := 1996, month := 6, day := 1 } r650_emergency = true := by
  and_intros <;> rfl

/-- Ley 75 article 10 lists the rights. -/
theorem r650_rights_listed_1996 :
    r650_listed { year := 1996, month := 6, day := 1 } r650_emergency = true := by
  and_intros <;> rfl

/-- Ley 75 article 18: the Council of State decrees it, not its President. -/
theorem r650_mobilisation_1996 :
    r650_another { year := 1996, month := 6, day := 1 } r650_mobilisation = true := by
  and_intros <;> rfl

/-- Article 128 k): the President of the Republic. -/
theorem r650_mobilisation_today :
    r650_head { year := 2021, month := 6, day := 1 } r650_mobilisation = true ∧
    r650_head { year := 2026, month := 12, day := 24 } r650_mobilisation = true := by
  and_intros <;> rfl

/-- No text sets how long it lasts. -/
theorem r650_mobilisation_no_length :
    r650_open { year := 1996, month := 6, day := 1 } r650_mobilisation = true ∧
    r650_open { year := 2026, month := 12, day := 24 } r650_mobilisation = true := by
  and_intros <;> rfl

/-- Article 10 speaks of every exceptional situation. -/
theorem r650_mobilisation_rights_1996 :
    r650_rights { year := 1996, month := 6, day := 1 } r650_mobilisation =
      r650_rights { year := 1996, month := 6, day := 1 } r650_emergency := by
  and_intros <;> rfl

/-- Article 128 k) and Ley 136 article 61: the President declares it. -/
theorem r650_disaster_today :
    r650_head { year := 2021, month := 6, day := 1 } r650_disaster = true ∧
    r650_head { year := 2026, month := 12, day := 24 } r650_disaster = true := by
  and_intros <;> rfl

/-- The code of children does not change who declares. -/
theorem r650_child_same_declaration :
    r650_head { year := 2026, month := 12, day := 24 } r650_child = true ∧
    r650_open { year := 2026, month := 12, day := 24 } r650_child = true := by
  and_intros <;> rfl

/-- The law of foreigners does not change who declares. -/
theorem r650_foreigner_same_declaration :
    r650_head { year := 2026, month := 12, day := 24 } r650_foreigner = true ∧
    r650_open { year := 2026, month := 12, day := 24 } r650_foreigner = true := by
  and_intros <;> rfl

/-- Written after reading the cell. Constitution of 1976, article 91 of the print since 1992,
`articulo-89` in the mirror: every decision of the Consejo de Estado, such as the decree of a
general mobilisation, takes "el voto favorable de la mayoría simple de sus integrantes", more than
half of its members and not of those present. -/
theorem r650_after_reading_council_vote :
    (cell.fire { year := 1995, month := 2, day := 24 } r650_mobilisation).2.value?.map
      (fun a => a.declare.value?) =
      some (some [.vote (.other "Consejo de Estado")
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]) ∧
    (cell.fire { year := 2019, month := 4, day := 9 } r650_mobilisation).2.value?.map
      (fun a => a.declare.value?) =
      some (some [.vote (.other "Consejo de Estado")
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovEmergencyPowers
