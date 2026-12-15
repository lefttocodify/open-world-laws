import OWL.World.ZZ.Cells.LaborMinimumWage.Local

/-!
# Zedland's minimum wage: the encoding

Section 3 of the Wage Act 2025 sets the minimum wage at 12.50 an hour from 1 January 2026, and the
Wage Amendment Act 2026 raises it to 13.00 from 1 January 2027. Section 4 lets an apprentice be
paid less where reasonable, without saying how much less. Section 7 leaves an agricultural
worker's minimum wage to the Agricultural Wages Board and says section 4 does not apply to them.
The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- Wage Act 2025, section 3, in English, as in force from 1 January 2026. -/
def s3 : Cite :=
  { source := "ZZ", provision := "wage-act/3", version := "2026-01-01", language := "en"
    quote := "The minimum wage is 12.50 per hour." }

/-- Wage Act 2025, section 3, in French, as in force from 1 January 2026; equally authentic. -/
def s3fr : Cite :=
  { source := "ZZ", provision := "wage-act/3", version := "2026-01-01", language := "fr"
    quote := "Le salaire minimum est de 12,50 par heure." }

/-- Wage Act 2025, section 3, as amended from 1 January 2027: the consolidated English text. -/
def s3from2027 : Cite :=
  { source := "ZZ", provision := "wage-act/3", version := "2027-01-01", language := "en"
    quote := "The minimum wage is 13.00 per hour." }

/-- Wage Act 2025, section 4: apprentices. -/
def s4 : Cite :=
  { source := "ZZ", provision := "wage-act/4", version := "2026-01-01", language := "en"
    quote := "An apprentice may be paid a lower rate where reasonable." }

/-- Wage Act 2025, section 7, first sentence: agricultural workers. -/
def s7 : Cite :=
  { source := "ZZ", provision := "wage-act/7", version := "2026-01-01", language := "en"
    quote := "The minimum wage of an agricultural worker is set by the Agricultural Wages Board." }

/-- Wage Act 2025, section 7, second sentence: section 4 gives way. -/
def s7order : Cite :=
  { source := "ZZ", provision := "wage-act/7", version := "2026-01-01", language := "en"
    quote := "Section 4 does not apply to an agricultural worker." }

/-- An apprentice may be paid a lower rate where reasonable; the Act sets no rate. -/
def apprentice : Exception Local Answer :=
  { name := "apprentice"
    summary := "The worker is an apprentice."
    basis := [s4]
    applies := fun _ l => l.apprentice
    outcome := fun _ _ =>
      .undetermined [.human s4 "reasonable" "The Act sets no apprentice rate."] }

/-- An agricultural worker's minimum wage is set by the Agricultural Wages Board. -/
def agriculture : Exception Local Answer :=
  { name := "agriculture"
    summary := "The worker works in agriculture."
    basis := [s7]
    applies := fun _ l => l.sector == .agriculture
    outcome := fun _ _ => .delegated (.body (.other "Agricultural Wages Board")) [s7] }

/-- Where both exceptions apply, section 7 says section 4 gives way. -/
def agricultureFirst : Precedence :=
  { prevails := "agriculture", over := "apprentice", basis := [s7order] }

/-- The rule in 2026: 12.50 an hour. -/
def in2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 12, day := 31 } }
    general :=
      { name := "statutory-rate"
        summary := "Any worker no exception covers."
        basis := [s3, s3fr]
        outcome := fun _ _ =>
          .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
            [s3, s3fr] }
    exceptions := [apprentice, agriculture]
    precedence := [agricultureFirst] }

/-- The rule from 2027, as amended: 13.00 an hour. -/
def from2027 : Rule Local Answer :=
  { inForce := { start := { year := 2027, month := 1, day := 1 } }
    general :=
      { name := "statutory-rate"
        summary := "Any worker no exception covers."
        basis := [s3from2027]
        outcome := fun _ _ =>
          .determined { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } }
            [s3from2027] }
    exceptions := [apprentice, agriculture]
    precedence := [agricultureFirst] }

/-- Zedland's minimum-wage cell. The standard worker is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { apprentice := false, sector := .general }
    versions := [in2026, from2027] }

-- A CI timing test adds this line, and its pull request is closed without merging.

end OWL.World.ZZ.Cells.LaborMinimumWage
