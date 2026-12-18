import OWL.World.ES.Cells.GovJudiciaryApexCourt.Local

/-!
# Spain's apex court: the encoding

Article 159.1 of the Constitution makes the Tribunal Constitucional twelve members named by the
King: four on the proposal of the Congress and four on the proposal of the Senate, each by three
fifths of its members, two on the proposal of the Government and two on the proposal of the
Consejo General del Poder Judicial. They serve nine years, a third renewed every three, and cannot
be removed while in office. From 25 October 1979 the Organic Law of the Constitutional Court bars
a second term in a row and has the Court in plenary decide a removal for a cause it states.

Who puts candidates before each chamber, and how the council settles its proposal, come from
other texts, in turn: the chambers' Standing Orders, the Organic Law 1/1980 on the council from 1
February 1980, and the Organic Law of the Judiciary from 3 July 1985. From 26 May 2007 the Senate
elects among the candidates of the regional assemblies, and from 23 November 2007 its Comisión de
Nombramientos puts the names before the plenary. From 30 June 2013 the council's three fifths have
no stated base, which a person must settle.

Some members have an answer of their own. The first bench was to be proposed within three months
of the Organic Law's coming into force, and two lots made a third of it leave after three years
and another third after six. A member who has held the office three years or less may be proposed
again straight after. From 5 November 2010 a member who fills an early vacancy serves the rest of
the term, and one designated in a late renewal nine years less the delay. From 31 March 2021 to 28
July 2022 a council in office past its term may not propose its two.
-/

namespace OWL.World.ES.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- Where the mirror was searched for who puts names before the council's plenary, and for what.
Declared with `abbrev`, so that the proofs that a branch and an answer rest on something see
through the name to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at 9d06deb, boe-a-1985-12666, every wording of articles 107 to 148 and 558 \
    to 642 and of article 570 bis: candidat, terna, Comisión de Calificación, propuesta de \
    nombramiento, propuestas de nombramiento, proponer",
   "text mirror, ES at 9d06deb, boe-a-1985-12666, every provision and wording: Tribunal \
    Constitucional"]

/-- Constitution, article 159.1: twelve members named by the King, four on the proposal of each
chamber by three fifths of its members, two on the Government's and two on the council's. -/
def c159 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-159", version := "1978-12-29"
    language := "es"
    quote := "El Tribunal Constitucional se compone de 12 miembros nombrados por el Rey; de ellos, \
      cuatro a propuesta del Congreso por mayoría de tres quintos de sus miembros; cuatro a \
      propuesta del Senado, con idéntica mayoría; dos a propuesta del Gobierno, y dos a propuesta \
      del Consejo General del Poder Judicial." }

/-- Constitution, article 159.3: a term of nine years, a third renewed every three. -/
def c159term : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-159", version := "1978-12-29"
    language := "es"
    quote := "Los miembros del Tribunal Constitucional serán designados por un período de nueve \
      años y se renovarán por terceras partes cada tres." }

/-- Constitution, article 159.5: the members are independent and cannot be removed while in
office. -/
def c159fixed : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-159", version := "1978-12-29"
    language := "es"
    quote := "Los miembros del Tribunal Constitucional serán independientes e inamovibles en el \
      ejercicio de su mandato." }

/-- Constitution, article 165: an organic law sets the members' statute. -/
def c165 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-165", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará el funcionamiento del Tribunal Constitucional, el estatuto \
      de sus miembros, el procedimiento ante el mismo y las condiciones para el ejercicio de las \
      acciones." }

/-- Constitution, ninth transitional provision: a lot three years after the members were first
elected, and another three years later, each picking a group of four of the first members to
leave. -/
def clots : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-novena"
    version := "1978-12-29", language := "es"
    quote := "A los tres años de la elección por vez primera de los miembros del Tribunal \
      Constitucional se procederá por sorteo para la designación de un grupo de cuatro miembros de \
      la misma procedencia electiva que haya de cesar y renovarse. A estos solos efectos se \
      entenderán agrupados como miembros de la misma procedencia a los dos designados a propuesta \
      del Gobierno y a los dos que proceden de la formulada por el Consejo General del Poder \
      Judicial. Del mismo modo se procederá transcurridos otros tres años entre los dos grupos no \
      afectados por el sorteo anterior." }

/-- Organic Law of the Constitutional Court, article 16.2, in the wording of 25 October 1979: no
second term in a row, unless the first lasted three years or less. -/
def o16y1979 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "1979-10-25"
    language := "es"
    quote := "Ningún Magistrado podrá ser propuesto al Rey para otro período inmediato salvo que \
      hubiera ocupado el cargo por un plazo no superior a tres años." }

/-- Article 16.4, in the wording of 26 May 2007: the same limit. -/
def o16y2007 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2007-05-26"
    language := "es"
    quote := "Ningún Magistrado podrá ser propuesto al Rey para otro período inmediato, salvo que \
      hubiera ocupado el cargo por un plazo no superior a tres años." }

/-- Article 16.4, in the wording of 5 November 2010: the same limit. -/
def o16y2010 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2010-11-05"
    language := "es"
    quote := "Ningún Magistrado podrá ser propuesto al Rey para otro período inmediato, salvo que \
      hubiera ocupado el cargo por un plazo no superior a tres años." }

/-- Article 16.4, in the wording of 22 August 2024: the same limit. -/
def o16y2024 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2024-08-22"
    language := "es"
    quote := "Ningún Magistrado podrá ser propuesto al Rey para otro período inmediato, salvo que \
      hubiera ocupado el cargo por un plazo no superior a tres años." }

/-- Article 16.1, in the wording of 26 May 2007: the Senate elects among the candidates of the
regional assemblies. -/
def o16senatey2007 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2007-05-26"
    language := "es"
    quote := "Los Magistrados propuestos por el Senado serán elegidos entre los candidatos \
      presentados por las Asambleas Legislativas de las Comunidades Autónomas en los términos que \
      determine el Reglamento de la Cámara." }

/-- Article 16.1, in the wording of 5 November 2010: the same. -/
def o16senatey2010 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2010-11-05"
    language := "es"
    quote := "Los Magistrados propuestos por el Senado serán elegidos entre los candidatos \
      presentados por las Asambleas Legislativas de las Comunidades Autónomas en los términos que \
      determine el Reglamento de la Cámara." }

/-- Article 16.1, in the wording of 22 August 2024: the same, among the assemblies' candidatures. -/
def o16senatey2024 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2024-08-22"
    language := "es"
    quote := "Los Magistrados y Magistradas propuestos por el Senado serán elegidos entre las \
      candidaturas presentadas por las Asambleas Legislativas de las comunidades autónomas en los \
      términos que determine el Reglamento de la Cámara." }

/-- Article 16.5, in the wording of 5 November 2010: a member who fills an early vacancy serves
the time the one they replace had left. -/
def o16vacancyy2010 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2010-11-05"
    language := "es"
    quote := "Las vacantes producidas por causas distintas a la de la expiración del periodo para \
      el que se hicieron los nombramientos serán cubiertas con arreglo al mismo procedimiento \
      utilizado para la designación del Magistrado que hubiese causado vacante y por el tiempo que \
      a éste restase." }

/-- Article 16.5, in the wording of 5 November 2010: a late renewal takes the delay off the new
members' term. -/
def o16delayy2010 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2010-11-05"
    language := "es"
    quote := "Si hubiese retraso en la renovación por tercios de los Magistrados, a los nuevos que \
      fuesen designados se les restará del mandato el tiempo de retraso en la renovación." }

/-- Article 16.5, in the wording of 22 August 2024: a member who fills an early vacancy serves
the time the one they replace had left. -/
def o16vacancyy2024 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2024-08-22"
    language := "es"
    quote := "Las vacantes producidas por causas distintas a la de la expiración del periodo para \
      el que se hicieron los nombramientos serán cubiertas con arreglo al mismo procedimiento \
      utilizado para la designación del Magistrado que hubiese causado vacante y por el tiempo que \
      a éste restase." }

/-- Article 16.5, in the wording of 22 August 2024: a late renewal takes the delay off the new
members' term. -/
def o16delayy2024 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-16", version := "2024-08-22"
    language := "es"
    quote := "Si hubiese retraso en la renovación por tercios de los Magistrados, a los nuevos que \
      fuesen designados se les restará del mandato el tiempo de retraso en la renovación." }

/-- Article 14: the Court in plenary agrees with two thirds of its members present. -/
def o14 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-14", version := "1979-10-25"
    language := "es"
    quote := "El Tribunal en Pleno puede adoptar acuerdos cuando estén presentes, al menos, dos \
      tercios de los miembros que en cada momento lo compongan." }

/-- Article 22: the members cannot be removed but for a cause the law sets. -/
def o22 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-22", version := "1979-10-25"
    language := "es"
    quote := "serán inamovibles y no podrán ser destituidos ni suspendidos sino por alguna de las \
      causas que esta Ley establece." }

/-- Article 23.1: the causes for which a member leaves office. -/
def o23causes : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-23", version := "1979-10-25"
    language := "es"
    quote := "Los Magistrados del Tribunal Constitucional cesan por alguna de las causas \
      siguientes: Primero, por renuncia aceptada por el Presidente del Tribunal; segundo, por \
      expiración del plazo de su nombramiento; tercero, por incurrir en alguna causa de \
      incapacidad de las previstas para los miembros del Poder Judicial; cuarto, por \
      incompatibilidad sobrevenida; quinto, por dejar de atender con diligencia los deberes de su \
      cargo; sexto, por violar la reserva propia de su función; séptimo, por haber sido declarado \
      responsable civilmente por dolo o condenado por delito doloso o por culpa grave." }

/-- Article 23.2: who declares the vacancy, and the Court's majorities. -/
def o23vote : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-23", version := "1979-10-25"
    language := "es"
    quote := "El cese o la vacante en el cargo de Magistrado del Tribunal Constitucional, en los \
      casos primero y segundo, así como en el de fallecimiento, se decretará por el Presidente. En \
      los restantes supuestos decidirá el Tribunal en Pleno, por mayoría simple en los casos \
      tercero y cuarto y por mayoría de las tres cuartas partes de sus miembros en los demás \
      casos." }

/-- Article 90.1, in the wording of 25 October 1979: decisions by a majority of the members who take
part. -/
def o90y1979 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-90", version := "1979-10-25"
    language := "es"
    quote := "Salvo en los casos para los que esta Ley establece otros requisitos, las decisiones \
      se adoptarán por la mayoría de los miembros del Pleno, Sala o Sección que participen en la \
      deliberación." }

/-- Article 90.1, in the wording of 26 May 2007: the same. -/
def o90y2007 : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/articulo-90", version := "2007-05-26"
    language := "es"
    quote := "Salvo en los casos para los que esta Ley establece otros requisitos, las decisiones \
      se adoptarán por la mayoría de los miembros del Pleno, Sala o Sección que participen en la \
      deliberación." }

/-- Organic Law of the Constitutional Court, first transitional provision, paragraph 1: the
proposals of the first members within three months of the law's coming into force. -/
def ofirst : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-transitoria-primera"
    version := "1979-10-25", language := "es"
    quote := "Dentro de los tres meses siguientes a la fecha de la entrada en vigor de la presente \
      Ley, el Congreso de los Diputados, el Senado, el Gobierno y el Consejo General del Poder \
      Judicial elevarán al Rey las propuestas de designación de los Magistrados del Tribunal \
      Constitucional. Este plazo se interrumpirá para las Cámaras por el tiempo correspondiente a \
      los períodos intersesiones." }

