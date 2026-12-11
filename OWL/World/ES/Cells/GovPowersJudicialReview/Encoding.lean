import OWL.World.ES.Cells.GovPowersJudicialReview.Local

/-!
# Spain's review of laws: the encoding

Article 161.1 a) of the Constitution gives the Tribunal Constitucional the challenge of laws for
unconstitutionality, and under article 164 a ruling that declares a law unconstitutional has full
effect against everyone. Article 162.1 a) names who may challenge a law, and under article 163 a
court brings the question of a law it must apply. The Constitution leaves the Tribunal's other
matters, the others who may bring them, and the procedure before it to an organic law.

From 25 October 1979 the Organic Law of the Constitutional Court sets them. Article 32 names who
may challenge a statute, and lets an Autonomous Community challenge one that may affect its own
sphere of autonomy. Article 35 has a court bring the question. Article 79 gave a prior appeal
against the drafts of organic laws and statutes of autonomy until 7 June 1985, and gives one
against the drafts of statutes of autonomy and their reforms from 24 September 2015. From 12 May
1999 municipalities and provinces may bring a conflict in defence of local autonomy against a
statute: the municipality or province that is its only addressee, the Juntas Generales and the
Diputaciones Forales of the Basque historic territories, and shares of the municipalities or
provinces where it applies. From 12 March 2010 the same Basque bodies may also bring a conflict in
defence of foral autonomy.
-/

namespace OWL.World.ES.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- Constitution, article 161.1: the Tribunal Constitucional's jurisdiction. -/
def a161 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-161", version := "1978-12-29"
    language := "es"
    quote := "El Tribunal Constitucional tiene jurisdicción en todo el territorio español y es \
      competente para conocer:" }

/-- Constitution, article 161.1 a): the challenge of laws for unconstitutionality. -/
def a161laws : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-161", version := "1978-12-29"
    language := "es"
    quote := "Del recurso de inconstitucionalidad contra leyes y disposiciones normativas con \
      fuerza de ley." }

/-- Constitution, article 161.1 d): the other matters that organic laws may give. -/
def a161others : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-161", version := "1978-12-29"
    language := "es"
    quote := "De las demás materias que le atribuyan la Constitución o las leyes orgánicas." }

/-- Constitution, article 162.1 a): who may challenge a law. -/
def a162 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-162", version := "1978-12-29"
    language := "es"
    quote := "Para interponer el recurso de inconstitucionalidad, el Presidente del Gobierno, el \
      Defensor del Pueblo, 50 Diputados, 50 Senadores, los órganos colegiados ejecutivos de las \
      Comunidades Autónomas y, en su caso, las Asambleas de las mismas." }

/-- Constitution, article 162.2: the organic law names who may bring the other cases. -/
def a162others : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-162", version := "1978-12-29"
    language := "es"
    quote := "En los demás casos, la ley orgánica determinará las personas y órganos \
      legitimados." }

/-- Constitution, article 163: a court's question on a law it must apply. -/
def a163 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-163", version := "1978-12-29"
    language := "es"
    quote := "Cuando un órgano judicial considere, en algún proceso, que una norma con rango de \
      ley, aplicable al caso, de cuya validez dependa el fallo, pueda ser contraria a la \
      Constitución, planteará la cuestión ante el Tribunal Constitucional en los supuestos, en la \
      forma y con los efectos que establezca la ley, que en ningún caso serán suspensivos." }

/-- Constitution, article 164.1: a ruling of unconstitutionality has effect against everyone. -/
def a164 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-164", version := "1978-12-29"
    language := "es"
    quote := "Las que declaren la inconstitucionalidad de una ley o de una norma con fuerza de ley \
      y todas las que no se limiten a la estimación subjetiva de un derecho, tienen plenos efectos \
      frente a todos." }

/-- Constitution, article 164.2: the law stays in force in the part the ruling does not touch. -/
def a164part : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-164", version := "1978-12-29"
    language := "es"
    quote := "Salvo que en el fallo se disponga otra cosa, subsistirá la vigencia de la ley en la \
      parte no afectada por la inconstitucionalidad." }

/-- Constitution, article 165: the organic law on the Tribunal Constitucional. -/
def a165 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-165", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará el funcionamiento del Tribunal Constitucional, el estatuto \
      de sus miembros, el procedimiento ante el mismo y las condiciones para el ejercicio de las \
      acciones." }

