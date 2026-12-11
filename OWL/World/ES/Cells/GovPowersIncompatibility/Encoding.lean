import OWL.World.ES.Cells.GovPowersIncompatibility.Local

/-!
# Spain's incompatible offices: the encoding

A member of the Government may sit in the Cortes Generales: article 98.3 bars the members of the
Government from every representative function but those of the parliamentary mandate, and article
70.1 b) leaves them out of the high offices that the electoral law must make incompatible with a
seat. A judge in active service may not sit in either chamber, since article 70.1 d) puts judges
among the causes of ineligibility and incompatibility that the electoral law must include in
every case, and may not be a member of the Government, since article 127.1 bars judges in active
service from any other public office, and article 98.3 bars the members of the Government from
any public function that does not derive from their office. Article 70.1 a) and article 159.4 bar
the members of the Tribunal Constitucional from both as well.
-/

namespace OWL.World.ES.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- Constitution, article 70.1: the causes that the electoral law must include. -/
def a70 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-70", version := "1978-12-29"
    language := "es"
    quote := "La ley electoral determinará las causas de inelegibilidad e incompatibilidad de los \
      Diputados y Senadores, que comprenderán, en todo caso:" }

/-- Constitution, article 70.1 a): the members of the Tribunal Constitucional. -/
def a70court : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-70", version := "1978-12-29"
    language := "es"
    quote := "A los componentes del Tribunal Constitucional." }

/-- Constitution, article 70.1 b): high offices, but not the members of the Government. -/
def a70government : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-70", version := "1978-12-29"
    language := "es"
    quote := "A los altos cargos de la Administración del Estado que determine la ley, con la \
      excepción de los miembros del Gobierno." }

/-- Constitution, article 70.1 d): judges in active service. -/
def a70judges : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-70", version := "1978-12-29"
    language := "es"
    quote := "A los Magistrados, Jueces y Fiscales en activo." }

/-- Constitution, article 98.3: no representative function but the parliamentary mandate. -/
def a98 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-98", version := "1978-12-29"
    language := "es"
    quote := "Los miembros del Gobierno no podrán ejercer otras funciones representativas que \
      las propias del mandato parlamentario, ni cualquier otra función pública que no derive de \
      su cargo, ni actividad profesional o mercantil alguna." }

/-- Constitution, article 127.1: judges in active service hold no other public office. -/
def a127 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-127", version := "1978-12-29"
    language := "es"
    quote := "Los Jueces y Magistrados así como los Fiscales, mientras se hallen en activo, no \
      podrán desempeñar otros cargos públicos, ni pertenecer a partidos políticos o sindicatos." }

/-- Constitution, article 159.4: what a member of the Tribunal Constitucional may not hold. -/
def a159 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-159", version := "1978-12-29"
    language := "es"
    quote := "La condición de miembro del Tribunal Constitucional es incompatible: con todo \
      mandato representativo; con los cargos políticos o administrativos;" }

/-- The rule since the Constitution came into force. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 } }
    general :=
      { name := "offices"
        summary := "Members of the Government and judges."
        basis := [a98, a70, a70government, a70judges, a70court, a127, a159]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [a98, a70government]
              judgeInLegislature := .determined .barred [a70, a70judges, a70court, a159]
              judgeInGovernment := .determined .barred [a127, a98, a159] }
            [a98, a70, a70government, a70judges, a70court, a127, a159] } }

/-- Spain's incompatibility cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978] }

end OWL.World.ES.Cells.GovPowersIncompatibility
