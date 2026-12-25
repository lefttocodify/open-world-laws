import OWL.World.CU.Cells.GovLegislatureStructure.Local

/-!
# Cuba's structure of the legislature: the encoding

Article 103 of the Constitution of 2019 makes the Asamblea Nacional del Poder Popular the only body
with the power to make laws, and article 104 makes it up of deputies, so there is one chamber.
Article 105 has it elected for five years, and article 11 of Ley 72/1992 and then article 12 of Ley
127/2019 say so of the deputies. Article 209 leaves the number of deputies to the law. Until 12 July
2019 article 14 of Ley 72/1992 counts them by the inhabitants of each municipality, and from 13 July
2019 article 21 of Ley 127/2019 does, with other figures. Ley 110/2010 says that there are 168
municipalities, and lists those of five provinces. No text in the mirror lists those of the other
ten, or gives the inhabitants of any, and Ley 110/2010 names no day for its division to be fully in
force.

Three classes have branches of their own. The first special provision of the Constitution keeps the
deputies of the IX Legislatura in office, and from 13 July 2019 their number is still that of the
law before. Article 105 lets the Assembly extend its period while exceptional circumstances subsist.
And a deputy elected to a seat left unfilled or vacant serves for a time that the texts in the
mirror do not settle.
-/

namespace OWL.World.CU.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- Constitution, article 103: the Assembly alone has the power to make laws. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 104: the Assembly is made up of deputies. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y \
      según el procedimiento que determina la ley." }

/-- Constitution, article 105, first paragraph: the period of five years. -/
def c105 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es elegida por un período de cinco años." }

/-- Constitution, article 105, second paragraph: the Assembly may extend its period. -/
def c105more : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10"
    language := "es"
    quote := "Este período solo podrá extenderse por la propia Asamblea mediante acuerdo \
      adoptado por una mayoría no inferior a las dos terceras partes del número total \
      de sus integrantes, en caso de circunstancias excepcionales que impidan la \
      celebración normal de las elecciones y mientras subsistan tales circunstancias." }

/-- Constitution, article 209: the law sets the number of deputies. -/
def c209 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-209", version := "2019-04-10"
    language := "es"
    quote := "La ley determina la cantidad de diputados que integran la Asamblea Nacional del \
      Poder Popular y de delegados que componen las asambleas municipales del Poder \
      Popular, en proporción al número de habitantes de las respectivas demarcaciones \
      en que, a los efectos electorales, se divide el territorio nacional." }

/-- Constitution, article 210, first paragraph: the votes a deputy needs to be elected. -/
def c210 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "Para que se considere elegido un diputado o un delegado es necesario que haya \
      obtenido más de la mitad del número de votos válidos emitidos en la demarcación \
      electoral de que se trate." }

/-- Constitution, article 210, second paragraph: seats left unfilled or vacant. -/
def c210vacant : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la \
      ley regula la forma en que se procederá." }

/-- Constitution, first special provision: the deputies of the IX Legislatura. -/
def sp1 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-especial-primera"
    version := "2019-04-10", language := "es"
    quote := "Los diputados a la Asamblea Nacional del Poder Popular de la IX Legislatura se \
      mantienen en sus cargos hasta tanto concluya su mandato." }

/-- Ley 72/1992, article 11, first paragraph: the deputies are elected for five years. -/
def e11 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-11", version := "1992-11-02"
    language := "es"
    quote := "Los Diputados a la Asamblea Nacional y los Delegados a las Asambleas Provinciales \
      del Poder Popular se eligen por un término de cinco (5) años." }

/-- Ley 72/1992, article 14, first paragraph: the deputies counted by the inhabitants of each
municipality. -/
def e14 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-14", version := "1992-11-02"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular estará integrada por Diputados elegidos a \
      razón de uno por cada veinte mil (20 000) habitantes de un municipio, o fracción mayor de \
      diez mil (10 000), que es su circunscripción electoral. En el caso que el número de \
      habitantes de un Municipio sea de treinta mil (30 000) o inferior a esa cifra, se eligen \
      siempre dos (2) Diputados." }

