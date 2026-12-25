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

Three classes have branches of their own: an Assembly in which the municipal delegates have filled
a vacant seat, the Assembly that was in office when Ley 72/1992 came into force, and the IX
Legislatura once Ley 127/2019 has changed the count of the seats.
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

/-- Ley 72/1992, sole final provision: the electoral law before it. -/
def efinal : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/disposicion-final-unica"
    version := "1992-11-02", language := "es"
    quote := "Se deroga la Ley No. 37 de 15 de agosto de 1982, con excepción de los Capítulos I, \
      II, III, IV, V, VI y VII del Título VII" }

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

/-- The law under which the deputies in office on 2 November 1992 were elected. -/
def earlier : Blocker :=
  .gap "the Ley No. 37 of 15 August 1982, 'Ley Electoral', which the sole final provision of Ley \
    72/1992 repeals but for seven chapters of its Title VII, and the wording before 13 July 1992 \
    of the article of the Constitution of 24 February 1976 on who makes up the Asamblea Nacional \
    del Poder Popular, article 71 as printed since that day, so far as each was in force when the \
    deputies in office on 2 November 1992 were elected, and which the text mirror does not hold: \
    who elected those deputies, and how many they were"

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

/-- No second chamber, under the Constitution of 1976. -/
def single1992 : Outcome (List Seats) :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [k70, k71]

/-- No second chamber, under the Constitution of 2019. -/
def single : Outcome (List Seats) :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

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
         summary := "The Assembly whose deputies were in office when Ley 72/1992 came into force."
         basis := [et2, efinal, k70, k71]
         applies := fun _ l => l.assembly == .sitting
         outcome := fun _ _ =>
           .determined { lower := .undetermined [earlier], upper := single1992 }
             [et2, efinal, k70, k71] },
        { name := "vacant-seat"
          summary := "An Assembly in which the municipal assembly, constituted as an electoral \
            college, has filled a vacant seat."
          basis := [k70, k71, k136, e14, e14voters, e125, e153]
          applies := fun _ l => l.college && l.assembly != .sitting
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
         summary := "The Assembly whose deputies were in office when Ley 72/1992 came into force."
         basis := [et2, efinal, k70, k71]
         applies := fun _ l => l.assembly == .sitting
         outcome := fun _ _ =>
           .determined { lower := .undetermined [earlier], upper := single1992 }
             [et2, efinal, k70, k71] },
        { name := "vacant-seat"
          summary := "An Assembly in which the municipal assembly, constituted as an electoral \
            college, has filled a vacant seat."
          basis := [k70, k71, k136, e14, e14voters, n1, nt1, e125, e153]
          applies := fun _ l => l.college && l.assembly != .sitting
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
         basis := [c103, c104, special, c210, l232, n1, nt1]
         applies := fun _ l => l.assembly == .ninth
         outcome := fun _ l =>
           .determined
             { lower :=
                 if l.college then .determined mixed2010 [c104, special, c210, l232, n1, nt1]
                 else .determined voters2010 [c104, special, n1, nt1]
               upper := single }
             [c103, c104, special, c210, l232, n1, nt1] },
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
