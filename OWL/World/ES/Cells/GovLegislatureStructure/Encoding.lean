import OWL.World.ES.Cells.GovLegislatureStructure.Local

/-!
# Spain's structure of the legislature: the encoding

Article 66.1 of the Constitution makes up the Cortes Generales of two chambers, the Congreso de
los Diputados and the Senado. The Congress has from 300 to 400 members under article 68.1, whom
article 68.2 shares out by population, so it is the lower chamber. The electoral law fixes them at
350 from 21 June 1985. Until then the Constitution's eighth transitional provision held elections
under the rules in force before, the Real Decreto-ley 20/1977, whose article 19 gives each province
its Deputies and Ceuta and Melilla one each, 350 in all. The Senate has four Senators for each
province, those of the islands, Ceuta and Melilla, and those each Autonomous Community designates
by its population, so its size turns on which are the island provinces, on which Communities there
are and on the Communities' populations. Each chamber is elected for four years.

Three classes have branches of their own. A Senator that an Autonomous Community designates
serves for the period of the designation, which the Statutes of Autonomy set and the mirror does
not hold; from 10 May 1994 the Senate's Standing Orders say that it need not match the Senate's
term. A member of a chamber's Diputación Permanente goes on serving after the mandate ends, until
the new chamber, which a tenure cannot write. And the chambers that approved the Constitution held
the functions of the Congress and the Senate until 15 June 1981 at the latest: how they were made up
is in the law for the political reform, which the text mirror does not hold.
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

/-- Constitution, eighth transitional provision, paragraph 1: the chambers that approved the
Constitution hold the functions of the Congress and the Senate, until 15 June 1981 at the latest. -/
def cdt8chambers : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "Las Cámaras que han aprobado la presente Constitución asumirán, tras la entrada en \
      vigor de la misma, las funciones y competencias que en ella se señalan, respectivamente, \
      para el Congreso y el Senado, sin que en ningún caso su mandato se extienda más allá del 15 \
      de junio de 1981." }

/-- The same paragraph: article 69.3 of the Constitution, on the islands, applies directly. -/
def cdt8islands : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "así como lo dispuesto en la misma respecto a la edad para el voto y lo establecido \
      en el artículo 69,3." }

/-- Constitution, article 78.3: the Diputaciones Permanentes go on after the mandate. -/
def c78 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-78", version := "1978-12-29"
    language := "es"
    quote := "Expirado el mandato o en caso de disolución, las Diputaciones Permanentes seguirán \
      ejerciendo sus funciones hasta la constitución de las nuevas Cortes Generales." }

/-- Congress's Standing Orders, article 22, third cause, in the wording of 24 February 1982: the
mandate ends a Deputy's seat, save for the members of the Diputación Permanente. -/
def d22 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-22", version := "1982-02-24"
    language := "es"
    quote := "Por extinción del mandato, al expirar su plazo o disolverse la Cámara, sin perjuicio \
      de la prórroga en sus funciones de los miembros, titulares y suplentes, de la Diputación" }

/-- The same cause: until when the members of the Diputación Permanente go on. -/
def d22end : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-22", version := "1982-02-24"
    language := "es"
    quote := "hasta la constitución de la nueva Cámara." }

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

/-- Senate's Standing Orders, article 1.2, in the wording of 10 May 1994: Senators designated for
a period that is not the Senate's. -/
def s1 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-1", version := "1994-05-10"
    language := "es"
    quote := "Los Senadores designados para un período no coincidente con la legislatura del \
      Senado" }

/-- The same paragraph: the designation lasts as the law that governs it says. -/
def s1law : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-1", version := "1994-05-10"
    language := "es"
    quote := "nueva credencial o certificación que acredite la vigencia de su designación, de \
      conformidad con la legislación correspondiente." }

/-- Senate's Standing Orders, article 18 f), in the wording of 10 May 1994: a designated
Senator's seat ends as the Community's assembly says. -/
def s18y1994 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-18", version := "1994-05-10"
    language := "es"
    quote := "En el caso de los Senadores designados, cuando así proceda y se comunique por las \
      Asambleas legislativas" }

/-- Article 18 f), in the wording of 13 May 2008. -/
def s18y2008 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-18", version := "2008-05-13"
    language := "es"
    quote := "En el caso de los Senadores designados, cuando así proceda y se comunique por las \
      Asambleas legislativas" }

/-- Senate's Standing Orders, article 45.3, in the wording of 10 May 1994: the members of the
Diputación Permanente stay Senators until the new Senate meets. -/
def s45 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-45", version := "1994-05-10"
    language := "es"
    quote := "Los miembros de la Diputación Permanente conservarán su condición de Senador, con \
      todos los derechos y prerrogativas inherentes a la misma, aun después de expirado su mandato \
      o de disuelto el Senado y hasta que se reúna el que posteriormente resulte elegido." }