/-- Ley 72/1992, article 100, second paragraph: the deputies are elected every five years on one
day. -/
def e100 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-100", version := "1992-11-02"
    language := "es"
    quote := "La elección de los Delegados a las Asambleas Provinciales y de Diputados a la \
      Asamblea Nacional del Poder Popular, se celebra cada cinco años, el mismo día en todo el \
      territorio nacional" }

/-- Ley 72/1992, article 125: the seats left vacant by the election. -/
def e125 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-125", version := "1992-11-02"
    language := "es"
    quote := "queden plazas vacantes por cualquier causa, se concede al Consejo de Estado las \
      facultades siguientes:" }

/-- Ley 72/1992, article 125 a): a seat may wait for the next general elections. -/
def e125wait : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-125", version := "1992-11-02"
    language := "es"
    quote := "dejar vacante la plaza hasta las próximas elecciones generales" }

/-- Ley 72/1992, article 153: a seat that falls vacant during the mandate. -/
def e153 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-153", version := "1992-11-02"
    language := "es"
    quote := "En los casos en que durante el mandato resulte vacante un cargo de Diputado, el \
      Consejo de Estado podrá disponer, si así lo considera, que la Asamblea Municipal del Poder \
      Popular, constituida en Colegio Electoral, elija al Diputado para cubrir el cargo." }

/-- The Assembly's rules of 1996, article 3: the five years under the Constitution before this one.
-/
def r3 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-3", version := "1996-12-27"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular, de acuerdo con lo establecido en el artículo \
      72 de la Constitución de la República, es elegida por un término de 5 años." }

/-- Constitution, article 166: a law fixes how many municipalities there are. -/
def c166 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-166", version := "2019-04-10"
    language := "es"
    quote := "El territorio nacional, para los fines político-administrativos, se divide en \
      provincias y municipios; su número, límites y denominación se establecen en la \
      ley." }

/-- Ley 110/2010, article 1, which gives article 1 of Ley 1304/1976 these words: how many
municipalities there are. -/
def d1 : Cite :=
  { source := "CU", provision := "go-2010-ex23-ley-110/articulo-1", version := "2010-09-02"
    language := "es"
    quote := "El territorio nacional, para los fines político-administrativos, se divide en \
      quince provincias y en ciento sesenta y ocho municipios, incluyendo el municipio especial \
      Isla de la Juventud" }

/-- Ley 110/2010, first transitional provision: the new division is fully in force only later. -/
def dt1 : Cite :=
  { source := "CU", provision := "go-2010-ex23-ley-110/disposicion-transitoria-primera"
    version := "2010-09-02", language := "es"
    quote := "La división político-administrativa que se establece por la presente Ley entra \
      plenamente en vigor una vez que queden instaurados los órganos provinciales del Poder \
      Popular en el caso de las provincias de Mayabeque y Artemisa que se constituyen" }

/-- Ley 127/2019, article 12: the deputies are elected for five years. -/
def l12 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-12", version := "2019-07-13"
    language := "es"
    quote := "Los diputados a la Asamblea Nacional, los delegados a las asambleas municipales \
      del Poder Popular, los gobernadores y vicegobernadores provinciales se eligen \
      por un período de cinco (5) años." }

/-- Ley 127/2019, article 21.1: the deputies counted by the inhabitants of each municipality. -/
def l21 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-21", version := "2019-07-13"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos a \
      razón de uno por cada treinta mil (30 000) habitantes de un municipio o fracción \
      mayor de quince mil (15 000), que es su circunscripción electoral." }

/-- Ley 127/2019, article 21.2: two deputies for a small municipality. -/
def l21two : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-21", version := "2019-07-13"
    language := "es"
    quote := "En el caso de que el número de habitantes de un municipio sea de cuarenta y \
      cinco mil (45 000) o cifra inferior a esta, se eligen siempre dos (2) diputados" }