/-- The first transitional provision, paragraph 2: the Court is constituted once eight are named,
whatever keeps the rest from being named. -/
def oeight : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-transitoria-primera"
    version := "1979-10-25", language := "es"
    quote := "En otro caso se constituirá y comenzará a ejercer sus competencias, en los quince \
      días siguientes, al término del período de sesiones dentro del que se hubiesen efectuado los \
      ocho primeros nombramientos, cualquiera que sea la razón que motive la falta de nombramiento \
      de la totalidad de los Magistrados previstos en el artículo quinto de esta Ley." }

/-- The third transitional provision, paragraph 1: the lots fall in the fourth month before three
and six years from the first designation. -/
def olots : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-transitoria-tercera"
    version := "1979-10-25", language := "es"
    quote := "Los sorteos a que se refiere la disposición transitoria novena de la Constitución se \
      efectuarán dentro del cuarto mes anterior a la fecha en que se cumplen, respectivamente, los \
      tres o los seis años de aquella otra en que se produjo la inicial designación de los \
      Magistrados de Tribunal Constitucional." }

/-- The third transitional provision, paragraph 2: the limit on a second term in a row does not
bind those who leave by lot after three years. -/
def olotlimit : Cite :=
  { source := "ES", provision := "boe-a-1979-23709/disposicion-transitoria-tercera"
    version := "1979-10-25", language := "es"
    quote := "No será aplicable la limitación establecida en el artículo dieciséis, dos, de esta \
      Ley a los Magistrados del Tribunal que cesarán en sus cargos, en virtud de lo establecido en \
      la disposición transitoria novena de la Constitución, a los tres años de su designación." }

/-- Organic Law 1/1980 on the Consejo General del Poder Judicial, article 2, Dos, as first
published: the council decides the proposal of members of the Constitutional Court. -/
def g2court : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-2", version := "1980-02-01"
    language := "es"
    quote := "Dos. Propuesta para nombramiento de miembros del Tribunal Constitucional, cuando así \
      proceda." }

/-- Article 31, as first published: what the council's plenary decides. -/
def g31 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-31", version := "1980-02-01"
    language := "es"
    quote := "Será de la competencia del Pleno del Consejo General del Poder Judicial:" }

/-- Article 31, Segundo, as first published: the plenary proposes members of the Constitutional
Court. -/
def g31court : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-31", version := "1980-02-01"
    language := "es"
    quote := "Segundo. La propuesta de nombramiento de miembros del Tribunal Constitucional." }

/-- Congress's Standing Orders, article 204.2, in the wording of 24 February 1982: each
parliamentary group may propose up to four candidates. -/
def d204y1982 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-204", version := "1982-02-24"
    language := "es"
    quote := "Cada Grupo Parlamentario podrá proponer hasta un máximo de cuatro candidatos para \
      cada una de las Instituciones" }

/-- Article 204.4, in the wording of 24 February 1982: three fifths of the votes of the members of
the Congress. -/
def d204votey1982 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-204", version := "1982-02-24"
    language := "es"
    quote := "Resultarán elegidos, tanto para el Consejo General del Poder Judicial como para el \
      Tribunal Constitucional, aquellos cuatro candidatos que más votos obtengan, siempre que \
      hayan conseguido, como mínimo cada uno tres quintos de los votos de los miembros del \
      Congreso." }

/-- Article 204.2, in the wording of 31 July 2025: each parliamentary group may propose up to four
persons. -/
def d204y2025 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-204", version := "2025-07-31"
    language := "es"
    quote := "Cada grupo parlamentario podrá proponer hasta un máximo de cuatro personas para ser \
      elegidas como miembros de cada una de las instituciones" }

/-- Article 204.4, in the wording of 31 July 2025: the same three fifths. -/
def d204votey2025 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-204", version := "2025-07-31"
    language := "es"
    quote := "Resultarán elegidas, tanto para el Consejo General del Poder Judicial como para el \
      Tribunal Constitucional, aquellas cuatro personas de las propuestas que más votos obtengan, \
      siempre que hayan conseguido, como mínimo, cada una tres quintos de los votos de los \
      miembros del Congreso." }

/-- Senate's Standing Orders, article 184.1, in the wording of 10 May 1994: each parliamentary group
or ten Senators present candidates. -/
def s184y1994 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "1994-05-10"
    language := "es"
    quote := "Para la elección por el Senado de los cuatro Magistrados del Tribunal \
      Constitucional, cuyo nombramiento ha de proponerse al Rey, según lo previsto en el artículo \
      159 de la Constitución, cada Grupo parlamentario o diez Senadores podrán presentar tantos \
      candidatos como puestos a cubrir, entre personas que reúnan las condiciones establecidas en \
      dicho artículo." }

/-- Article 184.3, in the wording of 10 May 1994: three fifths of the Senators who make up the
chamber. -/
def s184votey1994 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "1994-05-10"
    language := "es"
    quote := "La Mesa hará el escrutinio y proclamará elegidos a los cuatro candidatos que \
      obtengan mayor número de votos, siempre que éste equivalga al menos a los tres quintos del \
      número de Senadores que en ese momento integran la Cámara." }

/-- Article 184.2, in the wording of 16 June 2000: each parliamentary group presents candidates. -/
def s184y2000 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "2000-06-16"
    language := "es"
    quote := "Cada Grupo parlamentario, mediante el correspondiente escrito, podrá presentar, como \
      máximo, tantos candidatos como puestos a cubrir." }

/-- Article 184.2, in the wording of 29 June 2001: the same. -/
def s184y2001 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "2001-06-29"
    language := "es"
    quote := "Cada Grupo parlamentario, mediante el correspondiente escrito, podrá presentar, como \
      máximo, tantos candidatos como puestos a cubrir." }

/-- Article 186.2, in the wording of 16 June 2000: the majority the Constitution or the laws
require. -/
def s186y2000 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-186", version := "2000-06-16"
    language := "es"
    quote := "proclamará elegidos a los candidatos que obtengan mayor número de votos en función \
      del número de puestos a cubrir, siempre que aquél equivalga a la mayoría exigida en cada \
      caso por la Constitución o las leyes." }

/-- Article 184.7, in the wording of 23 November 2007: the election of the four judges follows the
chapter's procedure with these special rules. -/
def s184electiony2007 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "2007-11-23"
    language := "es"
    quote := "La elección por el Senado de los cuatro Magistrados del Tribunal Constitucional, \
      cuyo nombramiento ha de proponerse al Rey, según lo previsto en el artículo 159 de la \
      Constitución, seguirá el procedimiento previsto en este Capítulo con las siguientes \
      especialidades:" }

/-- Article 184.7 a): each regional assembly may present up to two candidates. -/
def s184assemblyy2007 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "2007-11-23"
    language := "es"
    quote := "El Presidente del Senado comunicará a los Presidentes de las Asambleas Legislativas \
      de las Comunidades Autónomas la apertura del plazo para la presentación de las candidaturas. \
      Cada Asamblea Legislativa podrá, en ese plazo, presentar hasta dos candidatos" }

/-- Article 184.7 b): the Comisión de Nombramientos puts as many candidates as seats before the
plenary. -/
def s184committeey2007 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-184", version := "2007-11-23"
    language := "es"
    quote := "La Comisión de Nombramientos elevará al Pleno de la Cámara una propuesta con tantos \
      candidatos como puestos a cubrir, que deberán haber comparecido previamente en la Comisión. \
      Si no se hubieran presentado en plazo candidaturas suficientes, la propuesta que se eleve al \
      Pleno podrá incluir otros candidatos." }

/-- Organic Law of the Judiciary, article 127.2, in the wording of 3 July 1985: the council's
plenary proposes by three fifths of its members. -/
def j127y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "1985-07-03"
    language := "es"
    quote := "La propuesta de nombramiento de miembros del Tribunal Constitucional, que habrá de \
      ser adoptada por mayoría de tres quintos de sus miembros." }

/-- Article 127.2, in the wording of 9 December 1994: the same. -/
def j127y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "1994-12-09"
    language := "es"
    quote := "La propuesta de nombramiento de miembros del Tribunal Constitucional, que habrá de \
      ser adoptada por mayoría de tres quintos de sus miembros." }

/-- Article 127.2, in the wording of 7 May 2002: the same, the share in figures. -/
def j127y2002 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2002-05-07"
    language := "es"
    quote := "La propuesta de nombramiento de miembros del Tribunal Constitucional, que habrá de \
      ser adoptada por mayoría de 3/5 de sus miembros." }

/-- Article 127.1, in the wording of 30 December 2004: the plenary proposes by three fifths of its
members. -/
def j127y2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "La propuesta de nombramiento por mayoría de tres quintos de sus miembros de:" }

/-- Article 127.1 b), in the wording of 30 December 2004: the members of the Constitutional Court
the council designates. -/
def j127courty2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "b) Los miembros del Tribunal Constitucional cuya designación le corresponde." }

/-- Article 127.1, in the wording of 30 December 2004: the base is always all twenty-one members. -/
def j127basey2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "Para el cómputo de la mayoría cualificada exigida en este apartado se tomará siempre \
      como base la totalidad de los veintiún miembros integrantes del Consejo General del Poder \
      Judicial, conforme a lo previsto en el artículo 111 de esta Ley." }

/-- Article 599.1.1.ª, in the wording of 30 June 2013: the plenary proposes the two judges by three
fifths, with no base stated. -/
def j599y2013 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosnoventaynueve"
    version := "2013-06-30", language := "es"
    quote := "1.ª La propuesta de nombramiento, por mayoría de tres quintos, de los dos \
      Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo General del \
      Poder Judicial" }

/-- Article 599.1.1.ª, in the wording of 18 January 2019: the same. -/
def j599y2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosnoventaynueve"
    version := "2019-01-18", language := "es"
    quote := "1.ª La propuesta de nombramiento, por mayoría de tres quintos, de los dos \
      Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo General del \
      Poder Judicial" }

/-- Article 599.1.1.ª, in the wording of 29 July 2022: the same, within three months of the end of
the previous term. -/
def j599y2022 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosnoventaynueve"
    version := "2022-07-29", language := "es"
    quote := "1.ª La propuesta de nombramiento, por mayoría de tres quintos, de los dos \
      Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo General del \
      Poder Judicial, que tendrá que realizarse en el plazo máximo de tres meses a contar desde el \
      día siguiente al vencimiento del mandato anterior." }

/-- Article 599.1.1.ª, in the wording of 22 August 2024: the same, within three months of the end of
the previous term. -/
def j599y2024 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosnoventaynueve"
    version := "2024-08-22", language := "es"
    quote := "1.ª La propuesta de nombramiento, por mayoría de tres quintos, de los dos \
      Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo General del \
      Poder Judicial, que tendrá que realizarse en el plazo máximo de tres meses a contar desde el \
      día siguiente al vencimiento del mandato anterior." }

