import OWL.World.CU.Cells.GovProsecutionChief.Local

/-!
# Cuba's chief prosecutor: the encoding

The service is the Fiscalía General de la República, and its head the Fiscal General. From 12
August 1977 to 9 April 2019 the Constitution of 1976 has the National Assembly elect and revoke the
Fiscal General, and has the Consejo de Estado give direct instructions. Book Two of the Ley No. 4
of 1977, until 31 December 1997, sets five years, and the Ley No. 83 of 1997 sets no term. Both
have the president of the Consejo de Estado, who is the head of state, propose. Whether that
council elects and revokes in the Assembly's place between its sessions is left to a person on all
those days: the texts name the Assembly alone, have the council represent it between sessions, and
the council freed one Fiscal General and named another in 2010 and in 2018. The Assembly's
Reglamento of 1996 speaks of instructions of the Assembly too. The Reglamento of the Ley No. 83 is
in force from 18 December 1998. From 10 April 2019 the Constitution of 2019 puts the service under
the President of the Republic, who now proposes, gives it functional independence, and lets the
Consejo de Estado only suspend its head. The Ley No. 131/2019 changes how the Assembly's votes are
counted, and the Ley No. 136/2020 says how the President deals with the service. From 10 May 2023
the Ley 160/2022 replaces the law of 1997 and its Reglamento, and says nothing of instructions from
outside. Its own Reglamento, the Decreto Presidencial 679/2023, is in force from 19 October 2023,
and has the Fiscal General receive and carry out indications of the President of the Republic. Who
gave general instructions before that day, whether the Assembly and the Consejo de Estado give them
too, whether instructions may concern one case, and what holds during an exceptional situation, are
left to a person. So is how long a Fiscal General serves who was elected for five years and was in
office on 1 January 1998.

The mirror's ids for the Constitution of 1976 follow the numbers of 1976. A citation of its wording
since the reform of 13 July 1992 gives the number printed since then, by which the other texts and
the notes call the article. A citation of its first wording gives the number of 1976.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- Where the mirror was searched for a term of the Fiscal General's office until the Constitution
of 2019, and for what. Declared with `abbrev`, so that the proofs that a branch and an answer rest
on something see through the name to the list. -/
abbrev termSearches1976 : List String :=
  ["text mirror, CU at 1ab9e64, go-1976-es2-constitucion-p3 and go-1997-ex8-ley-83, every \
    provision, read in full: término, período, mandato, años, edad, sin sujeción, reelección, \
    jubilación",
   "text mirror, CU at 1ab9e64, go-1998-o63-acuerdo-p1045, go-1996-o48-reglamento-p758 and \
    go-1999-ex4-decreto-ley-196, every provision: término, período, mandato, años, edad, sin \
    sujeción, reelección, jubilación, each for one on the office of the Fiscal General"]

/-- The same, from the Constitution of 2019 to the Ley 160/2022. -/
abbrev termSearches : List String :=
  ["text mirror, CU at 1ab9e64, go-1997-ex8-ley-83, every provision, read in full: término, \
    período, mandato, años, edad, sin sujeción, reelección, jubilación",
   "text mirror, CU at 1ab9e64, go-1998-o63-acuerdo-p1045, every provision: término, período, \
    mandato, años, edad, sin sujeción, reelección, jubilación",
   "text mirror, CU at 1ab9e64, goc-2019-406-ex5, goc-2020-49-ex6 and goc-2020-933-o89, every \
    provision: por un período, por un término, mandato, sin sujeción, reelección, períodos \
    consecutivos, each for one that names the Fiscal General"]

/-- The same, from the Ley 160/2022 to its Reglamento. -/
abbrev termSearches2023 : List String :=
  ["text mirror, CU at 1ab9e64, goc-2023-56-o5, every provision, read in full: término, período, \
    mandato, años, edad, sin sujeción, reelección, jubilación",
   "text mirror, CU at 1ab9e64, goc-2019-406-ex5, goc-2020-49-ex6 and goc-2020-933-o89, every \
    provision: por un período, por un término, mandato, sin sujeción, reelección, períodos \
    consecutivos, each for one that names the Fiscal General"]

/-- The same, since the Reglamento of the Ley 160/2022. -/
abbrev termSearches679 : List String :=
  ["text mirror, CU at 1ab9e64, goc-2023-56-o5 and goc-2023-871-o100, every provision, read in \
    full: término, período, mandato, años, edad, sin sujeción, reelección, jubilación",
   "text mirror, CU at 1ab9e64, goc-2019-406-ex5, goc-2020-49-ex6 and goc-2020-933-o89, every \
    provision: por un período, por un término, mandato, sin sujeción, reelección, períodos \
    consecutivos, each for one that names the Fiscal General"]

/-- Ley No. 4/1977, article 106.5: the body that brings criminal charges. -/
def a106 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-106"
    version := "1977-08-12", language := "es"
    quote := "ejercer la acción pública en los procesos penales, conforme a las leyes" }

/-- Ley No. 4/1977, article 108: who instructs the Fiscal General. -/
def a108 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-108"
    version := "1977-08-12", language := "es"
    quote := "El Fiscal General de la República recibe instrucciones directas y de obligatorio \
      cumplimiento del Consejo de Estado." }

/-- Ley No. 4/1977, article 111: the Fiscal General directs the body. -/
def a111 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-111"
    version := "1977-08-12", language := "es"
    quote := "Al Fiscal General de la República le corresponde la dirección y reglamentación de \
      la actividad de la Fiscalía en todo el territorio nacional." }

/-- Ley No. 4/1977, article 119: who elects the Fiscal General, and on whose proposal. -/
def a119 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-119"
    version := "1977-08-12", language := "es"
    quote := "La Asamblea Nacional del Poder Popular, a propuesta del Presidente del Consejo de \
      Estado y Jefe de Gobierno, elige al Fiscal General de la República y a los \
      Vicefiscales Generales." }

/-- Ley No. 4/1977, article 120: the term of the Fiscal General. -/
def a120 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-120"
    version := "1977-08-12", language := "es"
    quote := "El Fiscal General de la República, los Vicefiscales Generales, los Fiscales Jefes \
      Provinciales y los demás Fiscales, son elegidos o designados, según los casos, por \
      un período de cinco años." }

/-- Ley No. 4/1977, article 126: who revokes the Fiscal General, when, and on whose proposal. -/
def a126 : Cite :=
  { source := "CU", provision := "go-1977-o31-ley-4/articulo-126"
    version := "1977-08-12", language := "es"
    quote := "El mandato del Fiscal General de la República y el de los Vicefiscales Generales \
      puede ser revocado en todo tiempo por la Asamblea Nacional del Poder Popular, a \
      propuesta del Presidente del Consejo de Estado y Jefe de Gobierno." }

/-- Constitution of 1976, article 72, until the reform of 1992: the president of the Consejo de
Estado is the head of state. -/
def k72 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1976-12-03", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- The same article: the council answers to the Assembly and gives account of all it does. -/
def k72account : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1976-12-03", language := "es"
    quote := "El Consejo de Estado es responsable ante la Asamblea Nacional del Poder Popular y \
      le rinde cuenta de todas sus actividades." }

/-- Constitution of 1976, article 73 n), until the reform of 1992: the Assembly elects the Fiscal
General. -/
def k73 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1976-12-03", language := "es"
    quote := "n) elegir al Fiscal General y a los Vicefiscales generales de la República;" }

/-- The same article, o): the Assembly revokes those it elected. -/
def k73revoke : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1976-12-03", language := "es"
    quote := "o) revocar la elección o designación de las personas elegidas o designadas por \
      ella;" }

/-- Constitution of 1976, article 74, until the reform of 1992: the majority of the Assembly. -/
def k74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-74"
    version := "1976-12-03", language := "es"
    quote := "Las leyes y acuerdos de la Asamblea Nacional del Poder Popular, salvo cuando se \
      refieran a la reforma de la Constitución, se adoptan por mayoría simple de votos." }

/-- Constitution of 1976, article 77, until the reform of 1992: the quorum of the Assembly. -/
def k77 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-77"
    version := "1976-12-03", language := "es"
    quote := "Para que la Asamblea Nacional del Poder Popular pueda celebrar sesión se requiere \
      la presencia de más de la mitad del número total de los diputados que la integran." }

/-- Constitution of 1976, article 87, until the reform of 1992: the Consejo de Estado represents
the Assembly between its sessions. -/
def k87 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-87"
    version := "1976-12-03", language := "es"
    quote := "El Consejo de Estado es el órgano de la Asamblea Nacional del Poder Popular que la \
      representa entre uno y otro período de sesiones, ejecuta los acuerdos de ésta y cumple las \
      demás funciones que la Constitución le atribuye." }

/-- Constitution of 1976, article 88 i), until the reform of 1992: the Consejo de Estado instructs
the Fiscalía. -/
def k88 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-88"
    version := "1976-12-03", language := "es"
    quote := "i) impartir instrucciones a la Fiscalía General de la República;" }

/-- Constitution of 1976, article 131, until the reform of 1992: to whom the Fiscalía is
subordinate, and who instructs its head. -/
def k131 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-131"
    version := "1976-12-03", language := "es"
    quote := "El Fiscal General de la República recibe instrucciones directas del Consejo de \
      Estado." }

/-- Constitution of 1976, article 132, until the reform of 1992: the Assembly elects and revokes
the Fiscal General, and the law sets the term. -/
def k132 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-132"
    version := "1976-12-03", language := "es"
    quote := "El Fiscal General de la República y los vicefiscales generales son elegidos y \
      pueden ser revocados por la Asamblea Nacional del Poder Popular. La ley fija el término de \
      la elección." }

/-- Constitution of 1976, article 74 of the print since 1992: the president of the Consejo de Estado
is the head of state. -/
def e74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 75 n) of the print since 1992: the National Assembly elects the
Fiscal General. -/
def e75 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "elegir al Fiscal General y a los Vicefiscales generales de la República" }

/-- Constitution of 1976, article 75 o) of the print since 1992: the National Assembly revokes those
it elected. -/
def e75revoke : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "revocar la elección o designación de las personas elegidas o designadas por \
      ella" }

/-- Constitution of 1976, article 76 of the print since 1992: the Assembly decides by a simple
majority of votes. -/
def e76 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-74"
    version := "1992-07-13", language := "es"
    quote := "Las leyes y acuerdos de la Asamblea Nacional del Poder Popular, salvo cuando se \
      refieran a la reforma de la Constitución, se adoptan por mayoría simple de votos." }

/-- Constitution of 1976, article 79 of the print since 1992: the Assembly sits with more than half
of all the deputies. -/
def e79 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-77"
    version := "1992-07-13", language := "es"
    quote := "se requiere la presencia de más de la mitad del número total de los diputados que \
      la integran" }

/-- Constitution of 1976, article 90 i) of the print since 1992: the Consejo de Estado instructs the
Fiscalía. -/
def e90 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-88"
    version := "1992-07-13", language := "es"
    quote := "impartir instrucciones a la Fiscalía General de la República" }

/-- Constitution of 1976, article 89 of the print since 1992, `articulo-87` in the mirror: the
Consejo de Estado represents the Assembly between its sessions. -/
def e89 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-87"
    version := "1992-07-13", language := "es"
    quote := "El Consejo de Estado es el órgano de la Asamblea Nacional del Poder Popular que la \
      representa entre uno y otro período de sesiones, ejecuta los acuerdos de ésta y cumple las \
      demás funciones que la Constitución le atribuye." }

