import OWL.World.CU.Cells.GovPowersIncompatibility.Local

/-!
# Cuba's incompatible offices: the encoding

A member of the Consejo de Ministros, which is the Government, may be a deputy to the Asamblea
Nacional del Poder Popular, Cuba's one chamber: the rules of the Assembly speak of the members of
the council «que no sean diputados». Since the Constitution of 2019 the Prime Minister has to be
one, by its article 143.

A professional judge may be elected a deputy, by article 62.2 of the Ley No. 82 of 1997 and then by
article 63.2 of Ley 140 of 2021. Article 62.1 and then article 63.1 barred the same judge from any
other post with authority or an executive function, and so from the Government. On 25 September 2026
the Ley 189 repealed article 63.1. The mirror holds no wording of article 63 from that day, so a
judge's seat in the Assembly is a gap, and a judge's place in the Government is left to a person.

The bans name the professional judges alone. A lay judge may be a deputy until 31 December 2021, by
article 62.2 of the Ley No. 82. Both laws end the functions of a judge who passes to other
functions, and article 146.1 of Ley 140 says so of the lay judges. Whether that keeps a lay judge
out of the Government, and since 2022 out of the Assembly, is left to a person. Before 1998 the
judges' part waits for the Ley No. 70 of 1990, which the mirror does not hold, but for the president
of the Tribunal Supremo Popular, whom the rules of the Assembly name among those who may be
deputies.

The Constitution of 1976, as reformed in 1992, has the president of the Consejo de Estado elected
from among the deputies, and makes that person president of the Consejo de Ministros too. No text
says whether the seat has to be kept while in office, so that point is left to a person. It is left
to a person too for those who stayed in both offices after 10 April 2019, until the bodies of the
new Constitution took their place.
-/

namespace OWL.World.CU.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- Constitution of 1976, article 74 of the print since 1992, `articulo-72` in the mirror: the
Consejo de Estado and its President are elected from among the deputies. -/
def e74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72", version := "1992-07-13"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular elige, de entre sus diputados, al Consejo de \
      Estado, integrado por un Presidente, un Primer Vicepresidente, cinco Vicepresidentes, un \
      Secretario y veintitrés miembros más." }

/-- Constitution of 1976, article 74 of the print since 1992: the President of the Consejo de Estado
is the head of Government. -/
def e74head : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72", version := "1992-07-13"
    language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 96 of the print since 1992, `articulo-94` in the mirror: the head
of Government is the President of the Consejo de Ministros. -/
def e96 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-94", version := "1992-07-13"
    language := "es"
    quote := "El Consejo de Ministros está integrado por el Jefe de Estado y de Gobierno, que es \
      su Presidente, el Primer Vicepresidente, los Vicepresidentes, los Ministros, el Secretario \
      y los demás miembros que determine la ley." }

/-- Ley No. 72/1992, article 143: the President and the First Vice President of the Consejo de
Estado are chosen among the deputies. -/
def e143 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-143", version := "1992-11-02"
    language := "es"
    quote := "la Comisión de Candidaturas Nacional, a que se refiere el Artículo 73 de esta Ley, \
      presenta las proposiciones para Presidente, Primer Vicepresidente, los Vicepresidentes, el \
      Secretario y demás miembros del Consejo de Estado. Los integrantes de esta candidatura son \
      seleccionados de entre los Diputados de la Asamblea Nacional del Poder Popular." }

/-- Ley No. 75/1994, article 124: one President of the two councils. -/
def d124 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-124", version := "1995-02-24"
    language := "es"
    quote := "son aprobadas por el Presidente de los Consejos de Estado y de Ministros a propuesta \
      de los organismos estatales correspondientes." }

/-- Reglamento of the National Assembly of 1996, article 45: the seats of the members of the Consejo
de Ministros, and of the president of the Tribunal Supremo Popular, who are not deputies. -/
def r45 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-45", version := "1996-12-27"
    language := "es"
    quote := "si no son diputados, toman asiento en los lugares destinados para ellos en la sala \
      de sesiones." }

/-- Reglamento of the National Assembly of 1996, article 51: the members of the Consejo de Ministros
who are not deputies. -/
def r51 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-51", version := "1996-12-27"
    language := "es"
    quote := "Los miembros del Consejo de Ministros y otros invitados que no sean diputados, con \
      la autorización del Presidente de la Asamblea Nacional, pueden hacer uso de la palabra \
      durante el debate." }

