import OWL.World.ES.Cells.GovProsecutionChief.Local

/-!
# Spain's chief prosecutor: the encoding

Article 124.4 of the Constitution has the King appoint the Fiscal General del Estado on the
Government's proposal, having heard the General Council of the Judiciary, and article 124.3 leaves
the statute of the public prosecution service to a law. Until 1 February 1982 the Statute of the
Public Prosecution Service of 21 June 1926, which the text mirror does not hold, governed the rest.
From 2 February 1982 the Organic Statute of the Public Prosecution Service, Law 50/1981, has the
King appoint and remove the Fiscal General on the Government's proposal, having first heard the
council, and sets no term. No member of the service takes orders or indications except from a
superior, and for the Fiscal General the Statute sends to its articles 8 and following, under
which the Government and the regions' governments may only ask for an action that the Fiscal
General resolves. From 11 October 2007 the term is four years, not renewable, and ends also when
the Government that proposed the holder leaves office, and the Council of Ministers removes the
holder for a cause the Statute states. From that day two holders are answered apart: one who has
held the office for less than two years, for whom article 31.2 lifts the bar on renewing the
mandate and puts no number in its place, so that the general limit answers only once they have
held it two years, and the one who held the office on 11 October 2007, whom the ninth transitional
provision keeps in office with no term, until a cause of article 31.1.
-/

namespace OWL.World.ES.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- Where the mirror was searched for a term of the Fiscal General before 11 October 2007, and
for what. Declared with `abbrev`, so that the proofs that a branch and an answer rest on
something see through the name to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at a23bcef, boe-a-1982-837, every provision and wording: mandato, duración, \
    cese, cesado, cesar, cesará, cesarán, each within 150 characters of Fiscal General",
   "text mirror, ES at a23bcef, every norm, every provision and wording: Fiscal General del \
    Estado"]

/-- Constitution, article 124.4: the appointment. -/
def a124 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-124", version := "1978-12-29"
    language := "es"
    quote := "El Fiscal General del Estado será nombrado por el Rey, a propuesta del Gobierno, \
      oído el Consejo General del Poder Judicial." }

/-- Constitution, article 124.3: the service's statute, left to a law. -/
def a124law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-124", version := "1978-12-29"
    language := "es"
    quote := "La ley regulará el estatuto orgánico del Ministerio Fiscal." }

/-- Organic Statute of the Public Prosecution Service, article 29.1, in its wording of 2 February
1982: the King appoints and removes. -/
def s29 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-29", version := "1982-02-02"
    language := "es"
    quote := "El Fiscal General del Estado será nombrado y cesado por el Rey, a propuesta del \
      Gobierno, oído previamente el Consejo General del Poder Judicial, eligiéndolo entre \
      juristas españoles de reconocido prestigio con más de quince años de ejercicio efectivo de \
      su profesión." }

/-- Article 29.1, in its wording of 11 October 2007: the King appoints. -/
def s29y2007 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-29", version := "2007-10-11"
    language := "es"
    quote := "El Fiscal General del Estado será nombrado por el Rey, a propuesta del Gobierno, \
      oído previamente el Consejo General del Poder Judicial, eligiéndolo entre juristas \
      españoles de reconocido prestigio con más de quince años de ejercicio efectivo de su \
      profesión." }

/-- Article 29.2, in its wording of 11 October 2007: the candidate may appear before a committee
of the Congress. -/
def s29hearing : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-29", version := "2007-10-11"
    language := "es"
    quote := "Recibido el informe del Consejo General del Poder Judicial, el Gobierno comunicará \
      su propuesta al Congreso de los Diputados, a fin de que pueda disponer la comparecencia de \
      la persona elegida ante la Comisión correspondiente de la Cámara, en los términos que \
      prevea su reglamento a los efectos de que se puedan valorar los méritos e idoneidad del \
      candidato propuesto." }

/-- Article 31.1, from 11 October 2007: the term. -/
def s31term : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-31", version := "2007-10-11"
    language := "es"
    quote := "El mandato del Fiscal General del Estado tendrá una duración de cuatro años." }