/-- Article 46.3, in the wording of 10 May 1994: a substitute of the Diputación Permanente has a
Senator's rights from the vacancy they fill. -/
def s46y1994 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-46", version := "1994-05-10"
    language := "es"
    quote := "Los suplentes tendrán, desde el momento en que se produzca la vacante, todos los \
      derechos y prerrogativas inherentes a la condición de Senador." }

/-- Article 46, in the wording of 13 May 2008: the same as article 45.3 of 1994, for the members
and their substitutes. -/
def s46y2008 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-46", version := "2008-05-13"
    language := "es"
    quote := "Los miembros titulares y suplentes de la Diputación Permanente conservarán su \
      condición de Senador, con todos los derechos y prerrogativas inherentes a la misma, aun \
      después de expirado su mandato o de disuelto el Senado y hasta que se reúna el que \
      posteriormente resulte elegido." }

/-- Until the electoral law: which of the provinces are the island provinces, which no text in the
mirror says. -/
def islandProvinces : Blocker :=
  .gap "the norms that fix which of the provinces are the island provinces, so far as they were in \
    force from 29 December 1978 to 20 June 1985, which the text mirror does not hold: article 19 \
    of the Real Decreto-ley 20/1977 of 18 March names every province with its Deputies, and gives \
    the island provinces Senators by island in place of four each without saying which of the \
    provinces they are"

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

/-- How long a Senator that a Community designates serves, which the Statutes of Autonomy set. -/
def designation : Blocker :=
  .gap "the Statutes of Autonomy, and the laws each Autonomous Community makes under them, which \
    set for how long it designates its Senators under article 69.5 of the Constitution, and which \
    the text mirror does not hold"

/-- How long a member of a Diputación Permanente serves, which a tenure cannot write. -/
def holdover : Blocker :=
  .human c78 "hasta la constitución de las nuevas Cortes Generales"
    "How long a member or substitute of a chamber's Diputación Permanente serves: article 78.3 \
      of the Constitution has the Diputaciones Permanentes go on with their functions after the \
      mandate ends or the chamber is dissolved, until the new Cortes Generales are constituted. \
      From 24 February 1982 the Congress's Standing Orders keep the members of its Diputación, \
      titulares and suplentes, in office until the new chamber is constituted; from 10 May 1994 \
      the Senate's keep its members until the new Senate meets, and give a substitute a \
      Senator's rights from the vacancy they fill; and from 13 May 2008 they keep its members, \
      titulares and suplentes. That turns on the day the new chamber is constituted or meets, \
      and for a substitute on the vacancy and the Standing Orders of the day, and a tenure \
      writes a term only as a number."

/-- How the chambers that approved the Constitution were made up. -/
def reform : Blocker :=
  .gap "the Ley 1/1977, de 4 de enero, para la Reforma Política, under which article 1 of the Real \
    Decreto-ley 20/1977 of 18 March held the first elections to the Congreso and the Senado, and \
    which the text mirror does not hold: whether the voters elected every member of each chamber \
    that approved the Constitution, and how any other member was chosen"

/-- How long a member of the chambers that approved the Constitution serves, which a tenure cannot
write. -/
def mandate : Blocker :=
  .human cdt8chambers "sin que en ningún caso su mandato se extienda más allá del 15 de junio de \
    1981"
    "How long a member of the chambers that approved the Constitution serves: the eighth \
      transitional provision has them hold the functions of the Congress and the Senate once the \
      Constitution is in force, bars their mandate from running past 15 June 1981 in any case, and \
      in its second and third paragraphs provides for their dissolution under article 115 before \
      then. That is a last day, and a tenure writes a term only as a number."

/-- Four years, the term of a Deputy under article 68.4. -/
def deputies : Outcome Tenure :=
  .determined { term := some { count := 4, unit := .year } } [c68term]

/-- Four years, the term of a Senator under article 69.6. -/
def senators : Outcome Tenure :=
  .determined { term := some { count := 4, unit := .year } } [c69term]

/-- The Congress until the electoral law, with the term of the member asked about. -/
def congress1978 : Outcome Tenure → Chamber :=
  fun t =>
    { seats := .determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities], term := t }

/-- The Senate until the electoral law, with the term of the member asked about. -/
def senate1978 : Outcome Tenure → Outcome Chamber :=
  fun t =>
    .determined { seats := .undetermined [islandProvinces, statutes, inhabitants], term := t }
      [c69territory, c69provinces, c69islands, c69cities, c69designated, c69term, cdt8,
        cdt8islands, d19, d19islands, d19senators]