/-- Constitution of 1976, article 74 of the print since 1992, `articulo-72` in the mirror: the
council answers to the Assembly and gives account of all it does. -/
def e74account : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Consejo de Estado es responsable ante la Asamblea Nacional del Poder Popular y \
      le rinde cuenta de todas sus actividades." }

/-- Constitution of 1976, article 101 of the print since 1992: the Consejo de Defensa Nacional
directs the country in a war or an emergency. -/
def e101 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-101-de-1992"
    version := "1992-07-13", language := "es"
    quote := "se constituye y prepara desde tiempo de paz para dirigir el país en las \
      condiciones de estado de guerra, durante la guerra, la movilización general o el \
      estado de emergencia. La ley regula su organización y funciones." }

/-- Constitution of 1976, article 128 of the print since 1992: whom the body is subordinate to. -/
def e128 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-131"
    version := "1992-07-13", language := "es"
    quote := "constituye una unidad orgánica subordinada únicamente a la Asamblea Nacional \
      del Poder Popular y al Consejo de Estado" }

/-- Constitution of 1976, article 129 of the print since 1992: who elects and revokes the Fiscal
General. -/
def e129 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-132"
    version := "1992-07-13", language := "es"
    quote := "El Fiscal General de la República y los vicefiscales generales son elegidos y \
      pueden ser revocados por la Asamblea Nacional del Poder Popular." }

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

/-- Reglamento of the National Assembly of 1996, article 97: the Consejo de Estado reports its
agreements at each session. -/
def r97 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-97"
    version := "1996-12-27", language := "es"
    quote := "en cada período de sesiones dará cuenta de los decretos-leyes y acuerdos adoptados" }

/-- Reglamento of the National Assembly of 1996, article 100: the Fiscalía accounts for the
agreements or instructions given to it. -/
def r100 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-100"
    version := "1996-12-27", language := "es"
    quote := "así como de los acuerdos o instrucciones que la Asamblea Nacional o el Consejo de \
      Estado les hubieran impartido" }

/-- Ley No. 83/1997, article 1: the body that brings criminal charges for the State. -/
def l1 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-1"
    version := "1998-01-01", language := "es"
    quote := "la promoción y el ejercicio de la acción penal pública en representación del \
      Estado" }

/-- Ley No. 83/1997, article 2.2: who instructs the Fiscal General. -/
def l2 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-2"
    version := "1998-01-01", language := "es"
    quote := "El Fiscal General de la República recibe instrucciones directas del Consejo de \
      Estado." }

/-- Ley No. 83/1997, article 9.5: the body during an exceptional situation. -/
def l9 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-9"
    version := "1998-01-01", language := "es"
    quote := "para su actuación en caso de declararse alguna de las situaciones excepcionales \
      previstas en la Ley de la Defensa Nacional, se determinan por lo dispuesto en dicha Ley, \
      sus disposiciones complementarias, las indicaciones que sean emitidas por el Consejo de \
      Defensa Nacional y las que dicte el Fiscal General de la República en el ámbito de sus \
      facultades" }

/-- Ley No. 83/1997, article 11: the Fiscal General is the head of the body. -/
def l11 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-11"
    version := "1998-01-01", language := "es"
    quote := "El Fiscal General es la máxima autoridad de la Fiscalía General de la \
      República" }

/-- Ley No. 83/1997, article 29.1: who elects the Fiscal General, and on whose proposal. -/
def l29 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-29"
    version := "1998-01-01", language := "es"
    quote := "El Fiscal General y los Vicefiscales generales son elegidos por la Asamblea \
      Nacional del Poder Popular a propuesta del Presidente del Consejo de Estado." }

/-- Ley No. 83/1997, article 34: how prosecutors leave office, with no end of a term among the
causes. -/
def l34 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-34"
    version := "1998-01-01", language := "es"
    quote := "Los fiscales cesan en el ejercicio de sus funciones por: a) la revocación, en el \
      caso del Fiscal General y de los vicefiscales generales. b) separación. c) renuncia. d) \
      fallecimiento. e) concurrir en ellos algunas de las causales previstas en los incisos a) \
      y b) del Artículo 31 de la presente Ley. f) pasar a desempeñar otras funciones. g) \
      jubilación." }

/-- Ley No. 83/1997, article 35: who revokes the Fiscal General, when, and on whose proposal. -/
def l35 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/articulo-35"
    version := "1998-01-01", language := "es"
    quote := "El Fiscal General y los vicefiscales generales pueden ser revocados en cualquier \
      momento por la Asamblea Nacional del Poder Popular, a propuesta del Presidente del \
      Consejo de Estado." }

/-- Ley No. 83/1997, first special provision: the prosecutors in office when it came into force
stay. -/
def l1special : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-83/disposicion-especial-primera"
    version := "1998-01-01", language := "es"
    quote := "Los fiscales que, al entrar en vigor la presente Ley, se encuentren en funciones, \
      continúan en el ejercicio de sus cargos sin necesidad de nueva ratificación." }

/-- Reglamento of the Ley No. 83, article 17 b): whose instructions the work goals of the
directorates follow. -/
def m17 : Cite :=
  { source := "CU", provision := "go-1998-o63-acuerdo-p1045/articulo-17"
    version := "1998-12-18", language := "es"
    quote := "en correspondencia con las instrucciones del Consejo de Estado y del Fiscal \
      General" }

/-- Reglamento of the Ley No. 83, article 22: whose instructions the work in criminal matters
follows. -/
def m22 : Cite :=
  { source := "CU", provision := "go-1998-o63-acuerdo-p1045/articulo-22"
    version := "1998-12-18", language := "es"
    quote := "el control del trabajo en materia penal de los órganos de la Fiscalía, en \
      correspondencia con las disposiciones legales, las instrucciones del Consejo de Estado y \
      las normas emitidas por el Fiscal General" }

/-- Reglamento of the Ley No. 83, article 51: on whose indication the central bodies of the State
are checked. -/
def m51 : Cite :=
  { source := "CU", provision := "go-1998-o63-acuerdo-p1045/articulo-51"
    version := "1998-12-18", language := "es"
    quote := "La realización de verificaciones fiscales en los organismos de la Administración \
      Central del Estado se hará sólo por indicación o con autorización del Consejo de Estado o \
      de Ministros." }

/-- Ley No. 75/1994, article 13, second paragraph: the Fiscalía during the exceptional situations.
-/
def d13 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-13"
    version := "1995-02-24", language := "es"
    quote := "Los Tribunales y la Fiscalía se organizan y funcionan conforme a lo establecido \
      en la referida legislación especial y según las disposiciones complementarias que, con \
      ese propósitos, adopte el Consejo de Defensa Nacional." }

/-- Constitution of 2019, article 109 f): the National Assembly elects the Fiscal General. -/
def c109 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente del Tribunal Supremo Popular, al Fiscal General de la República \
      y al Contralor General de la República" }

/-- Constitution of 2019, article 109 j): the National Assembly revokes or replaces those it
elected. -/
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

/-- Constitution of 2019, article 122 k): the Consejo de Estado may only suspend the Fiscal General.
-/
def c122 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "Al Presidente del Tribunal Supremo Popular, al Fiscal General de la República, al \
      Contralor General de la República y al Presidente del Consejo Electoral Nacional, solo los \
      puede suspender del ejercicio de sus responsabilidades." }

/-- Constitution of 2019, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution of 2019, article 128 f): the President of the Republic proposes the election and
the revocation of the Fiscal General. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República" }

/-- Constitution of 2019, article 156: the body that brings criminal charges for the State. -/
def c156 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-156"
    version := "2019-04-10", language := "es"
    quote := "La Fiscalía General de la República es el órgano del Estado que tiene como misión \
      fundamental ejercer el control de la investigación penal y el ejercicio de la acción \
      penal pública en representación del Estado" }

/-- Constitution of 2019, article 157: whom the body is subordinate to, and its functional
independence. -/
def c157 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-157"
    version := "2019-04-10", language := "es"
    quote := "constituye una unidad orgánica indivisible y con independencia funcional, \
      subordinada al Presidente de la República" }

/-- Constitution of 2019, article 158: who elects and revokes the Fiscal General and the deputies.
-/
def c158 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-158"
    version := "2019-04-10", language := "es"
    quote := "El Fiscal General de la República y los vicefiscales generales son elegidos y \
      pueden ser revocados, según corresponda, por la Asamblea Nacional del Poder Popular, o en \
      su caso por el Consejo de Estado." }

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

/-- Ley No. 131/2019, article 20.1 e): the Assembly elects the Fiscal General. -/
def n20 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-20"
    version := "2020-01-16", language := "es"
    quote := "al fiscal general de la República" }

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

/-- Ley No. 131/2019, article 205: the Assembly controls whether the organs of the State carry out
the indications given to them. -/
def n205 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-205"
    version := "2020-01-16", language := "es"
    quote := "controlar el cumplimiento de las atribuciones de estos órganos, de las \
      políticas públicas que les conciernen, así como de acuerdos e indicaciones que les \
      hayan sido dadas por los órganos superiores del Estado" }

/-- Ley No. 131/2019, article 226: the institutions with which the Assembly has relations. -/
def n226 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-226"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional desarrolla relaciones permanentes de trabajo, \
      coordinación y cooperación, por medio de su presidente, con el presidente de la \
      República, el Consejo de Ministros, los organismos de la Administración Central del \
      Estado, otras instituciones estatales y los órganos locales del Poder Popular." }

/-- Ley No. 131/2019, article 227 c): the Assembly gives those institutions indications, and
controls whether they are carried out. -/
def n227 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-227"
    version := "2020-01-16", language := "es"
    quote := "indicaciones y recomendaciones que les imparte y el control de su \
      cumplimiento" }

/-- Ley No. 131/2019, article 236.1: the Assembly and the Consejo de Estado cease their functions
and the Consejo de Defensa Nacional takes them on. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley No. 131/2019, article 312: the relations of the Consejo de Estado follow those of the
Assembly. -/
def n312 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-312"
    version := "2020-01-16", language := "es"
    quote := "El Consejo de Estado desarrolla sus relaciones con las instituciones \
      estatales y los órganos locales del Poder Popular conforme se establece para la \
      Asamblea Nacional en esta ley." }

/-- Ley No. 136/2020, article 24 f): the President of the Republic gives instructions. -/
def p24 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-24"
    version := "2020-12-24", language := "es"
    quote := "dictar instrucciones dentro de los límites de sus respectivas atribuciones" }

/-- Ley No. 136/2020, article 105.2: the body is subordinate to the head of state. -/
def p105 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-105"
    version := "2020-12-24", language := "es"
    quote := "La Fiscalía General de la República se subordina al Jefe del Estado." }

/-- Ley No. 136/2020, article 106: what the President of the Republic may ask of the Fiscal General.
-/
def p106 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-106"
    version := "2020-12-24", language := "es"
    quote := "El Presidente puede interesar del Fiscal General de la República la adopción de \
      acciones dirigidas a garantizar el estricto cumplimiento de la Constitución, las leyes y \
      demás disposiciones generales." }

/-- Ley 160/2022, article 2.1: whom the body is subordinate to, and its functional independence. -/
def f2 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-2"
    version := "2023-05-10", language := "es"
    quote := "La Fiscalía General de la República es un órgano del Estado, constituye una \
      unidad orgánica indivisible y con independencia funcional, subordinada al Presidente de \
      la República." }

/-- Ley 160/2022, article 10 d): the principle of unity and hierarchy. -/
def f10 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-10"
    version := "2023-05-10", language := "es"
    quote := "actúa con independencia funcional en todo el territorio nacional, con obediencia \
      a la subordinación establecida en la Constitución" }

