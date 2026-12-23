import OWL.World.ES.Cells.GovElectionsManagementBody.Local

/-!
# Spain's election management body: the encoding

Until 20 June 1985 the eighth transitional provision of the Constitution applied the earlier
electoral rules to elections, the Real Decreto-ley 20/1977 of 18 March. It gives the organisation of
the elections to electoral boards, which its first transitional provision makes permanent bodies
of the electoral administration until the law says otherwise, with the Junta Electoral Central at
their head. The President of the Supreme Court presides over it. Five more of its members hold
their seats by another office, five are judges of the Supreme Court drawn by lot, and one is a
professor of law drawn by lot. The Government named up to five more on the joint proposal of those
who stood, and whether a later election has them is left to a person. From 21 June 1985 the
Organic Law on the
General Electoral Regime gives the elections to the electoral administration: the electoral boards,
with the Junta Electoral Central at their head, and the polling stations. The Junta Electoral
Central has eight judges of the Supreme Court, drawn by lot by the General Council of the
Judiciary, and five professors, proposed jointly by the parties represented in the Congress, all
appointed by Real Decreto. They serve until the new board takes office at the start of the next
legislature, and cannot be removed. From 15 March 1991 the professors may be of law or of political
science and sociology.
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

/-- Real Decreto-ley 20/1977, article 5.Uno, as first published: the electoral organisation belongs
to the electoral boards. -/
def d5 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-5", version := "1977-03-24"
    language := "es"
    quote := "La organización electoral corresponderá a las Juntas Electorales, que se denominarán \
      Central, Provincial y de Zona." }

/-- Real Decreto-ley 20/1977, first transitional provision, as first published: the boards are
permanent bodies until the law says otherwise. -/
def dt1 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/disposicion-transitoria-primera"
    version := "1977-03-24", language := "es"
    quote := "En tanto la Ley no disponga otra cosa, las Juntas Electorales organizadas por estas \
      normas tendrán la condición de órganos permanentes de la Administración electoral." }

/-- Real Decreto-ley 20/1977, article 69.Uno, as first published: the President of the Junta
Provincial proclaims the Diputados elected. -/
def d69 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-69", version := "1977-03-24"
    language := "es"
    quote := "Establecido el número de escaños que corresponden a cada lista, el Secretario de la \
      Junta leerá en voz alta el resumen general de resultados y el Presidente proclamará en el \
      acto Diputados electos a los candidatos de las listas que hubieren obtenido escaños." }

/-- Real Decreto-ley 20/1977, article 14, second power, as first published: the Junta Central
answers the Juntas Provinciales and gives them instructions. -/
def d14 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-14", version := "1977-03-24"
    language := "es"
    quote := "Resolver las consultas que le eleven las Juntas Provinciales y dictar instrucciones \
      a las mismas en materia de su competencia." }

/-- Real Decreto-ley 20/1977, article 6, as first published: the President of the Supreme Court
presides over the Junta Central. -/
def d6 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-6", version := "1977-03-24"
    language := "es"
    quote := "La Junta Electoral Central será presidida por el Presidente del Tribunal Supremo" }

/-- Real Decreto-ley 20/1977, article 7.Uno, first number, in its corrected wording: the five
judges. -/
def d7judges : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "Cinco Magistrados del Tribunal Supremo." }

/-- Article 7.Uno, second to sixth numbers, in its corrected wording: the members by right of
another office. -/
def d7offices : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "Segundo.—El Consejero permanente de Estado de mayor antigüedad en el cargo. \
      Tercero.—El Presidente de la Real Academia de Ciencias Morales y Políticas. Cuarto.—El \
      Presidente de la Real Academia de Jurisprudencia y Legislación. Quinto.—El Presidente del \
      Consejo General de la Abogacía. Sexto.—El Presidente de la Junta de Decanos de Colegios \
      Notariales de España." }

/-- Article 7.Uno, seventh number, in its corrected wording: the professor of law. -/
def d7professor : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "Un Catedrático de alguna de las Facultades de Derecho que radiquen en Madrid." }

/-- Article 7.Uno, eighth number, in its corrected wording: up to five members named by Decreto. -/
def d7decree : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "Hasta cinco Vocales, designados por Decreto en la forma establecida en el apartado \
      tres de este artículo." }

/-- Article 7.Dos, in its corrected wording: the judges and the professor are drawn by lot, and
stay members if they change post or retire. -/
def d7lot : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "Los Vocales a que hacen referencia los números primero y séptimo del apartado \
      anterior serán designados, mediante insaculación, entre los que en la fecha del sorteo se \
      encuentren en situación de activo, pero conservarán la condición de Vocales, aunque durante \
      el período electoral pasen a otra situación o sean jubilados por razón de edad." }

/-- Article 7.Dos, in its corrected wording: before whom the two draws are made. -/
def d7draw : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "El sorteo se efectuará, respectivamente, ante el Presidente del Tribunal Supremo y \
      el Rector de la Universidad Complutense" }

/-- Article 7.Tres, in its corrected wording: those who stand propose the last members to the
Government. -/
def d7proposal : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-7", version := "1977-04-20"
    language := "es"
    quote := "las asociaciones, federaciones y coaliciones que presenten candidatos en más de \
      veinticinco distritos propondrán conjuntamente al Gobierno, entre Catedráticos de Derecho o \
      Académicos, las personas que hayan de desempeñar estos cargos." }