/-- The Congress from the electoral law, with the term of the member asked about. -/
def congress1985 : Outcome Tenure → Chamber :=
  fun t => { seats := .determined (.exactly 350) [c68seats, l162], term := t }

/-- The Senate from the electoral law, with the term of the member asked about. -/
def senate1985 : Outcome Tenure → Outcome Chamber :=
  fun t =>
    .determined { seats := .undetermined [provinces, statutes, census], term := t }
      [c69territory, c69provinces, c69islands, c69cities, c69designated, c69term, c141, l161, l165]

/-- A Deputy's term: four years, and for a member of the Diputación Permanente the time it goes
on after the mandate. -/
def deputyTerm : Local → Outcome Tenure :=
  fun l => if l.deputation then .undetermined [holdover] else deputies

/-- The term of a Senator that a Community designates: the designation's, and for a member of the
Diputación Permanente the time it goes on after the mandate. -/
def designatedTerm : Local → Outcome Tenure :=
  fun l =>
    if l.deputation then .undetermined [designation, holdover] else .undetermined [designation]

/-- The term of a member of the chambers that approved the Constitution, and for a member of a
Diputación Permanente the time it goes on after the mandate. -/
def constituentTerm : Local → Outcome Tenure :=
  fun l => if l.deputation then .undetermined [mandate, holdover] else .undetermined [mandate]

/-- The Cortes Generales until the electoral law of 1985: the Constitution, with the Real
Decreto-ley 20/1977 for elections. -/
def cortes1978 : Branch Local Answer :=
  { name := "cortes-generales"
    summary := "The Cortes Generales, before the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators]
    outcome := fun _ _ =>
      .determined { lower := congress1978 deputies, upper := senate1978 senators }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators] }

/-- The Cortes Generales from the electoral law of 1985: 350 Deputies. -/
def cortes1985 : Branch Local Answer :=
  { name := "cortes-generales"
    summary := "The Cortes Generales, under the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165]
    outcome := fun _ _ =>
      .determined { lower := congress1985 deputies, upper := senate1985 senators }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165] }

/-- The chambers that approved the Constitution, while they hold the functions of the Congress
and the Senate: their seats rest on the law they were made up under, and their mandate could not
run past 15 June 1981. -/
def constituentSince1978 : Exception Local Answer :=
  { name := "constituent-chambers"
    summary := "The chambers that approved the Constitution, while they hold the functions of the \
      Congress and the Senate."
    basis := [cdt8chambers, d1, d19, d19islands, d19senators, c78]
    applies := fun _ l => l.constituent
    outcome := fun _ l =>
      .determined
        { lower := { seats := .undetermined [reform], term := constituentTerm l }
          upper :=
            .determined
              { seats := .undetermined [reform, islandProvinces], term := constituentTerm l }
              [cdt8chambers, d19, d19islands, d19senators] }
        [cdt8chambers, d1, d19, d19islands, d19senators, c78] }

/-- A Senator that an Autonomous Community designates, under the Constitution, while the chambers
that approved it may still sit. -/
def designatedSince1978 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, before the electoral law of \
      1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78]
    applies := fun _ l => !l.constituent && l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1978 (deputyTerm l), upper := senate1978 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78] }

/-- A member of a chamber's Diputación Permanente, under the Constitution, while the chambers that
approved it may still sit. -/
def deputationSince1978 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, before the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78]
    applies := fun _ l => !l.constituent && !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1978 (.undetermined [holdover])
          upper := senate1978 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78] }

/-- A Senator that an Autonomous Community designates, from 16 June 1981. -/
def designatedSince1981 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, before the electoral law of \
      1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78]
    applies := fun _ l => l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1978 (deputyTerm l), upper := senate1978 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78] }

/-- A member of a chamber's Diputación Permanente, from 16 June 1981. -/
def deputationSince1981 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, before the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78]
    applies := fun _ l => !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1978 (.undetermined [holdover])
          upper := senate1978 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78] }

/-- A Senator that an Autonomous Community designates, from 24 February 1982. -/
def designatedSince1982 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, before the electoral law of \
      1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78, d22, d22end]
    applies := fun _ l => l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1978 (deputyTerm l), upper := senate1978 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78, d22, d22end] }

/-- A member of a chamber's Diputación Permanente, from 24 February 1982. -/
def deputationSince1982 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, before the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
      d19senators, c78, d22, d22end]
    applies := fun _ l => !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1978 (.undetermined [holdover])
          upper := senate1978 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, c69territory, c69provinces, c69islands, c69cities,
          c69designated, c69term, cdt8, cdt8islands, d19, d19islands, d19seats, d19cities,
          d19senators, c78, d22, d22end] }

