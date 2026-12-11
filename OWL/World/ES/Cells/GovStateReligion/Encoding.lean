import OWL.World.ES.Cells.GovStateReligion.Local

/-!
# Spain's state religion: the encoding

Article 16.3 of the Constitution says that no confession has the character of the State, so the
State has no religion. No article requires a belief for any office, and none forbids such a
requirement in so many words: whether articles 14 and 16.2, with article 23.2, forbid it is left
to a person.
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

/-- The rule since the Constitution came into force: no state confession, and no office that
requires a belief, with whether one may be required left to a person. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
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
                    office, and none forbids such a requirement in so many words."] }
            [a16state, a16declare, a14, a23] } }

/-- Spain's state-religion cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978] }

end OWL.World.ES.Cells.GovStateReligion
