import OWL.World.ES.Cells.GovOversightSupremeAudit.Local

/-!
# Spain's supreme audit body: the encoding

Article 136 of the Constitution makes the Tribunal de Cuentas the supreme audit body, dependent on
the Cortes Generales, to which it sends an annual report, and leaves its composition to an organic
law. Until 9 June 1982 the earlier law on the Tribunal, which the text mirror does not hold,
governed its President. From 10 June 1982 the Organic Law 2/1982 has the King appoint the
President from among the members, on the proposal of the Tribunal in plenary, for three years, and
has the Tribunal report also to the regions' assemblies and to the Government. No text sets how
the plenary settles its proposal, so the Tribunal is the mover and the King's decision is the one
step. The President then in office leaves on the day the Consejeros' appointments are published.
From 27 April 1988 Law 7/1988 has the twelve Consejeros elect the President by an absolute
majority, ends a President's period with the Tribunal's renewal at the latest, gives a President
elected on a vacancy only what is left, adds the local councils' plenaries to those reported to,
and sets a removal whose deciding body turns on a fact and on a reading.
-/

namespace OWL.World.ES.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- Where the mirror was searched for who puts candidates for President before the Consejeros,
and for what. Declared with `abbrev`, so that the proofs that a branch and an answer rest on
something see through the name to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at b09dbad, boe-a-1982-11584 and boe-a-1988-8678, every provision and \
    wording: candidat, postula, presentación de",
   "text mirror, ES at b09dbad, boe-a-1982-11584 and boe-a-1988-8678, every provision and \
    wording: propuesta, propon, each in a provision that names the President"]

/-- Constitution, article 136.1: the supreme audit body, dependent on the Cortes Generales. -/
def c136 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-136", version := "1978-12-29"
    language := "es"
    quote := "El Tribunal de Cuentas es el supremo órgano fiscalizador de las cuentas y de la \
      gestión económica de Estado, así como del sector público. Dependerá directamente de las \
      Cortes Generales y ejercerá sus funciones por delegación de ellas en el examen y \
      comprobación de la Cuenta General del Estado." }

/-- Constitution, article 136.2: the annual report to the Cortes Generales. -/
def c136report : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-136", version := "1978-12-29"
    language := "es"
    quote := "El Tribunal de Cuentas, sin perjuicio de su propia jurisdicción, remitirá a las \
      Cortes Generales un informe anual en el que, cuando proceda, comunicará las infracciones o \
      responsabilidades en que, a su juicio, se hubiere incurrido." }

/-- Constitution, article 136.4: the composition, left to an organic law. -/
def c136law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-136", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará la composición, organización y funciones del Tribunal de \
      Cuentas." }

/-- Organic Law 2/1982, article 29: the King appoints the President. -/
def o29 : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/articulo-29", version := "1982-06-10"
    language := "es"
    quote := "El Presidente del Tribunal de Cuentas será nombrado de entre sus miembros por el \
      Rey, a propuesta del mismo Tribunal en Pleno y por un período de tres años." }

/-- The second transitional provision: the President in office leaves when the Consejeros'
appointments are published. -/
def o2transitional : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/disposicion-transitoria-segunda"
    version := "1982-06-10", language := "es"
    quote := "Los actuales Presidente y Ministros del Tribunal de Cuentas cesarán en sus cargos el \
      día de la publicación de los nombramientos de los Consejeros de Cuentas, con arreglo a lo \
      establecido en la presente Ley" }

/-- Article 10: the declaration on the General State Account goes to the chambers and, by
«traslado», to the Government. -/
def o10 : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/articulo-10", version := "1982-06-10"
    language := "es"
    quote := "El Pleno, oído el Fiscal, dictará la declaración definitiva que le merezca para \
      elevarla a las Cámaras con la oportuna propuesta, dando traslado al Gobierno." }

/-- Article 12.1: the results go to the Cortes Generales and, for a region, to its assembly. -/
def o12 : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/articulo-12", version := "1982-06-10"
    language := "es"
    quote := "El resultado de la fiscalización se expondrá por medio de informes o memorias \
      ordinarias o extraordinarias y de mociones o notas que se elevarán a las Cortes Generales y \
      se publicarán en el «Boletín Oficial del Estado». Cuando la actividad fiscalizadora se \
      refiera a las Comunidades Autónomas o a Entidades que de ellas dependan, el Informe se \
      remitirá, asimismo, a la Asamblea Legislativa de la respectiva Comunidad y se publicará \
      también en su «Boletín Oficial»." }