/-- Article 31.1, from 11 October 2007: the only causes for which the holder leaves before the
term ends. -/
def s31causes : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-31", version := "2007-10-11"
    language := "es"
    quote := "Antes de que concluya dicho mandato únicamente podrá cesar por los siguientes \
      motivos: a) a petición propia, b) por incurrir en alguna de las incompatibilidades o \
      prohibiciones establecidas en esta Ley, c) en caso de incapacidad o enfermedad que lo \
      inhabilite para el cargo, d) por incumplimiento grave o reiterado de sus funciones, e) \
      cuando cese el Gobierno que lo hubiera propuesto." }

/-- Article 31.2, from 11 October 2007: the mandate cannot be renewed. -/
def s31renew : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-31", version := "2007-10-11"
    language := "es"
    quote := "El mandato del Fiscal General del Estado no podrá ser renovado, excepto en los \
      supuestos en que el titular hubiera ostentado el cargo durante un periodo inferior a dos \
      años." }

/-- Article 31.3, from 11 October 2007: the Council of Ministers finds the causes. -/
def s31council : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-31", version := "2007-10-11"
    language := "es"
    quote := "La existencia de las causas de cese mencionadas en los apartados a), b), c) y d) del \
      número anterior será apreciada por el Consejo de Ministros." }

/-- The ninth transitional provision, from 11 October 2007: former holders may be proposed
again. -/
def t9 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/disposicion-transitoria-novena"
    version := "2007-10-11", language := "es"
    quote := "Quienes hubieran desempeñado el cargo de Fiscal General del Estado con anterioridad \
      a la entrada en vigor de la presente Ley no quedarán por ello excluidos de la posibilidad \
      de ser propuestos por el Gobierno conforme al artículo Veintinueve del Estatuto Orgánico \
      del Ministerio Fiscal." }

/-- The ninth transitional provision, from 11 October 2007, its first paragraph: the holder on
that day stays until a cause of article 31.1. -/
def t9first : Cite :=
  { source := "ES", provision := "boe-a-1982-837/disposicion-transitoria-novena"
    version := "2007-10-11", language := "es"
    quote := "Quien desempeñe las funciones de Fiscal General del Estado a la entrada en vigor de \
      la presente Ley continuará en el ejercicio de su cargo hasta que se produzca su cese, que \
      sólo tendrá lugar cuando concurra alguno de los supuestos previstos por los apartados a), \
      b), c), d) y e) del artículo Treinta y Uno, apartado uno del Estatuto Orgánico del \
      Ministerio Fiscal." }

/-- Article 55, from 2 February 1982: orders and indications only from a superior, and the
Fiscal General sent to articles 8 and following. -/
def s55 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-55", version := "1982-02-02"
    language := "es"
    quote := "Tampoco podrá recibir ningún miembro del Ministerio Fiscal órdenes o indicaciones \
      relativas al modo de cumplir sus funciones más que de sus superiores jerárquicos. Respecto \
      del Fiscal General del Estado se estará a lo dispuesto en el artículo octavo y \
      siguientes." }

/-- Article 8.1, from 2 February 1982: the Government may ask the Fiscal General to act. -/
def s8 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-8", version := "1982-02-02"
    language := "es"
    quote := "El Gobierno podrá interesar del Fiscal General del Estado que promueva ante los \
      Tribunales las actuaciones pertinentes en orden a la defensa del interés público." }

/-- Article 8.2, from 2 February 1982: the Fiscal General resolves the request. -/
def s8resolve : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-8", version := "1982-02-02"
    language := "es"
    quote := "El Fiscal General del Estado, oída la Junta de Fiscales de Sala del Tribunal \
      Supremo, resolverá sobre la viabilidad o procedencia de las actuaciones interesadas y \
      expondrá su resolución al Gobierno de forma razonada. En todo caso, el acuerdo adoptado se \
      notificará a quien haya formulado la solicitud." }

