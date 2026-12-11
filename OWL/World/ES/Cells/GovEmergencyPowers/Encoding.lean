import OWL.World.ES.Cells.GovEmergencyPowers.Local

/-!
# Spain's emergency powers: the encoding

Article 116 of the Constitution sets three states: alarm, exception and siege. The topic asks about
the gravest short of war and leaves the state of siege out, so the cell encodes the state of
exception. Under article 116.3 the Government declares it by decree, with the prior authorisation
of the Congreso de los Diputados, for at most thirty days, which may be extended by as many again
with the same requirements; article 79 gives the Congress's vote its majority and quorum. Article
55.1 lists the rights a state of exception may suspend. From 6 June 1981 the Organic Law 4/1981 has
the Government ask the Congress for the authorisation and for the extension, and declare the state
once it is authorised. Article 116.5 has the Congress's standing committee take on its powers once
the Congress is dissolved or its term has expired. From 24 February 1982, articles 79.1 and 78.1 of
the Congress's Standing Orders give the majority and the quorum for the standing committee's vote.
-/

namespace OWL.World.ES.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- Constitution, article 116.3: the Government declares a state of exception, with the
Congress's prior authorisation. -/
def a116 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-116", version := "1978-12-29"
    language := "es"
    quote := "El estado de excepción será declarado por el Gobierno mediante decreto acordado en \
      Consejo de Ministros, previa autorización del Congreso de los Diputados." }

/-- Constitution, article 116.3: thirty days, which may be extended by as many again. -/
def a116length : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-116", version := "1978-12-29"
    language := "es"
    quote := "La autorización y proclamación del estado de excepción deberá determinar \
      expresamente los efectos del mismo, el ámbito territorial a que se extiende y su duración, \
      que no podrá exceder de treinta días, prorrogables por otro plazo igual, con los mismos \
      requisitos." }

/-- Constitution, article 116.5: the Congress's standing committee once the Congress is
dissolved. -/
def a116dissolved : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-116", version := "1978-12-29"
    language := "es"
    quote := "Disuelto el Congreso o expirado su mandato, si se produjere alguna de las \
      situaciones que dan lugar a cualquiera de dichos estados, las competencias del Congreso \
      serán asumidas por su Diputación Permanente." }

/-- Constitution, article 79.1: the quorum. -/
def a79quorum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con \
      asistencia de la mayoría de sus miembros." }

/-- Constitution, article 79.2: the majority. -/
def a79majority : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Dichos acuerdos, para ser válidos, deberán ser aprobados por la mayoría de los \
      miembros presentes" }

/-- Constitution, article 55.1: the rights a state of exception may suspend. -/
def a55 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-55", version := "1978-12-29"
    language := "es"
    quote := "Los derechos reconocidos en los artículos 17, 18, apartados 2 y 3, artículos 19, \
      20, apartados 1, a) y d), y 5, artículos 21, 28, apartado 2, y artículo 37, apartado 2, \
      podrán ser suspendidos cuando se acuerde la declaración del estado de excepción o de sitio \
      en los términos previstos en la Constitución." }

/-- Constitution, article 55.1: article 17.3 is not suspended in a state of exception. -/
def a55keep : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-55", version := "1978-12-29"
    language := "es"
    quote := "Se exceptúa de lo establecido anteriormente el apartado 3 del artículo 17 para el \
      supuesto de declaración de estado de excepción." }

/-- Organic Law 4/1981, article 13.1: the Government asks the Congress for the authorisation. -/
def lo13 : Cite :=
  { source := "ES", provision := "boe-a-1981-12774/articulo-13", version := "1981-06-06"
    language := "es"
    quote := "el Gobierno, de acuerdo con el apartado tres del artículo ciento dieciséis de la \
      Constitución, podrá solicitar del Congreso de los Diputados autorización para declarar el \
      estado de excepción." }

/-- Organic Law 4/1981, article 14: once authorised, the Government declares the state. -/
def lo14 : Cite :=
  { source := "ES", provision := "boe-a-1981-12774/articulo-14", version := "1981-06-06"
    language := "es"
    quote := "El Gobierno, obtenida la autorización a que hace referencia el artículo anterior, \
      procederá a declarar el estado de excepción, acordando para ello en Consejo de Ministros un \
      decreto con el contenido autorizado por el Congreso de los Diputados." }

/-- Organic Law 4/1981, article 15.3: the Government asks the Congress for the extension. -/
def lo15 : Cite :=
  { source := "ES", provision := "boe-a-1981-12774/articulo-15", version := "1981-06-06"
    language := "es"
    quote := "Si persistieran las circunstancias que dieron lugar a la declaración del estado de \
      excepción, el Gobierno podrá solicitar del Congreso de los Diputados la prórroga de aquél" }

/-- The Congress's Standing Orders, article 79.1: the majority of the members present of the
body that votes. -/
def rc79 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-79", version := "1982-02-24"
    language := "es"
    quote := "Los acuerdos, para ser válidos, deberán ser aprobados por la mayoría simple de los \
      miembros presentes del órgano correspondiente" }

/-- The Congress's Standing Orders, article 78.1: the quorum of the chamber and of its bodies. -/
def rc78 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-78", version := "1982-02-24"
    language := "es"
    quote := "Para adoptar acuerdos, la Cámara y sus órganos deberán estar reunidos \
      reglamentariamente y con asistencia de la mayoría de sus miembros." }

/-- More than half of the members present. -/
def majorityOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- More than half of all the members, present. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Government moves: it declares the state, or asks for its authorisation. -/
def cabinetMoves : Step :=
  .initiative [.actor .cabinet]