/-- Article 13.2: the annual report goes to the regions' assemblies. -/
def o13 : Cite :=
  { source := "ES", provision := "boe-a-1982-11584/articulo-13", version := "1982-06-10"
    language := "es"
    quote := "Idéntico informe será remitido anualmente a las Asambleas Legislativas de las \
      Comunidades Autónomas para el control económico y presupuestario de su actividad \
      financiera." }

/-- Law 7/1988, article 21.1: the Consejeros elect the President. -/
def f21elect : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-21", version := "1988-04-27"
    language := "es"
    quote := "La elección del Presidente se efectuará, en votación secreta, por los Consejeros de \
      Cuentas, reunidos en sesión el mismo día de su toma de posesión, y, si no fuera posible, el \
      siguiente día hábil, bajo la presidencia del Consejero de más edad." }

/-- Article 21.2: an absolute majority of the Consejeros in the first vote. -/
def f21majority : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-21", version := "1988-04-27"
    language := "es"
    quote := "Para la elección de Presidente, en primera votación, se requerirá la mayoría \
      absoluta de los Consejeros." }

/-- Article 21.3: two thirds of the Consejeros must attend. -/
def f21quorum : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-21", version := "1988-04-27"
    language := "es"
    quote := "Si alguno de los Consejeros se hallare imposibilitado hasta el punto de no poder \
      asistir a la sesión que haya de elegir al Presidente, será válida la elección efectuada \
      siempre que concurran las dos terceras partes de los Consejeros y la elección se hubiese \
      producido por mayoría absoluta de los Consejeros que componen el Tribunal." }

/-- Article 21.4: another period, or what is left until the Tribunal's renewal. -/
def f21renew : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-21", version := "1988-04-27"
    language := "es"
    quote := "Finalizado el periodo de tres años por el que es elegido, o en el supuesto de que se \
      produjese, con arreglo a esta Ley, la vacante del cargo, los Consejeros, dentro del día \
      hábil siguiente al último del plazo inicial o de la cobertura de la vacante, procederán a \
      la elección del Presidente, con arreglo a lo dispuesto en los apartados anteriores, por \
      otro periodo igual o por el que, en su caso, faltase para completar el periodo de tres años \
      o para la total renovación del Tribunal." }

/-- Article 21.5: the plenary sends the proposal on to the King. -/
def f21proposal : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-21", version := "1988-04-27"
    language := "es"
    quote := "Hecha la elección, se convocará, para el siguiente día hábil, al Tribunal en Pleno, \
      que examinará la legalidad de aquélla y remitirá la propuesta al Presidente del Congreso de \
      los Diputados que la elevará al Rey." }

/-- Article 3 l): the plenary opens the files on a Consejero and sends them to the Joint
Committee. -/
def f3 : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-3", version := "1988-04-27"
    language := "es"
    quote := "Incoar los expedientes sobre incapacidad, incompatibilidad o incumplimiento grave \
      de los deberes del cargo en que hubieran podido incurrir los Consejeros y elevarlos \
      ulteriormente para la resolución que proceda a la Comisión Mixta Congreso-Senado para las \
      Relaciones con el Tribunal de Cuentas." }

/-- Article 25.1: the causes for which the President and the Consejeros leave office. -/
def f25 : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-25", version := "1988-04-27"
    language := "es"
    quote := "El Presidente y los Consejeros de Cuentas del Tribunal cesarán en sus cargos por \
      agotamiento de su mandato, renuncia aceptada por las Cortes Generales, incapacidad o \
      incompatibilidad. También podrán cesar por haber incurrido en responsabilidad \
      disciplinaria, que se producirá por incumplimiento grave de los deberes del cargo o por \
      haber sido declarados, en virtud de Sentencia firme, responsables civilmente por dolo o \
      condenados por delito doloso." }

/-- Article 25.3: the chamber that designated the Consejero decides on disciplinary
liability. -/
def f25chamber : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-25", version := "1988-04-27"
    language := "es"
    quote := "elevará las actuaciones a la mencionada Comisión Mixta del Congreso-Senado, a \
      efectos de que emita dictamen y someta a la Cámara que en su día eligió al Consejero \
      afectado la decisión que proceda. La Cámara a que corresponda adoptará su resolución por la \
      mayoría legalmente exigida para la elección del cargo." }