/-- Article 11, in its wording of 2 February 1982: a region's government may ask the service to
act, and the Fiscal General resolves. -/
def s11 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-11", version := "1982-02-02"
    language := "es"
    quote := "Cuando los órganos de Gobierno de las Comunidades Autónomas interesen la actuación \
      del Ministerio Fiscal en defensa de interés público se dirigirán, a través del Ministro de \
      Justicia, al Fiscal General del Estado, quien, oída la Junta de Fiscales de Sala, resolverá \
      lo procedente ajustándose en todo caso al principio de legalidad. Cualquiera que sea el \
      acuerdo adoptado, se dará cuenta del mismo a quien haya formulado la solicitud." }

/-- Article 11.1, in its wording of 11 October 2007: the same request, through the region's
chief prosecutor. -/
def s11y2007 : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-11", version := "2007-10-11"
    language := "es"
    quote := "En el marco de sus competencias y cuando los órganos de Gobierno de las Comunidades \
      Autónomas interesen la actuación del Ministerio Fiscal en defensa de interés público se \
      dirigirán, poniéndolo en conocimiento del Ministerio de Justicia, al Fiscal Superior de la \
      Comunidad Autónoma, que lo pondrá en conocimiento del Fiscal General del Estado, quien, \
      oída la Junta de Fiscales de Sala, resolverá lo procedente, ajustándose en todo caso al \
      principio de legalidad. Cualquiera que sea el acuerdo adoptado, se dará cuenta del mismo a \
      quien haya formulado la solicitud." }

/-- The law that governed the parts the Constitution leaves open, before the Organic Statute. -/
def statute1926 : Blocker :=
  .gap "the Statute of the Public Prosecution Service of 21 June 1926, which governed the \
    service until the second final provision of Law 50/1981 repealed it, and which the text \
    mirror does not hold"

/-- The General Council of the Judiciary is heard. -/
def consult : Step := .consultation .judicialCouncil

/-- The King appoints. -/
def king : Step := .decision .headOfState

/-- The Constitution alone, with the Statute of 1926, which the mirror does not hold. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 2, day := 1 } }
    general :=
      { name := "fiscal-general"
        summary := "The Fiscal General del Estado, before the Organic Statute of the Public \
          Prosecution Service."
        basis := [a124, a124law]
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .determined (.only [.actor .cabinet]) [a124]
                  appoint := .determined [consult, king] [a124]
                  confirm := .determined [] [a124]
                  term := .undetermined [statute1926]
                  remove := .undetermined [statute1926] }
              inCase := .undetermined [statute1926]
              general := .undetermined [statute1926] }
            [a124, a124law] } }

/-- The Organic Statute, with no term. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 2 },
                 stop := some { year := 2007, month := 10, day := 10 } }
    general :=
      { name := "fiscal-general"
        summary := "The Fiscal General del Estado."
        basis := [a124, s29, s55, s8, s8resolve, s11]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .determined (.only [.actor .cabinet]) [a124, s29]
                  appoint := .determined [consult, king] [a124, s29]
                  confirm := .determined [] [a124, s29]
                  term := .noRule searches [s29]
                  remove := .determined
                    [.atWill [.initiative [.actor .cabinet], consult, king]] [s29] }
              inCase := .determined [] [s55, s8, s8resolve, s11]
              general := .determined [] [s55, s8, s8resolve, s11] }
            [a124, s29, s55, s8, s8resolve, s11] } }

/-- From 11 October 2007, a holder who has held the office for less than two years: article 31.2
lifts the bar on renewing the mandate and puts no number in its place, so nothing limits the
mandates while the holder is in the class. Once they have held the office two years they are out
of it, and the general branch's one mandate answers. The rest is any holder's. -/
def underTwo : Exception Local Answer :=
  { name := "under-two-years"
    summary := "A Fiscal General del Estado who has held the office for less than two years, \
      whose mandate may be renewed with no limit while that is so; once the holder has held the \
      office two years, the general limit answers."
    basis := [s31renew, a124, s29y2007, s29hearing, s31term, s31causes, s31council, s55, s8,
      s8resolve, s11y2007]
    applies := fun _ l => l.underTwoYears
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .determined (.only [.actor .cabinet]) [a124, s29y2007]
              appoint := .determined [consult, king] [a124, s29y2007]
              confirm := .determined [] [a124, s29y2007, s29hearing]
              term := .determined
                { term := some { count := 4, unit := .year }, limit := .unlimited
                  endsWith := some .cabinet }
                [s31term, s31causes, s31renew]
              remove := .determined [.forCause [.decision .cabinet]] [s31causes, s31council] }
          inCase := .determined [] [s55, s8, s8resolve, s11y2007]
          general := .determined [] [s55, s8, s8resolve, s11y2007] }
        [s31renew, a124, s29y2007, s29hearing, s31term, s31causes, s31council, s55, s8,
          s8resolve, s11y2007] }

