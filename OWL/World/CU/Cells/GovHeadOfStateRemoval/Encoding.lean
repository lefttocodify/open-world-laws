import OWL.World.CU.Cells.GovHeadOfStateRemoval.Local

/-!
# Cuba's removal of the head of state: the encoding

Article 125 of the Constitution of 2019 makes the President of the Republic the head of state, and
article 109 j) has the National Assembly revoke those it elects. Until 22 December 2020 the
electoral laws leave the form, the causes and the procedure to the law, and the law on revocation
then in force, the Ley No. 89 of 1999, does not name the President, so the way is left to a person.
From 23 December 2020 the Ley No. 135 sets it: a third of the deputies start it, for a cause the
law states, and the Assembly votes three times. From 24 December 2020 the Ley No. 136 adds the
Assembly's declaration that the President is incapable. Who removes during an exceptional or
disaster situation is left to a person.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 101 c): those elected may be revoked at any time. -/
def c101 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-101"
    version := "2019-04-10", language := "es"
    quote := "los elegidos tienen el deber de rendir cuenta de su actuación periódicamente y \
      pueden ser revocados de sus cargos en cualquier momento" }

/-- Constitution, article 109 a): the National Assembly elects the President. -/
def c109elect : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente y al Vicepresidente de la República" }

/-- Constitution, article 109 j): the National Assembly revokes those it elects. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution, article 109, last paragraph: the procedure is left to the law. -/
def c109law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "La ley regula el procedimiento para hacer efectivas estas atribuciones." }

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

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the organs of the State. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Ley No. 72/1992, article 11, last paragraph: revocation in the form, for the causes and by the
procedure of the law. -/
def v11 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-11"
    version := "1992-11-02", language := "es"
    quote := "Los elegidos pueden ser revocados de sus cargos en cualquier momento, en la forma, \
      por las causas y según el procedimiento que establece la ley." }

/-- Ley Electoral of 2019, article 14: revocation in the form, for the causes and by the procedure
of the law. -/
def e14 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-14"
    version := "2019-07-13", language := "es"
    quote := "Los elegidos pueden ser revocados de sus cargos en cualquier momento, en la forma, \
      por las causas y según el procedimiento que establece la ley." }

/-- Ley No. 89/1999, article 3: who may be revoked under it, with no President of the Republic. -/
def r3 : Cite :=
  { source := "CU", provision := "go-1999-o62-ley-89/articulo-3"
    version := "1999-09-23", language := "es"
    quote := "Pueden ser revocados, de conformidad con lo establecido: a) delegados a las \
      asambleas municipales, b) delegados a las asambleas provinciales, c) diputados a la \
      Asamblea Nacional, d) presidentes y vicepresidentes de las asambleas municipales, e) \
      presidentes y vicepresidentes de las asambleas provinciales, f) Presidente, Vicepresidente \
      y Secretario de la Asamblea Nacional, y g) miembros del Consejo de Estado." }

/-- Ley No. 89/1999, article 5: the causes for revocation under it. -/
def r5 : Cite :=
  { source := "CU", provision := "go-1999-o62-ley-89/articulo-5"
    version := "1999-09-23", language := "es"
    quote := "Procede la revocación del mandato por existir alguna de las causales siguientes" }

/-- Ley No. 131/2019, article 21: the National Assembly revokes those it elected. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular, revoca o sustituye a las personas que en su \
      día eligió o designó de conformidad con lo previsto en el artículo precedente." }

/-- Ley No. 131/2019, article 22: the Assembly revokes by direct and secret vote. -/
def n22 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-22"
    version := "2020-01-16", language := "es"
    quote := "Cuando la Asamblea Nacional del Poder Popular ejerce las atribuciones de elegir o \
      revocar, lo hace mediante votación directa y secreta de los diputados." }

/-- Ley No. 131/2019, article 236.1: the Assembly ceases its functions and the Consejo de Defensa
Nacional takes them on. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley No. 135/2020, article 6: who may be revoked under it, the President among them. -/
def m6 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-6"
    version := "2020-12-23", language := "es"
    quote := "Pueden ser revocados, de conformidad con lo establecido en esta Ley: a) Delegados a \
      las asambleas municipales; b) los presidentes y vicepresidentes de consejos populares; c) \
      presidentes y vicepresidentes de las asambleas municipales; d) gobernadores y \
      vicegobernadores; e) diputados a la Asamblea Nacional; f) Presidente, Vicepresidente y \
      Secretario de la Asamblea Nacional; g) miembros del Consejo de Estado; y h) Presidente y \
      Vicepresidente de la República." }