/-- Real Decreto-ley 20/1977, article 17.Uno, as first published: during an election the members
keep the posts that give them their seats, but for a criminal judgment. -/
def d17 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-17", version := "1977-03-24"
    language := "es"
    quote := "los miembros de las Juntas Electorales no podrán ser trasladados con carácter \
      forzoso ni separados o suspendidos en los cargos que les atribuyan aquella condición sino \
      por sentencia penal que lleve consigo la inhabilitación para cargos públicos o que recaiga \
      sobre delitos electorales." }

/-- Article 17.Tres, as first published: the Junta Central suspends its own members. -/
def d17own : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-17", version := "1977-03-24"
    language := "es"
    quote := "La Junta Central será la competente para, con idéntica mayoría, acordar la \
      suspensión de sus propios miembros." }

/-- Real Decreto-ley 20/1977, first transitional provision, as first published: the members of the
Junta Central that article 7.Tres mentions leave when the first elections end. -/
def dt1members : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/disposicion-transitoria-primera"
    version := "1977-03-24", language := "es"
    quote := "los Vocales de la Junta Central y de las Provinciales mencionados en el apartado \
      tres del artículo siete y en el apartado tres del artículo ocho, cesarán en su condición de \
      tales al finalizar el proceso electoral al que estas normas se refieren." }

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

/-- Where a term for the members of the Junta Electoral Central, or a way to remove one, was
searched for in the rules before 1985, and for what. -/
abbrev earlier : List String :=
  ["text mirror, ES at 3b2bfb2, boe-a-1977-7445, every provision it holds a wording of: mandato, \
    renovaci, renovar, reeleg, reelec, duraci, permanente, vacante",
   "text mirror, ES at 3b2bfb2, boe-a-1977-7445, every provision it holds a wording of: cese, \
    cesar, cesan, separaci, separad, remoci, removid, destitu, inamovib, suspen, sustitu"]

/-- Whether an election after the first has the members that article 7.Tres mentions. -/
def later : Blocker :=
  .human dt1members "al finalizar el proceso electoral al que estas normas se refieren"
    "Article 7 gives the Junta Electoral Central up to five Vocales named by Decreto once the \
      candidatures are proclaimed, and they left when the first elections ended. The text does \
      not say whether a later election, to which the Constitution applies the same rules, has \
      such members again until it ends, or none."

/-- The King appoints, by Real Decreto. -/
def king : Step := .decision .headOfState

/-- The members serve until the new board takes office at the start of the next legislature,
with no limit on serving again. -/
def mandate : Tenure := { endsWith := some .lowerChamber }

/-- Under the decree-law, the six members by right of another office: the President of the Supreme
Court, who presides, the longest-serving permanent Counsellor of State and four presidents. -/
def offices : Route :=
  { seats := .determined (.exactly 6) [d6, d7offices]
    appointment :=
      { nominate := .notApplicable
          "these members sit by right of another office: no one puts a name forward"
          [d6, d7offices]
        appoint := .notApplicable
          "these members sit by right of another office: no one appoints them to the board"
          [d6, d7offices]
        confirm := .determined [] [d6, d7offices]
        term := .noRule earlier [d6, d7offices, dt1]
        remove := .noRule earlier [d17, d17own] } }

/-- Under the decree-law, the five judges of the Supreme Court. -/
def drawnJudges : Route :=
  { seats := .determined (.exactly 5) [d7judges]
    appointment :=
      { nominate := .notApplicable "these members are drawn by lot: no one puts a name forward"
          [d7lot]
        appoint := .determined [.lot (.other "Presidente del Tribunal Supremo")] [d7lot, d7draw]
        confirm := .determined [] [d7lot]
        term := .noRule earlier [d7lot, dt1]
        remove := .noRule earlier [d17, d17own] } }

/-- Under the decree-law, the professor of a faculty of law in Madrid. -/
def drawnProfessor : Route :=
  { seats := .determined (.exactly 1) [d7professor]
    appointment :=
      { nominate := .notApplicable "this member is drawn by lot: no one puts a name forward"
          [d7lot]
        appoint := .determined [.lot (.other "Rector de la Universidad Complutense")]
          [d7lot, d7draw]
        confirm := .determined [] [d7lot]
        term := .noRule earlier [d7lot, dt1]
        remove := .noRule earlier [d17, d17own] } }

/-- Under the decree-law, the members whom the Government names on the proposal of those who
stand: up to five in the first elections, and in a later one a point left to a person. -/
def proposed : Route :=
  { seats := .undetermined [later]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d7proposal]
        appoint := .determined [.decision .cabinet] [d7decree, d7proposal]
        confirm := .determined [] [d7decree, d7proposal]
        term := .undetermined [later]
        remove := .noRule earlier [d17, d17own] } }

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

/-- The Constitution, with the earlier electoral rules: the electoral boards run the elections, and
the members of the central one come in four ways. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "congress-elections"
        summary := "The general elections to the Congress of Deputies, under the rules in force \
          before the Constitution."
        basis := [t8, d5, dt1, d69, d14, d6, d7offices, d7judges, d7professor, d7lot, d7draw,
          d7decree, d7proposal, d17, d17own, dt1members]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [t8, d5, dt1, d69]
              routes := .determined [offices, drawnJudges, drawnProfessor, proposed]
                [d6, d7offices, d7judges, d7professor, d7lot, d7decree, d14] }
            [t8, d5, dt1, d69, d14, d6, d7offices, d7judges, d7professor, d7lot, d7draw, d7decree,
              d7proposal, d17, d17own, dt1members] } }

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