/-- Ley No. 82/1997, article 62.1: a professional judge holds no other post with authority. -/
def j62one : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-62", version := "1998-01-01"
    language := "es"
    quote := "Los jueces profesionales durante el ejercicio efectivo de sus funciones no pueden \
      desempeñar otro cargo o empleo, bien sea electivo o de nombramiento, que lleve aparejada \
      autoridad, potestad administrativa o función ejecutiva, salvo que se trate de cargos \
      docentes." }

/-- Ley No. 82/1997, article 62.1: the professional judges who are non-permanent substitutes. -/
def j62substitute : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-62", version := "1998-01-01"
    language := "es"
    quote := "No obstante, los jueces profesionales suplentes no permanentes, aunque conservan el \
      vínculo laboral con el organismo de procedencia, recesan en esas actividades durante el \
      período en que desempeñan de manera efectiva las funciones judiciales." }

/-- Ley No. 82/1997, article 62.2: professional and lay judges may be elected deputies. -/
def j62two : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-62", version := "1998-01-01"
    language := "es"
    quote := "Los jueces profesionales y legos pueden ser elegidos delegados o diputados a las \
      Asambleas del Poder Popular, sin que puedan ocupar cargos profesionales o con facultad \
      ejecutiva en dichos órganos durante el ejercicio de su función jurisdiccional." }

/-- Ley No. 82/1997, article 53.4: how long a lay judge serves each year. -/
def j53 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-53", version := "1998-01-01"
    language := "es"
    quote := "Los jueces legos desempeñan sus funciones no más de un mes cada año, mientras duren \
      sus mandatos." }

/-- Ley No. 82/1997, article 66.1 f): a judge who passes to other functions ceases. -/
def j66 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-66", version := "1998-01-01"
    language := "es"
    quote := "por pasar a desempeñar otras funciones" }

/-- Ley No. 82/1997, article 66.2 b): a non-permanent substitute who leaves the post they came from
ceases. -/
def j66substitute : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-66", version := "1998-01-01"
    language := "es"
    quote := "en el caso de los profesores de las Facultades de Derecho y los juristas del \
      Tribunal Supremo Popular, por cesar en el desempeño de estos cargos" }

/-- Decreto-Ley No. 272/2010, article 3: the Consejo de Ministros is the Government. -/
def m3 : Cite :=
  { source := "CU", provision := "go-2010-o33-decreto-ley-272/articulo-3", version := "2010-08-13"
    language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y constituye \
      el Gobierno de la República." }

/-- Decreto-Ley No. 272/2010, article 4: the President and the First Vice President of the Consejo
de Ministros. -/
def m4 : Cite :=
  { source := "CU", provision := "go-2010-o33-decreto-ley-272/articulo-4", version := "2010-08-13"
    language := "es"
    quote := "El Consejo de Ministros está compuesto por el Jefe de Estado y de Gobierno, que es \
      su Presidente, el Primer Vicepresidente, quien es a la vez el Primer Vicepresidente del \
      Consejo de Estado, los vicepresidentes, los ministros, el Secretario" }

/-- Constitution, article 107: the Consejo de Estado is elected from among the deputies. -/
def c107 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-107", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular elige, de entre sus diputados, al Consejo de \
      Estado" }

/-- Constitution, second transitional provision: the new Consejo de Estado and the first President
of the Republic are elected after the electoral law. -/
def c2 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-segunda"
    version := "2019-04-10"
    language := "es"
    quote := "Luego de aprobada la Ley Electoral, la Asamblea Nacional del Poder Popular, en el \
      plazo de tres meses, elige de entre sus diputados, a su Presidente, Vicepresidente y \
      Secretario, a los demás miembros del Consejo de Estado, y al Presidente y Vicepresidente de \
      la República." }

/-- Constitution, article 133: the Consejo de Ministros is the Government. -/
def c133 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-133", version := "2019-04-10"
    language := "es"
    quote := "El Consejo de Ministros es el máximo órgano ejecutivo y administrativo y constituye \
      el Gobierno de la República." }

/-- Constitution, article 143: the Prime Minister has to be a deputy. -/
def c143 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-143", version := "2019-04-10"
    language := "es"
    quote := "Para ser Primer Ministro se requiere ser diputado a la Asamblea Nacional del Poder \
      Popular" }

