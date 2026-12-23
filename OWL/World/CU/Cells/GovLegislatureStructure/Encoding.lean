import OWL.World.CU.Cells.GovLegislatureStructure.Local

/-!
# Cuba's structure of the legislature: the encoding

Article 103 of the Constitution of 2019 makes the Asamblea Nacional del Poder Popular the only body
with the power to make laws, and article 104 makes it up of deputies, so there is one chamber.
Article 105 has it elected for five years. Article 209 leaves the number of deputies to the law.
Until 12 July 2019 that is the Ley 72 of 1992, which the text mirror does not hold. From 13
July 2019 article 21 of Ley 127/2019 counts the deputies by the inhabitants of each municipality,
which no text in the mirror gives.

Three classes have branches of their own. The first special provision keeps the deputies of the IX
Legislatura in office until a mandate that the law before the Constitution set. Article 105 lets
the Assembly extend its period while exceptional circumstances subsist. And a deputy elected to a
seat left unfilled or vacant serves for a time that the texts in the mirror do not settle.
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

/-- Constitution, first final provision: the Constitution before this one. -/
def fin1 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-final-primera"
    version := "2019-04-10", language := "es"
    quote := "Se deroga la Constitución de la República de Cuba, de 24 de febrero de 1976, tal \
      como quedó redactada por las reformas de 1978, 1992 y 2002." }

/-- Constitution, article 166: a law fixes how many municipalities there are. -/
def c166 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-166", version := "2019-04-10"
    language := "es"
    quote := "El territorio nacional, para los fines político-administrativos, se divide en \
      provincias y municipios; su número, límites y denominación se establecen en la \
      ley." }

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

/-- Ley 127/2019, article 232: a seat that falls vacant during the mandate. -/
def l232 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-232", version := "2019-07-13"
    language := "es"
    quote := "Si durante el mandato resulta vacante un cargo de diputado, el Consejo de Estado \
      dispone, si así lo considera, que los delegados a la Asamblea Municipal del \
      Poder Popular correspondiente, constituidos en Colegio Electoral, elijan a otro \
      diputado para cubrir el cargo" }

/-- Until Ley 127/2019: the law that set the number of deputies. -/
def electoral : Blocker :=
  .gap "the Ley No. 72, 'Ley Electoral', of 29 October 1992, which the first final provision of \
    Ley 127/2019 repeals, so far as it was in force from 10 April to 12 July 2019, and which \
    the text mirror does not hold: how many deputies make up the Asamblea Nacional del Poder \
    Popular, under articles 104 and 209 of the Constitution"

/-- Until Ley 127/2019: the law on seats left unfilled or vacant. -/
def filling : Blocker :=
  .gap "the Ley No. 72, 'Ley Electoral', of 29 October 1992, which the first final provision of \
    Ley 127/2019 repeals, so far as it was in force from 10 April to 12 July 2019, and which \
    the text mirror does not hold: how a seat in the Asamblea Nacional del Poder Popular \
    left unfilled or vacant is filled, under article 210 of the Constitution, and for how \
    long the deputy elected to it serves"

/-- From Ley 127/2019: which municipalities there are. -/
def municipalities : Blocker :=
  .gap "the law that fixes the number, limits and names of the municipalities, under article 166 \
    of the Constitution, for each day from 13 July 2019, and which the text mirror does not \
    hold: article 21 of Ley 127/2019 counts the deputies municipality by municipality"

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
      period, and article 189 of the law has all the deputies elected on one day every \
      five years, which can be read to end every deputy's time with the Assembly's."

/-- The law under which the IX Legislatura was elected. -/
def former : Blocker :=
  .gap "the Constitution of 24 February 1976, as drafted by the reforms of 1978, 1992 and 2002, \
    which the first final provision of the Constitution repeals, and the Ley No. 72, 'Ley \
    Electoral', of 29 October 1992, which the first final provision of Ley 127/2019 repeals, \
    so far as each was in force when the deputies of the IX Legislatura were elected, and \
    which the text mirror does not hold: how many deputies that Assembly has, and for how \
    long they were elected"

/-- How long an extended period lasts, which the text leaves to the circumstances. -/
def extension : Blocker :=
  .human c105more "mientras subsistan tales circunstancias"
    "How long the members serve once the Assembly has extended its period: article \
      105 lets the extension last while the exceptional circumstances that prevent the \
      normal holding of the elections subsist, and sets no number of years. Whether \
      they subsist is for a person to judge, and a tenure writes a term only as a \
      number."

/-- Five years, the period for which article 105 has the Assembly elected. -/
def years : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [c105]

/-- Five years, from Ley 127/2019, whose article 12 gives the period for the deputies themselves. -/
def deputies : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [c105, l12]

/-- The term in an Assembly that has extended its period, with what stands in the way of a deputy
elected to a vacant seat. -/
def prolonged : Blocker → Local → Outcome Tenure :=
  fun b l => if l.vacancy then .undetermined [extension, b] else .undetermined [extension]

/-- The term in the IX Legislatura, with every blocker that applies. -/
def inherited : Blocker → Local → Outcome Tenure :=
  fun b l =>
    if l.extended then
      if l.vacancy then .undetermined [former, extension, b] else .undetermined [former, extension]
    else
      if l.vacancy then .undetermined [former, b] else .undetermined [former]