/-- Article 28.1: the annual report goes to the Cortes Generales, the regions' assemblies and
the local councils' plenaries. -/
def f28 : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-28", version := "1988-04-27"
    language := "es"
    quote := "se expondrán integrados en el Informe o Memoria anual que el Tribunal debe remitir, \
      para su tramitación parlamentaria a las Cortes Generales y, en lo que les afecte, a las \
      Asambleas Legislativas de las Comunidades Autónomas y a los Plenos de las Corporaciones \
      Locales" }

/-- Article 28.3: the report goes to the Government too. -/
def f28government : Cite :=
  { source := "ES", provision := "boe-a-1988-8678/articulo-28", version := "1988-04-27"
    language := "es"
    quote := "El Tribunal de Cuentas remitirá, asimismo, el Informe o Memoria al Gobierno de la \
      Nación, a los Consejos de Gobierno de las Comunidades Autónomas o a los Plenos de las \
      Corporaciones Locales, según corresponda." }

/-- The earlier law on the Tribunal, which the mirror does not hold. -/
def law1953 : Blocker :=
  .gap "the Law of 3 December 1953 on the organisation, functions and procedures of the \
    Tribunal de Cuentas del Reino, as Law 87/1961 of 23 December amended it, with the Regulation \
    of the Tribunal de Cuentas of 16 July 1935 and the Organic Regulation of 3 March 1925 so far \
    as they concern the Tribunal, so far as each was in force, which the first final provision \
    of Law 7/1988 repealed, and which the text mirror does not hold"

/-- Which chamber decides a removal for disciplinary liability. -/
def chamber : Blocker :=
  .fact "which chamber designated the President as a Consejero de Cuentas, since article 25.3 of \
    Law 7/1988 gives a removal for disciplinary liability to the chamber that elected the \
    Consejero"

/-- Who decides a removal for incapacity or incompatibility. -/
def incapacity : Blocker :=
  .human f3 "para la resolución que proceda"
    "Who decides a removal for incapacity or incompatibility: article 25.2 of Law 7/1988 sets \
      only how the file opens, and article 3 l) sends the file to the Joint Committee for the \
      resolution that proceeds, which may mean that the Committee resolves, or that it passes the \
      file to a chamber as article 25.3 does for disciplinary liability."

/-- The time in office of the President in office on 10 June 1982, which ends on a day that no
number of years gives. -/
def outgoing : Blocker :=
  .human o2transitional "el día de la publicación de los nombramientos de los Consejeros de Cuentas"
    "How long the President in office on 10 June 1982 serves: the second transitional provision \
      of the Organic Law 2/1982 has them leave office on the day the appointments of the \
      Consejeros de Cuentas are published, which turns on when the chambers designate them and the \
      appointments appear, and a tenure writes a term only as a number. The text gives the answer \
      and the cell cannot write it, so `human` stands in for it."

/-- A President elected on a vacancy, or for a period that the Tribunal's renewal cuts short,
serves what is left. -/
def rest : Blocker :=
  .human f21renew "por el que, en su caso, faltase para completar el periodo de tres años o para \
      la total renovación del Tribunal"
    "How long a President serves who is elected on a vacancy, or for a period that the renewal of \
      the whole Tribunal cuts short: article 21.4 of Law 7/1988 has them serve what is left to \
      complete the three years, or until the whole Tribunal is renewed, which turns on the day of \
      the vacancy or of the renewal, and a tenure writes a term only as a number. The text gives \
      the answer and the cell cannot write it, so `human` stands in for it."

/-- The Consejeros' election: more than half of all of them, two thirds of them present. -/
def election : Step :=
  .vote .auditBody
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]
    [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]

/-- The King appoints. -/
def king : Step := .decision .headOfState

/-- The Constitution alone, with the earlier law on the Tribunal, which the mirror does not
hold. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 6, day := 9 } }
    general :=
      { name := "tribunal-de-cuentas"
        summary := "The President of the Tribunal de Cuentas, and the Tribunal's reports, before \
          its Organic Law."
        basis := [c136, c136report, c136law]
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .undetermined [law1953]
                  appoint := .undetermined [law1953]
                  confirm := .undetermined [law1953]
                  term := .undetermined [law1953]
                  remove := .undetermined [law1953] }
              reports := .determined [.legislature] [c136report] }
            [c136, c136report, c136law] } }

