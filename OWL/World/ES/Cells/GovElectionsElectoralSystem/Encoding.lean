import OWL.World.ES.Cells.GovElectionsElectoralSystem.Local

/-!
# Spain's electoral system: the encoding

Article 68 of the Constitution has the Congreso de los Diputados elected in the provinces, with one
Diputado each for Ceuta and Melilla, by proportional representation in each constituency. Until 20
June 1985 the eighth transitional provision held elections under the earlier electoral rules,
which the text mirror does not hold, so until then the parts are a gap.

From 21 June 1985 the Organic Law 5/1985 on the general electoral regime sets 350 Diputados, two at
least for each province and 248 more shared among the provinces by population, and one each for
Ceuta and Melilla. The provinces' 348 seats are shared among the lists by the d'Hondt method,
among those with at least 3 per cent of the valid votes in the province. In Ceuta and Melilla the
candidate with the most votes wins.
-/

namespace OWL.World.ES.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- Constitution, article 68.2: the province is the constituency, and Ceuta and Melilla have a
Diputado each. -/
def c68 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "La circunscripción electoral es la provincia. Las poblaciones de Ceuta y Melilla \
      estarán representadas cada una de ellas por un Diputado." }

/-- Constitution, article 68.3: proportional representation in each constituency. -/
def c68proportional : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "La elección se verificará en cada circunscripción atendiendo a criterios de \
      representación proporcional." }

/-- Constitution, eighth transitional provision, paragraph 3: until a law develops articles 68
and 69, elections follow the rules in force before. -/
def cdt8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Organic Law 5/1985 on the general electoral regime, article 161.1: the provinces, Ceuta and
Melilla are the constituencies. -/
def l161 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentayuno", version := "1985-06-21"
    language := "es"
    quote := "Para la elección de Diputados y Senadores, cada provincia constituirá una \
      circunscripción electoral. Asimismo, las ciudades de Ceuta y Melilla serán consideradas, \
      cada una de ellas, como circunscripciones electorales." }

/-- The electoral law, article 162.1: 350 Diputados. -/
def l162 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaydos", version := "1985-06-21"
    language := "es"
    quote := "El Congreso está formado por trescientos cincuenta Diputados." }

/-- The electoral law, article 162.2: two at least for each province, and one each for Ceuta and
Melilla. -/
def l162min : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaydos", version := "1985-06-21"
    language := "es"
    quote := "A cada provincia le corresponde un mínimo inicial de dos Diputados. Las poblaciones \
      de Ceuta y Melilla están representadas cada una de ellas por un Diputado." }

/-- The electoral law, article 162.3: the other 248 shared among the provinces. -/
def l162rest : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaydos", version := "1985-06-21"
    language := "es"
    quote := "Los doscientos cuarenta y ocho Diputados restantes se distribuyen entre las \
      provincias en proporción a su población" }

/-- The electoral law, article 163.1 a): the threshold. -/
def l163threshold : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaytres", version := "1985-06-21"
    language := "es"
    quote := "No se tienen en cuenta aquellas candidaturas que no hubieran obtenido, al menos, el \
      3 por 100 de los votos válidos emitidos en la circunscripción." }

/-- The electoral law, article 163.1 c): the d'Hondt divisors. -/
def l163dhondt : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaytres", version := "1985-06-21"
    language := "es"
    quote := "Se divide el número de votos obtenidos por cada candidatura por 1, 2, 3, etcétera, \
      hasta un número igual al de escaños correspondientes a la circunscripción" }

/-- The electoral law, article 163.1 c): the largest quotients take the seats. -/
def l163quotients : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaytres", version := "1985-06-21"
    language := "es"
    quote := "Los escaños se atribuyen a las candidaturas que obtengan los cocientes mayores en el \
      cuadro, atendiendo a un orden decreciente." }

/-- The electoral law, article 163.2: in Ceuta and Melilla the candidate with the most votes
wins. -/
def l163plurality : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaytres", version := "1985-06-21"
    language := "es"
    quote := "En las circunscripciones de Ceuta y Melilla será proclamado electo el candidato que \
      mayor número de votos hubiese obtenido." }

/-- The earlier electoral rules, which the mirror does not hold. -/
def decree1977 : Blocker :=
  .gap "the Real Decreto-ley 20/1977 of 18 March on electoral rules, which the eighth \
    transitional provision of the Constitution applied to elections until the Organic Law on the \
    General Electoral Regime repealed it, and which the text mirror does not hold"

/-- Before the electoral law: the earlier electoral rules are not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "congreso"
        summary := "A general election of the Congreso, before the electoral law of 1985."
        basis := [c68, c68proportional, cdt8]
        outcome := fun _ _ => .determined { parts := .undetermined [decree1977] } [c68, cdt8] } }

/-- The electoral law: the d'Hondt method in the provinces, and the most votes in Ceuta and
Melilla. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 } }
    general :=
      { name := "congreso"
        summary := "A general election of the Congreso, under the electoral law."
        basis := [c68, c68proportional, l161, l162, l162min, l162rest, l163threshold, l163dhondt,
          l163quotients, l163plurality]
        outcome := fun _ _ =>
          .determined
            { parts :=
                .determined
                  [ { seats := .determined (.exactly 348) [l162, l162min, l162rest]
                      formula := .proportional .dHondt
                      magnitude := .determined (.atLeast 2) [l162min]
                      threshold :=
                        .determined
                          (some
                            { level := { share := { num := 3, den := 100 }, base := .validVotes,
                                         bound := .atLeast }
                              scope := .district })
                          [l163threshold] },
                    { seats := .determined (.exactly 2) [l162min, l161]
                      formula := .plurality
                      magnitude := .determined (.exactly 1) [l162min]
                      threshold := .determined none [l163plurality] } ]
                  [c68, c68proportional, l161, l162, l163dhondt, l163quotients, l163plurality] }
            [c68, c68proportional, l161, l162, l162min, l162rest, l163threshold, l163dhondt,
              l163quotients, l163plurality] } }

/-- Spain's electoral-system cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985] }

end OWL.World.ES.Cells.GovElectionsElectoralSystem
