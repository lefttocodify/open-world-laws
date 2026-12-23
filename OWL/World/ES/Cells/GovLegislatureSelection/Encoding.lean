import OWL.World.ES.Cells.GovLegislatureSelection.Local

/-!
# Spain's selection of the legislature: the encoding

Article 66.1 of the Constitution makes up the Cortes Generales of the Congreso de los Diputados and
the Senado. Under article 68.1 the voters elect every Deputy, from 300 to 400, and the electoral
law fixes them at 350 from 21 June 1985. Until then the Constitution's eighth transitional
provision held elections under the rules in force before, the Real Decreto-ley 20/1977, whose
article 19 gives each province its Deputies and Ceuta and Melilla one each, 350 in all. Under
article 69 the voters elect four Senators in each province and those of the islands, Ceuta and
Melilla, and each Autonomous Community designates one more and another for each million
inhabitants, by its legislative assembly as its Statute says. How many seats each way fills in the
Senate turns on which are the island provinces, on which Communities there are and on the
Communities' populations.

The chambers that approved the Constitution, which held the functions of the Congress and the
Senate until 15 June 1981 at the latest, have a branch of their own: how they were made up is in the
law for the political reform, which the text mirror does not hold.
-/

namespace OWL.World.ES.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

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

/-- Constitution, article 69.2: four Senators for each province, elected by the voters. -/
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

/-- The same paragraph: article 69.3 of the Constitution, on the islands, applies directly. -/
def cdt8islands : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "así como lo dispuesto en la misma respecto a la edad para el voto y lo establecido \
      en el artículo 69,3." }

/-- Constitution, eighth transitional provision, paragraph 1: the chambers that approved the
Constitution hold the functions of the Congress and the Senate, until 15 June 1981 at the latest. -/
def cdt8chambers : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "Las Cámaras que han aprobado la presente Constitución asumirán, tras la entrada en \
      vigor de la misma, las funciones y competencias que en ella se señalan, respectivamente, \
      para el Congreso y el Senado, sin que en ningún caso su mandato se extienda más allá del 15 \
      de junio de 1981." }

/-- Real Decreto-ley 20/1977, article 1, as first published: the first elections, held as the law
for the political reform provides. -/
def d1 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-1", version := "1977-03-24"
    language := "es"
    quote := "El presente Real Decreto-ley, en cumplimiento de lo previsto en la disposición \
      transitoria primera de la Ley para la Reforma Política, tiene por objeto regular las \
      primeras elecciones al Congreso de los Diputados y al Senado que han de constituir las \
      nuevas Cortes Españolas, de conformidad con lo previsto en la citada Ley." }

/-- Real Decreto-ley 20/1977, article 19.Uno, as first published: the districts. -/
def d19 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-19", version := "1977-03-24"
    language := "es"
    quote := "Para la elección de Diputados y de Senadores cada provincia y las ciudades de Ceuta \
      y Melilla constituirán un distrito electoral." }

/-- Real Decreto-ley 20/1977, article 19.Dos, as first published: the districts of the island
provinces, for the Senators. -/
def d19islands : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-19", version := "1977-03-24"
    language := "es"
    quote := "Se exceptúan de lo dispuesto en el número anterior, a efectos de la elección de \
      Senadores, las provincias insulares, en las que a tal efecto se formarán los nueve distritos \
      siguientes: Mallorca, Menorca, Ibiza-Formentera, Gran Canaria, Lanzarote, Fuerteventura, \
      Tenerife, La Palma, La Gomera-Hierro." }

/-- Real Decreto-ley 20/1977, article 19.Tres, as first published: the Deputies of each
province. -/
def d19seats : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-19", version := "1977-03-24"
    language := "es"
    quote := "Será elegido el número de Diputados siguientes: Tres en Soria, Guadalajara, Segovia, \
      Teruel, Palencia, Ávila y Huesca; cuatro en Cuenca, Zamora, Álava, Logroño, Albacete, \
      Lérida, Burgos y Salamanca; cinco en Almería, Huelva, Castellón, Lugo, Cáceres, Orense, \
      Gerona, Valladolid, Toledo, Tarragona, Ciudad Real, Navarra y Santander; seis en León, \
      Baleares y Las Palmas; siete en Badajoz, Jaén, Santa Cruz de Tenerife, Guipúzcoa, Córdoba y \
      Granada; ocho en Zaragoza, Pontevedra, Murcia, Málaga y Cádiz; nueve en Alicante y La \
      Coruña; diez en Oviedo y Vizcaya; doce en Sevilla; quince en Valencia; treinta y dos en \
      Madrid y treinta y tres en Barcelona." }

/-- Real Decreto-ley 20/1977, article 19.Tres, as first published: one Deputy each for Ceuta and
Melilla. -/
def d19cities : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-19", version := "1977-03-24"
    language := "es"
    quote := "Los distritos de Ceuta y Melilla elegirán un diputado cada uno de ellos." }

