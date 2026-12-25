import OWL.World.CU.Cells.CivicVotingExclusions.Local

/-!
# Cuba's exclusion from voting: the encoding

Article 205 of the Constitution of 2019 gives the vote to Cubans over sixteen, except three groups:
those whose legal capacity a court has restricted by reason of disability, those a court has
disqualified, and those who do not meet the requirements of residence that the law sets. So the
headline is a qualified vote.

Until 28 November 2022 the Penal Code is the Ley No. 62 of 1987. Its article 37 makes the loss of
the vote an accessory penalty that goes with every sentence of imprisonment, for the same time, and
lets a court extend it afterwards. So everyone sentenced to imprisonment is among those a court has
disqualified, in prison or out of it. Whether that reaches the penalties applied in place of
imprisonment is left open. The electoral law is the Ley No. 72 of 1992 until 12 July 2019 and the
Ley 127/2019 from the day after.

From 29 November 2022 the Penal Code, Ley 151/2022, attaches the loss of the vote to every sentence
of imprisonment, for the same time, and lets a court add it to some other sentences. So a person
sentenced to imprisonment who is out of prison is left out too, unless a court suspends the loss:
the cell lists them as a group of their own, in every version. The Ley 152/2022, on the execution of
sentences, has the loss begin with the sentence and says how a court suspends it. For an offence
committed before, the code of 1987 can still apply, and that class has an answer of its own. For an
offence committed from 1 November 1979 to 29 April 1988 the code of 1979 can. Its article 37 has the
same rule on the loss of the vote as that of 1987, so that class has an answer too. For an offence
committed earlier still, the Código de Defensa Social of 1936 can apply. The mirror does not hold
it, so that class is a gap in every version.

A citizen without two years of effective residence before the election has no vote. Whether a
citizen who lives abroad still has that residence turns on presence or on acts that show a will to
stay, so it is left to a person. Until 12 July 2019 the law asks for permanent residence instead,
and does not say what that is. A citizen who has emigrated, as the Ley No. 1312 of 1976 on migration
defines it, is without it on every reading, so the cell lists them as a group of their own. For the
other citizens abroad the law on migration and its regulation, the Decreto No. 26 of 1978, do not
settle the point, and it is left to a person.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- Constitution, article 205: the vote of Cubans over sixteen, and the three groups without it. -/
def c205 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "El voto es un derecho de los ciudadanos. Lo ejercen voluntariamente los cubanos, \
      hombres y mujeres, mayores de dieciséis años de edad, excepto: a) Las personas que por razón \
      de su discapacidad tengan restringido judicialmente el ejercicio de la capacidad jurídica; \
      b) los inhabilitados judicialmente; y c) los que no cumplan con los requisitos de residencia \
      en el país previstos en la ley." }

/-- Constitution, article 205 a): those whose legal capacity a court has restricted. -/
def c205a : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "Las personas que por razón de su discapacidad tengan restringido judicialmente el \
      ejercicio de la capacidad jurídica" }

/-- Constitution, article 205 b): those a court has disqualified. -/
def c205b : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "los inhabilitados judicialmente" }

/-- Constitution, article 205 c): those without the residence that the law requires. -/
def c205c : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "los que no cumplan con los requisitos de residencia en el país previstos en la ley" }

/-- Ley 72/1992, article 6 b): two years of permanent residence before the elections. -/
def l6b : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-6", version := "1992-11-02"
    language := "es"
    quote := "ser residente permanente en el país por un período no menor de dos (2) años antes de \
      las elecciones" }

/-- Ley 72/1992, article 6 b): entry in the register of electors, at the place of the domicile. -/
def l6r : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-6", version := "1992-11-02"
    language := "es"
    quote := "estar inscripto en el Registro de Electores del Municipio y en la relación \
      correspondiente a la circunscripción electoral del lugar donde tiene fijado su domicilio" }

/-- Ley 72/1992, article 7 a): those a court has declared without mental capacity. -/
def l7a : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "Están incapacitados para ejercer el derecho de sufragio activo, las personas que \
      estuvieren comprendidas en los casos siguientes: a) los incapacitados mentales, previa \
      declaración judicial de su incapacidad;" }

/-- Ley 72/1992, article 7 b): everyone sentenced to imprisonment, even on conditional release. -/
def l7b : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los sancionados a privación de libertad, aun cuando se encuentren disfrutando de \
      libertad condicional, licencia extrapenal o gozando de pase;" }

/-- Ley 72/1992, article 7 c): those serving a sentence in place of imprisonment. -/
def l7c : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los que se encuentren cumpliendo una sanción subsidiaria de la privación de \
      libertad;" }