/-- Ley 160/2022, article 15: the body during an exceptional or disaster situation. -/
def f15 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-15"
    version := "2023-05-10", language := "es"
    quote := "La Fiscalía General de la República, al decretarse las situaciones excepcionales \
      o de desastre, actúa en correspondencia con las disposiciones normativas dictadas al \
      efecto." }

/-- Ley 160/2022, article 21: the Fiscal General is the head of the body. -/
def f21 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-21"
    version := "2023-05-10", language := "es"
    quote := "El Fiscal General de la República es la máxima autoridad de la Fiscalía General \
      de la República" }

/-- Ley 160/2022, article 22.1: who elects and revokes the Fiscal General, and on whose proposal. -/
def f22 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-22"
    version := "2023-05-10", language := "es"
    quote := "El Fiscal General de la República se elige, revoca o sustituye por la Asamblea \
      Nacional del Poder Popular, a propuesta del Presidente de la República." }

/-- Ley 160/2022, article 72.1: how prosecutors leave office, with no end of a term among the
causes. -/
def f72 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-72"
    version := "2023-05-10", language := "es"
    quote := "Los fiscales cesan en el ejercicio de sus funciones por: a) Revocación por la \
      Asamblea Nacional del Poder Popular, en el caso del Fiscal General de la República y de \
      los vicefiscales generales; b) aplicación de medidas disciplinarias que implican la \
      pérdida del cargo de fiscal; c) renuncia; d) pérdida de los requisitos establecidos en el \
      Artículo 60, incisos c) y d), de esta Ley; e) pérdida de competencias para el desempeño; \
      f) pasar a desempeñar otras funciones; g) jubilación; y h) fallecimiento." }

/-- Ley 160/2022, article 115.2: the relations of the body with the Assembly and the Consejo de
Estado. -/
def f115 : Cite :=
  { source := "CU", provision := "goc-2023-56-o5/articulo-115"
    version := "2023-05-10", language := "es"
    quote := "Mantiene relaciones de trabajo con la Asamblea Nacional del Poder Popular, el \
      Consejo de Estado, Consejo de Ministros, Primer Ministro, y los demás órganos y \
      organismos del Estado, al igual que con otras organizaciones, instituciones y \
      entidades nacionales, en el ámbito de sus respectivas funciones, de conformidad con \
      lo establecido en la Constitución y en las leyes, para la consecución de objetivos \
      comunes, con apego al principio de independencia funcional." }

/-- Reglamento of the Ley 160/2022, article 3.1: the Fiscal General receives and carries out
indications of the President of the Republic. -/
def q3 : Cite :=
  { source := "CU", provision := "goc-2023-871-o100/articulo-3"
    version := "2023-10-19", language := "es"
    quote := "El Fiscal General de la República, además de sus atribuciones, recibe y \
      cumple indicaciones del Presidente de la República, conforme a lo establecido en la \
      Constitución de la República y la ley." }

/-- Reglamento of the Ley 160/2022, article 27 b): whose indications the work goals of the Fiscalía
General follow. -/
def q27 : Cite :=
  { source := "CU", provision := "goc-2023-871-o100/articulo-27"
    version := "2023-10-19", language := "es"
    quote := "proponer los objetivos de trabajo y controlar su cumplimiento, en \
      correspondencia con las indicaciones del Presidente de la República y del Fiscal \
      General de la República y la ley" }

/-- Reglamento of the Ley 160/2022, article 96: who revokes the Fiscal General, when, and on whose
proposal. -/
def q96 : Cite :=
  { source := "CU", provision := "goc-2023-871-o100/articulo-96"
    version := "2023-10-19", language := "es"
    quote := "El Fiscal General de la República puede ser revocado en el cargo en cualquier \
      momento por la Asamblea Nacional del Poder Popular a propuesta del Presidente de la \
      República" }

/-- Reglamento of the Ley 160/2022, article 208: the recommendations of the Assembly and the
indications of the President of the Republic. -/
def q208 : Cite :=
  { source := "CU", provision := "goc-2023-871-o100/articulo-208"
    version := "2023-10-19", language := "es"
    quote := "El cumplimiento de las recomendaciones realizadas por la Asamblea Nacional \
      del Poder Popular y las indicaciones del Presidente de la República en ocasión de la \
      rendición de cuenta" }

/-- The Reglamento of the Fiscalía before the one of 1998, which the mirror does not hold. -/
def reglamento1978 : Blocker :=
  .gap "the Reglamento of the Fiscalía General de la República of 24 March 1978, which the final \
    provision of the Reglamento of the Ley No. 83 repeals, and any before it, so far as each \
    was in force from 12 August 1977 to 17 December 1998: whether it says who may instruct \
    the Fiscal General, in general or in a particular case, and which the text mirror does \
    not hold"

/-- Whether the Consejo de Estado elects between the Assembly's sessions, until the reform of 1992.
-/
def councilElects1977 : Blocker :=
  .human k87 "la representa entre uno y otro período de sesiones"
    "Whether the Consejo de Estado could elect the Fiscal General between two sessions of the \
    National Assembly. On one reading only the Assembly elects: articles 73 n) and 132 of the \
    Constitution of 1976, by the numbers it then had, and article 119 of the Ley No. 4 of 1977 \
    name it alone, and article 88 of that Constitution, which lists the powers of the council, \
    has it replace ministers between sessions and names no election of a prosecutor. On the other \
    the council elects in its place: article 87 has it represent the Assembly between sessions, \
    and article 88 q) adds the powers that the Constitution and the laws give it or that the \
    Assembly entrusts to it. It acted so on this office in 2010 and 2018, under the same words. \
    No agreement of it on this office or its deputies was found for the days before 13 July 1992. \
    That the president of the council proposes is not in doubt."

/-- The same, from the reform of 1992 to the Ley No. 83. -/
def councilElects1992 : Blocker :=
  .human e89 "la representa entre uno y otro período de sesiones"
    "Whether the Consejo de Estado could elect the Fiscal General between two sessions of the \
    National Assembly. On one reading only the Assembly elects: articles 75 n) and 129 of the \
    Constitution of 1976 and article 119 of the Ley No. 4 of 1977 name it alone, and article 90 \
    of that Constitution, which lists the powers of the council, has it replace ministers between \
    sessions and names no election of a prosecutor. On the other the council elects in its place: \
    article 89 has it represent the Assembly between sessions, and article 90 q) adds the powers \
    that the Constitution and the laws give it or that the Assembly entrusts to it. It acted so \
    on this office in 2010 and 2018, under the same words. For the days before 1998 only its \
    agreements on Vice Fiscales Generales, of 1995 and 1997, point the same way. That the \
    president of the council proposes is not in doubt."

/-- The same, from the Ley No. 83 to the Constitution of 2019. -/
def councilElects : Blocker :=
  .human e89 "la representa entre uno y otro período de sesiones"
    "Whether the Consejo de Estado could elect the Fiscal General between two sessions of the \
    National Assembly. On one reading only the Assembly elects: articles 75 n) and 129 of the \
    Constitution of 1976 and article 29.1 of the Ley No. 83 name it alone, article 90 of that \
    Constitution, which lists the powers of the council, has it replace ministers between \
    sessions and names no election of a prosecutor, and article 39.1 of that law has the council \
    act for the Assembly on a resignation alone. On the other the council elects in its place: \
    article 89 has it represent the Assembly between sessions, and article 90 q) adds the powers \
    that the Constitution and the laws give it or that the Assembly entrusts to it. It acted so: \
    by agreements of 22 March 2010 and 14 July 2018, on the proposal of its president, it named a \
    Fiscal General. They invoke the powers conferred on it and name no article. For the years \
    before 2010 only its agreements on Vice Fiscales Generales point the same way. That the \
    president of the council proposes is not in doubt."

/-- Whether the Assembly had to approve what the council elected, until the reform of 1992. -/
def councilReports1977 : Blocker :=
  .human k72account "le rinde cuenta de todas sus actividades"
    "Whether the National Assembly had to approve afterwards the election of the Fiscal General \
    by the Consejo de Estado, if that council could elect. On one reading an account is enough: \
    article 72 of the Constitution of 1976, by the number it then had, has the council give the \
    Assembly account of all it does, and no text held asks for a ratification. On the other the \
    council only acts for the Assembly until it meets, and the election, which articles 73 n) and \
    132 give to the Assembly, needs its approval to stand."

/-- The same, from the reform of 1992 to the Assembly's Reglamento of 1996. -/
def councilReports1992 : Blocker :=
  .human e74account "le rinde cuenta de todas sus actividades"
    "Whether the National Assembly had to approve afterwards the election of the Fiscal General \
    by the Consejo de Estado, if that council could elect. On one reading an account is enough: \
    article 74 of the Constitution of 1976 has the council give the Assembly account of all it \
    does, and no text held asks for a ratification. On the other the council only acts for the \
    Assembly until it meets, and the election, which articles 75 n) and 129 give to the Assembly, \
    needs its approval to stand."

/-- The same, from that Reglamento to the Constitution of 2019. -/
def councilReports : Blocker :=
  .human r97 "dará cuenta de los decretos-leyes y acuerdos adoptados"
    "Whether the National Assembly had to approve afterwards the election of the Fiscal General \
    by the Consejo de Estado, if that council could elect. On one reading a report is enough: \
    article 97 of the Reglamento of the Assembly of 1996 has the council report the agreements it \
    adopted at each session, and no text asks for a ratification. On the other the council only \
    acts for the Assembly until it meets, and the election, which articles 75 n) and 129 of the \
    Constitution of 1976 give to the Assembly, needs its approval to stand."

/-- The Assembly's rules before those of 1996, on what the council elected. -/
def reportRules : Blocker :=
  .gap "the Reglamento of the National Assembly of 5 August 1982 and its agreement III-60 of 22 \
    December 1988, which the final provision of the Reglamento of 1996 repeals, and any \
    Reglamento before them, so far as each was in force from 12 August 1977 to 26 December 1996: \
    whether the Assembly approved what the Consejo de Estado did between its sessions or only \
    heard its account, and which the text mirror does not hold"

/-- Whether the Consejo de Estado revokes between the Assembly's sessions, until the reform of
1992. -/
def councilRevokes1977 : Blocker :=
  .human k132 "pueden ser revocados por la Asamblea Nacional del Poder Popular"
    "Whether the Consejo de Estado could revoke the Fiscal General between two sessions of the \
    National Assembly. On one reading the Assembly alone revokes: this article and article 73 o) \
    of the Constitution of 1976, by the numbers it then had, and article 126 of the Ley No. 4 of \
    1977 name it alone, and article 88 of that Constitution, which lists the powers of the \
    council, names no revocation of a prosecutor. On the other the council revokes in its place: \
    article 87 has it represent the Assembly between sessions, and article 88 q) adds the powers \
    that the Constitution and the laws give it or that the Assembly entrusts to it. It freed the \
    holders of this office in 2010 and 2018, under the same words. The Assembly's own power is \
    not in doubt: it may revoke at any time, on the proposal of the president of the council, by \
    more than half of the votes cast, with more than half of its members present."

