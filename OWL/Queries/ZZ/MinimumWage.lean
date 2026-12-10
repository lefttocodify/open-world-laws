import OWL.World.ZZ.Cells.LaborMinimumWage.Encoding
import OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Encoding
import OWL.World.ZZ.Interactions

/-!
# Zedland and Harbour City: the minimum wage across two tiers

Harbour City's cell takes Zedland's answer to the standard question as a fact. This query places
the two cells, fills the city's need from Zedland's cell, and checks the city's rate against the
national floor that Zedland's interaction record sets. The law is invented.

Queries import topics and the generated registry of cells, never a cell by path. The registry is
not generated yet, so this query imports the two cells it composes; it moves to the registry when
the registry exists.
-/

namespace OWL.Queries.ZZ.MinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- Zedland's cell, placed: it needs no other cell. -/
def zedland : Placed topic :=
  Placed.alone OWL.World.ZZ.Cells.LaborMinimumWage.cell

/-- Harbour City's cell, placed: its one need is filled from Zedland's cell on each date. -/
def harbour : Placed topic :=
  { cell := OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.cell
    given := fun d => (OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.national.fill zedland d, ()) }

/-- An apprentice in Harbour City on a date, with the national answer the city's need receives. -/
def cityApprentice (d : Date) : String × Outcome Answer :=
  harbour.cell.fire d { apprentice := true, shareFisher := false, national := (harbour.given d).1 }

/-- The record that binds Harbour City's minimum wage to Zedland's on a date, if any. -/
def recordOn (d : Date) : Option Interaction :=
  OWL.World.ZZ.interactions.find? (·.governs "labor.minimum-wage" "ZZ" "ZZ/harbour" d)

/-- Whether Harbour City's standard answer respects Zedland's under the record in force on a
date: `none` when there is no record, or either answer is not a comparable rate. -/
def respectsRecord (d : Date) : Option Bool := do
  let record ← recordOn d
  let city ← (harbour.standard d).2.value?
  let nation ← (zedland.standard d).2.value?
  let order ← city.rate.compare? nation.rate
  return record.mode.allows order

/-- A day in August 2026. -/
def august2026 : Date := { year := 2026, month := 8, day := 1 }

/-- Harbour City's need is filled with Zedland's answer to the standard question. -/
theorem city_need_is_filled_from_zedland :
    (harbour.given august2026).1 = (zedland.standard august2026).2 := by
  decide +kernel

/-- An apprentice in the city gets Zedland's rate, citing the bylaw and then the Wage Act in both
languages. -/
theorem city_apprentice_gets_the_national_rate :
    (cityApprentice august2026).2 =
      .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
        [OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.b4, OWL.World.ZZ.Cells.LaborMinimumWage.s3,
          OWL.World.ZZ.Cells.LaborMinimumWage.s3fr] := by
  decide +kernel

/-- When Zedland's rate rises in 2027, the city's apprentice rate follows. -/
theorem city_apprentice_follows_the_national_rise :
    (cityApprentice { year := 2027, month := 2, day := 1 }).2.value? =
      some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } } := by
  decide

/-- The city's rate, 15.00, is above the national floor of 12.50. -/
theorem city_rate_respects_the_floor :
    respectsRecord august2026 = some true := by
  decide +kernel

/-- Before the bylaw the city has no rule of its own, and Zedland's floor record governs. -/
theorem before_the_bylaw_the_national_floor_governs :
    (harbour.standard { year := 2026, month := 3, day := 1 }).1 = "no-city-rate" ∧
    ((recordOn { year := 2026, month := 3, day := 1 }).map (·.mode)) = some .floor ∧
    (zedland.standard { year := 2026, month := 3, day := 1 }).2.value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  decide +kernel

/-- Placed beside Zedland's cell, the city's answer to the standard question has no gap. -/
theorem city_standard_answer_is_finished :
    isPartial (harbour.standard august2026).2 = false := by
  decide +kernel

end OWL.Queries.ZZ.MinimumWage