/-- Ley 72/1992, article 7 ch): those a court sentenced to lose their political rights. -/
def l7ch : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los que hayan sido sancionados a privación de sus derechos políticos, durante el \
      tiempo establecido por los Tribunales, como sanción accesoria, a partir del cumplimiento de \
      su sanción principal." }

/-- Ley 127/2019, article 7 c): two years of effective residence before the elections. -/
def e7c : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-7", version := "2019-07-13"
    language := "es"
    quote := "tener residencia efectiva en el país por un período no menor de dos (2) años antes \
      de las elecciones" }

/-- Ley 127/2019, article 8 a): those whose legal capacity a court has restricted. -/
def e8a : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "El derecho al sufragio activo no se ejerce por aquellas personas que: a) Por razón \
      de su discapacidad tengan restringido judicialmente el ejercicio de la capacidad jurídica;" }

/-- Ley 127/2019, article 8 b): those a court has disqualified. -/
def e8b : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "estén inhabilitadas judicialmente" }

/-- Ley 127/2019, article 8 c): those without the residence that the law requires. -/
def e8c : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "no cumplan con el requisito de residencia en el país previsto en esta Ley." }

/-- Ley 127/2019, article 9.2: how effective residence is told. -/
def e9 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-9", version := "2019-07-13"
    language := "es"
    quote := "A los efectos de esta Ley la residencia efectiva se determina a partir de la \
      presencia física del ciudadano en el territorio nacional o de los actos que evidencien su \
      voluntad de permanecer en el mismo como su domicilio permanente." }

/-- Ley 151/2022, article 3.1: the penal law of the day of the offence applies, unless the new one
is more favourable. -/
def p3 : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-3", version := "2022-11-29"
    language := "es"
    quote := "La ley penal aplicable es la vigente en el momento de la comisión del delito, no \
      obstante, esta Ley es de aplicación al hecho delictivo cometido con anterioridad a su \
      vigencia si es más favorable al imputado o acusado." }

/-- Ley 151/2022, article 42.1 a): the loss of rights takes the vote. -/
def p42loss : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "La sanción accesoria de privación de derechos comprende: a) La pérdida del derecho \
      al sufragio activo y pasivo;" }

/-- Ley 151/2022, article 42.2: a court may add it to a suspended sentence or to a sentence served
outside prison. -/
def p42may : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "El tribunal puede imponerla cuando la privativa de libertad sea remitida \
      condicionalmente, o cuando se trate de las sanciones alternativas de reclusión domiciliaria, \
      trabajo correccional sin internamiento, servicio en beneficio de la comunidad y limitación \
      de libertad" }

/-- Ley 151/2022, article 42.3: it always goes with imprisonment, for the same time. -/
def p42always : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "Cuando la sanción impuesta sea la de privación de libertad o trabajo correccional \
      con internamiento, siempre se aplica la sanción accesoria de privación de derechos, y su \
      duración es por un término igual al de la principal." }

/-- Ley 151/2022, article 42.4: a court may suspend it for a person who is at liberty. -/
def p42lift : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "En los casos en los que el tribunal haya impuesto la sanción de privación de \
      derechos, puede suspender su ejecución, en lo relativo al ejercicio del sufragio activo o \
      del derecho a ocupar cargo de dirección, siempre que el sancionado esté en libertad y la \
      naturaleza del hecho por el que fue condenado lo haga razonable." }

/-- Ley 152/2022, article 64: the loss of rights begins with the main sentence. -/
def x64 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-64", version := "2022-11-29"
    language := "es"
    quote := "La sanción accesoria de privación de derechos comienza a cumplirse conjuntamente \
      con la sanción principal." }

/-- Ley 152/2022, article 160: a court may suspend the loss of the vote on request, and when it
grants early release. -/
def x160 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-160", version := "2022-11-29"
    language := "es"
    quote := "El tribunal competente, previa solicitud, puede suspender la aplicación de la \
      sanción accesoria de privación de derechos en lo relativo al ejercicio del sufragio activo, \
      o a ocupar cargos de dirección; asimismo, al resolver las solicitudes de otorgamiento de \
      los beneficios de excarcelación anticipada, puede disponerlo en la resolución que dicte." }

/-- Ley 152/2022, article 161: what the court weighs before it suspends the loss. -/
def x161 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-161", version := "2022-11-29"
    language := "es"
    quote := "Para conceder la suspensión de la aplicación de la sanción accesoria de privación \
      de derechos en lo relativo al ejercicio del sufragio activo o a ocupar cargos de dirección, \
      el tribunal valora la índole del delito, su repercusión social y las características \
      personales del sancionado." }

/-- Ley 62/1987, article 3.1: the penal law of the day of the offence applies. Article 3.2 adds that
a later one applies if it is more favourable. -/
def k3 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-3", version := "1988-04-30"
    language := "es"
    quote := "La ley penal aplicable es la vigente en el momento de la comisión del acto punible." }