/-- Ley 127/2019, article 189.1: the deputies are elected every five years on one day. -/
def l189 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-189", version := "2019-07-13"
    language := "es"
    quote := "La elección de los diputados a la Asamblea Nacional del Poder Popular se celebra \
      cada cinco (5) años, el mismo día en todo el territorio nacional, en la fecha \
      que fije el Consejo de Estado." }

/-- Ley 127/2019, article 211.1: the seats left vacant by the election. -/
def l211 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-211", version := "2019-07-13"
    language := "es"
    quote := "queden cargos vacantes por cualquier causa, se concede al Consejo de Estado las \
      facultades siguientes:" }

/-- Ley 127/2019, article 211.1 a): a seat may wait for the next elections of deputies. -/
def l211wait : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-211", version := "2019-07-13"
    language := "es"
    quote := "Dejar vacante el cargo hasta las próximas elecciones de diputados" }

/-- Ley 127/2019, article 232: a seat that falls vacant during the mandate. -/
def l232 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-232", version := "2019-07-13"
    language := "es"
    quote := "Si durante el mandato resulta vacante un cargo de diputado, el Consejo de Estado \
      dispone, si así lo considera, que los delegados a la Asamblea Municipal del \
      Poder Popular correspondiente, constituidos en Colegio Electoral, elijan a otro \
      diputado para cubrir el cargo" }

/-- Ley 131/2019, article 9.1: every legislature lasts five years. -/
def n9 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-9", version := "2020-01-16"
    language := "es"
    quote := "la Asamblea Nacional del Poder Popular es elegida por un período de cinco años, que \
      es el término de duración de cada legislatura." }

/-- Ley 131/2019, article 9.3: the legislatures are numbered from the Assembly's first. -/
def n9order : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-9", version := "2020-01-16"
    language := "es"
    quote := "Las legislaturas observan un orden consecutivo, expresado en números romanos, a \
      partir de la constitución de la Asamblea Nacional para su primera legislatura." }

/-- Ley 131/2019, article 55.1 a): a deputy leaves office when their term expires. -/
def n55 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-55", version := "2020-01-16"
    language := "es"
    quote := "Vencimiento del término por el que fue elegido" }

/-- Under Ley 72/1992: which municipalities there were in ten of the fifteen provinces. -/
def divisions : Blocker :=
  .gap "the articles of the Ley No. 1304 of 3 July 1976 that list the municipalities of the \
    provinces other than Pinar del Río, La Habana, Artemisa, Mayabeque and Matanzas, so far as \
    they were in force on each day from 10 April 2019 to 12 July 2019, and those that list the \
    municipalities before Ley 110/2010, so far as they still applied, which the text mirror does \
    not hold: Ley 110/2010 lists the municipalities of those five provinces alone, and article 14 \
    of Ley 72/1992 counts the deputies municipality by municipality"

/-- Whether the division of Ley 110/2010 was already fully in force. -/
def fullEffect : Blocker :=
  .fact "whether the division into 168 municipalities of Ley 110/2010 is already fully in force on \
    the day, since its first transitional provision puts that off until the provincial bodies of \
    Artemisa and Mayabeque are set up and the territories that it moves are reordered, on a day \
    that no text read names"

/-- Under Ley 72/1992: the population of each municipality. -/
def population : Blocker :=
  .fact "the number of inhabitants of each municipality, by which article 14 of Ley 72/1992 gives \
    it one deputy for each 20,000 and one for a fraction above 10,000, and two where it has \
    30,000 or fewer"

/-- Under Ley 72/1992: how long a deputy elected to an unfilled or vacant seat serves. -/
def remainder1992 : Blocker :=
  .human e153 "elija al Diputado para cubrir el cargo"
    "How long a deputy elected to a seat left unfilled or vacant serves: articles 125 \
      and 153 of Ley 72/1992 say who elects them and not for how long. Article 11 has the \
      deputies elected for a term of five years, which can be read to give each a term of \
      their own. Article 105 of the Constitution gives the Assembly one period, article 100 \
      of the law has all the deputies elected on one day every five years, and article 125 \
      lets a vacant seat wait for the next general elections, which can be read to end \
      every deputy's time with the Assembly's."

/-- From Ley 127/2019: which municipalities there are in ten of the fifteen provinces. -/
def municipalities : Blocker :=
  .gap "the articles of the Ley No. 1304 of 3 July 1976 that list the municipalities of the \
    provinces other than Pinar del Río, La Habana, Artemisa, Mayabeque and Matanzas, or of the law \
    that took its place under article 166 of the Constitution, for each day from 13 July 2019, \
    which the text mirror does not hold: Ley 110/2010 lists the municipalities of those five \
    provinces alone, and article 21 of Ley 127/2019 counts the deputies municipality by \
    municipality"

/-- From Ley 127/2019: the population of each municipality. -/
def inhabitants : Blocker :=
  .fact "the number of inhabitants of each municipality, by which article 21 of Ley 127/2019 \
    gives it one deputy for each 30,000 and one for a fraction above 15,000, and two where \
    it has 45,000 or fewer"

/-- From Ley 127/2019: how long a deputy elected to an unfilled or vacant seat serves. -/
def remainder : Blocker :=
  .human l232 "elijan a otro diputado para cubrir el cargo"
    "How long a deputy elected to a seat left unfilled or vacant serves: articles 211 \
      and 232 of Ley 127/2019 say who elects them and not for how long. Article 12 has \
      the deputies elected for a period of five years, which can be read to give each \
      a period of their own. Article 105 of the Constitution gives the Assembly one \
      period, article 189 of the law has all the deputies elected on one day every \
      five years, and article 211 lets a vacant seat wait for the next elections of \
      deputies, which can be read to end every deputy's time with the Assembly's."

/-- From Ley 131/2019: how long a deputy elected to an unfilled or vacant seat serves. -/
def remainder2020 : Blocker :=
  .human l232 "elijan a otro diputado para cubrir el cargo"
    "How long a deputy elected to a seat left unfilled or vacant serves: articles 211 \
      and 232 of Ley 127/2019 say who elects them and not for how long. Article 12 has \
      the deputies elected for a period of five years, and article 55 of Ley 131/2019 has \
      a deputy leave office when the term for which they were elected expires, which can \
      be read to give each a period of their own. Article 105 of the Constitution gives \
      the Assembly one period, which article 9 of Ley 131/2019 makes the length of each \
      legislature, article 189 of Ley 127/2019 has all the deputies elected on one day \
      every five years, and its article 211 lets a vacant seat wait for the next \
      elections of deputies, which can be read to end every deputy's time with the \
      Assembly's."

/-- How long an extended period lasts, which the text leaves to the circumstances. -/
def extension : Blocker :=
  .human c105more "mientras subsistan tales circunstancias"
    "How long the members serve once the Assembly has extended its period: article \
      105 lets the extension last while the exceptional circumstances that prevent the \
      normal holding of the elections subsist, and sets no number of years. Whether \
      they subsist is for a person to judge, and a tenure writes a term only as a \
      number."

/-- Five years, under article 105 and article 11 of Ley 72/1992, which gives the term for the
deputies themselves. -/
def years : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [c105, e11]

/-- Five years, from Ley 127/2019, whose article 12 gives the period for the deputies themselves. -/
def deputies : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [c105, l12]

/-- Five years, from Ley 131/2019, whose article 9 makes them the length of each legislature. -/
def legislature : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [c105, l12, n9]

/-- The mandate of the IX Legislatura: five years, by the Assembly's rules of 1996. -/
def mandate : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [sp1, r3]

/-- The mandate of the IX Legislatura: five years, by Ley 131/2019, for each legislature. -/
def mandate2020 : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [sp1, n9, n9order]

/-- The term in an Assembly that has extended its period, with what stands in the way of a deputy
elected to a vacant seat. -/
def prolonged : Blocker → Local → Outcome Tenure :=
  fun b l => if l.vacancy then .undetermined [extension, b] else .undetermined [extension]

/-- The term in the IX Legislatura: the mandate, or every blocker of the other classes that apply.
-/
def inherited : Outcome Tenure → Blocker → Local → Outcome Tenure :=
  fun t b l =>
    if l.extended then prolonged b l else if l.vacancy then .undetermined [b] else t

/-- No second chamber: the Assembly alone has the power to make laws. -/
def single : Outcome Chamber :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- The Assembly as Ley 72/1992 counts it, with the term of the deputy asked about. -/
def assembly : Outcome Tenure → Answer :=
  fun t =>
    { lower := { seats := .undetermined [divisions, fullEffect, population], term := t }
      upper := single }

/-- The Assembly as Ley 127/2019 counts it, with the term of the deputy asked about. -/
def counted : Outcome Tenure → Answer :=
  fun t =>
    { lower := { seats := .undetermined [municipalities, fullEffect, inhabitants], term := t }
      upper := single }

/-- An Assembly that has extended its own period under article 105, before Ley 127/2019. -/
def extended2019 : Exception Local Answer :=
  { name := "extended-period"
    summary := "An Assembly that has extended its period, for exceptional circumstances that \
      prevent the normal holding of the elections."
    basis := [c103, c104, c105, c209, e11, e14, d1, dt1, c105more, c210, c210vacant, e100, e125,
      e125wait, e153]
    applies := fun _ l => l.extended
    outcome := fun _ l =>
      .determined
        (assembly (prolonged remainder1992 l))
        [c103, c104, c105, c209, e11, e14, d1, dt1, c105more, c210, c210vacant, e100, e125,
          e125wait, e153] }

/-- A deputy elected to a seat left unfilled or vacant, in an ordinary period, before Ley 127/2019.
-/
def vacancy2019 : Exception Local Answer :=
  { name := "vacant-seat"
    summary := "A deputy elected to a seat that the general election left unfilled or that fell \
      vacant."
    basis := [c103, c104, c105, c209, e11, e14, d1, dt1, c210, c210vacant, e100, e125, e125wait,
      e153]
    applies := fun _ l => !l.extended && l.vacancy
    outcome := fun _ _ =>
      .determined
        (assembly (.undetermined [remainder1992]))
        [c103, c104, c105, c209, e11, e14, d1, dt1, c210, c210vacant, e100, e125, e125wait,
          e153] }

/-- The IX Legislatura, from Ley 127/2019, which changes how the deputies are counted. It comes
before the other classes, whose blockers its term lists where they apply. -/
def ninthLaw : Exception Local Answer :=
  { name := "ninth-legislature"
    summary := "The IX Legislatura, whose deputies were in office when the Constitution came \
      into force, and were counted by the law before Ley 127/2019."
    basis := [c103, c104, d1, dt1, sp1, r3, c105more, l12, c210, c210vacant, l189, l211,
      l211wait, l232]
    applies := fun _ l => l.ninth
    outcome := fun _ l =>
      .determined
        (assembly (inherited mandate remainder l))
        [c103, c104, d1, dt1, sp1, r3, c105more, l12, c210, c210vacant, l189, l211, l211wait,
          l232] }

/-- An Assembly that has extended its own period under article 105, from Ley 127/2019. -/
def extendedLaw : Exception Local Answer :=
  { name := "extended-period"
    summary := "An Assembly that has extended its period, for exceptional circumstances that \
      prevent the normal holding of the elections."
    basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, c105more, c210,
      c210vacant, l189, l211, l211wait, l232]
    applies := fun _ l => !l.ninth && l.extended
    outcome := fun _ l =>
      .determined
        (counted (prolonged remainder l))
        [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, c105more, c210, c210vacant,
          l189, l211, l211wait, l232] }

