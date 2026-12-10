import OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Local

/-!
# Harbour City's minimum wage: the encoding

Until 30 June 2026 the city had no minimum wage of its own. From 1 July 2026 its Minimum Wage
Bylaw sets 15.00 an hour, leaves share fishers to the custom of the harbour, and gives apprentices
the national minimum wage. The bylaw does not say which applies to an apprentice who is a share
fisher. The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- The national minimum wage, taken from Zedland's cell as a fact. Like a topic, a need is
declared with `abbrev`, so that Lean sees through it to the answer type it carries. -/
abbrev national : Need :=
  { jurisdiction := "ZZ", topic := topic }

/-- Minimum Wage Bylaw 2026, section 1: the first city minimum wage. -/
def b1 : Cite :=
  { source := "ZZ/harbour", provision := "wage-bylaw/1", version := "2026-07-01", language := "en"
    quote := "This bylaw gives the city a minimum wage of its own for the first time." }

/-- Minimum Wage Bylaw 2026, section 2: the city's rate. -/
def b2 : Cite :=
  { source := "ZZ/harbour", provision := "wage-bylaw/2", version := "2026-07-01", language := "en"
    quote := "The minimum wage in the city is 15.00 per hour." }

/-- Minimum Wage Bylaw 2026, section 3: share fishers are not covered by section 2. -/
def b3 : Cite :=
  { source := "ZZ/harbour", provision := "wage-bylaw/3", version := "2026-07-01", language := "en"
    quote := "Section 2 does not apply to a fisher who is paid a share of the catch." }

/-- Minimum Wage Bylaw 2026, section 3: share fishers are paid by custom. -/
def b3custom : Cite :=
  { source := "ZZ/harbour", provision := "wage-bylaw/3", version := "2026-07-01", language := "en"
    quote := "A share fisher is paid according to the custom of the harbour." }

/-- Minimum Wage Bylaw 2026, section 4: apprentices. -/
def b4 : Cite :=
  { source := "ZZ/harbour", provision := "wage-bylaw/4", version := "2026-07-01", language := "en"
    quote := "The minimum wage of an apprentice in the city is the national minimum wage." }

/-- Where the city's own law was searched for a minimum wage before the bylaw, and for what.
Declared with `abbrev`, so that the proofs that a branch and an answer rest on something see
through the name to the list. -/
abbrev searches : List String :=
  ["council.harbour.zz.example, bylaws of every year: wage, pay, minimum"]

/-- Before the bylaw: no rule of the city's own. The branch cites no text, since none speaks
before the bylaw; it rests on the searches. Its answer keeps section 1 as evidence. -/
def beforeBylaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 6, day := 30 } }
    general :=
      { name := "no-city-rate"
        summary := "Any worker, before the bylaw."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [b1] } }

/-- A share fisher is paid by the custom of the harbour, which is not written law. -/
def shareFisher : Exception Local Answer :=
  { name := "share-fisher"
    summary := "The worker is a fisher paid a share of the catch."
    basis := [b3, b3custom]
    applies := fun _ l => l.shareFisher
    outcome := fun _ _ =>
      .undetermined [.outside .custom "the pay of a share fisher, by the custom of the harbour"] }

/-- An apprentice is paid the national minimum wage, whatever Zedland's cell answers. -/
def apprentice : Exception Local Answer :=
  { name := "apprentice"
    summary := "The worker is an apprentice."
    basis := [b4]
    applies := fun _ l => l.apprentice
    outcome := fun _ l => l.national.cite [b4] }

/-- The bylaw, from 1 July 2026. Nothing says which exception prevails where both apply. -/
def fromBylaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 7, day := 1 } }
    general :=
      { name := "city-rate"
        summary := "Any worker no exception covers."
        basis := [b2]
        outcome := fun _ _ =>
          .determined { rate := { amount := { minor := 1500, currency := "ZZD" }, per := .hour } }
            [b2] }
    exceptions := [shareFisher, apprentice] }

/-- Harbour City's minimum-wage cell. The standard worker is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ/harbour"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    needs := [national]
    Local := Local
    fromStandard := fun _ given =>
      { apprentice := false, shareFisher := false, national := given.1 }
    versions := [beforeBylaw, fromBylaw] }

end OWL.World.ZZ.Harbour.Cells.LaborMinimumWage
