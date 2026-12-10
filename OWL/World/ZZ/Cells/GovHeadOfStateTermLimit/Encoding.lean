import OWL.World.ZZ.Cells.GovHeadOfStateTermLimit.Local

/-!
# Zedland's head-of-state term limit: the encoding

Article 30 of the constitution makes the President the head of state, elected for five years, and
article 31 says no one may be elected President more than twice. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- Constitution, article 30: the President is the head of state. -/
def a30 : Cite :=
  { source := "ZZ", provision := "constitution/30", version := "2001-01-01", language := "en"
    quote := "The President is the head of state." }

/-- Constitution, article 30: the term. -/
def a30term : Cite :=
  { source := "ZZ", provision := "constitution/30", version := "2001-01-01", language := "en"
    quote := "The President is elected for a term of five years." }

/-- Constitution, article 31: the limit. -/
def a31 : Cite :=
  { source := "ZZ", provision := "constitution/31", version := "2001-01-01", language := "en"
    quote := "No person may be elected President more than twice." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "presidential-term"
        summary := "The President, who is the head of state."
        basis := [a30, a30term, a31]
        outcome := fun _ _ =>
          .determined
            { term := .determined { count := 5, unit := .year } [a30term]
              limit := .determined (.total 2) [a31] }
            [a30, a30term, a31] } }

/-- Zedland's head-of-state term-limit cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovHeadOfStateTermLimit
