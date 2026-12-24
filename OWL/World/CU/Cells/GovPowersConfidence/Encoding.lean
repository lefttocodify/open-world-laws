import OWL.World.CU.Cells.GovPowersConfidence.Local

/-!
# Cuba's confidence: the encoding

The Consejo de Ministros is the Government, and it answers to the National Assembly, which
designates the Primer Ministro and the other members and may revoke them. No text read speaks of a
motion of censure or of confidence. The cell takes the revocation of those members as the removal
the topic asks about, as the topic's module does for a congress that may remove the premier and the
ministers.

From 10 April 2019 the President of the Republic proposes the revocation and the Assembly votes on
it by a simple majority. From 16 January 2020 the Ley No. 131/2019 counts that majority in valid
votes, and from 22 January 2021 the Ley No. 134/2020 repeats who proposes and who revokes. Before 10
April 2019 the answer waits for the Constitution of 1976. What holds during an exceptional or
disaster situation is left to a person.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- Reglamento of the National Assembly of 1996, article 4 n): the Assembly designates the members
of the Consejo de Ministros. -/
def r4designate : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-4"
    version := "1996-12-27", language := "es"
    quote := "designar, a propuesta del Presidente del Consejo de Estado, al Primer \
      Vicepresidente, a los Vicepresidentes y demás miembros del Consejo de Ministros" }

/-- Reglamento of the National Assembly of 1996, article 4 r): the Assembly revokes those it elected
or designated. -/
def r4revoke : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-4"
    version := "1996-12-27", language := "es"
    quote := "revocar la elección o designación de las personas elegidas o designadas por ella" }

/-- Reglamento of the National Assembly of 1996, article 98: the Consejo de Ministros gives account
to the Assembly. -/
def r98 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-98"
    version := "1996-12-27", language := "es"
    quote := "El Consejo de Ministros rinde cuenta cuando determine la Asamblea Nacional mediante \
      información sobre las cuestiones que aquella considere." }

/-- Ley No. 75, article 25: the Consejo de Defensa Nacional during the exceptional situations. -/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25"
    version := "1995-02-24", language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Constitution, article 109 d): the Assembly designates the Primer Ministro. -/
def c109premier : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "designa, a propuesta del Presidente de la República, al Primer Ministro" }

/-- Constitution, article 109 e): the Assembly designates the other members of the Government. -/
def c109ministers : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "designa, a propuesta del Presidente de la República, a los viceprimeros ministros y \
      demás miembros del Consejo de Ministros" }

/-- Constitution, article 109 j): the Assembly revokes those it designated. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution, article 110 a): the Assembly's decisions pass by a simple majority of votes. -/
def c110 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "las leyes y acuerdos que emite, salvo las excepciones previstas en la Constitución, \
      se adoptan por mayoría simple de votos" }

/-- Constitution, article 110 c): the Assembly sits with more than half of all the deputies. -/
def c110quorum : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "para celebrar sus sesiones se requiere la presencia de más de la mitad del número \
      total de los diputados que la integran" }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 128 f): the President of the Republic proposes the revocation of the
Primer Ministro and of the other members of the Government. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República, del Presidente del Consejo \
      Electoral Nacional y de los miembros del Consejo de Ministros" }

/-- Constitution, article 133: the Consejo de Ministros is the Government. -/
def c133 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-133"
    version := "2019-04-10", language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y constituye \
      el Gobierno de la República." }

/-- Constitution, article 136: the Consejo de Ministros answers to the Assembly. -/
def c136 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-136"
    version := "2019-04-10", language := "es"
    quote := "El Consejo de Ministros es responsable y periódicamente rinde cuenta de sus \
      actividades ante la Asamblea Nacional del Poder Popular." }

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the organs of the State. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Ley No. 131/2019, article 18.1: the Assembly's decisions pass by a simple majority of votes. -/
def n18 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-18"
    version := "2020-01-16", language := "es"
    quote := "que se aprueban por mayoría simple de votos, salvo las excepciones previstas en la \
      Constitución de la República" }

/-- Ley No. 131/2019, article 21: the Assembly revokes or replaces those it designated. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "revoca o sustituye a las personas que en su día eligió o designó de conformidad con \
      lo previsto en el artículo precedente" }

/-- Ley No. 131/2019, article 22: the Assembly revokes by direct and secret vote. -/
def n22 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-22"
    version := "2020-01-16", language := "es"
    quote := "Cuando la Asamblea Nacional del Poder Popular ejerce las atribuciones de elegir o \
      revocar, lo hace mediante votación directa y secreta de los diputados." }