/-- The same, from the reform of 1992 to the Ley No. 83. -/
def councilRevokes1992 : Blocker :=
  .human e129 "pueden ser revocados por la Asamblea Nacional del Poder Popular"
    "Whether the Consejo de Estado could revoke the Fiscal General between two sessions of the \
    National Assembly. On one reading the Assembly alone revokes: this article, number 129 in the \
    print since 1992, article 75 o) of the Constitution of 1976 and article 126 of the Ley No. 4 \
    of 1977 name it alone, and article 90 of that Constitution, which lists the powers of the \
    council, names no revocation of a prosecutor. On the other the council revokes in its place: \
    article 89 has it represent the Assembly between sessions, and article 90 q) adds the powers \
    that the Constitution and the laws give it or that the Assembly entrusts to it. It freed a \
    Vice Fiscal General in 1995, and the holders of this office in 2010 and 2018, under the same \
    words. The Assembly's own power is not in doubt: it may revoke at any time, on the proposal \
    of the president of the council, by more than half of the votes cast, with more than half of \
    its members present."

/-- The same, from the Ley No. 83 to the Constitution of 2019. -/
def councilRevokes : Blocker :=
  .human e129 "pueden ser revocados por la Asamblea Nacional del Poder Popular"
    "Whether the Consejo de Estado could revoke the Fiscal General between two sessions of the \
    National Assembly. On one reading the Assembly alone revokes: this article, number 129 in the \
    print since 1992, article 75 o) of the Constitution of 1976 and article 35 of the Ley No. 83 \
    name it alone, article 90 of that Constitution, which lists the powers of the council, names \
    no revocation of a prosecutor, and article 39.1 of that law has the council act for the \
    Assembly on a resignation alone. On the other the council revokes in its place: article 89 \
    has it represent the Assembly between sessions, and article 90 q) adds the powers that the \
    Constitution and the laws give it or that the Assembly entrusts to it. It freed the holder of \
    this office by agreements of 22 March 2010, for health reasons, and 14 July 2018, on the \
    proposal of its president. They name no article, and do not say that the holder had resigned \
    or was revoked. The Assembly's own power is not in doubt: it may revoke at any time, on the \
    proposal of the president of the council, by more than half of the votes cast, with more than \
    half of its members present."

/-- The Assembly's rules before those of 1996, on instructions. -/
def assemblyRules : Blocker :=
  .gap "the Reglamento of the National Assembly of 5 August 1982 and its agreement III-60 of 22 \
    December 1988, which the final provision of the Reglamento of 1996 repeals, and any \
    Reglamento before them, so far as each was in force from 12 August 1977 to 26 December \
    1996: whether it has the Assembly instruct the Fiscal General beside the Consejo de \
    Estado, in general or in a particular case, and which the text mirror does not hold"

/-- How long a holder serves who was elected for five years and was in office when the Ley No. 83
came into force. -/
def keptTerm : Blocker :=
  .human l1special "continúan en el ejercicio de sus cargos sin necesidad de nueva ratificación"
    "How long a Fiscal General serves who was in office on 1 January 1998. Article 120 of the Ley \
    No. 4 of 1977 had the Fiscal General elected for a period of five years. The Ley No. 83 \
    repeals that article, sets no term, and has those in office go on without a new ratification. \
    On one reading the five years still run from the election: the provision spares the holder a \
    new act because the law changed, and does not say that the period of the election is longer. \
    They would then end during 2002 at the latest. On the other the holder goes on with no term, \
    as one elected under the Ley No. 83: article 34 lists how prosecutors leave office, and the \
    end of a term is not among the causes."

/-- Whether the instructions of the Consejo de Estado reach a particular case, before the reform of
1992. -/
def singleCase1977 : Blocker :=
  .human k88 "impartir instrucciones a la Fiscalía General de la República"
    "Whether the direct instructions that the Fiscal General receives from the Consejo de Estado \
    may concern a particular case. On one reading they may: article 88 i) of the Constitution of \
    1976, by the number it then had, has that council give the Fiscalía instructions with no \
    limit, just after article 88 h) has it give the courts instructions of a general character, \
    and article 108 of the Ley No. 4 of 1977 calls them of obligatory fulfilment and sets no \
    limit either. On the other the words settle only who instructs and that the instructions \
    bind, and do not say that a prosecution may be ordered or stopped."

/-- The same, from the reform of 1992 to the Ley No. 83. -/
def singleCase1992 : Blocker :=
  .human e90 "impartir instrucciones a la Fiscalía General de la República"
    "Whether the direct instructions that the Fiscal General receives from the Consejo de Estado \
    may concern a particular case. On one reading they may: article 90 i) of the Constitution of \
    1976 has that council give the Fiscalía instructions with no limit, just after article 90 h) \
    has it give the courts instructions of a general character, and article 108 of the Ley No. 4 \
    of 1977 calls them of obligatory fulfilment and sets no limit either. On the other the words \
    settle only who instructs and that the instructions bind, and do not say that a prosecution \
    may be ordered or stopped."

/-- Whether the instructions of the Constitution of 1976 and the Ley No. 83 reach a particular case.
-/
def singleCase : Blocker :=
  .human e90 "impartir instrucciones a la Fiscalía General de la República"
    "Whether the direct instructions that the Fiscal General receives from the Consejo de \
    Estado may concern a particular case. On one reading they may: article 90 i) of the \
    Constitution of 1976 has that council give the Fiscalía instructions with no limit, just \
    after article 90 h) has it give the courts instructions of a general character, and \
    article 2.2 of the Ley No. 83 sets no limit either. On the other the words settle only \
    who instructs, and do not say that a prosecution may be ordered or stopped."

/-- Whether the National Assembly instructs the Fiscal General too, from the Reglamento of 1996 to
the Ley No. 83. -/
def assembly1996 : Blocker :=
  .human r100 "acuerdos o instrucciones que la Asamblea Nacional o el Consejo de Estado"
    "Whether the National Assembly may instruct the Fiscal General beside the Consejo de Estado, \
    whose instructions articles 90 i) and 128 of the Constitution of 1976 and article 108 of the \
    Ley No. 4 of 1977 name. Article 100 of the Reglamento of 1996 has the Fiscalía account for \
    the agreements or instructions that the Assembly or that council gave it. On one reading both \
    bodies may give instructions, which fits article 128 of that Constitution and article 108 of \
    that law, under which the Fiscalía is subordinate to both. On the other the agreements are \
    the Assembly's and the instructions the council's, which fits the articles that name the \
    council alone, and article 75 of that Constitution, whose list of the Assembly's powers has \
    no instructions to the Fiscalía. Nor does article 100 say whether an instruction may concern \
    a particular case."

/-- Whether the National Assembly instructs the Fiscal General too, before the Reglamento of the Ley
No. 83. -/
def assembly1998 : Blocker :=
  .human r100 "acuerdos o instrucciones que la Asamblea Nacional o el Consejo de Estado"
    "Whether the National Assembly may instruct the Fiscal General beside the Consejo de \
    Estado, whose instructions articles 90 i) and 128 of the Constitution of 1976 and article \
    2.2 of the Ley No. 83 name. Article 100 of the Reglamento of 1996 has the Fiscalía \
    account for the agreements or instructions that the Assembly or that council gave it. On \
    one reading both bodies may give instructions, which fits article 128 of that \
    Constitution and article 2.1 of the Ley No. 83, under which the Fiscalía is subordinate \
    to both. On the other the agreements are the Assembly's and the instructions the \
    council's, which fits the articles that name the council alone, and article 75 of that \
    Constitution, whose list of the Assembly's powers has no instructions to the Fiscalía. \
    Nor does article 100 say whether an instruction may concern a particular case."

/-- The same, since the Reglamento of the Ley No. 83. -/
def assemblySince1998 : Blocker :=
  .human r100 "acuerdos o instrucciones que la Asamblea Nacional o el Consejo de Estado"
    "Whether the National Assembly may instruct the Fiscal General beside the Consejo de \
    Estado, whose instructions articles 90 i) and 128 of the Constitution of 1976 and article \
    2.2 of the Ley No. 83 name. Article 100 of the Reglamento of 1996 has the Fiscalía \
    account for the agreements or instructions that the Assembly or that council gave it. On \
    one reading both bodies may give instructions, which fits article 128 of that \
    Constitution and article 2.1 of the Ley No. 83, under which the Fiscalía is subordinate \
    to both. On the other the agreements are the Assembly's and the instructions the \
    council's, which fits the articles that name the council alone, articles 17 b) and 22 of \
    the Reglamento of that law, where it is the only one named from outside the Fiscalía, and \
    article 75 of that Constitution, whose list of the Assembly's powers has no instructions \
    to the Fiscalía. Nor does article 100 say whether an instruction may concern a particular \
    case."

/-- The same, from the Constitution to the Ley No. 131/2019. -/
def assembly2019 : Blocker :=
  .human r100 "acuerdos o instrucciones que la Asamblea Nacional o el Consejo de Estado"
    "Whether the National Assembly may instruct the Fiscal General. Article 100 of the \
    Reglamento of 1996, in force until 15 January 2020, has the Fiscalía account for the \
    agreements or instructions that the Assembly or the Consejo de Estado gave it. On one \
    reading both bodies may give instructions. On another the agreements are the Assembly's and \
    the instructions the council's. On a third neither may any more: article 157 of the \
    Constitution puts the Fiscalía under the President of the Republic, with functional \
    independence, and article 100 only has it account for what it was given. Nor does article \
    100 say whether an instruction may concern a particular case."

/-- Whether instructions reach a particular case, from the Reglamento of the Ley No. 83 to the
Constitution of 2019. -/
def singleCaseSince1998 : Blocker :=
  .human m51 "sólo por indicación o con autorización del Consejo de Estado o de Ministros"
    "Whether instructions to the Fiscal General may concern a particular case, and from whom. \
    Article 90 i) of the Constitution of 1976 and article 2.2 of the Ley No. 83 set no limit \
    to the instructions of the Consejo de Estado, while article 90 h) of that Constitution \
    has that council give the courts instructions of a general character. Article 22 of the \
    Reglamento of that law has the work in criminal matters follow that council's \
    instructions, and article 51 has the central bodies of the State checked only on the \
    indication or with the authorization of the Consejo de Estado or the Consejo de \
    Ministros. On one reading these reach a particular case, and article 51 lets either \
    council order one check. On the other they do not: the first two settle only who \
    instructs, article 22 is about how the work is directed and controlled as a whole, \
    article 51 sets a condition for checks of legality, which are not prosecutions, and no \
    text says that a prosecution may be ordered or stopped by an instruction."

/-- The same, from the Constitution of 2019 to the Ley 160/2022. -/
def singleCaseSince2019 : Blocker :=
  .human m51 "sólo por indicación o con autorización del Consejo de Estado o de Ministros"
    "Whether instructions to the Fiscal General may concern a particular case, and from whom. \
    Article 2.2 of the Ley No. 83 sets no limit to the direct instructions of the Consejo de \
    Estado, article 22 of its Reglamento has the work in criminal matters follow that \
    council's instructions, and article 51 has the central bodies of the State checked only \
    on the indication or with the authorization of the Consejo de Estado or the Consejo de \
    Ministros. On one reading these reach a particular case, and article 51 lets either \
    council order one check. On the other they do not: article 22 is about how the work is \
    directed and controlled as a whole, article 51 sets a condition for checks of legality, \
    which are not prosecutions, and no text says that a prosecution may be ordered or stopped \
    by an instruction."

/-- Who instructs the Fiscal General, from the Constitution to the Ley No. 136/2020. -/
def instruct2019 : Blocker :=
  .human c157 "con independencia funcional, subordinada al Presidente de la República"
    "Who may instruct the Fiscal General. Article 2.2 of the Ley No. 83, which no text held \
    repeals before 10 May 2023, has the Consejo de Estado do so, and articles 17 b) and 22 of \
    its Reglamento speak of that council's instructions. But that law was written for a body \
    under that council, and article 157 of the Constitution puts the body under the President \
    of the Republic. On one reading the council still instructs. On another its power passed, \
    with the subordination, to the President of the Republic. On a third no one outside the \
    body instructs, since the article gives it functional independence and names no \
    instructions."