/-- Ley 62/1987, article 32.1: correctional work with internment stands in place of imprisonment, as
articles 33.1 and 34.1 say of correctional work without internment and of limited liberty. -/
def k32 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-32", version := "1997-08-25"
    language := "es"
    quote := "La sanción de trabajo correccional con internamiento es subsidiaria de la de \
      privación de libertad que no exceda de cinco años" }

/-- Ley 62/1987, article 37.1: the loss of rights takes the vote. -/
def k37loss : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-37", version := "1988-04-30"
    language := "es"
    quote := "La Sanción de privación de derechos comprende la pérdida del derecho al sufragio \
      activo y pasivo" }

/-- Ley 62/1987, article 37.2: it goes with every sentence of imprisonment, for the same time. -/
def k37always : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-37", version := "1988-04-30"
    language := "es"
    quote := "La sanción de privación de derechos se aplica en todos aquellos casos en que se \
      impone la de privación de libertad, y su duración es por término igual que el de ésta." }

/-- Ley 62/1987, article 37.3: a court may extend it once the imprisonment is served. -/
def k37extend : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-37", version := "1988-04-30"
    language := "es"
    quote := "El tribunal puede extender la sanción de privación de derechos por un período igual \
      al de privación de libertad a partir del cumplimiento de ésta, sin exceder de cinco años." }

/-- Ley 21/1979, article 3.1: the penal law of the day of the offence applies. Article 3.2 adds that
a later one applies if it is more favourable. -/
def q3 : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-3", version := "1979-11-01"
    language := "es"
    quote := "La ley penal aplicable es la que se halle en vigor en el momento de la comisión del \
      acto punible." }

/-- Ley 21/1979, article 28.3 a): the loss of public rights is an accessory penalty. Article 28.2
lists limited liberty as a principal penalty of its own, beside imprisonment. -/
def q28 : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-28", version := "1979-11-01"
    language := "es"
    quote := "Las sanciones accesorias son las siguientes: a) privación de derechos públicos;" }

/-- Ley 21/1979, article 32.1: limited liberty stands in place of imprisonment. -/
def q32 : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-32", version := "1979-11-01"
    language := "es"
    quote := "La sanción de limitación de libertad es subsidiaria de la de privación de libertad \
      que no exceda de tres años" }

/-- Ley 21/1979, article 33: limited liberty ends as a penalty of its own, once it is served. -/
def q33 : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-33", version := "1979-11-01"
    language := "es"
    quote := "Si el sancionado a limitación de libertad cumple las obligaciones impuestas, el \
      Tribunal, al transcurrir su término y previo informe favorable de los órganos de prevención \
      del delito, declara extinguida la sanción." }

/-- Ley 21/1979, article 37.1: the loss of public rights takes the vote. -/
def q37loss : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-37", version := "1979-11-01"
    language := "es"
    quote := "La sanción de privación de derechos públicos comprende la pérdida del derecho al \
      sufragio activo y pasivo" }

/-- Ley 21/1979, article 37.2: it goes with every sentence of imprisonment, for the same time. -/
def q37always : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-37", version := "1979-11-01"
    language := "es"
    quote := "La sanción de privación de derechos públicos se aplica en todos aquellos casos en \
      que se impone la de privación de libertad, y su duración es por término igual que el de \
      ésta." }

/-- Ley 21/1979, article 37.3: a court may extend it once the imprisonment is served. -/
def q37extend : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/articulo-37", version := "1979-11-01"
    language := "es"
    quote := "El Tribunal puede extender la sanción de privación de derechos públicos por un \
      período igual al de privación de libertad a partir del cumplimiento de ésta, sin exceder de \
      cinco años." }

/-- Ley 21/1979, first final provision: the code it replaces. -/
def q1936 : Cite :=
  { source := "CU", provision := "go-1979-o3-ley-21/disposicion-final-primera"
    version := "1979-11-01", language := "es"
    quote := "Se derogan tal como se encuentran vigentes al tiempo de promulgarse la presente \
      Ley: 1) el Código de Defensa Social excepto los preceptos que regulan el tratamiento \
      jurídico penal de los menores" }

/-- Ley 1312/1976, article 9.1: three classes of citizens, by where they live. -/
def m9 : Cite :=
  { source := "CU", provision := "go-1976-o19-ley-1312/articulo-9", version := "2013-01-14"
    language := "es"
    quote := "Se expide Pasaporte Corriente a los ciudadanos cubanos residentes en el territorio \
      nacional que requieren viajar al extranjero por asuntos particulares, a los autorizados a \
      residir en el exterior y a los emigrados." }