/-- Ley No. 131/2019, article 88.3: the members of the Consejo de Ministros who are not deputies. -/
def n88 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-88", version := "2020-01-16"
    language := "es"
    quote := "así como los miembros del Consejo de Ministros y los gobernadores que no sean \
      diputados, ocupan el asiento que se les destine en la sala de sesiones." }

/-- Ley No. 134/2020, article 62: the Prime Minister has to be a deputy. -/
def p62 : Cite :=
  { source := "CU", provision := "goc-2020-931-o88/articulo-62", version := "2021-01-22"
    language := "es"
    quote := "Para ser Primer Ministro se requiere ser diputado a la Asamblea Nacional del Poder \
      Popular" }

/-- Ley 140/2021, article 63.1: a magistrate or professional judge holds no other post with
authority. -/
def t63one : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-63", version := "2022-01-01"
    language := "es"
    quote := "A los magistrados y jueces profesionales, durante el ejercicio de sus funciones, se \
      les prohíbe desempeñar otro cargo o empleo que lleve aparejada autoridad, potestad \
      administrativa o función ejecutiva fuera del Sistema de Tribunales de Justicia" }

/-- Ley 140/2021, article 63.2: election as a deputy is outside the ban. -/
def t63two : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-63", version := "2022-01-01"
    language := "es"
    quote := "Se exceptúa, además, de la interdicción establecida en el apartado anterior, la \
      elección como delegado o diputado a las asambleas del Poder Popular, siempre que no se \
      ocupen, en esos órganos, cargos profesionales o con facultad ejecutiva." }

/-- Ley 140/2021, article 90.1 e): a judge who passes for good to other functions ceases. -/
def t90 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-90", version := "2022-01-01"
    language := "es"
    quote := "la incorporación definitiva a otras funciones" }

/-- Ley 140/2021, article 134.1: how long a lay judge serves each year. -/
def t134 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-134", version := "2022-01-01"
    language := "es"
    quote := "Los jueces legos, durante la vigencia de sus mandatos, ejercen las funciones \
      judiciales por un período de hasta treinta días cada año" }

/-- Ley 140/2021, article 146.1: the causes of article 90 reach the lay judges. -/
def t146 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-146", version := "2022-01-01"
    language := "es"
    quote := "A los jueces legos les son aplicables las causas de cese en el ejercicio de las \
      funciones judiciales previstas para los jueces profesionales en el Artículo 90 de esta Ley" }

/-- Ley 189/2026, article 58.3: other paid posts of a magistrate or professional judge need leave.
-/
def w58 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-58", version := "2026-09-25"
    language := "es"
    quote := "Los magistrados y jueces profesionales, durante el ejercicio de sus funciones, para \
      ejercer otros cargos o empleos remunerados diferentes a la realización de actividades \
      docentes, investigativas o de creación intelectual que genere derechos de autor, compatibles \
      con la función judicial, requieren la autorización expresa del presidente del Tribunal \
      Supremo Popular." }

/-- Ley 189/2026, fifth final provision, c): the ban of article 63.1 of Ley 140 is repealed. -/
def w5 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/disposicion-final-quinta"
    version := "2026-09-25"
    language := "es"
    quote := "el Apartado 1 del artículo 63 de la Ley 140 “De los tribunales de justicia”, de 28 \
      de octubre de 2021" }

/-- Whether the holder of an office in both councils has to stay a deputy, until 9 April 2019. -/
def kept : Blocker :=
  .human e74 "elige, de entre sus diputados, al Consejo de Estado"
    "Whether a member of the Government whose office is also one of the Consejo de Estado has to \
    be a deputy while in office. The article, number 74 in the print since 1992, has them elected \
    from among the deputies, and so has article 10 f) of the Ley No. 72. On one reading they have \
    to keep the seat: the Consejo de Estado is made up of deputies and is the organ of the \
    Assembly that represents it between sessions, by article 89 of that print. On the other the \
    seat is asked for at the election only, and they may be deputies or not after it: no text \
    held says that one of them who stops being a deputy loses the office. From 23 September 1999 \
    article 50 of the Ley No. 89, which its articles 54 and 56 apply to the Consejo de Estado, \
    has the Assembly take up the removal of the seat apart from the removal from the office."

