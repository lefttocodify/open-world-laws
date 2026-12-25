import OWL.World.CU.Cells.GovPowersConfidence.Local

/-!
# Cuba's confidence: the encoding

The Consejo de Ministros is the Government, and it answers to the National Assembly, which
designates the Primer Ministro and the other members and may revoke them. No text read speaks of a
motion of censure or of confidence. The cell takes the revocation of those members as the removal
the topic asks about, as the topic's module does for a congress that may remove the premier and the
ministers.

From 13 July 1992 to 9 April 2019 the Constitution of 1976 gives the Assembly that power, and a
revoked member leaves office. Who may propose it for the Government as a whole is left to a person:
the president of the Consejo de Estado, who heads the Government, proposes the replacement of the
members, and no text says who proposes to revoke them all. From 23 September 1999 the Ley No. 89
says who may start the revocation of that president, as a member of the Consejo de Estado, and no
text says it for the other members.

From 10 April 2019 the President of the Republic proposes the revocation and the Assembly votes on
it by a simple majority. From 16 January 2020 the Ley No. 131/2019 counts that majority in valid
votes, and from 22 January 2021 the Ley No. 134/2020 repeats who proposes and who revokes. What
holds during an exceptional or disaster situation is left to a person.

The mirror's ids for the Constitution of 1976 follow the numbers of 1976. Each citation of it gives
the number printed since 1992, by which the other texts and the notes call the article.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- Constitution of 1976, article 74 of the print since 1992: the president of the Consejo de Estado
is the head of government. -/
def e74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 75 l) of the print since 1992: the Assembly elects the president
of the Consejo de Estado. -/
def e75elect : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "elegir al Presidente, al Primer Vicepresidente, a los Vicepresidentes, al \
      Secretario y a los demás miembros del Consejo de Estado" }

/-- Constitution of 1976, article 75 ll) of the print since 1992: the Assembly designates the other
members of the Consejo de Ministros. -/
def e75designate : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "designar, a propuesta del Presidente del Consejo de Estado, al Primer \
      Vicepresidente, a los Vicepresidentes y demás miembros del Consejo de Ministros" }

/-- Constitution of 1976, article 75 o) of the print since 1992: the Assembly revokes those it
elected or designated. -/
def e75revoke : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "revocar la elección o designación de las personas elegidas o designadas por \
      ella" }

/-- Constitution of 1976, article 93 e) of the print since 1992: who proposes to replace a member of
the Consejo de Ministros. -/
def e93 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-91"
    version := "1992-07-13", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, \
      según proceda, la sustitución de cualquiera de ellos" }

/-- Constitution of 1976, article 95 of the print since 1992: the Consejo de Ministros is the
Government. -/
def e95 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-93"
    version := "1992-07-13", language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y \
      constituye el Gobierno de la República." }

/-- Constitution of 1976, article 99 of the print since 1992: the Consejo de Ministros answers to
the Assembly. -/
def e99 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-97"
    version := "1992-07-13", language := "es"
    quote := "El Consejo de Ministros es responsable y rinde cuenta, periódicamente, de \
      todas sus actividades ante la Asamblea Nacional del Poder Popular." }

/-- Constitution of 1976, article 101 of the print since 1992: the Consejo de Defensa Nacional
directs the country in a war or an emergency. -/
def e101 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-101-de-1992"
    version := "1992-07-13", language := "es"
    quote := "se constituye y prepara desde tiempo de paz para dirigir el país en las \
      condiciones de estado de guerra, durante la guerra, la movilización general o el \
      estado de emergencia. La ley regula su organización y funciones." }

/-- Ley No. 89, article 7.7: who may start the revocation of a member of the Consejo de Estado. -/
def v7 : Cite :=
  { source := "CU", provision := "go-1999-o62-ley-89/articulo-7"
    version := "1999-09-23", language := "es"
    quote := "Cuando se trate de un miembro del Consejo de Estado, por: a) el Consejo de \
      Estado, b) un diputado." }

/-- Ley No. 89, article 49: the secret vote to revoke, and its majority. -/
def v49 : Cite :=
  { source := "CU", provision := "go-1999-o62-ley-89/articulo-49"
    version := "1999-09-23", language := "es"
    quote := "la solicitud de revocación se somete a votación secreta y es aprobada si a \
      favor de ella vota la mayoría de los diputados presentes" }

/-- Ley No. 75, article 25: the Consejo de Defensa Nacional during the exceptional situations. -/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25"
    version := "1995-02-24", language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Constitution of 2019, article 109 d): the Assembly designates the Primer Ministro. -/