/-- Ley 1312/1976, article 9.2: when a citizen has emigrated. -/
def m9out : Cite :=
  { source := "CU", provision := "go-1976-o19-ley-1312/articulo-9", version := "2013-01-14"
    language := "es"
    quote := "Se considera que un ciudadano cubano ha emigrado, cuando viaja al exterior por \
      asuntos particulares y permanece de forma ininterrumpida por un término superior a los 24 \
      meses sin la autorización correspondiente, así como cuando se domicilia en el exterior sin \
      cumplir las regulaciones migratorias vigentes." }

/-- Decreto 26/1978, article 40 a) and b): a longer stay abroad, and residence abroad. -/
def d40 : Cite :=
  { source := "CU", provision := "go-1978-o25-decreto-26/articulo-40", version := "2015-08-27"
    language := "es"
    quote := "a) Extender la permanencia en el exterior por un tiempo superior a 24 meses, cuando \
      por causas justificadas se ven imposibilitados de regresar al país en ese término. b) \
      Residencia en el Exterior, cuando requieren residir fuera del país de forma indefinida por \
      mantener una unión matrimonial, formalizada o no, con ciudadanos extranjeros o por otras \
      situaciones familiares y humanitarias excepcionales." }

/-- Decreto 26/1978, article 47: the visits to Cuba of the emigrated and of those with residence
abroad. -/
def d47 : Cite :=
  { source := "CU", provision := "go-1978-o25-decreto-26/articulo-47", version := "2013-01-14"
    language := "es"
    quote := "Los ciudadanos cubanos emigrados pueden permanecer hasta 90 días en sus visitas a \
      Cuba. 2. Los ciudadanos cubanos con residencia en el exterior pueden permanecer hasta 180 \
      días en sus visitas a Cuba." }

/-- Decreto 26/1978, article 48.1: the emigrated ask to establish their residence in the country. -/
def d48 : Cite :=
  { source := "CU", provision := "go-1978-o25-decreto-26/articulo-48", version := "2013-01-14"
    language := "es"
    quote := "Los ciudadanos cubanos emigrados que pretenden establecer su residencia en el \
      territorio nacional lo solicitan ante las representaciones diplomáticas o consulares" }

/-- Decreto-Ley 248/2007, article 7: whose domicile the register of addresses holds. Its article 16
has the register of electors brought up to date from it. -/
def r7 : Cite :=
  { source := "CU", provision := "go-2007-ex32-decreto-ley-248/articulo-7", version := "2007-07-02"
    language := "es"
    quote := "el Registro de Direcciones contiene los datos relativos al domicilio, según el lugar \
      de residencia, de: a) Los ciudadanos cubanos que residen en el territorio nacional; b) los \
      ciudadanos cubanos que se encuentran eventualmente fuera del territorio nacional, en \
      correspondencia con lo previsto en la legislación migratoria vigente;" }

/-- Ley 59/1987, article 28.3: the domicile of a person is the one in the official register. -/
def v28 : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-28", version := "1988-04-12"
    language := "es"
    quote := "El domicilio de las personas naturales es el que como tal consta en el registro \
      oficial correspondiente." }

/-- The penal law before the code of 1979, as it goes on being applied to an offence committed while
it was in force, which the mirror does not hold. -/
def code1936 : Blocker :=
  .gap "the Código de Defensa Social, promulgated by the Decreto-Ley No. 802 of 4 April 1936, with \
    the other penal laws that the first final provision of the Ley No. 21 of 1979 repeals, which \
    article 3 of each later code keeps for the offences committed while they were in force, unless \
    a later law is more favourable, and which the text mirror does not hold: which of their \
    sentences took the vote"

/-- Until 12 July 2019, whether a citizen who lives abroad and has not emigrated is still a
permanent resident of the country. -/
def permanent : Blocker :=
  .human l6b "ser residente permanente en el país"
    "The Ley No. 72 of 1992 does not say when a citizen abroad is still a permanent resident, nor \
    whether it follows the law on migration. That law and its regulation, the Decreto No. 26 of \
    1978, use the name of permanent resident only for foreigners. If the electoral law follows \
    them, a citizen abroad for up to 24 months, or for longer with an extension, has not emigrated \
    and is still a resident. One who holds the residence abroad of article 40 b) is set apart \
    from the residents of the national territory, but the decree also calls that residence a \
    category of travel, and has only the emigrated ask to establish their residence again. If the \
    words have a sense of their own, what counts is where the person has a lasting home, whatever \
    their papers say."

