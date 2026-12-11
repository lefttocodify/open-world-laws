import OWL.World.ES.Cells.GovElectionsManagementBody.Local

/-!
# Spain's election management body: the encoding

Until 20 June 1985 the eighth transitional provision of the Constitution applied the earlier
electoral rules to elections, the Real Decreto-ley 20/1977 of 18 March, which the text mirror
does not hold. From 21 June 1985 the Organic Law on the General Electoral Regime gives the
elections to the electoral administration: the electoral boards, with the Junta Electoral Central
at their head, and the polling stations. The Junta Electoral Central has eight judges of the
Supreme Court, drawn by lot by the General Council of the Judiciary, and five professors, proposed
jointly by the parties represented in the Congress, all appointed by Real Decreto. They serve
until the new board takes office at the start of the next legislature, and cannot be removed.
From 15 March 1991 the professors may be of law or of political science and sociology.
-/

namespace OWL.World.ES.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- Constitution, eighth transitional provision, paragraph 3: the earlier rules apply to
elections. -/
def t8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Constitution, article 62 f): the King issues the decrees. -/
def a62 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-62", version := "1978-12-29"
    language := "es"
    quote := "Expedir los decretos acordados en el Consejo de Ministros, conferir los empleos \
      civiles y militares y conceder honores y distinciones con arreglo a las leyes." }

/-- Organic Law on the General Electoral Regime, article 8.1: what the electoral administration
is for. -/
def l8 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-8", version := "1985-06-21"
    language := "es"
    quote := "La Administración electoral tiene por finalidad garantizar en los términos de la \
      presente Ley la transparencia y objetividad del proceso electoral y del principio de \
      igualdad." }

/-- Article 8.2: the boards and the polling stations make up the electoral administration. -/
def l8members : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-8", version := "1985-06-21"
    language := "es"
    quote := "Integran la Administración Electoral las Juntas Electorales, Central, Provincial, \
      de Zona y, en su caso, de Comunidad Autónoma, así como las Mesas Electorales." }

/-- Article 108.4, in its wording of 21 June 1985: the Junta Electoral Central publishes the
results. -/
def l108 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientoocho", version := "1985-06-21"
    language := "es"
    quote := "Remitirá el segundo a la Cámara o Corporación de la que vayan a formar parte los \
      electos y el tercero a la Junta Electoral Central, que en el periodo de cuarenta días, \
      procederá a la publicación en el «Boletín Oficial del Estado» los resultados generales y \
      por circunscripciones, sin perjuicio de los recursos contencioso-electorales contra la \
      proclamación de electos." }

/-- Article 108.6, in its wording of 15 March 1991: the same words. -/
def l108y1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientoocho", version := "1991-03-15"
    language := "es"
    quote := "Remitirá el segundo a la Cámara o Corporación de la que vayan a formar parte los \
      electos y el tercero a la Junta Electoral Central, que en el periodo de cuarenta días, \
      procederá a la publicación en el «Boletín Oficial del Estado» los resultados generales y \
      por circunscripciones, sin perjuicio de los recursos contencioso-electorales contra la \
      proclamación de electos." }

/-- Article 9.1 a), in its wording of 21 June 1985: the eight judges. -/
def l9judges : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1985-06-21"
    language := "es"
    quote := "La Junta Electoral Central es un órgano permanente y está compuesta por: a) Ocho \
      Vocales Magistrados del Tribunal Supremo, designados mediante insaculación por el Consejo \
      General del Poder Judicial." }

/-- Article 9.1 b), in its wording of 21 June 1985: the five professors of law. -/
def l9professors : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1985-06-21"
    language := "es"
    quote := "Cinco Vocales Catedráticos de Derecho, en activo, designados a propuesta conjunta \
      de los partidos, federaciones, coaliciones o agrupaciones de electores con representación \
      en el Congreso de los Diputados." }

/-- Article 9.3, in its wording of 21 June 1985: the appointment and the term. -/
def l9decree : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1985-06-21"
    language := "es"
    quote := "Los Vocales designados serán nombrados por Real Decreto y continuarán en su mandato \
      hasta la toma de posesión de la nueva Junta Electoral Central, al inicio de la siguiente \
      legislatura." }

/-- Article 9.1 a), in its wording of 15 March 1991: the same words. -/
def l9judgesy1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1991-03-15"
    language := "es"
    quote := "La Junta Electoral Central es un órgano permanente y está compuesta por: a) Ocho \
      Vocales Magistrados del Tribunal Supremo, designados mediante insaculación por el Consejo \
      General del Poder Judicial." }

/-- Article 9.1 b), in its wording of 15 March 1991: professors of law or of political science
and sociology. -/
def l9professorsy1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1991-03-15"
    language := "es"
    quote := "Cinco Vocales Catedráticos de Derecho o de Ciencias Políticas y de Sociología, en \
      activo, designados a propuesta conjunta de los partidos, federaciones, coaliciones o \
      agrupaciones de electores con representación en el Congreso de los Diputados." }