/-- Article 630.1, in the wording of 30 June 2013: the council's collegiate bodies agree by a
majority of the members present, unless the law says otherwise. -/
def j630y2013 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2013-06-30"
    language := "es"
    quote := "de los miembros presentes, salvo cuando esta Ley Orgánica disponga otra cosa" }

/-- Article 630.1, in the wording of 18 January 2019: an absolute majority of the members present,
unless the law says otherwise. -/
def j630y2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2019-01-18"
    language := "es"
    quote := "de los miembros presentes, salvo cuando esta Ley Orgánica disponga otra cosa" }

/-- Article 630.1, in the wording of 6 August 2024: the same. -/
def j630y2024 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2024-08-06"
    language := "es"
    quote := "de los miembros presentes, salvo cuando esta Ley Orgánica disponga otra cosa" }

/-- Article 570 bis.1, in the wording of 31 March 2021: a council in office past its term does only
what the article lists, and the list has no proposal of the Constitutional Court's members. -/
def j570y2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Cuando, por no haberse producido su renovación en el plazo legalmente previsto, el \
      Consejo General del Poder Judicial entre en funciones según lo previsto en el apartado 2 del \
      artículo 570, la actividad del mismo se limitará a la realización de las siguientes \
      atribuciones:" }

/-- Article 570 bis.2, in the wording of 31 March 2021: and what the council's own ordinary working
needs. -/
def j570ordinaryy2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Sin perjuicio de lo dispuesto en el apartado anterior, el Consejo en funciones podrá \
      realizar aquellas otras actuaciones que sean indispensables para garantizar el \
      funcionamiento ordinario del órgano." }

/-- The Congress's rules before its Standing Orders of 1982, which the mirror does not hold. -/
def congress1977 : Blocker :=
  .gap "the Congress's provisional Standing Orders of 13 October 1977, which may set who puts \
    candidates before the Congress, and which the text mirror does not hold"

/-- The Senate's rules before its Standing Orders of 1994, which the mirror does not hold. -/
def senate1982 : Blocker :=
  .gap "the Senate's Standing Orders of 26 May 1982 and their amendments, which its Standing \
    Orders of 1994 repealed, and the rules the Senate followed before them, which the text \
    mirror does not hold"

/-- Article 599.1.1.ª, in the wording of 30 June 2013, asks for three fifths and does not say of
whom. -/
def base2013 : Blocker :=
  .human j599y2013 "por mayoría de tres quintos"
    "Of whom the council's three fifths are counted: article 599.1.1.ª states no base, article \
      630.1 counts the council's other majorities of the members present, and article 127 counted \
      this one of all the council's members until 29 June 2013. A person would have to decide \
      whether the three fifths are of all the members of the council or of those present."

/-- Article 599.1.1.ª, in the wording of 22 August 2024, still says nothing of whom. -/
def base2024 : Blocker :=
  .human j599y2024 "por mayoría de tres quintos"
    "Of whom the council's three fifths are counted: article 599.1.1.ª states no base, article \
      630.1 counts the council's other majorities of the members present, and article 599.3 \
      counts the three fifths that create a committee of the vocales. A person would have to \
      decide whether the three fifths are of all the members of the council or of those present."

/-- The wording of article 599 that the mirror marks as not held. -/
def marker599 : Blocker :=
  .gap "the wording of article 599 of the Organic Law of the Judiciary in force from 6 to 21 \
    August 2024, which the text mirror does not hold"

/-- Article 599.1.1.ª, in the wording of 18 January 2019, still says nothing of whom. -/
def base2019 : Blocker :=
  .human j599y2019 "por mayoría de tres quintos"
    "Of whom the council's three fifths are counted: article 599.1.1.ª states no base, article \
      630.1 counts the council's other majorities of the members present, and article 127 counted \
      this one of all the council's members until 29 June 2013. A person would have to decide \
      whether the three fifths are of all the members of the council or of those present."

/-- Article 599.1.1.ª, in the wording of 29 July 2022, still says nothing of whom. -/
def base2022 : Blocker :=
  .human j599y2022 "por mayoría de tres quintos"
    "Of whom the council's three fifths are counted: article 599.1.1.ª states no base, article \
      630.1 counts the council's other majorities of the members present, and article 127 counted \
      this one of all the council's members until 29 June 2013. A person would have to decide \
      whether the three fifths are of all the members of the council or of those present."

/-- The first bench's proposals, which the first transitional provision of the Organic Law of the
Constitutional Court has come within three months of the law's coming into force. -/
def firstProposals : Blocker :=
  .human ofirst "Dentro de los tres meses siguientes a la fecha de la entrada en vigor de la \
    presente Ley"
    "The steps that name the first bench: the first transitional provision of the Organic Law of \
      the Constitutional Court has the Congress, the Senate, the Government and the council raise \
      their proposals to the King within three months of the law's coming into force, a period \
      that stops for the chambers between their sessions. Core's deadline is a period within \
      which the next step must come, and has no form for one that runs from the day a law comes \
      into force, or for one that stops between sessions. The text gives the steps and the cell \
      cannot write them: each route's are the version's, and the proposal must reach the King \
      within that period. `human` stands in for them."

/-- How long a member of the first bench serves who was designated after the others, under the
Constitution alone. -/
def later1978 : Blocker :=
  .human clots "A los tres años de la elección por vez primera de los miembros del Tribunal \
    Constitucional"
    "How long a member of the first bench serves who was designated after the others: the ninth \
      transitional provision of the Constitution counts its two lots from the first election of \
      the members, and does not say which day that is when they were not all elected on one. \
      Such a member serves until a lot or a renewal counted from the others' election, which is \
      not three, six or nine years from their own, and a tenure writes a term only as a number. \
      The text gives the answer and the cell cannot write it, so `human` stands in for it."

/-- How long a member of the first bench serves who was designated after the first designation,
from 25 October 1979. -/
def later1979 : Blocker :=
  .human olots "de aquella otra en que se produjo la inicial designación de los Magistrados"
    "How long a member of the first bench serves who was designated after the first designation, \
      as the first transitional provision of the Organic Law lets the Court be constituted once \
      eight are named: the third transitional provision counts the two lots from the first \
      designation, so such a member serves until a lot or a renewal counted from the others' \
      designation, which is not three, six or nine years from their own, and a tenure writes a \
      term only as a number. The text gives the answer and the cell cannot write it, so `human` \
      stands in for it."

/-- A member who fills an early vacancy serves the time the one they replace had left, in the
wording of 5 November 2010. -/
def rest2010 : Blocker :=
  .human o16vacancyy2010 "por el tiempo que a éste restase"
    "How long a member serves who fills a vacancy that a cause other than the end of the term \
      left: article 16.5 of the Organic Law has them serve the time the member they replace had \
      left, which turns on the day the vacancy fell, and a tenure writes a term only as a number. \
      Whether article 16.4 then bars another period straight after turns on the same time, since \
      it lets one who held the office three years or less be proposed again. The text gives the \
      answer and the cell cannot write it, so `human` stands in for it."

/-- A member designated in a late renewal serves nine years less the delay, in the wording of
5 November 2010. -/
def delay2010 : Blocker :=
  .human o16delayy2010 "se les restará del mandato el tiempo de retraso en la renovación"
    "How long a member serves who is designated in a renewal by thirds that came late: article \
      16.5 of the Organic Law takes the delay off their nine years, which turns on how late the \
      renewal came, and a tenure writes a term only as a number. Whether article 16.4 then bars \
      another period straight after turns on the time left, since it lets one who held the office \
      three years or less be proposed again. The text gives the answer and the cell cannot write \
      it, so `human` stands in for it."

/-- A member who fills an early vacancy serves the time the one they replace had left, in the
wording of 22 August 2024. -/
def rest2024 : Blocker :=
  .human o16vacancyy2024 "por el tiempo que a éste restase"
    "How long a member serves who fills a vacancy that a cause other than the end of the term \
      left: article 16.5 of the Organic Law has them serve the time the member they replace had \
      left, which turns on the day the vacancy fell, and a tenure writes a term only as a number. \
      Whether article 16.4 then bars another period straight after turns on the same time, since \
      it lets one who held the office three years or less be proposed again. The text gives the \
      answer and the cell cannot write it, so `human` stands in for it."

/-- A member designated in a late renewal serves nine years less the delay, in the wording of
22 August 2024. -/
def delay2024 : Blocker :=
  .human o16delayy2024 "se les restará del mandato el tiempo de retraso en la renovación"
    "How long a member serves who is designated in a renewal by thirds that came late: article \
      16.5 of the Organic Law takes the delay off their nine years, which turns on how late the \
      renewal came, and a tenure writes a term only as a number. Whether article 16.4 then bars \
      another period straight after turns on the time left, since it lets one who held the office \
      three years or less be proposed again. The text gives the answer and the cell cannot write \
      it, so `human` stands in for it."

/-- At least three fifths of all the members. -/
def threeFifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- More than half of the members who take part. -/
def simpleMajority : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- At least three quarters of all the members. -/
def threeQuarters : VoteThreshold :=
  { share := { num := 3, den := 4 }, base := .allMembers, bound := .atLeast }

/-- The Court's quorum: at least two thirds of its members present. -/
def quorum : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- The King names the members. -/
def king : Step := .decision .headOfState

/-- The Congress votes by three fifths of its members. -/
def congressVote : Step := .vote .lowerChamber [threeFifths]

/-- The Senate votes by three fifths of its members. -/
def senateVote : Step := .vote .upperChamber [threeFifths]

/-- The council's plenary votes by three fifths of its members. -/
def councilVote : Step := .vote .judicialCouncil [threeFifths]

/-- The Senate's Comisión de Nombramientos chooses as many candidates as seats for the plenary. -/
def committee : Step := .decision (.other "Comisión de Nombramientos")

/-- Nine years, under the Constitution alone, with nothing on serving again. -/
def term1978 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .unlimited } [c159term]

/-- Nine years, and no second term in a row, in the wording of 25 October 1979. -/
def term1979 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .consecutive 1 }
    [c159term, o16y1979]

/-- Nine years, and no second term in a row, in the wording of 26 May 2007. -/
def term2007 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .consecutive 1 }
    [c159term, o16y2007]

/-- Nine years, and no second term in a row, in the wording of 5 November 2010. -/
def term2010 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .consecutive 1 }
    [c159term, o16y2010]

/-- Nine years, and no second term in a row, in the wording of 22 August 2024. -/
def term2024 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .consecutive 1 }
    [c159term, o16y2024]

/-- Nine years, with no limit, for one who has held the office three years or less, in the wording
of 25 October 1979. -/
def unbarred1979 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .unlimited }
    [c159term, o16y1979]

/-- Nine years, with no limit, for one who has held the office three years or less, in the wording
of 26 May 2007. -/
def unbarred2007 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .unlimited }
    [c159term, o16y2007]

/-- Nine years, with no limit, for one who has held the office three years or less, in the wording
of 5 November 2010. -/
def unbarred2010 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .unlimited }
    [c159term, o16y2010]

/-- Nine years, with no limit, for one who has held the office three years or less, in the wording
of 22 August 2024. -/
def unbarred2024 : Outcome Tenure :=
  .determined { term := some { count := 9, unit := .year }, limit := .unlimited }
    [c159term, o16y2024]