/-- The same, from the Ley No. 136/2020 to the Ley 160/2022. -/
def instruct2020 : Blocker :=
  .human p106 "puede interesar del Fiscal General de la República la adopción de acciones"
    "Who may instruct the Fiscal General. Article 2.2 of the Ley No. 83, which no text held \
    repeals before 10 May 2023, has the Consejo de Estado do so, and articles 17 b) and 22 of \
    its Reglamento speak of that council's instructions, but article 157 of the Constitution \
    puts the body under the President of the Republic, with functional independence. On one \
    reading the council still instructs. On another the President of the Republic does: article \
    105.2 of the Ley No. 136/2020 repeats the subordination, and article 24 f) lets the \
    President give instructions within the limits of the office's powers. On a third no one \
    outside the body does, since article 106 lets the President only ask the Fiscal General for \
    action."

/-- The same, from the Ley 160/2022 to its Reglamento. -/
def instruct2023 : Blocker :=
  .human f10 "con obediencia a la subordinación establecida en la Constitución"
    "Whether the President of the Republic may instruct the Fiscal General, in general or in a \
    particular case. On one reading the President may: the body is subordinate to the \
    President, article 10 d) of the Ley 160 has it obey that subordination, and article 24 f) \
    of the Ley No. 136/2020 lets the President give instructions within the limits of the \
    office's powers. On the other the President may not: the same articles give the body \
    functional independence, article 106 of the Ley No. 136 lets the President only ask for \
    action, and the Ley 160 names no instructions from outside, while article 9 of the Ley \
    158/2022 has the Contralor General receive them from the President."

/-- Whether the Assembly instructs the Fiscal General, from the Ley No. 131/2019 to the Ley
160/2022. -/
def assembly2020 : Blocker :=
  .human n227 "indicaciones y recomendaciones que les imparte y el control de su cumplimiento"
    "Whether the National Assembly may instruct the Fiscal General, and the Consejo de Estado \
    by the same words. Article 227 c) of the Ley No. 131/2019 has the Assembly's relations \
    with the institutions of article 226 run through indications and recommendations that it \
    gives them, and the control of whether they are carried out, and article 312 has the \
    Consejo de Estado's relations with the state institutions run in the same way. Article \
    226 speaks of other state institutions and does not name the Fiscalía. On one reading the \
    Fiscalía is one of them: it accounts to the Assembly under articles 182 and 184 of that \
    law, and article 205 has the Assembly control whether the organs of the State carry out \
    the indications that the higher organs gave them. On the other it is not: article 156 of \
    the Constitution calls it an organ of the State, article 157 puts it under the President \
    of the Republic, with functional independence, and article 226 speaks of work, \
    coordination and cooperation. Nor does article 227 say whether an indication may concern \
    a particular case."

/-- The same, from the Ley 160/2022 to its Reglamento. -/
def assembly2023 : Blocker :=
  .human n227 "indicaciones y recomendaciones que les imparte y el control de su cumplimiento"
    "Whether the National Assembly may instruct the Fiscal General, and the Consejo de Estado \
    by the same words. Article 227 c) of the Ley No. 131/2019 has the Assembly's relations \
    with the institutions of article 226 run through indications and recommendations that it \
    gives them, and the control of whether they are carried out, and article 312 has the \
    Consejo de Estado's relations with the state institutions run in the same way. Article \
    226 speaks of other state institutions and does not name the Fiscalía. On one reading the \
    Fiscalía is one of them: it accounts to the Assembly under articles 182 and 184 of that \
    law, and article 205 has the Assembly control whether the organs of the State carry out \
    the indications that the higher organs gave them. On the other it is not: article 156 of \
    the Constitution calls it an organ of the State, article 157 puts it under the President \
    of the Republic, with functional independence, and article 226 speaks of work, \
    coordination and cooperation. Article 115.2 of the Ley 160 can be read either way: it \
    gives the Fiscalía relations of work with both bodies, in accordance with the laws, and \
    with functional independence. Nor does article 227 say whether an indication may concern \
    a particular case."

/-- Whether the Assembly instructs the Fiscal General beside the President of the Republic, since
the Reglamento of the Ley 160/2022. -/
def assembly679 : Blocker :=
  .human n227 "indicaciones y recomendaciones que les imparte y el control de su cumplimiento"
    "Whether the National Assembly may instruct the Fiscal General too, and the Consejo de \
    Estado by the same words. On either reading the President of the Republic gives general \
    instructions on an ordinary day, since article 3.1 of the Reglamento of the Ley 160 has \
    the Fiscal General receive and carry out the President's indications: the open point is \
    whether the President does so alone. Article 227 c) of the Ley No. 131/2019 has the \
    Assembly's relations with the institutions of article 226 run through indications and \
    recommendations that it gives them, and the control of whether they are carried out, and \
    article 312 has the Consejo de Estado's relations with the state institutions run in the \
    same way. Article 226 speaks of other state institutions and does not name the Fiscalía. \
    On one reading the Fiscalía is one of them: it accounts to the Assembly under articles \
    182 and 184 of that law, and article 205 has the Assembly control whether the organs of \
    the State carry out the indications that the higher organs gave them. On the other it is \
    not: article 156 of the Constitution calls it an organ of the State, article 157 puts it \
    under the President of the Republic, with functional independence, article 226 speaks of \
    work, coordination and cooperation, and articles 207.2 and 208 of the Reglamento speak of \
    the Assembly's recommendations beside the President's indications. Article 115.2 of the \
    Ley 160 can be read either way: it gives the Fiscalía relations of work with both bodies, \
    in accordance with the laws, and with functional independence. Nor does article 227 say \
    whether an indication may concern a particular case."

/-- Whether instructions reach a particular case, since the Reglamento of the Ley 160/2022. -/
def singleCase679 : Blocker :=
  .human q3 "recibe y cumple indicaciones del Presidente de la República"
    "Whether the President of the Republic may instruct the Fiscal General in a particular \
    case. Article 3.1 of the Reglamento of the Ley 160 has the Fiscal General receive and \
    carry out the President's indications, in accordance with the Constitution and the law, \
    and does not say what they may be about. On one reading they reach a particular case: the \
    article sets no such limit, the body is subordinate to the President, and article 34.1 of \
    the Ley 160 uses the same words, \"recibe y cumple indicaciones\", for the chief \
    prosecutors of the municipalities under their superiors in the body. On the other they do \
    not: article 157 of the Constitution and articles 2.1 and 10 d) of the Ley 160 give the \
    body functional independence, article 106 of the Ley No. 136/2020 lets the President only \
    ask for action, article 31.1 of the Ley 160 has the chief prosecutors of the provinces \
    carry out \"indicaciones directas\" of the Fiscal General, while article 3.1 of the \
    Reglamento does not say \"directas\" of the President's, and article 27 b) of the \
    Reglamento ties the indications to the work goals of the body. No text held says that a \
    prosecution may be ordered or stopped by an instruction."

/-- The head and the instructions in a war or an emergency, from the reform of 1992 to the Ley No.
75. -/
def situation1992 : Blocker :=
  .human e101 "dirigir el país en las condiciones de estado de guerra"
    "Who proposes, elects, confirms and removes the Fiscal General in a state of war, a war, a \
    general mobilisation or a state of emergency, and who gives instructions. Article 101 of the \
    Constitution of 1976 has the Consejo de Defensa Nacional then direct the country, and leaves \
    its functions to the law. It does not name the Fiscalía. The choice of its head can be read \
    to be set in the same way, or as left with those whom articles 75 and 129 of that \
    Constitution and articles 119 and 126 of the Ley No. 4 of 1977 name. Nor does any text say \
    whether that council's instructions would take the place of those of the Consejo de Estado or \
    stand beside them, or whether they may concern a particular case."

/-- The same, from the Ley No. 75 to the Ley No. 83. -/
def situation1995 : Blocker :=
  .human d13 "conforme a lo establecido en la referida legislación especial"
    "Who proposes, elects, confirms and removes the Fiscal General during an exceptional \
    situation, and who gives instructions. Article 101 of the Constitution of 1976 has the \
    Consejo de Defensa Nacional then direct the country, and article 13 of the Ley No. 75 has the \
    Fiscalía organised and run by the special legislation and by the provisions that council \
    adopts. Neither names the choice of its head, which can be read to be set in the same way, or \
    as left with those whom articles 75 and 129 of that Constitution and articles 119 and 126 of \
    the Ley No. 4 of 1977 name. Nor does any text say whether that council's instructions would \
    take the place of those of the Consejo de Estado or stand beside them, or whether they may \
    concern a particular case."

/-- The head and the instructions during an exceptional situation, until the Constitution of 2019.
-/
def situation : Blocker :=
  .human l9 "las indicaciones que sean emitidas por el Consejo de Defensa Nacional"
    "Who proposes, elects, confirms and removes the Fiscal General during an exceptional \
    situation, and who gives instructions. Article 101 of the Constitution of 1976 has the \
    Consejo de Defensa Nacional direct the country in a war or an emergency, and leaves its \
    functions to the law. The Ley No. 75, the special legislation and the indications of that \
    council then set the missions, structure, staff, organisation and functions of the body. \
    Neither names the choice of its head: it can be read as a part of the organisation, set \
    in the same way, or as left with those whom articles 75 and 129 of that Constitution and \
    articles 29.1 and 35 of the Ley No. 83 name. Nor does any text say whether those \
    indications take the place of the instructions of the Consejo de Estado or stand beside \
    them, or whether they may concern a particular case."

/-- The same, under the Constitution. -/
def situation2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and removes the Fiscal General during an \
    exceptional or disaster situation, on whose proposal, and whether it gives instructions. To \
    elect and revoke the head is a power of the National Assembly, and that council takes on \
    the powers of the organs of the State, all but the constituent one. But article 158 names \
    the Assembly and the Consejo de Estado alone, so the election can also be read to wait \
    until the situation ends. Article 9.5 of the Ley No. 83 has the council's indications set \
    the functions of the body, and does not say whether they may concern a particular case."

/-- The same, since the Ley No. 131/2019. -/
def situation2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and removes the Fiscal General during an \
    exceptional or disaster situation, on whose proposal, and whether it gives instructions. \
    The National Assembly and the Consejo de Estado cease their functions, and that council \
    takes them on. But article 158 of the Constitution names the Assembly and the Consejo de \
    Estado alone, so the election can also be read to wait until the situation ends. Article \
    9.5 of the Ley No. 83 has the council's indications set the functions of the body, and does \
    not say whether they may concern a particular case."

/-- The same, since the Ley 160/2022. -/
def situation2023 : Blocker :=
  .human f15 "actúa en correspondencia con las disposiciones normativas dictadas al efecto"
    "Whether the Consejo de Defensa Nacional elects and removes the Fiscal General during an \
    exceptional or disaster situation, on whose proposal, and whether it gives instructions. \
    The body then acts by the rules issued for the situation, and article 236.1 of the Ley No. \
    131/2019 has that council take on the functions of the National Assembly and the Consejo de \
    Estado. But neither names the choice of the Fiscal General or any instructions, and article \
    22.1 of the Ley 160 names the Assembly alone, so the election can also be read to wait \
    until the situation ends."