/-- Ley No. 131/2019, article 108: when the Assembly passes a proposal. -/
def n108 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-108"
    version := "2020-01-16", language := "es"
    quote := "se considera aprobada la propuesta si obtiene el cincuenta (50) por ciento más uno \
      (1) de los votos válidos emitidos por los diputados presentes" }

/-- Ley No. 131/2019, article 236.1: the Assembly and the Consejo de Estado cease their functions
and the Consejo de Defensa Nacional takes them on. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley No. 134/2020, article 64: who stands in for a revoked Primer Ministro, and until when. -/
def m64 : Cite :=
  { source := "CU", provision := "goc-2020-931-o88/articulo-64"
    version := "2021-01-22", language := "es"
    quote := "En caso de imposibilidad definitiva para desempeñar el cargo, ausencia, muerte, \
      revocación o renuncia del Primer Ministro, asume el ejercicio de sus funciones el \
      Viceprimer Ministro que determine el Presidente de la República, hasta que la Asamblea \
      Nacional del Poder Popular realice la designación correspondiente." }

/-- Ley No. 134/2020, article 65: the Assembly revokes the Primer Ministro on the President's
proposal. -/
def m65 : Cite :=
  { source := "CU", provision := "goc-2020-931-o88/articulo-65"
    version := "2021-01-22", language := "es"
    quote := "El Primer Ministro se revoca por la Asamblea Nacional del Poder Popular, a \
      propuesta del Presidente de la República." }

/-- Ley No. 134/2020, article 78: who revokes the other members, on the President's proposal. -/
def m78 : Cite :=
  { source := "CU", provision := "goc-2020-931-o88/articulo-78"
    version := "2021-01-22", language := "es"
    quote := "Los viceprimeros ministros, el Secretario y los demás miembros del Consejo de \
      Ministros se revocan o sustituyen por la Asamblea Nacional del Poder Popular o el Consejo \
      de Estado, según corresponda, a propuesta del Presidente de la República." }

/-- The Constitution in force until 9 April 2019, which the mirror does not hold. -/
def constitution1976 : Blocker :=
  .gap "the Constitution of 24 February 1976, as drafted by the reforms of 1978, 1992 and 2002, \
    which the first final provision of the Constitution repeals, so far as it was in force from 27 \
    December 1996 to 9 April 2019, and which the text mirror does not hold: whether it lets the \
    National Assembly remove the Government as a whole, who may propose that, and what follows"

/-- The Assembly's rules for its sittings until 9 April 2019, which the mirror does not hold. -/
def sessions1983 : Blocker :=
  .gap "the Reglamento de Sesiones of the National Assembly of 3 January 1983, which article 76 of \
    the Reglamento of 1996 names and the second final provision of the Ley No. 131/2019 repeals, \
    so far as it was in force from 27 December 1996 to 9 April 2019, and which the text mirror \
    does not hold: whether it says who may propose to revoke the members of the Consejo de \
    Ministros"

/-- Who may remove the Government during an exceptional situation, until 9 April 2019. -/
def situation : Blocker :=
  .human d25 "es el máximo órgano de poder estatal y político"
    "Whether the Government can be removed during an exceptional situation, and by whom. The \
    Consejo de Defensa Nacional is then the highest organ of state and political power, so it can \
    be read to hold the National Assembly's power to revoke. But the Ley No. 75 does not say that \
    the Assembly ceases its functions, so the power can also be read to stay with the Assembly."

/-- The same, on the Constitution of 2019. -/
def situation2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Government can be removed during an exceptional or disaster situation, and by \
    whom. To revoke its members is a power of the National Assembly, and the Consejo de Defensa \
    Nacional takes on the powers of the organs of the State, all but the constituent one, so that \
    council can be read to revoke in the Assembly's place. But article 109 gives the power to the \
    Assembly by name, so the revocation can also be read to wait until the situation ends."

/-- The same, since the Ley No. 131/2019. -/
def situation2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Government can be removed during an exceptional or disaster situation, and by \
    whom. The National Assembly ceases its functions, to revoke the members of the Government \
    among them, and the Consejo de Defensa Nacional takes them on, so that council can be read to \
    revoke in the Assembly's place. But article 109 of the Constitution gives the power to the \
    Assembly by name, so the revocation can also be read to wait until the situation ends."

