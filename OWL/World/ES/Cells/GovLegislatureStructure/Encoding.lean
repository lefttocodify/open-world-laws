import OWL.World.ES.Cells.GovLegislatureStructure.Local

/-!
# Spain's structure of the legislature: the encoding

Article 66.1 of the Constitution makes up the Cortes Generales of two chambers, the Congreso de
los Diputados and the Senado. The Congress has from 300 to 400 members under article 68.1, whom
article 68.2 shares out by population, so it is the lower chamber. The electoral law fixes them at
350 from 21 June 1985; until then the Constitution's eighth transitional provision held elections
under the rules in force before, which the text mirror does not hold. The Senate has four Senators
for each province, those of the islands, Ceuta and Melilla, and those each Autonomous Community
designates by its population, so its size turns on which provinces and Communities there are and on
the Communities' populations. Each chamber is elected for four years.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- Constitution, article 66.1: two chambers. -/
def c66 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-66", version := "1978-12-29"
    language := "es"
    quote := "Las Cortes Generales representan al pueblo español y están formadas por el Congreso \
      de los Diputados y el Senado." }

/-- Constitution, article 68.1: from 300 to 400 Deputies, elected by the voters. -/
def c68seats : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "El Congreso se compone de un mínimo de 300 y un máximo de 400 Diputados, elegidos \
      por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la \
      ley." }

/-- Constitution, article 68.2: the Deputies shared out by population. -/
def c68population : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "La ley distribuirá el número total de Diputados, asignando una representación mínima \
      inicial a cada circunscripción y distribuyendo los demás en proporción a la población." }

/-- Constitution, article 68.4: the Congress is elected for four years. -/
def c68term : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "El Congreso es elegido por cuatro años. El mandato de los Diputados termina cuatro \
      años después de su elección o el día de la disolución de la Cámara." }

/-- Constitution, article 69.1: the Senate. -/
def c69territory : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "El Senado es la Cámara de representación territorial." }

/-- Constitution, article 69.2: four Senators for each province. -/
def c69provinces : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "En cada provincia se elegirán cuatro Senadores por sufragio universal, libre, igual, \
      directo y secreto por los votantes de cada una de ellas, en los términos que señale una ley \
      orgánica." }

/-- Constitution, article 69.3: the islands. -/
def c69islands : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "constituirá una circunscripción a efectos de elección de Senadores, correspondiendo \
      tres a cada una de las islas mayores" }

/-- Constitution, article 69.4: Ceuta and Melilla. -/
def c69cities : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "Las poblaciones de Ceuta y Melilla elegirán cada una de ellas dos Senadores." }

/-- Constitution, article 69.5: the Senators each Autonomous Community designates. -/
def c69designated : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "Las Comunidades Autónomas designarán además un Senador y otro más por cada millón de \
      habitantes de su respectivo territorio. La designación corresponderá a la Asamblea \
      legislativa o, en su defecto, al órgano colegiado superior de la Comunidad Autónoma, de \
      acuerdo con lo que establezcan los Estatutos, que asegurarán, en todo caso, la adecuada \
      representación proporcional." }

/-- Constitution, article 69.6: the Senate is elected for four years. -/
def c69term : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "El Senado es elegido por cuatro años. El mandato de los Senadores termina cuatro \
      años después de su elección o el día de la disolución de la Cámara." }

/-- Constitution, article 141.1: the provinces, whose limits only an organic law may alter. -/
def c141 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-141", version := "1978-12-29"
    language := "es"
    quote := "Cualquier alteración de los límites provinciales habrá de ser aprobada por las \
      Cortes Generales mediante ley orgánica." }

/-- Constitution, eighth transitional provision, paragraph 3: until a law develops articles 68
and 69, elections follow the rules in force before. -/
def cdt8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Organic Law 5/1985 on the general electoral regime, article 161.1: each province is a
constituency. -/
def l161 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentayuno", version := "1985-06-21"
    language := "es"
    quote := "Para la elección de Diputados y Senadores, cada provincia constituirá una \
      circunscripción electoral." }