/-- Three years, for the first lot, under the Constitution alone. -/
def lotOne1978 : Outcome Tenure :=
  .determined { term := some { count := 3, unit := .year }, limit := .unlimited } [clots]

/-- Six years, for the second lot, under the Constitution alone: another three years after the
first lot. -/
def lotTwo1978 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .unlimited } [clots]

/-- Three years, for the first lot, whom the limit does not bar, in the wording of
25 October 1979. -/
def lotOne1979 : Outcome Tenure :=
  .determined { term := some { count := 3, unit := .year }, limit := .unlimited }
    [clots, olots, olotlimit, o16y1979]

/-- Six years, for the second lot, and no second term in a row, in the wording of
25 October 1979. -/
def lotTwo1979 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .consecutive 1 }
    [clots, olots, o16y1979]

/-- Six years, for the second lot, with no limit for one who has held the office three years or
less, in the wording of 25 October 1979. -/
def lotTwoUnbarred1979 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .unlimited }
    [clots, olots, o16y1979]

/-- Three years, for the first lot, whom the limit does not bar, in the wording of
26 May 2007. -/
def lotOne2007 : Outcome Tenure :=
  .determined { term := some { count := 3, unit := .year }, limit := .unlimited }
    [clots, olots, olotlimit, o16y2007]

/-- Six years, for the second lot, and no second term in a row, in the wording of
26 May 2007. -/
def lotTwo2007 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .consecutive 1 }
    [clots, olots, o16y2007]

/-- Six years, for the second lot, with no limit for one who has held the office three years or
less, in the wording of 26 May 2007. -/
def lotTwoUnbarred2007 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .unlimited }
    [clots, olots, o16y2007]

/-- Three years, for the first lot, whom the limit does not bar, in the wording of
5 November 2010. -/
def lotOne2010 : Outcome Tenure :=
  .determined { term := some { count := 3, unit := .year }, limit := .unlimited }
    [clots, olots, olotlimit, o16y2010]

/-- Six years, for the second lot, and no second term in a row, in the wording of
5 November 2010. -/
def lotTwo2010 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .consecutive 1 }
    [clots, olots, o16y2010]

/-- Six years, for the second lot, with no limit for one who has held the office three years or
less, in the wording of 5 November 2010. -/
def lotTwoUnbarred2010 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .unlimited }
    [clots, olots, o16y2010]

/-- Three years, for the first lot, whom the limit does not bar, in the wording of
22 August 2024. -/
def lotOne2024 : Outcome Tenure :=
  .determined { term := some { count := 3, unit := .year }, limit := .unlimited }
    [clots, olots, olotlimit, o16y2024]

/-- Six years, for the second lot, and no second term in a row, in the wording of
22 August 2024. -/
def lotTwo2024 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .consecutive 1 }
    [clots, olots, o16y2024]

/-- Six years, for the second lot, with no limit for one who has held the office three years or
less, in the wording of 22 August 2024. -/
def lotTwoUnbarred2024 : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .unlimited }
    [clots, olots, o16y2024]

/-- A member of the first bench designated after the others, under the Constitution alone. -/
def joined1978 : Outcome Tenure := .undetermined [later1978]

/-- A member of the first bench designated after the first designation, from 25 October 1979. -/
def joined1979 : Outcome Tenure := .undetermined [later1979]

/-- The rest of the term, for one who fills an early vacancy, in the wording of 5 November 2010. -/
def remainder2010 : Outcome Tenure := .undetermined [rest2010]

/-- The rest of the term, for one who fills an early vacancy, in the wording of 22 August 2024. -/
def remainder2024 : Outcome Tenure := .undetermined [rest2024]

/-- Nine years less the delay, in a late renewal, in the wording of 5 November 2010. -/
def shortened2010 : Outcome Tenure := .undetermined [delay2010]

/-- Nine years less the delay, in a late renewal, in the wording of 22 August 2024. -/
def shortened2024 : Outcome Tenure := .undetermined [delay2024]

/-- Under the Constitution alone: the organic law sets the members' statute. -/
def removal1978 : Outcome (List Removal) :=
  .delegated (.body .legislature) [c159fixed, c165]

/-- Removal by the Court in plenary, citing article 90.1 in the wording of 25 October 1979: by a
simple majority for incapacity or an incompatibility that arises in office, and by three quarters
of its members for the other causes, each with two thirds of its members present. -/
def removal1979 : Outcome (List Removal) :=
  .determined
    [.forCause [.vote .apexCourt [simpleMajority] [quorum]],
     .forCause [.vote .apexCourt [threeQuarters] [quorum]]]
    [o22, o23causes, o23vote, o14, o90y1979]

/-- The same two ways, citing article 90.1 in the wording of 26 May 2007. -/
def removal2007 : Outcome (List Removal) :=
  .determined
    [.forCause [.vote .apexCourt [simpleMajority] [quorum]],
     .forCause [.vote .apexCourt [threeQuarters] [quorum]]]
    [o22, o23causes, o23vote, o14, o90y2007]

/-- The Congress's four, under the Constitution alone. -/
def congressGap1978 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .undetermined [congress1977]
        appoint := .determined [congressVote, king] [c159]
        confirm := .determined [] [c159]
        term := term1978
        remove := removal1978 } }

/-- The Congress's four, from the Organic Law of the Constitutional Court. -/
def congressGap1979 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .undetermined [congress1977]
        appoint := .determined [congressVote, king] [c159]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Congress's four, from its Standing Orders of 1982. -/
def congressGroups1982 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d204y1982]
        appoint := .determined [congressVote, king] [c159, d204votey1982]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Congress's four, from the wording of 26 May 2007 of the Organic Law. -/
def congressGroups2007 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d204y1982]
        appoint := .determined [congressVote, king] [c159, d204votey1982]
        confirm := .determined [] [c159]
        term := term2007
        remove := removal2007 } }

/-- The Congress's four, from the wording of 5 November 2010 of the Organic Law. -/
def congressGroups2010 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d204y1982]
        appoint := .determined [congressVote, king] [c159, d204votey1982]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The Congress's four, from the wording of 22 August 2024 of the Organic Law. -/
def congressGroups2024 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d204y1982]
        appoint := .determined [congressVote, king] [c159, d204votey1982]
        confirm := .determined [] [c159]
        term := term2024
        remove := removal2007 } }

/-- The Congress's four, from the wording of 31 July 2025 of its Standing Orders. -/
def congressGroups2025 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [d204y2025]
        appoint := .determined [congressVote, king] [c159, d204votey2025]
        confirm := .determined [] [c159]
        term := term2024
        remove := removal2007 } }

/-- The Senate's four, under the Constitution alone. -/
def senateGap1978 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .undetermined [senate1982]
        appoint := .determined [senateVote, king] [c159]
        confirm := .determined [] [c159]
        term := term1978
        remove := removal1978 } }

/-- The Senate's four, from the Organic Law of the Constitutional Court. -/
def senateGap1979 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .undetermined [senate1982]
        appoint := .determined [senateVote, king] [c159]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Senate's four, from its Standing Orders of 1994. -/
def senateGroups1994 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate :=
          .determined (.only [.actor .parties, .members .upperChamber (.number 10)]) [s184y1994]
        appoint := .determined [senateVote, king] [c159, s184votey1994]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Senate's four, from the wording of 16 June 2000 of its Standing Orders. -/
def senateGroups2000 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [s184y2000]
        appoint := .determined [senateVote, king] [c159, s186y2000]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Senate's four, from 7 May 2002, citing article 184 in the wording of 29 June 2001. -/
def senateGroups2002 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [s184y2001]
        appoint := .determined [senateVote, king] [c159, s186y2000]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Senate's four, elected among the regional assemblies' candidates from 26 May 2007. -/
def senateAssemblies2007 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .regions]) [o16senatey2007]
        appoint := .determined [senateVote, king] [c159, s186y2000]
        confirm := .determined [] [c159]
        term := term2007
        remove := removal2007 } }

/-- The Senate's four, with the Comisión de Nombramientos from 23 November 2007. -/
def senateCommittee2007 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate :=
          .determined (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")])
            [o16senatey2007, s184electiony2007, s184assemblyy2007, s184committeey2007]
        appoint := .determined [committee, senateVote, king] [c159, s184committeey2007, s186y2000]
        confirm := .determined [] [c159]
        term := term2007
        remove := removal2007 } }

/-- The Senate's four, from the wording of 5 November 2010 of the Organic Law. -/
def senateCommittee2010 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate :=
          .determined (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")])
            [o16senatey2010, s184electiony2007, s184assemblyy2007, s184committeey2007]
        appoint := .determined [committee, senateVote, king] [c159, s184committeey2007, s186y2000]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The Senate's four, from the wording of 22 August 2024 of the Organic Law. -/
def senateCommittee2024 : Route :=
  { seats := .determined (.exactly 4) [c159]
    appointment :=
      { nominate :=
          .determined (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")])
            [o16senatey2024, s184electiony2007, s184assemblyy2007, s184committeey2007]
        appoint := .determined [committee, senateVote, king] [c159, s184committeey2007, s186y2000]
        confirm := .determined [] [c159]
        term := term2024
        remove := removal2007 } }

/-- The Government's two, under the Constitution alone. -/
def government1978 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .cabinet]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term1978
        remove := removal1978 } }

/-- The Government's two, from the Organic Law of the Constitutional Court. -/
def government1979 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .cabinet]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The Government's two, from the wording of 26 May 2007 of the Organic Law. -/
def government2007 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .cabinet]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term2007
        remove := removal2007 } }

/-- The Government's two, from the wording of 5 November 2010 of the Organic Law. -/
def government2010 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .cabinet]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The Government's two, from the wording of 22 August 2024 of the Organic Law. -/
def government2024 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .cabinet]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term2024
        remove := removal2007 } }

/-- The council's two, under the Constitution alone: the council is the mover. -/
def councilAlone1978 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term1978
        remove := removal1978 } }

/-- The council's two, from the Organic Law of the Constitutional Court, still under the
Constitution alone. -/
def councilAlone1979 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [c159]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from the Organic Law 1/1980 on the council: its plenary proposes them, and
no text gives that proposal a majority of its own, so the council is the mover. -/
def councilPlenary1980 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [c159, g2court, g31, g31court]
        appoint := .determined [king] [c159]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from the Organic Law of the Judiciary, in the wording of 3 July 1985. -/
def councilVote1985 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y1985]
        appoint := .determined [councilVote, king] [c159, j127y1985]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from 16 June 2000, citing article 127 in the wording of 9 December 1994. -/
def councilVote2000 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y1994]
        appoint := .determined [councilVote, king] [c159, j127y1994]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from the wording of 7 May 2002 of article 127. -/
def councilVote2002 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y2002]
        appoint := .determined [councilVote, king] [c159, j127y2002]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from the wording of 30 December 2004 of article 127. -/
def councilVote2004 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y2004, j127courty2004]
        appoint := .determined [councilVote, king]
          [c159, j127y2004, j127courty2004, j127basey2004]
        confirm := .determined [] [c159]
        term := term1979
        remove := removal1979 } }

/-- The council's two, from the wording of 26 May 2007 of the Organic Law of the Constitutional
Court. -/
def councilVote2007 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y2004, j127courty2004]
        appoint := .determined [councilVote, king]
          [c159, j127y2004, j127courty2004, j127basey2004]
        confirm := .determined [] [c159]
        term := term2007
        remove := removal2007 } }