def c109premier : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "designa, a propuesta del Presidente de la República, al Primer Ministro" }

/-- Constitution of 2019, article 109 e): the Assembly designates the other members of the
Government. -/
def c109ministers : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "designa, a propuesta del Presidente de la República, a los viceprimeros ministros y \
      demás miembros del Consejo de Ministros" }

/-- Constitution of 2019, article 109 j): the Assembly revokes those it designated. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution of 2019, article 110 a): the Assembly's decisions pass by a simple majority of
votes. -/
def c110 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "las leyes y acuerdos que emite, salvo las excepciones previstas en la Constitución, \
      se adoptan por mayoría simple de votos" }

/-- Constitution of 2019, article 110 c): the Assembly sits with more than half of all the deputies.
-/
def c110quorum : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "para celebrar sus sesiones se requiere la presencia de más de la mitad del número \
      total de los diputados que la integran" }

/-- Constitution of 2019, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution of 2019, article 128 f): the President of the Republic proposes the revocation of
the Primer Ministro and of the other members of the Government. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República, del Presidente del Consejo \
      Electoral Nacional y de los miembros del Consejo de Ministros" }

/-- Constitution of 2019, article 133: the Consejo de Ministros is the Government. -/
def c133 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-133"
    version := "2019-04-10", language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y constituye \
      el Gobierno de la República." }

/-- Constitution of 2019, article 136: the Consejo de Ministros answers to the Assembly. -/
def c136 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-136"
    version := "2019-04-10", language := "es"
    quote := "El Consejo de Ministros es responsable y periódicamente rinde cuenta de sus \
      actividades ante la Asamblea Nacional del Poder Popular." }

/-- Constitution of 2019, article 218, second paragraph: the Consejo de Defensa Nacional takes on
the powers of the organs of the State. -/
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

/-- Who may propose to revoke the Government, before the Ley No. 89. -/
def movers : Blocker :=
  .human e75revoke
    "revocar la elección o designación de las personas elegidas o designadas por ella"
    "Who may propose that the National Assembly revoke the Government as a whole. Article 75 \
    o) of the Constitution of 1976 gives the Assembly the power over those it elected or \
    designated, and says nothing of a proposal. On one reading the president of the Consejo \
    de Estado proposes: article 93 e) has that office propose the replacement of any member \
    of the Consejo de Ministros, as article 75 ll) has it propose their designation. On the \
    other the Assembly may act on its own: article 93 e) speaks of the replacement of \
    members, one by one, and not of a revocation, and it cannot be meant for that president, \
    who heads the Government by article 74 and whom the Assembly elects with no proposal."

/-- The same, since the Ley No. 89. -/
def movers1999 : Blocker :=
  .human e75revoke
    "revocar la elección o designación de las personas elegidas o designadas por ella"
    "Who may propose that the National Assembly revoke the Government as a whole. Article 75 \
    o) of the Constitution of 1976 gives the Assembly the power over those it elected or \
    designated, and says nothing of a proposal. On one reading the president of the Consejo \
    de Estado proposes: article 93 e) has that office propose the replacement of any member \
    of the Consejo de Ministros, as article 75 ll) has it propose their designation. On the \
    other the Assembly may act on its own: article 93 e) speaks of the replacement of \
    members, one by one, and not of a revocation, and it cannot be meant for that president, \
    who heads the Government by article 74 and whom the Assembly elects with no proposal. The \
    Ley No. 89 settles only a part: for a member of the Consejo de Estado, as that president \
    is, article 7.7 lets that council or a deputy start the revocation, and article 49 has \
    the Assembly adopt it by the majority of the deputies present. It does not name the \
    Consejo de Ministros, so it is also open whether its rules reach the Government as a \
    whole, or a part of it only, with the simple majority of votes of article 76 of the \
    Constitution for the rest."

/-- The Assembly's rules for its sittings until 9 April 2019, which the mirror does not hold. -/
def sessions1983 : Blocker :=
  .gap "the Reglamento de Sesiones of the National Assembly of 3 January 1983, which article \
    76 of the Reglamento of 1996 names and the second final provision of the Ley No. 131/2019 \
    repeals, so far as it was in force from 13 July 1992 to 9 April 2019, and which the text \
    mirror does not hold: whether it says who may propose to revoke the members of the \
    Consejo de Ministros"

/-- Who may remove the Government in a war or an emergency, before the Ley No. 75. -/
def situation1992 : Blocker :=
  .human e101 "dirigir el país en las condiciones de estado de guerra"
    "Whether the Government can be removed in a state of war, a war, a general mobilisation \
    or a state of emergency, and by whom. The Consejo de Defensa Nacional then directs the \
    country, so it can be read to hold the National Assembly's power to revoke. But article \
    75 of the Constitution of 1976 gives the power to the Assembly, article 101 leaves that \
    council's functions to the law, and no article says that the Assembly ceases its own, so \
    the power can also be read to stay with the Assembly."

/-- The same, from the Ley No. 75 to the Constitution of 2019. -/
def situation : Blocker :=
  .human d25 "es el máximo órgano de poder estatal y político"
    "Whether the Government can be removed during an exceptional situation, and by whom. The \
    Consejo de Defensa Nacional is then the highest organ of state and political power, so it \
    can be read to hold the National Assembly's power to revoke. But article 75 of the \
    Constitution of 1976 gives the power to the Assembly, and neither that Constitution nor \
    the Ley No. 75 says that the Assembly ceases its functions, so the power can also be read \
    to stay with the Assembly."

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

/-- The law on such situations before the Ley No. 75, which the mirror does not hold. -/
def specialRules1992 : Blocker :=
  .gap "the law that regulated the organisation and functions of the Consejo de Defensa \
    Nacional, which article 101 of the Constitution of 1976 calls for, and the one on the \
    state of emergency, which its article 67 calls for, so far as each was in force from 13 \
    July 1992 to 23 February 1995: whether they say who may remove the Government during such \
    a situation, and which the text mirror does not hold"

/-- The special rules for exceptional situations from the Ley No. 75 to 9 April 2019, which the
mirror does not hold. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, \
    De la Defensa Nacional, has the Consejo de Estado approve, and any other special \
    legislation for exceptional situations that article 13 of that law refers to, so far as \
    each was in force from 24 February 1995 to 9 April 2019: whether they say who may remove \
    the Government during such a situation, and which the text mirror does not hold"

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

/-- A war, a general mobilisation or an emergency, before the Ley No. 75. -/
def exceptional1992 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A war, a general mobilisation or a state of emergency lasts."
    basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation1992, specialRules1992, movers, sessions1983]
          follows := .undetermined [situation1992, specialRules1992] }
        [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101] }

/-- An exceptional situation, under the Ley No. 75. -/
def exceptional1995 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101, d25]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation, specialRules, movers, sessions1983]
          follows := .undetermined [situation, specialRules] }
        [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101, d25] }

/-- The same, since the Ley No. 89. -/
def exceptional1999 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101, v7, v49, d25]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { motion := .undetermined [situation, specialRules, movers1999, sessions1983]
          follows := .undetermined [situation, specialRules] }
        [e74, e75elect, e75designate, e75revoke, e93, e95, e99, e101, v7, v49, d25] }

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

/-- From 13 July 1992 to 23 February 1995: the Constitution of 1976, before the Ley No. 75. -/
def under1976 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 7, day := 13 }
        stop := some { year := 1995, month := 2, day := 23 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99]
        outcome := fun _ _ =>
          .determined
            { motion := .undetermined [movers, sessions1983]
              follows := .determined .resign [e75revoke] }
            [e74, e75elect, e75designate, e75revoke, e93, e95, e99] }
    exceptions := [exceptional1992] }

/-- From 24 February 1995 to 22 September 1999: the Constitution of 1976, with the Ley No. 75 for
the exceptional situations. -/
def underLaw75 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1995, month := 2, day := 24 }
        stop := some { year := 1999, month := 9, day := 22 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99]
        outcome := fun _ _ =>
          .determined
            { motion := .undetermined [movers, sessions1983]
              follows := .determined .resign [e75revoke] }
            [e74, e75elect, e75designate, e75revoke, e93, e95, e99] }
    exceptions := [exceptional1995] }

/-- From 23 September 1999 to 9 April 2019: the Constitution of 1976 and the Ley No. 89. -/
def underLaw89 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1999, month := 9, day := 23 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "revocation"
        summary := "The National Assembly revokes the members of the Government on an ordinary day."
        basis := [e74, e75elect, e75designate, e75revoke, e93, e95, e99, v7, v49]
        outcome := fun _ _ =>
          .determined
            { motion := .undetermined [movers1999, sessions1983]
              follows := .determined .resign [e75revoke] }
            [e74, e75elect, e75designate, e75revoke, e93, e95, e99, v7, v49] }
    exceptions := [exceptional1999] }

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
    covers := { start := { year := 1992, month := 7, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => { exceptional := false }
    versions :=
      [under1976, underLaw75, underLaw89, underConstitution, underLaw131, underLaw134] }

end OWL.World.CU.Cells.GovPowersConfidence
