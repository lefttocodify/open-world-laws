import OWL.World.CU.Cells.GovLegislatureSelection.Local

/-!
# Cuba's selection of the legislature: the encoding

The voters of each municipality elect the deputies of the Asamblea Nacional del Poder Popular, by
article 14 of Ley 72/1992 from 2 November 1992 and by article 21 of Ley 127/2019 from 13 July 2019.
Article 104 of the Constitution of 2019 says so too. Both laws count the deputies by the inhabitants
of each municipality. Ley 110/2010, from 2 September 2010, gives their number and lists those of
five provinces. No text in the mirror gives the others, or the inhabitants of any, so the number of
seats is undetermined.

There is no upper chamber. Article 70 of the Constitution of 1976, as printed since 1992, and
article 103 of the Constitution of 2019 make the Assembly the only body that makes laws.

Four classes have branches of their own: an Assembly in which the municipal delegates have filled a
vacant seat; the Assembly that was in office when Ley 72/1992 came into force, whose deputies the
municipal assemblies elected under Ley 37/1982; a later Assembly in which a municipal assembly has
elected the successor of a deputy that it recalled, by article 159 of Ley 37/1982, which stayed in
force until 22 September 1999; and the IX Legislatura once Ley 127/2019 has changed the count of the
seats.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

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

/-- Ley 72/1992, article 14, second paragraph: the voters elect the deputies. -/
def e14voters : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-14", version := "1992-11-02"
    language := "es"
    quote := "Los Diputados serán elegidos por el voto directo de los electores del Municipio." }

/-- Ley 72/1992, article 125 b): a seat left vacant once the voters have voted. -/
def e125 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-125", version := "1992-11-02"
    language := "es"
    quote := "asignar a la Asamblea Municipal del Poder Popular, constituida en Colegio Electoral, \
      la función de elegir al Delegado a la Asamblea Provincial o al Diputado a la Asamblea \
      Nacional del Poder Popular" }

/-- Ley 72/1992, article 153: a seat that falls vacant during the mandate. -/
def e153 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-153", version := "1992-11-02"
    language := "es"
    quote := "En los casos en que durante el mandato resulte vacante un cargo de Diputado, el \
      Consejo de Estado podrá disponer, si así lo considera, que la Asamblea Municipal del Poder \
      Popular, constituida en Colegio Electoral, elija al Diputado para cubrir el cargo." }

/-- Ley 72/1992, second transitional provision: the deputies in office stay on. -/
def et2 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/disposicion-transitoria-segunda"
    version := "1992-11-02", language := "es"
    quote := "Los Delegados a las Asambleas Municipales y Provinciales y los Diputados a la \
      Asamblea Nacional del Poder Popular que se encuentren en funciones al entrar en vigor esta \
      Ley, continuarán ejerciendo sus responsabilidades, hasta tanto tomen posesión los elegidos \
      para esos cargos en las primeras elecciones que se celebren." }

/-- Ley 72/1992, fourth transitional provision: the chapters of Ley 37/1982 that stay in force. -/
def et4 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/disposicion-transitoria-cuarta"
    version := "1992-11-02", language := "es"
    quote := "Se mantienen vigentes los Capítulos I, II, III, IV, V, VI y VII del Título VII que \
      se refiere al modo de cesar en sus funciones los Diputados y Delegados, de la Ley no. 37, de \
      15 de agosto de 1982" }

/-- Ley 72/1992, sole final provision: the electoral law before it. -/
def efinal : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/disposicion-final-unica"
    version := "1992-11-02", language := "es"
    quote := "Se deroga la Ley No. 37 de 15 de agosto de 1982, con excepción de los Capítulos I, \
      II, III, IV, V, VI y VII del Título VII" }

/-- Ley 37/1982, article 11: the deputies counted by the inhabitants of each municipality, in the
law under which those in office on 2 November 1992 were elected. -/
def p11 : Cite :=
  { source := "CU", provision := "go-1982-ex42-ley-37/articulo-11", version := "1982-09-18"
    language := "es"
    quote := "Los Diputados a la Asamblea Nacional del Poder Popular se eligen a razón de uno por \
      cada veinte mil (20 000) habitantes o fracción mayor de diez mil (10 000). En caso que el \
      número de habitantes de un municipio sea inferior a veinte mil (20 000), se elige un \
      Diputado." }

/-- Ley 37/1982, article 120: the municipal assembly elects the deputies. -/
def p120 : Cite :=
  { source := "CU", provision := "go-1982-ex42-ley-37/articulo-120", version := "1982-09-18"
    language := "es"
    quote := "se reúne la Asamblea Municipal para elegir a los Diputados a la Asamblea Nacional" }

/-- Ley 37/1982, article 134, which Ley 72/1992 keeps in force: the municipal assemblies that
elected the deputies are the ones that may recall them. -/
def p134 : Cite :=
  { source := "CU", provision := "go-1982-ex42-ley-37/articulo-134", version := "1982-09-18"
    language := "es"
    quote := "Los delegados a las Asambleas Provinciales y los Diputados a la Asamblea Nacional \
      del Poder Popular sólo pueden ser revocados por las Asambleas Municipales que los \
      eligieron." }

/-- Ley 37/1982, article 159, which Ley 72/1992 keeps in force: the municipal assembly that recalls
a deputy elects another. -/
def p159 : Cite :=
  { source := "CU", provision := "go-1982-ex42-ley-37/articulo-159", version := "1982-09-18"
    language := "es"
    quote := "De revocarse al Diputado en la Asamblea Municipal, ésta elige un nuevo Diputado a la \
      Asamblea Nacional." }

/-- Constitution of 1976, article 70 of the print since 1992: the Assembly alone has the power to
make laws. -/
def k70 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-68"
    version := "1992-07-13", language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution of 1976, article 71 of the print since 1992: the voters elect the deputies who make
up the Assembly. -/
def k71 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-69"
    version := "1992-07-13", language := "es"
    quote := "La Asamblea Nacional del Poder Popular se compone de diputados elegidos por el voto \
      libre, directo y secreto de los electores, en la proporción y según el procedimiento que \
      determina la ley." }

/-- Constitution of 1976, article 136 of the print since 1992, second paragraph: the law says how a
vacant seat is filled. -/
def k136 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-140"
    version := "1992-07-13", language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la ley \
      regula la forma en que se procederá." }

/-- Ley 110/2010, article 1, which rewrites article 1 of Ley 1304/1976: how many municipalities
there are. -/
def n1 : Cite :=
  { source := "CU", provision := "go-2010-ex23-ley-110/articulo-1"
    version := "2010-09-02", language := "es"
    quote := "se divide en quince provincias y en ciento sesenta y ocho municipios, incluyendo el \
      municipio especial Isla de la Juventud" }

/-- Ley 110/2010, first transitional provision: the new division is fully in force only later. -/
def nt1 : Cite :=
  { source := "CU", provision := "go-2010-ex23-ley-110/disposicion-transitoria-primera"
    version := "2010-09-02", language := "es"
    quote := "La división político-administrativa que se establece por la presente Ley entra \
      plenamente en vigor una vez que queden instaurados los órganos provinciales del Poder \
      Popular en el caso de las provincias de Mayabeque y Artemisa que se constituyen" }

/-- Constitution, article 103: the Assembly alone has the power to make laws. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 104: the voters elect the deputies who make up the Assembly. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y \
      según el procedimiento que determina la ley." }

/-- Constitution, article 209, first paragraph: the law sets the number of deputies. -/
def c209 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-209", version := "2019-04-10"
    language := "es"
    quote := "La ley determina la cantidad de diputados que integran la Asamblea Nacional del \
      Poder Popular y de delegados que componen las asambleas municipales del Poder \
      Popular, en proporción al número de habitantes de las respectivas demarcaciones \
      en que, a los efectos electorales, se divide el territorio nacional." }