/-- Who instructs the Fiscal General during such a situation, since the Reglamento of the Ley
160/2022. -/
def situation679 : Blocker :=
  .human f15 "actúa en correspondencia con las disposiciones normativas dictadas al efecto"
    "Who instructs the Fiscal General during an exceptional or disaster situation, in general \
    or in a particular case. The body then acts by the rules issued for the situation, and \
    article 218 of the Constitution has the Consejo de Defensa Nacional take on the powers of \
    the organs of the State. On one reading the Fiscal General still carries out the \
    indications of the President of the Republic, as article 3.1 of the Reglamento of the Ley \
    160 says with no exception. On the other that council gives the instructions, in the \
    President's place or beside the President. The Reglamento names neither these situations \
    nor that council."

/-- The rules for a war or an emergency before the reform of 1992, which the mirror does not hold.
-/
def specialRules1977 : Blocker :=
  .gap "any law on a war, a general mobilisation or an emergency in force from 12 August 1977 to \
    12 July 1992, among them the Leyes No. 1255 of 1973 and No. 1316 and No. 1317 of 1976, which \
    the second final provision of the Ley No. 75 of 1994 repeals: whether it says who proposes, \
    elects, removes and instructs the Fiscal General during such a situation, on which the \
    Constitution of 1976 as it then stood and the Ley No. 4 of 1977 say nothing, and which the \
    text mirror does not hold"

/-- The law on such situations before the Ley No. 75, which the mirror does not hold. -/
def specialRules1992 : Blocker :=
  .gap "the law that regulated the organisation and functions of the Consejo de Defensa \
    Nacional, which article 101 of the Constitution of 1976 calls for, and the one on the \
    state of emergency, which its article 67 calls for, so far as each was in force from 13 \
    July 1992 to 23 February 1995: whether they say who proposes, elects, removes and \
    instructs the Fiscal General during such a situation, and which the text mirror does not \
    hold"

/-- The special legislation that the mirror does not hold, until the Constitution of 2019. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De \
    la Defensa Nacional, has the Consejo de Estado approve, and any other special \
    legislation for exceptional situations that article 13 of that law refers to, so far as \
    each was in force from 24 February 1995 to 9 April 2019: whether they say who proposes, \
    elects, removes and instructs the Fiscal General during such a situation, and which the \
    text mirror does not hold"

/-- The special legislation that the mirror does not hold, since the Constitution of 2019. -/
def specialRules2019 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De \
    la Defensa Nacional, has the Consejo de Estado approve, and the laws on the exceptional \
    situations and on the situations of disaster that articles 222 and 223 of the Constitution \
    call for, so far as each is in force on or after 10 April 2019 and is not the Ley No. 75: \
    whether they say who proposes, elects, removes and instructs the Fiscal General during such \
    a situation, and which the text mirror does not hold"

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

/-- The head of state proposes: until 9 April 2019 the president of the Consejo de Estado, and then
the President of the Republic. -/
def presidentMoves : Step := .initiative [.actor .headOfState]

/-- Five years from the election, by the law that the Constitution of 1976 left it to until 1992. -/
def fiveYears1977 : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [k132, a120]

/-- Five years from the election. -/
def fiveYears : Outcome Tenure :=
  .determined { term := some { count := 5, unit := .year } } [a120]

/-- Whether the Consejo de Estado elected the holder, between two sessions of the Assembly. -/
def councilChose : Local → Bool := fun l =>
  l.holder == .byCouncil || l.holder == .keptByCouncil

/-- Whether the holder was in office on 1 January 1998, under the Ley No. 4. -/
def keptOn : Local → Bool := fun l =>
  l.holder == .keptSince1992 || l.holder == .keptBefore1992 || l.holder == .keptByCouncil

/-- The Fiscal General under the Ley No. 4 and the Constitution of 1976 as first made, by who
elected. -/
def elected1977 : Local → Appointment := fun l =>
  { nominate := .determined (.only [.actor .headOfState]) [a119, k72]
    appoint :=
      if councilChose l then .undetermined [councilElects1977]
      else .determined [.elect .legislature] [k73, k132, a119]
    confirm :=
      if councilChose l then .undetermined [councilReports1977, reportRules]
      else .determined [] [k132, a119]
    term := fiveYears1977
    remove := .undetermined [councilRevokes1977] }

/-- The Fiscal General under the Ley No. 4 and the Constitution as reformed in 1992, by the day of
the election and who elected. -/
def elected1992 : Local → Appointment := fun l =>
  { nominate :=
      if l.holder == .keptBefore1992 then .determined (.only [.actor .headOfState]) [a119, k72]
      else .determined (.only [.actor .headOfState]) [a119, e74]
    appoint :=
      if councilChose l then .undetermined [councilElects1992]
      else if l.holder == .keptBefore1992 then .determined [.elect .legislature] [k73, k132, a119]
      else .determined [.elect .legislature] [e75, e129, a119]
    confirm :=
      if councilChose l then .undetermined [councilReports1992, reportRules]
      else if l.holder == .keptBefore1992 then .determined [] [k132, a119]
      else .determined [] [e129, a119]
    term := fiveYears
    remove := .undetermined [councilRevokes1992] }

/-- The same, since the Assembly's Reglamento of 1996. -/
def elected1996 : Local → Appointment := fun l =>
  { nominate :=
      if l.holder == .keptBefore1992 then .determined (.only [.actor .headOfState]) [a119, k72]
      else .determined (.only [.actor .headOfState]) [a119, e74]
    appoint :=
      if councilChose l then .undetermined [councilElects1992]
      else if l.holder == .keptBefore1992 then .determined [.elect .legislature] [k73, k132, a119]
      else .determined [.elect .legislature] [e75, e129, a119]
    confirm :=
      if councilChose l then .undetermined [councilReports]
      else if l.holder == .keptBefore1992 then .determined [] [k132, a119]
      else .determined [] [e129, a119]
    term := fiveYears
    remove := .undetermined [councilRevokes1992] }

/-- How long the holder serves until the Constitution of 2019: no term for one elected under the
Ley No. 83, and a point for a person for one who was in office on its first day. -/
def term1998 : Local → Outcome Tenure := fun l =>
  if keptOn l then .undetermined [keptTerm]
  else .noRule termSearches1976 [e129, l34]

/-- The same, from the Constitution of 2019 to the Ley 160/2022. -/
def term2019 : Local → Outcome Tenure := fun l =>
  if keptOn l then .undetermined [keptTerm]
  else .noRule termSearches [l34]

/-- The Fiscal General elected under the Ley No. 83, by who elected. -/
def elected1998 : Local → Appointment := fun l =>
  { nominate := .determined (.only [.actor .headOfState]) [l29, e74]
    appoint :=
      if councilChose l then .undetermined [councilElects]
      else .determined [.elect .legislature] [e75, e129, l29]
    confirm :=
      if councilChose l then .undetermined [councilReports]
      else .determined [] [e129, l29]
    term := .noRule termSearches1976 [e129, l34]
    remove := .undetermined [councilRevokes] }

/-- The Fiscal General under the Constitution, with the Ley No. 83. -/
def elected2019 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
    appoint := .determined [.elect .legislature] [c109, c158, c122]
    confirm := .determined [] [c109, c158]
    term := .noRule termSearches [l34]
    remove := .determined [.atWill [presidentMoves, assemblyVote]]
      [c109revoke, c158, c122, c128, c110, c110quorum] }