/-- The Congress authorises, by article 79's majority and quorum. -/
def congressVote : Step :=
  .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]

/-- The Congress's standing committee authorises, by its Standing Orders' majority and quorum. -/
def committeeVote : Step :=
  .vote (.other "Diputación Permanente") [majorityOfPresent] [majorityOfAllMembers]

/-- The Constitution alone: the Government moves, and the Congress authorises. -/
def declared1978 : Outcome (List Step) :=
  .determined [cabinetMoves, congressVote] [a116, a79quorum, a79majority]

/-- The Constitution alone: an extension takes the same steps. -/
def renewed1978 : Outcome (List Step) :=
  .determined [cabinetMoves, congressVote] [a116length, a116, a79quorum, a79majority]

/-- With the Organic Law 4/1981: the Government asks, and the Congress authorises. -/
def declared1981 : Outcome (List Step) :=
  .determined [cabinetMoves, congressVote] [a116, lo13, lo14, a79quorum, a79majority]

/-- With the Organic Law 4/1981: the Government asks for the extension, and the Congress
authorises it. -/
def renewed1981 : Outcome (List Step) :=
  .determined [cabinetMoves, congressVote] [a116length, a116, lo15, a79quorum, a79majority]

/-- One declaration lasts at most thirty days, as the text counts them. -/
def lasting : Outcome Duration :=
  .determined { count := 30, unit := .unqualifiedDay } [a116length]

/-- With its one extension, a state of exception lasts at most sixty days. -/
def overall : Outcome (Option Duration) :=
  .determined (some { count := 60, unit := .unqualifiedDay }) [a116length]

/-- The rights a state of exception may suspend. -/
def suspended : Outcome (Among Right) :=
  .determined
    (.only [.liberty, .habeasCorpus, .home, .privacy, .movement, .expression, .assembly, .strike])
    [a55, a55keep]

/-- Before the Congress's Standing Orders of 1982: the standing committee's vote is a gap. -/
def dissolvedBefore : Exception Local Answer :=
  { name := "congress-dissolved"
    summary := "The Congress has been dissolved, or its term has expired."
    basis := [a116, a116length, a116dissolved, a55, a55keep]
    applies := fun _ l => l.dissolved
    outcome := fun _ _ =>
      .determined
        { declare := .undetermined
            [.gap "the Congress's provisional Standing Orders of 13 October 1977, which may set \
              how its standing committee votes, and which the text mirror does not hold"]
          lasts := lasting
          renew := .undetermined
            [.gap "the Congress's provisional Standing Orders of 13 October 1977, which may set \
              how its standing committee votes, and which the text mirror does not hold"]
          longest := overall
          rights := suspended }
        [a116, a116length, a116dissolved, a55, a55keep] }

/-- From the Congress's Standing Orders of 1982: the standing committee votes. -/
def dissolvedSince : Exception Local Answer :=
  { name := "congress-dissolved"
    summary := "The Congress has been dissolved, or its term has expired."
    basis := [a116, a116length, a116dissolved, lo13, lo14, lo15, rc78, rc79, a55, a55keep]
    applies := fun _ l => l.dissolved
    outcome := fun _ _ =>
      .determined
        { declare := .determined [cabinetMoves, committeeVote]
            [a116, a116dissolved, lo13, lo14, rc78, rc79]
          lasts := lasting
          renew := .determined [cabinetMoves, committeeVote]
            [a116length, a116, a116dissolved, lo15, rc78, rc79]
          longest := overall
          rights := suspended }
        [a116, a116length, a116dissolved, lo13, lo14, lo15, rc78, rc79, a55, a55keep] }

/-- The Constitution alone, before the Organic Law 4/1981. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1981, month := 6, day := 5 } }
    general :=
      { name := "state-of-exception"
        summary := "A state of exception, with the Congress in office."
        basis := [a116, a116length, a79quorum, a79majority, a55, a55keep]
        outcome := fun _ _ =>
          .determined
            { declare := declared1978
              lasts := lasting
              renew := renewed1978
              longest := overall
              rights := suspended }
            [a116, a116length, a79quorum, a79majority, a55, a55keep] }
    exceptions := [dissolvedBefore] }

/-- The Constitution and the Organic Law 4/1981, before the Congress's Standing Orders of 1982. -/
def since1981 : Rule Local Answer :=
  { inForce := { start := { year := 1981, month := 6, day := 6 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "state-of-exception"
        summary := "A state of exception, with the Congress in office."
        basis := [a116, a116length, lo13, lo14, lo15, a79quorum, a79majority, a55, a55keep]
        outcome := fun _ _ =>
          .determined
            { declare := declared1981
              lasts := lasting
              renew := renewed1981
              longest := overall
              rights := suspended }
            [a116, a116length, lo13, lo14, lo15, a79quorum, a79majority, a55, a55keep] }
    exceptions := [dissolvedBefore] }

/-- The Constitution, the Organic Law 4/1981 and the Congress's Standing Orders of 1982. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 } }
    general :=
      { name := "state-of-exception"
        summary := "A state of exception, with the Congress in office."
        basis := [a116, a116length, lo13, lo14, lo15, a79quorum, a79majority, a55, a55keep]
        outcome := fun _ _ =>
          .determined
            { declare := declared1981
              lasts := lasting
              renew := renewed1981
              longest := overall
              rights := suspended }
            [a116, a116length, lo13, lo14, lo15, a79quorum, a79majority, a55, a55keep] }
    exceptions := [dissolvedSince] }

/-- Spain's emergency-powers cell. The standard question asks about a Congress in office. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { dissolved := false }
    versions := [since1978, since1981, since1982] }

end OWL.World.ES.Cells.GovEmergencyPowers