/-- Until 12 July 2019, whether article 205 b) covers those whom article 7 c) of the Ley No. 72
leaves out. -/
def disqualified : Blocker :=
  .human c205b "inhabilitados judicialmente"
    "Article 7 c) of the Ley No. 72 of 1992 takes the vote from everyone serving a sentence in \
    place of imprisonment. Article 205 of the Constitution leaves out, among those sentenced, only \
    the judicially disqualified. It does not say whether a court's sentence is enough for that, or \
    whether the sentence must carry the loss of the vote."

/-- Until 28 November 2022, and later for an offence judged under the code of 1987, whether a
penalty in place of imprisonment carries the loss of the vote. -/
def replaced : Blocker :=
  .human k37always "en todos aquellos casos en que se impone la de privación de libertad"
    "Article 37.2 of the Ley No. 62 of 1987 joins the loss of the vote to a sentence of \
    imprisonment. Under its articles 32 to 34 a court first fixes a prison sentence and then \
    applies in its place correctional work, with or without internment, or limited liberty, for \
    the same time. The code does not say whether imprisonment is then imposed, in the sense of \
    article 37.2, or only the penalty that stands in its place."

/-- For an offence judged under the code of 1979, whether limited liberty, the one penalty that code
puts in place of imprisonment, carries the loss of the vote. -/
def replaced1979 : Blocker :=
  .human q37always "en todos aquellos casos en que se impone la de privación de libertad"
    "Article 37.2 of the Ley No. 21 of 1979 joins the loss of the vote to a sentence of \
    imprisonment. Under its article 32 a court first fixes a prison sentence and then applies \
    limited liberty in its place, for the same time. The code does not say whether imprisonment is \
    then imposed, in the sense of article 37.2, or only the penalty that stands in its place."

/-- From 13 July 2019, whether a citizen who lives abroad has effective residence in Cuba. -/
def residence : Blocker :=
  .human e9 "los actos que evidencien su voluntad de permanecer en el mismo como su domicilio \
    permanente"
    "Article 9.2 of the Ley 127/2019 tells effective residence by presence in the country or by \
    acts that show a will to stay there as a permanent home, and does not say which acts are \
    enough. So whether a citizen who lives abroad keeps it, and has the vote, is for a person to \
    judge."

/-- Where the law was searched for a provision that leaves the armed forces or the police out of
the vote, and for what. -/
abbrev forcesSearches : List String :=
  ["text mirror, CU at 1ce210c, the 102 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: instituciones \
    armadas, institutos armados, Fuerzas Armadas, militar, policía, Ministerio del Interior"]

/-- Where the law was searched for a provision that leaves naturalised citizens out of the vote,
and for what. -/
abbrev naturalisedSearches : List String :=
  ["text mirror, CU at 1ce210c, the 102 norms, every provision and wording: naturaliza"]

/-- Where the law was searched for a provision that leaves ministers of religion out of the vote,
and for what. -/
abbrev clergySearches : List String :=
  ["text mirror, CU at 1ce210c, the 102 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: religi, culto, \
    sacerdo, iglesia, clérig"]

/-- Where the law was searched for a provision that leaves those who cannot read and write out of
the vote, and for what. -/
abbrev readSearches : List String :=
  ["text mirror, CU at 1ce210c, the 102 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: analfabet, \
    alfabetiz, leer, escribir, nivel de instrucción"]

/-- The group of article 205 c), which the checklist does not name. -/
def nonresident : Group :=
  .other "los que no cumplan con los requisitos de residencia en el país previstos en la ley"

/-- The citizens who have emigrated, in the words of article 48.1 of the Decreto No. 26 of 1978. -/
def emigrated : Group :=
  .other "los ciudadanos cubanos emigrados"

/-- The group of article 7 c) of the Ley No. 72, which the checklist does not name. -/
def subsidiary : Group :=
  .other "los que se encuentren cumpliendo una sanción subsidiaria de la privación de libertad"

/-- Those whom article 37.2 of the Ley No. 62 of 1987, or of the Ley No. 21 of 1979, reaches though
they are out of prison: on conditional release, on leave, or with the sentence conditionally
suspended. -/
def outside : Group :=
  .other "los sancionados a privación de libertad que no estén recluidos en establecimientos \
    penitenciarios"

/-- Those sentenced to one of the penalties that articles 32 to 34 of the Ley No. 62 of 1987 put in
place of imprisonment. -/
def corrected : Group :=
  .other "los sancionados a trabajo correccional con internamiento, a trabajo correccional sin \
    internamiento o a limitación de libertad"

/-- Those sentenced to the penalty that article 32 of the Ley No. 21 of 1979 puts in place of
imprisonment. -/
def limited : Group :=
  .other "los sancionados a limitación de libertad"

/-- Those to whose sentence article 42.3 of the Ley 151/2022 always joins the loss of the vote, and
who are at liberty, as article 42.4 says. -/
def released2022 : Group :=
  .other "los sancionados a privación de libertad o trabajo correccional con internamiento que \
    estén en libertad"