/-- The council's two, from the wording of 5 November 2010 of the Organic Law of the Constitutional
Court. -/
def councilVote2010 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j127y2004, j127courty2004]
        appoint := .determined [councilVote, king]
          [c159, j127y2004, j127courty2004, j127basey2004]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The council's two, from article 599 in the wording of 30 June 2013: three fifths of a base no
text states. -/
def councilBase2013 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j599y2013]
        appoint := .undetermined [base2013]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The council's two, from 31 March 2021, citing article 599 in the wording of 18 January 2019. -/
def councilBase2019 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j599y2019]
        appoint := .undetermined [base2019]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The council's two, from article 599 in the wording of 29 July 2022. -/
def councilBase2022 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j599y2022]
        appoint := .undetermined [base2022]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The council's two, on the days the mirror marks article 599 as not held. -/
def councilGap2024 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .undetermined [marker599]
        appoint := .undetermined [marker599]
        confirm := .determined [] [c159]
        term := term2010
        remove := removal2007 } }

/-- The council's two, from article 599 in the wording of 22 August 2024. -/
def councilBase2024 : Route :=
  { seats := .determined (.exactly 2) [c159]
    appointment :=
      { nominate := .noRule searches [j599y2024]
        appoint := .undetermined [base2024]
        confirm := .determined [] [c159]
        term := term2024
        remove := removal2007 } }

/-- A route with another tenure, for a class whose term the text gives otherwise. -/
def retime : Route → Outcome Tenure → Route :=
  fun r t =>
    { seats := r.seats
      appointment :=
        { nominate := r.appointment.nominate
          appoint := r.appointment.appoint
          confirm := r.appointment.confirm
          term := t
          remove := r.appointment.remove } }

/-- A route of the first bench, from 25 October 1979: steps that the first transitional provision's
three months keep the cell from writing, and the tenure of its seat. -/
def bench : Route → Outcome (List Step) → Outcome Tenure → Route :=
  fun r s t =>
    { seats := r.seats
      appointment :=
        { nominate := r.appointment.nominate
          appoint := s
          confirm := r.appointment.confirm
          term := t
          remove := r.appointment.remove } }

/-- The first bench's steps, where the version's are determined. -/
def proposals : Outcome (List Step) := .undetermined [firstProposals]

/-- The first bench's steps on the council's route from 30 June 2013, whose base is also open. -/
def proposals2013 : Outcome (List Step) := .undetermined [base2013, firstProposals]

/-- The same, citing article 599 in the wording of 18 January 2019. -/
def proposals2019 : Outcome (List Step) := .undetermined [base2019, firstProposals]

/-- The same, citing article 599 in the wording of 29 July 2022. -/
def proposals2022 : Outcome (List Step) := .undetermined [base2022, firstProposals]

/-- The same, on the days the mirror marks article 599 as not held. -/
def proposalsMarker : Outcome (List Step) := .undetermined [marker599, firstProposals]

/-- The same, citing article 599 in the wording of 22 August 2024. -/
def proposals2024 : Outcome (List Step) := .undetermined [base2024, firstProposals]

/-- The council's route while the council is in office past its term, from 31 March 2021 to 28
July 2022: article 570 bis leaves it no proposal of the Court's members to make. -/
def outgoing : Route → Route :=
  fun r =>
    { seats := r.seats
      appointment :=
        { nominate := .notApplicable
            "A council in office past its term may not propose a member of the \
              Tribunal Constitucional: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [j570y2021, j570ordinaryy2021]
          appoint := .notApplicable
            "A council in office past its term may not propose a member of the \
              Tribunal Constitucional: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [j570y2021, j570ordinaryy2021]
          confirm := .notApplicable
            "A council in office past its term may not propose a member of the \
              Tribunal Constitucional: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [j570y2021, j570ordinaryy2021]
          term := r.appointment.term
          remove := r.appointment.remove } }

/-- The council's route from 31 March 2021 to 28 July 2022, as the council in office past its term
gives it where it is. -/
def council2021 : Local → Route → Route :=
  fun l r => if l.lapsed then outgoing r else r

/-- In the version from 29 December 1978: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince1978 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, c159fixed, c165, clots]
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGap1978 lotOne1978,
             retime senateGap1978 lotOne1978,
             retime government1978 lotOne1978,
             retime councilAlone1978 lotOne1978]
            [c159] }
        [c159, c159term, c159fixed, c165, clots] }

/-- In the version from 29 December 1978: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince1978 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, c159fixed, c165, clots]
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGap1978 lotTwo1978,
             retime senateGap1978 lotTwo1978,
             retime government1978 lotTwo1978,
             retime councilAlone1978 lotTwo1978]
            [c159] }
        [c159, c159term, c159fixed, c165, clots] }

/-- In the version from 29 December 1978: a member of the first bench designated after the others.
-/
def laterSince1978 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, c159fixed, c165, clots]
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGap1978 joined1978,
             retime senateGap1978 joined1978,
             retime government1978 joined1978,
             retime councilAlone1978 joined1978]
            [c159] }
        [c159, c159term, c159fixed, c165, clots] }

/-- The Constitution alone. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1979, month := 10, day := 24 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, under the Constitution alone."
        basis := [c159, c159term, c159fixed, c165]
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGap1978, senateGap1978, government1978,
                councilAlone1978] [c159] }
            [c159, c159term, c159fixed, c165] }
    exceptions := [firstLotSince1978, secondLotSince1978, laterSince1978] }

/-- In the version from 25 October 1979: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince1979 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979]
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGap1979 unbarred1979,
             retime senateGap1979 unbarred1979,
             retime government1979 unbarred1979,
             retime councilAlone1979 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979] }

/-- In the version from 25 October 1979: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince1979 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst]
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilAlone1979 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst] }

/-- In the version from 25 October 1979: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince1979 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst,
      olots, olotlimit]
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals lotOne1979,
             bench senateGap1979 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilAlone1979 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst, olots,
          olotlimit] }

/-- In the version from 25 October 1979: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince1979 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst,
      olots]
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilAlone1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst, olots] }

/-- In the version from 25 October 1979: a member of the first bench designated after the others. -/
def laterSince1979 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst,
      oeight, olots]
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals joined1979,
             bench senateGap1979 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilAlone1979 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, clots, ofirst, oeight,
          olots] }

/-- The Organic Law of the Constitutional Court, before any law on the council. -/
def since1979 : Rule Local Answer :=
  { inForce := { start := { year := 1979, month := 10, day := 25 },
                 stop := some { year := 1980, month := 1, day := 31 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, from the Organic Law of the Constitutional Court."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979]
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGap1979, senateGap1979, government1979,
                councilAlone1979] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979] }
    exceptions := [briefSince1979, foundingSince1979, firstLotSince1979, secondLotSince1979,
      laterSince1979] }

/-- In the version from 1 February 1980: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince1980 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
      g31court]
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGap1979 unbarred1979,
             retime senateGap1979 unbarred1979,
             retime government1979 unbarred1979,
             retime councilPlenary1980 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31, g31court] }

/-- In the version from 1 February 1980: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince1980 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
      g31court, clots, ofirst]
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilPlenary1980 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31, g31court,
          clots, ofirst] }

/-- In the version from 1 February 1980: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince1980 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
      g31court, clots, ofirst, olots, olotlimit]
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals lotOne1979,
             bench senateGap1979 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilPlenary1980 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31, g31court,
          clots, ofirst, olots, olotlimit] }

/-- In the version from 1 February 1980: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince1980 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
      g31court, clots, ofirst, olots]
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilPlenary1980 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31, g31court,
          clots, ofirst, olots] }

/-- In the version from 1 February 1980: a member of the first bench designated after the others. -/
def laterSince1980 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
      g31court, clots, ofirst, oeight, olots]
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGap1979 proposals joined1979,
             bench senateGap1979 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilPlenary1980 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31, g31court,
          clots, ofirst, oeight, olots] }

/-- The Organic Law 1/1980 on the council, which the mirror dates 1 February 1980. -/
def since1980 : Rule Local Answer :=
  { inForce := { start := { year := 1980, month := 2, day := 1 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the council's law of 1980."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
          g31court]
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGap1979, senateGap1979, government1979,
                councilPlenary1980] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, g2court, g31,
              g31court] }
    exceptions := [briefSince1980, foundingSince1980, firstLotSince1980, secondLotSince1980,
      laterSince1980] }

/-- In the version from 24 February 1982: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince1982 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, g2court, g31, g31court]
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGap1979 unbarred1979,
             retime government1979 unbarred1979,
             retime councilPlenary1980 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          g2court, g31, g31court] }

/-- In the version from 24 February 1982: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince1982 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, g2court, g31, g31court, clots, ofirst]
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilPlenary1980 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          g2court, g31, g31court, clots, ofirst] }

/-- In the version from 24 February 1982: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince1982 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, g2court, g31, g31court, clots, ofirst, olots, olotlimit]
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGap1979 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilPlenary1980 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          g2court, g31, g31court, clots, ofirst, olots, olotlimit] }

/-- In the version from 24 February 1982: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince1982 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, g2court, g31, g31court, clots, ofirst, olots]
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilPlenary1980 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          g2court, g31, g31court, clots, ofirst, olots] }

/-- In the version from 24 February 1982: a member of the first bench designated after the others.
-/
def laterSince1982 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, g2court, g31, g31court, clots, ofirst, oeight, olots]
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGap1979 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilPlenary1980 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          g2court, g31, g31court, clots, ofirst, oeight, olots] }

/-- The Congress's Standing Orders of 1982. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 },
                 stop := some { year := 1985, month := 7, day := 2 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Congress's Standing Orders."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, g2court, g31, g31court]
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGap1979, government1979,
                councilPlenary1980] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, g2court, g31, g31court] }
    exceptions := [briefSince1982, foundingSince1982, firstLotSince1982, secondLotSince1982,
      laterSince1982] }

/-- In the version from 3 July 1985: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince1985 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, j127y1985]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGap1979 unbarred1979,
             retime government1979 unbarred1979,
             retime councilVote1985 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          j127y1985] }

/-- In the version from 3 July 1985: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince1985 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, j127y1985, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGap1979 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilVote1985 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          j127y1985, clots, ofirst] }

/-- In the version from 3 July 1985: a member of the first bench whom the first lot picks, for three
years. -/
def firstLotSince1985 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, j127y1985, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGap1979 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilVote1985 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          j127y1985, clots, ofirst, olots, olotlimit] }

/-- In the version from 3 July 1985: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince1985 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, j127y1985, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGap1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilVote1985 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          j127y1985, clots, ofirst, olots] }

/-- In the version from 3 July 1985: a member of the first bench designated after the others. -/
def laterSince1985 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, j127y1985, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGap1979 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilVote1985 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          j127y1985, clots, ofirst, oeight, olots] }

/-- The Organic Law of the Judiciary, in the wording of 3 July 1985. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 7, day := 3 },
                 stop := some { year := 1994, month := 5, day := 9 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Organic Law of the Judiciary."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, j127y1985]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGap1979, government1979,
                councilVote1985] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, j127y1985] }
    exceptions := [briefSince1985, foundingSince1985, firstLotSince1985, secondLotSince1985,
      laterSince1985] }