/-- Constitution, article 210, second paragraph: the law says how a vacant seat is filled. -/
def c210 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la \
      ley regula la forma en que se procederá." }

/-- Constitution, first special provision: the deputies of the IX Legislatura stay on. -/
def special : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-especial-primera"
    version := "2019-04-10", language := "es"
    quote := "Los diputados a la Asamblea Nacional del Poder Popular de la IX Legislatura se \
      mantienen en sus cargos hasta tanto concluya su mandato." }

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
      cinco mil (45 000) o cifra inferior a esta, se eligen siempre dos (2) diputados, uno de \
      ellos delegado a su Asamblea Municipal del Poder Popular." }

/-- Ley 127/2019, article 21.3: the voters elect the deputies. -/
def l21voters : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-21", version := "2019-07-13"
    language := "es"
    quote := "Los diputados son elegidos por el voto libre, igual, directo y secreto de los \
      electores" }

/-- Ley 127/2019, article 211.1 b): a seat left vacant once the voters have voted. -/
def l211 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-211", version := "2019-07-13"
    language := "es"
    quote := "asignar a los delegados a la Asamblea Municipal del Poder Popular correspondiente, \
      constituidos en Colegio Electoral en representación de los electores, la función de elegir \
      al diputado a la Asamblea Nacional del Poder Popular" }

/-- Ley 127/2019, article 232: a seat that falls vacant during the mandate. -/
def l232 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-232", version := "2019-07-13"
    language := "es"
    quote := "Si durante el mandato resulta vacante un cargo de diputado, el Consejo de Estado \
      dispone, si así lo considera, que los delegados a la Asamblea Municipal del Poder Popular \
      correspondiente, constituidos en Colegio Electoral, elijan a otro diputado para cubrir el \
      cargo" }

/-- Under Ley 37/1982: which municipalities there were. -/
def divisions1982 : Blocker :=
  .gap "the Ley No. 1304 of 3 July 1976, on the political and administrative division, so far as \
    it was in force when the deputies in office on 2 November 1992 were elected, on a day from 18 \
    September 1982 to 1 November 1992 that no text read names, and which the text mirror does not \
    hold: which municipalities there were, since article 11 of Ley 37/1982 counts the deputies \
    municipality by municipality"

/-- Under Ley 37/1982: the population of each municipality. -/
def population1982 : Blocker :=
  .fact "the number of inhabitants of each municipality when the deputies in office on 2 November \
    1992 were elected, by which article 11 of Ley 37/1982 gives it one deputy for each 20,000 and \
    one for a fraction above 10,000, and one where it has fewer than 20,000"

/-- Under Ley 72/1992, before Ley 110/2010: which municipalities there were. -/
def divisions : Blocker :=
  .gap "the Ley No. 1304 of 3 July 1976, on the political and administrative division, so far as \
    it was in force on each day from 2 November 1992 to 1 September 2010, and which the text \
    mirror does not hold: which municipalities there were, since article 14 of Ley 72/1992 counts \
    the deputies municipality by municipality"

/-- Under Ley 72/1992, since Ley 110/2010: which municipalities there were in the other provinces.
-/
def divisions2010 : Blocker :=
  .gap "the articles of the Ley No. 1304 of 3 July 1976 that list the municipalities of the \
    provinces other than Pinar del Río, La Habana, Artemisa, Mayabeque and Matanzas, so far as \
    they were in force on each day from 2 September 2010 to 12 July 2019, and those that list the \
    municipalities before Ley 110/2010, so far as they still applied, which the text mirror does \
    not hold: Ley 110/2010 lists the municipalities of those five provinces alone, and article 14 \
    of Ley 72/1992 counts the deputies municipality by municipality"

/-- Since Ley 110/2010: whether its division was already fully in force. -/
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

/-- From Ley 127/2019: which municipalities there are in the other provinces. -/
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

