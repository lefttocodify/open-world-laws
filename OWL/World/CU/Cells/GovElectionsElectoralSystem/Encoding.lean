import OWL.World.CU.Cells.GovElectionsElectoralSystem.Local

/-!
# Cuba's electoral system: the encoding

The voters of each municipality, or of each district of a large one, elect the deputies of the
Asamblea Nacional del Poder Popular. There are as many candidates as seats, and each candidate with
more than half of the valid votes is elected: article 124 of Ley 72/1992 from 2 November 1992, and
article 208 of Ley 127/2019 from 13 July 2019. Article 210 of the Constitution of 2019 asks for the
same majority. Neither law orders a second round for a deputy's seat that nobody wins. The Consejo
de Estado chooses between leaving it vacant, giving it to the municipal delegates to fill, and
calling new elections.

The law gives this answer, and version 1 of the topic has no formula for it, so the parts are
undetermined, with a `human` blocker that says so.

Three classes have branches of their own: a seat left unfilled for which the Consejo de Estado has
not yet chosen, a seat left unfilled that the municipal delegates fill, and a seat that falls vacant
during the mandate and that they fill.
-/

namespace OWL.World.CU.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- Ley 72/1992, article 14, first paragraph: the municipality is the constituency, and elects two
deputies at least. -/
def e14 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-14", version := "1992-11-02"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular estará integrada por Diputados elegidos a \
      razón de uno por cada veinte mil (20 000) habitantes de un municipio, o fracción mayor de \
      diez mil (10 000), que es su circunscripción electoral. En el caso que el número de \
      habitantes de un Municipio sea de treinta mil (30 000) o inferior a esa cifra, se eligen \
      siempre dos (2) Diputados." }

/-- Ley 72/1992, article 92, third paragraph: as many candidates as seats. -/
def e92 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-92", version := "1992-11-02"
    language := "es"
    quote := "Cada Asamblea Municipal nomina igual número de candidatos a Delegados a la Asamblea \
      Provincial y a Diputados a la Asamblea Nacional del Poder Popular que aquellos que le \
      corresponda elegir al municipio." }

/-- Ley 72/1992, article 124: more than half of the valid votes elects a deputy. -/
def e124 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-124", version := "1992-11-02"
    language := "es"
    quote := "Se consideran elegidos Delegados a las Asambleas Provinciales y Diputados a la \
      Asamblea Nacional del Poder Popular, los candidatos que, habiendo sido nominados, hayan \
      obtenido más de la mitad del número de votos válidos emitidos en el Municipio o en el \
      Distrito Electoral, según el caso de que se trate." }

/-- Ley 72/1992, article 125: the Consejo de Estado chooses what follows for a seat left
unfilled. -/
def e125 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-125", version := "1992-11-02"
    language := "es"
    quote := "queden plazas vacantes por cualquier causa, se concede al Consejo de Estado las \
      facultades siguientes:" }

/-- Ley 72/1992, article 125 b): the municipal assembly elects the deputy. -/
def e125college : Cite :=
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

/-- Ley 72/1992, article 154: the procedure to fill a seat that falls vacant during the
mandate. -/
def e154 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-154", version := "1992-11-02"
    language := "es"
    quote := "El procedimiento para la nominación y las elecciones a que se refieren los artículos \
      152 y 153 se efectúan en lo atinente, de acuerdo con lo establecido en el artículo 96 de \
      esta Ley." }

/-- Constitution, article 210, first paragraph: more than half of the valid votes. -/
def c210 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "Para que se considere elegido un diputado o un delegado es necesario que haya \
      obtenido más de la mitad del número de votos válidos emitidos en la demarcación electoral \
      de que se trate." }

/-- Constitution, article 210, second paragraph: the law says what follows for a seat not
filled. -/
def c210vacant : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la \
      ley regula la forma en que se procederá." }

/-- Ley 127/2019, article 21.1: the municipality is the constituency. -/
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

/-- Ley 127/2019, article 192: as many candidates as seats. -/
def l192 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-192", version := "2019-07-13"
    language := "es"
    quote := "Los delegados a la Asamblea Municipal del Poder Popular nominan igual número de \
      candidatos a diputado que aquellos que les corresponde elegir al municipio." }

/-- Ley 127/2019, article 208: more than half of the valid votes elects a deputy. -/
def l208 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-208", version := "2019-07-13"
    language := "es"
    quote := "Se considera elegido diputado a la Asamblea Nacional del Poder Popular el candidato \
      que, una vez nominado, haya obtenido más de la mitad del número de votos válidos emitidos \
      en el municipio o Distrito Electoral, según el caso." }

/-- Ley 127/2019, article 211.1: the Consejo de Estado chooses what follows for a seat left
unfilled. -/
def l211 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-211", version := "2019-07-13"
    language := "es"
    quote := "queden cargos vacantes por cualquier causa, se concede al Consejo de Estado las \
      facultades siguientes:" }

