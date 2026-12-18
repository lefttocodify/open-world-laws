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
February 1980, and the Organic Law of the Judiciary from 3 July 1985. From 26 May
2007 the Senate elects among the candidates of the regional assemblies, and from 23 November 2007
its Comisión de Nombramientos puts the names before the plenary. From 30 June 2013 the council's
three fifths have no stated base, which a person must settle.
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

/-- Article 630.1, in the wording of 6 August 2024: the same. -/
def j630y2024 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2024-08-06"
    language := "es"
    quote := "de los miembros presentes, salvo cuando esta Ley Orgánica disponga otra cosa" }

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

/-- The Congress's four, from 30 June 2013. -/
def congressGroups2013 : Route :=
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

/-- The Senate's four, from 30 June 2013. -/
def senateCommittee2013 : Route :=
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

/-- The Government's two, from 30 June 2013. -/
def government2013 : Route :=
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
            [c159, c159term, c159fixed, c165] } }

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
            [c159, c159term, o16y1979, o22, o23causes, o23vote, o14, o90y1979] } }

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
              g31court] } }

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
              d204votey1982, g2court, g31, g31court] } }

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
              d204votey1982, j127y1985] } }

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
              d204votey1982, s184y1994, s184votey1994, j127y1985] } }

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
              d204votey1982, s184y2000, s186y2000, j127y1994] } }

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
              d204votey1982, s184y2001, s186y2000, j127y2002] } }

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
              d204votey1982, s184y2001, s186y2000, j127y2004, j127courty2004, j127basey2004] } }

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
              d204y1982, d204votey1982, s186y2000, j127y2004, j127courty2004, j127basey2004] } }

/-- The wording of 23 November 2007 of the Senate's Standing Orders: the Comisión de
Nombramientos. -/
def sinceNovember2007 : Rule Local Answer :=
  { inForce := { start := { year := 2007, month := 11, day := 23 },
                 stop := some { year := 2013, month := 6, day := 29 } }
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
              s186y2000, j127y2004, j127courty2004, j127basey2004] } }

/-- Article 599 of the Organic Law of the Judiciary, in the wording of 30 June 2013, in place of
articles 107 to 148. -/
def since2013 : Rule Local Answer :=
  { inForce := { start := { year := 2013, month := 6, day := 30 },
                 stop := some { year := 2024, month := 8, day := 5 } }
    general :=
      { name := "tribunal-constitucional"
        summary := "The twelve members, with article 599 of the Organic Law of the Judiciary."
        basis := [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
          d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
          s186y2000, j599y2013, j630y2013]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { routes := .determined [congressGroups2013, senateCommittee2013, government2013,
                councilBase2013] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000, j599y2013, j630y2013] } }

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
            { routes := .determined [congressGroups2013, senateCommittee2013, government2013,
                councilGap2024] [c159] }
            [c159, c159term, o16y2010, o16senatey2010, o22, o23causes, o23vote, o14, o90y2007,
              d204y1982, d204votey1982, s184electiony2007, s184assemblyy2007, s184committeey2007,
              s186y2000] } }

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
              s186y2000, j599y2024, j630y2024] } }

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
              s186y2000, j599y2024, j630y2024] } }

/-- Spain's apex-court cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1979, since1980, since1982, since1985, since1994, since2000,
      since2002, since2004, sinceMay2007, sinceNovember2007, since2013, sinceMarker2024, since2024,
      since2025] }

end OWL.World.ES.Cells.GovJudiciaryApexCourt