/-- The Fiscal General since the Ley No. 131/2019 says how the Assembly votes. -/
def elected2020 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
    appoint := .determined [.elect .legislature] [c109, c158, c122, n20, n22]
    confirm := .determined [] [c109, c158]
    term := .noRule termSearches [l34]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [c109revoke, c158, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- The Fiscal General from the Ley 160/2022 to its Reglamento. -/
def elected2023 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [f22, c128, c125]
    appoint := .determined [.elect .legislature] [f22, c109, n20, n22]
    confirm := .determined [] [f22, c109]
    term := .noRule termSearches2023 [f22, f72]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [f22, f72, c109revoke, c158, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- The Fiscal General since the Reglamento of the Ley 160/2022. -/
def elected679 : Appointment :=
  { nominate := .determined (.only [.actor .headOfState]) [f22, c128, c125]
    appoint := .determined [.elect .legislature] [f22, c109, n20, n22]
    confirm := .determined [] [f22, c109]
    term := .noRule termSearches679 [f22, f72]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [f22, f72, q96, c109revoke, c158, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- A Fiscal General in office on 1 January 1998, under the Ley No. 83 alone. -/
def kept1998 : Local → Appointment := fun l =>
  { nominate :=
      if l.holder == .keptBefore1992 then .determined (.only [.actor .headOfState]) [a119, k72]
      else .determined (.only [.actor .headOfState]) [a119, e74]
    appoint :=
      if l.holder == .keptByCouncil then .undetermined [councilElects1992]
      else if l.holder == .keptBefore1992 then .determined [.elect .legislature] [k73, k132, a119]
      else .determined [.elect .legislature] [e75, e129, a119]
    confirm :=
      if l.holder == .keptByCouncil then .undetermined [councilReports1992, reportRules]
      else if l.holder == .keptBefore1992 then .determined [] [k132, a119]
      else .determined [] [e129, a119]
    term := .undetermined [keptTerm]
    remove := .undetermined [councilRevokes] }

/-- A Fiscal General in office since 1 January 1998, under the Constitution. -/
def kept2019 : Local → Appointment := fun l =>
  { nominate :=
      if l.holder == .keptBefore1992 then .determined (.only [.actor .headOfState]) [a119, k72]
      else .determined (.only [.actor .headOfState]) [a119, e74]
    appoint :=
      if l.holder == .keptByCouncil then .undetermined [councilElects1992]
      else if l.holder == .keptBefore1992 then .determined [.elect .legislature] [k73, k132, a119]
      else .determined [.elect .legislature] [e75, e129, a119]
    confirm :=
      if l.holder == .keptByCouncil then .undetermined [councilReports1992, reportRules]
      else if l.holder == .keptBefore1992 then .determined [] [k132, a119]
      else .determined [] [e129, a119]
    term := .undetermined [keptTerm]
    remove := .determined [.atWill [presidentMoves, assemblyVote]]
      [c109revoke, c158, c122, c128, c110, c110quorum] }

/-- A Fiscal General in office since 1 January 1998, since the Ley No. 131/2019. -/
def kept2020 : Local → Appointment := fun l =>
  { nominate :=
      if l.holder == .keptBefore1992 then .determined (.only [.actor .headOfState]) [a119, k72]
      else .determined (.only [.actor .headOfState]) [a119, e74]
    appoint :=
      if l.holder == .keptByCouncil then .undetermined [councilElects1992]
      else if l.holder == .keptBefore1992 then .determined [.elect .legislature] [k73, k132, a119]
      else .determined [.elect .legislature] [e75, e129, a119]
    confirm :=
      if l.holder == .keptByCouncil then .undetermined [councilReports1992, reportRules]
      else if l.holder == .keptBefore1992 then .determined [] [k132, a119]
      else .determined [] [e129, a119]
    term := .undetermined [keptTerm]
    remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
      [c109revoke, c158, c122, c128, n21, n22, n18, n108, c110quorum] }

/-- A holder in office when the Ley No. 83 came into force. -/
def keptOn1998 : Exception Local Answer :=
  { name := "kept-on-in-1998"
    summary := "The holder was in office on 1 January 1998 and stays in it."
    basis := [a119, a120, k72, k73, k132, e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11,
      l34, l35, r47, r52, r97, r100, l1special]
    applies := fun _ l => !l.exceptional && keptOn l
    outcome := fun _ l =>
      .determined
        { appointment := kept1998 l
          inCase := .undetermined
            [assembly1998, singleCase, reglamento1978]
          general := .undetermined [assembly1998, reglamento1978] }
        [a119, a120, k72, k73, k132, e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l34,
         l35, r47, r52, r97, r100, l1special] }

/-- The same holder, since the Reglamento of the Ley No. 83. -/
def keptOnSince1998 : Exception Local Answer :=
  { name := "kept-on-in-1998"
    summary := "The holder was in office on 1 January 1998 and stays in it."
    basis := [a119, a120, k72, k73, k132, e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11,
      l34, l35, r47, r52, r97, r100, m17, m22, m51, l1special]
    applies := fun _ l => !l.exceptional && keptOn l
    outcome := fun _ l =>
      .determined
        { appointment := kept1998 l
          inCase := .undetermined [assemblySince1998, singleCaseSince1998]
          general := .undetermined [assemblySince1998] }
        [a119, a120, k72, k73, k132, e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l34,
         l35, r47, r52, r97, r100, m17, m22, m51, l1special] }

/-- The same holder, under the Constitution. -/
def keptOn2019 : Exception Local Answer :=
  { name := "kept-on-in-1998"
    summary := "The holder was in office on 1 January 1998 and stays in it."
    basis := [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110, c110quorum, c122,
      c125, c128, c156, c157, c158, r100, l2, l34, m17, m22, m51, l1special]
    applies := fun _ l => !l.exceptional && keptOn l
    outcome := fun _ l =>
      .determined
        { appointment := kept2019 l
          inCase := .undetermined [instruct2019, assembly2019, singleCaseSince2019]
          general := .undetermined [instruct2019, assembly2019] }
        [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110, c110quorum, c122, c125,
         c128, c156, c157, c158, r100, l2, l34, m17, m22, m51, l1special] }

/-- The same holder, since the Ley No. 131/2019. -/
def keptOn2020 : Exception Local Answer :=
  { name := "kept-on-in-1998"
    summary := "The holder was in office on 1 January 1998 and stays in it."
    basis := [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110quorum, c122, c125,
      c128, c156, c157, c158, n18, n21, n22, n108, n205, n226, n227, n312, l2, l34, m17, m22,
      m51, l1special]
    applies := fun _ l => !l.exceptional && keptOn l
    outcome := fun _ l =>
      .determined
        { appointment := kept2020 l
          inCase := .undetermined [instruct2019, assembly2020, singleCaseSince2019]
          general := .undetermined [instruct2019, assembly2020] }
        [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110quorum, c122, c125, c128,
         c156, c157, c158, n18, n21, n22, n108, n205, n226, n227, n312, l2, l34, m17, m22, m51,
         l1special] }

/-- The same holder, since the Ley No. 136/2020. -/
def keptOn2021 : Exception Local Answer :=
  { name := "kept-on-in-1998"
    summary := "The holder was in office on 1 January 1998 and stays in it."
    basis := [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110quorum, c122, c125,
      c128, c156, c157, c158, n18, n21, n22, n108, n205, n226, n227, n312, p24, p105, p106, l2,
      l34, m17, m22, m51, l1special]
    applies := fun _ l => !l.exceptional && keptOn l
    outcome := fun _ l =>
      .determined
        { appointment := kept2020 l
          inCase := .undetermined [instruct2020, assembly2020, singleCaseSince2019]
          general := .undetermined [instruct2020, assembly2020] }
        [a119, a120, k72, k73, k132, e74, e75, e129, c109revoke, c110quorum, c122, c125, c128,
         c156, c157, c158, n18, n21, n22, n108, n205, n226, n227, n312, p24, p105, p106, l2, l34,
         m17, m22, m51, l1special] }

/-- The council elected, under the Ley No. 4 and the Constitution as first made. -/
def council1977 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elected the Fiscal General, between two sessions of the \
      National Assembly."
    basis := [a106, a108, a111, a119, a120, a126, k72, k72account, k73, k73revoke, k74, k77, k87,
      k88, k131, k132]
    applies := fun _ l => !l.exceptional && councilChose l
    outcome := fun _ l =>
      .determined
        { appointment := elected1977 l
          inCase := .undetermined [singleCase1977, assemblyRules, reglamento1978]
          general := .undetermined [assemblyRules, reglamento1978] }
        [a106, a108, a111, a119, a120, a126, k72, k72account, k73, k73revoke, k74, k77, k87, k88,
         k131, k132] }

/-- The same, from the reform of 1992 to the Assembly's Reglamento of 1996. -/
def council1992 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elected the Fiscal General, between two sessions of the \
      National Assembly."
    basis := [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75,
      e75revoke, e76, e79, e89, e90, e128, e129]
    applies := fun _ l => !l.exceptional && councilChose l
    outcome := fun _ l =>
      .determined
        { appointment := elected1992 l
          inCase := .undetermined [singleCase1992, assemblyRules, reglamento1978]
          general := .undetermined [assemblyRules, reglamento1978] }
        [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75, e75revoke,
         e76, e79, e89, e90, e128, e129] }

/-- The same, from that Reglamento to the Ley No. 83. -/
def council1996 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elected the Fiscal General, between two sessions of the \
      National Assembly."
    basis := [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75,
      e75revoke, e76, e79, e89, e90, e128, e129, r97, r100]
    applies := fun _ l => !l.exceptional && councilChose l
    outcome := fun _ l =>
      .determined
        { appointment := elected1996 l
          inCase := .undetermined [assembly1996, singleCase1992, reglamento1978]
          general := .undetermined [assembly1996, reglamento1978] }
        [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75, e75revoke,
         e76, e79, e89, e90, e128, e129, r97, r100] }

/-- The same, under the Ley No. 83 alone. -/
def council1998 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elected the Fiscal General, between two sessions of the \
      National Assembly."
    basis := [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52,
      r97, r100]
    searched := termSearches1976
    applies := fun _ l => !l.exceptional && l.holder == .byCouncil
    outcome := fun _ l =>
      .determined
        { appointment := elected1998 l
          inCase := .undetermined [assembly1998, singleCase, reglamento1978]
          general := .undetermined [assembly1998, reglamento1978] }
        [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52, r97,
         r100] }

/-- The same, since the Reglamento of the Ley No. 83. -/
def councilSince1998 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elected the Fiscal General, between two sessions of the \
      National Assembly."
    basis := [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52,
      r97, r100, m17, m22, m51]
    searched := termSearches1976
    applies := fun _ l => !l.exceptional && l.holder == .byCouncil
    outcome := fun _ l =>
      .determined
        { appointment := elected1998 l
          inCase := .undetermined [assemblySince1998, singleCaseSince1998]
          general := .undetermined [assemblySince1998] }
        [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52, r97,
         r100, m17, m22, m51] }

/-- A war or an emergency, under the Ley No. 4 alone. -/
def exceptional1977 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A war, a general mobilisation or an emergency lasts in the country."
    basis := [a106, a108, a111, a119, a120, a126, k73, k73revoke, k88, k131, k132]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [specialRules1977]
              appoint := .undetermined [specialRules1977]
              confirm := .undetermined [specialRules1977]
              term := fiveYears1977
              remove := .undetermined [specialRules1977] }
          inCase := .undetermined
            [singleCase1977, assemblyRules, reglamento1978, specialRules1977]
          general := .undetermined [assemblyRules, reglamento1978, specialRules1977] }
        [a106, a108, a111, a119, a120, a126, k73, k73revoke, k88, k131, k132] }

/-- The same, from the reform of 1992 to the Ley No. 75. -/
def exceptional1992 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A war, a general mobilisation or an emergency lasts in the country."
    basis := [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation1992, specialRules1992]
              appoint := .undetermined [situation1992, specialRules1992]
              confirm := .undetermined [situation1992, specialRules1992]
              term := fiveYears
              remove := .undetermined [situation1992, specialRules1992] }
          inCase := .undetermined
            [assemblyRules, situation1992, reglamento1978, specialRules1992]
          general := .undetermined
            [assemblyRules, situation1992, reglamento1978, specialRules1992] }
        [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129] }

/-- An exceptional situation, from the Ley No. 75 to the Assembly's Reglamento of 1996. -/
def exceptional1995 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129, d13]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation1995, specialRules]
              appoint := .undetermined [situation1995, specialRules]
              confirm := .undetermined [situation1995, specialRules]
              term := fiveYears
              remove := .undetermined [situation1995, specialRules] }
          inCase := .undetermined
            [assemblyRules, situation1995, reglamento1978, specialRules]
          general := .undetermined
            [assemblyRules, situation1995, reglamento1978, specialRules] }
        [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129, d13] }

/-- The same, from that Reglamento to the Ley No. 83. -/
def exceptional1996 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129, r100, d13]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation1995, specialRules]
              appoint := .undetermined [situation1995, specialRules]
              confirm := .undetermined [situation1995, specialRules]
              term := fiveYears
              remove := .undetermined [situation1995, specialRules] }
          inCase := .undetermined
            [assembly1996, situation1995, reglamento1978, specialRules]
          general := .undetermined
            [assembly1996, situation1995, reglamento1978, specialRules] }
        [a106, a108, a111, a119, a120, a126, e75, e75revoke, e90, e101, e128, e129, r100, d13] }

/-- An exceptional situation, under the Ley No. 83 alone. -/
def exceptional1998 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [e75, e75revoke, e90, e101, e128, e129, l1, l2, l9, l11, l29, l34, l35, r100,
      l1special, a120, d13]
    searched := termSearches1976
    applies := fun _ l => l.exceptional
    outcome := fun _ l =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation, specialRules]
              appoint := .undetermined [situation, specialRules]
              confirm := .undetermined [situation, specialRules]
              term := term1998 l
              remove := .undetermined [situation, specialRules] }
          inCase := .undetermined
            [assembly1998, situation, reglamento1978, specialRules]
          general := .undetermined
            [assembly1998, situation, reglamento1978, specialRules] }
        [e75, e75revoke, e90, e101, e128, e129, l1, l2, l9, l11, l29, l34, l35, r100, l1special,
         a120, d13] }

/-- The same, since the Reglamento of the Ley No. 83. -/
def exceptionalSince1998 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [e75, e75revoke, e90, e101, e128, e129, l1, l2, l9, l11, l29, l34, l35, r100, m17, m22,
      l1special, a120, d13]
    searched := termSearches1976
    applies := fun _ l => l.exceptional
    outcome := fun _ l =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation, specialRules]
              appoint := .undetermined [situation, specialRules]
              confirm := .undetermined [situation, specialRules]
              term := term1998 l
              remove := .undetermined [situation, specialRules] }
          inCase := .undetermined
            [assemblySince1998, situation, specialRules]
          general := .undetermined
            [assemblySince1998, situation, specialRules] }
        [e75, e75revoke, e90, e101, e128, e129, l1, l2, l9, l11, l29, l34, l35, r100, m17, m22,
         l1special, a120, d13] }

/-- An exceptional or disaster situation, under the Constitution. -/
def exceptional2019 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c156, c157, c158, c218, r100, l2, l9, l34, l1special, a120, d13]
    searched := termSearches
    applies := fun _ l => l.exceptional
    outcome := fun _ l =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2019, specialRules2019]
              appoint := .undetermined [situation2019, specialRules2019]
              confirm := .undetermined [situation2019, specialRules2019]
              term := term2019 l
              remove := .undetermined [situation2019, specialRules2019] }
          inCase := .undetermined [instruct2019, assembly2019, situation2019, specialRules2019]
          general := .undetermined [instruct2019, assembly2019, situation2019, specialRules2019] }
        [c156, c157, c158, c218, r100, l2, l9, l34, l1special, a120, d13] }