/-- Organic Law of the Constitutional Court, article 2.1 e), from 25 October 1979: prior review
in the cases that the Constitution and the Law provide. -/
def lotc2 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-2", version := "1979-10-25"
    language := "es"
    quote := "Del control previo de constitucionalidad en los casos previstos en la Constitución y \
      en la presente Ley." }

/-- Article 2.1 e), from 8 June 1985: the declaration on treaties. -/
def lotc2y1985 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-2", version := "1985-06-08"
    language := "es"
    quote := "De la declaración sobre la constitucionalidad de los tratados internacionales." }

/-- Article 2.1 e), in the wording of 12 May 1999. -/
def lotc2y1999 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-2", version := "1999-05-12"
    language := "es"
    quote := "De la declaración sobre la constitucionalidad de los tratados internacionales." }

/-- Article 2.1 e) bis, from 24 September 2015: prior review in the case of article 79. -/
def lotc2y2015 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-2", version := "2015-09-24"
    language := "es"
    quote := "Del control previo de inconstitucionalidad en el supuesto previsto en el artículo \
      setenta y nueve de la presente Ley." }

/-- Article 29.1 b): the question that judges and courts bring. -/
def lotc29 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-29", version := "1979-10-25"
    language := "es"
    quote := "La cuestión de inconstitucionalidad promovida por Jueces o Tribunales." }

/-- Article 31: a law may be challenged from its official publication. -/
def lotc31 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-31", version := "1979-10-25"
    language := "es"
    quote := "El recurso de inconstitucionalidad contra las Leyes, disposiciones normativas o \
      actos con fuerza de Ley podrá promoverse a partir de su publicación oficial." }

/-- Article 32.1: who may challenge a statute of the State. -/
def lotc32 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-32", version := "1979-10-25"
    language := "es"
    quote := "Están legitimados para el ejercicio del recurso de inconstitucionalidad cuando se \
      trate de Estatutos de Autonomía y demás Leyes del Estado, orgánicas o en cualesquiera de sus \
      formas, y disposiciones normativas y actos del Estado o de las Comunidades Autónomas con \
      fuerza de ley, Tratados Internacionales y Reglamentos de las Cámaras y de las Cortes \
      Generales: a) El Presidente del Gobierno. b) El Defensor del Pueblo. c) Cincuenta \
      Diputados. d) Cincuenta Senadores." }

/-- Article 32.2: an Autonomous Community, against a statute that may affect its autonomy. -/
def lotc32regions : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-32", version := "1979-10-25"
    language := "es"
    quote := "Para el ejercicio del recurso de inconstitucionalidad contra las Leyes, \
      disposiciones o actos con fuerza de Ley del Estado que puedan afectar a su propio ámbito de \
      autonomía, están también legitimados los órganos colegiados ejecutivos y las Asambleas de \
      las Comunidades Autónomas, previo acuerdo adoptado al efecto." }

/-- Article 35.1, from 25 October 1979: a court brings the question. -/
def lotc35 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-35", version := "1979-10-25"
    language := "es"
    quote := "Cuando un Juez o Tribunal, de oficio o a instancia de parte, considere que una norma \
      con rango de Ley aplicable al caso y de cuya validez dependa el fallo pueda ser contraria a \
      la Constitución, planteará la cuestión al Tribunal Constitucional con sujeción a lo \
      dispuesto en esta Ley." }

/-- Article 35.1, in the wording of 26 May 2007. -/
def lotc35y2007 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-35", version := "2007-05-26"
    language := "es"
    quote := "Cuando un Juez o Tribunal, de oficio o a instancia de parte, considere que una norma \
      con rango de Ley aplicable al caso y de cuya validez dependa el fallo pueda ser contraria a \
      la Constitución, planteará la cuestión al Tribunal Constitucional con sujeción a lo \
      dispuesto en esta Ley." }

/-- Article 39.1: a ruling of unconstitutionality declares the provisions void. -/
def lotc39 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-39", version := "1979-10-25"
    language := "es"
    quote := "Cuando la sentencia declare la inconstitucionalidad, declarará igualmente la nulidad \
      de los preceptos impugnados" }

/-- Article 75 bis.1, from 12 May 1999: the conflicts in defence of local autonomy. -/
def lotc75 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-75-bis", version := "1999-05-12"
    language := "es"
    quote := "Podrán dar lugar al planteamiento de los conflictos en defensa de la autonomía local \
      las normas del Estado con rango de ley o las disposiciones con rango de ley de las \
      Comunidades Autónomas que lesionen la autonomía local constitucionalmente garantizada." }