/-- How many seats the municipal delegates have filled. -/
def filled : Blocker :=
  .fact "how many seats of the Asamblea Nacional del Poder Popular the Consejo de Estado has had \
    the municipal delegates, constituted as an electoral college, fill, which are then not seats \
    that the voters filled"

/-- How many seats have been filled since 2 November 1992 among the deputies then in office. -/
def filled1992 : Blocker :=
  .fact "how many seats of the deputies in office on 2 November 1992 the Consejo de Estado has \
    since had the municipal assemblies, constituted as an electoral college, fill under article \
    153 of Ley 72/1992, which are then not seats that they filled under Ley 37/1982"

/-- Whether a municipal assembly could itself elect the successor of a deputy it recalled, once the
voters elected the deputies. -/
def successor : Blocker :=
  .human p159 "ésta elige un nuevo Diputado a la Asamblea Nacional"
    "Whether a municipal assembly may itself elect the successor of a deputy that it recalls, once \
      the voters elect the deputies. Article 159 of Ley 37/1982, which the fourth transitional \
      provision of Ley 72/1992 keeps in force, says that it elects a new one, which can be read \
      to add a seat that the municipal assembly fills on its own. Articles 134, 158 and 159 speak \
      of the municipal assembly that elected the deputy, article 14 of Ley 72/1992 has the voters \
      elect them, and its article 153 has the municipal assembly fill a vacant seat as an \
      electoral college, if the Consejo de Estado so decides, which can be read to leave no other \
      way."

/-- No second chamber, under the Constitution of 1976. -/
def single1992 : Outcome (List Seats) :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [k70, k71]

/-- No second chamber, under the Constitution of 2019. -/
def single : Outcome (List Seats) :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- Every deputy elected by the municipal assemblies, counted by Ley 37/1982. -/
def assemblies1982 : List Seats :=
  [{ seats := .undetermined [divisions1982, population1982]
     selection := .indirect (.other "Asamblea Municipal") }]

/-- The deputies counted by Ley 37/1982, some of them elected since by the municipal assemblies as
electoral colleges under Ley 72/1992. -/
def mixed1982 : List Seats :=
  [{ seats := .undetermined [divisions1982, population1982, filled1992]
     selection := .indirect (.other "Asamblea Municipal") },
    { seats := .undetermined [filled1992], selection := .indirect .electoralCollege }]

/-- Every deputy elected by the voters, counted by Ley 72/1992 before Ley 110/2010. -/
def voters1992 : List Seats :=
  [{ seats := .undetermined [divisions, population], selection := .direct }]

/-- The deputies counted by Ley 72/1992 before Ley 110/2010, some of them elected by the municipal
delegates. -/
def mixed1992 : List Seats :=
  [{ seats := .undetermined [divisions, population, filled], selection := .direct },
    { seats := .undetermined [filled], selection := .indirect .electoralCollege }]

/-- Every deputy elected by the voters, counted by Ley 72/1992 since Ley 110/2010. -/
def voters2010 : List Seats :=
  [{ seats := .undetermined [divisions2010, fullEffect, population], selection := .direct }]

/-- The deputies counted by Ley 72/1992 since Ley 110/2010, some of them elected by the municipal
delegates. -/
def mixed2010 : List Seats :=
  [{ seats := .undetermined [divisions2010, fullEffect, population, filled], selection := .direct },
    { seats := .undetermined [filled], selection := .indirect .electoralCollege }]

/-- Every deputy elected by the voters, counted by Ley 127/2019. -/
def voters2019 : List Seats :=
  [{ seats := .undetermined [municipalities, fullEffect, inhabitants], selection := .direct }]

/-- The deputies counted by Ley 127/2019, some of them elected by the municipal
delegates. -/
def mixed2019 : List Seats :=
  [{ seats := .undetermined [municipalities, fullEffect, inhabitants, filled]
     selection := .direct },
    { seats := .undetermined [filled], selection := .indirect .electoralCollege }]