/-- Real Decreto-ley 20/1977, article 19.Cuatro, as first published: the Senators of each
district. -/
def d19senators : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-19", version := "1977-03-24"
    language := "es"
    quote := "Cada distrito electoral elegirá cuatro Senadores, a excepción de los siguientes: \
      Mallorca, Gran Canaria y Tenerife, que elegirán tres; Ceuta y Melilla, que elegirán dos, y \
      Menorca, Ibiza-Formentera, Lanzarote, Fuerteventura, La Palma, La Gomera-Hierro, que \
      elegirán uno." }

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

/-- Until the electoral law: which of the provinces are the island provinces, which no text in the
mirror says. -/
def islandProvinces : Blocker :=
  .gap "the norms that fix which of the provinces are the island provinces, so far as they were in \
    force from 29 December 1978 to 20 June 1985, which the text mirror does not hold: article 19 \
    of the Real Decreto-ley 20/1977 of 18 March names every province with its Deputies, and gives \
    the island provinces Senators by island in place of four each without saying which of the \
    provinces they are"

/-- How the chambers that approved the Constitution were made up. -/
def reform : Blocker :=
  .gap "the Ley 1/1977, de 4 de enero, para la Reforma Política, under which article 1 of the Real \
    Decreto-ley 20/1977 of 18 March held the first elections to the Congreso and the Senado, and \
    which the text mirror does not hold: whether the voters elected every member of each chamber \
    that approved the Constitution, and how any other member was chosen"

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

/-- The Cortes Generales until the electoral law: the Constitution, with the Real Decreto-ley
20/1977 for elections. -/
def cortes1978 : Branch Local Answer :=
  { name := "cortes-generales"
    summary := "The Cortes Generales, before the electoral law of 1985."
    basis := [c66, c68seats, c68population, c69provinces, c69islands, c69cities, c69designated,
      cdt8, cdt8islands, d19, d19islands, d19seats, d19cities, d19senators]
    outcome := fun _ _ =>
      .determined
        { lower :=
            .determined
              [{ seats := .determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities]
                 selection := .direct }]
              [c68seats, cdt8, d19, d19seats, d19cities]
          upper :=
            .determined
              [{ seats := .undetermined [islandProvinces], selection := .direct },
                { seats := .undetermined [statutes, inhabitants]
                  selection := .indirect .regions }]
              [c69provinces, c69islands, c69cities, c69designated, cdt8, cdt8islands, d19,
                d19islands, d19senators] }
        [c66, c68seats, c68population, c69provinces, c69islands, c69cities, c69designated, cdt8,
          cdt8islands, d19, d19islands, d19seats, d19cities, d19senators] }

/-- The chambers that approved the Constitution, while they hold the functions of the Congress
and the Senate. -/
def constituentChambers : Exception Local Answer :=
  { name := "constituent-chambers"
    summary := "The chambers that approved the Constitution, while they hold the functions of the \
      Congress and the Senate."
    basis := [cdt8chambers, d1]
    applies := fun _ l => l.constituent
    outcome := fun _ _ =>
      .determined { lower := .undetermined [reform], upper := .undetermined [reform] }
        [cdt8chambers, d1] }

/-- From the Constitution, while the chambers that approved it may still sit. -/
def since1978 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1978, month := 12, day := 29 }
        stop := some { year := 1981, month := 6, day := 15 } }
    general := cortes1978
    exceptions := [constituentChambers] }

/-- Once the mandate of the chambers that approved the Constitution has ended, until the electoral
law. -/
def since1981 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1981, month := 6, day := 16 }
        stop := some { year := 1985, month := 6, day := 20 } }
    general := cortes1978 }

/-- From the electoral law of 1985: the voters elect 350 Deputies. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 } }
    general :=
      { name := "cortes-generales"
        summary := "The Cortes Generales, under the electoral law of 1985."
        basis := [c66, c68seats, c68population, l162, c69provinces, c69islands, c69cities,
          c69designated, c141, l161, l165]
        outcome := fun _ _ =>
          .determined
            { lower :=
                .determined
                  [{ seats := .determined (.exactly 350) [c68seats, l162], selection := .direct }]
                  [c68seats, l162]
              upper :=
                .determined
                  [{ seats := .undetermined [provinces], selection := .direct },
                    { seats := .undetermined [statutes, census], selection := .indirect .regions }]
                  [c69provinces, c69islands, c69cities, c69designated, c141, l161, l165] }
            [c66, c68seats, c68population, l162, c69provinces, c69islands, c69cities,
              c69designated, c141, l161, l165] } }

/-- Spain's selection of the legislature cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { constituent := false }
    versions := [since1978, since1981, since1985] }

end OWL.World.ES.Cells.GovLegislatureSelection