/-- Article 75 ter.1 a), from 12 May 1999: the municipality or province that the law alone
addresses. -/
def lotc75who : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-75-ter", version := "1999-05-12"
    language := "es"
    quote := "Están legitimados para plantear estos conflictos: a) El municipio o provincia que \
      sea destinatario único de la ley." }

/-- The fourth additional provision, paragraph 2, from 12 May 1999: the Juntas Generales and the
Diputaciones Forales of the Basque historic territories. -/
def lotcBasque : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-adicional-cuarta"
    version := "1999-05-12"
    language := "es"
    quote := "En el ámbito de la Comunidad Autónoma del País Vasco, además de los sujetos \
      legitimados a que se refiere el artículo 75 ter.1, lo estarán también, a los efectos de los \
      conflictos regulados en el artículo 75 bis de esta Ley, las correspondientes Juntas \
      Generales y las Diputaciones Forales de cada Territorio Histórico, cuando el ámbito de \
      aplicación de la ley afecte directamente a dicha Comunidad Autónoma." }

/-- The fifth additional provision, paragraph 3, from 12 March 2010: the conflicts in defence of
foral autonomy. -/
def lotcForal : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-adicional-quinta"
    version := "2010-03-12"
    language := "es"
    quote := "Las normas del Estado con rango de ley podrán dar lugar al planteamiento de \
      conflictos en defensa de la autonomía foral de los Territorios Históricos de la Comunidad \
      Autónoma del País Vasco, constitucional y estatutariamente garantizada." }

/-- The fifth additional provision, paragraph 3, from 12 March 2010: who may bring them. -/
def lotcForalWho : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-adicional-quinta"
    version := "2010-03-12"
    language := "es"
    quote := "Están legitimadas para plantear estos conflictos las Diputaciones Forales y las \
      Juntas Generales de los Territorios Históricos de Álava, Bizkaia y Gipuzkoa, mediante \
      acuerdo adoptado al efecto." }

/-- Article 79.1, from 25 October 1979: the prior appeal against the drafts of statutes of
autonomy and organic laws. -/
def lotc79 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-79", version := "1979-10-25"
    language := "es"
    quote := "Son susceptibles de recurso de inconstitucionalidad, con carácter previo, los \
      proyectos de Estatuto de Autonomía y de Leyes orgánicas." }

/-- Article 79.2, from 25 October 1979: who may bring it. -/
def lotc79who : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-79", version := "1979-10-25"
    language := "es"
    quote := "Están legitimados para entablar el recurso previo de inconstitucionalidad quienes, \
      de acuerdo con esta Ley, están legitimados para interponer el recurso de \
      inconstitucionalidad contra Estatutos de Autonomía y Leyes orgánicas del Estado." }

/-- Article 79.1, from 24 September 2015: the prior appeal against the drafts of statutes of
autonomy and their reforms. -/
def lotc79y2015 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-79", version := "2015-09-24"
    language := "es"
    quote := "Son susceptibles de recurso de inconstitucionalidad, con carácter previo, los \
      Proyectos de Estatutos de Autonomía y las propuestas de reforma de los mismos." }

/-- Article 79.3, from 24 September 2015: who may bring it. -/
def lotc79whoy2015 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-79", version := "2015-09-24"
    language := "es"
    quote := "Están legitimados para interponer el recurso previo de inconstitucionalidad quienes, \
      de acuerdo con la Constitución y con esta Ley Orgánica, están legitimados para interponer \
      recursos de inconstitucionalidad contra Estatutos de Autonomía." }

/-- Where the texts were searched for a way to bring a statute before the Tribunal before it
comes into force, and for what. -/
abbrev searches : List String :=
  ["text mirror, ES at a23bcef, boe-a-1979-23709, every provision and wording: con carácter \
    previo, control previo, recurso previo, previo, previa, proyecto, entrada en vigor",
   "text mirror, ES at a23bcef, the other 27 norms, every provision and wording: Tribunal \
    Constitucional, recurso previo, control previo, carácter previo, recurso de \
    inconstitucionalidad, cuestión de inconstitucionalidad"]

/-- The local authorities that may bring a conflict in defence of local autonomy as shares. -/
def localGap : Blocker :=
  .gap "the municipalities and provinces that article 75 ter.1 b) and c) of the Organic Law of \
    the Constitutional Court let bring a conflict in defence of local autonomy against a statute \
    that harms it, counted as shares of the municipalities or provinces where the statute applies \
    and of their population, which a mover here cannot hold; after the conflict the Tribunal may \
    itself raise the question of the statute's unconstitutionality"