/-- Every kind on the checklist until 12 July 2019. -/
def conditions2019 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, l7b, k37loss, k37always]
  | .convicted => .found .narrows [c205b, l7b, l7c, l7ch, k37loss, k37always, k37extend]
  | .underGuardianship => .found .narrows [c205a, l7a]
  | .abroad => .found .narrows [c205c, l6b]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist under the electoral law of 2019 and the Penal Code of 1987. -/
def conditions1987 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, e8b, k37loss, k37always]
  | .convicted => .found .narrows [c205b, e8b, k37loss, k37always, k37extend]
  | .underGuardianship => .found .narrows [c205a, e8a]
  | .abroad => .found .narrows [c205c, e7c, e8c]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist from 29 November 2022. -/
def conditions2022 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, e8b, p42loss, p42always]
  | .convicted => .found .narrows [c205b, e8b, p42loss, p42may, p42always]
  | .underGuardianship => .found .narrows [c205a, e8a]
  | .abroad => .found .narrows [c205c, e7c, e8c]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist under the electoral law of 1992, for a sentence under the Penal Code
of 1979. -/
def older1992 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, l7b, k3, q37loss, q37always]
  | .convicted => .found .narrows [c205b, l7b, l7c, l7ch, k3, q37loss, q37always, q37extend]
  | .underGuardianship => .found .narrows [c205a, l7a]
  | .abroad => .found .narrows [c205c, l6b]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist under the electoral law of 2019, for a sentence under the Penal Code
of 1979. -/
def older2019 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, e8b, k3, q37loss, q37always]
  | .convicted => .found .narrows [c205b, e8b, k3, q37loss, q37always, q37extend]
  | .underGuardianship => .found .narrows [c205a, e8a]
  | .abroad => .found .narrows [c205c, e7c, e8c]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- From 29 November 2022, the same, by the rule of the Ley 151/2022 on the law that applies. -/
def older2022 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, e8b, p3, q37loss, q37always]
  | .convicted => .found .narrows [c205b, e8b, p3, q37loss, q37always, q37extend]
  | .underGuardianship => .found .narrows [c205a, e8a]
  | .abroad => .found .narrows [c205c, e7c, e8c]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Those sentenced for an offence to which the Penal Code of 1979 still applies, under the
electoral law of 1992. That code joins the loss of the vote to every prison sentence, as the code of
1987 does. -/
def oldest1992 : Exception Local Answer :=
  { name := "code-of-1979"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1979 still applies."
    basis :=
      [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k3, q28, q32, q33, q37loss, q37always, q37extend, m9,
        m9out, d40, d47, d48, r7, v28]
    applies := fun _ l => l.code == .of1979
    outcome := fun _ _ =>
      .determined
        { headline := .determined .qualified [c205]
          conditions := older1992
          effective :=
            .determined
              { groups :=
                  [{ group := .prisoners,
                     condition := .determined .all [c205b, l7b, k3, q37loss, q37always] },
                   { group := outside,
                     condition := .determined .all [c205b, l7b, k3, q37loss, q37always] },
                   { group := subsidiary,
                     condition := .undetermined [disqualified, replaced1979] },
                   { group := .convicted,
                     condition :=
                       .determined .byCourt [c205b, l7ch, k3, q37loss, q37extend] },
                   { group := .underGuardianship, condition := .determined .all [c205a, l7a] },
                   { group := emigrated,
                     condition :=
                       .determined .all [c205c, l6b, l6r, m9out, d48, r7, v28] },
                   { group := .abroad, condition := .undetermined [permanent] },
                   { group := nonresident, condition := .determined .all [c205c, l6b] }] }
              [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k3, q28, q32, q33, q37loss, q37always,
                q37extend, m9out, d48, r7, v28] }
        [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k3, q28, q32, q33, q37loss, q37always, q37extend,
          m9out, d48, r7, v28] }

/-- Those sentenced for an offence to which the Código de Defensa Social of 1936 still applies,
under the electoral law of 1992: whether their sentence takes the vote is for that code. -/
def first1992 : Exception Local Answer :=
  { name := "code-of-1936"
    summary := "A citizen sentenced for an offence to which the Código de Defensa Social of 1936 \
      still applies."
    basis := [c205b, l7b, k3, q3, q1936]
    applies := fun _ l => l.code == .of1936
    outcome := fun _ _ => .undetermined [code1936] }