/-- The special rules for exceptional situations until 9 April 2019, which the mirror does not
hold. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and any other special legislation for \
    exceptional situations that article 13 of that law refers to, so far as each was in force from \
    27 December 1996 to 9 April 2019: whether they say who may remove the Government during such a \
    situation, and which the text mirror does not hold"

/-- The same, from the Constitution of 2019 on. -/
def specialRules2019 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the laws on the exceptional \
    situations and on the situations of disaster that articles 222 and 223 of the Constitution \
    call for, so far as each is in force on or after 10 April 2019 and is not the Ley No. 75: \
    whether they say who may remove the Government during such a situation, and which the text \
    mirror does not hold"

/-- More than half of the votes cast. -/
def halfOfVotes : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes, as the Ley No. 131/2019 counts a majority in the Assembly. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of all the deputies. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- An exceptional situation, under the Ley No. 75. -/
def exceptional1996 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [r4designate, r4revoke, d25]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation, specialRules, constitution1976, sessions1983]
          follows := .undetermined [situation, specialRules, constitution1976] }
        [r4designate, r4revoke, d25] }

/-- An exceptional or disaster situation, under the Constitution of 2019. -/
def exceptional2019 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c109revoke, c128, c133, c136, c218]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation2019, specialRules2019]
          follows := .undetermined [situation2019, specialRules2019] }
        [c109revoke, c128, c133, c136, c218] }

/-- The same, since the Ley No. 131/2019. -/
def exceptional2020 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c109revoke, c128, c133, c136, c218, n21, n236]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation2020, specialRules2019]
          follows := .undetermined [situation2020, specialRules2019] }
        [c109revoke, c128, c133, c136, c218, n21, n236] }

/-- The same, since the Ley No. 134/2020. -/
def exceptional2021 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c109revoke, c128, c133, c136, c218, n21, n236, m65, m78]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation2020, specialRules2019]
          follows := .undetermined [situation2020, specialRules2019] }
        [c109revoke, c128, c133, c136, c218, n21, n236, m65, m78] }

/-- From 27 December 1996 to 9 April 2019: the Assembly's Reglamento, with the Constitution of 1976
missing. -/
def underReglamento : Rule Local Answer :=
  { inForce :=
      { start := { year := 1996, month := 12, day := 27 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [r4designate, r4revoke, r98]
        outcome := fun _ _ =>
          .determined
            { motion := .undetermined [constitution1976, sessions1983]
              follows := .undetermined [constitution1976] }
            [r4designate, r4revoke, r98] }
    exceptions := [exceptional1996] }

/-- From 10 April 2019 to 15 January 2020: the Constitution of 2019 alone. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.actor .headOfState],
                  .vote .legislature [halfOfVotes] [halfOfMembers] ]
                [c128, c125, c109revoke, c110, c110quorum]
              follows := .determined .resign [c109revoke] }
            [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136] }
    exceptions := [exceptional2019] }

/-- From 16 January 2020 to 21 January 2021: the Constitution and the Ley No. 131/2019. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 1, day := 21 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136,
          n18, n21, n22, n108]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.actor .headOfState],
                  .vote .legislature [halfOfValid] [halfOfMembers] ]
                [c128, c125, c109revoke, n21, n22, c110, n18, n108, c110quorum]
              follows := .determined .resign [c109revoke, n21] }
            [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136,
              n18, n21, n22, n108] }
    exceptions := [exceptional2020] }

/-- From 22 January 2021: the Ley No. 134/2020 as well. -/
def underLaw134 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 1, day := 22 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136,
          n18, n21, n22, n108, m64, m65, m78]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.actor .headOfState],
                  .vote .legislature [halfOfValid] [halfOfMembers] ]
                [m65, m78, c128, c125, c109revoke, n21, n22, c110, n18, n108, c110quorum]
              follows := .determined .resign [c109revoke, n21, m65, m78, m64] }
            [c109premier, c109ministers, c109revoke, c110, c110quorum, c125, c128, c133, c136,
              n18, n21, n22, n108, m64, m65, m78] }
    exceptions := [exceptional2021] }

/-- Cuba's confidence cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1996, month := 12, day := 27 } }
    Local := Local
    fromStandard := fun _ _ => { exceptional := false }
    versions := [underReglamento, underConstitution, underLaw131, underLaw134] }

end OWL.World.CU.Cells.GovPowersConfidence