/-- The Tribunal Constitucional annuls, under the Constitution alone. -/
def tribunal : Outcome (List Review) :=
  .determined [{ court := .apexCourt, remedy := .annul }] [a161, a161laws, a164, a164part]

/-- The Tribunal Constitucional annuls, under the Constitution and the Organic Law. -/
def tribunalLaw : Outcome (List Review) :=
  .determined [{ court := .apexCourt, remedy := .annul }] [a161, a161laws, a164, a164part, lotc39]

/-- Who may challenge a statute in force, under the Constitution alone. -/
def afterConstitution : Outcome (OpenList Mover) :=
  .determined
    { named :=
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts]
      rest := .delegated (.body .legislature) [a162others, a165] }
    [a162, a163]

/-- Who may challenge a statute in force, from 25 October 1979: article 32 names every mover of
the challenge, and article 35 the courts that bring the question. -/
def afterLaw : Outcome (OpenList Mover) :=
  .determined
    { named :=
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts]
      rest := .determined [] [lotc29, lotc32, lotc32regions, lotc35] }
    [a162, a163, lotc29, lotc32, lotc32regions, lotc35]

/-- Who may challenge a statute in force from 12 May 1999: the six, the municipality or province
that the statute alone addresses, and the Basque Juntas Generales and Diputaciones Forales. -/
def movers : List Mover :=
  [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
    .members .upperChamber (.number 50), .actor .regions, .actor .courts,
    .actor (.other "municipio o provincia que sea destinatario único de la ley"),
    .actor (.other "Juntas Generales"), .actor (.other "Diputaciones Forales")]

/-- Who may challenge a statute in force, from 12 May 1999. -/
def afterLocal : Outcome (OpenList Mover) :=
  .determined
    { named := movers
      rest := .undetermined [localGap] }
    [a162, a163, lotc29, lotc32, lotc32regions, lotc35, lotc75, lotc75who, lotcBasque]

/-- Who may challenge a statute in force, from 12 March 2010: the same, with the conflicts in
defence of foral autonomy. -/
def afterNow : Outcome (OpenList Mover) :=
  .determined
    { named := movers
      rest := .undetermined [localGap] }
    [a162, a163, lotc29, lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque,
      lotcForal, lotcForalWho]

/-- From 25 October 1979 to 7 June 1985: an organic law, a statute of autonomy among them. -/
def organicLaw : Exception Local Answer :=
  { name := "organic-law"
    summary := "An organic law, a statute of autonomy among them, whose draft the prior appeal \
      reaches."
    basis := [lotc79, lotc79who, lotc32, lotc32regions]
    applies := fun _ l => l.statute == .organic || l.statute == .autonomy
    outcome := fun _ _ =>
      .determined
        { courts := tribunalLaw
          before := .determined
            [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
              .members .upperChamber (.number 50), .actor .regions]
            [lotc79, lotc79who, lotc32, lotc32regions]
          after := afterLaw }
        [a161, a161laws, a164, a164part, lotc39, lotc79, lotc79who, lotc32, lotc32regions, a162,
          a163, lotc29, lotc35] }

/-- From 24 September 2015: a statute of autonomy, or a reform of one. -/
def autonomyStatute : Exception Local Answer :=
  { name := "statute-of-autonomy"
    summary := "A statute of autonomy, or a reform of one, whose draft the prior appeal reaches."
    basis := [lotc79y2015, lotc79whoy2015, lotc32, lotc32regions]
    applies := fun _ l => l.statute == .autonomy
    outcome := fun _ _ =>
      .determined
        { courts := tribunalLaw
          before := .determined
            [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
              .members .upperChamber (.number 50), .actor .regions]
            [lotc79y2015, lotc79whoy2015, lotc32, lotc32regions]
          after := afterNow }
        [a161, a161laws, a164, a164part, lotc39, lotc79y2015, lotc79whoy2015, lotc32,
          lotc32regions, a162, a163, lotc29, lotc35y2007, lotc75, lotc75who, lotcBasque, lotcForal,
          lotcForalWho] }

/-- The Constitution alone, before the Organic Law came into force. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1979, month := 10, day := 24 } }
    general :=
      { name := "constitution"
        summary := "Any statute, under the Constitution alone."
        basis := [a161, a161laws, a164, a164part, a162, a163, a161others, a162others, a165]
        outcome := fun _ _ =>
          .determined
            { courts := tribunal
              before := .delegated (.body .legislature) [a161others, a165]
              after := afterConstitution }
            [a161, a161laws, a164, a164part, a162, a163, a161others, a162others, a165] } }