/-- The Constitution, with the electoral law of 1992 and the Penal Code of 1987. -/
def fromConstitution : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the Constitution, the electoral law of 1992 \
          and the Penal Code of 1987."
        basis :=
          [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k32, k37loss, k37always, k37extend, m9, m9out, d40,
            d47, d48, r7, v28]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c205]
              conditions := conditions2019
              effective :=
                .determined
                  { groups :=
                      [{ group := .prisoners,
                         condition := .determined .all [c205b, l7b, k37loss, k37always] },
                       { group := outside,
                         condition := .determined .all [c205b, l7b, k37loss, k37always] },
                       { group := subsidiary, condition := .undetermined [disqualified, replaced] },
                       { group := .convicted,
                         condition := .determined .byCourt [c205b, l7ch, k37loss, k37extend] },
                       { group := .underGuardianship,
                         condition := .determined .all [c205a, l7a] },
                       { group := emigrated,
                         condition :=
                           .determined .all [c205c, l6b, l6r, m9out, d48, r7, v28] },
                       { group := .abroad, condition := .undetermined [permanent] },
                       { group := nonresident, condition := .determined .all [c205c, l6b] }] }
                  [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k32, k37loss, k37always, k37extend, m9out,
                    d48, r7, v28] }
            [c205, l6b, l6r, l7a, l7b, l7c, l7ch, k32, k37loss, k37always, k37extend, m9out, d48,
              r7, v28] }
    exceptions := [oldest1992, first1992] }

/-- Those sentenced for an offence to which the Penal Code of 1979 still applies, under the
electoral law of 2019. -/
def oldest2019 : Exception Local Answer :=
  { name := "code-of-1979"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1979 still applies."
    basis := [c205, e7c, e8a, e8b, e8c, e9, k3, q28, q32, q33, q37loss, q37always, q37extend]
    applies := fun _ l => l.code == .of1979
    outcome := fun _ _ =>
      .determined
        { headline := .determined .qualified [c205]
          conditions := older2019
          effective :=
            .determined
              { groups :=
                  [{ group := .prisoners,
                     condition := .determined .all [c205b, e8b, k3, q37loss, q37always] },
                   { group := outside,
                     condition := .determined .all [c205b, e8b, k3, q37loss, q37always] },
                   { group := limited, condition := .undetermined [replaced1979] },
                   { group := .convicted,
                     condition := .determined .byCourt [c205b, e8b, k3, q37loss, q37extend] },
                   { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
                   { group := .abroad, condition := .undetermined [residence] },
                   { group := nonresident, condition := .determined .all [c205c, e7c, e8c] }] }
              [c205, e7c, e8a, e8b, e8c, e9, k3, q28, q32, q33, q37loss, q37always, q37extend] }
        [c205, e7c, e8a, e8b, e8c, e9, k3, q28, q32, q33, q37loss, q37always, q37extend] }

/-- Those sentenced for an offence to which the Código de Defensa Social of 1936 still applies,
under the electoral law of 2019. -/
def first2019 : Exception Local Answer :=
  { name := "code-of-1936"
    summary := "A citizen sentenced for an offence to which the Código de Defensa Social of 1936 \
      still applies."
    basis := [c205b, e8b, k3, q3, q1936]
    applies := fun _ l => l.code == .of1936
    outcome := fun _ _ => .undetermined [code1936] }

/-- The electoral law of 2019, under the Penal Code of 1987. -/
def fromElectoralLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 },
                 stop := some { year := 2022, month := 11, day := 28 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the electoral law of 2019 and the Penal Code \
          of 1987."
        basis := [c205, e7c, e8a, e8b, e8c, e9, k32, k37loss, k37always, k37extend]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c205]
              conditions := conditions1987
              effective :=
                .determined
                  { groups :=
                      [{ group := .prisoners,
                         condition := .determined .all [c205b, e8b, k37loss, k37always] },
                       { group := outside,
                         condition := .determined .all [c205b, e8b, k37loss, k37always] },
                       { group := corrected, condition := .undetermined [replaced] },
                       { group := .convicted,
                         condition := .determined .byCourt [c205b, e8b, k37loss, k37extend] },
                       { group := .underGuardianship,
                         condition := .determined .all [c205a, e8a] },
                       { group := .abroad, condition := .undetermined [residence] },
                       { group := nonresident,
                         condition := .determined .all [c205c, e7c, e8c] }] }
                  [c205, e7c, e8a, e8b, e8c, e9, k32, k37loss, k37always, k37extend] }
            [c205, e7c, e8a, e8b, e8c, e9, k32, k37loss, k37always, k37extend] }
    exceptions := [oldest2019, first2019] }