/-- The law on the courts before the Ley No. 82, which the mirror does not hold. -/
def law70 : Blocker :=
  .gap "the Ley No. 70 of 12 July 1990, Ley de los Tribunales Populares, which the fifth final \
    provision of the Ley No. 82 repeals, so far as it was in force from 27 December 1996 to 31 \
    December 1997: whether a judge might be a deputy or a member of the Consejo de Ministros, and \
    which the text mirror does not hold"

/-- The wording of article 63 of Ley 140 from 25 September 2026, which the mirror records as not
held. -/
def article63 : Blocker :=
  .gap "the wording of article 63 of the Ley 140/2021, De los Tribunales de Justicia, from 25 \
    September 2026, when the fifth final provision of the Ley 189/2026 repealed its apartado 1, \
    and which the text mirror records as not held: whether it still lets a magistrate or \
    professional judge be elected a deputy"

/-- Whether those who stayed in both offices after the Constitution of 2019 had to be deputies. -/
def held : Blocker :=
  .human c107 "elige, de entre sus diputados, al Consejo de Estado"
    "Whether the President or the First Vice President of both councils, while still in office \
    after 10 April 2019, had to be a deputy. They had been elected from among the deputies, by \
    article 74 of the Constitution of 1976. On one reading each had to keep the seat: the members \
    of the Consejo de Estado come from among the deputies, by that article, by this one and by \
    the electoral laws, article 10 f) of the Ley No. 72 and then article 11 e) of the Ley No. \
    127. On the other those texts ask for the seat at the election only, and this one is about \
    the council that the second transitional provision has the Assembly elect: no text says what \
    those kept in the old offices had to be, or that one who stopped being a deputy lost the \
    office, and each might be a deputy as any member of the Consejo de Ministros."

/-- What a substitute judge may hold between the periods of service. -/
def sittings : Blocker :=
  .human j62substitute "recesan en esas actividades durante el período en que desempeñan de \
    manera efectiva las funciones judiciales"
    "Whether a professional judge who is a non-permanent substitute may be a member of the \
    Consejo de Ministros. On one reading the judge may, and only pauses that work while serving \
    as a judge: the ban of the same article runs during the effective exercise of the functions, \
    and the sentence lets a substitute keep a post elsewhere. From 15 April 2000 article 13 of \
    the Decreto-Ley No. 196, and from 17 June 2021 article 59 of the Decreto Presidencial 280, \
    also ask for the express leave of the body that designated the minister, if the work as a \
    judge is a paid post of its own. On the other the judge may not: the sentence keeps only the \
    tie with the body the substitute comes from, and the ban on posts with authority covers every \
    professional judge. Article 66 speaks for the second: at 1 f) it ends the functions of a \
    judge who passes to other functions, and at 2 b) those of a substitute who leaves the post of \
    law professor or of jurist of the Tribunal Supremo Popular. It does not say whether one who \
    becomes a minister and keeps the first post has passed to other functions."

/-- Whether a lay judge may join the Government, under the Ley No. 82. -/
def lay82 : Blocker :=
  .human j66 "por pasar a desempeñar otras funciones"
    "Whether a lay judge may be a member of the Consejo de Ministros. Article 62.1 bars the \
    professional judges alone. But article 66.1 f) ends the functions of the judges who pass to \
    other functions, and does not name one kind of judge, as items a) and b) do. On one reading \
    the lay judge may hold both offices: the work as a judge takes no more than a month a year, \
    beside a usual occupation with which article 53 keeps the tie, so a lay judge who becomes a \
    minister changes that occupation and does not leave the court. On the other the lay judge may \
    not: a minister's functions are other functions, and taking them ends those of the judge."

/-- Whether a lay judge may join the Government, under Ley 140. -/
def lay140 : Blocker :=
  .human t146 "las causas de cese en el ejercicio de las funciones judiciales previstas para los \
    jueces profesionales"
    "Whether a lay judge may be a member of the Consejo de Ministros. Article 63.1, until 24 \
    September 2026, bars magistrates and professional judges alone, and article 58.3 of the Ley \
    189, from the next day, asks them alone for leave. But article 146.1 applies to the lay \
    judges the causes of article 90, and its 1 e) ends the functions of a judge who passes for \
    good to other functions. On one reading the lay judge may hold both offices: the work as a \
    judge takes up to thirty days a year, by article 134.1, beside a usual occupation whose \
    rights and income article 136 keeps, so a lay judge who becomes a minister changes that \
    occupation and does not leave the court. On the other the lay judge may not: becoming a \
    minister is to pass for good to other functions, and ends those of the judge."