/-- The same, since the Ley No. 131/2019. -/
def exceptional2020 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c156, c157, c158, c218, n205, n226, n227, n312, n236, l2, l9, l34, l1special, a120,
      d13]
    searched := termSearches
    applies := fun _ l => l.exceptional
    outcome := fun _ l =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2020, specialRules2019]
              appoint := .undetermined [situation2020, specialRules2019]
              confirm := .undetermined [situation2020, specialRules2019]
              term := term2019 l
              remove := .undetermined [situation2020, specialRules2019] }
          inCase := .undetermined [instruct2019, assembly2020, situation2020, specialRules2019]
          general := .undetermined [instruct2019, assembly2020, situation2020, specialRules2019] }
        [c156, c157, c158, c218, n205, n226, n227, n312, n236, l2, l9, l34, l1special, a120, d13] }

/-- The same, since the Ley No. 136/2020. -/
def exceptional2021 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c156, c157, c158, c218, n205, n226, n227, n312, n236, p24, p105, p106, l2, l9, l34,
      l1special, a120, d13]
    searched := termSearches
    applies := fun _ l => l.exceptional
    outcome := fun _ l =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2020, specialRules2019]
              appoint := .undetermined [situation2020, specialRules2019]
              confirm := .undetermined [situation2020, specialRules2019]
              term := term2019 l
              remove := .undetermined [situation2020, specialRules2019] }
          inCase := .undetermined [instruct2020, assembly2020, situation2020, specialRules2019]
          general := .undetermined [instruct2020, assembly2020, situation2020, specialRules2019] }
        [c156, c157, c158, c218, n205, n226, n227, n312, n236, p24, p105, p106, l2, l9, l34,
         l1special, a120, d13] }

/-- The same, from the Ley 160/2022 to its Reglamento. -/
def exceptional2023 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c156, c157, c218, n205, n226, n227, n312, n236, p24, p105, p106, f2, f10, f15, f21,
      f22, f72, f115, d13]
    searched := termSearches2023
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2023, specialRules2019]
              appoint := .undetermined [situation2023, specialRules2019]
              confirm := .undetermined [situation2023, specialRules2019]
              term := .noRule termSearches2023 [f22, f72]
              remove := .undetermined [situation2023, specialRules2019] }
          inCase := .undetermined [instruct2023, assembly2023, situation2023, specialRules2019]
          general := .undetermined [instruct2023, assembly2023, situation2023, specialRules2019] }
        [c156, c157, c218, n205, n226, n227, n312, n236, p24, p105, p106, f2, f10, f15, f21, f22,
         f72, f115, d13] }

/-- The same, since the Reglamento of the Ley 160/2022. -/
def exceptional679 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c156, c157, c218, n205, n226, n227, n312, n236, p24, p105, p106, f2, f10, f15, f21,
      f22, f72, f115, q3, q208, d13]
    searched := termSearches679
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { appointment :=
            { nominate := .undetermined [situation2023, specialRules2019]
              appoint := .undetermined [situation2023, specialRules2019]
              confirm := .undetermined [situation2023, specialRules2019]
              term := .noRule termSearches679 [f22, f72]
              remove := .undetermined [situation2023, specialRules2019] }
          inCase := .undetermined [singleCase679, assembly679, situation679, specialRules2019]
          general := .undetermined [assembly679, situation679, specialRules2019] }
        [c156, c157, c218, n205, n226, n227, n312, n236, p24, p105, p106, f2, f10, f15, f21, f22,
         f72, f115, q3, q208, d13] }

/-- From 12 August 1977 to 12 July 1992: the Ley No. 4 with the Constitution of 1976 as first made.
-/
def underLaw4 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1977, month := 8, day := 12 }
        stop := some { year := 1992, month := 7, day := 12 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [a106, a108, a111, a119, a120, a126, k72, k72account, k73, k73revoke, k74, k77,
          k87, k88, k131, k132]
        outcome := fun _ l =>
          .determined
            { appointment := elected1977 l
              inCase := .undetermined [singleCase1977, assemblyRules, reglamento1978]
              general := .undetermined [assemblyRules, reglamento1978] }
            [a106, a108, a111, a119, a120, a126, k72, k72account, k73, k73revoke, k74, k77, k87,
             k88, k131, k132] }
    exceptions := [exceptional1977, council1977] }

/-- From 13 July 1992 to 23 February 1995: with the Constitution of 1976 as reformed. -/
def sinceReform : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 7, day := 13 }
        stop := some { year := 1995, month := 2, day := 23 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75,
          e75revoke, e76, e79, e89, e90, e128, e129]
        outcome := fun _ l =>
          .determined
            { appointment := elected1992 l
              inCase := .undetermined [singleCase1992, assemblyRules, reglamento1978]
              general := .undetermined [assemblyRules, reglamento1978] }
            [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75, e75revoke,
             e76, e79, e89, e90, e128, e129] }
    exceptions := [exceptional1992, council1992] }

/-- From 24 February 1995 to 26 December 1996: with the Ley No. 75. -/
def underLaw75 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1995, month := 2, day := 24 }
        stop := some { year := 1996, month := 12, day := 26 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75,
          e75revoke, e76, e79, e89, e90, e128, e129]
        outcome := fun _ l =>
          .determined
            { appointment := elected1992 l
              inCase := .undetermined [singleCase1992, assemblyRules, reglamento1978]
              general := .undetermined [assemblyRules, reglamento1978] }
            [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75, e75revoke,
             e76, e79, e89, e90, e128, e129] }
    exceptions := [exceptional1995, council1992] }

/-- From 27 December 1996 to 31 December 1997: with the Assembly's Reglamento of 1996. -/
def sinceReglamento1996 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1996, month := 12, day := 27 }
        stop := some { year := 1997, month := 12, day := 31 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75,
          e75revoke, e76, e79, e89, e90, e128, e129, r97, r100]
        outcome := fun _ l =>
          .determined
            { appointment := elected1996 l
              inCase := .undetermined [assembly1996, singleCase1992, reglamento1978]
              general := .undetermined [assembly1996, reglamento1978] }
            [a106, a108, a111, a119, a120, a126, k72, k73, k132, e74, e74account, e75, e75revoke,
             e76, e79, e89, e90, e128, e129, r97, r100] }
    exceptions := [exceptional1996, council1996] }

/-- From 1 January to 17 December 1998: the Ley No. 83 before its Reglamento. -/
def underLaw83 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 1998, month := 12, day := 17 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47,
          r52, r97, r100]
        searched := termSearches1976
        outcome := fun _ l =>
          .determined
            { appointment := elected1998 l
              inCase := .undetermined
                [assembly1998, singleCase, reglamento1978]
              general := .undetermined [assembly1998, reglamento1978] }
            [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52,
             r97, r100] }
    exceptions := [exceptional1998, keptOn1998, council1998] }

/-- From 18 December 1998 to 9 April 2019: the Ley No. 83 with its Reglamento. -/
def underReglamento : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 12, day := 18 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47,
          r52, r97, r100, m17, m22, m51]
        searched := termSearches1976
        outcome := fun _ l =>
          .determined
            { appointment := elected1998 l
              inCase := .undetermined
                [assemblySince1998, singleCaseSince1998]
              general := .undetermined [assemblySince1998] }
            [e74, e75, e75revoke, e89, e90, e128, e129, l1, l2, l11, l29, l34, l35, r47, r52,
             r97, r100, m17, m22, m51] }
    exceptions := [exceptionalSince1998, keptOnSince1998, councilSince1998] }

/-- From 10 April 2019 to 15 January 2020: the Constitution, with the Ley No. 83. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [c109, c109revoke, c110, c110quorum, c122, c125, c128, c156, c157, c158, r100,
          l2, l34, m17, m22, m51]
        searched := termSearches
        outcome := fun _ _ =>
          .determined
            { appointment := elected2019
              inCase := .undetermined [instruct2019, assembly2019, singleCaseSince2019]
              general := .undetermined [instruct2019, assembly2019] }
            [c109, c109revoke, c110, c110quorum, c122, c125, c128, c156, c157, c158, r100, l2,
             l34, m17, m22, m51] }
    exceptions := [exceptional2019, keptOn2019] }

/-- From 16 January to 23 December 2020: with the Ley No. 131/2019. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21,
          n22, n108, n205, n226, n227, n312, l2, l34, m17, m22, m51]
        searched := termSearches
        outcome := fun _ _ =>
          .determined
            { appointment := elected2020
              inCase := .undetermined [instruct2019, assembly2020, singleCaseSince2019]
              general := .undetermined [instruct2019, assembly2020] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21, n22,
             n108, n205, n226, n227, n312, l2, l34, m17, m22, m51] }
    exceptions := [exceptional2020, keptOn2020] }

/-- From 24 December 2020 to 9 May 2023: with the Ley No. 136/2020. -/
def underLaw136 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 24 }
        stop := some { year := 2023, month := 5, day := 9 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21,
          n22, n108, n205, n226, n227, n312, p24, p105, p106, l2, l34, m17, m22, m51]
        searched := termSearches
        outcome := fun _ _ =>
          .determined
            { appointment := elected2020
              inCase := .undetermined [instruct2020, assembly2020, singleCaseSince2019]
              general := .undetermined [instruct2020, assembly2020] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21, n22,
             n108, n205, n226, n227, n312, p24, p105, p106, l2, l34, m17, m22, m51] }
    exceptions := [exceptional2021, keptOn2021] }

/-- From 10 May to 18 October 2023: the Ley 160/2022, before its Reglamento. -/
def underLaw160 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 5, day := 10 }
        stop := some { year := 2023, month := 10, day := 18 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21,
          n22, n108, n205, n226, n227, n312, p24, p105, p106, f2, f10, f21, f22, f72, f115]
        searched := termSearches2023
        outcome := fun _ _ =>
          .determined
            { appointment := elected2023
              inCase := .undetermined [instruct2023, assembly2023]
              general := .undetermined [instruct2023, assembly2023] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21, n22,
             n108, n205, n226, n227, n312, p24, p105, p106, f2, f10, f21, f22, f72, f115] }
    exceptions := [exceptional2023] }

/-- From 19 October 2023: the Ley 160/2022 with its Reglamento. -/
def sinceReglamento679 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 10, day := 19 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects the Fiscal General, on an ordinary day."
        basis := [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21,
          n22, n108, n205, n226, n227, n312, p24, p105, p106, f2, f10, f21, f22, f72, f115, q3,
          q27, q96, q208]
        searched := termSearches679
        outcome := fun _ _ =>
          .determined
            { appointment := elected679
              inCase := .undetermined [singleCase679, assembly679]
              general := .undetermined [assembly679] }
            [c109, c109revoke, c110quorum, c122, c125, c128, c156, c157, c158, n18, n20, n21, n22,
             n108, n205, n226, n227, n312, p24, p105, p106, f2, f10, f21, f22, f72, f115, q3, q27,
             q96, q208] }
    exceptions := [exceptional679] }

/-- Cuba's chief prosecutor cell. The standard question is about an ordinary day and a Fiscal
General elected under the law of that day. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1977, month := 8, day := 12 } }
    Local := Local
    fromStandard := fun _ _ => { exceptional := false, holder := .elected }
    versions :=
      [underLaw4, sinceReform, underLaw75, sinceReglamento1996, underLaw83,
       underReglamento, underConstitution, underLaw131, underLaw136, underLaw160,
       sinceReglamento679] }

end OWL.World.CU.Cells.GovProsecutionChief
