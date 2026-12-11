import OWL.World.ES.Cells.GovHeadOfStateSelection.Local

/-!
# Spain's selection of the head of state: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 57.1 makes the Crown
hereditary in the successors of Juan Carlos I, in an order of succession that the article sets. The
Crown passes by birth, so no one puts a candidate forward and no body vets one. Once every line
called by law is extinct, article 57.3 leaves the succession to the Cortes Generales, in the way
that best suits the interests of Spain, so the answer is theirs to give.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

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

/-- Constitution, article 57.1: the order of succession. -/
def a57order : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "La sucesión en el trono seguirá el orden regular de primogenitura y representación" }

/-- Constitution, article 57.3: the Cortes Generales provide once every line is extinct. -/
def a57extinct : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "Extinguidas todas las líneas llamadas en Derecho, las Cortes Generales proveerán \
      a la sucesión en la Corona en la forma que más convenga a los intereses de España." }

/-- Constitution, article 66.2: the Cortes Generales hold the legislative power. -/
def a66 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-66", version := "1978-12-29"
    language := "es"
    quote := "Las Cortes Generales ejercen la potestad legislativa del Estado" }

/-- Once every line called by law is extinct, the Cortes Generales provide for the succession in
the way that best suits the interests of Spain: how the next holder is chosen, put forward and
approved is theirs to say. -/
def linesExtinct : Exception Local Answer :=
  { name := "lines-extinct"
    summary := "Every line called by law to the succession is extinct."
    basis := [a57extinct, a66]
    applies := fun _ l => l.extinct
    outcome := fun _ _ => .delegated (.body .legislature) [a57extinct, a66] }

/-- The rule since the Constitution came into force. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
    general :=
      { name := "hereditary-crown"
        summary := "The King, while a line called by law to the succession remains."
        basis := [a56, a57, a57order]
        outcome := fun _ _ =>
          .determined
            { method := .determined .hereditary [a57]
              nominate := .notApplicable
                "The Crown passes by birth, in the order of succession that article 57.1 sets."
                [a57, a57order]
              vetting := .notApplicable
                "The Crown passes by birth, in the order of succession that article 57.1 sets."
                [a57, a57order] }
            [a56, a57, a57order] }
    exceptions := [linesExtinct] }

/-- Spain's head-of-state selection cell. The standard question has a line called to the
succession, so it is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { extinct := false }
    versions := [since1978] }

end OWL.World.ES.Cells.GovHeadOfStateSelection
