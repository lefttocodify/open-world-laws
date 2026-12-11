import OWL.World.ES.Cells.GovHeadOfStateRemoval.Local

/-!
# Spain's removal of the head of state: the encoding

The King is the head of state. No provision of the Constitution, or of the other text the mirror
holds for Spain, lets anyone remove the King. Article 56.3 makes the King's person inviolable and
free of responsibility, but does not rule removal out in so many words. Under article 59.2 the
Cortes Generales may recognise that the King cannot exercise the King's authority, and a regency
follows, which article 59.5 says is exercised always in the King's name: the King keeps the
office, and version 1 of the topic leaves regency out. The answer is "no rule", resting on the
searches.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- Where the mirror was searched for a way to remove the King, and for what. Declared with
`abbrev`, so that the proofs that a branch and an answer rest on something see through the name
to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at 1c07a11, boe-a-1978-31229 and boe-a-1980-15955, every provision: destitu, \
    separa, cese, cesa, revoca, remoci, depon, deposi, inhabilit, incapac, imposibilidad, \
    acusaci, inviolab, vacante, abdica, renuncia, excluid",
   "text mirror, ES at 1c07a11, boe-a-1978-31229 and boe-a-1980-15955, every provision: Rey, \
    Corona, Jefe del Estado, Regencia"]

/-- Constitution, article 56.3: the King's person is inviolable. -/
def a56 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "La persona del Rey es inviolable y no está sujeta a responsabilidad." }

/-- Constitution, article 59.2: the regency when the King cannot exercise the King's authority. -/
def a59 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-59", version := "1978-12-29"
    language := "es"
    quote := "Si el Rey se inhabilitare para el ejercicio de su autoridad y la imposibilidad \
      fuere reconocida por las Cortes Generales, entrará a ejercer inmediatamente la Regencia el \
      Príncipe heredero de la Corona, si fuere mayor de edad." }

/-- Constitution, article 59.5: the regency is exercised in the King's name. -/
def a59name : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-59", version := "1978-12-29"
    language := "es"
    quote := "La Regencia se ejercerá por mandato constitucional y siempre en nombre del Rey." }

/-- The rule since the Constitution came into force: no way to remove the King. The branch cites
no text, since none sets a way; it rests on the searches, and keeps articles 56.3, 59.2 and 59.5
as evidence. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
    general :=
      { name := "king"
        summary := "The King, the head of state."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [a56, a59, a59name] } }

/-- Spain's head-of-state removal cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978] }

end OWL.World.ES.Cells.GovHeadOfStateRemoval