/-- In the version from 10 May 1994: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince1994 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y1994, s184votey1994, j127y1985]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGroups1994 unbarred1979,
             retime government1979 unbarred1979,
             retime councilVote1985 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y1994, s184votey1994, j127y1985] }

/-- In the version from 10 May 1994: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince1994 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y1994, s184votey1994, j127y1985, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGroups1994 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilVote1985 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y1994, s184votey1994, j127y1985, clots, ofirst] }

/-- In the version from 10 May 1994: a member of the first bench whom the first lot picks, for three
years. -/
def firstLotSince1994 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y1994, s184votey1994, j127y1985, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGroups1994 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilVote1985 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y1994, s184votey1994, j127y1985, clots, ofirst, olots, olotlimit] }

/-- In the version from 10 May 1994: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince1994 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y1994, s184votey1994, j127y1985, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGroups1994 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilVote1985 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y1994, s184votey1994, j127y1985, clots, ofirst, olots] }

/-- In the version from 10 May 1994: a member of the first bench designated after the others. -/
def laterSince1994 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y1994, s184votey1994, j127y1985, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGroups1994 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilVote1985 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y1994, s184votey1994, j127y1985, clots, ofirst, oeight, olots] }

/-- The Senate's Standing Orders of 1994. -/
def since1994 : Rule Local Answer :=
  { inForce := { start := { year := 1994, month := 5, day := 10 },
                 stop := some { year := 2000, month := 6, day := 15 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Senate's Standing Orders."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, s184y1994, s184votey1994, j127y1985]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGroups1994, government1979,
                councilVote1985] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, s184y1994, s184votey1994, j127y1985] }
    exceptions := [briefSince1994, foundingSince1994, firstLotSince1994, secondLotSince1994,
      laterSince1994] }

/-- In the version from 16 June 2000: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince2000 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2000, s186y2000, j127y1994]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGroups2000 unbarred1979,
             retime government1979 unbarred1979,
             retime councilVote2000 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2000, s186y2000, j127y1994] }

/-- In the version from 16 June 2000: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2000 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2000, s186y2000, j127y1994, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGroups2000 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilVote2000 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2000, s186y2000, j127y1994, clots, ofirst] }

/-- In the version from 16 June 2000: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2000 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2000, s186y2000, j127y1994, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGroups2000 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilVote2000 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2000, s186y2000, j127y1994, clots, ofirst, olots, olotlimit] }

/-- In the version from 16 June 2000: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince2000 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2000, s186y2000, j127y1994, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGroups2000 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilVote2000 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2000, s186y2000, j127y1994, clots, ofirst, olots] }

/-- In the version from 16 June 2000: a member of the first bench designated after the others. -/
def laterSince2000 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2000, s186y2000, j127y1994, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGroups2000 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilVote2000 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2000, s186y2000, j127y1994, clots, ofirst, oeight, olots] }

/-- The wording of 16 June 2000 of the Senate's Standing Orders: the parliamentary groups present
the candidates. -/
def since2000 : Rule Local Answer :=
  { inForce := { start := { year := 2000, month := 6, day := 16 },
                 stop := some { year := 2002, month := 5, day := 6 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Senate's groups presenting candidates."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, s184y2000, s186y2000, j127y1994]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGroups2000, government1979,
                councilVote2000] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, s184y2000, s186y2000, j127y1994] }
    exceptions := [briefSince2000, foundingSince2000, firstLotSince2000, secondLotSince2000,
      laterSince2000] }

/-- In the version from 7 May 2002: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince2002 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2002]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGroups2002 unbarred1979,
             retime government1979 unbarred1979,
             retime councilVote2002 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2002] }

/-- In the version from 7 May 2002: a member of the first bench whom neither lot picks, named within
the three months of the first transitional provision. -/
def foundingSince2002 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2002, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGroups2002 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilVote2002 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2002, clots, ofirst] }

/-- In the version from 7 May 2002: a member of the first bench whom the first lot picks, for three
years. -/
def firstLotSince2002 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2002, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGroups2002 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilVote2002 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2002, clots, ofirst, olots, olotlimit] }

/-- In the version from 7 May 2002: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince2002 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2002, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGroups2002 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilVote2002 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2002, clots, ofirst, olots] }

/-- In the version from 7 May 2002: a member of the first bench designated after the others. -/
def laterSince2002 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2002, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGroups2002 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilVote2002 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2002, clots, ofirst, oeight, olots] }

/-- The wording of 7 May 2002 of article 127 of the Organic Law of the Judiciary. -/
def since2002 : Rule Local Answer :=
  { inForce := { start := { year := 2002, month := 5, day := 7 },
                 stop := some { year := 2004, month := 12, day := 29 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 127 in the wording of 2002."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, s184y2001, s186y2000, j127y2002]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGroups2002, government1979,
                councilVote2002] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, s184y2001, s186y2000, j127y2002] }
    exceptions := [briefSince2002, foundingSince2002, firstLotSince2002, secondLotSince2002,
      laterSince2002] }

/-- In the version from 30 December 2004: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince2004 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups1982 unbarred1979,
             retime senateGroups2002 unbarred1979,
             retime government1979 unbarred1979,
             retime councilVote2004 unbarred1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004] }

/-- In the version from 30 December 2004: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2004 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals (if l.brief then unbarred1979 else term1979),
             bench senateGroups2002 proposals (if l.brief then unbarred1979 else term1979),
             bench government1979 proposals (if l.brief then unbarred1979 else term1979),
             bench councilVote2004 proposals (if l.brief then unbarred1979 else term1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst] }

/-- In the version from 30 December 2004: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2004 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals lotOne1979,
             bench senateGroups2002 proposals lotOne1979,
             bench government1979 proposals lotOne1979,
             bench councilVote2004 proposals lotOne1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots,
          olotlimit] }

/-- In the version from 30 December 2004: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince2004 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals
               (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench senateGroups2002 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench government1979 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979),
             bench councilVote2004 proposals (if l.brief then lotTwoUnbarred1979 else lotTwo1979)]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots] }

/-- In the version from 30 December 2004: a member of the first bench designated after the others.
-/
def laterSince2004 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
      d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups1982 proposals joined1979,
             bench senateGroups2002 proposals joined1979,
             bench government1979 proposals joined1979,
             bench councilVote2004 proposals joined1979]
            [c159] }
        [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982, d204votey1982,
          s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, oeight,
          olots] }

/-- The wording of 30 December 2004 of article 127 of the Organic Law of the Judiciary. -/
def since2004 : Rule Local Answer :=
  { inForce := { start := { year := 2004, month := 12, day := 30 },
                 stop := some { year := 2007, month := 5, day := 25 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 127 in the wording of 2004."
        basis := [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
          d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups1982, senateGroups2002, government1979,
                councilVote2004] [c159] }
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979, d204y1982,
              d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004] }
    exceptions := [briefSince2004, foundingSince2004, firstLotSince2004, secondLotSince2004,
      laterSince2004] }

/-- In the version from 26 May 2007: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSinceMay2007 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2007 unbarred2007,
             retime senateAssemblies2007 unbarred2007,
             retime government2007 unbarred2007,
             retime councilVote2007 unbarred2007]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004] }

/-- In the version from 26 May 2007: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSinceMay2007 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals (if l.brief then unbarred2007 else term2007),
             bench senateAssemblies2007 proposals (if l.brief then unbarred2007 else term2007),
             bench government2007 proposals (if l.brief then unbarred2007 else term2007),
             bench councilVote2007 proposals (if l.brief then unbarred2007 else term2007)]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots,
          ofirst] }

/-- In the version from 26 May 2007: a member of the first bench whom the first lot picks, for three
years. -/
def firstLotSinceMay2007 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals lotOne2007,
             bench senateAssemblies2007 proposals lotOne2007,
             bench government2007 proposals lotOne2007,
             bench councilVote2007 proposals lotOne2007]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots,
          ofirst, olots, olotlimit] }

/-- In the version from 26 May 2007: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSinceMay2007 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals
               (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench senateAssemblies2007 proposals
               (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench government2007 proposals (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench councilVote2007 proposals (if l.brief then lotTwoUnbarred2007 else lotTwo2007)]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots,
          ofirst, olots] }

/-- In the version from 26 May 2007: a member of the first bench designated after the others. -/
def laterSinceMay2007 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst,
      oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals joined1979,
             bench senateAssemblies2007 proposals joined1979,
             bench government2007 proposals joined1979,
             bench councilVote2007 proposals joined1979]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004, clots,
          ofirst, oeight, olots] }

/-- The wording of 26 May 2007 of the Organic Law of the Constitutional Court: the Senate elects
among the regional assemblies' candidates. -/
def sinceMay2007 : Rule Local Answer :=
  { inForce := { start := { year := 2007, month := 5, day := 26 },
                 stop := some { year := 2007, month := 11, day := 22 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Senate electing among the assemblies' candidates."
        basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2007, senateAssemblies2007, government2007,
                councilVote2007] [c159] }
            [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004] }
    exceptions := [briefSinceMay2007, foundingSinceMay2007, firstLotSinceMay2007,
      secondLotSinceMay2007, laterSinceMay2007] }

/-- In the version from 23 November 2007: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSinceNovember2007 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2007 unbarred2007,
             retime senateCommittee2007 unbarred2007,
             retime government2007 unbarred2007,
             retime councilVote2007 unbarred2007]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004] }

/-- In the version from 23 November 2007: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSinceNovember2007 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals (if l.brief then unbarred2007 else term2007),
             bench senateCommittee2007 proposals (if l.brief then unbarred2007 else term2007),
             bench government2007 proposals (if l.brief then unbarred2007 else term2007),
             bench councilVote2007 proposals (if l.brief then unbarred2007 else term2007)]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst] }

/-- In the version from 23 November 2007: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSinceNovember2007 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals lotOne2007,
             bench senateCommittee2007 proposals lotOne2007,
             bench government2007 proposals lotOne2007,
             bench councilVote2007 proposals lotOne2007]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots, olotlimit] }

/-- In the version from 23 November 2007: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSinceNovember2007 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals
               (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench senateCommittee2007 proposals
               (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench government2007 proposals (if l.brief then lotTwoUnbarred2007 else lotTwo2007),
             bench councilVote2007 proposals (if l.brief then lotTwoUnbarred2007 else lotTwo2007)]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots] }

/-- In the version from 23 November 2007: a member of the first bench designated after the others.
-/
def laterSinceNovember2007 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2007 proposals joined1979,
             bench senateCommittee2007 proposals joined1979,
             bench government2007 proposals joined1979,
             bench councilVote2007 proposals joined1979]
            [c159] }
        [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, oeight, olots] }