/-- A Senator that an Autonomous Community designates, from the electoral law of 1985. -/
def designatedSince1985 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, under the electoral law of \
      1985."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end]
    applies := fun _ l => l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1985 (deputyTerm l), upper := senate1985 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end] }

/-- A member of a chamber's Diputación Permanente, from the electoral law of 1985. -/
def deputationSince1985 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, under the electoral law of 1985."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end]
    applies := fun _ l => !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1985 (.undetermined [holdover])
          upper := senate1985 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end] }

/-- A Senator that an Autonomous Community designates, from the Senate's Standing Orders, in the
wording of 10 May 1994. -/
def designatedSince1994 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, under the Senate's Standing \
      Orders of 1994."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s1, s1law, s18y1994,
      s45, s46y1994]
    applies := fun _ l => l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1985 (deputyTerm l), upper := senate1985 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s1, s1law,
          s18y1994, s45, s46y1994] }

/-- A member of a chamber's Diputación Permanente, from the Senate's Standing Orders, in the wording
of 10 May 1994. -/
def deputationSince1994 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, under the Senate's Standing Orders \
      of 1994."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s45, s46y1994]
    applies := fun _ l => !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1985 (.undetermined [holdover])
          upper := senate1985 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s45, s46y1994] }

/-- A Senator that an Autonomous Community designates, from the Senate's Standing Orders, in the
wording of 13 May 2008. -/
def designatedSince2008 : Exception Local Answer :=
  { name := "designated-senator"
    summary := "A Senator that an Autonomous Community designates, under the wording of 2008 of \
      the Senate's Standing Orders."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s1, s1law, s18y2008,
      s46y2008]
    applies := fun _ l => l.designated
    outcome := fun _ l =>
      .determined
        { lower := congress1985 (deputyTerm l), upper := senate1985 (designatedTerm l) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s1, s1law,
          s18y2008, s46y2008] }

/-- A member of a chamber's Diputación Permanente, from the Senate's Standing Orders, in the wording
of 13 May 2008. -/
def deputationSince2008 : Exception Local Answer :=
  { name := "permanent-deputation"
    summary := "A member of a chamber's Diputación Permanente, under the wording of 2008 of the \
      Senate's Standing Orders."
    basis := [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
      c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s46y2008]
    applies := fun _ l => !l.designated && l.deputation
    outcome := fun _ _ =>
      .determined
        { lower := congress1985 (.undetermined [holdover])
          upper := senate1985 (.undetermined [holdover]) }
        [c66, c68seats, c68population, c68term, l162, c69territory, c69provinces, c69islands,
          c69cities, c69designated, c69term, c141, l161, l165, c78, d22, d22end, s46y2008] }

/-- The Constitution, while the chambers that approved it may still hold the functions of the
Congress and the Senate. -/
def since1978 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1978, month := 12, day := 29 }
        stop := some { year := 1981, month := 6, day := 15 } }
    general := cortes1978
    exceptions := [constituentSince1978, designatedSince1978, deputationSince1978] }

/-- From 16 June 1981, when the mandate of the chambers that approved the Constitution has ended. -/
def since1981 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1981, month := 6, day := 16 }
        stop := some { year := 1982, month := 2, day := 23 } }
    general := cortes1978
    exceptions := [designatedSince1981, deputationSince1981] }

/-- From 24 February 1982, when the Congress's Standing Orders keep the members of its Diputación
Permanente in office until the new chamber. -/
def since1982 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1982, month := 2, day := 24 }
        stop := some { year := 1985, month := 6, day := 20 } }
    general := cortes1978
    exceptions := [designatedSince1982, deputationSince1982] }

/-- From the electoral law of 1985: 350 Deputies. -/
def since1985 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1985, month := 6, day := 21 }
        stop := some { year := 1994, month := 5, day := 9 } }
    general := cortes1985
    exceptions := [designatedSince1985, deputationSince1985] }

/-- From 10 May 1994, the first wording of the Senate's Standing Orders that the mirror holds. -/
def since1994 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1994, month := 5, day := 10 }
        stop := some { year := 2008, month := 5, day := 12 } }
    general := cortes1985
    exceptions := [designatedSince1994, deputationSince1994] }

/-- From 13 May 2008, when article 46 of the Senate's Standing Orders keeps the members of its
Diputación Permanente, titulares and suplentes, in office until the new Senate meets. -/
def since2008 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2008, month := 5, day := 13 } }
    general := cortes1985
    exceptions := [designatedSince2008, deputationSince2008] }

/-- Spain's structure of the legislature cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { designated := false, deputation := false, constituent := false }
    versions := [since1978, since1981, since1982, since1985, since1994, since2008] }

end OWL.World.ES.Cells.GovLegislatureStructure