/-- From 11 October 2007, the holder on that day: the ninth transitional provision keeps them in
office until a cause of article 31.1, with no term of four years. -/
def keptOnIn2007 : Exception Local Answer :=
  { name := "kept-on-in-2007"
    summary := "The Fiscal General del Estado who held the office on 11 October 2007, kept in \
      office until a cause of article 31.1 of the Organic Statute."
    basis := [t9first, t9, a124, s29y2007, s29hearing, s31causes, s31renew, s31council, s55, s8,
      s8resolve, s11y2007]
    applies := fun _ l => l.keptOn
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .determined (.only [.actor .cabinet]) [a124, s29y2007]
              appoint := .determined [consult, king] [a124, s29y2007]
              confirm := .determined [] [a124, s29y2007, s29hearing]
              term := .determined
                { term := none, limit := .total 1, endsWith := some .cabinet }
                [t9first, s31causes, s31renew, t9]
              remove := .determined [.forCause [.decision .cabinet]]
                [t9first, s31causes, s31council] }
          inCase := .determined [] [s55, s8, s8resolve, s11y2007]
          general := .determined [] [s55, s8, s8resolve, s11y2007] }
        [t9first, t9, a124, s29y2007, s29hearing, s31causes, s31renew, s31council, s55, s8,
          s8resolve, s11y2007] }

/-- Where the holder kept on in 2007 has held the office for less than two years, the ninth
transitional provision answers: its first paragraph keeps that holder in office with no term of
four years, until a cause of article 31.1, so there is no mandate of article 31 for article 31.2
to let be renewed, and its second lets every earlier holder be proposed again under article 29. -/
def keptOnFirst : Precedence :=
  { prevails := "kept-on-in-2007", over := "under-two-years", basis := [t9first, t9] }

/-- The Organic Statute, with a term of four years. -/
def since2007 : Rule Local Answer :=
  { inForce := { start := { year := 2007, month := 10, day := 11 } }
    general :=
      { name := "fiscal-general"
        summary := "The Fiscal General del Estado."
        basis := [a124, s29y2007, s29hearing, s31term, s31causes, s31renew, s31council, t9, s55,
          s8, s8resolve, s11y2007]
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .determined (.only [.actor .cabinet]) [a124, s29y2007]
                  appoint := .determined [consult, king] [a124, s29y2007]
                  confirm := .determined [] [a124, s29y2007, s29hearing]
                  term := .determined
                    { term := some { count := 4, unit := .year }, limit := .total 1
                      endsWith := some .cabinet }
                    [s31term, s31causes, s31renew, t9]
                  remove := .determined [.forCause [.decision .cabinet]] [s31causes, s31council] }
              inCase := .determined [] [s55, s8, s8resolve, s11y2007]
              general := .determined [] [s55, s8, s8resolve, s11y2007] }
            [a124, s29y2007, s29hearing, s31term, s31causes, s31renew, s31council, t9, s55, s8,
              s8resolve, s11y2007] }
    exceptions := [underTwo, keptOnIn2007]
    precedence := [keptOnFirst] }

/-- Spain's chief-prosecutor cell. The standard question asks about no particular holder, so it
is in neither class. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { underTwoYears := false, keptOn := false }
    versions := [since1978, since1982, since2007] }

end OWL.World.ES.Cells.GovProsecutionChief