/-- The wording of 23 November 2007 of the Senate's Standing Orders: the Comisión de
Nombramientos. -/
def sinceNovember2007 : Rule Local Answer :=
  { inForce := { start := { year := 2007, month := 11, day := 23 },
                 stop := some { year := 2010, month := 11, day := 4 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Senate's Comisión de Nombramientos."
        basis := [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2007, senateCommittee2007, government2007,
                councilVote2007] [c159] }
            [c159, c159term, o16y2007, o16senatey2007, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j127y2004, j127courty2004, j127basey2004] }
    exceptions := [briefSinceNovember2007, foundingSinceNovember2007, firstLotSinceNovember2007,
      secondLotSinceNovember2007, laterSinceNovember2007] }

/-- In the version from 5 November 2010: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince2010 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 unbarred2010,
             retime senateCommittee2010 unbarred2010,
             retime government2010 unbarred2010,
             retime councilVote2010 unbarred2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004] }

/-- In the version from 5 November 2010: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2010 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals (if l.brief then unbarred2010 else term2010),
             bench senateCommittee2010 proposals (if l.brief then unbarred2010 else term2010),
             bench government2010 proposals (if l.brief then unbarred2010 else term2010),
             bench councilVote2010 proposals (if l.brief then unbarred2010 else term2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst] }

/-- In the version from 5 November 2010: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2010 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals lotOne2010,
             bench senateCommittee2010 proposals lotOne2010,
             bench government2010 proposals lotOne2010,
             bench councilVote2010 proposals lotOne2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots, olotlimit] }

/-- In the version from 5 November 2010: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince2010 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench senateCommittee2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench government2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench councilVote2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, olots] }

/-- In the version from 5 November 2010: a member of the first bench designated after the others. -/
def laterSince2010 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals joined1979,
             bench senateCommittee2010 proposals joined1979,
             bench government2010 proposals joined1979,
             bench councilVote2010 proposals joined1979]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, clots, ofirst, oeight, olots] }

/-- In the version from 5 November 2010: a member who fills a vacancy that a cause other than the
end of the term left, for the rest of that term. -/
def vacancySince2010 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, o16vacancyy2010]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 remainder2010,
             retime senateCommittee2010 remainder2010,
             retime government2010 remainder2010,
             retime councilVote2010 remainder2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, o16vacancyy2010] }

/-- In the version from 5 November 2010: a member designated in a renewal by thirds that came late,
for nine years less the delay. -/
def delayedSince2010 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j127y2004, j127courty2004, j127basey2004, o16delayy2010]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 shortened2010,
             retime senateCommittee2010 shortened2010,
             retime government2010 shortened2010,
             retime councilVote2010 shortened2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004, o16delayy2010] }

/-- The wording of 5 November 2010 of article 16 of the Organic Law of the Constitutional Court: a
member who fills an early vacancy serves the rest of the term, and one designated in a late renewal
nine years less the delay. -/
def since2010 : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 11, day := 5 },
                 stop := some { year := 2013, month := 6, day := 29 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 16 in the wording of 2010."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j127y2004, j127courty2004, j127basey2004]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2010, senateCommittee2010, government2010,
                councilVote2010] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j127y2004, j127courty2004, j127basey2004] }
    exceptions := [briefSince2010, foundingSince2010, firstLotSince2010, secondLotSince2010,
      laterSince2010, vacancySince2010, delayedSince2010] }

/-- In the version from 30 June 2013: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince2013 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 unbarred2010,
             retime senateCommittee2010 unbarred2010,
             retime government2010 unbarred2010,
             retime councilBase2013 unbarred2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013] }

/-- In the version from 30 June 2013: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2013 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals (if l.brief then unbarred2010 else term2010),
             bench senateCommittee2010 proposals (if l.brief then unbarred2010 else term2010),
             bench government2010 proposals (if l.brief then unbarred2010 else term2010),
             bench councilBase2013 proposals2013 (if l.brief then unbarred2010 else term2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, clots, ofirst] }

/-- In the version from 30 June 2013: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2013 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals lotOne2010,
             bench senateCommittee2010 proposals lotOne2010,
             bench government2010 proposals lotOne2010,
             bench councilBase2013 proposals2013 lotOne2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, clots, ofirst, olots, olotlimit] }

/-- In the version from 30 June 2013: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince2013 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench senateCommittee2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench government2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench councilBase2013 proposals2013
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, clots, ofirst, olots] }

/-- In the version from 30 June 2013: a member of the first bench designated after the others. -/
def laterSince2013 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals joined1979,
             bench senateCommittee2010 proposals joined1979,
             bench government2010 proposals joined1979,
             bench councilBase2013 proposals2013 joined1979]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, clots, ofirst, oeight, olots] }

/-- In the version from 30 June 2013: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySince2013 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, o16vacancyy2010]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 remainder2010,
             retime senateCommittee2010 remainder2010,
             retime government2010 remainder2010,
             retime councilBase2013 remainder2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, o16vacancyy2010] }

/-- In the version from 30 June 2013: a member designated in a renewal by thirds that came late, for
nine years less the delay. -/
def delayedSince2013 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2013, j630y2013, o16delayy2010]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 shortened2010,
             retime senateCommittee2010 shortened2010,
             retime government2010 shortened2010,
             retime councilBase2013 shortened2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013, o16delayy2010] }

/-- Article 599 of the Organic Law of the Judiciary, in the wording of 30 June 2013, in place of
articles 107 to 148. -/
def since2013 : Rule Local Answer :=
  { inForce := { start := { year := 2013, month := 6, day := 30 },
                 stop := some { year := 2021, month := 3, day := 30 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 599 of the Organic Law of the Judiciary."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2010, senateCommittee2010, government2010,
                councilBase2013] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2013, j630y2013] }
    exceptions := [briefSince2013, foundingSince2013, firstLotSince2013, secondLotSince2013,
      laterSince2013, vacancySince2013, delayedSince2013] }

/-- In the version from 31 March 2021: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince2021 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [retime congressGroups2010 unbarred2010,
             retime senateCommittee2010 unbarred2010,
             retime government2010 unbarred2010,
             council2021 l (retime councilBase2019 unbarred2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, j570y2021, j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2021 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, clots, ofirst, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals (if l.brief then unbarred2010 else term2010),
             bench senateCommittee2010 proposals (if l.brief then unbarred2010 else term2010),
             bench government2010 proposals (if l.brief then unbarred2010 else term2010),
             council2021 l
               (bench councilBase2019 proposals2019 (if l.brief then unbarred2010 else term2010))]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, clots, ofirst, j570y2021, j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2021 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, clots, ofirst, olots, olotlimit, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals lotOne2010,
             bench senateCommittee2010 proposals lotOne2010,
             bench government2010 proposals lotOne2010,
             council2021 l (bench councilBase2019 proposals2019 lotOne2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, clots, ofirst, olots, olotlimit, j570y2021,
          j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince2021 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, clots, ofirst, olots, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench senateCommittee2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench government2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             council2021 l
               (bench councilBase2019 proposals2019
                 (if l.brief then lotTwoUnbarred2010 else lotTwo2010))]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, clots, ofirst, olots, j570y2021, j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member of the first bench designated after the others. -/
def laterSince2021 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, clots, ofirst, oeight, olots, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals joined1979,
             bench senateCommittee2010 proposals joined1979,
             bench government2010 proposals joined1979,
             council2021 l (bench councilBase2019 proposals2019 joined1979)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, clots, ofirst, oeight, olots, j570y2021,
          j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySince2021 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, o16vacancyy2010, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [retime congressGroups2010 remainder2010,
             retime senateCommittee2010 remainder2010,
             retime government2010 remainder2010,
             council2021 l (retime councilBase2019 remainder2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, o16vacancyy2010, j570y2021, j570ordinaryy2021] }

/-- In the version from 31 March 2021: a member designated in a renewal by thirds that came late,
for nine years less the delay. -/
def delayedSince2021 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, o16delayy2010, j570y2021, j570ordinaryy2021]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [retime congressGroups2010 shortened2010,
             retime senateCommittee2010 shortened2010,
             retime government2010 shortened2010,
             council2021 l (retime councilBase2019 shortened2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, o16delayy2010, j570y2021, j570ordinaryy2021] }

/-- From 31 March 2021 to 28 July 2022: the council's two, while the council is in office past its
term, which article 570 bis leaves no proposal of them to make. -/
def lapsedSince2021 : Exception Local Answer :=
  { name := "council-in-office"
    summary := "The council's two, while the council is in office past its term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2019, j630y2019, j570y2021, j570ordinaryy2021]
    applies := fun _ l => l.lapsed && l.seat == .renewal && !l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [congressGroups2010,
             senateCommittee2010,
             government2010,
             outgoing councilBase2019]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019, j570y2021, j570ordinaryy2021] }

/-- Article 570 bis of the Organic Law of the Judiciary, in the wording of 31 March 2021: a council
in office past its term does only what the article lists, and the list has no proposal of the
Court's members. -/
def since2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 3, day := 31 },
                 stop := some { year := 2022, month := 7, day := 28 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 599 in the wording of 2019."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2019, j630y2019]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2010, senateCommittee2010, government2010,
                councilBase2019] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2019, j630y2019] }
    exceptions := [briefSince2021, foundingSince2021, firstLotSince2021, secondLotSince2021,
      laterSince2021, vacancySince2021, delayedSince2021, lapsedSince2021] }

/-- In the version from 29 July 2022: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince2022 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 unbarred2010,
             retime senateCommittee2010 unbarred2010,
             retime government2010 unbarred2010,
             retime councilBase2022 unbarred2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019] }

/-- In the version from 29 July 2022: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2022 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals (if l.brief then unbarred2010 else term2010),
             bench senateCommittee2010 proposals (if l.brief then unbarred2010 else term2010),
             bench government2010 proposals (if l.brief then unbarred2010 else term2010),
             bench councilBase2022 proposals2022 (if l.brief then unbarred2010 else term2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, clots, ofirst] }

/-- In the version from 29 July 2022: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2022 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals lotOne2010,
             bench senateCommittee2010 proposals lotOne2010,
             bench government2010 proposals lotOne2010,
             bench councilBase2022 proposals2022 lotOne2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, clots, ofirst, olots, olotlimit] }

/-- In the version from 29 July 2022: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince2022 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench senateCommittee2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench government2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench councilBase2022 proposals2022
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, clots, ofirst, olots] }

/-- In the version from 29 July 2022: a member of the first bench designated after the others. -/
def laterSince2022 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals joined1979,
             bench senateCommittee2010 proposals joined1979,
             bench government2010 proposals joined1979,
             bench councilBase2022 proposals2022 joined1979]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, clots, ofirst, oeight, olots] }

/-- In the version from 29 July 2022: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySince2022 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, o16vacancyy2010]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 remainder2010,
             retime senateCommittee2010 remainder2010,
             retime government2010 remainder2010,
             retime councilBase2022 remainder2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, o16vacancyy2010] }

/-- In the version from 29 July 2022: a member designated in a renewal by thirds that came late, for
nine years less the delay. -/
def delayedSince2022 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2022, j630y2019, o16delayy2010]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 shortened2010,
             retime senateCommittee2010 shortened2010,
             retime government2010 shortened2010,
             retime councilBase2022 shortened2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019, o16delayy2010] }