/-- The President in office on 10 June 1982: in office until the Consejeros' appointments are
published, having come to office under the earlier law. -/
def incumbent1982 : Exception Local Answer :=
  { name := "incumbent"
    summary := "The President in office on 10 June 1982, who came to office under the earlier law \
      on the Tribunal."
    basis := [c136, c136report, o2transitional, o12, o13, o10]
    applies := fun _ l => l.holder == .incumbent
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [law1953]
              appoint := .undetermined [law1953]
              confirm := .undetermined [law1953]
              term := .undetermined [outgoing]
              remove := .undetermined [law1953] }
          reports := .determined [.legislature, .regions, .cabinet]
            [c136report, o12, o13, o10] }
        [c136, c136report, o2transitional, o12, o13, o10] }

/-- The Organic Law 2/1982. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 6, day := 10 },
                 stop := some { year := 1988, month := 4, day := 26 } }
    general :=
      { name := "tribunal-de-cuentas"
        summary := "The President of the Tribunal de Cuentas, and the Tribunal's reports."
        basis := [c136, c136report, o29, o12, o13, o10]
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .determined (.only [.actor .auditBody]) [o29]
                  appoint := .determined [king] [o29]
                  confirm := .determined [] [o29]
                  term := .determined { term := some { count := 3, unit := .year } } [o29]
                  remove := .undetermined [law1953] }
              reports := .determined [.legislature, .regions, .cabinet]
                [c136report, o12, o13, o10] }
            [c136, c136report, o29, o12, o13, o10] }
    exceptions := [incumbent1982] }

/-- From 27 April 1988, a President elected on a vacancy, or for a period that the Tribunal's
renewal cuts short: what is left, and the rest as for any President. -/
def remainder1988 : Exception Local Answer :=
  { name := "remainder"
    summary := "A President elected on a vacancy, or for a period that the renewal of the whole \
      Tribunal cuts short."
    basis := [c136, c136report, o29, f21elect, f21majority, f21quorum, f21renew, f21proposal,
      f3, f25, f25chamber, o12, o13, o10, f28, f28government]
    searched := searches
    applies := fun _ l => l.holder == .remainder
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .noRule searches [o29, f21elect]
              appoint := .determined [election, king]
                [o29, f21elect, f21majority, f21quorum, f21proposal]
              confirm := .determined [] [o29, f21proposal]
              term := .undetermined [rest]
              remove := .undetermined [chamber, incapacity] }
          reports := .determined
            [.legislature, .regions, .cabinet, .other "Plenos de las Corporaciones Locales"]
            [c136report, o12, o13, o10, f28, f28government] }
        [c136, c136report, o29, f21elect, f21majority, f21quorum, f21renew, f21proposal, f3,
          f25, f25chamber, o12, o13, o10, f28, f28government] }

/-- The Organic Law 2/1982 with Law 7/1988. -/
def since1988 : Rule Local Answer :=
  { inForce := { start := { year := 1988, month := 4, day := 27 } }
    general :=
      { name := "tribunal-de-cuentas"
        summary := "The President of the Tribunal de Cuentas, and the Tribunal's reports."
        basis := [c136, c136report, o29, f21elect, f21majority, f21quorum, f21renew, f21proposal,
          f3, f25, f25chamber, o12, o13, o10, f28, f28government]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .noRule searches [o29, f21elect]
                  appoint := .determined [election, king]
                    [o29, f21elect, f21majority, f21quorum, f21proposal]
                  confirm := .determined [] [o29, f21proposal]
                  term := .determined
                    { term := some { count := 3, unit := .year }, endsWith := some .auditBody }
                    [o29, f21renew]
                  remove := .undetermined [chamber, incapacity] }
              reports := .determined
                [.legislature, .regions, .cabinet, .other "Plenos de las Corporaciones Locales"]
                [c136report, o12, o13, o10, f28, f28government] }
            [c136, c136report, o29, f21elect, f21majority, f21quorum, f21renew, f21proposal, f3,
              f25, f25chamber, o12, o13, o10, f28, f28government] }
    exceptions := [remainder1988] }

/-- Spain's supreme-audit cell. The standard President is elected for a whole period. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { holder := .whole }
    versions := [since1978, since1982, since1988] }

end OWL.World.ES.Cells.GovOversightSupremeAudit