/-- The Organic Law, with the prior appeal against organic laws. -/
def since1979 : Rule Local Answer :=
  { inForce := { start := { year := 1979, month := 10, day := 25 },
                 stop := some { year := 1985, month := 6, day := 7 } }
    general :=
      { name := "statute"
        summary := "An ordinary statute, whose draft no prior appeal reaches."
        basis := [a161, a161laws, a164, a164part, lotc39, lotc2, lotc79, lotc31, a162, a163, lotc29,
          lotc32, lotc32regions, lotc35]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { courts := tribunalLaw
              before := .noRule searches [lotc2, lotc79, lotc31]
              after := afterLaw }
            [a161, a161laws, a164, a164part, lotc39, lotc2, lotc79, lotc31, a162, a163, lotc29,
              lotc32, lotc32regions, lotc35] }
    exceptions := [organicLaw] }

/-- The Organic Law, after the prior appeal was repealed. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 8 },
                 stop := some { year := 1999, month := 5, day := 11 } }
    general :=
      { name := "statute"
        summary := "Any statute: no prior appeal reaches its draft."
        basis := [a161, a161laws, a164, a164part, lotc39, lotc2y1985, lotc31, a162, a163, lotc29,
          lotc32, lotc32regions, lotc35]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { courts := tribunalLaw
              before := .noRule searches [lotc2y1985, lotc31]
              after := afterLaw }
            [a161, a161laws, a164, a164part, lotc39, lotc2y1985, lotc31, a162, a163, lotc29,
              lotc32, lotc32regions, lotc35] } }

/-- The Organic Law, with the conflicts in defence of local autonomy. -/
def since1999 : Rule Local Answer :=
  { inForce := { start := { year := 1999, month := 5, day := 12 },
                 stop := some { year := 2010, month := 3, day := 11 } }
    general :=
      { name := "statute"
        summary := "Any statute: no prior appeal reaches its draft."
        basis := [a161, a161laws, a164, a164part, lotc39, lotc2y1999, lotc31, a162, a163, lotc29,
          lotc32, lotc32regions, lotc35, lotc75, lotc75who, lotcBasque]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { courts := tribunalLaw
              before := .noRule searches [lotc2y1999, lotc31]
              after := afterLocal }
            [a161, a161laws, a164, a164part, lotc39, lotc2y1999, lotc31, a162, a163, lotc29,
              lotc32, lotc32regions, lotc35, lotc75, lotc75who, lotcBasque] } }

/-- The Organic Law, with the conflicts in defence of foral autonomy. -/
def since2010 : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 3, day := 12 },
                 stop := some { year := 2015, month := 9, day := 23 } }
    general :=
      { name := "statute"
        summary := "Any statute: no prior appeal reaches its draft."
        basis := [a161, a161laws, a164, a164part, lotc39, lotc2y1999, lotc31, a162, a163, lotc29,
          lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque, lotcForal,
          lotcForalWho]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { courts := tribunalLaw
              before := .noRule searches [lotc2y1999, lotc31]
              after := afterNow }
            [a161, a161laws, a164, a164part, lotc39, lotc2y1999, lotc31, a162, a163, lotc29,
              lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque, lotcForal,
              lotcForalWho] } }

/-- The Organic Law, with the prior appeal against statutes of autonomy. -/
def since2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 9, day := 24 } }
    general :=
      { name := "statute"
        summary := "A statute that is not a statute of autonomy: no prior appeal reaches its \
          draft."
        basis := [a161, a161laws, a164, a164part, lotc39, lotc2y2015, lotc79y2015, lotc31, a162,
          a163, lotc29, lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque,
          lotcForal, lotcForalWho]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { courts := tribunalLaw
              before := .noRule searches [lotc2y2015, lotc79y2015, lotc31]
              after := afterNow }
            [a161, a161laws, a164, a164part, lotc39, lotc2y2015, lotc79y2015, lotc31, a162, a163,
              lotc29, lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque, lotcForal,
              lotcForalWho] }
    exceptions := [autonomyStatute] }

/-- Spain's judicial-review cell. The standard law is an ordinary statute. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { statute := .ordinary }
    versions := [since1978, since1979, since1985, since1999, since2010, since2015] }

end OWL.World.ES.Cells.GovPowersJudicialReview
