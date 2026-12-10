import OWL.Core

/-!
# Zedland: how its rules bind the tiers below

Zedland's Wage Act lets a city set a minimum wage above the national rate, so the national rate is
a floor for every tier below Zedland. From 2026 its Civil Status Act leaves the age of majority to
each city, so only the tiers below legislate on it. The law is invented.
-/

namespace OWL.World.ZZ

open OWL

/-- Wage Act 2025, section 6, in English, as in force from 1 January 2026. -/
def wageAct6 : Cite :=
  { source := "ZZ", provision := "wage-act/6", version := "2026-01-01", language := "en"
    quote := "A city may set a minimum wage higher than the rate in section 3." }

/-- Civil Status Act 2003, section 4, as amended from 1 January 2026: the consolidated English
text. -/
def civilStatusAct4 : Cite :=
  { source := "ZZ", provision := "civil-status-act/4", version := "2026-01-01", language := "en"
    quote := "Each city sets the age of majority for persons domiciled in it." }

/-- How Zedland's rules bind the tiers below it. -/
def interactions : List Interaction :=
  [ { topic := "labor.minimum-wage"
      upper := "ZZ"
      lower := "*"
      mode := .floor
      basis := [wageAct6]
      inForce := { start := { year := 2026, month := 1, day := 1 } } },
    { topic := "civic.age-of-majority"
      upper := "ZZ"
      lower := "*"
      mode := .exclusive
      basis := [civilStatusAct4]
      inForce := { start := { year := 2026, month := 1, day := 1 } } } ]

end OWL.World.ZZ
