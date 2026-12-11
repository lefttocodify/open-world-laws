import OWL.World.ES.Cells.GovStateReligion.Local

/-!
# Spain's state religion: the encoding

Article 16.3 of the Constitution says that no confession has the character of the State, so the
State has no religion. Until the Organic Law on religious freedom came into force on 13 August
1980, no text in the mirror requires a belief for any office, and none forbids such a requirement
in so many words: whether articles 14 and 16.2, with article 23.2, forbid it is left to a person,
and Law 44/1967, in force until then, is not in the mirror.
From that day, article 1.2 of the Organic Law forbids anyone to rely on religious grounds to keep
anyone from holding a public office, and its article 1.3 repeats that no confession has the
character of the State.
-/

namespace OWL.World.ES.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- Constitution, article 14: no discrimination on grounds of religion. -/
def a14 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-14", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son iguales ante la ley, sin que pueda prevalecer discriminación \
      alguna por razón de nacimiento, raza, sexo, religión, opinión o cualquier otra condición o \
      circunstancia personal o social." }

/-- Constitution, article 16.2: no one may be obliged to declare their religion. -/
def a16declare : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-16", version := "1978-12-29"
    language := "es"
    quote := "Nadie podrá ser obligado a declarar sobre su ideología, religión o creencias." }

/-- Constitution, article 16.3: no confession has the character of the State. -/
def a16state : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-16", version := "1978-12-29"
    language := "es"
    quote := "Ninguna confesión tendrá carácter estatal." }

/-- Constitution, article 23.2: equal access to public office. -/
def a23 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-23", version := "1978-12-29"
    language := "es"
    quote := "tienen derecho a acceder en condiciones de igualdad a las funciones y cargos \
      públicos, con los requisitos que señalen las leyes." }

/-- Organic Law 7/1980 on religious freedom, article 1.2: no religious ground may keep anyone
from a public office. -/
def l1offices : Cite :=
  { source := "ES", provision := "boe-a-1980-15955/articulo-1", version := "1980-08-13"
    language := "es"
    quote := "Las creencias religiosas no constituirán motivo de desigualdad o discriminación ante \
      la Ley. No podrán alegarse motivos religiosos para impedir a nadie el ejercicio de \
      cualquier trabajo o actividad o el desempeño de cargos o funciones públicas." }

/-- Organic Law 7/1980 on religious freedom, article 1.3: no confession has the character of the
State. -/
def l1state : Cite :=
  { source := "ES", provision := "boe-a-1980-15955/articulo-1", version := "1980-08-13"
    language := "es"
    quote := "Ninguna confesión tendrá carácter estatal." }

/-- The rule under the Constitution alone: no state confession, and whether an office may require
a belief left to a person, with a law of the time missing from the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1978, month := 12, day := 29 }
        stop := some { year := 1980, month := 8, day := 12 } }
    general :=
      { name := "no-state-confession"
        summary := "Spain, where no confession has the character of the State."
        basis := [a16state, a16declare, a14, a23]
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a16state]
              tests := .undetermined
                [.human a16declare "obligado a declarar sobre su ideología, religión o creencias"
                  "Whether articles 14 and 16.2, with article 23.2, forbid an office to require \
                    its holder to profess a religion: no article requires a belief for any \
                    office, and none forbids such a requirement in so many words.",
                  .gap "Law 44/1967 of 28 June, which was in force until the repealing \
                    provision of the Organic Law on religious freedom repealed it, and which \
                    the text mirror does not hold"] }
            [a16state, a16declare, a14, a23] } }

/-- The rule since the Organic Law on religious freedom came into force: no state confession, and
no religious ground that may keep anyone from a public office. -/
def since1980 : Rule Local Answer :=
  { inForce := { start := { year := 1980, month := 8, day := 13 } }
    general :=
      { name := "no-religious-test"
        summary := "Spain, where no confession has the character of the State and no religious \
          ground may keep anyone from a public office."
        basis := [a16state, l1state, l1offices, a14, a16declare, a23]
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a16state, l1state]
              tests := .determined [] [l1offices] }
            [a16state, l1state, l1offices, a14, a16declare, a23] } }

/-- Spain's state-religion cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1980] }

end OWL.World.ES.Cells.GovStateReligion
