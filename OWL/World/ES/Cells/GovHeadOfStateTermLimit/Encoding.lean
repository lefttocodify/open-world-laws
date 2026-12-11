import OWL.World.ES.Cells.GovHeadOfStateTermLimit.Local

/-!
# Spain's head-of-state term limit: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 57.1 makes the Crown
hereditary in the successors of Juan Carlos I. The head of state is a hereditary monarch, so the
topic's question does not apply, and the whole answer is not applicable.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- Constitution, article 56.1: the King is the head of state. -/
def a56 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "El Rey es el Jefe del Estado, símbolo de su unidad y permanencia" }

/-- Constitution, article 57.1: the Crown is hereditary. -/
def a57 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de \
      Borbón, legítimo heredero de la dinastía histórica." }

/-- The rule since the Constitution came into force: a hereditary Crown has no term. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
    general :=
      { name := "hereditary-crown"
        summary := "The King, whose Crown is hereditary."
        basis := [a56, a57]
        outcome := fun _ _ =>
          .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57] } }

/-- Spain's head-of-state term-limit cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978] }

end OWL.World.ES.Cells.GovHeadOfStateTermLimit