/-- A deputy elected to a seat left unfilled or vacant, in an ordinary period, from Ley 127/2019. -/
def vacancyLaw : Exception Local Answer :=
  { name := "vacant-seat"
    summary := "A deputy elected to a seat that the general election left unfilled or that fell \
      vacant."
    basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, c210, c210vacant, l189,
      l211, l211wait, l232]
    applies := fun _ l => !l.ninth && !l.extended && l.vacancy
    outcome := fun _ _ =>
      .determined
        (counted (.undetermined [remainder]))
        [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, c210, c210vacant, l189, l211,
          l211wait, l232] }

/-- The IX Legislatura, from Ley 131/2019, whose article 9 takes the place of the rules of 1996. -/
def ninth2020 : Exception Local Answer :=
  { name := "ninth-legislature"
    summary := "The IX Legislatura, whose deputies were in office when the Constitution came \
      into force, and were counted by the law before Ley 127/2019."
    basis := [c103, c104, d1, dt1, sp1, n9, n9order, c105more, l12, c210, c210vacant, l189,
      l211, l211wait, l232, n55]
    applies := fun _ l => l.ninth
    outcome := fun _ l =>
      .determined
        (assembly (inherited mandate2020 remainder2020 l))
        [c103, c104, d1, dt1, sp1, n9, n9order, c105more, l12, c210, c210vacant, l189, l211,
          l211wait, l232, n55] }

/-- An Assembly that has extended its own period under article 105, from Ley 131/2019. -/
def extended2020 : Exception Local Answer :=
  { name := "extended-period"
    summary := "An Assembly that has extended its period, for exceptional circumstances that \
      prevent the normal holding of the elections."
    basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9, c105more, c210,
      c210vacant, l189, l211, l211wait, l232, n55]
    applies := fun _ l => !l.ninth && l.extended
    outcome := fun _ l =>
      .determined
        (counted (prolonged remainder2020 l))
        [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9, c105more, c210,
          c210vacant, l189, l211, l211wait, l232, n55] }

/-- A deputy elected to a seat left unfilled or vacant, in an ordinary period, from Ley 131/2019. -/
def vacancy2020 : Exception Local Answer :=
  { name := "vacant-seat"
    summary := "A deputy elected to a seat that the general election left unfilled or that fell \
      vacant."
    basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9, c210, c210vacant,
      l189, l211, l211wait, l232, n55]
    applies := fun _ l => !l.ninth && !l.extended && l.vacancy
    outcome := fun _ _ =>
      .determined
        (counted (.undetermined [remainder2020]))
        [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9, c210, c210vacant, l189,
          l211, l211wait, l232, n55] }

/-- The rule from 10 April 2019, when the Constitution came into force. The IX Legislatura has the
general answer in it, since Ley 72/1992 still counts the deputies. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular in its ordinary period, under Ley \
          72/1992."
        basis := [c103, c104, c105, c209, e11, e14, d1, dt1]
        outcome := fun _ _ =>
          .determined (assembly years)
            [c103, c104, c105, c209, e11, e14, d1, dt1] }
    exceptions := [extended2019, vacancy2019] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular in its ordinary period, under Ley \
          127/2019."
        basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two]
        outcome := fun _ _ =>
          .determined (counted deputies)
            [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two] }
    exceptions := [ninthLaw, extendedLaw, vacancyLaw] }

/-- The rule from 16 January 2020, when Ley 131/2019 came into force and repealed the rules of 1996.
-/
def since2020 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular in its ordinary period, under Ley \
          127/2019 and Ley 131/2019."
        basis := [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9]
        outcome := fun _ _ =>
          .determined (counted legislature)
            [c103, c104, c105, c209, c166, d1, dt1, l12, l21, l21two, n9] }
    exceptions := [ninth2020, extended2020, vacancy2020] }

/-- Cuba's structure of the legislature cell. The standard question is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ =>
      { ninth := false, extended := false, vacancy := false }
    versions := [since2019, sinceLaw, since2020] }

end OWL.World.CU.Cells.GovLegislatureStructure
