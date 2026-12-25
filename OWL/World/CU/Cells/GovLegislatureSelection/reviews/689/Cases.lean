import OWL.World.CU.Cells.GovLegislatureSelection.Encoding

/-!
# Cuba's selection of the legislature: the cases of review 689

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- The first day the cell covers, the day Ley 72 comes into force. -/
def r689_first : Date := { year := 1992, month := 11, day := 2 }

/-- A day before the first elections under Ley 72. -/
def r689_sittingDay : Date := { year := 1992, month := 12, day := 1 }

/-- A day in 1995, under the Constitution of 1976 and Ley 72. -/
def r689_day1995 : Date := { year := 1995, month := 6, day := 1 }

/-- A day in the last year under the Constitution of 1976. -/
def r689_day2018 : Date := { year := 2018, month := 3, day := 11 }

/-- A day under the Constitution of 2019 and Ley 72. -/
def r689_day2019 : Date := { year := 2019, month := 5, day := 1 }

/-- The first day of Ley 127. -/
def r689_newLaw : Date := { year := 2019, month := 7, day := 13 }

/-- A day under Ley 127 in 2021. -/
def r689_day2021 : Date := { year := 2021, month := 6, day := 1 }

/-- A day in 2024. -/
def r689_day2024 : Date := { year := 2024, month := 6, day := 1 }

/-- The day of the reading. -/
def r689_today : Date := { year := 2026, month := 12, day := 25 }

/-- The standard question. -/
def r689_ordinary : Local := { assembly := .ordinary, college := false }

/-- A seat filled by the municipal assembly as an electoral college. -/
def r689_college : Local := { assembly := .ordinary, college := true }

/-- The deputies in office when Ley 72 came into force. -/
def r689_sitting : Local := { assembly := .sitting, college := false }

/-- The same, with a seat filled by an electoral college. -/
def r689_sittingFilled : Local := { assembly := .sitting, college := true }

/-- The IX Legislatura, kept by the Constitution of 2019. -/
def r689_ninth : Local := { assembly := .ninth, college := false }

/-- The IX Legislatura, with a seat filled by an electoral college. -/
def r689_ninthFilled : Local := { assembly := .ninth, college := true }

/-- Article 70 as printed: the Assembly alone holds the legislative power. -/
def r689_oneChamber : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-68",
    version := "1992-07-13", language := "es",
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- On the first day the voters elect the deputies. -/
theorem r689_direct_first_day :
    (cell.fire r689_first r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) := by
  and_intros <;> rfl

/-- The voters still elect them in 2018. -/
theorem r689_direct_1976_constitution :
    (cell.fire r689_day2018 r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) := by
  and_intros <;> rfl

/-- The voters elect them under the Constitution of 2019, before and on the first day of Ley 127. -/
theorem r689_direct_2019_constitution :
    (cell.fire r689_day2019 r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) ∧
    (cell.fire r689_newLaw r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) := by
  and_intros <;> rfl

/-- The voters elect them in 2024 and today. -/
theorem r689_direct_today :
    (cell.fire r689_day2024 r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) ∧
    (cell.fire r689_today r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) := by
  and_intros <;> rfl

/-- There is no upper chamber under the Constitution of 1976. -/
theorem r689_one_chamber_1995 :
    (cell.fire r689_day1995 r689_ordinary).2.value?.map (fun a => Same.same a.upper
        (.notApplicable "One chamber." [r689_oneChamber])) = some true := by
  and_intros <;> rfl

/-- There is no upper chamber under the Constitution of 2019. -/
theorem r689_one_chamber_2024 :
    (cell.fire r689_day2024 r689_ordinary).2.value?.map (fun a => Same.same a.upper
        (.notApplicable "One chamber." [r689_oneChamber])) = some true := by
  and_intros <;> rfl

/-- The law sets a proportion to the population of each municipality and no total number of
deputies. -/
theorem r689_no_fixed_total :
    (cell.fire r689_day1995 r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.seats.value?))) = some (some [none]) ∧
    (cell.fire r689_day2024 r689_ordinary).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.seats.value?))) = some (some [none]) := by
  and_intros <;> rfl

/-- The deputies in office when Ley 72 came into force had been elected by the municipal
assemblies. -/
theorem r689_sitting_not_direct :
    (cell.fire r689_sittingDay r689_sitting).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some false) ∧
    (cell.fire r689_first r689_sitting).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some false) := by
  and_intros <;> rfl

/-- A seat of theirs that an electoral college filled is not filled by the voters either. -/
theorem r689_sitting_filled_not_direct :
    (cell.fire r689_sittingDay r689_sittingFilled).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some false) := by
  and_intros <;> rfl

/-- A vacant seat that the municipal assembly fills as an electoral college under Ley 72. -/
theorem r689_college_1995 :
    (cell.fire r689_day1995 r689_college).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some true) ∧
    (cell.fire r689_day1995 r689_college).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.all (·.selection == .direct))) = some (some false) := by
  and_intros <;> rfl

/-- The same under Ley 127. -/
theorem r689_college_2024 :
    (cell.fire r689_day2024 r689_college).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some true) ∧
    (cell.fire r689_day2024 r689_college).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.all (·.selection == .direct))) = some (some false) := by
  and_intros <;> rfl

/-- The deputies of the IX Legislatura who stay were elected by the voters. -/
theorem r689_ninth_direct :
    (cell.fire r689_day2021 r689_ninth).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.map (·.selection))) = some (some [.direct]) := by
  and_intros <;> rfl

/-- A vacancy of the IX Legislatura that an electoral college filled. -/
theorem r689_ninth_college :
    (cell.fire r689_day2021 r689_ninthFilled).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.any (·.selection == .direct))) = some (some true) ∧
    (cell.fire r689_day2021 r689_ninthFilled).2.value?.map (fun a => a.lower.value?.map
        (fun l => l.all (·.selection == .direct))) = some (some false) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureSelection
