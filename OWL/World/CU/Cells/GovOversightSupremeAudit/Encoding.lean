import OWL.World.CU.Cells.GovOversightSupremeAudit.Local

/-!
# Cuba's supreme audit body: the encoding

The body is the Contraloría General de la República, and its head the Contralor General. The Ley No.
107 of 2009 creates it: the National Assembly or, failing it, the Consejo de Estado elects the head,
on the proposal of that council's president and for no fixed term. The Constitution of 1976, in
force until 9 April 2019, makes that president the head of state, and has the council decide by the
majority of its members. From 10 April 2019 the Constitution of 2019 has the National Assembly alone
elect and revoke the head, on the proposal of the President of the Republic, and lets the Consejo de
Estado only suspend. The Ley No. 131/2019 changes how the Assembly's votes are counted, and the Ley
No. 136/2020 has the body account to the President of the Republic. From 30 May 2023 the Ley
158/2022 replaces the law of 2009: it repeats who elects, says nothing of a term, and names those
the body reports to. Whom the body reported to between the Constitution and that law, and what holds
during an exceptional situation, are left to a person.
-/

namespace OWL.World.CU.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- Where the mirror was searched for a term of the Contralor General's office since the Ley
158/2022, and for what. Declared with `abbrev`, so that the proofs that a branch and an answer rest
on something see through the name to the list. -/
abbrev termSearches : List String :=
  ["text mirror, CU at 1ce210c, goc-2023-181-o21, every provision, read in full: término, \
    período, mandato, años, edad, sin sujeción, reelección, jubilación",
   "text mirror, CU at 1ce210c, goc-2019-406-ex5, goc-2020-49-ex6 and goc-2020-933-o89, every \
    provision: por un período, por un término, mandato, sin sujeción, reelección, períodos \
    consecutivos, each for one that names the Contralor General"]

/-- Constitution of 1976, article 74 of the print since 1992, `articulo-72` in the mirror: the
president of the Consejo de Estado is the head of state. -/
def e74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 91 of the print since 1992, `articulo-89` in the mirror: how the
Consejo de Estado decides. -/
def e91 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-89"
    version := "1992-07-13", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable de la \
      mayoría simple de sus integrantes." }

/-- Reglamento of the National Assembly of 1996, article 47: the Assembly sits with more than half
of all the deputies. -/
def r47 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-47"
    version := "1996-12-27", language := "es"
    quote := "el Presidente declara iniciada la misma si está presente más de la mitad del número \
      total de diputados que la integran" }

/-- Reglamento of the National Assembly of 1996, article 52: its decisions pass by a simple majority
of votes. -/
def r52 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-52"
    version := "1996-12-27", language := "es"
    quote := "las leyes y acuerdos de la Asamblea Nacional del Poder Popular, salvo cuando se \
      refieren a la reforma de la Constitución, se adoptan por mayoría simple de votos" }

/-- Ley No. 107/2009, article 1.1: the National Assembly creates the body. -/
def l1 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-1"
    version := "2009-08-01", language := "es"
    quote := "crea la Contraloría General de la República, como un órgano estatal, estructurado \
      verticalmente en todo el país, que se le subordina jerárquicamente, al igual que al Consejo \
      de Estado de la República de Cuba" }

/-- Ley No. 107/2009, article 4: the Contralor General is the head of the body. -/
def l4 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-4"
    version := "2009-08-01", language := "es"
    quote := "El Contralor General de la República es la máxima autoridad de la Contraloría \
      General de la República" }

/-- Ley No. 107/2009, article 5.1: the body accounts to the Assembly or the Consejo de Estado. -/
def l5 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-5"
    version := "2009-08-01", language := "es"
    quote := "rinde cuenta del trabajo de la Contraloría General de la República ante la Asamblea \
      Nacional del Poder Popular o el Consejo de Estado, al menos una vez en cada legislatura o \
      en las ocasiones en que éstos órganos lo soliciten" }

/-- Ley No. 107/2009, article 5.2: the yearly report to the Consejo de Estado. -/
def l5yearly : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-5"
    version := "2009-08-01", language := "es"
    quote := "al finalizar cada año natural, presenta al Consejo de Estado un balance general del \
      trabajo de la Contraloría General de la República en ese período" }

/-- Ley No. 107/2009, article 33 d): the president of the Consejo de Estado is told of the grave
cases found. -/
def l33 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-33"
    version := "2009-08-01", language := "es"
    quote := "informar al Presidente del Consejo de Estado aquellos casos que, por su magnitud o \
      características de los implicados, se detecten durante el desarrollo de sus actividades de \
      auditoría, supervisión y control" }

/-- Ley No. 107/2009, article 40.1: who elects the Contralor General, on whose proposal, and for how
long. -/
def l40 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-40"
    version := "2009-08-01", language := "es"
    quote := "El Contralor General de la República, el Primer Vicecontralor General y los \
      Vicecontralores Generales son elegidos, sin sujeción a término, por la Asamblea Nacional \
      del Poder Popular o en su defecto, por el Consejo de Estado, a propuesta del Presidente de \
      este último." }

/-- Ley No. 107/2009, article 46.1 d): an elected holder leaves office when revoked. -/
def l46 : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-46"
    version := "2009-08-01", language := "es"
    quote := "revocación en los casos en que sean elegidos" }

/-- Ley No. 107/2009, article 46.2: who decides that the Contralor General leaves office. -/
def l46decides : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/articulo-46"
    version := "2009-08-01", language := "es"
    quote := "El cese en el ejercicio de sus cargos del Contralor General de la República, del \
      Primer Vicecontralor General y de los Vicecontralores Generales se somete por el Presidente \
      del Consejo de Estado, al conocimiento y decisión de la Asamblea Nacional del Poder Popular \
      o al Consejo de Estado." }

/-- Ley No. 107/2009, ninth special provision: the body during an exceptional situation. -/
def l9special : Cite :=
  { source := "CU", provision := "go-2009-ex29-ley-107/disposicion-especial-novena"
    version := "2009-08-01", language := "es"
    quote := "Las atribuciones, funciones, obligaciones, organización y estructura, de la \
      Contraloría General de la República, al decretarse alguna de las situaciones excepcionales \
      previstas en la Ley de Defensa Nacional, se determinan según la legislación especial \
      establecida para esos casos y por las disposiciones que con ese propósito adopte el Consejo \
      de Defensa Nacional o en su defecto, el Presidente de éste." }

/-- Constitution, article 109 f): the National Assembly elects the Contralor General. -/
def c109 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente del Tribunal Supremo Popular, al Fiscal General de la República \
      y al Contralor General de la República" }

/-- Constitution, article 109 j): the National Assembly revokes or replaces those it elected. -/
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

/-- Constitution, article 122 k): the Consejo de Estado may only suspend the Contralor General. -/
def c122 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "Al Presidente del Tribunal Supremo Popular, al Fiscal General de la República, al \
      Contralor General de la República y al Presidente del Consejo Electoral Nacional, solo los \
      puede suspender del ejercicio de sus responsabilidades." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 128 f): the President of the Republic proposes the election and the
revocation of the Contralor General. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República" }

/-- Constitution, article 160: what the body is for. -/
def c160 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-160"
    version := "2019-04-10", language := "es"
    quote := "La Contraloría General de la República es el órgano del Estado que tiene como \
      misión fundamental velar por la correcta y transparente administración de los fondos \
      públicos y el control superior sobre la gestión administrativa." }

/-- Constitution, article 161: the Contralor General is the head of the body. -/
def c161 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-161"
    version := "2019-04-10", language := "es"
    quote := "El Contralor General de la República es su máxima autoridad" }

/-- Constitution, article 162: the body accounts to the National Assembly. -/
def c162 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-162"
    version := "2019-04-10", language := "es"
    quote := "La Contraloría General de la República rinde cuenta de su gestión ante la Asamblea \
      Nacional del Poder Popular en la forma y periodicidad prevista en la ley." }

/-- Constitution, article 163: who elects and revokes the Contralor General and the deputies. -/
def c163 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-163"
    version := "2019-04-10", language := "es"
    quote := "El Contralor General de la República y los vicecontralores generales son elegidos o \
      revocados, según corresponda, por la Asamblea Nacional del Poder Popular o el Consejo de \
      Estado." }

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

/-- Ley No. 131/2019, article 20.1 f): the Assembly elects the Contralor General. -/
def n20 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-20"
    version := "2020-01-16", language := "es"
    quote := "al contralor general de la República" }

/-- Ley No. 131/2019, article 21: the Assembly revokes or replaces those it elected. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "revoca o sustituye a las personas que en su día eligió o designó de conformidad con \
      lo previsto en el artículo precedente" }

/-- Ley No. 131/2019, article 22: the Assembly elects and revokes by direct and secret vote. -/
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

/-- Ley No. 136/2020, article 57.1: the body accounts to the President of the Republic. -/
def p57 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-57"
    version := "2020-12-24", language := "es"
    quote := "La Contraloría General de la República rinde cuenta de su gestión ante el \
      Presidente." }

/-- Ley 158/2022, article 9: the Contralor General is the head of the body. -/
def s9 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-9"
    version := "2023-05-30", language := "es"
    quote := "es la máxima autoridad de la Contraloría General de la República, y recibe \
      instrucciones del Presidente de la República" }

/-- Ley 158/2022, article 12.2 b): those elected may be revoked at any time. -/
def s12 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-12"
    version := "2023-05-30", language := "es"
    quote := "los elegidos rinden cuenta periódicamente de su actuación, y pueden ser revocados \
      en cualquier momento" }

/-- Ley 158/2022, article 44.1: who elects the Contralor General, on whose proposal, and who alone
may revoke. -/
def s44 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-44"
    version := "2023-05-30", language := "es"
    quote := "El Contralor General de la República es elegido por la Asamblea Nacional del Poder \
      Popular a propuesta del Presidente de la República, y solo puede ser revocado por esta" }

/-- Ley 158/2022, article 52: how the holders of these offices leave them, with no end of a term
among the causes. -/
def s52 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-52"
    version := "2023-05-30", language := "es"
    quote := "Los contralores y auditores cesan en el ejercicio de sus cargos por: a) \
      Fallecimiento; b) jubilación; c) renuncia; d) promoción a otro cargo dentro o fuera del \
      órgano, organismo o entidad; e) revocación en los casos que hayan sido electos; f) ser \
      declarado con limitación para el ejercicio de las actividades que desarrolla por autoridad \
      competente; g) liberación del cargo; y h) aplicación de la medida disciplinaria de \
      separación del cargo de contralor o auditor." }

/-- Ley 158/2022, article 73: the body accounts and reports to the National Assembly. -/
def s73 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-73"
    version := "2023-05-30", language := "es"
    quote := "rinde cuenta de su gestión a la Asamblea Nacional del Poder Popular y presenta \
      informes sobre el cumplimiento de sus atribuciones, gestión o cualquier otro aspecto que se \
      le interese, previo conocimiento del Presidente de la República" }

/-- Ley 158/2022, article 74: the body accounts and reports to the President of the Republic. -/
def s74 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-74"
    version := "2023-05-30", language := "es"
    quote := "rinde cuenta de su gestión ante el Presidente de la República, y sistemáticamente \
      le presenta informaciones de gestión" }

/-- Ley 158/2022, article 76.2: the body reports matters of interest to the National Assembly and
the Consejo de Estado. -/
def s76 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-76"
    version := "2023-05-30", language := "es"
    quote := "cumple solicitudes y requerimientos que le formulen la Asamblea Nacional del Poder \
      Popular y el Consejo de Estado, y le informa los asuntos que por su magnitud, \
      características y particular relevancia resulten de interés" }

/-- Ley 158/2022, article 78 a): the body reports the results of its audits to the Consejo de
Ministros. -/
def s78 : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/articulo-78"
    version := "2023-05-30", language := "es"
    quote := "sostiene relaciones de trabajo, coordinación y cooperación con el Consejo de \
      Ministros mediante el Primer Ministro; para ello: a) Informa sobre los resultados de \
      acciones de prevención y control" }

/-- Ley 158/2022, second special provision: the body during an exceptional situation. -/
def s2special : Cite :=
  { source := "CU", provision := "goc-2023-181-o21/disposicion-especial-segunda"
    version := "2023-05-30", language := "es"
    quote := "Las funciones, organización y estructura de la Contraloría General de la República, \
      al decretarse alguna de las situaciones excepcionales previstas en la Constitución de la \
      República y la Ley de Defensa Nacional, se determinan según la legislación especial \
      establecida para esos casos y por las disposiciones que con ese propósito adopte el Consejo \
      de Defensa Nacional o, en su defecto, el Presidente de este." }

/-- Whom the body reports to beside the Assembly, from the Constitution to the Ley No. 136/2020. -/
def recipients2019 : Blocker :=
  .human l33 "Presidente del Consejo de Estado"
    "Whom the Contraloría General reports to beside the National Assembly, to which article 162 \
    of the Constitution has it account. The Ley No. 107 was not yet repealed, and has it report \
    also to the Consejo de Estado (article 5) and to that council's president (article 33 d). But \
    it was written for a body under that council, and article 161 of the Constitution puts the \
    body under the President of the Republic. On one reading the words of the law still hold, and \
    the council's president is the one of article 121, who presides over the Assembly. On the \
    other, what was owed to the council and its president passed, with the subordination, to the \
    President of the Republic, who is the head of state, as that president was until 9 April 2019 \
    by article 74 of the Constitution of 1976."

/-- Whom the body reports to beside the Assembly and the President of the Republic, from the Ley No.
136/2020 to the Ley 158/2022. -/
def recipients2020 : Blocker :=
  .human l33 "Presidente del Consejo de Estado"
    "Whom the Contraloría General reports to beside the National Assembly, to which article 162 \
    of the Constitution has it account, and the President of the Republic, to whom article 57 of \
    the Ley No. 136/2020 does. The Ley No. 107 was not yet repealed, and has it report also to \
    the Consejo de Estado (article 5) and to that council's president (article 33 d). But it was \
    written for a body under that council, and article 161 of the Constitution puts the body \
    under the President of the Republic. On one reading the words of the law still hold, and the \
    council's president is the one of article 121, who presides over the Assembly. On the other, \
    what was owed to the council and its president passed, with the subordination, to the \
    President of the Republic, who is the head of state, as that president was until 9 April 2019 \
    by article 74 of the Constitution of 1976."

/-- The head and the reports during an exceptional situation, under the Ley No. 107 alone. -/
def situation : Blocker :=
  .human l9special "se determinan según la legislación especial establecida para esos casos"
    "Who proposes, elects and removes the Contralor General, and whom the body reports to, during \
    an exceptional situation. The special legislation and the Consejo de Defensa Nacional, or its \
    president, then set the powers, functions, duties, organisation and structure of the body. The \
    provision does not name the election of its head: it can be read as a part of the \
    organisation, set in the same way, or as left with those whom article 40.1 names."

/-- The head and the reports during an exceptional or disaster situation, under the Constitution. -/
def situation2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and removes the Contralor General during an \
    exceptional or disaster situation, on whose proposal, and whom the body then reports to. To \
    elect and revoke the head is a power of the National Assembly, and the Consejo de Defensa \
    Nacional takes on the powers of the organs of the State, all but the constituent one. But \
    article 163 names the Assembly and the Consejo de Estado alone, so it can also be read to wait \
    until the situation ends. The ninth special provision of the Ley No. 107 leaves the body's \
    duties, its reports among them, to the special legislation and to what that council adopts."

/-- The same, since the Ley No. 131/2019. -/
def situation2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and removes the Contralor General during an \
    exceptional or disaster situation, on whose proposal, and whom the body then reports to. The \
    National Assembly and the Consejo de Estado cease their functions, and that council takes them \
    on. But article 163 of the Constitution names the Assembly and the Consejo de Estado alone, so \
    the election can also be read to wait until the situation ends. The ninth special provision of \
    the Ley No. 107 leaves the body's duties, its reports among them, to the special legislation \
    and to what the Consejo de Defensa Nacional adopts."

/-- The same, since the Ley 158/2022. -/
def situation2023 : Blocker :=
  .human s2special "se determinan según la legislación especial establecida para esos casos"
    "Whether the Consejo de Defensa Nacional elects and removes the Contralor General during an \
    exceptional or disaster situation, on whose proposal, and whom the body then reports to. The \
    special legislation and what that council adopts set the functions, organisation and structure \
    of the body, and article 236.1 of the Ley No. 131/2019 has it take on the functions of the \
    National Assembly and the Consejo de Estado. But neither names the election of the Contralor \
    General, and article 44.1 of the Ley 158 lets the Assembly alone revoke, so both can also be \
    read to wait until the situation ends."

/-- The special legislation that the mirror does not hold, until the Constitution of 2019. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and any other special legislation for \
    exceptional situations that the ninth special provision of the Ley No. 107 refers to, so far \
    as each was in force from 1 August 2009 to 9 April 2019: whether they say who proposes, elects \
    and removes the Contralor General, and whom the body reports to, during such a situation, and \
    which the text mirror does not hold"

/-- The special legislation that the mirror does not hold, since the Constitution of 2019. -/
def specialRules2019 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the laws on the exceptional \
    situations and on the situations of disaster that articles 222 and 223 of the Constitution \
    call for, so far as each is in force on or after 10 April 2019 and is not the Ley No. 75: \
    whether they say who proposes, elects and removes the Contralor General, and whom the body \
    reports to, during such a situation, and which the text mirror does not hold"

/-- More than half of the votes cast: a simple majority of votes. -/
def halfOfVotes : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes, as the Ley No. 131/2019 counts a majority in the Assembly. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of all the members. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Assembly votes to revoke, by a simple majority of the votes, with its quorum. -/
def assemblyVote : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The Assembly votes to revoke, by the majority of the Ley No. 131/2019 and with its quorum. -/
def assemblyVoteSince2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The Consejo de Estado votes to revoke, by more than half of its members. -/
def councilVote : Step := .vote (.other "Consejo de Estado") [halfOfMembers]

/-- The head of state proposes: until 9 April 2019 the president of the Consejo de Estado, and then
the President of the Republic. -/
def presidentMoves : Step := .initiative [.actor .headOfState]

/-- The Contralor General elected by the Assembly, under the Ley No. 107 alone. -/
def byAssembly2009 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [l40, e74]
    appoint := .determined [.elect .legislature] [l40]
    confirm := .determined [] [l40]
    term := .determined {} [l40]
    remove := .determined
      [.atWill [presidentMoves, assemblyVote], .atWill [presidentMoves, councilVote]]
      [l46, l46decides, e74, r52, r47, e91] }

/-- The Contralor General elected by the Consejo de Estado, under the Ley No. 107 alone. -/
def byCouncil2009 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [l40, e74]
    appoint := .determined [.elect (.other "Consejo de Estado")] [l40]
    confirm := .determined [] [l40]
    term := .determined {} [l40]
    remove := .determined
      [.atWill [presidentMoves, assemblyVote], .atWill [presidentMoves, councilVote]]
      [l46, l46decides, e74, r52, r47, e91] }

/-- The Contralor General under the Constitution, while the Ley No. 107 still gives the tenure. -/
def byAssembly2019 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
    appoint := .determined [.elect .legislature] [c109, c163, c122]
    confirm := .determined [] [c109, c163]
    term := .determined {} [l40]
    remove := .determined [.atWill [presidentMoves, assemblyVote]]
      [c109revoke, c163, c122, c128, c110, c110quorum] }

/-- The Contralor General since the Ley No. 131/2019 says how the Assembly votes. -/
def byAssembly2020 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
    appoint := .determined [.elect .legislature] [c109, c163, c122, n20, n22]
    confirm := .determined [] [c109, c163]
    term := .determined {} [l40]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [c109revoke, c163, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- The Contralor General since the Ley 158/2022, which says nothing of a term. -/
def byAssembly2023 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [s44, c128, c125]
    appoint := .determined [.elect .legislature] [s44, c109, n20, n22]
    confirm := .determined [] [s44, c109]
    term := .noRule termSearches [s44, s52]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [s44, s12, c109revoke, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- The Ley No. 107: an election by the Consejo de Estado, failing the Assembly. -/
def council2009 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects the head, failing the National Assembly."
    basis := [e74, e91, l1, l4, l5, l5yearly, l33, l40, l46, l46decides, r47, r52]
    applies := fun _ l => l.setting == .council
    outcome := fun _ _ =>
      .determined
        { appointment := byCouncil2009
          reports := .determined
            [.legislature, .other "Consejo de Estado", .headOfState]
            [l5, l5yearly, l33, e74] }
        [e74, e91, l1, l4, l5, l5yearly, l33, l40, l46, l46decides, r47, r52] }

/-- An exceptional situation, under the Ley No. 107 alone. -/
def exceptional2009 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been decreed."
    basis := [l1, l4, l9special, l40]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation, specialRules]
              appoint := .undetermined [situation, specialRules]
              confirm := .undetermined [situation, specialRules]
              term := .determined {} [l40]
              remove := .undetermined [situation, specialRules] }
          reports := .undetermined [situation, specialRules] }
        [l1, l4, l9special, l40] }

/-- An exceptional or disaster situation, under the Constitution. -/
def exceptional2019 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c160, c161, c163, c218, l9special, l40]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2019, specialRules2019]
              appoint := .undetermined [situation2019, specialRules2019]
              confirm := .undetermined [situation2019, specialRules2019]
              term := .determined {} [l40]
              remove := .undetermined [situation2019, specialRules2019] }
          reports := .undetermined [situation2019, specialRules2019] }
        [c160, c161, c163, c218, l9special, l40] }

/-- An exceptional or disaster situation, since the Ley No. 131/2019. -/
def exceptional2020 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c160, c161, c163, c218, n236, l9special, l40]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2020, specialRules2019]
              appoint := .undetermined [situation2020, specialRules2019]
              confirm := .undetermined [situation2020, specialRules2019]
              term := .determined {} [l40]
              remove := .undetermined [situation2020, specialRules2019] }
          reports := .undetermined [situation2020, specialRules2019] }
        [c160, c161, c163, c218, n236, l9special, l40] }

/-- An exceptional or disaster situation, since the Ley 158/2022. -/
def exceptional2023 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c160, c218, n236, s2special, s9, s44, s52]
    searched := termSearches
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2023, specialRules2019]
              appoint := .undetermined [situation2023, specialRules2019]
              confirm := .undetermined [situation2023, specialRules2019]
              term := .noRule termSearches [s44, s52]
              remove := .undetermined [situation2023, specialRules2019] }
          reports := .undetermined [situation2023, specialRules2019] }
        [c160, c218, n236, s2special, s9, s44, s52] }

/-- From 1 August 2009 to 9 April 2019: the Ley No. 107, with the Constitution of 1976. -/
def underLaw107 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2009, month := 8, day := 1 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the head, on an ordinary day."
        basis := [e74, e91, l1, l4, l5, l5yearly, l33, l40, l46, l46decides, r47, r52]
        outcome := fun _ _ =>
          .determined
            { appointment := byAssembly2009
              reports := .determined
                [.legislature, .other "Consejo de Estado", .headOfState]
                [l5, l5yearly, l33, e74] }
            [e74, e91, l1, l4, l5, l5yearly, l33, l40, l46, l46decides, r47, r52] }
    exceptions := [council2009, exceptional2009] }

/-- From 10 April 2019 to 15 January 2020: the Constitution, with the Ley No. 107. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the head, on an ordinary day."
        basis := [c109, c109revoke, c110, c110quorum, c122, c125, c128, c160, c161, c162, c163, l5,
          l33, l40]
        outcome := fun _ _ =>
          .determined
            { appointment := byAssembly2019, reports := .undetermined [recipients2019] }
            [c109, c109revoke, c110, c110quorum, c122, c125, c128, c160, c161, c162, c163, l40] }
    exceptions := [exceptional2019] }

/-- From 16 January to 23 December 2020: with the Ley No. 131/2019. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the head, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c160, c161, c162, c163, n18, n20,
          n21, n22, n108, l5, l33, l40]
        outcome := fun _ _ =>
          .determined
            { appointment := byAssembly2020, reports := .undetermined [recipients2019] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c160, c161, c162, c163, n18, n20, n21,
             n22, n108, l40] }
    exceptions := [exceptional2020] }

/-- From 24 December 2020 to 29 May 2023: with the Ley No. 136/2020. -/
def underLaw136 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 24 }
        stop := some { year := 2023, month := 5, day := 29 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the head, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c160, c161, c162, c163, n18, n20,
          n21, n22, n108, p57, l5, l33, l40]
        outcome := fun _ _ =>
          .determined
            { appointment := byAssembly2020, reports := .undetermined [recipients2020] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c160, c161, c162, c163, n18, n20, n21,
             n22, n108, p57, l40] }
    exceptions := [exceptional2020] }

/-- From 30 May 2023: the Ley 158/2022, in place of the Ley No. 107. -/
def sinceLaw158 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 5, day := 30 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the head, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c160, c162, n18, n20, n21, n22,
          n108, p57, s9, s12, s44, s52, s73, s74, s76, s78]
        searched := termSearches
        outcome := fun _ _ =>
          .determined
            { appointment := byAssembly2023
              reports := .determined
                [.legislature, .headOfState, .other "Consejo de Estado", .cabinet]
                [c162, s73, s74, p57, c125, s76, s78] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c160, c162, n18, n20, n21, n22, n108,
             p57, s9, s12, s44, s52, s73, s74, s76, s78] }
    exceptions := [exceptional2023] }

/-- Cuba's supreme audit body cell. The standard question is about an ordinary day. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2009, month := 8, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { setting := .assembly }
    versions := [underLaw107, underConstitution, underLaw131, underLaw136, sinceLaw158] }

end OWL.World.CU.Cells.GovOversightSupremeAudit