/-- The rule from 2 November 1992, when Ley 72/1992 came into force. -/
def since1992 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 11, day := 2 }
        stop := some { year := 2010, month := 9, day := 1 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular as the voters elect it under the \
          Constitution of 1976 and Ley 72/1992."
        basis := [k70, k71, e14, e14voters]
        outcome := fun _ _ =>
          .determined
            { lower := .determined voters1992 [k71, e14, e14voters], upper := single1992 }
            [k70, k71, e14, e14voters] }
    exceptions :=
      [{ name := "deputies-in-office"
         summary := "The Assembly whose deputies were in office when Ley 72/1992 came into force, \
           whom the municipal assemblies had elected under Ley 37/1982."
         basis := [et2, efinal, p11, p120, p134, p159, k70, k71, k136, e153]
         applies := fun _ l => l.assembly == .sitting
         outcome := fun _ l =>
           .determined
             { lower :=
                 if l.college then
                   .determined mixed1982 [et2, efinal, p11, p120, p134, p159, k136, e153]
                 else .determined assemblies1982 [et2, efinal, p11, p120, p134, p159]
               upper := single1992 }
             [et2, efinal, p11, p120, p134, p159, k70, k71, k136, e153] },
        { name := "recalled-deputy"
          summary := "An Assembly elected under Ley 72/1992 in which, by 22 September 1999, a \
            municipal assembly recalled a deputy and elected another."
          basis := [k70, k71, k136, e14, e14voters, e153, et4, p159]
          applies := fun _ l => l.assembly == .recalled
          outcome := fun _ l =>
            .determined
              { lower :=
                  if l.college then .undetermined [successor, divisions, population, filled]
                  else .undetermined [successor, divisions, population]
                upper := single1992 }
              [k70, k71, k136, e14, e14voters, e153, et4, p159] },
        { name := "vacant-seat"
          summary := "An Assembly in which the municipal assembly, constituted as an electoral \
            college, has filled a vacant seat."
          basis := [k70, k71, k136, e14, e14voters, e125, e153]
          applies := fun _ l => l.college && l.assembly != .sitting && l.assembly != .recalled
          outcome := fun _ _ =>
            .determined
              { lower := .determined mixed1992 [k71, k136, e14, e14voters, e125, e153]
                upper := single1992 }
              [k70, k71, k136, e14, e14voters, e125, e153] }] }