/-- Ley No. 135/2020, article 8: the causes for revocation. -/
def m8 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-8"
    version := "2020-12-23", language := "es"
    quote := "Los elegidos a los órganos del Poder Popular pueden ser revocados por las causas \
      siguientes: a) Incumplimiento reiterado de las obligaciones derivadas del mandato \
      conferido; b) incurrir en hechos que lo hagan desmerecer de buen concepto público; y c) \
      manifestar una conducta incompatible con el honor de ser representante del pueblo en un \
      órgano del Poder Popular." }

/-- Ley No. 135/2020, article 10.5: the National Assembly revokes the President. -/
def m10 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-10"
    version := "2020-12-23", language := "es"
    quote := "La Asamblea Nacional del Poder Popular revoca: a) A su Presidente, Vicepresidente y \
      Secretario; b) a los miembros del Consejo de Estado, en esa condición; y c) al Presidente y \
      Vicepresidente de la República." }

/-- Ley No. 135/2020, article 59: a third of the deputies start the revocation. -/
def m59 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-59"
    version := "2020-12-23", language := "es"
    quote := "La revocación del mandato del Presidente y del Vicepresidente de la República se \
      promueve por un tercio de los diputados a la Asamblea Nacional del Poder Popular mediante \
      escrito fundamentado dirigido a la Asamblea Nacional, por intermedio de su Presidente." }

/-- Ley No. 135/2020, article 60.1: the third is a minimum. -/
def m60minimum : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-60"
    version := "2020-12-23", language := "es"
    quote := "si se cumple con el mínimo de diputados establecidos para la promoción de la \
      solicitud de la revocación que se interesa" }

/-- Ley No. 135/2020, article 60.2: the first vote, on whether to start the procedure. -/
def m60 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-60"
    version := "2020-12-23", language := "es"
    quote := "la que decide, mediante votación secreta, sobre el inicio o no del procedimiento de \
      revocación; el cual se aprueba si se pronuncian a favor de ello más del cincuenta (50) por \
      ciento de los votos válidos emitidos por los diputados presentes" }

/-- Ley No. 135/2020, article 62.2: the second vote, on whether the revocation proceeds. -/
def m62 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-62"
    version := "2020-12-23", language := "es"
    quote := "Concluido el debate, los diputados deciden, en votación ordinaria, si procede o no \
      la revocación interesada, la que se aprueba si a favor de esta se pronuncia más del \
      cincuenta (50) por ciento de los votos válidos emitidos por los diputados presentes." }

/-- Ley No. 135/2020, article 63.2: the third vote, which revokes. -/
def m63 : Cite :=
  { source := "CU", provision := "goc-2020-932-o88/articulo-63"
    version := "2020-12-23", language := "es"
    quote := "De aprobar el procedimiento de revocación, la Asamblea Nacional lo resuelve en \
      votación secreta, la que es pertinente si a favor de la misma se pronuncia la mayoría \
      absoluta de los votos válidos emitidos por los diputados." }

/-- Ley No. 136/2020, article 12: how the President ceases, by revocation and by incapacity among
others. -/
def p12 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-12"
    version := "2020-12-24", language := "es"
    quote := "El Presidente cesa en sus funciones en los casos siguientes: a) Por terminación del \
      período presidencial; b) por renuncia; c) por pérdida de los requisitos para el ejercicio \
      del cargo; d) por revocación del mandato; e) por incapacidad sobrevenida e inhabilitante \
      para ejercer el cargo; f) por ausencia definitiva; y g) por muerte." }

/-- Ley No. 136/2020, article 17: the law sets the causes and the procedure for revocation. -/
def p17 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-17"
    version := "2020-12-24", language := "es"
    quote := "Las causas y el procedimiento para la revocación del mandato del Presidente se \
      regulan en ley." }

/-- Ley No. 136/2020, article 18: the Assembly declares the incapacity, and by what vote. -/
def p18 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-18"
    version := "2020-12-24", language := "es"
    quote := "La incapacidad sobrevenida e inhabilitante para ejercer el cargo de Presidente de \
      la República se declara por la Asamblea Nacional del Poder Popular con el voto favorable de \
      la mayoría absoluta de los diputados que la integran." }

/-- The causes and the procedure under the Ley No. 72, until 12 July 2019. -/
def causes1992 : Blocker :=
  .human v11 "en la forma, por las causas y según el procedimiento que establece la ley"
    "For which causes, on whose motion and by which majority the National Assembly may revoke the \
    President of the Republic. Article 109 j) of the Constitution gives it the power. The Ley No. \
    72 leaves the form, the causes and the procedure to the law, and does not name this office. \
    The law on revocation, the Ley No. 89, lists who may be revoked, and the President of the \
    Republic is not on the list. So the texts can be read to let the Assembly revoke for any \
    reason, by the simple majority of votes of article 110 a); to apply the causes and the \
    procedure of the Ley No. 89 for the others whom the Assembly elects, which need the majority \
    of the deputies present; or to leave the power waiting for a law that names the office."

/-- The causes and the procedure under the Ley Electoral of 2019, until 22 December 2020. -/
def causes2019 : Blocker :=
  .human e14 "en la forma, por las causas y según el procedimiento que establece la ley"
    "For which causes, on whose motion and by which majority the National Assembly may revoke the \
    President of the Republic. Article 109 j) of the Constitution gives it the power. The Ley \
    Electoral, which regulates the election of the President, leaves the form, the causes and the \
    procedure of a revocation to the law. The law on revocation, the Ley No. 89, lists who may be \
    revoked, and the President of the Republic is not on the list. So the texts can be read to \
    let the Assembly revoke for any reason, by the simple majority of votes of article 110 a) of \
    the Constitution; to apply the causes and the procedure of the Ley No. 89 for the others whom \
    the Assembly elects, which need the majority of the deputies present; or to leave the power \
    waiting for a law that names the office."

/-- Who revokes during an exceptional or disaster situation, on the Constitution alone. -/
def council2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional may revoke the President of the Republic during an \
    exceptional or disaster situation. To revoke those it elects is a power of the National \
    Assembly under article 109, and the Council takes on the powers of the organs of the State, \
    all but the constituent one. But article 109 j) speaks of the persons elected by the Assembly \
    itself, and article 219 has the President preside over the Council, so a revocation can also \
    be read to wait until the situation ends."

/-- Who revokes during an exceptional or disaster situation, since the Ley No. 131/2019. -/
def council2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional may revoke the President of the Republic during an \
    exceptional or disaster situation. The National Assembly ceases its functions, to revoke the \
    President among them, and the Council takes them on. But article 109 j) of the Constitution \
    speaks of the persons elected by the Assembly itself, and article 219 has the President \
    preside over the Council, so a revocation can also be read to wait until the situation ends."

/-- The same, since the Ley No. 135/2020 sets the procedure. -/
def council135 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional may revoke the President of the Republic during an \
    exceptional or disaster situation, and by which steps. The National Assembly ceases its \
    functions, to revoke the President among them, and the Council takes them on. But the Ley No. \
    135 writes the motion and the votes for the deputies, and article 219 of the Constitution has \
    the President preside over the Council, so a revocation can also be read to wait until the \
    situation ends."

/-- The same, since the Ley No. 136/2020 adds the declaration of incapacity. -/
def council136 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional may revoke the President of the Republic, or declare \
    the President incapable, during an exceptional or disaster situation, and by which steps. The \
    National Assembly ceases its functions, these two among them, and the Council takes them on. \
    But the Leyes No. 135 and No. 136 write the motion and the votes for the deputies, and \
    article 219 of the Constitution has the President preside over the Council, so both can also \
    be read to wait until the situation ends."

/-- The rules on the Council and on these situations that the mirror does not hold. -/
def councilRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the laws on the exceptional \
    situations and on the situations of disaster that articles 222 and 223 of the Constitution \
    call for, so far as each is in force on or after 10 April 2019 and is not the Ley No. 75: \
    whether they say who removes the President of the Republic during such a situation, and which \
    the text mirror does not hold"

/-- A third of the deputies or more. -/
def thirdOfDeputies : VoteThreshold :=
  { share := { num := 1, den := 3 }, base := .allMembers, bound := .atLeast }

/-- More than half of the valid votes. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of all the deputies. -/
def halfOfDeputies : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Revocation under the Ley No. 135/2020: a third of the deputies, then three votes, to start the
procedure, to find that the revocation proceeds and to revoke. -/
def revocation : Removal :=
  .forCause
    [.initiative [.members .legislature (.share thirdOfDeputies)],
     .vote .legislature [halfOfValid] [halfOfDeputies],
     .vote .legislature [halfOfValid] [halfOfDeputies],
     .vote .legislature [halfOfValid] [halfOfDeputies]]

/-- The declaration of incapacity under the Ley No. 136/2020. -/
def incapacity : Removal :=
  .forCause [.vote .legislature [halfOfDeputies] [halfOfDeputies]]

/-- An exceptional or disaster situation, under the Ley No. 72. -/
def exceptional1 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be removed during an exceptional or disaster situation."
    basis := [c125, c109revoke, c218, v11, r3]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [council2019, councilRules, causes1992] }

/-- An exceptional or disaster situation, under the Ley Electoral of 2019. -/
def exceptional2 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be removed during an exceptional or disaster situation."
    basis := [c125, c109revoke, c218, e14, r3]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [council2019, councilRules, causes2019] }

/-- An exceptional or disaster situation, since the Ley No. 131/2019. -/
def exceptional3 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be removed during an exceptional or disaster situation."
    basis := [c125, c109revoke, c218, n21, n236, e14, r3]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [council2020, councilRules, causes2019] }

/-- An exceptional or disaster situation, since the Ley No. 135/2020. -/
def exceptional4 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be removed during an exceptional or disaster situation."
    basis := [c125, c109revoke, c218, n21, n236, m10, m59]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [council135, councilRules] }

/-- An exceptional or disaster situation, since the Ley No. 136/2020. -/
def exceptional5 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be removed during an exceptional or disaster situation."
    basis := [c125, c109revoke, c218, n21, n236, m10, m59, p18]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ => .undetermined [council136, councilRules] }

/-- From the Constitution's first day to the day before the Ley Electoral of 2019. -/
def underLaw72 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "assembly-revocation"
        summary := "A President of the Republic whom the National Assembly may revoke, before a \
          law on revocation names the office."
        basis := [c125, c101, c109elect, c109revoke, c109law, c110, c110quorum, v11, r3, r5]
        outcome := fun _ _ => .undetermined [causes1992] }
    exceptions := [exceptional1] }

/-- From the Ley Electoral of 2019 to the day before the Ley No. 131/2019. -/
def underElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "assembly-revocation"
        summary := "A President of the Republic whom the National Assembly may revoke, before a \
          law on revocation names the office."
        basis := [c125, c101, c109elect, c109revoke, c109law, c110, c110quorum, e14, r3, r5]
        outcome := fun _ _ => .undetermined [causes2019] }
    exceptions := [exceptional2] }

/-- From the Ley No. 131/2019 to the day before the Ley No. 135/2020. -/
def underAssemblyLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 22 } }
    general :=
      { name := "assembly-revocation"
        summary := "A President of the Republic whom the National Assembly may revoke, before a \
          law on revocation names the office."
        basis := [c125, c101, c109elect, c109revoke, c109law, c110, c110quorum, n21, n22, e14, r3,
          r5]
        outcome := fun _ _ => .undetermined [causes2019] }
    exceptions := [exceptional3] }

/-- The one day on which the Ley No. 135/2020 is in force and the Ley No. 136/2020 is not. -/
def underLaw135 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 23 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "assembly-revocation"
        summary := "A President of the Republic, on an ordinary day."
        basis := [c125, c109revoke, n21, n22, m6, m8, m10, m59, m60minimum, m60, m62, m63,
          c110quorum]
        outcome := fun _ _ =>
          .determined
            { ways := .determined [revocation]
                [c109revoke, m6, m8, m10, m59, m60minimum, m60, m62, m63, c110quorum] }
            [c125, c109revoke, n21, n22, m6, m8, m10, m59, m60minimum, m60, m62, m63,
              c110quorum] }
    exceptions := [exceptional4] }

/-- Since the Ley No. 136/2020, on the President and the Vice President. -/
def sinceLaw136 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 12, day := 24 } }
    general :=
      { name := "revocation-or-incapacity"
        summary := "A President of the Republic, on an ordinary day."
        basis := [c125, c109revoke, n21, n22, m6, m8, m10, m59, m60minimum, m60, m62, m63,
          c110quorum, p12, p17, p18]
        outcome := fun _ _ =>
          .determined
            { ways := .determined [revocation, incapacity]
                [c109revoke, m6, m8, m10, m59, m60minimum, m60, m62, m63, c110quorum, p12, p17,
                  p18] }
            [c125, c109revoke, n21, n22, m6, m8, m10, m59, m60minimum, m60, m62, m63,
              c110quorum, p12, p17, p18] }
    exceptions := [exceptional5] }

/-- Cuba's head-of-state removal cell. The standard question is about an ordinary day, so it is in
no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { exceptional := false }
    versions := [underLaw72, underElectoralLaw, underAssemblyLaw, underLaw135, sinceLaw136] }

end OWL.World.CU.Cells.GovHeadOfStateRemoval