/-- The wordings of 29 July 2022 of articles 570 bis and 599 of the Organic Law of the Judiciary: a
council in office past its term may propose its two, and the proposal is to come within three
months of the end of the previous term. -/
def since2022 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 7, day := 29 },
                 stop := some { year := 2024, month := 8, day := 5 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 599 in the wording of 2022."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2022, j630y2019]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2010, senateCommittee2010, government2010,
                councilBase2022] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2022, j630y2019] }
    exceptions := [briefSince2022, foundingSince2022, firstLotSince2022, secondLotSince2022,
      laterSince2022, vacancySince2022, delayedSince2022] }

/-- In the version from 6 August 2024: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSinceMarker2024 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000]
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 unbarred2010,
             retime senateCommittee2010 unbarred2010,
             retime government2010 unbarred2010,
             retime councilGap2024 unbarred2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000] }

/-- In the version from 6 August 2024: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSinceMarker2024 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      clots, ofirst]
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals (if l.brief then unbarred2010 else term2010),
             bench senateCommittee2010 proposals (if l.brief then unbarred2010 else term2010),
             bench government2010 proposals (if l.brief then unbarred2010 else term2010),
             bench councilGap2024 proposalsMarker (if l.brief then unbarred2010 else term2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, clots, ofirst] }

/-- In the version from 6 August 2024: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSinceMarker2024 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      clots, ofirst, olots, olotlimit]
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals lotOne2010,
             bench senateCommittee2010 proposals lotOne2010,
             bench government2010 proposals lotOne2010,
             bench councilGap2024 proposalsMarker lotOne2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, clots, ofirst, olots, olotlimit] }

/-- In the version from 6 August 2024: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSinceMarker2024 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      clots, ofirst, olots]
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench senateCommittee2010 proposals
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench government2010 proposals (if l.brief then lotTwoUnbarred2010 else lotTwo2010),
             bench councilGap2024 proposalsMarker
               (if l.brief then lotTwoUnbarred2010 else lotTwo2010)]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, clots, ofirst, olots] }

/-- In the version from 6 August 2024: a member of the first bench designated after the others. -/
def laterSinceMarker2024 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      clots, ofirst, oeight, olots]
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2010 proposals joined1979,
             bench senateCommittee2010 proposals joined1979,
             bench government2010 proposals joined1979,
             bench councilGap2024 proposalsMarker joined1979]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, clots, ofirst, oeight, olots] }

/-- In the version from 6 August 2024: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySinceMarker2024 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      o16vacancyy2010]
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 remainder2010,
             retime senateCommittee2010 remainder2010,
             retime government2010 remainder2010,
             retime councilGap2024 remainder2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, o16vacancyy2010] }

/-- In the version from 6 August 2024: a member designated in a renewal by thirds that came late,
for nine years less the delay. -/
def delayedSinceMarker2024 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      o16delayy2010]
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2010 shortened2010,
             retime senateCommittee2010 shortened2010,
             retime government2010 shortened2010,
             retime councilGap2024 shortened2010]
            [c159] }
        [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, o16delayy2010] }

/-- The days the mirror marks article 599 as not held. -/
def sinceMarker2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 8, day := 6 },
                 stop := some { year := 2024, month := 8, day := 21 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, while the mirror holds no wording of article 599."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000]
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2010, senateCommittee2010, government2010,
                councilGap2024] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000] }
    exceptions := [briefSinceMarker2024, foundingSinceMarker2024, firstLotSinceMarker2024,
      secondLotSinceMarker2024, laterSinceMarker2024, vacancySinceMarker2024,
      delayedSinceMarker2024] }

/-- In the version from 22 August 2024: a member who has held the office for three years or less,
whom the limit on a second term in a row does not bar. -/
def briefSince2024 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2024 unbarred2024,
             retime senateCommittee2024 unbarred2024,
             retime government2024 unbarred2024,
             retime councilBase2024 unbarred2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024] }

/-- In the version from 22 August 2024: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2024 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2024 proposals (if l.brief then unbarred2024 else term2024),
             bench senateCommittee2024 proposals (if l.brief then unbarred2024 else term2024),
             bench government2024 proposals (if l.brief then unbarred2024 else term2024),
             bench councilBase2024 proposals2024 (if l.brief then unbarred2024 else term2024)]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst] }

/-- In the version from 22 August 2024: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2024 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2024 proposals lotOne2024,
             bench senateCommittee2024 proposals lotOne2024,
             bench government2024 proposals lotOne2024,
             bench councilBase2024 proposals2024 lotOne2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, olots, olotlimit] }

/-- In the version from 22 August 2024: a member of the first bench whom the second lot picks, for
six years. -/
def secondLotSince2024 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2024 proposals
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench senateCommittee2024 proposals
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench government2024 proposals (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench councilBase2024 proposals2024
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024)]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, olots] }

/-- In the version from 22 August 2024: a member of the first bench designated after the others. -/
def laterSince2024 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2024 proposals joined1979,
             bench senateCommittee2024 proposals joined1979,
             bench government2024 proposals joined1979,
             bench councilBase2024 proposals2024 joined1979]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, oeight, olots] }

/-- In the version from 22 August 2024: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySince2024 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, o16vacancyy2024]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2024 remainder2024,
             retime senateCommittee2024 remainder2024,
             retime government2024 remainder2024,
             retime councilBase2024 remainder2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, o16vacancyy2024] }

/-- In the version from 22 August 2024: a member designated in a renewal by thirds that came late,
for nine years less the delay. -/
def delayedSince2024 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, o16delayy2024]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2024 shortened2024,
             retime senateCommittee2024 shortened2024,
             retime government2024 shortened2024,
             retime councilBase2024 shortened2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, o16delayy2024] }

/-- The wordings of 22 August 2024 of the Organic Law of the Constitutional Court and of article 599
of the Organic Law of the Judiciary. -/
def since2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 8, day := 22 },
                 stop := some { year := 2025, month := 7, day := 30 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the wordings of 22 August 2024."
        basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2024, senateCommittee2024, government2024,
                councilBase2024] [c159] }
            [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2024, j630y2024] }
    exceptions := [briefSince2024, foundingSince2024, firstLotSince2024, secondLotSince2024,
      laterSince2024, vacancySince2024, delayedSince2024] }

/-- In the version from 31 July 2025: a member who has held the office for three years or less, whom
the limit on a second term in a row does not bar. -/
def briefSince2025 : Exception Local Answer :=
  { name := "three-years-or-less"
    summary := "A member who has held the office for three years or less."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024]
    searched := searches
    applies := fun _ l => l.seat == .renewal && l.brief
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2025 unbarred2024,
             retime senateCommittee2024 unbarred2024,
             retime government2024 unbarred2024,
             retime councilBase2024 unbarred2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024] }

/-- In the version from 31 July 2025: a member of the first bench whom neither lot picks, named
within the three months of the first transitional provision. -/
def foundingSince2025 : Exception Local Answer :=
  { name := "first-bench"
    summary := "A member of the first bench whom neither lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst]
    searched := searches
    applies := fun _ l => l.seat == .founding
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2025 proposals (if l.brief then unbarred2024 else term2024),
             bench senateCommittee2024 proposals (if l.brief then unbarred2024 else term2024),
             bench government2024 proposals (if l.brief then unbarred2024 else term2024),
             bench councilBase2024 proposals2024 (if l.brief then unbarred2024 else term2024)]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst] }

/-- In the version from 31 July 2025: a member of the first bench whom the first lot picks, for
three years. -/
def firstLotSince2025 : Exception Local Answer :=
  { name := "first-lot"
    summary := "A member of the first bench whom the first lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, olots, olotlimit]
    searched := searches
    applies := fun _ l => l.seat == .firstLot
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2025 proposals lotOne2024,
             bench senateCommittee2024 proposals lotOne2024,
             bench government2024 proposals lotOne2024,
             bench councilBase2024 proposals2024 lotOne2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, olots, olotlimit] }

/-- In the version from 31 July 2025: a member of the first bench whom the second lot picks, for six
years. -/
def secondLotSince2025 : Exception Local Answer :=
  { name := "second-lot"
    summary := "A member of the first bench whom the second lot picks."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, olots]
    searched := searches
    applies := fun _ l => l.seat == .secondLot
    outcome := fun _ l =>
      .determined
        { routes := .determined
            [bench congressGroups2025 proposals
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench senateCommittee2024 proposals
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench government2024 proposals (if l.brief then lotTwoUnbarred2024 else lotTwo2024),
             bench councilBase2024 proposals2024
               (if l.brief then lotTwoUnbarred2024 else lotTwo2024)]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, olots] }

/-- In the version from 31 July 2025: a member of the first bench designated after the others. -/
def laterSince2025 : Exception Local Answer :=
  { name := "first-bench-designated-later"
    summary := "A member of the first bench designated after the others."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, clots, ofirst, oeight, olots]
    searched := searches
    applies := fun _ l => l.seat == .foundingLater
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [bench congressGroups2025 proposals joined1979,
             bench senateCommittee2024 proposals joined1979,
             bench government2024 proposals joined1979,
             bench councilBase2024 proposals2024 joined1979]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, clots, ofirst, oeight, olots] }

/-- In the version from 31 July 2025: a member who fills a vacancy that a cause other than the end
of the term left, for the rest of that term. -/
def vacancySince2025 : Exception Local Answer :=
  { name := "vacancy"
    summary := "A member who fills a vacancy before the end of a term."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, o16vacancyy2024]
    searched := searches
    applies := fun _ l => l.seat == .vacancy
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2025 remainder2024,
             retime senateCommittee2024 remainder2024,
             retime government2024 remainder2024,
             retime councilBase2024 remainder2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, o16vacancyy2024] }

/-- In the version from 31 July 2025: a member designated in a renewal by thirds that came late, for
nine years less the delay. -/
def delayedSince2025 : Exception Local Answer :=
  { name := "late-renewal"
    summary := "A member designated in a renewal by thirds that came late."
    basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
      d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007, s186y2000,
      j599y2024, j630y2024, o16delayy2024]
    searched := searches
    applies := fun _ l => l.seat == .delayed
    outcome := fun _ _ =>
      .determined
        { routes := .determined
            [retime congressGroups2025 shortened2024,
             retime senateCommittee2024 shortened2024,
             retime government2024 shortened2024,
             retime councilBase2024 shortened2024]
            [c159] }
        [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024, o16delayy2024] }

/-- The wording of 31 July 2025 of the Congress's Standing Orders. -/
def since2025 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 7, day := 31 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with the Congress's Standing Orders in the wording of 2025."
        basis := [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
          d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2024, j630y2024]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2025, senateCommittee2024, government2024,
                councilBase2024] [c159] }
            [c159, c159term, o16y2024, o16senatey2024, o22, o23causes, o23vote, o14, o90y2007,
              d204y2025, d204votey2025, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2024, j630y2024] }
    exceptions := [briefSince2025, foundingSince2025, firstLotSince2025, secondLotSince2025,
      laterSince2025, vacancySince2025, delayedSince2025] }

/-- Spain's apex-court cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { seat := .renewal, brief := false, lapsed := false }
    versions := [since1978, since1979, since1980, since1982, since1985, since1994, since2000,
      since2002, since2004, sinceMay2007, sinceNovember2007, since2010, since2013, since2021,
      since2022, sinceMarker2024, since2024, since2025] }

end OWL.World.ES.Cells.GovJudiciaryApexCourt