/-- From 29 November 2022, those sentenced for an offence to which the Penal Code of 1987 still
applies. That code joins the loss of the vote to every prison sentence, suspended ones too, and the
Ley 152/2022 lets a court suspend that loss. -/
def earlier : Exception Local Answer :=
  { name := "code-of-1987"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1987 still applies."
    basis :=
      [c205, e7c, e8a, e8b, e8c, e9, p3, k32, k37loss, k37always, k37extend, x64, x160, x161]
    applies := fun _ l => l.code == .of1987
    outcome := fun _ _ =>
      .determined
        { headline := .determined .qualified [c205]
          conditions := conditions1987
          effective :=
            .determined
              { groups :=
                  [{ group := .prisoners,
                     condition := .determined .all [c205b, e8b, p3, k37loss, k37always, x64] },
                   { group := outside,
                     condition :=
                       .determined .all
                         [c205b, e8b, p3, k37loss, k37always, x64, x160, x161] },
                   { group := corrected, condition := .undetermined [replaced] },
                   { group := .convicted,
                     condition :=
                       .determined .byCourt [c205b, e8b, p3, k37loss, k37extend, x160, x161] },
                   { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
                   { group := .abroad, condition := .undetermined [residence] },
                   { group := nonresident, condition := .determined .all [c205c, e7c, e8c] }] }
              [c205, e7c, e8a, e8b, e8c, e9, p3, k32, k37loss, k37always, k37extend, x64, x160,
                x161] }
        [c205, e7c, e8a, e8b, e8c, e9, p3, k32, k37loss, k37always, k37extend, x64, x160, x161] }

/-- From 29 November 2022, those sentenced for an offence to which the Penal Code of 1979 still
applies. That code joins the loss of the vote to every prison sentence, suspended ones too, and the
Ley 152/2022 lets a court suspend that loss. -/
def oldest2022 : Exception Local Answer :=
  { name := "code-of-1979"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1979 still applies."
    basis :=
      [c205, e7c, e8a, e8b, e8c, e9, p3, q28, q32, q33, q37loss, q37always, q37extend, x64, x160,
        x161]
    applies := fun _ l => l.code == .of1979
    outcome := fun _ _ =>
      .determined
        { headline := .determined .qualified [c205]
          conditions := older2022
          effective :=
            .determined
              { groups :=
                  [{ group := .prisoners,
                     condition := .determined .all [c205b, e8b, p3, q37loss, q37always, x64] },
                   { group := outside,
                     condition :=
                       .determined .all
                         [c205b, e8b, p3, q37loss, q37always, x64, x160, x161] },
                   { group := limited, condition := .undetermined [replaced1979] },
                   { group := .convicted,
                     condition :=
                       .determined .byCourt [c205b, e8b, p3, q37loss, q37extend, x160, x161] },
                   { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
                   { group := .abroad, condition := .undetermined [residence] },
                   { group := nonresident, condition := .determined .all [c205c, e7c, e8c] }] }
              [c205, e7c, e8a, e8b, e8c, e9, p3, q28, q32, q33, q37loss, q37always, q37extend, x64,
                x160, x161] }
        [c205, e7c, e8a, e8b, e8c, e9, p3, q28, q32, q33, q37loss, q37always, q37extend, x64, x160,
          x161] }

/-- From 29 November 2022, those sentenced for an offence to which the Código de Defensa Social of
1936 still applies. -/
def first2022 : Exception Local Answer :=
  { name := "code-of-1936"
    summary := "A citizen sentenced for an offence to which the Código de Defensa Social of 1936 \
      still applies."
    basis := [c205b, e8b, p3, q3, q1936]
    applies := fun _ l => l.code == .of1936
    outcome := fun _ _ => .undetermined [code1936] }

/-- The electoral law of 2019, under the Penal Code of 2022. -/
def fromPenalCode : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 11, day := 29 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the electoral law of 2019 and the Penal Code \
          of 2022."
        basis :=
          [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160, x161]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c205]
              conditions := conditions2022
              effective :=
                .determined
                  { groups :=
                      [{ group := .prisoners,
                         condition :=
                           .determined .all [c205b, e8b, p42loss, p42always, p42lift, x64] },
                       { group := released2022,
                         condition :=
                           .determined .all
                             [c205b, e8b, p42loss, p42always, p42lift, x64, x160, x161] },
                       { group := .convicted,
                         condition :=
                           .determined .byCourt
                             [c205b, e8b, p42loss, p42may, p42lift, x160, x161] },
                       { group := .underGuardianship,
                         condition := .determined .all [c205a, e8a] },
                       { group := .abroad, condition := .undetermined [residence] },
                       { group := nonresident,
                         condition := .determined .all [c205c, e7c, e8c] }] }
                  [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160,
                    x161] }
            [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160, x161] }
    exceptions := [earlier, oldest2022, first2022] }

/-- Cuba's exclusion from voting cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { code := .current }
    versions := [fromConstitution, fromElectoralLaw, fromPenalCode] }

end OWL.World.CU.Cells.CivicVotingExclusions