/-- No second chamber: the Assembly alone has the power to make laws. -/
def single : Outcome Chamber :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- The Assembly before Ley 127/2019, with the term of the deputy asked about. -/
def assembly : Outcome Tenure → Answer :=
  fun t => { lower := { seats := .undetermined [electoral], term := t }, upper := single }

/-- The Assembly from Ley 127/2019, with the term of the deputy asked about. -/
def counted : Outcome Tenure → Answer :=
  fun t =>
    { lower := { seats := .undetermined [municipalities, inhabitants], term := t }
      upper := single }

/-- The IX Legislatura, before Ley 127/2019. It comes before the other classes, whose blockers its
term also lists where they apply. -/
def ninth2019 : Exception Local Answer :=
  { name := "ninth-legislature"
    summary := "The IX Legislatura, whose deputies were in office when the Constitution came \
      into force."
    basis := [c103, c104, sp1, fin1, c105more, c210, c210vacant]
    applies := fun _ l => l.ninth
    outcome := fun _ l =>
      .determined
        { lower := { seats := .undetermined [former], term := inherited filling l }
          upper := single }
        [c103, c104, sp1, fin1, c105more, c210, c210vacant] }

/-- An Assembly that has extended its own period under article 105, before Ley 127/2019. -/
def extended2019 : Exception Local Answer :=
  { name := "extended-period"
    summary := "An Assembly that has extended its period, for exceptional circumstances that \
      prevent the normal holding of the elections."
    basis := [c103, c104, c105, c209, c105more, c210, c210vacant]
    applies := fun _ l => !l.ninth && l.extended
    outcome := fun _ l =>
      .determined
        (assembly (prolonged filling l))
        [c103, c104, c105, c209, c105more, c210, c210vacant] }

/-- A deputy elected to a seat left unfilled or vacant, in an ordinary period, before Ley 127/2019.
-/
def vacancy2019 : Exception Local Answer :=
  { name := "vacant-seat"
    summary := "A deputy elected to a seat that the general election left unfilled or that fell \
      vacant."
    basis := [c103, c104, c105, c209, c210, c210vacant]
    applies := fun _ l => !l.ninth && !l.extended && l.vacancy
    outcome := fun _ _ =>
      .determined
        (assembly (.undetermined [filling]))
        [c103, c104, c105, c209, c210, c210vacant] }

/-- The IX Legislatura, from Ley 127/2019. It comes before the other classes, whose blockers its
term also lists where they apply. -/
def ninthLaw : Exception Local Answer :=
  { name := "ninth-legislature"
    summary := "The IX Legislatura, whose deputies were in office when the Constitution came \
      into force."
    basis := [c103, c104, sp1, fin1, c105more, c210, c210vacant, l189, l211, l232, l12]
    applies := fun _ l => l.ninth
    outcome := fun _ l =>
      .determined
        { lower := { seats := .undetermined [former], term := inherited remainder l }
          upper := single }
        [c103, c104, sp1, fin1, c105more, c210, c210vacant, l189, l211, l232, l12] }

/-- An Assembly that has extended its own period under article 105, from Ley 127/2019. -/
def extendedLaw : Exception Local Answer :=
  { name := "extended-period"
    summary := "An Assembly that has extended its period, for exceptional circumstances that \
      prevent the normal holding of the elections."
    basis := [c103, c104, c105, c209, c166, l12, l21, l21two, c105more, c210, c210vacant, l189,
      l211, l232]
    applies := fun _ l => !l.ninth && l.extended
    outcome := fun _ l =>
      .determined
        (counted (prolonged remainder l))
        [c103, c104, c105, c209, c166, l12, l21, l21two, c105more, c210, c210vacant, l189, l211,
          l232] }

/-- A deputy elected to a seat left unfilled or vacant, in an ordinary period, from Ley 127/2019. -/
def vacancyLaw : Exception Local Answer :=
  { name := "vacant-seat"
    summary := "A deputy elected to a seat that the general election left unfilled or that fell \
      vacant."
    basis := [c103, c104, c105, c209, c166, l12, l21, l21two, c210, c210vacant, l189, l211, l232]
    applies := fun _ l => !l.ninth && !l.extended && l.vacancy
    outcome := fun _ _ =>
      .determined
        (counted (.undetermined [remainder]))
        [c103, c104, c105, c209, c166, l12, l21, l21two, c210, c210vacant, l189, l211, l232] }

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular in its ordinary period, before Ley \
          127/2019."
        basis := [c103, c104, c105, c209]
        outcome := fun _ _ =>
          .determined (assembly years)
            [c103, c104, c105, c209] }
    exceptions := [ninth2019, extended2019, vacancy2019] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular in its ordinary period, under Ley \
          127/2019."
        basis := [c103, c104, c105, c209, c166, l12, l21, l21two]
        outcome := fun _ _ =>
          .determined (counted deputies)
            [c103, c104, c105, c209, c166, l12, l21, l21two] }
    exceptions := [ninthLaw, extendedLaw, vacancyLaw] }

/-- Cuba's structure of the legislature cell. The standard question is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ =>
      { ninth := false, extended := false, vacancy := false }
    versions := [since2019, sinceLaw] }

end OWL.World.CU.Cells.GovLegislatureStructure
