import OWL.Core

/-!
# Zedland: how its rules bind the tiers below

Zedland's Wage Act lets a city set a minimum wage above the national rate, so the national rate is
a floor for every tier below Zedland. The law is invented.
-/

namespace OWL.World.ZZ

open OWL

/-- Wage Act 2025, section 6, in English, as in force from 1 January 2026. -/
def wageAct6 : Cite :=
  { source := "ZZ", provision := "wage-act/6", version := "2026-01-01", language := "en"
    quote := "A city may set a minimum wage higher than the rate in section 3." }

/-- How Zedland's rules bind the tiers below it. -/
def interactions : List Interaction :=
  [ { topic := "labor.minimum-wage"
      upper := "ZZ"
      lower := "*"
      mode := .floor
      basis := [wageAct6]
      inForce := { start := { year := 2026, month := 1, day := 1 } } } ]

end OWL.World.ZZ