/-- Organic Law 5/1985, article 162.1: 350 Deputies. -/
def l162 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaydos", version := "1985-06-21"
    language := "es"
    quote := "El Congreso está formado por trescientos cincuenta Diputados." }

/-- Organic Law 5/1985, article 165.4: the census that counts each Community's Senators. -/
def l165 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaycinco", version := "1985-06-21"
    language := "es"
    quote := "A efectos de dicha designación el número concreto de Senadores que corresponda a \
      cada Comunidad Autónoma se determinará tomando como referencia el censo de población de \
      derecho vigente en el momento de celebrarse las últimas elecciones generales al Senado." }

/-- The earlier electoral rules, under which elections were held until the electoral law, which
the text mirror does not hold. -/
def decree : Blocker :=
  .gap "the Real Decreto-ley 20/1977 of 18 March on electoral rules, which the eighth \
    transitional provision of the Constitution applied to elections until the Organic Law on the \
    General Electoral Regime repealed it, and which the text mirror does not hold"

/-- Which provinces there are, which no text in the mirror says. -/
def provinces : Blocker :=
  .gap "the norms that fix which the provinces are, whose limits article 141.1 of the Constitution \
    lets only an organic law alter, and which the text mirror does not hold"

/-- The Statutes of Autonomy, which make each Autonomous Community and set its designation. -/
def statutes : Blocker :=
  .gap "the Statutes of Autonomy, which make each Autonomous Community and set how it designates \
    its Senators under article 69.5 of the Constitution, and which the text mirror does not hold"

/-- Until the electoral law: the populations by which article 69.5 counts the designated
Senators. -/
def inhabitants : Blocker :=
  .fact "the number of inhabitants of each Autonomous Community's territory, for which article \
    69.5 of the Constitution gives it one more Senator for each million"

/-- From the electoral law: the census by which article 165.4 counts the designated Senators. -/
def census : Blocker :=
  .fact "the population of each Autonomous Community in the census of the population de derecho \
    in force at the last general election to the Senate, which article 165.4 of the Organic Law \
    5/1985 takes to count its designated Senators"

/-- Until the electoral law: the Constitution, with the rules in force before for elections. -/
def since1978 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1978, month := 12, day := 29 }
        stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "cortes-generales"
        summary := "The Cortes Generales, before the electoral law of 1985."
        basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, cdt8]
        outcome := fun _ _ =>
          .determined
            { lower :=
                { seats := .undetermined [decree]
                  term := .determined { term := some { count := 4, unit := .year } } [c68term] }
              upper :=
                .determined
                  { seats := .undetermined [decree, provinces, statutes, inhabitants]
                    term := .determined { term := some { count := 4, unit := .year } } [c69term] }
                  [c69territory, c69provinces, c69islands, c69cities, c69designated, c69term,
                    c141, cdt8] }
            [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
              c69cities, c69designated, c69term, c141, cdt8] } }

/-- From the electoral law of 1985: 350 Deputies. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 } }
    general :=
      { name := "cortes-generales"
        summary := "The Cortes Generales, under the electoral law of 1985."
        basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces,
          c69islands, c69cities, c69designated, c69term, c141, l161, l165]
        outcome := fun _ _ =>
          .determined
            { lower :=
                { seats := .determined (.exactly 350) [c68seats, l162]
                  term := .determined { term := some { count := 4, unit := .year } } [c68term] }
              upper :=
                .determined
                  { seats := .undetermined [provinces, statutes, census]
                    term := .determined { term := some { count := 4, unit := .year } } [c69term] }
                  [c69territory, c69provinces, c69islands, c69cities, c69designated, c69term,
                    c141, l161, l165] }
            [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
              c69cities, c69designated, c69term, c141, l161, l165] } }

/-- Spain's structure of the legislature cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985] }

end OWL.World.ES.Cells.GovLegislatureStructure