/-- Whether a lay judge may be a deputy, under Ley 140. -/
def laySeat : Blocker :=
  .human t146 "las causas de cese en el ejercicio de las funciones judiciales previstas para los \
    jueces profesionales"
    "Whether a lay judge may be a deputy. Article 62.2 of the Ley No. 82 said so until 31 \
    December 2021. Article 63.2 of the Ley 140 says it of magistrates and professional judges, \
    and no text says it of lay judges. But article 146.1 applies to them the causes of article \
    90, and its 1 e) ends the functions of a judge who passes for good to other functions. On one \
    reading a deputy's seat is no such change: the same cause holds for the professional judges, \
    whom article 63.2, in its wording until 24 September 2026, lets be deputies, and article 115 \
    of the Constitution keeps a deputy's tie with the place of work. On the other article 63.2 is \
    an exception for magistrates and professional judges alone, and a lay judge elected a deputy \
    passes to other functions and loses the first office."

/-- Whether a judge may join the Government since the ban was repealed. -/
def leave : Blocker :=
  .human w58 "requieren la autorización expresa del presidente del Tribunal Supremo Popular"
    "Whether a magistrate or professional judge may be a member of the Consejo de Ministros. The \
    Ley 189 repeals the ban on posts with authority or an executive function, and asks for \
    express leave for any other paid post. On one reading a judge may hold both offices with that \
    leave, which the text leaves to the president of the Tribunal Supremo Popular and for which \
    it sets no standard, and with that of the body that designated the minister, which article \
    58.2 of the same law and article 59.2 of the Decreto Presidencial 280 ask of directors. On \
    the other a judge who becomes a minister loses the first office, since article 90.1 e) of the \
    Ley 140 ends the functions of a judge who passes for good to other functions."

/-- The President of the two councils, before the Ley No. 82. -/
def bothCouncils1996 : Exception Local Answer :=
  { name := "both-councils"
    summary := "A member of the Government whose office is also one of the Consejo de Estado: the \
      President of both councils."
    basis := [e74, e74head, e96, e143, d124]
    applies := fun _ l => l.person == .bothCouncils
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .undetermined [kept]
          judgeInLegislature := .undetermined [law70]
          judgeInGovernment := .undetermined [law70] }
        [e74, e74head, e96, e143, d124] }

/-- The president of the Tribunal Supremo Popular, before the Ley No. 82. -/
def president1996 : Exception Local Answer :=
  { name := "top-court-president"
    summary := "The judge is the president of the Tribunal Supremo Popular."
    basis := [r51, r45]
    applies := fun _ l => l.person == .courtHead
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [r51, r45]
          judgeInLegislature := .determined .allowed [r45]
          judgeInGovernment := .undetermined [law70] }
        [r51, r45] }

/-- From the Reglamento of 1996 until the Ley No. 82 came into force. -/
def before82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1996, month := 12, day := 27 }
        stop := some { year := 1997, month := 12, day := 31 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros, or a judge, before the Ley No. 82."
        basis := [r51, r45]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [r51, r45]
              judgeInLegislature := .undetermined [law70]
              judgeInGovernment := .undetermined [law70] }
            [r51, r45] }
    exceptions := [bothCouncils1996, president1996] }

/-- The President of the two councils, under the Ley No. 82. -/
def bothCouncils1998 : Exception Local Answer :=
  { name := "both-councils"
    summary := "A member of the Government whose office is also one of the Consejo de Estado: the \
      President of both councils."
    basis := [j62two, j62one, e74, e74head, e96, e143, d124]
    applies := fun _ l => l.person == .bothCouncils
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .undetermined [kept]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .determined .barred [j62one] }
        [j62two, j62one, e74, e74head, e96, e143, d124] }

