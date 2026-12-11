import OWL.World.ES.Cells.GovPowersVeto.Local

/-!
# Spain's veto: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 91 has the King
sanction the laws that the Cortes Generales pass within fifteen days, promulgate them and order
their publication. No article lets the King refuse a law or return it, so there is no veto and
nothing to override. Article 91 does not say whether its fifteen days are calendar days or working
days, so the time is left to a person.
-/

namespace OWL.World.ES.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- Constitution, article 56.1: the King is the head of state. -/
def a56 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "El Rey es el Jefe del Estado, símbolo de su unidad y permanencia" }

/-- Constitution, article 91: the King sanctions and promulgates the laws within fifteen days. -/
def a91 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-91", version := "1978-12-29"
    language := "es"
    quote := "El Rey sancionará en el plazo de quince días las leyes aprobadas por las Cortes \
      Generales, y las promulgará y ordenará su inmediata publicación." }

/-- The rule since the Constitution came into force. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
    general :=
      { name := "royal-sanction"
        summary := "The King, who sanctions and promulgates each law the Cortes Generales pass."
        basis := [a56, a91]
        outcome := fun _ _ =>
          .determined
            { kinds := .determined [] [a91]
              override := .notApplicable
                "The King must sanction and promulgate every law, so there is no veto to override."
                [a91]
              time := .undetermined
                [.human a91 "quince días"
                  "Whether the fifteen days are calendar days or working days: article 91 does \
                    not say, and article 90.3 says días naturales where it means calendar days."] }
            [a56, a91] } }

/-- Spain's veto cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978] }

end OWL.World.ES.Cells.GovPowersVeto