/-- Article 9.3, in its wording of 15 March 1991: the same words. -/
def l9decreey1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-9", version := "1991-03-15"
    language := "es"
    quote := "Los Vocales designados serán nombrados por Real Decreto y continuarán en su mandato \
      hasta la toma de posesión de la nueva Junta Electoral Central, al inicio de la siguiente \
      legislatura." }

/-- Article 16.1, in its one wording, of 21 June 1985: the members cannot be removed. -/
def l16 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-16", version := "1985-06-21"
    language := "es"
    quote := "Los miembros de las Juntas Electorales son inamovibles." }

/-- The earlier electoral rules, which the mirror does not hold. -/
def decree1977 : Blocker :=
  .gap "the Real Decreto-ley 20/1977 of 18 March on electoral rules, which the eighth \
    transitional provision of the Constitution applied to elections until the Organic Law on the \
    General Electoral Regime repealed it, and which the text mirror does not hold"

/-- The King appoints, by Real Decreto. -/
def king : Step := .decision .headOfState

/-- The members serve until the new board takes office at the start of the next legislature,
with no limit on serving again. -/
def mandate : Tenure := { endsWith := some .lowerChamber }

/-- The eight judges of the Supreme Court, in the wording of 21 June 1985. -/
def judges : Route :=
  { seats := .determined (.exactly 8) [l9judges]
    appointment :=
      { nominate := .notApplicable
          "the General Council of the Judiciary draws these members by lot: no one puts a name \
            forward"
          [l9judges]
        appoint := .determined [.lot .judicialCouncil, king] [l9judges, l9decree, a62]
        confirm := .determined [] [l9judges, l9decree]
        term := .determined mandate [l9decree]
        remove := .determined [] [l16] } }

/-- The five professors, in the wording of 21 June 1985. -/
def professors : Route :=
  { seats := .determined (.exactly 5) [l9professors]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [l9professors]
        appoint := .determined [king] [l9professors, l9decree, a62]
        confirm := .determined [] [l9professors, l9decree]
        term := .determined mandate [l9decree]
        remove := .determined [] [l16] } }

/-- The eight judges of the Supreme Court, in the wording of 15 March 1991. -/
def judgesy1991 : Route :=
  { seats := .determined (.exactly 8) [l9judgesy1991]
    appointment :=
      { nominate := .notApplicable
          "the General Council of the Judiciary draws these members by lot: no one puts a name \
            forward"
          [l9judgesy1991]
        appoint := .determined [.lot .judicialCouncil, king] [l9judgesy1991, l9decreey1991, a62]
        confirm := .determined [] [l9judgesy1991, l9decreey1991]
        term := .determined mandate [l9decreey1991]
        remove := .determined [] [l16] } }

/-- The five professors, in the wording of 15 March 1991. -/
def professorsy1991 : Route :=
  { seats := .determined (.exactly 5) [l9professorsy1991]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [l9professorsy1991]
        appoint := .determined [king] [l9professorsy1991, l9decreey1991, a62]
        confirm := .determined [] [l9professorsy1991, l9decreey1991]
        term := .determined mandate [l9decreey1991]
        remove := .determined [] [l16] } }

/-- The Constitution, with the earlier electoral rules, which the mirror does not hold. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "congress-elections"
        summary := "The general elections to the Congress of Deputies, under the rules in force \
          before the Constitution."
        basis := [t8]
        outcome := fun _ _ => .undetermined [decree1977] } }

/-- The Organic Law on the General Electoral Regime, in its first wording. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 1991, month := 3, day := 14 } }
    general :=
      { name := "congress-elections"
        summary := "The general elections to the Congress of Deputies."
        basis := [l8, l8members, l108, l9judges, l9professors, l9decree, l16, a62]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [l8, l8members, l108]
              routes := .determined [judges, professors]
                [l9judges, l9professors, l9decree, l16] }
            [l8, l8members, l108, l9judges, l9professors, l9decree, l16, a62] } }

/-- The Organic Law on the General Electoral Regime, from the wording of 15 March 1991. -/
def since1991 : Rule Local Answer :=
  { inForce := { start := { year := 1991, month := 3, day := 15 } }
    general :=
      { name := "congress-elections"
        summary := "The general elections to the Congress of Deputies."
        basis := [l8, l8members, l108y1991, l9judgesy1991, l9professorsy1991, l9decreey1991, l16,
          a62]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [l8, l8members, l108y1991]
              routes := .determined [judgesy1991, professorsy1991]
                [l9judgesy1991, l9professorsy1991, l9decreey1991, l16] }
            [l8, l8members, l108y1991, l9judgesy1991, l9professorsy1991, l9decreey1991, l16,
              a62] } }

/-- Spain's election-management-body cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985, since1991] }

end OWL.World.ES.Cells.GovElectionsManagementBody