/-- The rule from 2 September 2010, when Ley 110/2010 came into force. That law changes only which
municipalities the seats are counted by. -/
def since2010 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2010, month := 9, day := 2 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular as the voters elect it under the \
          Constitution of 1976 and Ley 72/1992, with the municipalities of Ley 110/2010."
        basis := [k70, k71, e14, e14voters, n1, nt1]
        outcome := fun _ _ =>
          .determined
            { lower := .determined voters2010 [k71, e14, e14voters, n1, nt1], upper := single1992 }
            [k70, k71, e14, e14voters, n1, nt1] }
    exceptions :=
      [{ name := "deputies-in-office"
         summary := "The Assembly whose deputies were in office when Ley 72/1992 came into force, \
           whom the municipal assemblies had elected under Ley 37/1982."
         basis := [et2, efinal, p11, p120, p134, p159, k70, k71, k136, e153]
         applies := fun _ l => l.assembly == .sitting
         outcome := fun _ l =>
           .determined
             { lower :=
                 if l.college then
                   .determined mixed1982 [et2, efinal, p11, p120, p134, p159, k136, e153]
                 else .determined assemblies1982 [et2, efinal, p11, p120, p134, p159]
               upper := single1992 }
             [et2, efinal, p11, p120, p134, p159, k70, k71, k136, e153] },
        { name := "recalled-deputy"
          summary := "An Assembly elected under Ley 72/1992 in which, by 22 September 1999, a \
            municipal assembly recalled a deputy and elected another."
          basis := [k70, k71, k136, e14, e14voters, e153, et4, p159, n1, nt1]
          applies := fun _ l => l.assembly == .recalled
          outcome := fun _ l =>
            .determined
              { lower :=
                  if l.college then
                    .undetermined [successor, divisions2010, fullEffect, population, filled]
                  else .undetermined [successor, divisions2010, fullEffect, population]
                upper := single1992 }
              [k70, k71, k136, e14, e14voters, e153, et4, p159, n1, nt1] },
        { name := "vacant-seat"
          summary := "An Assembly in which the municipal assembly, constituted as an electoral \
            college, has filled a vacant seat."
          basis := [k70, k71, k136, e14, e14voters, n1, nt1, e125, e153]
          applies := fun _ l => l.college && l.assembly != .sitting && l.assembly != .recalled
          outcome := fun _ _ =>
            .determined
              { lower := .determined mixed2010 [k71, k136, e14, e14voters, n1, nt1, e125, e153]
                upper := single1992 }
              [k70, k71, k136, e14, e14voters, n1, nt1, e125, e153] }] }

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular as the voters elect it under the \
          Constitution of 2019 and Ley 72/1992."
        basis := [c103, c104, c209, e14, e14voters, n1, nt1]
        outcome := fun _ _ =>
          .determined
            { lower := .determined voters2010 [c104, c209, e14, e14voters, n1, nt1]
              upper := single }
            [c103, c104, c209, e14, e14voters, n1, nt1] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "An Assembly in which the municipal assembly, constituted as an electoral \
           college, has filled a vacant seat."
         basis := [c103, c104, c209, c210, e14, e14voters, e125, e153, n1, nt1]
         applies := fun _ l => l.college
         outcome := fun _ _ =>
           .determined
             { lower :=
                 .determined mixed2010 [c104, c209, c210, e14, e14voters, e125, e153, n1, nt1]
               upper := single }
             [c103, c104, c209, c210, e14, e14voters, e125, e153, n1, nt1] }] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular as the voters elect it under Ley \
          127/2019."
        basis := [c103, c104, c209, l21, l21two, l21voters, n1, nt1]
        outcome := fun _ _ =>
          .determined
            { lower := .determined voters2019 [c104, c209, l21, l21two, l21voters, n1, nt1]
              upper := single }
            [c103, c104, c209, l21, l21two, l21voters, n1, nt1] }
    exceptions :=
      [{ name := "ninth-legislature"
         summary := "The IX Legislatura, whose deputies were elected before Ley 127/2019 and \
           counted by the law before it."
         basis := [c103, c104, special, c210, e14, e125, e153, l232, n1, nt1]
         applies := fun _ l => l.assembly == .ninth
         outcome := fun _ l =>
           .determined
             { lower :=
                 if l.college then
                   .determined mixed2010 [c104, special, c210, e14, e125, e153, l232, n1, nt1]
                 else .determined voters2010 [c104, special, e14, n1, nt1]
               upper := single }
             [c103, c104, special, c210, e14, e125, e153, l232, n1, nt1] },
        { name := "vacant-seat"
          summary := "An Assembly in which the municipal delegates, constituted as an electoral \
            college, have filled a vacant seat."
          basis := [c103, c104, c209, c210, l21, l21two, l21voters, l211, l232, n1, nt1]
          applies := fun _ l => l.college && l.assembly != .ninth
          outcome := fun _ _ =>
            .determined
              { lower :=
                  .determined mixed2019
                    [c104, c209, c210, l21, l21two, l21voters, l211, l232, n1, nt1]
                upper := single }
              [c103, c104, c209, c210, l21, l21two, l21voters, l211, l232, n1, nt1] }] }

/-- Cuba's selection of the legislature cell. The standard question is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 11, day := 2 } }
    Local := Local
    fromStandard := fun _ _ => { assembly := .ordinary, college := false }
    versions := [since1992, since2010, since2019, sinceLaw] }

end OWL.World.CU.Cells.GovLegislatureSelection