/-- A lay judge, under the Ley No. 82 and the Reglamento of 1996. -/
def lay1998 : Exception Local Answer :=
  { name := "lay-judge"
    summary := "The judge is a lay judge."
    basis := [r51, r45, j62two, j62one, j66, j53]
    applies := fun _ l => l.person == .layJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [r51, r45]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .undetermined [lay82] }
        [r51, r45, j62two, j62one, j66, j53] }

/-- A non-permanent substitute, under the Ley No. 82 and the Reglamento of 1996. -/
def substitute1998 : Exception Local Answer :=
  { name := "substitute-judge"
    summary := "The judge is a professional judge elected as a non-permanent substitute."
    basis := [r51, r45, j62two, j62one, j62substitute, j66, j66substitute]
    applies := fun _ l => l.person == .substituteJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [r51, r45]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .undetermined [sittings] }
        [r51, r45, j62two, j62one, j62substitute, j66, j66substitute] }

/-- Under the Ley No. 82, until the Decreto-Ley No. 272. -/
def under82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 2010, month := 8, day := 12 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros, or a professional judge in a permanent \
          post."
        basis := [r51, r45, j62two, j62one]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [r51, r45]
              judgeInLegislature := .determined .allowed [j62two]
              judgeInGovernment := .determined .barred [j62one] }
            [r51, r45, j62two, j62one] }
    exceptions := [bothCouncils1998, lay1998, substitute1998] }

/-- The President and the First Vice President of the two councils, under the Decreto-Ley No. 272.
-/
def bothCouncils2010 : Exception Local Answer :=
  { name := "both-councils"
    summary := "A member of the Government whose office is also one of the Consejo de Estado: the \
      President or the First Vice President of both councils."
    basis := [j62two, j62one, m3, e74, e74head, e96, e143, m4]
    applies := fun _ l => l.person == .bothCouncils
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .undetermined [kept]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .determined .barred [j62one, m3] }
        [j62two, j62one, m3, e74, e74head, e96, e143, m4] }

/-- Under the Decreto-Ley No. 272, until the Constitution of 2019. -/
def under272 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2010, month := 8, day := 13 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros, or a professional judge in a permanent \
          post."
        basis := [r51, r45, j62two, j62one, m3]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [r51, r45]
              judgeInLegislature := .determined .allowed [j62two]
              judgeInGovernment := .determined .barred [j62one, m3] }
            [r51, r45, j62two, j62one, m3] }
    exceptions := [bothCouncils2010, lay1998, substitute1998] }

/-- The Prime Minister, under the Constitution of 2019 and the Ley No. 82. -/
def prime2019 : Exception Local Answer :=
  { name := "prime-minister"
    summary := "The member of the Government is the Prime Minister."
    basis := [c143, j62two, j62one, c133]
    applies := fun _ l => l.person == .primeMinister
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .required [c143]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .determined .barred [j62one, c133] }
        [c143, j62two, j62one, c133] }

/-- The President and the First Vice President of the two councils, for as long as they stayed in
office after the Constitution of 2019 came into force. -/
def bothCouncils2019 : Exception Local Answer :=
  { name := "both-councils"
    summary := "A member of the Government who still holds an office that is also one of the \
      Consejo de Estado, until the bodies of the Constitution of 2019 take their place: the \
      President or the First Vice President of both councils."
    basis := [j62two, j62one, c133, c107, c2, e74, d124, m4]
    applies := fun _ l => l.person == .bothCouncils
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .undetermined [held]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .determined .barred [j62one, c133] }
        [j62two, j62one, c133, c107, c2, e74, d124, m4] }

/-- From the Constitution of 2019 until the Ley No. 131. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros other than the Prime Minister, or a \
          professional judge in a permanent post."
        basis := [r51, r45, j62two, j62one, c133]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [r51, r45]
              judgeInLegislature := .determined .allowed [j62two]
              judgeInGovernment := .determined .barred [j62one, c133] }
            [r51, r45, j62two, j62one, c133] }
    exceptions := [bothCouncils2019, prime2019, lay1998, substitute1998] }

/-- A lay judge, under the Ley No. 82 and the Ley No. 131. -/
def lay2020 : Exception Local Answer :=
  { name := "lay-judge"
    summary := "The judge is a lay judge."
    basis := [n88, j62two, j62one, j66, j53]
    applies := fun _ l => l.person == .layJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [n88]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .undetermined [lay82] }
        [n88, j62two, j62one, j66, j53] }