/-- Ley 127/2019, article 211.1 b): the municipal delegates elect the deputy. -/
def l211college : Cite :=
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

/-- Ley 127/2019, article 235.2: the majority for a seat that falls vacant during the mandate. -/
def l235 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-235", version := "2019-07-13"
    language := "es"
    quote := "se declara electo el candidato si obtiene más del cincuenta (50) por ciento de los \
      votos válidos emitidos." }

/-- Under Ley 72/1992: the formula, which the topic has no form for. -/
def majority1992 : Blocker :=
  .human e124 "más de la mitad del número de votos válidos emitidos"
    "The law gives the answer, and version 1 of the topic has no formula for it. A candidate with \
    more than half of the valid votes of the municipality or district is elected, and there are as \
    many candidates as seats. For a seat that nobody wins, article 125 orders no second round: the \
    Consejo de Estado may leave it vacant, have the municipal assembly elect the deputy, or call \
    new elections. So the formula is not `twoRound`, and not `plurality`, since the most votes are \
    not enough. Core has no kind for an answer the text gives and a cell cannot write, so `human` \
    stands in for it."

/-- Under Ley 127/2019: the formula, which the topic has no form for. -/
def majority2019 : Blocker :=
  .human l208 "más de la mitad del número de votos válidos emitidos"
    "The law gives the answer, and version 1 of the topic has no formula for it. A candidate with \
    more than half of the valid votes of the municipality or district is elected, and there are as \
    many candidates as seats. For a seat that nobody wins, article 211 orders no second round: the \
    Consejo de Estado may leave it vacant, have the municipal delegates elect the deputy, or call \
    new elections. So the formula is not `twoRound`, and not `plurality`, since the most votes are \
    not enough. Core has no kind for an answer the text gives and a cell cannot write, so `human` \
    stands in for it."

/-- Under Ley 72/1992: what follows for a seat left unfilled. -/
def choice1992 : Blocker :=
  .human e125 "se concede al Consejo de Estado las facultades siguientes"
    "How the seat is filled, if it is. The law leaves the choice to the Consejo de Estado in each \
    case: to leave the seat vacant until the next general elections, to have the municipal \
    assembly elect the deputy, or to call new elections. It gives no test for choosing."

/-- Under Ley 127/2019: what follows for a seat left unfilled. -/
def choice2019 : Blocker :=
  .human l211 "se concede al Consejo de Estado las facultades siguientes"
    "How the seat is filled, if it is. The law leaves the choice to the Consejo de Estado in each \
    case: to leave the seat vacant until the next elections of deputies, to have the municipal \
    delegates elect the deputy, or to call new elections. It gives no test for choosing."

/-- Under Ley 72/1992: the votes that elect a deputy where the municipal assembly fills a seat left
unfilled. -/
def college1992 : Blocker :=
  .human e125college "la función de elegir"
    "How many votes elect the deputy where the members of the municipal assembly vote in place of \
    the voters. Article 125 asks for a secret vote and sends only the nomination to article 96. \
    It can be read to leave article 124 in place, with more than half of the valid votes, or to \
    set no majority, since article 124 counts the votes cast in the municipality or district."

/-- Under Ley 72/1992: the votes that elect a deputy where the municipal assembly fills a seat that
fell vacant during the mandate. -/
def mandate1992 : Blocker :=
  .human e154 "en lo atinente, de acuerdo con lo establecido en el artículo 96"
    "How many votes elect the deputy where the members of the municipal assembly vote in place of \
    the voters. Article 154 sends the election, so far as it applies, to article 96, which is on \
    the nomination and asks for more than half of the votes of the delegates present, by show of \
    hands. It can be read to ask for that majority in the election too, or to leave article 124 in \
    place, with more than half of the valid votes."

/-- Under Ley 127/2019: the votes that elect a deputy where the municipal delegates fill a seat left
unfilled. -/
def college2019 : Blocker :=
  .human l211college "la función de elegir"
    "How many votes elect the deputy where the municipal delegates vote in place of the voters. \
    Article 211 sends only the nomination to article 196, and sets no majority. It can be read to \
    leave in place the more than half of the valid votes of article 208 and of article 210 of the \
    Constitution, or to set none, since article 208 counts the votes cast in the municipality or \
    district, and article 210 leaves to the law what follows for a seat not filled."

/-- Under Ley 127/2019: the formula where the municipal delegates fill a seat that fell vacant
during the mandate, which the topic has no form for. -/
def mandate2019 : Blocker :=
  .human l235 "más del cincuenta (50) por ciento de los votos válidos emitidos"
    "The law gives the answer, and version 1 of the topic has no formula for it. The municipal \
    delegates vote in place of the voters, and the candidate with more than half of their valid \
    votes is elected. The law orders no second round if the candidate falls short. Core has no \
    kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- The rule from 2 November 1992, when Ley 72/1992 came into force. -/