/-- A non-permanent substitute, under the Ley No. 82 and the Ley No. 131. -/
def substitute2020 : Exception Local Answer :=
  { name := "substitute-judge"
    summary := "The judge is a professional judge elected as a non-permanent substitute."
    basis := [n88, j62two, j62one, j62substitute, j66, j66substitute]
    applies := fun _ l => l.person == .substituteJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [n88]
          judgeInLegislature := .determined .allowed [j62two]
          judgeInGovernment := .undetermined [sittings] }
        [n88, j62two, j62one, j62substitute, j66, j66substitute] }

/-- From the Ley No. 131 until Ley 140. -/
def sinceLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros other than the Prime Minister, or a \
          professional judge in a permanent post."
        basis := [n88, j62two, j62one, c133]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [n88]
              judgeInLegislature := .determined .allowed [j62two]
              judgeInGovernment := .determined .barred [j62one, c133] }
            [n88, j62two, j62one, c133] }
    exceptions := [prime2019, lay2020, substitute2020] }

/-- The Prime Minister, under Ley 140. -/
def prime2022 : Exception Local Answer :=
  { name := "prime-minister"
    summary := "The member of the Government is the Prime Minister."
    basis := [c143, p62, t63two, t63one, c133]
    applies := fun _ l => l.person == .primeMinister
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .required [c143, p62]
          judgeInLegislature := .determined .allowed [t63two]
          judgeInGovernment := .determined .barred [t63one, c133] }
        [c143, p62, t63two, t63one, c133] }

/-- A lay judge, under Ley 140. -/
def lay2022 : Exception Local Answer :=
  { name := "lay-judge"
    summary := "The judge is a lay judge."
    basis := [n88, t63one, t63two, t146, t90, t134]
    applies := fun _ l => l.person == .layJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [n88]
          judgeInLegislature := .undetermined [laySeat]
          judgeInGovernment := .undetermined [lay140] }
        [n88, t63one, t63two, t146, t90, t134] }

/-- Under Ley 140, until the Ley 189. -/
def under140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros other than the Prime Minister, or a \
          magistrate or professional judge."
        basis := [n88, t63two, t63one, c133]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [n88]
              judgeInLegislature := .determined .allowed [t63two]
              judgeInGovernment := .determined .barred [t63one, c133] }
            [n88, t63two, t63one, c133] }
    exceptions := [prime2022, lay2022] }

/-- The Prime Minister, since the Ley 189. -/
def prime2026 : Exception Local Answer :=
  { name := "prime-minister"
    summary := "The member of the Government is the Prime Minister."
    basis := [c143, p62, w5, w58, t90]
    applies := fun _ l => l.person == .primeMinister
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .required [c143, p62]
          judgeInLegislature := .undetermined [article63]
          judgeInGovernment := .undetermined [leave] }
        [c143, p62, w5, w58, t90] }

/-- A lay judge, since the Ley 189. -/
def lay2026 : Exception Local Answer :=
  { name := "lay-judge"
    summary := "The judge is a lay judge."
    basis := [n88, w58, w5, t146, t90, t134]
    applies := fun _ l => l.person == .layJudge
    outcome := fun _ _ =>
      .determined
        { ministerInLegislature := .determined .allowed [n88]
          judgeInLegislature := .undetermined [laySeat, article63]
          judgeInGovernment := .undetermined [lay140] }
        [n88, w58, w5, t146, t90, t134] }

/-- Since the Ley 189 repealed the ban on a judge holding other posts with authority. -/
def since189 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "ministers-and-judges"
        summary := "A member of the Consejo de Ministros other than the Prime Minister, or a \
          magistrate or professional judge."
        basis := [n88, w5, w58, t90]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .allowed [n88]
              judgeInLegislature := .undetermined [article63]
              judgeInGovernment := .undetermined [leave] }
            [n88, w5, w58, t90] }
    exceptions := [prime2026, lay2026] }

/-- Cuba's incompatibility cell. The standard question is about a member of the Government with no
special rule and a professional judge in a permanent post. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1996, month := 12, day := 27 } }
    Local := Local
    fromStandard := fun _ _ => { person := .ordinary }
    versions :=
      [before82, under82, under272, since2019, sinceLaw131, under140, since189] }

end OWL.World.CU.Cells.GovPowersIncompatibility