def since1992 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 11, day := 2 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The seats of the Asamblea Nacional del Poder Popular that the voters fill \
          under Ley 72/1992."
        basis := [e14, e92, e124, e125]
        outcome := fun _ _ =>
          .determined { parts := .undetermined [majority1992] } [e14, e92, e124, e125] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A seat that the voters' election left unfilled, before the Consejo de Estado \
           has chosen what follows."
         basis := [e125]
         applies := fun _ l => l.filling == .undecided
         outcome := fun _ _ => .determined { parts := .undetermined [choice1992] } [e125] },
        { name := "college-after-vote"
          summary := "A seat that the voters' election left unfilled, and that the municipal \
            assembly fills as an electoral college."
          basis := [e125, e125college, e124]
          applies := fun _ l => l.filling == .collegeAfterVote
          outcome := fun _ _ =>
            .determined { parts := .undetermined [college1992] } [e125, e125college, e124] },
        { name := "college-in-mandate"
          summary := "A seat that fell vacant during the mandate, and that the municipal assembly \
            fills as an electoral college."
          basis := [e153, e154, e124]
          applies := fun _ l => l.filling == .collegeInMandate
          outcome := fun _ _ =>
            .determined { parts := .undetermined [mandate1992] } [e153, e154, e124] }] }

/-- The rule from 10 April 2019, when the Constitution came into force beside Ley 72/1992. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The seats of the Asamblea Nacional del Poder Popular that the voters fill \
          under the Constitution of 2019 and Ley 72/1992."
        basis := [c210, c210vacant, e14, e92, e124, e125]
        outcome := fun _ _ =>
          .determined { parts := .undetermined [majority1992] }
            [c210, c210vacant, e14, e92, e124, e125] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A seat that the voters' election left unfilled, before the Consejo de Estado \
           has chosen what follows."
         basis := [c210vacant, e125]
         applies := fun _ l => l.filling == .undecided
         outcome := fun _ _ =>
           .determined { parts := .undetermined [choice1992] } [c210vacant, e125] },
        { name := "college-after-vote"
          summary := "A seat that the voters' election left unfilled, and that the municipal \
            assembly fills as an electoral college."
          basis := [c210, c210vacant, e125, e125college, e124]
          applies := fun _ l => l.filling == .collegeAfterVote
          outcome := fun _ _ =>
            .determined { parts := .undetermined [college1992] }
              [c210, c210vacant, e125, e125college, e124] },
        { name := "college-in-mandate"
          summary := "A seat that fell vacant during the mandate, and that the municipal assembly \
            fills as an electoral college."
          basis := [c210, c210vacant, e153, e154, e124]
          applies := fun _ l => l.filling == .collegeInMandate
          outcome := fun _ _ =>
            .determined { parts := .undetermined [mandate1992] }
              [c210, c210vacant, e153, e154, e124] }] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The seats of the Asamblea Nacional del Poder Popular that the voters fill \
          under Ley 127/2019."
        basis := [c210, c210vacant, l21, l21two, l192, l208, l211]
        outcome := fun _ _ =>
          .determined { parts := .undetermined [majority2019] }
            [c210, c210vacant, l21, l21two, l192, l208, l211] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A seat that the voters' election left unfilled, before the Consejo de Estado \
           has chosen what follows."
         basis := [c210vacant, l211]
         applies := fun _ l => l.filling == .undecided
         outcome := fun _ _ =>
           .determined { parts := .undetermined [choice2019] } [c210vacant, l211] },
        { name := "college-after-vote"
          summary := "A seat that the voters' election left unfilled, and that the municipal \
            delegates fill as an electoral college."
          basis := [c210, c210vacant, l211, l211college, l208]
          applies := fun _ l => l.filling == .collegeAfterVote
          outcome := fun _ _ =>
            .determined { parts := .undetermined [college2019] }
              [c210, c210vacant, l211, l211college, l208] },
        { name := "college-in-mandate"
          summary := "A seat that fell vacant during the mandate, and that the municipal delegates \
            fill as an electoral college."
          basis := [c210vacant, l232, l235]
          applies := fun _ l => l.filling == .collegeInMandate
          outcome := fun _ _ =>
            .determined { parts := .undetermined [mandate2019] } [c210vacant, l232, l235] }] }

/-- Cuba's electoral system cell. The standard question is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 11, day := 2 } }
    Local := Local
    fromStandard := fun _ _ => { filling := .voters }
    versions := [since1992, since2019, sinceLaw] }

end OWL.World.CU.Cells.GovElectionsElectoralSystem
