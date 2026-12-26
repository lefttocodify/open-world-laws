import OWL.World.CU.Cells.LaborPensionAge.Local

/-!
# Cuba's pension age: the encoding

Ley 105/2008 gives the ordinary old-age pension at 65 to a man and 60 to a woman with thirty years
of service, and five years earlier in Category II, heavy work. The ages rose by five years from the
earlier law, gradually by year of birth: Decreto 283/2009, its regulation, writes the scale, and who
already met the earlier requirements keeps them. With twenty years of service the extraordinary
pension starts at 65 and 60. Before the regulation, from 22 January to 23 April 2009, the law left
the scale to the Council of Ministers.

Decree-laws give the ages of the special schemes: the self-employed from 1 October 2010, and from
18 September 2021 in one scheme with the partners of private companies and of non-agricultural
cooperatives, which had their own from 11 December 2012; agricultural cooperatives, and land in
usufruct for tobacco, coffee and cocoa, from the first day, with other ages from 1 October 2012,
when the rest of the land in usufruct joins; the basic units of cooperative production from 6
February 2018, all three in one scheme of the farming sector from 3 December 2024; creators and
salaried artists from 4 February 2010, and all artists from 7 October 2013; creators in social
communication by the same rules from 10 December 2021; seafarers from 9 July 2020; holders of local
development projects from 11 November 2022; those who represent foreign commercial offices from 17
August 2023; and those who contract to work abroad from 16 December 2025. The military from 17
January 2017, the athletes from 10 March 2021 and the Ministry of the Interior from 1 August 2021
have a pension by years of service at any age. Other norms, which the text mirror does not hold,
govern the other special schemes and the insurance of professionals.

Ley 24/1979, the earlier law, gave the ordinary pension at 55 to a woman and 60 to a man with
twenty-five years of service, and five years earlier in Category II. It still governs the files open
on 22 January 2009. Decreto 259/1998 had the creators of plastic and applied arts wait for 65 until
3 February 2010.
-/

namespace OWL.World.CU.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- Ley 105/2008, article 22, item 1: the ordinary pension in Category I, normal work. -/
def ordinary : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-22"
    version := "2009-01-22", language := "es"
    quote := "1. Para los trabajadores comprendidos en la Categoría I: a) tener las mujeres 60 \
      años o más de edad y los hombres 65 años o más de edad; b) haber prestado no menos de 30 \
      años de servicios" }

/-- Ley 105/2008, article 22, item 2: the ordinary pension in Category II, heavy work. -/
def heavy : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-22"
    version := "2009-01-22", language := "es"
    quote := "2. Para los trabajadores comprendidos en la Categoría II: a) tener las mujeres 55 \
      años o más de edad y los hombres 60 años o más de edad; b) haber prestado no menos de 30 \
      años de servicios; c) haber laborado en trabajos comprendidos en esta Categoría no menos de \
      quince años anteriores a su solicitud, o el 75 % del tiempo de servicio requerido para tener \
      derecho a la pensión, si en el momento de solicitarla no se encontraba desempeñando un cargo \
      comprendido en esta Categoría" }

/-- Ley 105/2008, article 23: the extraordinary pension, for twenty years of service. -/
def extraordinary : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-23"
    version := "2009-01-22", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) tener las mujeres 60 años o \
      más de edad y los hombres 65 años o más de edad; b) haber prestado no menos de 20 años de \
      servicios" }

/-- Ley 105/2008, first transitional provision: the rise is gradual for seven years. -/
def gradual : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-transitoria-primera"
    version := "2009-01-22", language := "es"
    quote := "A los trabajadores que en el transcurso de los siete primeros años de vigencia de \
      la presente Ley, arriben a la edad de jubilación de 55 años las mujeres y 60 años los \
      hombres, se les incrementa hasta cinco años el requisito de edad y años de servicios para \
      obtener la pensión ordinaria por edad. Dicho incremento se aplica de forma gradual, \
      considerando la fecha de nacimiento y sexo del trabajador." }

/-- Ley 105/2008, first transitional provision, second paragraph: the regulation sets how. -/
def gradualRules : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-transitoria-primera"
    version := "2009-01-22", language := "es"
    quote := "El Reglamento regula las condiciones en que se aplica este incremento gradual" }

/-- Ley 105/2008, third transitional provision: who already met the earlier requirements. -/
def acquired : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-transitoria-tercera"
    version := "2009-01-22", language := "es"
    quote := "Los trabajadores que al entrar en vigor la presente Ley reúnan los requisitos \
      anteriores de edad, de 55 años las mujeres y 60 años los hombres, con 25 años de servicios, \
      tienen derecho a acogerse a la pensión ordinaria por edad en cualquier momento que la \
      soliciten." }

/-- Ley 105/2008, fourth transitional provision: the years of the extraordinary pension rise
gradually. -/
def gradualYears : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-transitoria-cuarta"
    version := "2009-01-22", language := "es"
    quote := "se incrementa gradualmente el requisito mínimo de 15 años de servicios establecidos \
      en la Ley anterior, para obtener la pensión por edad extraordinaria. El Reglamento regula \
      las condiciones en que se aplica este incremento" }

/-- Ley 105/2008, second final provision: the Council of Ministers makes the regulation. -/
def regulator : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-final-segunda"
    version := "2009-01-22", language := "es"
    quote := "El Consejo de Ministros, a propuesta del Ministro de Trabajo y Seguridad Social, \
      dicta dentro del término de sesenta días, a partir de la entrada en vigor de la presente \
      Ley, su Reglamento" }

/-- Decreto 283/2009, article 26, item 1: women in Category I, by year of birth. -/
def womenScale : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-26"
    version := "2009-04-24", language := "es"
    quote := "1. Las mujeres comprendidas en la Categoría I: a) nacidas en 1954, deben acreditar \
      55 años y 6 meses de edad y 25 años y 6 meses de servicios prestados; b) nacidas en 1955, \
      deben acreditar 56 años de edad y 26 años de servicios prestados; c) nacidas en 1956, deben \
      acreditar 56 años y 6 meses de edad y 26 años y 6 meses de servicios prestados; d) nacidas \
      en 1957, deben acreditar 57 años de edad y 27 años de servicios prestados; e) nacidas en \
      1958, deben acreditar 58 años de edad y 28 años de servicios prestados; f) nacidas en 1959, \
      deben acreditar 59 años de edad y 29 años de servicios prestados; g) nacidas a partir de \
      1960, deben acreditar 60 años de edad y 30 años de servicios prestados." }

/-- Decreto 283/2009, article 26, item 2: men in Category I, by year of birth. -/
def menScale : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-26"
    version := "2009-04-24", language := "es"
    quote := "2. Los hombres comprendidos en la Categoría I: a) nacidos en 1949, deben acreditar \
      60 años y 6 meses de edad y 25 años y 6 meses de servicios prestados; b) nacidos en 1950, \
      deben acreditar 61 años de edad y 26 años de servicios prestados; c) nacidos en 1951, deben \
      acreditar 61 años y 6 meses de edad y 26 años y 6 meses de servicios prestados; d) nacidos \
      en 1952, deben acreditar 62 años de edad y 27 años de servicios prestados; e) nacidos en \
      1953, deben acreditar 63 años de edad y 28 años de servicios prestados; f) nacidos en 1954, \
      deben acreditar 64 años de edad y 29 años de servicios prestados; g) nacidos a partir de \
      1955, deben acreditar 65 años de edad y 30 años de servicios prestados." }

/-- Decreto 283/2009, article 26, item 3: women in Category II, by year of birth. -/
def womenHeavyScale : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-26"
    version := "2009-04-24", language := "es"
    quote := "3. Las mujeres comprendidas en la Categoría II: a) nacidas en 1959, deben acreditar \
      50 años y 6 meses de edad y 25 años y 6 meses de servicios prestados; b) nacidas en 1960, \
      deben acreditar 51 años de edad y 26 años de servicios prestados; c) nacidas en 1961, deben \
      acreditar 51 años y 6 meses de edad y 26 años y 6 meses de servicios prestados; d) nacidas \
      en 1962, deben acreditar 52 años de edad y 27 años de servicios prestados; e) nacidas en \
      1963 deben acreditar 53 años de edad y 28 años de servicios prestados; f) nacidas en 1964, \
      deben acreditar 54 años de edad y 29 años de servicios prestados; g) nacidas a partir de \
      1965, deben acreditar 55 años de edad y 30 años de servicios prestados." }

/-- Decreto 283/2009, article 26, item 4: men in Category II, by year of birth. -/
def menHeavyScale : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-26"
    version := "2009-04-24", language := "es"
    quote := "4. Los hombres comprendidos en la Categoría II: a) nacidos en 1954, deben acreditar \
      55 años y 6 meses de edad y 25 años y 6 meses de servicios prestados; b) nacidos en 1955, \
      deben acreditar 56 años de edad y 26 años de servicios prestados; c) nacidos en 1956, deben \
      acreditar 56 años y 6 meses de edad y 26 años y 6 meses de servicios prestados; d) nacidos \
      en 1957, deben acreditar 57 años de edad y 27 años de servicios prestados; e) nacidos en \
      1958, deben acreditar 58 años de edad y 28 años de servicios prestados; f) nacidos en 1959, \
      deben acreditar 59 años de edad y 29 años de servicios prestados; g) nacidos a partir de \
      1960, deben acreditar 60 años de edad y 30 años de servicios prestados." }

/-- Decreto 283/2009, article 26, last paragraph: the share of the service in Category II. -/
def heavyShare : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-26"
    version := "2009-04-24", language := "es"
    quote := "se requiere que hayan laborado en trabajos comprendidos en esta categoría con \
      anterioridad a la solicitud de la pensión, no menos del 50 % del tiempo de servicio \
      requerido para tener derecho a la pensión, o el 75 % si en el momento de solicitarla no se \
      encontraban desempeñando un cargo comprendido en esta categoría." }

/-- Decreto 283/2009, article 29: the years of the extraordinary pension, by year of birth. -/
def yearsScale : Cite :=
  { source := "CU", provision := "go-2009-ex13-decreto-283/articulo-29"
    version := "2009-04-24", language := "es"
    quote := "1. Las mujeres nacidas en: a) 1949, deben acreditar 15 años de servicios prestados; \
      b) 1950, deben acreditar 16 años de servicios prestados; c) 1951, deben acreditar 17 años de \
      servicios prestados; d) 1952, deben acreditar 18 años de servicios prestados; e) 1953, deben \
      acreditar 19 años de servicios prestados; f) a partir de 1954 deben acreditar 20 años de \
      servicios prestados. 2. Los hombres nacidos en: a) 1944, deben acreditar 15 años de \
      servicios prestados; b) 1945, deben acreditar 16 años de servicios prestados; c) 1946, deben \
      acreditar 17 años de servicios prestados; d) 1947, deben acreditar 18 años de servicios \
      prestados; e) 1948, deben acreditar 19 años de servicios prestados; f) a partir de 1949 \
      deben acreditar 20 años de servicios prestados." }

/-- Ley 105/2008, article 5, wording of 2009: special schemes have legislation of their own. -/
def schemes2009 : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-5"
    version := "2009-01-22", language := "es"
    quote := "Los regímenes especiales protegen a las personas que realizan actividades que, por \
      su naturaleza o por la índole de sus procesos productivos o de servicios, requieren adecuar \
      los beneficios de la seguridad social a sus condiciones. Estos regímenes especiales se \
      regulan mediante legislaciones específicas para: a) los militares de las Fuerzas Armadas \
      Revolucionarias; b) los combatientes del Ministerio del Interior; c) los creadores de artes \
      plásticas y aplicadas, musicales, literarios, de audiovisuales y trabajadores artísticos; d) \
      los miembros de las Cooperativas de Producción Agropecuaria; e) los usufructuarios de \
      tierra; f) los trabajadores por cuenta propia; y g) aquellos otros que resulten necesarios." }

/-- Ley 105/2008, article 3.3, wording of 25 November 2026: the special schemes. -/
def schemes2026 : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-3"
    version := "2026-11-25", language := "es"
    quote := "Los regímenes especiales protegen a las personas que realizan actividades que, por \
      su naturaleza o por la índole de sus procesos productivos o de servicios, requieren adecuar \
      los beneficios de la seguridad social a sus condiciones y se regulan mediante legislaciones \
      específicas para: a) Militares de las Fuerzas Armadas Revolucionarias; b) combatientes del \
      Ministerio del Interior; c) creadores, artistas, técnicos, personal de apoyo, así como de la \
      protección especial a los trabajadores asalariados del sector; d) gente de mar; e) atletas \
      activos categorizados y glorias deportivas; f) creativos en la esfera de la comunicación \
      social; g) ciudadanos cubanos designados como representantes en las representaciones \
      extranjeras en la República de Cuba; h) productores agropecuarios y forestales; i) \
      trabajadores que de forma individual se contratan para laborar en el exterior; j) \
      trabajadores por cuenta propia, socios de micro, pequeñas y medianas empresas y empresas \
      privadas con más de cien (100) trabajadores y así como los titulares de los proyectos de \
      desarrollo local que no son sujetos del régimen general de seguridad social o de cualquier \
      otro régimen especial; y k) otros que resulten necesarios." }

/-- Ley 105/2008, fourth special provision: the insurance of professionals stays in force. -/
def insured : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-especial-cuarta"
    version := "2009-01-22", language := "es"
    quote := "Se declara vigente el régimen de seguro social establecido por la Ley No. 1165, de \
      23 de septiembre de 1964, para los profesionales universitarios, no universitarios y las \
      demás personas en ella protegidas, quienes mantendrán su derecho de acuerdo con las \
      condiciones que fijan las Disposiciones Adicionales Tercera y Cuarta agregadas por su \
      Artículo 2 a la Ley No. 1100, de 27 de marzo de 1963, de Seguridad Social." }

/-- Ley 105/2008, eleventh transitional provision: files open when it came into force. -/
def pending : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-transitoria-decimoprimera"
    version := "2009-01-22", language := "es"
    quote := "Los expedientes de pensiones que se encuentren radicados y en trámite al momento de \
      entrar en vigor la presente Ley, son resueltos conforme a la legislación por la que fueron \
      promovidos. No obstante, si la presente Ley le resulta más favorable al promovente, se le \
      aplican de oficio sus disposiciones." }

/-- Ley 105/2008, fourth final provision: it repeals the earlier law. -/
def repealed : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/disposicion-final-cuarta"
    version := "2009-01-22", language := "es"
    quote := "Se derogan la Ley No. 24, de 28 de agosto de 1979" }

/-- Ley 105/2008, article 12, opening words and item a): whom the general scheme protects. -/
def covered : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-12"
    version := "2009-01-22", language := "es"
    quote := "Están protegidos por el régimen general de seguridad social: a) los trabajadores \
      asalariados de los sectores estatal, mixto, cooperativo y privado;" }

/-- Ley 105/2008, article 12, items c) and d): Cuban workers in missions and abroad. -/
def missions : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-12"
    version := "2009-01-22", language := "es"
    quote := "c) los trabajadores cubanos que, debidamente autorizados, laboren en las misiones \
      diplomáticas y consulares, representaciones de organismos internacionales y oficinas \
      comerciales acreditadas en Cuba y en empresas extranjeras radicadas o representadas en el \
      país, o presten servicios a su personal; d) los trabajadores cubanos que en territorio \
      extranjero, debidamente autorizados, laboren en empresas cubanas o en funciones encomendadas \
      por el Gobierno, en empresas, instituciones o en organismos internacionales;" }

/-- Ley 105/2008, article 19: every worker has a right to the pension. -/
def everyone : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-19"
    version := "2009-01-22", language := "es"
    quote := "Todo trabajador tiene derecho a una pensión por edad en razón de ésta y los años de \
      servicios prestados, siempre que cumpla los requisitos establecidos por la presente Ley." }

/-- Ley 116/2013, article 9 a): who a worker is, with rights of social security. -/
def worker2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-9"
    version := "2014-06-18", language := "es"
    quote := "trabajador: persona natural cubana o extranjera residente permanente en el \
      territorio nacional con capacidad jurídica, que labora con subordinación a una persona \
      jurídica o natural y percibe por ello una remuneración; que disfruta los derechos de trabajo \
      y de seguridad social y cumple los deberes y obligaciones que por la legislación le \
      corresponden" }

/-- Ley 116/2013, article 7: workers are protected in old age as the social security law says. -/
def protected2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-7"
    version := "2014-06-18", language := "es"
    quote := "Los trabajadores reciben protección, mediante el Sistema de Seguridad Social, en \
      casos de enfermedad, accidente, maternidad, invalidez y vejez, si acontece su fallecimiento, \
      reciben esa protección sus familiares, de conformidad con lo establecido en la Ley de \
      Seguridad Social o en los regímenes especiales, según el caso." }

/-- Decreto-Ley 297/2012, article 6: the ordinary pension of a cooperative member. -/
def coopOrdinary : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/articulo-6"
    version := "2012-10-01", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: a) tener las mujeres 60 años o más y \
      los hombres 65 años o más de edad; b) haber prestado no menos de 30 años de servicios" }

/-- Decreto-Ley 297/2012, article 7: the extraordinary pension of a cooperative member. -/
def coopTwenty : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/articulo-7"
    version := "2012-10-01", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) tener las mujeres 60 años o \
      más y los hombres 65 años o más de edad; b) haber prestado no menos de 20 años de servicios" }

/-- Decreto-Ley 297/2012, first transitional provision: the rise, as in Decreto 283/2009. -/
def coopRise : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/disposicion-transitoria-primera"
    version := "2012-10-01", language := "es"
    quote := "A los cooperativistas que, en el transcurso de los 7 primeros años de vigencia del \
      presente Decreto-Ley, arriben a la edad de jubilación de 55 años las mujeres y 60 años los \
      hombres, se les incrementa hasta 5 años el requisito de edad y años de servicios para \
      obtener la pensión ordinaria por edad. Dicho incremento se aplica de forma gradual, \
      considerando la fecha de nacimiento y sexo del cooperativista, en los mismos términos y \
      condiciones que se establecen en el Decreto No. 283 de 6 de abril de 2009 “Reglamento de la \
      Ley de Seguridad Social”." }

/-- Decreto-Ley 297/2012, third transitional provision: who met the earlier requirements. -/
def coopAcquired : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/disposicion-transitoria-tercera"
    version := "2012-10-01", language := "es"
    quote := "Los cooperativistas que al entrar en vigor el presente Decreto-Ley reúnan los \
      requisitos anteriores de edad, de 55 años las mujeres y 60 años los hombres, con 25 años de \
      servicios, pueden acogerse a la pensión ordinaria por edad a la que obtuvieron el derecho, \
      en cualquier momento que la soliciten." }

/-- Decreto-Ley 297/2012, fourth transitional provision: the years rise gradually. -/
def coopYears : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/disposicion-transitoria-cuarta"
    version := "2012-10-01", language := "es"
    quote := "En el transcurso de los 5 primeros años de vigencia del presente Decreto-Ley, se \
      incrementa gradualmente el requisito mínimo de 15 años de servicios establecidos en el \
      Decreto-Ley No. 217 de 8 de febrero de 2001, para obtener la pensión por edad \
      extraordinaria. El Decreto No. 283 de 6 de abril de 2009 “Reglamento de la Ley de Seguridad \
      Social” regula las condiciones en que se aplica este incremento" }

/-- Decreto-Ley 297/2012, fifth transitional provision: who brought land before August 1988. -/
def coopFounder : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-297/disposicion-transitoria-quinta"
    version := "2012-10-01", language := "es"
    quote := "El miembro de una cooperativa aportador de tierra que se haya incorporado a la \
      cooperativa antes de primero de agosto de 1988, tiene derecho a disfrutar de la pensión \
      mínima con cargo al presupuesto de la seguridad social, si tienen 65 o más años de edad los \
      hombres y 60 o más las mujeres, o cualquier edad si están incapacitados para el trabajo, sin \
      que se les exija acreditar tiempo de servicio alguno." }

/-- Decreto-Ley 298/2012, article 59: the ordinary pension of a holder of land in usufruct. -/
def landOrdinary : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-298/articulo-59"
    version := "2012-10-01", language := "es"
    quote := "Para tener derecho a la pensión ordinaria por edad se requiere: a) tener la mujeres \
      60 años de edad y los hombres 65 años; b) acreditar 30 años de contribución" }

/-- Decreto-Ley 298/2012, article 61: the extraordinary pension of a holder of land. -/
def landTwenty : Cite :=
  { source := "CU", provision := "go-2012-ex43-decreto-ley-298/articulo-61"
    version := "2012-10-01", language := "es"
    quote := "Para tener derecho a la pensión extraordinaria por edad se requiere: a) tener las \
      mujeres 62 años de edad y los hombres 67 años; b) acreditar 20 años de contribución" }

/-- Decreto-Ley 312/2013, article 22: the ordinary pension of creators and artists. -/
def artistOrdinary : Cite :=
  { source := "CU", provision := "go-2013-ex28-decreto-ley-312/articulo-22"
    version := "2013-10-07", language := "es"
    quote := "Para tener derecho a la pensión ordinaria por edad se requiere: a) Tener las \
      mujeres sesenta (60) años de edad y los hombres sesenta y cinco (65) años; b) acreditar \
      treinta (30) años de contribución" }

/-- Decreto-Ley 312/2013, article 24: the extraordinary pension of creators and artists. -/
def artistTwenty : Cite :=
  { source := "CU", provision := "go-2013-ex28-decreto-ley-312/articulo-24"
    version := "2013-10-07", language := "es"
    quote := "Para tener derecho a la pensión extraordinaria por edad se requiere: a) Tener las \
      mujeres sesenta (60) años de edad y los hombres sesenta y cinco (65) años; b) acreditar \
      veinte (20) años de contribución" }

/-- Decreto-Ley 312/2013, article 77: a pension by seniority for artists of some activities. -/
def artists : Cite :=
  { source := "CU", provision := "go-2013-ex28-decreto-ley-312/articulo-77"
    version := "2013-10-07", language := "es"
    quote := "Se concede el derecho a una pensión por antigüedad a los artistas, cualquiera que \
      sea su condición laboral, que se desempeñan en las actividades que se relacionan a \
      continuación, para cuya realización se exigen particulares condiciones físicas e \
      intelectuales: a) Bailarinas figurantes; b) bailarines; c) mimos; d) acróbatas; e) \
      trapecistas; f) malabaristas; g) equilibristas; h) domadores de fieras; i) payasos; j) \
      narradores comentaristas deportivos; k) animadores; l) locutores; m) vocalistas; n) poetas \
      decimistas improvisadores; o) instrumentistas de viento; p) actores; y q) percusionistas." }

/-- Decreto-Ley 312/2013, article 78: its years of service, whatever the age. -/
def seniority : Cite :=
  { source := "CU", provision := "go-2013-ex28-decreto-ley-312/articulo-78"
    version := "2013-10-07", language := "es"
    quote := "Para obtener la pensión por antigüedad, en las actividades artísticas a que se \
      refiere el artículo anterior, se requiere que el artista, con independencia de la edad, \
      acredite el tiempo de servicios siguiente: a) Quince (15) años las bailarinas figurantes; b) \
      veinte (20) años los bailarines, mimos, acróbatas, trapecistas, malabaristas, equilibristas, \
      domadores de fieras e instrumentistas de viento, pudiendo completar este tiempo con el \
      empleado en la actividad señalada en el inciso a); c) veinticinco (25) años los payasos, \
      narradores comentaristas deportivos, animadores, locutores, vocalistas, poetas decimistas \
      improvisadores y percusionistas, pudiendo completar este tiempo con el empleado en las \
      actividades señaladas en los incisos a) y b); y d) treinta (30) años los actores, pudiendo \
      completar este tiempo con el empleado en las actividades señaladas en los incisos a), b) y \
      c)." }

/-- Decreto-Ley 278/2010, article 1: the special scheme of the self-employed. -/
def selfWho : Cite :=
  { source := "CU", provision := "go-2010-exe11-decreto-ley-278/articulo-1"
    version := "2010-10-01", language := "es"
    quote := "Se establece un régimen especial de Seguridad Social dirigido a la protección de \
      los trabajadores por cuenta propia que no son sujetos del régimen general de Seguridad \
      Social o cualquier otro régimen especial." }

/-- Decreto-Ley 278/2010, article 50: the ordinary pension of the self-employed. -/
def selfOrdinary : Cite :=
  { source := "CU", provision := "go-2010-exe11-decreto-ley-278/articulo-50"
    version := "2010-10-01", language := "es"
    quote := "Para tener derecho a la pensión ordinaria por edad se requiere: a) tener las \
      mujeres 60 años de edad y los hombres 65 años; b) acreditar 30 años de contribución" }

/-- Decreto-Ley 278/2010, article 52: the extraordinary pension of the self-employed. -/
def selfTwenty : Cite :=
  { source := "CU", provision := "go-2010-exe11-decreto-ley-278/articulo-52"
    version := "2010-10-01", language := "es"
    quote := "Para tener derecho a la pensión extraordinaria por edad se requiere: a) tener las \
      mujeres 62 años de edad y los hombres 67 años; b) acreditar 20 años de contribución" }

/-- Decreto-Ley 306/2012, article 1: the special scheme of non-agricultural cooperatives. -/
def partnerWho : Cite :=
  { source := "CU", provision := "go-2012-ex53-decreto-ley-306/articulo-1"
    version := "2012-12-11", language := "es"
    quote := "Se establece un régimen especial de seguridad social dirigido a la protección de \
      los cooperativistas asociados en cooperativas no agropecuarias, en lo adelante \
      cooperativistas, que no son sujetos del régimen general de seguridad social o cualquier otro \
      régimen especial." }

/-- Decreto-Ley 306/2012, article 40: the ordinary pension of these members. -/
def partnerOrdinary : Cite :=
  { source := "CU", provision := "go-2012-ex53-decreto-ley-306/articulo-40"
    version := "2012-12-11", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: a) Tener la mujer sesenta (60) años \
      o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no menos de \
      treinta (30) años de servicios" }

/-- Decreto-Ley 306/2012, article 41: the extraordinary pension of these members. -/
def partnerTwenty : Cite :=
  { source := "CU", provision := "go-2012-ex53-decreto-ley-306/articulo-41"
    version := "2012-12-11", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) Tener la mujer sesenta (60) \
      años o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no \
      menos de veinte (20) años de servicios" }

/-- Decreto-Ley 351/2017, article 1: the special scheme of the basic units of production. -/
def unitWho : Cite :=
  { source := "CU", provision := "goc-2018-54-ex12/articulo-1"
    version := "2018-02-06", language := "es"
    quote := "Se establece un Régimen Especial de Seguridad Social dirigido a la protección de \
      las personas asociadas en las unidades básicas de producción cooperativa, en lo adelante \
      cooperativistas." }

/-- Decreto-Ley 351/2017, article 37: the ordinary pension of these members. -/
def unitOrdinary : Cite :=
  { source := "CU", provision := "goc-2018-54-ex12/articulo-37"
    version := "2018-02-06", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: a) Tener la mujer sesenta (60) años \
      o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no menos de \
      treinta (30) años de contribución" }

/-- Decreto-Ley 351/2017, article 38: the extraordinary pension of these members. -/
def unitTwenty : Cite :=
  { source := "CU", provision := "goc-2018-54-ex12/articulo-38"
    version := "2018-02-06", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) Tener la mujer sesenta (60) \
      años o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no \
      menos de veinte (20) años de contribución" }

/-- Decreto-Ley 382/2019, article 1: the special scheme of seafarers. -/
def seaWho : Cite :=
  { source := "CU", provision := "goc-2020-480-o48/articulo-1"
    version := "2020-07-09", language := "es"
    quote := "Se establece un régimen especial de Seguridad Social dirigido a la protección de la \
      gente de mar que se encuentran controlados por la empresa Selecmar, mediante un contrato de \
      prestación de servicios, en lo adelante marinos." }

/-- Decreto-Ley 382/2019, article 50: the ordinary pension of seafarers. -/
def seaOrdinary : Cite :=
  { source := "CU", provision := "goc-2020-480-o48/articulo-50"
    version := "2020-07-09", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: a) Tener la mujer sesenta años o más \
      de edad y el hombre sesenta y cinco años o más de edad; b) acreditar no menos de treinta \
      años de contribución" }

/-- Decreto-Ley 382/2019, article 51: the extraordinary pension of seafarers. -/
def seaTwenty : Cite :=
  { source := "CU", provision := "goc-2020-480-o48/articulo-51"
    version := "2020-07-09", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) Tener la mujer sesenta años \
      o más de edad y el hombre sesenta y cinco años o más de edad; b) acreditar no menos de \
      veinte años de contribución" }

/-- Decreto-Ley 5/2020, article 1: the scheme of the basic units of production, anew. -/
def unit2021Who : Cite :=
  { source := "CU", provision := "goc-2020-672-o74/articulo-1"
    version := "2021-04-25", language := "es"
    quote := "ARTÍCULO 1. Se establece un régimen especial de seguridad social dirigido a la \
      protección de las personas asociadas en las unidades básicas de producción cooperativa, en \
      lo adelante cooperativistas." }

/-- Decreto-Ley 5/2020, article 37: the ordinary pension of these members. -/
def unit2021Ordinary : Cite :=
  { source := "CU", provision := "goc-2020-672-o74/articulo-37"
    version := "2021-04-25", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: a) Tener la mujer sesenta (60) años \
      o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no menos de \
      treinta (30) años de contribución" }

/-- Decreto-Ley 5/2020, article 38: the extraordinary pension of these members. -/
def unit2021Twenty : Cite :=
  { source := "CU", provision := "goc-2020-672-o74/articulo-38"
    version := "2021-04-25", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) Tener la mujer sesenta (60) \
      años o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) acreditar no \
      menos de veinte (20) años de contribución" }

/-- Decreto-Ley 48/2021, article 1: one scheme for the self-employed and private partners. -/
def private2021Who : Cite :=
  { source := "CU", provision := "goc-2021-779-o94/articulo-1"
    version := "2021-09-18", language := "es"
    quote := "El presente Decreto-Ley tiene como objeto, establecer el régimen especial de \
      seguridad social para los trabajadores por cuenta propia, los socios de las cooperativas no \
      agropecuarias y de las micro, pequeñas y medianas empresas privadas, que no son sujetos del \
      régimen general de seguridad social o cualquier otro régimen especial." }

/-- Decreto-Ley 48/2021, article 31: the ordinary pension of that scheme. -/
def private2021Ordinary : Cite :=
  { source := "CU", provision := "goc-2021-779-o94/articulo-31"
    version := "2021-09-18", language := "es"
    quote := "Para tener derecho a la pensión ordinaria por edad se requiere: a) Tener la mujer \
      sesenta (60) años o más de edad y el hombre sesenta y cinco (65) años o más de edad; b) \
      acreditar no menos de treinta (30) años de servicios" }

/-- Decreto-Ley 48/2021, article 34: the extraordinary pension of that scheme. -/
def private2021Twenty : Cite :=
  { source := "CU", provision := "goc-2021-779-o94/articulo-34"
    version := "2021-09-18", language := "es"
    quote := "Para tener derecho a la pensión extraordinaria por edad se requiere: a) Tener la \
      mujer sesenta (60) años de edad o más y el hombre sesenta y cinco (65) años o más; b) \
      acreditar no menos de veinte (20) años de contribución" }

/-- Decreto-Ley 92/2024, article 1: the scheme that followed, with local development projects. -/
def privateWho : Cite :=
  { source := "CU", provision := "goc-2024-444-o78/articulo-1"
    version := "2024-09-18", language := "es"
    quote := "El presente Decreto-Ley tiene como objeto establecer el régimen especial de \
      seguridad social para los trabajadores por cuenta propia, los socios de las cooperativas no \
      agropecuarias, y de las micro, pequeñas y medianas empresas privadas, así como los titulares \
      de los proyectos de desarrollo local que no son sujetos del régimen general de seguridad \
      social o de cualquier otro régimen especial." }

/-- Decreto-Ley 92/2024, article 1, wording of 25 November 2026: larger companies too. -/
def private2026Who : Cite :=
  { source := "CU", provision := "goc-2024-444-o78/articulo-1"
    version := "2026-11-25", language := "es"
    quote := "El presente Decreto-Ley tiene como objeto establecer el régimen especial de \
      seguridad social para los trabajadores por cuenta propia, los socios de las cooperativas no \
      agropecuarias, y de las micro, pequeñas y medianas empresas y empresas privadas con más de \
      cien (100) trabajadores, y los titulares de los proyectos de desarrollo local." }

/-- Decreto-Ley 92/2024, article 29: the ordinary pension of that scheme. -/
def privateOrdinary : Cite :=
  { source := "CU", provision := "goc-2024-444-o78/articulo-29"
    version := "2024-09-18", language := "es"
    quote := "Para tener derecho a la pensión ordinaria por edad se requiere: a) Tener la mujer \
      sesenta años o más de edad, y el hombre sesenta y cinco años o más de edad; b) acreditar no \
      menos de treinta años de servicios" }

/-- Decreto-Ley 92/2024, article 31: the extraordinary pension of that scheme. -/
def privateTwenty : Cite :=
  { source := "CU", provision := "goc-2024-444-o78/articulo-31"
    version := "2024-09-18", language := "es"
    quote := "Para tener derecho a la pensión extraordinaria por edad se requiere: a) Tener la \
      mujer sesenta años de edad o más, y el hombre sesenta y cinco años o más; b) acreditar no \
      menos de veinte años de contribución" }

/-- Decreto-Ley 57/2021, article 2: the creators in social communication. -/
def creatorWho : Cite :=
  { source := "CU", provision := "goc-2021-1123-ex103/articulo-2"
    version := "2021-12-10", language := "es"
    quote := "Artículo 2. Son sujetos de este Decreto-Ley, los creativos en la esfera de la \
      Comunicación Social que sean miembros de la Asociación Cubana de Comunicadores Sociales \
      (ACCS)." }

/-- Decreto-Ley 57/2021, article 4: the rules of Decreto-Ley 312/2013 govern their old age. -/
def creatorRule : Cite :=
  { source := "CU", provision := "goc-2021-1123-ex103/articulo-4"
    version := "2021-12-10", language := "es"
    quote := "Las cuestiones relativas a la protección del creativo ante la vejez, la invalidez \
      total, temporal o permanente y, en caso de muerte, a su familia, se rigen por las \
      disposiciones correspondientes, previstas en el Decreto-Ley 312, “Régimen especial de la \
      seguridad social de los creadores, artistas, técnicos y personal de apoyo, así como de la \
      protección especial a los trabajadores asalariados del sector”, de 31 de julio de 2013, con \
      las adecuaciones previstas en el presente Decreto-Ley." }

/-- Decreto-Ley 65/2022, article 1: holders of projects have the rules of the self-employed. -/
def projectWho : Cite :=
  { source := "CU", provision := "goc-2022-961-o103/articulo-1"
    version := "2022-11-11", language := "es"
    quote := "Artículo 1. Los titulares de los proyectos de desarrollo local que no son sujetos \
      del régimen general de seguridad social o de cualquier otro régimen especial, se rigen por \
      las disposiciones previstas para los trabajadores por cuenta propia en el Decreto-Ley 48 \
      “Del régimen especial de seguridad social para los trabajadores por cuenta propia, los \
      socios de las cooperativas no agropecuarias y de las micro, pequeñas y medianas empresas \
      privadas”, de 6 de agosto de 2021." }

/-- Decreto-Ley 73/2023, article 1: the scheme of who represents a foreign commercial office. -/
def officeWho : Cite :=
  { source := "CU", provision := "goc-2023-733-o79/articulo-1"
    version := "2023-08-17", language := "es"
    quote := "El presente Decreto-Ley tiene por objeto establecer un régimen especial de \
      seguridad social, en lo adelante, régimen especial, dirigido a la protección de los \
      ciudadanos cubanos residentes permanentes en el territorio nacional, que sean designados \
      representantes de las representaciones comerciales extranjeras en la República de Cuba, en \
      lo sucesivo, representante, con excepción de los que son sujetos del régimen general de \
      seguridad social." }

/-- Decreto-Ley 73/2023, article 1, wording of 25 November 2026. -/
def office2026Who : Cite :=
  { source := "CU", provision := "goc-2023-733-o79/articulo-1"
    version := "2026-11-25", language := "es"
    quote := "El presente Decreto-Ley tiene por objeto establecer un régimen especial de \
      seguridad social, en lo adelante, régimen especial, dirigido a la protección de los \
      ciudadanos cubanos residentes permanentes en el territorio nacional, que sean designados \
      representantes de las representaciones comerciales extranjeras en la República de Cuba, en \
      lo sucesivo, representante." }

/-- Decreto-Ley 73/2023, article 28: the ordinary pension of these representatives. -/
def officeOrdinary : Cite :=
  { source := "CU", provision := "goc-2023-733-o79/articulo-28"
    version := "2023-08-17", language := "es"
    quote := "Artículo 28. Para tener derecho a la pensión ordinaria por edad se requiere: a) \
      Tener las mujeres sesenta años de edad y los hombres sesenta y cinco años; b) acreditar \
      treinta años de servicios; c) que el representante haya contribuido efectivamente al régimen \
      especial, como mínimo, en los cinco años anteriores a la fecha en que cumplen los requisitos \
      de edad y contribución; y d) estar en activo como contribuyente." }

/-- Decreto-Ley 73/2023, article 29: the extraordinary pension of these representatives. -/
def officeTwenty : Cite :=
  { source := "CU", provision := "goc-2023-733-o79/articulo-29"
    version := "2023-08-17", language := "es"
    quote := "Artículo 29. Para tener derecho a la pensión extraordinaria por edad se requiere: \
      a) Tener las mujeres sesenta años de edad y los hombres sesenta y cinco años; b) acreditar \
      veinte años de servicios; c) que el representante haya contribuido efectivamente al régimen \
      especial, como mínimo, en los tres años anteriores a la fecha en que cumplen los requisitos \
      de edad y contribución; y d) estar en activo como contribuyente." }

/-- Decreto-Ley 73/2023, sole transitional provision: the first five years. -/
def officeRise : Cite :=
  { source := "CU", provision := "goc-2023-733-o79/disposicion-transitoria-unica"
    version := "2023-08-17", language := "es"
    quote := "ÚNICA: Los representantes que en el transcurso de los primeros cinco años de \
      vigencia del presente Decreto-Ley, arriben a la edad de jubilación de sesenta años las \
      mujeres y sesenta y cinco años los hombres y cumplan el requisito de años de servicios para \
      obtener la pensión por edad ordinaria o extraordinaria o se incapaciten completamente para \
      el trabajo, tienen derecho a que se le apliquen las disposiciones establecidas en la Ley de \
      Seguridad Social, para el cálculo de las pensiones, siempre que se encuentren en activo como \
      contribuyente al momento de la solicitud; igual derecho se aplica a los beneficiarios en \
      caso de su fallecimiento." }

/-- Decreto-Ley 85/2024, article 1: the scheme of who contracts individually to work abroad. -/
def abroadWho : Cite :=
  { source := "CU", provision := "goc-2025-569-ex89/articulo-1"
    version := "2025-12-16", language := "es"
    quote := "Se establece un régimen especial de seguridad social dirigido a la protección de \
      los trabajadores residentes en el territorio nacional, que de forma individual se contratan \
      para laborar en el exterior, en lo adelante trabajadores, que no son sujetos del régimen \
      general de seguridad social o cualquier otro régimen especial." }

/-- Decreto-Ley 85/2024, article 1, wording of 25 November 2026. -/
def abroad2026Who : Cite :=
  { source := "CU", provision := "goc-2025-569-ex89/articulo-1"
    version := "2026-11-25", language := "es"
    quote := "Se establece un régimen especial de seguridad social dirigido a la protección de \
      los trabajadores residentes en el territorio nacional, que de forma individual se contratan \
      para laborar en el exterior, en lo adelante trabajadores." }

/-- Decreto-Ley 85/2024, article 32: the ordinary pension of these workers. -/
def abroadOrdinary : Cite :=
  { source := "CU", provision := "goc-2025-569-ex89/articulo-32"
    version := "2025-12-16", language := "es"
    quote := "Artículo 32. Para tener derecho a la pensión ordinaria por edad se requiere: a) \
      Tener las mujeres sesenta años de edad y los hombres sesenta y cinco años; b) acreditar \
      treinta años de contribución; y c) estar en activo como contribuyente al momento de cumplir \
      los requisitos de edad y contribución." }

/-- Decreto-Ley 85/2024, article 33: the extraordinary pension of these workers. -/
def abroadTwenty : Cite :=
  { source := "CU", provision := "goc-2025-569-ex89/articulo-33"
    version := "2025-12-16", language := "es"
    quote := "Artículo 33. Para tener derecho a la pensión extraordinaria por edad se requiere: \
      a) Tener las mujeres sesenta años de edad y los hombres sesenta y cinco años; b) acreditar \
      veinte años de contribución; y c) estar en activo como contribuyente al momento de cumplir \
      los requisitos de edad y contribución." }

/-- Decreto-Ley 80/2023, article 1: the special scheme of the farming and forestry sector. -/
def farmWho : Cite :=
  { source := "CU", provision := "goc-2024-341-o49/articulo-1"
    version := "2024-12-03", language := "es"
    quote := "El presente Decreto-Ley tiene como objeto establecer un régimen especial de \
      seguridad social para los productores agropecuarios y forestales, en lo adelante productor \
      agropecuario, que comprende a: a) Los miembros de las cooperativas de producción \
      agropecuaria; b) los cooperativistas de las unidades básicas de producción cooperativa; c) \
      los cooperativistas en beneficio colectivo de las cooperativas de créditos y servicios en \
      funciones de dirección, producción o de los servicios; d) los propietarios de tierras \
      asociados o no a cooperativas de créditos y servicios, y familiares que laboran \
      permanentemente con ellos; e) los usufructuarios de tierras y los familiares que trabajan \
      permanentemente con ellos, y figuran en el expediente de inscripción del Registro de \
      Tenencia de la Tierra; f) los productores agropecuarios no poseedores de tierras; y g) los \
      trabajadores contratados para realizar labores de forma eventual o permanente que están \
      vinculados directamente a la producción agropecuaria de forma habitual. 2. El presente \
      Decreto-Ley también es de aplicación al gestor de fuerza de trabajo agropecuaria." }

/-- Decreto-Ley 80/2023, article 14: nine months of contribution count as a year of service. -/
def farmMonths : Cite :=
  { source := "CU", provision := "goc-2024-341-o49/articulo-14"
    version := "2024-12-03", language := "es"
    quote := "Para la acreditación del tiempo de servicios del productor agropecuario vinculado \
      directamente a la producción, se dispone un tratamiento diferenciado consistente en \
      reconocer por cada nueve meses de contribución un año de servicios" }

/-- Decreto-Ley 80/2023, article 34: the ordinary pension of the farming sector. -/
def farmOrdinary : Cite :=
  { source := "CU", provision := "goc-2024-341-o49/articulo-34"
    version := "2024-12-03", language := "es"
    quote := "Para obtener la pensión por edad ordinaria se requiere: a) Tener las mujeres, \
      sesenta años o más, y los hombres, sesenta y cinco años o más de edad; b) acreditar no menos \
      de treinta años de servicios" }

/-- Decreto-Ley 80/2023, article 35: the extraordinary pension of the farming sector. -/
def farmTwenty : Cite :=
  { source := "CU", provision := "goc-2024-341-o49/articulo-35"
    version := "2024-12-03", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) Tener las mujeres, sesenta \
      años o más, y los hombres, sesenta y cinco años o más de edad; b) acreditar no menos de \
      veinte años de servicios" }

/-- Decreto-Ley 80/2023, third transitional provision: the files open on its first day. -/
def farmFiles : Cite :=
  { source := "CU", provision := "goc-2024-341-o49/disposicion-transitoria-tercera"
    version := "2024-12-03", language := "es"
    quote := "TERCERA: Los expedientes de pensión que se encuentran en trámites al momento de \
      entrar en vigor el presente Decreto-Ley, se rigen por las disposiciones normativas por las \
      que se iniciaron." }

/-- Decreto-Ley 344/2016, article 21: the pensions by seniority of the military. -/
def militaryTypes : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/articulo-21"
    version := "2017-01-17", language := "es"
    quote := "ARTÍCULO 21. Los tipos de pensiones por antigüedad, son: a) De veinticinco (25) \
      años o más de Servicio Militar Activo, a la que tienen derecho los militares \
      independientemente de su edad; b) de veinte (20) a veinticuatro (24) años de Servicio \
      Militar Activo, a la que tienen derecho los militares de cuarenta (40) o más años de edad en \
      el momento de exclusión del registro militar y los que, independientemente de su edad, al \
      licenciarse se encuentren prestando servicio en cargos de pilotos aviadores o de las \
      tripulaciones de submarinos, o hubieran acumulado veinte (20) o más años en estos cargos y \
      fueran trasladados de ellos por edad o por limitaciones de su salud; y c) de treinta (30) o \
      más años de servicio militar y laboral, tomando en cuenta el tiempo trabajado como civil, a \
      la que tienen derecho los militares que hayan cumplido no menos de quince (15) años de \
      Servicio Militar Activo." }

/-- Decreto-Ley 344/2016, article 17: six months count as a year in the total of the service. -/
def militaryFraction : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/articulo-17"
    version := "2017-01-17", language := "es"
    quote := "ARTÍCULO 17. El tiempo total del servicio militar o laboral de los militares, se \
      computa por años completos. No obstante, en ambos casos, si al momento del licenciamiento, \
      al hacer el cómputo total de años de servicios se presentara una fracción de seis meses o \
      más, se considera como año completo." }

/-- Decreto-Ley 344/2016, article 22: the amount with twenty-five years. -/
def militaryAmount : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/articulo-22"
    version := "2017-01-17", language := "es"
    quote := "ARTÍCULO 22. La cuantía de las pensiones por antigüedad de veinticinco (25) años o \
      más de Servicio Militar Activo se determina de acuerdo con la regla siguiente: a) Para los \
      militares que se licencian, por los primeros veinticinco (25) años de servicio, el sesenta \
      por ciento (60 %) de la base de cálculo y por cada año de servicio en exceso de veinticinco \
      (25), el tres por ciento (3 %), sin que el total de la pensión pueda exceder el noventa por \
      ciento (90 %) de dicha base." }

/-- The same, in its wording from 31 July 2025. -/
def militaryAmount2025 : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/articulo-22"
    version := "2025-07-31", language := "es"
    quote := "Artículo 22. La cuantía de las pensiones por antigüedad de veinticinco (25) años o \
      más de Servicio Militar Activo se determina de acuerdo con la regla siguiente: a) Para los \
      militares que se licencian, por los primeros veinticinco (25) años de servicio, el sesenta \
      por ciento (60 %) de la base de cálculo y por cada año de servicio en exceso de veinticinco \
      (25), el tres por ciento (3 %), sin que el total de la pensión pueda exceder el noventa por \
      ciento (90 %) de dicha base, excepto las excepciones establecidas en el Artículo 10, \
      apartado 2, del presente Decreto-Ley." }

/-- Decreto-Ley 344/2016, article 23: the amount with twenty to twenty-four years of service. -/
def militaryShorter : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/articulo-23"
    version := "2017-01-17", language := "es"
    quote := "ARTÍCULO 23. La cuantía de las pensiones por antigüedad de veinte (20) a \
      veinticuatro (24) años de Servicio Militar Activo, se determina de acuerdo con las reglas \
      siguientes: a) Los militares que se licencian por causas ajenas a su voluntad, según lo \
      establecido en el Reglamento sobre la Prestación del Servicio Militar, por los primeros \
      veinte (20) años de servicio, el cuarenta por ciento (40 %) de la base de cálculo, y por \
      cada año de servicio en exceso de veinte (20) y hasta veinticuatro (24) años, el dos por \
      ciento (2 %); b) los militares que se licencian por solicitud propia y por transgresión de \
      las normas de servicio por los primeros veinte (20) años de servicios, el treinta por ciento \
      (30 %) de la base de cálculo, y por cada año de servicio en exceso de veinte (20) y hasta \
      veinticuatro (24) años, el dos por ciento (2 %)." }

/-- Decreto-Ley 344/2016, sixth special provision: the pension by age of civilians instead. -/
def militaryCivil : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/disposicion-especial-sexta"
    version := "2017-01-17", language := "es"
    quote := "Los militares que en la fecha de su licenciamiento del Servicio Militar Activo \
      reúnan los requisitos para que se les otorgue una pensión por edad o invalidez a tenor de la \
      legislación que rige la Seguridad Social de los trabajadores civiles del país, pueden optar \
      por acogerse a sus regulaciones." }

/-- Decreto-Ley 344/2016, twelfth special provision: combatants of the war and the underground. -/
def militaryVeterans : Cite :=
  { source := "CU", provision := "goc-2017-20-ex3/disposicion-especial-decimosegunda"
    version := "2017-01-17", language := "es"
    quote := "DUODÉCIMA: Los combatientes de la Guerra de Liberación y de la Lucha Clandestina, \
      así como sus familiares, pueden optar por los derechos establecidos en el presente o en el \
      Decreto Ley No. 91, de fecha 2 de diciembre de 1985, según les sean más beneficiosos." }

/-- Decreto-Ley 40/2021, article 16: the pensions by seniority of the Ministry of the Interior. -/
def interiorTypes : Cite :=
  { source := "CU", provision := "goc-2021-635-o74/articulo-16"
    version := "2021-08-01", language := "es"
    quote := "Artículo 16. Constituyen requisitos para obtener el derecho a una pensión por \
      antigüedad los siguientes: 1. Haber prestado veinticinco (25) o más años de servicio activo, \
      independientemente de su edad. 2. Haber prestado de veinte (20) a veinticuatro (24) años de \
      servicio activo, y tener cuarenta y cinco (45) o más años de edad, si su licenciamiento se \
      produce por: a) Problemas de salud que limite su capacidad para cumplir las funciones y \
      tareas como combatiente, sin llegar a constituir una invalidez; b) reducción de plantillas \
      como resultado del proceso de perfeccionamiento de la institución o falta de cargos vacantes \
      ajustados a su capacidad y condiciones físicas; c) falta de capacidad e idoneidad para el \
      cumplimiento del servicio; o d) necesidades especiales del servicio. 3. Los combatientes que \
      acrediten tiempo laborado como civil, siempre que acumulen treinta (30) o más años de \
      servicio, de ellos quince (15) o más años en servicio activo. 4. Los combatientes de sesenta \
      (60) o más años de edad que han prestado no menos de veinte (20) años naturales de servicio \
      activo, tienen derecho a una pensión extraordinaria." }

/-- Decreto-Ley 40/2021, article 14: six months count as a year in the total of the service. -/
def interiorFraction : Cite :=
  { source := "CU", provision := "goc-2021-635-o74/articulo-14"
    version := "2021-08-01", language := "es"
    quote := "Artículo 14. El tiempo total del servicio activo o el laborado como civil de los \
      combatientes se computa por años completos; no obstante, en ambos casos, si al hacer el \
      cómputo total de años de servicio se presenta una fracción de seis (6) meses o más, se \
      considera como año completo." }

/-- Decreto-Ley 40/2021, fifth special provision: the pension by age of the general law instead. -/
def interiorCivil : Cite :=
  { source := "CU", provision := "goc-2021-635-o74/disposicion-especial-quinta"
    version := "2021-08-01", language := "es"
    quote := "QUINTA: Los combatientes que en la fecha de su licenciamiento del organismo no \
      reúnan los requisitos para el otorgamiento de las prestaciones establecidas por este \
      Decreto-Ley, pueden acogerse a los beneficios de la Ley de Seguridad Social del país, \
      siempre que acrediten la edad y el tiempo de servicio requerido por dicha Ley para la \
      pensión correspondiente y se otorga por el órgano de Seguridad Social del Ministerio del \
      Interior. Por igual beneficio pueden optar los combatientes del Ministerio del Interior \
      cuando dicha legislación les resulte más favorable que el presente Decreto-Ley." }

/-- Decreto-Ley 27/2020, article 2: the athletes it protects. -/
def athleteWho : Cite :=
  { source := "CU", provision := "goc-2021-218-o26/articulo-2"
    version := "2021-03-10", language := "es"
    quote := "Artículo 2. Son sujetos de la aplicación del presente Decreto-Ley, los atletas de \
      alto rendimiento miembros de las preselecciones nacionales y los de la Serie Nacional de \
      Béisbol, contratados según la categoría deportiva establecida por el Instituto Nacional de \
      Deportes, Educación Física y Recreación, considerados “atletas activos categorizados”, así \
      como los exatletas de alto rendimiento, retirados del deporte activo, que son medallistas en \
      Juegos Olímpicos, Campeonatos Mundiales o Juegos Multidisciplinarios Panamericanos o Campeón \
      en Juegos Multidisciplinarios Centroamericanos y del Caribe, y los participantes en quince \
      (15) o más ediciones de la Serie Nacional de Béisbol identificados a los efectos de esta \
      norma jurídica como “glorias deportivas”." }

/-- Decreto-Ley 27/2020, article 5, items 1 and 2: the pension by seniority of athletes. -/
def athleteYears : Cite :=
  { source := "CU", provision := "goc-2021-218-o26/articulo-5"
    version := "2021-03-10", language := "es"
    quote := "Para obtener la pensión por antigüedad, sin tener en cuenta la edad, el atleta debe \
      acreditar no menos de treinta (30) años de servicios, como atleta de alto rendimiento y \
      trabajador. 2. Del referido período, se requiere acreditar un tiempo mínimo como atleta \
      activo categorizado, según la actividad deportiva y conforme a las escalas siguientes" }

/-- Decreto-Ley 27/2020, first final provision: the general law for the rest. -/
def athleteGeneral : Cite :=
  { source := "CU", provision := "goc-2021-218-o26/disposicion-final-primera"
    version := "2021-03-10", language := "es"
    quote := "PRIMERA: Los derechos de seguridad social, dirigidos a la protección de los atletas \
      activos categorizados, por enfermedad y accidente de origen común o profesional, maternidad, \
      invalidez y vejez y, en caso de muerte, a la familia, se rigen por la Ley No. 105, “De \
      Seguridad Social”, de 27 de diciembre de 2008, y su Reglamento y disposiciones \
      complementarias, en todo lo que no se oponga a lo regulado por el presente Decreto-Ley." }

/-- Decreto-Ley 217/2001, article 18: the ordinary pension of a cooperative member, from 2003. -/
def coop2001Ordinary : Cite :=
  { source := "CU", provision := "go-2001-ex3-decreto-ley-217/articulo-18"
    version := "2001-02-22", language := "es"
    quote := "A partir del año 2003 los hombres deben acreditar como mínimo 60 años de edad y las \
      mujeres 55; c) haber prestado no menos de 25 años de servicios" }

/-- Decreto-Ley 217/2001, article 19: the extraordinary pension, with fifteen years. -/
def coop2001Twenty : Cite :=
  { source := "CU", provision := "go-2001-ex3-decreto-ley-217/articulo-19"
    version := "2001-02-22", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) estar en servicio activo \
      como cooperativista en la fecha que solicita la pensión; b) tener los hombres 65 o más años \
      de edad y las mujeres 60 o más años de edad; c) haber prestado no menos de 15 años de \
      servicios" }

/-- Decreto-Ley 217/2001, first transitional provision: who brought land before August 1988. -/
def coop2001Founder : Cite :=
  { source := "CU", provision := "go-2001-ex3-decreto-ley-217/disposicion-transitoria-primera"
    version := "2001-02-22", language := "es"
    quote := "Los cooperativistas aportadores de tierras que se hayan incorporado a las \
      cooperativas antes del primero de agosto de 1988, tienen derecho a disfrutar de una pensión \
      con cargo al Presupuesto de la Seguridad Social, si tienen 65 o más años de edad los hombres \
      y 60 las mujeres, o cualquier edad si están incapacitados para el trabajo, sin que se les \
      exija acreditar tiempo de servicio alguno." }

/-- Decreto-Ley 217/2001, fourth transitional provision: who joined at a late age without land. -/
def coop2001Elder : Cite :=
  { source := "CU", provision := "go-2001-ex3-decreto-ley-217/disposicion-transitoria-cuarta"
    version := "2001-02-22", language := "es"
    quote := "CUARTA: Los cooperativistas que se hayan incorporado a la cooperativa antes del \
      primero de agosto de 1988 y no hayan aportado tierras, tienen derecho a una pensión de 60 \
      pesos mensuales, en los mismos términos y condiciones señalados para los aportadores en las \
      Disposiciones Transitorias anteriores, siempre que en la fecha de su ingreso en la \
      cooperativa estuvieran aptos para trabajar en ella y tuvieran cumplidos 50 o más años de \
      edad los hombres y 45 años o más las mujeres." }

/-- Decreto-Ley 217/2001, fifth transitional provision: they may choose the better pension. -/
def coop2001Choice : Cite :=
  { source := "CU", provision := "go-2001-ex3-decreto-ley-217/disposicion-transitoria-quinta"
    version := "2001-02-22", language := "es"
    quote := "QUINTA: Los miembros de las Cooperativas de Producción Agropecuaria a que se \
      refieren las disposiciones transitorias anteriores que lleguen a cumplir los requisitos \
      establecidos por el presente Decreto Ley para obtener la pensión por edad, pueden optar por \
      la prestación que les resulte más conveniente." }

/-- Decreto-Ley 247/2007, article 1: the holders of land for tobacco, coffee and cocoa. -/
def land2007Who : Cite :=
  { source := "CU", provision := "go-2007-ex31-decreto-ley-247/articulo-1"
    version := "2007-12-29", language := "es"
    quote := "ARTICULO 1.-Se establece un Régimen Especial de Seguridad Social para los \
      productores agrícolas que obtienen la tierra por medio de contrato de usufructo para el \
      cultivo de tabaco, café y cacao, en lo adelante usufructuarios, que no están amparados en \
      otro Régimen de Seguridad Social." }

/-- Decreto-Ley 247/2007, article 5: from when a holder of land joins. -/
def land2007Join : Cite :=
  { source := "CU", provision := "go-2007-ex31-decreto-ley-247/articulo-5"
    version := "2007-12-29", language := "es"
    quote := "La afiliación al Régimen se formaliza, para los actuales usufructuarios, a partir \
      del primer año de la fecha de vigencia de este Decreto-Ley y para los que se inician con \
      posterioridad, a partir de la fecha en que se les otorgue la condición de usufructuarios de \
      tierras para el cultivo de tabaco, café y cacao." }

/-- Decreto-Ley 247/2007, article 34: the pension by age of a holder of land. -/
def land2007Ordinary : Cite :=
  { source := "CU", provision := "go-2007-ex31-decreto-ley-247/articulo-34"
    version := "2007-12-29", language := "es"
    quote := "Son requisitos para obtener la pensión por edad: a) Tener los hombres sesenta o más \
      años de edad y las mujeres cincuenta y cinco o más años de edad; b) acreditar veinticinco o \
      más años de servicios prestados; c) estar al día en el pago de las contribuciones; y d) \
      haber contribuido, como mínimo, durante los tres años inmediatos anteriores a la solicitud \
      de la pensión." }

/-- Decreto-Ley 247/2007, second special provision: it may be applied to other crops. -/
def land2007Others : Cite :=
  { source := "CU", provision := "go-2007-ex31-decreto-ley-247/disposicion-especial-segunda"
    version := "2007-12-29", language := "es"
    quote := "SEGUNDA: El Ministerio de Trabajo y Seguridad Social y la Central de Trabajadores \
      de Cuba, de manera conjunta, podrán disponer la aplicación del Régimen establecido en el \
      presente Decreto-Ley a usufructuarios de tierras para otros cultivos o actividades \
      agropecuarias." }

/-- Ley 24/1979, article 68: the ordinary pension under the earlier law, in both categories. -/
def earlierOrdinary : Cite :=
  { source := "CU", provision := "go-1979-o27-ley-24/articulo-68"
    version := "1980-01-01", language := "es"
    quote := "Para obtener la pensión ordinaria se requiere: Para los trabajadores de la \
      categoría I: a) tener los hombres 60 o más años de edad y las mujeres 55 o más años de \
      edad; b) haber prestado no menos de 25 años de servicios. Para los trabajadores de la \
      categoría II: a) tener los hombres 55 o más años de edad y las mujeres 50 o más años de \
      edad; b) haber prestado no menos de 25 años de servicios;" }

/-- Ley 24/1979, article 69: the extraordinary pension under the earlier law, with fifteen years. -/
def earlierFifteen : Cite :=
  { source := "CU", provision := "go-1979-o27-ley-24/articulo-69"
    version := "1980-01-01", language := "es"
    quote := "Para obtener la pensión extraordinaria se requiere: a) tener los hombres 65 o \
      más años de edad y las mujeres 60 o más años de edad; b) haber prestado no menos de 15 \
      años de servicios." }

/-- Decreto 259/1998, article 1: the scheme of the creators of plastic and applied arts. -/
def plasticWho : Cite :=
  { source := "CU", provision := "go-1998-o60-decreto-259/articulo-1"
    version := "1998-12-11", language := "es"
    quote := "Se establece un régimen de seguridad social obligatorio a favor de los creadores \
      de obras de artes plásticas y aplicadas, en lo sucesivo creadores artísticos" }

/-- Decreto 259/1998, article 3: from when a creator joins. -/
def plasticJoin : Cite :=
  { source := "CU", provision := "go-1998-o60-decreto-259/articulo-3"
    version := "1998-12-11", language := "es"
    quote := "La afiliación al régimen se formaliza, para los creadores artísticos en \
      ejercicio, a partir de la fecha de vigencia de este Decreto y para los que se inicien con \
      posterioridad, a partir de la fecha de su inscripción en el Registro Nacional del Creador \
      de Artes Plásticas y Aplicadas." }

/-- Decreto 259/1998, article 21: the pension by age, at one age for women and men. -/
def plasticOrdinary : Cite :=
  { source := "CU", provision := "go-1998-o60-decreto-259/articulo-21"
    version := "1998-12-11", language := "es"
    quote := "Son requisitos para obtener la pensión por edad: a) tener cumplidos 65 años de \
      edad; b) acreditar 30 ó más años de servicios prestados; c) estar al día en el pago de las \
      contribuciones; d) haber contribuido, como mínimo, durante los cinco años inmediatos \
      anteriores a la solicitud de pensión." }

/-- Decreto 259/1998, fourth final provision: the general scheme for the rest. -/
def plasticRest : Cite :=
  { source := "CU", provision := "go-1998-o60-decreto-259/disposicion-final-cuarta"
    version := "1999-01-08", language := "es"
    quote := "Será de aplicación a los creadores artísticos, en todo lo que no se oponga a lo \
      regulado en el presente Decreto, lo establecido en el régimen general de seguridad social \
      vigente y sus disposiciones complementarias." }

/-- Decreto-Ley 270/2010, article 4: the creators of the special scheme. -/
def creators2010Who : Cite :=
  { source := "CU", provision := "go-2010-ex8-decreto-ley-270/articulo-4"
    version := "2010-02-04", language := "es"
    quote := "Son sujetos del presente régimen especial de seguridad social, en lo adelante \
      régimen, los creadores que se desempeñan en alguna de las actividades o manifestaciones \
      siguientes: a) creador de artes plásticas y aplicadas; b) creador musical; c) creador \
      literario, que comprende al escritor, dramaturgo y guionista; y d) creador de \
      audiovisuales." }

/-- Decreto-Ley 270/2010, article 22: the pension by age of creators. -/
def creators2010 : Cite :=
  { source := "CU", provision := "go-2010-ex8-decreto-ley-270/articulo-22"
    version := "2010-02-04", language := "es"
    quote := "ARTICULO 22.-Para tener derecho a la pensión por edad se requiere: a) tener las \
      mujeres 60 o más años de edad y los hombres 65 o más años de edad; b) acreditar 30 años de \
      contribución al régimen; y c) estar al día en el pago de las contribuciones a la seguridad \
      social." }

/-- Decreto-Ley 270/2010, first final provision: the general law for the rest. -/
def creators2010Rest : Cite :=
  { source := "CU", provision := "go-2010-ex8-decreto-ley-270/disposicion-final-primera"
    version := "2010-02-04", language := "es"
    quote := "PRIMERA: Se aplica la Ley número 105 de 27 de diciembre de 2008, “De Seguridad \
      Social”, su Reglamento y disposiciones complementarias, en todo lo que no se oponga a lo \
      regulado en el presente Decreto-Ley." }

/-- Decreto-Ley 270/2010, article 71: a pension by years of service for salaried artists. -/
def artists2010 : Cite :=
  { source := "CU", provision := "go-2010-ex8-decreto-ley-270/articulo-71"
    version := "2010-02-04", language := "es"
    quote := "Se concede el derecho a una pensión por tiempo de servicios a los trabajadores \
      sujetos del régimen general de seguridad social, que desempeñan determinadas actividades \
      artísticas para cuya realización se exigen particulares condiciones físicas e intelectuales, \
      las que se relacionan a continuación: a) bailarinas figurantes; b) bailarines; c) mimos; d) \
      acróbatas; e) trapecistas; f) malabaristas; g) equilibristas; h) domadores de fieras; i) \
      payasos; j) narradores comentaristas deportivos; k) animadores; l) locutores; m) vocalistas; \
      n) poetas decimistas improvisadores; o) instrumentistas de viento; p) actores; q) \
      percusionistas." }

/-- Decreto-Ley 270/2010, article 72: the years of service that it asks. -/
def seniority2010 : Cite :=
  { source := "CU", provision := "go-2010-ex8-decreto-ley-270/articulo-72"
    version := "2010-02-04", language := "es"
    quote := "ARTICULO 72.-Para obtener la pensión por tiempo de servicios, en las actividades \
      artísticas a que se refiere el artículo anterior, se requiere que el trabajador, con \
      independencia de la edad, acredite el tiempo de servicios siguiente: a) 15 años las \
      bailarinas figurantes; b) 20 años los bailarines, mimos, acróbatas, trapecistas, \
      malabaristas, equilibristas, domadores de fieras e instrumentistas de viento, pudiendo \
      completar este tiempo con el empleado en la actividad señalada en el inciso a); c) 25 años \
      los payasos, narradores comentaristas deportivos, animadores, locutores, vocalistas, poetas \
      decimistas improvisadores y percusionistas, pudiendo completar este tiempo con el empleado \
      en las actividades señaladas en los incisos a) y b); d) 30 años los actores, pudiendo \
      completar este tiempo con el empleado en las actividades señaladas en los incisos a), b) y \
      c)." }

/-- Women in Category I with a career from 30 or before, by date of birth. -/
def women : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1954, month := 1, day := 22 }
         age := { years := 55 }, basis := [acquired] },
       { bornFrom := some { year := 1954, month := 1, day := 23 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 55, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 56 }, basis := [womenScale] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 12, day := 31 }
         age := { years := 56, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1957, month := 1, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 57 }, basis := [womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 58 }, basis := [womenScale] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 59 }, basis := [womenScale] },
       { bornFrom := some { year := 1960, month := 1, day := 1 }
         age := { years := 60 }, basis := [womenScale, ordinary] }] }

/-- Men in Category I with a career from 35 or before, by date of birth. -/
def men : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1949, month := 1, day := 22 }
         age := { years := 60 }, basis := [acquired] },
       { bornFrom := some { year := 1949, month := 1, day := 23 }
         bornUntil := some { year := 1949, month := 12, day := 31 }
         age := { years := 60, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1950, month := 1, day := 1 }
         bornUntil := some { year := 1950, month := 12, day := 31 }
         age := { years := 61 }, basis := [menScale] },
       { bornFrom := some { year := 1951, month := 1, day := 1 }
         bornUntil := some { year := 1951, month := 12, day := 31 }
         age := { years := 61, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1952, month := 1, day := 1 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 62 }, basis := [menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 63 }, basis := [menScale] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 64 }, basis := [menScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         age := { years := 65 }, basis := [menScale, ordinary] }] }

/-- Women in Category I with a career from 31: the age with the years of the row, or 60. -/
def women31 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1953, month := 1, day := 22 }
         age := { years := 56 }, basis := [acquired] },
       { bornFrom := some { year := 1953, month := 1, day := 23 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 60 }, basis := [extraordinary] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 56, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 57 }, basis := [womenScale] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 12, day := 31 }
         age := { years := 57, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1957, month := 1, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 58 }, basis := [womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 59 }, basis := [womenScale] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         age := { years := 60 }, basis := [womenScale, extraordinary] }] }

/-- Women in Category I with a career from 32: the age with the years of the row, or 60. -/
def women32 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1952, month := 1, day := 22 }
         age := { years := 57 }, basis := [acquired] },
       { bornFrom := some { year := 1952, month := 1, day := 23 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 60 }, basis := [extraordinary] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 57, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 58 }, basis := [womenScale] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 12, day := 31 }
         age := { years := 58, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1957, month := 1, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 59 }, basis := [womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         age := { years := 60 }, basis := [womenScale, extraordinary] }] }

/-- Women in Category I with a career from 33: the age with the years of the row, or 60. -/
def women33 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1951, month := 1, day := 22 }
         age := { years := 58 }, basis := [acquired] },
       { bornFrom := some { year := 1951, month := 1, day := 23 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 60 }, basis := [extraordinary] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 58, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 59 }, basis := [womenScale] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 12, day := 31 }
         age := { years := 59, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1957, month := 1, day := 1 }
         age := { years := 60 }, basis := [womenScale, extraordinary] }] }

/-- Women in Category I with a career from 34: the age with the years of the row, or 60. -/
def women34 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1950, month := 1, day := 22 }
         age := { years := 59 }, basis := [acquired] },
       { bornFrom := some { year := 1950, month := 1, day := 23 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 60 }, basis := [extraordinary] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 59, months := 6 }, basis := [womenScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         age := { years := 60 }, basis := [womenScale, extraordinary] }] }

/-- Men in Category I with a career from 36: the age with the years of the row, or 65. -/
def men36 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1948, month := 1, day := 22 }
         age := { years := 61 }, basis := [acquired] },
       { bornFrom := some { year := 1948, month := 1, day := 23 }
         bornUntil := some { year := 1948, month := 12, day := 31 }
         age := { years := 65 }, basis := [extraordinary] },
       { bornFrom := some { year := 1949, month := 1, day := 1 }
         bornUntil := some { year := 1949, month := 12, day := 31 }
         age := { years := 61, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1950, month := 1, day := 1 }
         bornUntil := some { year := 1950, month := 12, day := 31 }
         age := { years := 62 }, basis := [menScale] },
       { bornFrom := some { year := 1951, month := 1, day := 1 }
         bornUntil := some { year := 1951, month := 12, day := 31 }
         age := { years := 62, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1952, month := 1, day := 1 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 63 }, basis := [menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 64 }, basis := [menScale] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         age := { years := 65 }, basis := [menScale, extraordinary] }] }

/-- Men in Category I with a career from 37: the age with the years of the row, or 65. -/
def men37 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1947, month := 1, day := 22 }
         age := { years := 62 }, basis := [acquired] },
       { bornFrom := some { year := 1947, month := 1, day := 23 }
         bornUntil := some { year := 1948, month := 12, day := 31 }
         age := { years := 65 }, basis := [extraordinary] },
       { bornFrom := some { year := 1949, month := 1, day := 1 }
         bornUntil := some { year := 1949, month := 12, day := 31 }
         age := { years := 62, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1950, month := 1, day := 1 }
         bornUntil := some { year := 1950, month := 12, day := 31 }
         age := { years := 63 }, basis := [menScale] },
       { bornFrom := some { year := 1951, month := 1, day := 1 }
         bornUntil := some { year := 1951, month := 12, day := 31 }
         age := { years := 63, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1952, month := 1, day := 1 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 64 }, basis := [menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         age := { years := 65 }, basis := [menScale, extraordinary] }] }

/-- Men in Category I with a career from 38: the age with the years of the row, or 65. -/
def men38 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1946, month := 1, day := 22 }
         age := { years := 63 }, basis := [acquired] },
       { bornFrom := some { year := 1946, month := 1, day := 23 }
         bornUntil := some { year := 1948, month := 12, day := 31 }
         age := { years := 65 }, basis := [extraordinary] },
       { bornFrom := some { year := 1949, month := 1, day := 1 }
         bornUntil := some { year := 1949, month := 12, day := 31 }
         age := { years := 63, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1950, month := 1, day := 1 }
         bornUntil := some { year := 1950, month := 12, day := 31 }
         age := { years := 64 }, basis := [menScale] },
       { bornFrom := some { year := 1951, month := 1, day := 1 }
         bornUntil := some { year := 1951, month := 12, day := 31 }
         age := { years := 64, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1952, month := 1, day := 1 }
         age := { years := 65 }, basis := [menScale, extraordinary] }] }

/-- Men in Category I with a career from 39: the age with the years of the row, or 65. -/
def men39 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1945, month := 1, day := 22 }
         age := { years := 64 }, basis := [acquired] },
       { bornFrom := some { year := 1945, month := 1, day := 23 }
         bornUntil := some { year := 1948, month := 12, day := 31 }
         age := { years := 65 }, basis := [extraordinary] },
       { bornFrom := some { year := 1949, month := 1, day := 1 }
         bornUntil := some { year := 1949, month := 12, day := 31 }
         age := { years := 64, months := 6 }, basis := [menScale] },
       { bornFrom := some { year := 1950, month := 1, day := 1 }
         age := { years := 65 }, basis := [menScale, extraordinary] }] }

/-- Women in Category II with a career from 25 or before, by year of birth. -/
def womenHeavy : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1959, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 50, months := 6 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1960, month := 1, day := 1 }
         bornUntil := some { year := 1960, month := 12, day := 31 }
         age := { years := 51 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1961, month := 1, day := 1 }
         bornUntil := some { year := 1961, month := 12, day := 31 }
         age := { years := 51, months := 6 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1962, month := 1, day := 1 }
         bornUntil := some { year := 1962, month := 12, day := 31 }
         age := { years := 52 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1963, month := 1, day := 1 }
         bornUntil := some { year := 1963, month := 12, day := 31 }
         age := { years := 53 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1964, month := 1, day := 1 }
         bornUntil := some { year := 1964, month := 12, day := 31 }
         age := { years := 54 }, basis := [womenHeavyScale] },
       { bornFrom := some { year := 1965, month := 1, day := 1 }
         age := { years := 55 }, basis := [womenHeavyScale, heavy] }] }

/-- Men in Category II with a career from 30 or before, by year of birth. -/
def menHeavy : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 55, months := 6 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 56 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 12, day := 31 }
         age := { years := 56, months := 6 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1957, month := 1, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 57 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 58 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 59 }, basis := [menHeavyScale] },
       { bornFrom := some { year := 1960, month := 1, day := 1 }
         age := { years := 60 }, basis := [menHeavyScale, heavy] }] }

/-- Women in a cooperative with a career from 30 or before, by date of birth. -/
def coopWomen : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1957, month := 10, day := 1 }
         age := { years := 55 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1957, month := 10, day := 2 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 57 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 58 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 59 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1960, month := 1, day := 1 }
         age := { years := 60 }, basis := [coopRise, womenScale, coopOrdinary] }] }

/-- Men in a cooperative with a career from 35 or before, by date of birth. -/
def coopMen : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1952, month := 10, day := 1 }
         age := { years := 60 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1952, month := 10, day := 2 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 62 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 63 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         bornUntil := some { year := 1954, month := 12, day := 31 }
         age := { years := 64 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1955, month := 1, day := 1 }
         age := { years := 65 }, basis := [coopRise, menScale, coopOrdinary] }] }

/-- Women in a cooperative with a career from 31, by date of birth. -/
def coopWomen31 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1956, month := 10, day := 1 }
         age := { years := 56 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1956, month := 10, day := 2 }
         bornUntil := some { year := 1957, month := 9, day := 30 }
         age := { years := 60 }, basis := [coopTwenty] },
       { bornFrom := some { year := 1957, month := 10, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 58 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 59 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         age := { years := 60 }, basis := [coopRise, womenScale, coopTwenty] }] }

/-- Women in a cooperative with a career from 32, by date of birth. -/
def coopWomen32 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1955, month := 10, day := 1 }
         age := { years := 57 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1955, month := 10, day := 2 }
         bornUntil := some { year := 1957, month := 9, day := 30 }
         age := { years := 60 }, basis := [coopTwenty] },
       { bornFrom := some { year := 1957, month := 10, day := 1 }
         bornUntil := some { year := 1957, month := 12, day := 31 }
         age := { years := 59 }, basis := [coopRise, womenScale] },
       { bornFrom := some { year := 1958, month := 1, day := 1 }
         age := { years := 60 }, basis := [coopRise, womenScale, coopTwenty] }] }

/-- Women in a cooperative with a career from 33, by date of birth. -/
def coopWomen33 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1954, month := 10, day := 1 }
         age := { years := 58 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1954, month := 10, day := 2 }
         age := { years := 60 }, basis := [coopTwenty] }] }

/-- Women in a cooperative with a career from 34, by date of birth. -/
def coopWomen34 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1953, month := 10, day := 1 }
         age := { years := 59 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1953, month := 10, day := 2 }
         age := { years := 60 }, basis := [coopTwenty] }] }

/-- Men in a cooperative with a career from 36, by date of birth. -/
def coopMen36 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1951, month := 10, day := 1 }
         age := { years := 61 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1951, month := 10, day := 2 }
         bornUntil := some { year := 1952, month := 9, day := 30 }
         age := { years := 65 }, basis := [coopTwenty] },
       { bornFrom := some { year := 1952, month := 10, day := 1 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 63 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         bornUntil := some { year := 1953, month := 12, day := 31 }
         age := { years := 64 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1954, month := 1, day := 1 }
         age := { years := 65 }, basis := [coopRise, menScale, coopTwenty] }] }

/-- Men in a cooperative with a career from 37, by date of birth. -/
def coopMen37 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1950, month := 10, day := 1 }
         age := { years := 62 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1950, month := 10, day := 2 }
         bornUntil := some { year := 1952, month := 9, day := 30 }
         age := { years := 65 }, basis := [coopTwenty] },
       { bornFrom := some { year := 1952, month := 10, day := 1 }
         bornUntil := some { year := 1952, month := 12, day := 31 }
         age := { years := 64 }, basis := [coopRise, menScale] },
       { bornFrom := some { year := 1953, month := 1, day := 1 }
         age := { years := 65 }, basis := [coopRise, menScale, coopTwenty] }] }

/-- Men in a cooperative with a career from 38, by date of birth. -/
def coopMen38 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1949, month := 10, day := 1 }
         age := { years := 63 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1949, month := 10, day := 2 }
         age := { years := 65 }, basis := [coopTwenty] }] }

/-- Men in a cooperative with a career from 39, by date of birth. -/
def coopMen39 : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1948, month := 10, day := 1 }
         age := { years := 64 }, basis := [coopAcquired] },
       { bornFrom := some { year := 1948, month := 10, day := 2 }
         age := { years := 65 }, basis := [coopTwenty] }] }

/-- An age outside those the cell writes. -/
def unwritten : Blocker :=
  .human extraordinary "haber prestado no menos de 20 años de servicios"
    "The text gives the answer: the age at which the career starts plus the years of service \
    asked. The cell writes the ages from 25 to 75, and this one is outside them: the career starts \
    after 55, or that of an artist, a soldier or a combatant started in childhood. A cell writes \
    an age only as a literal. Core has no kind for an answer the text gives and a cell cannot \
    write, so `human` stands in for it."

/-- The years of the extraordinary pension for those the scale does not name. -/
def earlierYears : Blocker :=
  .human gradualYears "se incrementa gradualmente el requisito mínimo de 15 años de servicios"
    "Article 29 of Decreto 283/2009 starts the rise with the women born in 1949 and the men born \
    in 1944, who need fifteen years of service, and names nobody born earlier. Either they still \
    need the fifteen years of article 69 of Ley 24/1979, as the rise starts from there, or the \
    twenty of article 23 of Ley 105/2008, which has no exception for them. The two give \
    different ages for every career left open here."

/-- Whether fifteen years still serve in a cooperative after Decreto-Ley 217/2001. -/
def earlierCoopYears : Blocker :=
  .human coopYears "se incrementa gradualmente el requisito mínimo de 15 años de servicios"
    "Decreto-Ley 217/2001, until 30 September 2012, asked fifteen years of service at 60 of a \
    woman and at 65 of a man. The years rise as Decreto 283/2009 says, and its article 29 names no \
    woman born before 1949 and no man born before 1944. Either they still need fifteen years, as \
    the rise starts from there, or the twenty of article 7 of Decreto-Ley 297/2012, which has no \
    exception for them."

/-- Whether the gradual rise reached heavy work before the regulation. -/
def heavyRise : Blocker :=
  .human gradual "arriben a la edad de jubilación de 55 años las mujeres y 60 años los hombres"
    "The first transitional provision speaks of who reaches 55, a woman, or 60, a man, and does \
    not name Category II, whose ages under article 68 of Ley 24/1979 were 50 and 55, with \
    twenty-five years of service. Either the ages of article 22, item 2, 55 and 60, held at once \
    for heavy work, or the rise was gradual there too, from 50 and 55, until the regulation set \
    it. Who had 50 or 55 years and the twenty-five of service on 22 January 2009 may have kept \
    that right. The answer is given where all of these agree: for a career so late that the \
    extraordinary pension comes first, from 35 for a woman and 40 for a man, and for who met the \
    third transitional provision and completed the twenty-five years at 55 or later, a woman, or \
    60 or later, a man."

/-- The age of heavy work for those the scale does not name. -/
def earlierHeavy : Blocker :=
  .human acquired "requisitos anteriores de edad, de 55 años las mujeres y 60 años los hombres"
    "Article 26 of Decreto 283/2009 starts the scale of Category II with the women born in 1959 \
    and the men born in 1954. For who was born earlier, article 68 of Ley 24/1979 asked 50 or 55 \
    years and twenty-five of service, and the third transitional provision of Ley 105/2008 names \
    55 and 60 alone. Either the earlier ages of Category II still serve them, as the scale \
    starts from there, or they have those of that provision, or those of article 22, item 2, \
    with thirty years of service, or the scale of Category I, whose years of birth reach some of \
    them. The answer is given where all of these agree."

/-- A file open on 22 January 2009 of who did not yet have the requirements. -/
def openLater : Blocker :=
  .human pending "son resueltos conforme a la legislación por la que fueron promovidos"
    "On 22 January 2009 the person did not yet have the age and the years of service of articles \
    68 and 69 of Ley 24/1979. Either the file, while it is open, gives the pension at the ages \
    of that law, once the person reaches them, or a file begun without the requirements gives no \
    right, and the ages are those of Ley 105/2008 for the other workers. The answer is given \
    where both agree."

/-- The regulation of the earlier law, on such a file. -/
def openRules : Blocker :=
  .gap "the Decreto No. 59 of 25 December 1979, the regulation of Ley 24/1979, which the second \
    final provision of Decreto 283/2009 repealed on 24 April 2009, and which the text mirror does \
    not hold: whether a pension file begun without the age or the years of service goes on until \
    the person has them, on every day from 22 January 2009, since the eleventh transitional \
    provision of Ley 105/2008 keeps the files then open under the law they were begun under"

/-- The insurance of professionals. -/
def insurance : Blocker :=
  .gap "the articles 2 and 5 of the Ley No. 1165 of 23 September 1964, and the third and fourth \
    additional provisions that its article 2 added to the Ley No. 1100 of 27 March 1963, which \
    the fourth special provision of Ley 105/2008 keeps in force, and which the text mirror does \
    not hold: the age of the old-age pension of the professionals and others they insure, on \
    every day from 22 January 2009"

/-- The legislation of any other special scheme. -/
def ownSchemes : Blocker :=
  .gap "the specific legislation of any special scheme of social security besides those that \
    have a branch here, which article 5, item g), of Ley 105/2008, and from 25 November 2026 \
    article 3.3, item k), leave room for, which the text mirror does not hold: the age of the \
    pension in it, on every day from 22 January 2009"

/-- The military before Decreto-Ley 344/2016. -/
def militaryBefore : Blocker :=
  .gap "the Decreto-Ley 101 of 24 February 1988, on the social security of the Fuerzas Armadas \
    Revolucionarias, as the Decreto-Ley 222 of 14 August 2001 changed it, which the fourth final \
    provision of Decreto-Ley 344/2016 repealed, and which the text mirror does not hold: the years \
    and the ages of the pension of the military until 16 January 2017"

/-- The Ministry of the Interior before Decreto-Ley 40/2021. -/
def interiorBefore : Blocker :=
  .gap "the Decreto-Ley 102 of 24 February 1988, on the social security of the Ministry of the \
    Interior, which the fourth final provision of Decreto-Ley 40/2021 repealed, and which the text \
    mirror does not hold: the years and the ages of the pension of its combatants until 31 July \
    2021"

/-- The athletes before Decreto-Ley 27/2020. -/
def athletesBefore : Blocker :=
  .gap "the norms on the social security of athletes before Decreto-Ley 27/2020, if there were \
    any, which the text mirror does not hold: the years and the ages of the pension until 9 March \
    2021"

/-- The combatants of the war of liberation and of the underground. -/
def veteranLaw : Blocker :=
  .gap "the Decreto-Ley 91 of 2 December 1985, on the social security of the combatants of the \
    Guerra de Liberación and of the Lucha Clandestina, whose rights the Decretos-Leyes 344/2016 \
    and 40/2021 let them choose, and which the text mirror does not hold: whether it gives them \
    a pension by age earlier than the other schemes, on every day from 22 January 2009"

/-- Whether six months count as a year among the twenty natural years. -/
def naturalYears : Blocker :=
  .human interiorTypes "no menos de veinte (20) años naturales de servicio activo"
    "Article 14 of Decreto-Ley 40/2021 counts a last part of six months or more as a whole year \
    in the total of the service. Article 16, item 4, asks twenty natural years at 60. Either the \
    rule of article 14 reaches them, and nineteen years and six months are enough, or natural \
    years are those of the calendar, and all twenty are needed. The answer is given where both \
    readings agree."

/-- The active service of a man with civilian years at 60. -/
def interiorActive : Blocker :=
  .fact "how many natural years of active service in the Ministry of the Interior the person has \
    from the age of 60: with twenty, article 16, item 4, of Decreto-Ley 40/2021 gives the pension \
    then, and with fewer it waits for thirty years in all, or for the pension by age of the \
    general law"

/-- The creators in social communication before Decreto-Ley 57/2021. -/
def creatorBefore : Blocker :=
  .gap "the norms on the social security of creators in social communication before Decreto-Ley \
    57/2021, if there were any, which the text mirror does not hold: the ages of the pension until \
    9 December 2021"

/-- The representatives of foreign commercial offices before Decreto-Ley 73/2023. -/
def officeBefore : Blocker :=
  .gap "the norms on the social security of Cubans who represent foreign commercial offices in \
    Cuba, outside the general scheme, before Decreto-Ley 73/2023, if there were any, which the \
    text mirror does not hold: the ages of the pension until 16 August 2023"

/-- Those who contract individually to work abroad, before Decreto-Ley 85/2024. -/
def abroadBefore : Blocker :=
  .gap "the norms on the social security of those who contract individually to work abroad, \
    outside the general scheme, before Decreto-Ley 85/2024, if there were any, which the text \
    mirror does not hold: the ages of the pension until 15 December 2025"

/-- The least time in the scheme for who reaches the age in its first three years. -/
def officeLeast : Blocker :=
  .human officeTwenty "como mínimo, en los tres años anteriores a la fecha"
    "Article 29 of Decreto-Ley 73/2023 asks three years of contribution to this scheme before \
    the requirements are met, and article 28 five. The scheme starts on 17 August 2023, so who has \
    the age and the twenty years before 17 August 2026 cannot have the three. The sole \
    transitional provision gives who reaches the age in the first five years, with the years of \
    service, a right to the rules of the Ley de Seguridad Social for the calculation, and does not \
    say whether the least time falls away. Either the pension starts at 60 and 65, or it waits for \
    the three years."

/-- The self-employed before Decreto-Ley 278/2010. -/
def selfBefore : Blocker :=
  .gap "the articles 2 and 5 of the Ley No. 1165 of 23 September 1964, which the ninth final \
    provision of Ley 24/1979 kept in force for professionals and the self-employed, and any \
    other specific legislation that article 5, item f), of Ley 105/2008 names for the \
    self-employed before Decreto-Ley 278/2010, which the text mirror does not hold: the ages of \
    the pension until 30 September 2010"

/-- The members of non-agricultural cooperatives before Decreto-Ley 306/2012. -/
def partnerBefore : Blocker :=
  .gap "the norms on the social security of the members of non-agricultural cooperatives before \
    Decreto-Ley 306/2012, if there were any, which the text mirror does not hold: the ages of the \
    pension until 10 December 2012"

/-- The partners of private companies before Decreto-Ley 48/2021. -/
def companyBefore : Blocker :=
  .gap "the norms on the social security of the partners of private companies before Decreto-Ley \
    48/2021, if there were any, which the text mirror does not hold: the ages of the pension until \
    17 September 2021"

/-- The partners of larger private companies before 25 November 2026. -/
def largeBefore : Blocker :=
  .gap "the norms on the social security of the partners of private companies with more than one \
    hundred workers before the wording that article 1 of Decreto-Ley 92/2024 has from 25 November \
    2026, if there were any, which the text mirror does not hold: the ages of the pension until 24 \
    November 2026"

/-- The holders of local development projects before Decreto-Ley 65/2022. -/
def projectBefore : Blocker :=
  .gap "the norms on the social security of the holders of local development projects before \
    Decreto-Ley 65/2022, if there were any, which the text mirror does not hold: the ages of the \
    pension until 10 November 2022"

/-- The seafarers before Decreto-Ley 382/2019. -/
def seaBefore : Blocker :=
  .gap "the norms on the social security of the seafarers whom the company Selecmar contracts to \
    foreign shipowners, before Decreto-Ley 382/2019, if there were any, which the text mirror does \
    not hold: the ages of the pension until 8 July 2020"

/-- The members of the basic units of production before Decreto-Ley 351/2017. -/
def unitBefore : Blocker :=
  .gap "the Resolución No. 10 of 28 September 1998 of the Minister of Labour and Social Security, \
    which adapted the general scheme to the members of the Unidades Básicas de Producción \
    Cooperativa, which the third final provision of Decreto-Ley 351/2017 repealed, and which the \
    text mirror does not hold: whether it changed the ages of the pension, until 5 February 2018"

/-- The other farming producers before Decreto-Ley 80/2023. -/
def producerBefore : Blocker :=
  .gap "the norms on the social security of owners of land, producers without land, managers of \
    farm labour and members of credit and services cooperatives in collective tasks, before \
    Decreto-Ley 80/2023, if there were any, which the text mirror does not hold: the ages of the \
    pension until 2 December 2024"

/-- The earlier rules under which an open file goes on. -/
def fileScheme : Blocker :=
  .fact "the rules under which the pension file that was open on 3 December 2024 was begun: those \
    of Decreto-Ley 297/2012, for a member who brought land to the cooperative before 1 August 1988 \
    or for another, of Decreto-Ley 298/2012, or of the Decretos-Leyes 351/2017 and 5/2020. The \
    ages under each are the answer of this cell on 2 December 2024 for the founder, the member of \
    a cooperative, the holder of land and the member of a basic unit of production. The answer is \
    given where all of them agree"

/-- A file open on 3 December 2024 of who did not yet have the requirements. -/
def farmLater : Blocker :=
  .human farmFiles "se rigen por las disposiciones normativas por las que se iniciaron"
    "On 3 December 2024 the person did not yet have the age and the years of service of all the \
    rules under which the file can have been begun. Either the file, while it is open, gives the \
    pension at the ages of its own rules, once the person reaches them, or a file begun without \
    the requirements gives no right, and the ages are those of Decreto-Ley 80/2023."

/-- Which contributions count at nine months a year in the farming sector. -/
def farmCount : Blocker :=
  .human farmMonths "por cada nueve meses de contribución un año de servicios"
    "Article 14 of Decreto-Ley 80/2023 does not say whether it reaches contributions paid before \
    the decree-law, in force from 3 December 2024. Either every nine months of the career count as \
    a year, and twenty years of service take fifteen, or only those paid from that day do, and \
    they take longer, up to twenty. The answer is given where both readings agree."

/-- The holders of land for other crops before Decreto-Ley 298/2012. -/
def landOthers : Blocker :=
  .gap "any act by which the Ministry of Labour and Social Security and the Central de \
    Trabajadores de Cuba applied Decreto-Ley 247/2007 to the holders of land for other crops or \
    activities, as its second special provision allows, or another norm on their social security, \
    which the text mirror does not hold: the ages of the pension until 30 September 2012"

/-- When the three years of contribution to the scheme of 2007 are complete. -/
def landYears : Blocker :=
  .fact "the day from which the person contributed to the scheme of Decreto-Ley 247/2007, in force \
    from 29 December 2007. Article 34 asks for contributions in the three years just before the \
    application, so nobody has them before 29 December 2010, and this person has the age and the \
    twenty-five years of service before that day. The pension waits for the three years"

/-- From when who already held land in 2007 joined the scheme. -/
def landFirstYear : Blocker :=
  .human land2007Join "a partir del primer año de la fecha de vigencia de este Decreto-Ley"
    "The person has the age and the twenty-five years of service from 29 December 2010 to 28 \
    December 2011, and article 34 asks for contributions in the three years just before the \
    application. For who already held land, article 5 has the affiliation made from the first year \
    of the decree-law. Either that year starts on 29 December 2007, and the three years can be \
    complete at that age, or the affiliation comes once the year has passed, and they cannot be \
    before 29 December 2011, so the pension waits. For who took up the land later, they run from \
    that day."

/-- The norms on artists before Decreto-Ley 270/2010, but for the creators of plastic arts. -/
def artistsBefore : Blocker :=
  .gap "the Decreto No. 132 of 28 March 1986, which the ninth final provision of Decreto-Ley \
    270/2010 repealed, and, so far as each was in force, the resolutions No. 2 of 6 January 1994 \
    and No. 2 of 2 February 2005 of the Minister of Labour and Social Security and the joint \
    resolutions No. 1 of 19 March 1998 and No. 1 of 8 June 2001, which the ninth final provision \
    of Decreto-Ley 312/2013 repealed, none of which the text mirror holds: the ages of the \
    pension of creators of music, literature and audiovisual works and of artists, and any \
    pension by years of service, until 3 February 2010, and in a file open on 22 January 2009"

/-- Whether the extraordinary pension of the general scheme reached the creators of plastic arts. -/
def plasticExtra : Blocker :=
  .human plasticRest "en todo lo que no se oponga a lo regulado en el presente Decreto"
    "Article 21 of Decreto 259/1998 gives one pension by age, at 65 for women and men, with \
    thirty years of service, and the general scheme applies in what is not opposed. Either the \
    extraordinary pension of article 23 of Ley 105/2008, with twenty years of service at 60 for \
    a woman and 65 for a man, is open to these creators, or article 21 is the only way. The \
    answer is given where both readings agree: 65 for a man with thirty years of service by \
    then."

/-- When the five years of contribution to the scheme of 1998 are complete. -/
def plasticYears : Blocker :=
  .fact "the day from which the person contributed to the scheme of Decreto 259/1998, in force \
    from 11 December 1998. Article 21 asks for contributions in the five years just before the \
    application, and this person turned 65 before 11 December 2003. The sole transitional \
    provision let who was in the register of creators pay for the time since that entry, so the \
    day can be earlier than the decree"

/-- The artists who are neither salaried nor creators, before Decreto-Ley 312/2013. -/
def performersBefore : Blocker :=
  .gap "the resolutions No. 2 of 6 January 1994 and No. 2 of 2 February 2005 of the Minister of \
    Labour and Social Security and the joint resolutions No. 1 of 19 March 1998 and No. 1 of 8 \
    June 2001, so far as each was in force, which the ninth final provision of Decreto-Ley \
    312/2013 repealed, or another norm on the social security of artists and support staff who are \
    neither salaried workers nor creators, which the text mirror does not hold: the ages of the \
    pension until 6 October 2013"

/-- Whether the extraordinary pension of the general law reaches creators. -/
def creatorsLate : Blocker :=
  .human creators2010Rest "en todo lo que no se oponga a lo regulado en el presente Decreto-Ley"
    "Decreto-Ley 270/2010 gives creators one pension by age, with thirty years of contribution, \
    and applies Ley 105/2008 in what is not opposed. Either the extraordinary pension of article \
    23 of that law, with twenty years of service at 60 and 65, is open to them, or the thirty \
    years of article 22 are the only way, and the pension waits for them."

/-- The same under Decreto-Ley 270/2010. -/
def figurantMan2010 : Blocker :=
  .human seniority2010 "15 años las bailarinas figurantes"
    "Article 71 a) and article 72 a) of Decreto-Ley 270/2010 name the figurantes in the feminine \
    alone. Either a man who does that work is a dancer of item b), with twenty years of service, \
    or he has no pension by years of service and waits for the pension by age."

/-- Whether a man is among those who need fifteen years. -/
def figurantMan : Blocker :=
  .human seniority "Quince (15) años las bailarinas figurantes"
    "Article 77 a) and article 78 a) of Decreto-Ley 312/2013 name the figurantes in the feminine \
    alone. Either a man who does that work is a dancer of item b), with twenty years of service, \
    or he has no pension by seniority and waits for the pension by age."

/-- Whether the general scheme reaches a foreigner in a mission or sent abroad. -/
def foreigners : Blocker :=
  .human missions "los trabajadores cubanos"
    "Article 12 protects Cuban workers in missions, international bodies and foreign companies, \
    and abroad, and names no others there. Either its list leaves out who does that work and is \
    not Cuban, who then has no pension age in the general scheme, or article 19, which gives the \
    pension to every worker, reaches that person too, at the ages of articles 22 and 23."

/-- Whether the general scheme reached a foreigner who is not a permanent resident. -/
def residence : Blocker :=
  .human worker2014 "persona natural cubana o extranjera residente permanente"
    "Article 9 a) of Ley 116/2013 gives the rights of social security to a worker who is Cuban \
    or a permanent resident, and article 7 protects workers in old age. Either a foreigner or a \
    person without citizenship who is not a permanent resident is left out, with or without a work \
    permit, with no pension age, or Ley 105/2008 decides alone, whose articles 12 a) and 19 \
    protect salaried workers and every worker with no word on residence, at the ages of articles \
    22 and 23."

/-- The age that Ley 24/1979 gives, as reached by who had it on 22 January 2009. -/
def reachEarlier : Nat → Outcome Age :=
  fun n =>
    if n == 50 then .determined { years := 50 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 51 then .determined { years := 51 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 52 then .determined { years := 52 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 53 then .determined { years := 53 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 54 then .determined { years := 54 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 55 then .determined { years := 55 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 56 then .determined { years := 56 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 57 then .determined { years := 57 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 58 then .determined { years := 58 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 59 then .determined { years := 59 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 60 then .determined { years := 60 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 61 then .determined { years := 61 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 62 then .determined { years := 62 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 63 then .determined { years := 63 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 64 then .determined { years := 64 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 65 then .determined { years := 65 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 66 then .determined { years := 66 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 67 then .determined { years := 67 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 68 then .determined { years := 68 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 69 then .determined { years := 69 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 70 then .determined { years := 70 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 71 then .determined { years := 71 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 72 then .determined { years := 72 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 73 then .determined { years := 73 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 74 then .determined { years := 74 } [pending, earlierOrdinary, earlierFifteen]
    else if n == 75 then .determined { years := 75 } [pending, earlierOrdinary, earlierFifteen]
    else .undetermined [unwritten]

/-- The age at which a woman has the requirements of article 68 or 69 of Ley 24/1979. -/
def womenEarlier : Local → Nat :=
  fun l =>
    if l.work == .heavy && l.careerStart < 26 then 50
    else if l.work != .heavy && l.careerStart < 31 then 55
    else if l.careerStart < 35 then l.careerStart + 25
    else if l.careerStart < 46 then 60
    else l.careerStart + 15

/-- The age at which a man has the requirements of article 68 or 69 of Ley 24/1979. -/
def menEarlier : Local → Nat :=
  fun l =>
    if l.work == .heavy && l.careerStart < 31 then 55
    else if l.work != .heavy && l.careerStart < 36 then 60
    else if l.careerStart < 40 then l.careerStart + 25
    else if l.careerStart < 51 then 65
    else l.careerStart + 15

/-- The woman's age with a file open on 22 January 2009. -/
def womenOpen : Local → Outcome Age :=
  fun l =>
    if 34 < l.careerStart && l.careerStart < 41 then
      .determined { years := 60 } [pending, earlierFifteen, extraordinary]
    else if l.born.year + womenEarlier l < 2009 ||
        l.born.year + womenEarlier l == 2009 && l.born.month == 1 && l.born.day < 23 then
      reachEarlier (womenEarlier l)
    else .undetermined [openLater, openRules]

/-- The man's age with a file open on 22 January 2009. -/
def menOpen : Local → Outcome Age :=
  fun l =>
    if 39 < l.careerStart && l.careerStart < 46 then
      .determined { years := 65 } [pending, earlierFifteen, extraordinary]
    else if l.born.year + menEarlier l < 2009 ||
        l.born.year + menEarlier l == 2009 && l.born.month == 1 && l.born.day < 23 then
      reachEarlier (menEarlier l)
    else .undetermined [openLater, openRules]

/-- The woman's age as a creator of plastic or applied arts under Decreto 259/1998. -/
def womenPlastic : Local → Outcome Age :=
  fun l =>
    if l.born.le { year := 1938, month := 12, day := 10 } then
      .undetermined [plasticExtra, plasticYears]
    else .undetermined [plasticExtra]

/-- The man's age as a creator of plastic or applied arts under Decreto 259/1998. -/
def menPlastic : Local → Outcome Age :=
  fun l =>
    if l.born.le { year := 1938, month := 12, day := 10 } then
      .undetermined [plasticExtra, plasticYears]
    else if l.careerStart < 36 then
      .determined { years := 65 } [plasticWho, plasticOrdinary]
    else .undetermined [plasticExtra]

/-- The age at which the years of the extraordinary pension are reached, after 60 or 65. -/
def reachTwenty : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [extraordinary]
    else if n == 62 then .determined { years := 62 } [extraordinary]
    else if n == 63 then .determined { years := 63 } [extraordinary]
    else if n == 64 then .determined { years := 64 } [extraordinary]
    else if n == 65 then .determined { years := 65 } [extraordinary]
    else if n == 66 then .determined { years := 66 } [extraordinary]
    else if n == 67 then .determined { years := 67 } [extraordinary]
    else if n == 68 then .determined { years := 68 } [extraordinary]
    else if n == 69 then .determined { years := 69 } [extraordinary]
    else if n == 70 then .determined { years := 70 } [extraordinary]
    else if n == 71 then .determined { years := 71 } [extraordinary]
    else if n == 72 then .determined { years := 72 } [extraordinary]
    else if n == 73 then .determined { years := 73 } [extraordinary]
    else if n == 74 then .determined { years := 74 } [extraordinary]
    else if n == 75 then .determined { years := 75 } [extraordinary]
    else .undetermined [unwritten]

/-- The same for a member of a cooperative. -/
def reachCoop : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [coopTwenty]
    else if n == 62 then .determined { years := 62 } [coopTwenty]
    else if n == 63 then .determined { years := 63 } [coopTwenty]
    else if n == 64 then .determined { years := 64 } [coopTwenty]
    else if n == 65 then .determined { years := 65 } [coopTwenty]
    else if n == 66 then .determined { years := 66 } [coopTwenty]
    else if n == 67 then .determined { years := 67 } [coopTwenty]
    else if n == 68 then .determined { years := 68 } [coopTwenty]
    else if n == 69 then .determined { years := 69 } [coopTwenty]
    else if n == 70 then .determined { years := 70 } [coopTwenty]
    else if n == 71 then .determined { years := 71 } [coopTwenty]
    else if n == 72 then .determined { years := 72 } [coopTwenty]
    else if n == 73 then .determined { years := 73 } [coopTwenty]
    else if n == 74 then .determined { years := 74 } [coopTwenty]
    else if n == 75 then .determined { years := 75 } [coopTwenty]
    else .undetermined [unwritten]

/-- The age at which a member of a cooperative has twenty-five years of service. -/
def reachCoop2001 : Nat → Outcome Age :=
  fun n =>
    if n == 56 then .determined { years := 56 } [coop2001Ordinary]
    else if n == 57 then .determined { years := 57 } [coop2001Ordinary]
    else if n == 58 then .determined { years := 58 } [coop2001Ordinary]
    else if n == 59 then .determined { years := 59 } [coop2001Ordinary]
    else if n == 60 then .determined { years := 60 } [coop2001Ordinary]
    else if n == 61 then .determined { years := 61 } [coop2001Ordinary]
    else if n == 62 then .determined { years := 62 } [coop2001Ordinary]
    else if n == 63 then .determined { years := 63 } [coop2001Ordinary]
    else if n == 64 then .determined { years := 64 } [coop2001Ordinary]
    else .undetermined [unwritten]

/-- The age at which a member of a cooperative has fifteen years of service. -/
def reachFifteen : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [coop2001Twenty]
    else if n == 62 then .determined { years := 62 } [coop2001Twenty]
    else if n == 63 then .determined { years := 63 } [coop2001Twenty]
    else if n == 64 then .determined { years := 64 } [coop2001Twenty]
    else if n == 65 then .determined { years := 65 } [coop2001Twenty]
    else if n == 66 then .determined { years := 66 } [coop2001Twenty]
    else if n == 67 then .determined { years := 67 } [coop2001Twenty]
    else if n == 68 then .determined { years := 68 } [coop2001Twenty]
    else if n == 69 then .determined { years := 69 } [coop2001Twenty]
    else if n == 70 then .determined { years := 70 } [coop2001Twenty]
    else if n == 71 then .determined { years := 71 } [coop2001Twenty]
    else if n == 72 then .determined { years := 72 } [coop2001Twenty]
    else if n == 73 then .determined { years := 73 } [coop2001Twenty]
    else if n == 74 then .determined { years := 74 } [coop2001Twenty]
    else if n == 75 then .determined { years := 75 } [coop2001Twenty]
    else .undetermined [unwritten]

/-- The age at which a holder of land for tobacco, coffee or cocoa has twenty-five years. -/
def reachLand2007 : Nat → Outcome Age :=
  fun n =>
    if n == 56 then .determined { years := 56 } [land2007Who, land2007Ordinary]
    else if n == 57 then .determined { years := 57 } [land2007Who, land2007Ordinary]
    else if n == 58 then .determined { years := 58 } [land2007Who, land2007Ordinary]
    else if n == 59 then .determined { years := 59 } [land2007Who, land2007Ordinary]
    else if n == 60 then .determined { years := 60 } [land2007Who, land2007Ordinary]
    else if n == 61 then .determined { years := 61 } [land2007Who, land2007Ordinary]
    else if n == 62 then .determined { years := 62 } [land2007Who, land2007Ordinary]
    else if n == 63 then .determined { years := 63 } [land2007Who, land2007Ordinary]
    else if n == 64 then .determined { years := 64 } [land2007Who, land2007Ordinary]
    else if n == 65 then .determined { years := 65 } [land2007Who, land2007Ordinary]
    else if n == 66 then .determined { years := 66 } [land2007Who, land2007Ordinary]
    else if n == 67 then .determined { years := 67 } [land2007Who, land2007Ordinary]
    else if n == 68 then .determined { years := 68 } [land2007Who, land2007Ordinary]
    else if n == 69 then .determined { years := 69 } [land2007Who, land2007Ordinary]
    else if n == 70 then .determined { years := 70 } [land2007Who, land2007Ordinary]
    else if n == 71 then .determined { years := 71 } [land2007Who, land2007Ordinary]
    else if n == 72 then .determined { years := 72 } [land2007Who, land2007Ordinary]
    else if n == 73 then .determined { years := 73 } [land2007Who, land2007Ordinary]
    else if n == 74 then .determined { years := 74 } [land2007Who, land2007Ordinary]
    else if n == 75 then .determined { years := 75 } [land2007Who, land2007Ordinary]
    else .undetermined [unwritten]

/-- The same for a holder of land in usufruct, after 62 or 67. -/
def reachLand : Nat → Outcome Age :=
  fun n =>
    if n == 63 then .determined { years := 63 } [landTwenty]
    else if n == 64 then .determined { years := 64 } [landTwenty]
    else if n == 65 then .determined { years := 65 } [landTwenty]
    else if n == 66 then .determined { years := 66 } [landTwenty]
    else if n == 67 then .determined { years := 67 } [landTwenty]
    else if n == 68 then .determined { years := 68 } [landTwenty]
    else if n == 69 then .determined { years := 69 } [landTwenty]
    else if n == 70 then .determined { years := 70 } [landTwenty]
    else if n == 71 then .determined { years := 71 } [landTwenty]
    else if n == 72 then .determined { years := 72 } [landTwenty]
    else if n == 73 then .determined { years := 73 } [landTwenty]
    else if n == 74 then .determined { years := 74 } [landTwenty]
    else if n == 75 then .determined { years := 75 } [landTwenty]
    else .undetermined [unwritten]

/-- The same for a creator or an artist of the special scheme. -/
def reachArtist : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [artistTwenty]
    else if n == 62 then .determined { years := 62 } [artistTwenty]
    else if n == 63 then .determined { years := 63 } [artistTwenty]
    else if n == 64 then .determined { years := 64 } [artistTwenty]
    else if n == 65 then .determined { years := 65 } [artistTwenty]
    else if n == 66 then .determined { years := 66 } [artistTwenty]
    else if n == 67 then .determined { years := 67 } [artistTwenty]
    else if n == 68 then .determined { years := 68 } [artistTwenty]
    else if n == 69 then .determined { years := 69 } [artistTwenty]
    else if n == 70 then .determined { years := 70 } [artistTwenty]
    else if n == 71 then .determined { years := 71 } [artistTwenty]
    else if n == 72 then .determined { years := 72 } [artistTwenty]
    else if n == 73 then .determined { years := 73 } [artistTwenty]
    else if n == 74 then .determined { years := 74 } [artistTwenty]
    else if n == 75 then .determined { years := 75 } [artistTwenty]
    else .undetermined [unwritten]

/-- The age at which the years of the pension by seniority are reached. -/
def reachSeniority : Nat → Outcome Age :=
  fun n =>
    if n == 25 then .determined { years := 25 } [artists, seniority]
    else if n == 26 then .determined { years := 26 } [artists, seniority]
    else if n == 27 then .determined { years := 27 } [artists, seniority]
    else if n == 28 then .determined { years := 28 } [artists, seniority]
    else if n == 29 then .determined { years := 29 } [artists, seniority]
    else if n == 30 then .determined { years := 30 } [artists, seniority]
    else if n == 31 then .determined { years := 31 } [artists, seniority]
    else if n == 32 then .determined { years := 32 } [artists, seniority]
    else if n == 33 then .determined { years := 33 } [artists, seniority]
    else if n == 34 then .determined { years := 34 } [artists, seniority]
    else if n == 35 then .determined { years := 35 } [artists, seniority]
    else if n == 36 then .determined { years := 36 } [artists, seniority]
    else if n == 37 then .determined { years := 37 } [artists, seniority]
    else if n == 38 then .determined { years := 38 } [artists, seniority]
    else if n == 39 then .determined { years := 39 } [artists, seniority]
    else if n == 40 then .determined { years := 40 } [artists, seniority]
    else if n == 41 then .determined { years := 41 } [artists, seniority]
    else if n == 42 then .determined { years := 42 } [artists, seniority]
    else if n == 43 then .determined { years := 43 } [artists, seniority]
    else if n == 44 then .determined { years := 44 } [artists, seniority]
    else if n == 45 then .determined { years := 45 } [artists, seniority]
    else if n == 46 then .determined { years := 46 } [artists, seniority]
    else if n == 47 then .determined { years := 47 } [artists, seniority]
    else if n == 48 then .determined { years := 48 } [artists, seniority]
    else if n == 49 then .determined { years := 49 } [artists, seniority]
    else if n == 50 then .determined { years := 50 } [artists, seniority]
    else if n == 51 then .determined { years := 51 } [artists, seniority]
    else if n == 52 then .determined { years := 52 } [artists, seniority]
    else if n == 53 then .determined { years := 53 } [artists, seniority]
    else if n == 54 then .determined { years := 54 } [artists, seniority]
    else if n == 55 then .determined { years := 55 } [artists, seniority]
    else if n == 56 then .determined { years := 56 } [artists, seniority]
    else if n == 57 then .determined { years := 57 } [artists, seniority]
    else if n == 58 then .determined { years := 58 } [artists, seniority]
    else if n == 59 then .determined { years := 59 } [artists, seniority]
    else if n == 60 then .determined { years := 60 } [artists, seniority]
    else if n == 61 then .determined { years := 61 } [artists, seniority]
    else if n == 62 then .determined { years := 62 } [artists, seniority]
    else if n == 63 then .determined { years := 63 } [artists, seniority]
    else if n == 64 then .determined { years := 64 } [artists, seniority]
    else if n == 65 then .determined { years := 65 } [artists, seniority]
    else if n == 66 then .determined { years := 66 } [artists, seniority]
    else if n == 67 then .determined { years := 67 } [artists, seniority]
    else if n == 68 then .determined { years := 68 } [artists, seniority]
    else if n == 69 then .determined { years := 69 } [artists, seniority]
    else if n == 70 then .determined { years := 70 } [artists, seniority]
    else if n == 71 then .determined { years := 71 } [artists, seniority]
    else if n == 72 then .determined { years := 72 } [artists, seniority]
    else if n == 73 then .determined { years := 73 } [artists, seniority]
    else if n == 74 then .determined { years := 74 } [artists, seniority]
    else if n == 75 then .determined { years := 75 } [artists, seniority]
    else .undetermined [unwritten]

/-- The same under Decreto-Ley 270/2010. -/
def reachSeniority2010 : Nat → Outcome Age :=
  fun n =>
    if n == 25 then .determined { years := 25 } [artists2010, seniority2010]
    else if n == 26 then .determined { years := 26 } [artists2010, seniority2010]
    else if n == 27 then .determined { years := 27 } [artists2010, seniority2010]
    else if n == 28 then .determined { years := 28 } [artists2010, seniority2010]
    else if n == 29 then .determined { years := 29 } [artists2010, seniority2010]
    else if n == 30 then .determined { years := 30 } [artists2010, seniority2010]
    else if n == 31 then .determined { years := 31 } [artists2010, seniority2010]
    else if n == 32 then .determined { years := 32 } [artists2010, seniority2010]
    else if n == 33 then .determined { years := 33 } [artists2010, seniority2010]
    else if n == 34 then .determined { years := 34 } [artists2010, seniority2010]
    else if n == 35 then .determined { years := 35 } [artists2010, seniority2010]
    else if n == 36 then .determined { years := 36 } [artists2010, seniority2010]
    else if n == 37 then .determined { years := 37 } [artists2010, seniority2010]
    else if n == 38 then .determined { years := 38 } [artists2010, seniority2010]
    else if n == 39 then .determined { years := 39 } [artists2010, seniority2010]
    else if n == 40 then .determined { years := 40 } [artists2010, seniority2010]
    else if n == 41 then .determined { years := 41 } [artists2010, seniority2010]
    else if n == 42 then .determined { years := 42 } [artists2010, seniority2010]
    else if n == 43 then .determined { years := 43 } [artists2010, seniority2010]
    else if n == 44 then .determined { years := 44 } [artists2010, seniority2010]
    else if n == 45 then .determined { years := 45 } [artists2010, seniority2010]
    else if n == 46 then .determined { years := 46 } [artists2010, seniority2010]
    else if n == 47 then .determined { years := 47 } [artists2010, seniority2010]
    else if n == 48 then .determined { years := 48 } [artists2010, seniority2010]
    else if n == 49 then .determined { years := 49 } [artists2010, seniority2010]
    else if n == 50 then .determined { years := 50 } [artists2010, seniority2010]
    else if n == 51 then .determined { years := 51 } [artists2010, seniority2010]
    else if n == 52 then .determined { years := 52 } [artists2010, seniority2010]
    else if n == 53 then .determined { years := 53 } [artists2010, seniority2010]
    else if n == 54 then .determined { years := 54 } [artists2010, seniority2010]
    else if n == 55 then .determined { years := 55 } [artists2010, seniority2010]
    else if n == 56 then .determined { years := 56 } [artists2010, seniority2010]
    else if n == 57 then .determined { years := 57 } [artists2010, seniority2010]
    else if n == 58 then .determined { years := 58 } [artists2010, seniority2010]
    else if n == 59 then .determined { years := 59 } [artists2010, seniority2010]
    else if n == 60 then .determined { years := 60 } [artists2010, seniority2010]
    else if n == 61 then .determined { years := 61 } [artists2010, seniority2010]
    else if n == 62 then .determined { years := 62 } [artists2010, seniority2010]
    else if n == 63 then .determined { years := 63 } [artists2010, seniority2010]
    else if n == 64 then .determined { years := 64 } [artists2010, seniority2010]
    else if n == 65 then .determined { years := 65 } [artists2010, seniority2010]
    else if n == 66 then .determined { years := 66 } [artists2010, seniority2010]
    else if n == 67 then .determined { years := 67 } [artists2010, seniority2010]
    else if n == 68 then .determined { years := 68 } [artists2010, seniority2010]
    else if n == 69 then .determined { years := 69 } [artists2010, seniority2010]
    else if n == 70 then .determined { years := 70 } [artists2010, seniority2010]
    else if n == 71 then .determined { years := 71 } [artists2010, seniority2010]
    else if n == 72 then .determined { years := 72 } [artists2010, seniority2010]
    else if n == 73 then .determined { years := 73 } [artists2010, seniority2010]
    else if n == 74 then .determined { years := 74 } [artists2010, seniority2010]
    else if n == 75 then .determined { years := 75 } [artists2010, seniority2010]
    else .undetermined [unwritten]

/-- The same for a member of a non-agricultural cooperative. -/
def reachPartner : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [partnerTwenty]
    else if n == 62 then .determined { years := 62 } [partnerTwenty]
    else if n == 63 then .determined { years := 63 } [partnerTwenty]
    else if n == 64 then .determined { years := 64 } [partnerTwenty]
    else if n == 65 then .determined { years := 65 } [partnerTwenty]
    else if n == 66 then .determined { years := 66 } [partnerTwenty]
    else if n == 67 then .determined { years := 67 } [partnerTwenty]
    else if n == 68 then .determined { years := 68 } [partnerTwenty]
    else if n == 69 then .determined { years := 69 } [partnerTwenty]
    else if n == 70 then .determined { years := 70 } [partnerTwenty]
    else if n == 71 then .determined { years := 71 } [partnerTwenty]
    else if n == 72 then .determined { years := 72 } [partnerTwenty]
    else if n == 73 then .determined { years := 73 } [partnerTwenty]
    else if n == 74 then .determined { years := 74 } [partnerTwenty]
    else if n == 75 then .determined { years := 75 } [partnerTwenty]
    else .undetermined [unwritten]

/-- The same for a member of a basic unit of production, under Decreto-Ley 351/2017. -/
def reachUnit : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [unitTwenty]
    else if n == 62 then .determined { years := 62 } [unitTwenty]
    else if n == 63 then .determined { years := 63 } [unitTwenty]
    else if n == 64 then .determined { years := 64 } [unitTwenty]
    else if n == 65 then .determined { years := 65 } [unitTwenty]
    else if n == 66 then .determined { years := 66 } [unitTwenty]
    else if n == 67 then .determined { years := 67 } [unitTwenty]
    else if n == 68 then .determined { years := 68 } [unitTwenty]
    else if n == 69 then .determined { years := 69 } [unitTwenty]
    else if n == 70 then .determined { years := 70 } [unitTwenty]
    else if n == 71 then .determined { years := 71 } [unitTwenty]
    else if n == 72 then .determined { years := 72 } [unitTwenty]
    else if n == 73 then .determined { years := 73 } [unitTwenty]
    else if n == 74 then .determined { years := 74 } [unitTwenty]
    else if n == 75 then .determined { years := 75 } [unitTwenty]
    else .undetermined [unwritten]

/-- The same for a member of a basic unit of production, under Decreto-Ley 5/2020. -/
def reachUnit2021 : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [unit2021Twenty]
    else if n == 62 then .determined { years := 62 } [unit2021Twenty]
    else if n == 63 then .determined { years := 63 } [unit2021Twenty]
    else if n == 64 then .determined { years := 64 } [unit2021Twenty]
    else if n == 65 then .determined { years := 65 } [unit2021Twenty]
    else if n == 66 then .determined { years := 66 } [unit2021Twenty]
    else if n == 67 then .determined { years := 67 } [unit2021Twenty]
    else if n == 68 then .determined { years := 68 } [unit2021Twenty]
    else if n == 69 then .determined { years := 69 } [unit2021Twenty]
    else if n == 70 then .determined { years := 70 } [unit2021Twenty]
    else if n == 71 then .determined { years := 71 } [unit2021Twenty]
    else if n == 72 then .determined { years := 72 } [unit2021Twenty]
    else if n == 73 then .determined { years := 73 } [unit2021Twenty]
    else if n == 74 then .determined { years := 74 } [unit2021Twenty]
    else if n == 75 then .determined { years := 75 } [unit2021Twenty]
    else .undetermined [unwritten]

/-- The same for a seafarer. -/
def reachSea : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [seaTwenty]
    else if n == 62 then .determined { years := 62 } [seaTwenty]
    else if n == 63 then .determined { years := 63 } [seaTwenty]
    else if n == 64 then .determined { years := 64 } [seaTwenty]
    else if n == 65 then .determined { years := 65 } [seaTwenty]
    else if n == 66 then .determined { years := 66 } [seaTwenty]
    else if n == 67 then .determined { years := 67 } [seaTwenty]
    else if n == 68 then .determined { years := 68 } [seaTwenty]
    else if n == 69 then .determined { years := 69 } [seaTwenty]
    else if n == 70 then .determined { years := 70 } [seaTwenty]
    else if n == 71 then .determined { years := 71 } [seaTwenty]
    else if n == 72 then .determined { years := 72 } [seaTwenty]
    else if n == 73 then .determined { years := 73 } [seaTwenty]
    else if n == 74 then .determined { years := 74 } [seaTwenty]
    else if n == 75 then .determined { years := 75 } [seaTwenty]
    else .undetermined [unwritten]

/-- The same for the private sector, under Decreto-Ley 48/2021. -/
def reachPrivate2021 : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [private2021Twenty]
    else if n == 62 then .determined { years := 62 } [private2021Twenty]
    else if n == 63 then .determined { years := 63 } [private2021Twenty]
    else if n == 64 then .determined { years := 64 } [private2021Twenty]
    else if n == 65 then .determined { years := 65 } [private2021Twenty]
    else if n == 66 then .determined { years := 66 } [private2021Twenty]
    else if n == 67 then .determined { years := 67 } [private2021Twenty]
    else if n == 68 then .determined { years := 68 } [private2021Twenty]
    else if n == 69 then .determined { years := 69 } [private2021Twenty]
    else if n == 70 then .determined { years := 70 } [private2021Twenty]
    else if n == 71 then .determined { years := 71 } [private2021Twenty]
    else if n == 72 then .determined { years := 72 } [private2021Twenty]
    else if n == 73 then .determined { years := 73 } [private2021Twenty]
    else if n == 74 then .determined { years := 74 } [private2021Twenty]
    else if n == 75 then .determined { years := 75 } [private2021Twenty]
    else .undetermined [unwritten]

/-- The same for the private sector, under Decreto-Ley 92/2024. -/
def reachPrivate : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [privateTwenty]
    else if n == 62 then .determined { years := 62 } [privateTwenty]
    else if n == 63 then .determined { years := 63 } [privateTwenty]
    else if n == 64 then .determined { years := 64 } [privateTwenty]
    else if n == 65 then .determined { years := 65 } [privateTwenty]
    else if n == 66 then .determined { years := 66 } [privateTwenty]
    else if n == 67 then .determined { years := 67 } [privateTwenty]
    else if n == 68 then .determined { years := 68 } [privateTwenty]
    else if n == 69 then .determined { years := 69 } [privateTwenty]
    else if n == 70 then .determined { years := 70 } [privateTwenty]
    else if n == 71 then .determined { years := 71 } [privateTwenty]
    else if n == 72 then .determined { years := 72 } [privateTwenty]
    else if n == 73 then .determined { years := 73 } [privateTwenty]
    else if n == 74 then .determined { years := 74 } [privateTwenty]
    else if n == 75 then .determined { years := 75 } [privateTwenty]
    else .undetermined [unwritten]

/-- The same for a representative of a foreign commercial office. -/
def reachOffice : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [officeTwenty]
    else if n == 62 then .determined { years := 62 } [officeTwenty]
    else if n == 63 then .determined { years := 63 } [officeTwenty]
    else if n == 64 then .determined { years := 64 } [officeTwenty]
    else if n == 65 then .determined { years := 65 } [officeTwenty]
    else if n == 66 then .determined { years := 66 } [officeTwenty]
    else if n == 67 then .determined { years := 67 } [officeTwenty]
    else if n == 68 then .determined { years := 68 } [officeTwenty]
    else if n == 69 then .determined { years := 69 } [officeTwenty]
    else if n == 70 then .determined { years := 70 } [officeTwenty]
    else if n == 71 then .determined { years := 71 } [officeTwenty]
    else if n == 72 then .determined { years := 72 } [officeTwenty]
    else if n == 73 then .determined { years := 73 } [officeTwenty]
    else if n == 74 then .determined { years := 74 } [officeTwenty]
    else if n == 75 then .determined { years := 75 } [officeTwenty]
    else .undetermined [unwritten]

/-- The same for who contracts individually to work abroad. -/
def reachAbroad : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [abroadTwenty]
    else if n == 62 then .determined { years := 62 } [abroadTwenty]
    else if n == 63 then .determined { years := 63 } [abroadTwenty]
    else if n == 64 then .determined { years := 64 } [abroadTwenty]
    else if n == 65 then .determined { years := 65 } [abroadTwenty]
    else if n == 66 then .determined { years := 66 } [abroadTwenty]
    else if n == 67 then .determined { years := 67 } [abroadTwenty]
    else if n == 68 then .determined { years := 68 } [abroadTwenty]
    else if n == 69 then .determined { years := 69 } [abroadTwenty]
    else if n == 70 then .determined { years := 70 } [abroadTwenty]
    else if n == 71 then .determined { years := 71 } [abroadTwenty]
    else if n == 72 then .determined { years := 72 } [abroadTwenty]
    else if n == 73 then .determined { years := 73 } [abroadTwenty]
    else if n == 74 then .determined { years := 74 } [abroadTwenty]
    else if n == 75 then .determined { years := 75 } [abroadTwenty]
    else .undetermined [unwritten]

/-- The same for the farming sector. -/
def reachFarm : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [farmTwenty]
    else if n == 62 then .determined { years := 62 } [farmTwenty]
    else if n == 63 then .determined { years := 63 } [farmTwenty]
    else if n == 64 then .determined { years := 64 } [farmTwenty]
    else if n == 65 then .determined { years := 65 } [farmTwenty]
    else if n == 66 then .determined { years := 66 } [farmTwenty]
    else if n == 67 then .determined { years := 67 } [farmTwenty]
    else if n == 68 then .determined { years := 68 } [farmTwenty]
    else if n == 69 then .determined { years := 69 } [farmTwenty]
    else if n == 70 then .determined { years := 70 } [farmTwenty]
    else if n == 71 then .determined { years := 71 } [farmTwenty]
    else if n == 72 then .determined { years := 72 } [farmTwenty]
    else if n == 73 then .determined { years := 73 } [farmTwenty]
    else if n == 74 then .determined { years := 74 } [farmTwenty]
    else if n == 75 then .determined { years := 75 } [farmTwenty]
    else .undetermined [unwritten]

/-- The same for the farming sector, where nine months count as a year. -/
def reachField : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [farmTwenty, farmMonths]
    else if n == 62 then .determined { years := 62 } [farmTwenty, farmMonths]
    else if n == 63 then .determined { years := 63 } [farmTwenty, farmMonths]
    else if n == 64 then .determined { years := 64 } [farmTwenty, farmMonths]
    else if n == 65 then .determined { years := 65 } [farmTwenty, farmMonths]
    else if n == 66 then .determined { years := 66 } [farmTwenty, farmMonths]
    else if n == 67 then .determined { years := 67 } [farmTwenty, farmMonths]
    else if n == 68 then .determined { years := 68 } [farmTwenty, farmMonths]
    else if n == 69 then .determined { years := 69 } [farmTwenty, farmMonths]
    else if n == 70 then .determined { years := 70 } [farmTwenty, farmMonths]
    else if n == 71 then .determined { years := 71 } [farmTwenty, farmMonths]
    else if n == 72 then .determined { years := 72 } [farmTwenty, farmMonths]
    else if n == 73 then .determined { years := 73 } [farmTwenty, farmMonths]
    else if n == 74 then .determined { years := 74 } [farmTwenty, farmMonths]
    else if n == 75 then .determined { years := 75 } [farmTwenty, farmMonths]
    else .undetermined [unwritten]

/-- The same for the self-employed, after 62 or 67. -/
def reachSelf : Nat → Outcome Age :=
  fun n =>
    if n == 63 then .determined { years := 63 } [selfTwenty]
    else if n == 64 then .determined { years := 64 } [selfTwenty]
    else if n == 65 then .determined { years := 65 } [selfTwenty]
    else if n == 66 then .determined { years := 66 } [selfTwenty]
    else if n == 67 then .determined { years := 67 } [selfTwenty]
    else if n == 68 then .determined { years := 68 } [selfTwenty]
    else if n == 69 then .determined { years := 69 } [selfTwenty]
    else if n == 70 then .determined { years := 70 } [selfTwenty]
    else if n == 71 then .determined { years := 71 } [selfTwenty]
    else if n == 72 then .determined { years := 72 } [selfTwenty]
    else if n == 73 then .determined { years := 73 } [selfTwenty]
    else if n == 74 then .determined { years := 74 } [selfTwenty]
    else if n == 75 then .determined { years := 75 } [selfTwenty]
    else .undetermined [unwritten]

/-- Women in Category II: the age at which the whole years of the scale are reached. -/
def womenYears : Nat → Outcome Age :=
  fun n =>
    if n == 52 then .determined { years := 52 } [womenHeavyScale]
    else if n == 53 then .determined { years := 53 } [womenHeavyScale]
    else if n == 54 then .determined { years := 54 } [womenHeavyScale]
    else if n == 55 then .determined { years := 55 } [womenHeavyScale]
    else if n == 56 then .determined { years := 56 } [womenHeavyScale]
    else if n == 57 then .determined { years := 57 } [womenHeavyScale]
    else if n == 58 then .determined { years := 58 } [womenHeavyScale]
    else if n == 59 then .determined { years := 59 } [womenHeavyScale]
    else .determined { years := 60 } [womenHeavyScale, extraordinary]

/-- Women in Category II: that age and six months, for the rows that ask a half year. -/
def womenHalves : Nat → Outcome Age :=
  fun n =>
    if n == 51 then .determined { years := 51, months := 6 } [womenHeavyScale]
    else if n == 52 then .determined { years := 52, months := 6 } [womenHeavyScale]
    else if n == 53 then .determined { years := 53, months := 6 } [womenHeavyScale]
    else if n == 54 then .determined { years := 54, months := 6 } [womenHeavyScale]
    else if n == 55 then .determined { years := 55, months := 6 } [womenHeavyScale]
    else if n == 56 then .determined { years := 56, months := 6 } [womenHeavyScale]
    else if n == 57 then .determined { years := 57, months := 6 } [womenHeavyScale]
    else if n == 58 then .determined { years := 58, months := 6 } [womenHeavyScale]
    else if n == 59 then .determined { years := 59, months := 6 } [womenHeavyScale]
    else .determined { years := 60 } [womenHeavyScale, extraordinary]

/-- Men in Category II: the age at which the whole years of the scale are reached. -/
def menYears : Nat → Outcome Age :=
  fun n =>
    if n == 57 then .determined { years := 57 } [menHeavyScale]
    else if n == 58 then .determined { years := 58 } [menHeavyScale]
    else if n == 59 then .determined { years := 59 } [menHeavyScale]
    else if n == 60 then .determined { years := 60 } [menHeavyScale]
    else if n == 61 then .determined { years := 61 } [menHeavyScale]
    else if n == 62 then .determined { years := 62 } [menHeavyScale]
    else if n == 63 then .determined { years := 63 } [menHeavyScale]
    else if n == 64 then .determined { years := 64 } [menHeavyScale]
    else .determined { years := 65 } [menHeavyScale, extraordinary]

/-- Men in Category II: that age and six months, for the rows that ask a half year. -/
def menHalves : Nat → Outcome Age :=
  fun n =>
    if n == 56 then .determined { years := 56, months := 6 } [menHeavyScale]
    else if n == 57 then .determined { years := 57, months := 6 } [menHeavyScale]
    else if n == 58 then .determined { years := 58, months := 6 } [menHeavyScale]
    else if n == 59 then .determined { years := 59, months := 6 } [menHeavyScale]
    else if n == 60 then .determined { years := 60, months := 6 } [menHeavyScale]
    else if n == 61 then .determined { years := 61, months := 6 } [menHeavyScale]
    else if n == 62 then .determined { years := 62, months := 6 } [menHeavyScale]
    else if n == 63 then .determined { years := 63, months := 6 } [menHeavyScale]
    else if n == 64 then .determined { years := 64, months := 6 } [menHeavyScale]
    else .determined { years := 65 } [menHeavyScale, extraordinary]

/-- Women in Category II outside the rise: the age with thirty years of service, or 60. -/
def womenThirty : Nat → Outcome Age :=
  fun n =>
    if n == 56 then .determined { years := 56 } [heavy]
    else if n == 57 then .determined { years := 57 } [heavy]
    else if n == 58 then .determined { years := 58 } [heavy]
    else if n == 59 then .determined { years := 59 } [heavy]
    else .determined { years := 60 } [heavy, extraordinary]

/-- Men in Category II outside the rise: the age with thirty years of service, or 65. -/
def menThirty : Nat → Outcome Age :=
  fun n =>
    if n == 61 then .determined { years := 61 } [heavy]
    else if n == 62 then .determined { years := 62 } [heavy]
    else if n == 63 then .determined { years := 63 } [heavy]
    else if n == 64 then .determined { years := 64 } [heavy]
    else .determined { years := 65 } [heavy, extraordinary]

/-- The years of the extraordinary pension for a woman, by year of birth, from 1949: article 29. -/
def womenAsked : Local → Nat :=
  fun l =>
    if l.born.year == 1949 then 15
    else if l.born.year == 1950 then 16
    else if l.born.year == 1951 then 17
    else if l.born.year == 1952 then 18
    else if l.born.year == 1953 then 19
    else 20

/-- The years of the extraordinary pension for a man, by year of birth, from 1944: article 29. -/
def menAsked : Local → Nat :=
  fun l =>
    if l.born.year == 1944 then 15
    else if l.born.year == 1945 then 16
    else if l.born.year == 1946 then 17
    else if l.born.year == 1947 then 18
    else if l.born.year == 1948 then 19
    else 20

/-- The woman's age with a file open on 22 January 2009, from the regulation. Where article 29 of
Decreto 283/2009 has the years complete by 60, or asks the fifteen of the earlier law, as for who
was born in 1949, both readings agree. -/
def womenOpenRow : Local → Outcome Age :=
  fun l =>
    if 40 < l.careerStart && (l.born.year == 1949 || l.careerStart + womenAsked l < 61) then
      reachEarlier (womenEarlier l)
    else womenOpen l

/-- The man's age with such a file, from the regulation: the same by 65, or for who was born in
1944. -/
def menOpenRow : Local → Outcome Age :=
  fun l =>
    if 45 < l.careerStart && (l.born.year == 1944 || l.careerStart + menAsked l < 66) then
      reachEarlier (menEarlier l)
    else menOpen l

/-- A woman with a career from 41: the extraordinary pension. -/
def womenTwenty : Local → Outcome Age :=
  fun l =>
    if l.born.year < 1949 then .undetermined [earlierYears]
    else if l.careerStart + womenAsked l < 61 then
      .determined { years := 60 } [extraordinary, yearsScale]
    else reachTwenty (l.careerStart + womenAsked l)

/-- A man with a career from 41: the extraordinary pension. -/
def menTwenty : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 46 then .determined { years := 65 } [extraordinary]
    else if l.born.year < 1944 then .undetermined [earlierYears]
    else if l.careerStart + menAsked l < 66 then
      .determined { years := 65 } [extraordinary, yearsScale]
    else reachTwenty (l.careerStart + menAsked l)

/-- The woman's age in Category I, from the regulation, by the start of the career. -/
def womenAge : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then women.outcome l.born
    else if l.careerStart == 31 then women31.outcome l.born
    else if l.careerStart == 32 then women32.outcome l.born
    else if l.careerStart == 33 then women33.outcome l.born
    else if l.careerStart == 34 then women34.outcome l.born
    else if l.careerStart < 41 then .determined { years := 60 } [extraordinary]
    else womenTwenty l

/-- Whether a woman in Category II with a career from 30 to 34 had 55 years or more and twenty-five
of service on 22 January 2009. Every reading then gives the age at which she had both. -/
def womenHeavyMet : Local → Bool :=
  fun l =>
    l.careerStart == 30 && l.born.le { year := 1954, month := 1, day := 22 } ||
      l.careerStart == 31 && l.born.le { year := 1953, month := 1, day := 22 } ||
      l.careerStart == 32 && l.born.le { year := 1952, month := 1, day := 22 } ||
      l.careerStart == 33 && l.born.le { year := 1951, month := 1, day := 22 } ||
      l.careerStart == 34 && l.born.le { year := 1950, month := 1, day := 22 }

/-- The woman's age in Category II, from the regulation, with a career from 26 or later. The years
of the scale are never fewer than twenty-five, so a career from 35 waits for 60 in every year of
birth. -/
def womenHeavyAge : Local → Outcome Age :=
  fun l =>
    if 40 < l.careerStart then womenTwenty l
    else if 34 < l.careerStart then .determined { years := 60 } [extraordinary]
    else if womenHeavyMet l then womenAge l
    else if l.born.year < 1959 then .undetermined [earlierHeavy]
    else if l.born.year == 1959 then womenHalves (l.careerStart + 25)
    else if l.born.year == 1960 then womenYears (l.careerStart + 26)
    else if l.born.year == 1961 then womenHalves (l.careerStart + 26)
    else if l.born.year == 1962 then womenYears (l.careerStart + 27)
    else if l.born.year == 1963 then womenYears (l.careerStart + 28)
    else if l.born.year == 1964 then womenYears (l.careerStart + 29)
    else womenYears (l.careerStart + 30)

/-- The woman's age in a cooperative, by the start of the career. -/
def womenCoop : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then coopWomen.outcome l.born
    else if l.careerStart == 31 then coopWomen31.outcome l.born
    else if l.careerStart == 32 then coopWomen32.outcome l.born
    else if l.careerStart == 33 then coopWomen33.outcome l.born
    else if l.careerStart == 34 then coopWomen34.outcome l.born
    else if l.careerStart < 41 then .determined { years := 60 } [coopTwenty]
    else if l.standing == .cooperativeFounder then .determined { years := 60 } [coopFounder]
    else if l.born.year < 1949 then .undetermined [earlierCoopYears]
    else if l.careerStart + womenAsked l < 61 then
      .determined { years := 60 } [coopTwenty, coopYears, yearsScale]
    else reachCoop (l.careerStart + womenAsked l)

/-- The woman's age with land in usufruct, by the start of the career. -/
def womenLand : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [landOrdinary]
    else if l.careerStart == 31 then .determined { years := 61 } [landOrdinary]
    else if l.careerStart < 43 then .determined { years := 62 } [landTwenty]
    else reachLand (l.careerStart + 20)

/-- The woman's age in the special scheme of artists, by the start of the career. -/
def womenArtist : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [artistOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [artistTwenty]
    else reachArtist (l.careerStart + 20)

/-- The man's age in Category I, from the regulation, by the start of the career. -/
def menAge : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then men.outcome l.born
    else if l.careerStart == 36 then men36.outcome l.born
    else if l.careerStart == 37 then men37.outcome l.born
    else if l.careerStart == 38 then men38.outcome l.born
    else if l.careerStart == 39 then men39.outcome l.born
    else if l.careerStart < 46 then .determined { years := 65 } [extraordinary]
    else menTwenty l

/-- Whether a man in Category II with a career from 35 to 39 had 60 years or more and twenty-five of
service on 22 January 2009. Every reading then gives the age at which he had both. -/
def menHeavyMet : Local → Bool :=
  fun l =>
    l.careerStart == 35 && l.born.le { year := 1949, month := 1, day := 22 } ||
      l.careerStart == 36 && l.born.le { year := 1948, month := 1, day := 22 } ||
      l.careerStart == 37 && l.born.le { year := 1947, month := 1, day := 22 } ||
      l.careerStart == 38 && l.born.le { year := 1946, month := 1, day := 22 } ||
      l.careerStart == 39 && l.born.le { year := 1945, month := 1, day := 22 }

/-- The man's age in Category II, from the regulation, with a career from 26 or later. The years
of the scale are never fewer than twenty-five, so a career from 40 waits for 65 in every year of
birth. -/
def menHeavyAge : Local → Outcome Age :=
  fun l =>
    if 45 < l.careerStart then menTwenty l
    else if 39 < l.careerStart then .determined { years := 65 } [extraordinary]
    else if menHeavyMet l then menAge l
    else if l.born.year < 1954 then .undetermined [earlierHeavy]
    else if l.careerStart < 31 then menHeavy.outcome l.born
    else if l.born.year == 1954 then menHalves (l.careerStart + 25)
    else if l.born.year == 1955 then menYears (l.careerStart + 26)
    else if l.born.year == 1956 then menHalves (l.careerStart + 26)
    else if l.born.year == 1957 then menYears (l.careerStart + 27)
    else if l.born.year == 1958 then menYears (l.careerStart + 28)
    else if l.born.year == 1959 then menYears (l.careerStart + 29)
    else menYears (l.careerStart + 30)

/-- The man's age in a cooperative, by the start of the career. -/
def menCoop : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then coopMen.outcome l.born
    else if l.careerStart == 36 then coopMen36.outcome l.born
    else if l.careerStart == 37 then coopMen37.outcome l.born
    else if l.careerStart == 38 then coopMen38.outcome l.born
    else if l.careerStart == 39 then coopMen39.outcome l.born
    else if l.careerStart < 46 then .determined { years := 65 } [coopTwenty]
    else if l.standing == .cooperativeFounder then .determined { years := 65 } [coopFounder]
    else if l.born.year < 1944 then .undetermined [earlierCoopYears]
    else if l.careerStart + menAsked l < 66 then
      .determined { years := 65 } [coopTwenty, coopYears, yearsScale]
    else reachCoop (l.careerStart + menAsked l)

/-- The man's age with land in usufruct, by the start of the career. -/
def menLand : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [landOrdinary]
    else if l.careerStart == 36 then .determined { years := 66 } [landOrdinary]
    else if l.careerStart < 48 then .determined { years := 67 } [landTwenty]
    else reachLand (l.careerStart + 20)

/-- The man's age in the special scheme of artists, by the start of the career. -/
def menArtist : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [artistOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [artistTwenty]
    else reachArtist (l.careerStart + 20)

/-- The woman's age as self-employed, by the start of the career. -/
def womenSelf : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [selfOrdinary]
    else if l.careerStart == 31 then .determined { years := 61 } [selfOrdinary]
    else if l.careerStart < 43 then .determined { years := 62 } [selfTwenty]
    else reachSelf (l.careerStart + 20)

/-- The woman's age in a non-agricultural cooperative. -/
def womenPartner : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [partnerOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [partnerTwenty]
    else reachPartner (l.careerStart + 20)

/-- The woman's age in a basic unit of production, under Decreto-Ley 351/2017. -/
def womenUnit : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [unitOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [unitTwenty]
    else reachUnit (l.careerStart + 20)

/-- The woman's age in a basic unit of production, under Decreto-Ley 5/2020. -/
def womenUnit2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [unit2021Ordinary]
    else if l.careerStart < 41 then .determined { years := 60 } [unit2021Twenty]
    else reachUnit2021 (l.careerStart + 20)

/-- The woman's age as a seafarer. -/
def womenSea : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [seaOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [seaTwenty]
    else reachSea (l.careerStart + 20)

/-- The woman's age in the private sector, under Decreto-Ley 48/2021. -/
def womenPrivate2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [private2021Ordinary]
    else if l.careerStart < 41 then .determined { years := 60 } [private2021Twenty]
    else reachPrivate2021 (l.careerStart + 20)

/-- The woman's age in the private sector, under Decreto-Ley 92/2024. -/
def womenPrivate : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [privateOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [privateTwenty]
    else reachPrivate (l.careerStart + 20)

/-- The woman's age with an individual contract to work abroad. -/
def womenAbroad : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [abroadOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [abroadTwenty]
    else reachAbroad (l.careerStart + 20)

/-- The man's age as self-employed, by the start of the career. -/
def menSelf : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [selfOrdinary]
    else if l.careerStart == 36 then .determined { years := 66 } [selfOrdinary]
    else if l.careerStart < 48 then .determined { years := 67 } [selfTwenty]
    else reachSelf (l.careerStart + 20)

/-- The man's age in a non-agricultural cooperative. -/
def menPartner : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [partnerOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [partnerTwenty]
    else reachPartner (l.careerStart + 20)

/-- The man's age in a basic unit of production, under Decreto-Ley 351/2017. -/
def menUnit : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [unitOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [unitTwenty]
    else reachUnit (l.careerStart + 20)

/-- The man's age in a basic unit of production, under Decreto-Ley 5/2020. -/
def menUnit2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [unit2021Ordinary]
    else if l.careerStart < 46 then .determined { years := 65 } [unit2021Twenty]
    else reachUnit2021 (l.careerStart + 20)

/-- The man's age as a seafarer. -/
def menSea : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [seaOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [seaTwenty]
    else reachSea (l.careerStart + 20)

/-- The man's age in the private sector, under Decreto-Ley 48/2021. -/
def menPrivate2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [private2021Ordinary]
    else if l.careerStart < 46 then .determined { years := 65 } [private2021Twenty]
    else reachPrivate2021 (l.careerStart + 20)

/-- The man's age in the private sector, under Decreto-Ley 92/2024. -/
def menPrivate : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [privateOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [privateTwenty]
    else reachPrivate (l.careerStart + 20)

/-- The man's age with an individual contract to work abroad. -/
def menAbroad : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [abroadOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [abroadTwenty]
    else reachAbroad (l.careerStart + 20)

/-- Whether a woman has 60 years and twenty of service before 17 August 2026, three years after the
first day of Decreto-Ley 73/2023. -/
def womenSoon : Local → Bool :=
  fun l =>
    if l.careerStart < 41 then l.born.le { year := 1966, month := 8, day := 16 }
    else l.born.year + l.careerStart + 20 < 2026 ||
      l.born.year + l.careerStart + 20 == 2026 &&
        (l.born.month < 8 || l.born.month == 8 && l.born.day < 17)

/-- The woman's age as a representative of a foreign commercial office. -/
def womenOffice : Local → Outcome Age :=
  fun l =>
    if womenSoon l then .undetermined [officeLeast]
    else if l.careerStart < 31 then .determined { years := 60 } [officeOrdinary, officeTwenty]
    else if l.careerStart < 41 then .determined { years := 60 } [officeTwenty]
    else reachOffice (l.careerStart + 20)

/-- Whether a man has 65 years and twenty of service before 17 August 2026, three years after the
first day of Decreto-Ley 73/2023. -/
def menSoon : Local → Bool :=
  fun l =>
    if l.careerStart < 46 then l.born.le { year := 1961, month := 8, day := 16 }
    else l.born.year + l.careerStart + 20 < 2026 ||
      l.born.year + l.careerStart + 20 == 2026 &&
        (l.born.month < 8 || l.born.month == 8 && l.born.day < 17)

/-- The man's age as a representative of a foreign commercial office. -/
def menOffice : Local → Outcome Age :=
  fun l =>
    if menSoon l then .undetermined [officeLeast]
    else if l.careerStart < 36 then .determined { years := 65 } [officeOrdinary, officeTwenty]
    else if l.careerStart < 46 then .determined { years := 65 } [officeTwenty]
    else reachOffice (l.careerStart + 20)

/-- Whether the whole career runs from 3 December 2024, the first day of Decreto-Ley 80/2023. -/
def newCareer : Local → Bool :=
  fun l =>
    2024 < l.born.year + l.careerStart ||
      l.born.year + l.careerStart == 2024 && l.born.month == 12 && 2 < l.born.day

/-- Whether a woman with a career from 41 to 45 has twenty years of service at 60 even if nine
months count as a year only from 3 December 2024. -/
def womenField : Local → Bool :=
  fun l =>
    l.careerStart == 41 && !(l.born.le { year := 1967, month := 12, day := 2 }) ||
      l.careerStart == 42 && !(l.born.le { year := 1970, month := 12, day := 2 }) ||
      l.careerStart == 43 && !(l.born.le { year := 1973, month := 12, day := 2 }) ||
      l.careerStart == 44 && !(l.born.le { year := 1976, month := 12, day := 2 }) ||
      l.careerStart == 45 && !(l.born.le { year := 1979, month := 12, day := 2 })

/-- The woman's age in the farming sector, by the start of the career. -/
def womenFarm : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [farmOrdinary]
    else if l.careerStart < 41 then .determined { years := 60 } [farmTwenty]
    else if !l.fieldwork then reachFarm (l.careerStart + 20)
    else if womenField l then .determined { years := 60 } [farmTwenty, farmMonths]
    else if 45 < l.careerStart && newCareer l then reachField (l.careerStart + 15)
    else .undetermined [farmCount]

/-- Whether a man with a career from 46 to 50 has twenty years of service at 65 even if nine
months count as a year only from 3 December 2024. -/
def menField : Local → Bool :=
  fun l =>
    l.careerStart == 46 && !(l.born.le { year := 1962, month := 12, day := 2 }) ||
      l.careerStart == 47 && !(l.born.le { year := 1965, month := 12, day := 2 }) ||
      l.careerStart == 48 && !(l.born.le { year := 1968, month := 12, day := 2 }) ||
      l.careerStart == 49 && !(l.born.le { year := 1971, month := 12, day := 2 }) ||
      l.careerStart == 50 && !(l.born.le { year := 1974, month := 12, day := 2 })

/-- The man's age in the farming sector, by the start of the career. -/
def menFarm : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [farmOrdinary]
    else if l.careerStart < 46 then .determined { years := 65 } [farmTwenty]
    else if !l.fieldwork then reachFarm (l.careerStart + 20)
    else if menField l then .determined { years := 65 } [farmTwenty, farmMonths]
    else if 50 < l.careerStart && newCareer l then reachField (l.careerStart + 15)
    else .undetermined [farmCount]

/-- The years of service that the pension by seniority asks for the work: article 78. -/
def seniorYears : Local → Nat :=
  fun l =>
    if l.work == .figurant then 15
    else if l.work == .dancer then 20
    else if l.work == .vocalist then 25
    else 30

/-- Whether the woman's years of the pension by seniority come before the pension by age. -/
def womenEarly : Local → Bool :=
  fun l =>
    l.careerStart + seniorYears l < 60 &&
      (l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer ||
        30 < l.careerStart || l.careerStart + seniorYears l < 56 ||
        l.careerStart + seniorYears l == 56 && 1955 < l.born.year ||
        l.careerStart + seniorYears l == 57 && 1957 < l.born.year ||
        l.careerStart + seniorYears l == 58 && 1958 < l.born.year ||
        l.careerStart + seniorYears l == 59 && 1959 < l.born.year)

/-- Whether the man's years of the pension by seniority come before the pension by age. -/
def menEarly : Local → Bool :=
  fun l =>
    l.careerStart + seniorYears l < 65 &&
      (l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer ||
        35 < l.careerStart || l.careerStart + seniorYears l < 61 ||
        l.careerStart + seniorYears l == 61 && 1950 < l.born.year ||
        l.careerStart + seniorYears l == 62 && 1952 < l.born.year ||
        l.careerStart + seniorYears l == 63 && 1953 < l.born.year ||
        l.careerStart + seniorYears l == 64 && 1954 < l.born.year)

/-- The woman's age as an artist of an activity of article 77. -/
def womenSenior : Local → Outcome Age :=
  fun l =>
    if womenEarly l || l.work == .figurant && 40 < l.careerStart then
      reachSeniority (l.careerStart + seniorYears l)
    else if l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer then
      womenArtist l
    else womenAge l

/-- The man's age as an artist of an activity of article 77. -/
def menSenior : Local → Outcome Age :=
  fun l =>
    if l.work == .figurant && l.careerStart < 45 then .undetermined [figurantMan]
    else if menEarly l && l.work != .figurant then
      reachSeniority (l.careerStart + seniorYears l)
    else if l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer then
      menArtist l
    else menAge l

/-- The woman's age before the regulation with a career from 41 or later. -/
def womenTwenty2009 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 41 then .determined { years := 60 } [extraordinary]
    else if l.born.le { year := 1954, month := 1, day := 21 } then
      .delegated (.body .cabinet) [gradualYears, regulator]
    else reachTwenty (l.careerStart + 20)

/-- The woman's age in Category II before the regulation, with a career from 26 or later. -/
def womenHeavy2009 : Local → Outcome Age :=
  fun l =>
    if 34 < l.careerStart then womenTwenty2009 l
    else if womenHeavyMet l then womenAge l
    else if l.born.le { year := 1966, month := 1, day := 21 } then .undetermined [heavyRise]
    else womenThirty (l.careerStart + 30)

/-- The man's age before the regulation with a career from 41 or later. -/
def menTwenty2009 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 46 then .determined { years := 65 } [extraordinary]
    else if l.born.le { year := 1949, month := 1, day := 21 } then
      .delegated (.body .cabinet) [gradualYears, regulator]
    else reachTwenty (l.careerStart + 20)

/-- The man's age in Category II before the regulation, with a career from 26 or later. -/
def menHeavy2009 : Local → Outcome Age :=
  fun l =>
    if 39 < l.careerStart then menTwenty2009 l
    else if menHeavyMet l then menAge l
    else if l.born.le { year := 1961, month := 1, day := 21 } then .undetermined [heavyRise]
    else if l.careerStart < 31 then .determined { years := 60 } [heavy]
    else menThirty (l.careerStart + 30)

/-- The woman's age with a file open on 3 December 2024, from 6 February 2018 to 24 April 2021.
It is given where the schemes of cooperatives, land in usufruct and the basic units agree. -/
def womenFile : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 && 1959 < l.born.year then
      .determined { years := 60 }
        [coopOrdinary, coopRise, womenScale, landOrdinary, unitOrdinary, unitTwenty]
    else .undetermined [fileScheme]

/-- The woman's age with a file open on 3 December 2024, from 25 April 2021.
It is given where the schemes of cooperatives, land in usufruct and the basic units agree. -/
def womenFile2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 && 1959 < l.born.year then
      .determined { years := 60 }
        [coopOrdinary, coopRise, womenScale, landOrdinary, unit2021Ordinary, unit2021Twenty]
    else .undetermined [fileScheme]

/-- The man's age with a file open on 3 December 2024, from 6 February 2018 to 24 April 2021.
It is given where the schemes of cooperatives, land in usufruct and the basic units agree. -/
def menFile : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 && 1954 < l.born.year then
      .determined { years := 65 }
        [coopOrdinary, coopRise, menScale, landOrdinary, unitOrdinary, unitTwenty]
    else .undetermined [fileScheme]

/-- The man's age with a file open on 3 December 2024, from 25 April 2021.
It is given where the schemes of cooperatives, land in usufruct and the basic units agree. -/
def menFile2021 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 && 1954 < l.born.year then
      .determined { years := 65 }
        [coopOrdinary, coopRise, menScale, landOrdinary, unit2021Ordinary, unit2021Twenty]
    else .undetermined [fileScheme]

/-- Whether the person had not yet reached an age in whole years on 3 December 2024. -/
def notYet : Local → Nat → Bool :=
  fun l n =>
    2024 < l.born.year + n ||
      l.born.year + n == 2024 && l.born.month == 12 && 3 < l.born.day

/-- Whether a woman with a file open on 3 December 2024 did not yet have the requirements of some
rules under which it can have been begun, where Decreto-Ley 80/2023 gives another age. -/
def womenFileWaits : Local → Bool :=
  fun l =>
    if l.careerStart < 31 then false
    else if l.careerStart == 31 then notYet l 61
    else if l.careerStart < 42 then notYet l 62
    else notYet l 60 || l.fieldwork && notYet l (l.careerStart + 20) ||
      l.born.year < 1954 &&
        notYet l (if l.born.year < 1949 then l.careerStart + 15 else l.careerStart + womenAsked l)

/-- The same for a man. -/
def menFileWaits : Local → Bool :=
  fun l =>
    if l.careerStart < 36 then false
    else if l.careerStart == 36 then notYet l 66
    else if l.careerStart < 47 then notYet l 67
    else notYet l 65 || l.fieldwork && notYet l (l.careerStart + 20) ||
      l.born.year < 1949 &&
        notYet l (if l.born.year < 1944 then l.careerStart + 15 else l.careerStart + menAsked l)

/-- The woman's age with a file open on 3 December 2024, from that day. -/
def womenFileOpen : Local → Outcome Age :=
  fun l =>
    if womenFileWaits l then .undetermined [fileScheme, farmLater]
    else womenFile2021 l

/-- The man's age with a file open on 3 December 2024, from that day. -/
def menFileOpen : Local → Outcome Age :=
  fun l =>
    if menFileWaits l then .undetermined [fileScheme, farmLater]
    else menFile2021 l

/-- The military: the age and six months at which the last part of a year counts as a whole one. -/
def reachMilitary : Nat → Outcome Age :=
  fun n =>
    if n == 25 then .determined { years := 25, months := 6 } [militaryTypes, militaryFraction]
    else if n == 26 then .determined { years := 26, months := 6 } [militaryTypes, militaryFraction]
    else if n == 27 then .determined { years := 27, months := 6 } [militaryTypes, militaryFraction]
    else if n == 28 then .determined { years := 28, months := 6 } [militaryTypes, militaryFraction]
    else if n == 29 then .determined { years := 29, months := 6 } [militaryTypes, militaryFraction]
    else if n == 30 then .determined { years := 30, months := 6 } [militaryTypes, militaryFraction]
    else if n == 31 then .determined { years := 31, months := 6 } [militaryTypes, militaryFraction]
    else if n == 32 then .determined { years := 32, months := 6 } [militaryTypes, militaryFraction]
    else if n == 33 then .determined { years := 33, months := 6 } [militaryTypes, militaryFraction]
    else if n == 34 then .determined { years := 34, months := 6 } [militaryTypes, militaryFraction]
    else if n == 35 then .determined { years := 35, months := 6 } [militaryTypes, militaryFraction]
    else if n == 36 then .determined { years := 36, months := 6 } [militaryTypes, militaryFraction]
    else if n == 37 then .determined { years := 37, months := 6 } [militaryTypes, militaryFraction]
    else if n == 38 then .determined { years := 38, months := 6 } [militaryTypes, militaryFraction]
    else if n == 39 then .determined { years := 39, months := 6 } [militaryTypes, militaryFraction]
    else if n == 40 then .determined { years := 40, months := 6 } [militaryTypes, militaryFraction]
    else if n == 41 then .determined { years := 41, months := 6 } [militaryTypes, militaryFraction]
    else if n == 42 then .determined { years := 42, months := 6 } [militaryTypes, militaryFraction]
    else if n == 43 then .determined { years := 43, months := 6 } [militaryTypes, militaryFraction]
    else if n == 44 then .determined { years := 44, months := 6 } [militaryTypes, militaryFraction]
    else if n == 45 then .determined { years := 45, months := 6 } [militaryTypes, militaryFraction]
    else if n == 46 then .determined { years := 46, months := 6 } [militaryTypes, militaryFraction]
    else if n == 47 then .determined { years := 47, months := 6 } [militaryTypes, militaryFraction]
    else if n == 48 then .determined { years := 48, months := 6 } [militaryTypes, militaryFraction]
    else if n == 49 then .determined { years := 49, months := 6 } [militaryTypes, militaryFraction]
    else if n == 50 then .determined { years := 50, months := 6 } [militaryTypes, militaryFraction]
    else if n == 51 then .determined { years := 51, months := 6 } [militaryTypes, militaryFraction]
    else if n == 52 then .determined { years := 52, months := 6 } [militaryTypes, militaryFraction]
    else if n == 53 then .determined { years := 53, months := 6 } [militaryTypes, militaryFraction]
    else if n == 54 then .determined { years := 54, months := 6 } [militaryTypes, militaryFraction]
    else if n == 55 then .determined { years := 55, months := 6 } [militaryTypes, militaryFraction]
    else if n == 56 then .determined { years := 56, months := 6 } [militaryTypes, militaryFraction]
    else if n == 57 then .determined { years := 57, months := 6 } [militaryTypes, militaryFraction]
    else if n == 58 then .determined { years := 58, months := 6 } [militaryTypes, militaryFraction]
    else if n == 59 then .determined { years := 59, months := 6 } [militaryTypes, militaryFraction]
    else if n == 60 then .determined { years := 60, months := 6 } [militaryTypes, militaryFraction]
    else if n == 61 then .determined { years := 61, months := 6 } [militaryTypes, militaryFraction]
    else if n == 62 then .determined { years := 62, months := 6 } [militaryTypes, militaryFraction]
    else if n == 63 then .determined { years := 63, months := 6 } [militaryTypes, militaryFraction]
    else if n == 64 then .determined { years := 64, months := 6 } [militaryTypes, militaryFraction]
    else if n == 65 then .determined { years := 65, months := 6 } [militaryTypes, militaryFraction]
    else if n == 66 then .determined { years := 66, months := 6 } [militaryTypes, militaryFraction]
    else if n == 67 then .determined { years := 67, months := 6 } [militaryTypes, militaryFraction]
    else if n == 68 then .determined { years := 68, months := 6 } [militaryTypes, militaryFraction]
    else if n == 69 then .determined { years := 69, months := 6 } [militaryTypes, militaryFraction]
    else if n == 70 then .determined { years := 70, months := 6 } [militaryTypes, militaryFraction]
    else if n == 71 then .determined { years := 71, months := 6 } [militaryTypes, militaryFraction]
    else if n == 72 then .determined { years := 72, months := 6 } [militaryTypes, militaryFraction]
    else if n == 73 then .determined { years := 73, months := 6 } [militaryTypes, militaryFraction]
    else if n == 74 then .determined { years := 74, months := 6 } [militaryTypes, militaryFraction]
    else .undetermined [unwritten]

/-- The same for the Ministry of the Interior. -/
def reachInterior : Nat → Outcome Age :=
  fun n =>
    if n == 25 then .determined { years := 25, months := 6 } [interiorTypes, interiorFraction]
    else if n == 26 then .determined { years := 26, months := 6 } [interiorTypes, interiorFraction]
    else if n == 27 then .determined { years := 27, months := 6 } [interiorTypes, interiorFraction]
    else if n == 28 then .determined { years := 28, months := 6 } [interiorTypes, interiorFraction]
    else if n == 29 then .determined { years := 29, months := 6 } [interiorTypes, interiorFraction]
    else if n == 30 then .determined { years := 30, months := 6 } [interiorTypes, interiorFraction]
    else if n == 31 then .determined { years := 31, months := 6 } [interiorTypes, interiorFraction]
    else if n == 32 then .determined { years := 32, months := 6 } [interiorTypes, interiorFraction]
    else if n == 33 then .determined { years := 33, months := 6 } [interiorTypes, interiorFraction]
    else if n == 34 then .determined { years := 34, months := 6 } [interiorTypes, interiorFraction]
    else if n == 35 then .determined { years := 35, months := 6 } [interiorTypes, interiorFraction]
    else if n == 36 then .determined { years := 36, months := 6 } [interiorTypes, interiorFraction]
    else if n == 37 then .determined { years := 37, months := 6 } [interiorTypes, interiorFraction]
    else if n == 38 then .determined { years := 38, months := 6 } [interiorTypes, interiorFraction]
    else if n == 39 then .determined { years := 39, months := 6 } [interiorTypes, interiorFraction]
    else if n == 40 then .determined { years := 40, months := 6 } [interiorTypes, interiorFraction]
    else if n == 41 then .determined { years := 41, months := 6 } [interiorTypes, interiorFraction]
    else if n == 42 then .determined { years := 42, months := 6 } [interiorTypes, interiorFraction]
    else if n == 43 then .determined { years := 43, months := 6 } [interiorTypes, interiorFraction]
    else if n == 44 then .determined { years := 44, months := 6 } [interiorTypes, interiorFraction]
    else if n == 45 then .determined { years := 45, months := 6 } [interiorTypes, interiorFraction]
    else if n == 46 then .determined { years := 46, months := 6 } [interiorTypes, interiorFraction]
    else if n == 47 then .determined { years := 47, months := 6 } [interiorTypes, interiorFraction]
    else if n == 48 then .determined { years := 48, months := 6 } [interiorTypes, interiorFraction]
    else if n == 49 then .determined { years := 49, months := 6 } [interiorTypes, interiorFraction]
    else if n == 50 then .determined { years := 50, months := 6 } [interiorTypes, interiorFraction]
    else if n == 51 then .determined { years := 51, months := 6 } [interiorTypes, interiorFraction]
    else if n == 52 then .determined { years := 52, months := 6 } [interiorTypes, interiorFraction]
    else if n == 53 then .determined { years := 53, months := 6 } [interiorTypes, interiorFraction]
    else if n == 54 then .determined { years := 54, months := 6 } [interiorTypes, interiorFraction]
    else if n == 55 then .determined { years := 55, months := 6 } [interiorTypes, interiorFraction]
    else if n == 56 then .determined { years := 56, months := 6 } [interiorTypes, interiorFraction]
    else if n == 57 then .determined { years := 57, months := 6 } [interiorTypes, interiorFraction]
    else if n == 58 then .determined { years := 58, months := 6 } [interiorTypes, interiorFraction]
    else if n == 59 then .determined { years := 59, months := 6 } [interiorTypes, interiorFraction]
    else if n == 60 then .determined { years := 60, months := 6 } [interiorTypes, interiorFraction]
    else if n == 61 then .determined { years := 61, months := 6 } [interiorTypes, interiorFraction]
    else if n == 62 then .determined { years := 62, months := 6 } [interiorTypes, interiorFraction]
    else if n == 63 then .determined { years := 63, months := 6 } [interiorTypes, interiorFraction]
    else if n == 64 then .determined { years := 64, months := 6 } [interiorTypes, interiorFraction]
    else if n == 65 then .determined { years := 65, months := 6 } [interiorTypes, interiorFraction]
    else if n == 66 then .determined { years := 66, months := 6 } [interiorTypes, interiorFraction]
    else if n == 67 then .determined { years := 67, months := 6 } [interiorTypes, interiorFraction]
    else if n == 68 then .determined { years := 68, months := 6 } [interiorTypes, interiorFraction]
    else if n == 69 then .determined { years := 69, months := 6 } [interiorTypes, interiorFraction]
    else if n == 70 then .determined { years := 70, months := 6 } [interiorTypes, interiorFraction]
    else if n == 71 then .determined { years := 71, months := 6 } [interiorTypes, interiorFraction]
    else if n == 72 then .determined { years := 72, months := 6 } [interiorTypes, interiorFraction]
    else if n == 73 then .determined { years := 73, months := 6 } [interiorTypes, interiorFraction]
    else if n == 74 then .determined { years := 74, months := 6 } [interiorTypes, interiorFraction]
    else .undetermined [unwritten]

/-- The age at which an athlete has thirty years of service. -/
def reachAthlete : Nat → Outcome Age :=
  fun n =>
    if n == 25 then .determined { years := 25 } [athleteYears]
    else if n == 26 then .determined { years := 26 } [athleteYears]
    else if n == 27 then .determined { years := 27 } [athleteYears]
    else if n == 28 then .determined { years := 28 } [athleteYears]
    else if n == 29 then .determined { years := 29 } [athleteYears]
    else if n == 30 then .determined { years := 30 } [athleteYears]
    else if n == 31 then .determined { years := 31 } [athleteYears]
    else if n == 32 then .determined { years := 32 } [athleteYears]
    else if n == 33 then .determined { years := 33 } [athleteYears]
    else if n == 34 then .determined { years := 34 } [athleteYears]
    else if n == 35 then .determined { years := 35 } [athleteYears]
    else if n == 36 then .determined { years := 36 } [athleteYears]
    else if n == 37 then .determined { years := 37 } [athleteYears]
    else if n == 38 then .determined { years := 38 } [athleteYears]
    else if n == 39 then .determined { years := 39 } [athleteYears]
    else if n == 40 then .determined { years := 40 } [athleteYears]
    else if n == 41 then .determined { years := 41 } [athleteYears]
    else if n == 42 then .determined { years := 42 } [athleteYears]
    else if n == 43 then .determined { years := 43 } [athleteYears]
    else if n == 44 then .determined { years := 44 } [athleteYears]
    else if n == 45 then .determined { years := 45 } [athleteYears]
    else if n == 46 then .determined { years := 46 } [athleteYears]
    else if n == 47 then .determined { years := 47 } [athleteYears]
    else if n == 48 then .determined { years := 48 } [athleteYears]
    else if n == 49 then .determined { years := 49 } [athleteYears]
    else if n == 50 then .determined { years := 50 } [athleteYears]
    else if n == 51 then .determined { years := 51 } [athleteYears]
    else if n == 52 then .determined { years := 52 } [athleteYears]
    else if n == 53 then .determined { years := 53 } [athleteYears]
    else if n == 54 then .determined { years := 54 } [athleteYears]
    else if n == 55 then .determined { years := 55 } [athleteYears]
    else if n == 56 then .determined { years := 56 } [athleteYears]
    else if n == 57 then .determined { years := 57 } [athleteYears]
    else if n == 58 then .determined { years := 58 } [athleteYears]
    else if n == 59 then .determined { years := 59 } [athleteYears]
    else if n == 60 then .determined { years := 60 } [athleteYears]
    else if n == 61 then .determined { years := 61 } [athleteYears]
    else if n == 62 then .determined { years := 62 } [athleteYears]
    else if n == 63 then .determined { years := 63 } [athleteYears]
    else if n == 64 then .determined { years := 64 } [athleteYears]
    else .undetermined [unwritten]

/-- The woman's age in the military: twenty-five years of active service at any age, or the
pension by age of civilian workers if it comes first. -/
def womenMilitary : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then reachMilitary (l.careerStart + 24)
    else womenAge l

/-- The woman's age when discharged from the military against their will: twenty years of active
service from 40, or twenty-five. -/
def womenDischarged : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 16 then reachMilitary (l.careerStart + 24)
    else if l.careerStart < 21 then .determined { years := 40 } [militaryTypes, militaryFraction]
    else if 40 < l.careerStart && l.born.year < 1954 then womenAge l
    else reachMilitary (l.careerStart + 19)

/-- The woman's age as a pilot or in the crew of a submarine, when discharged against their will:
twenty years of active service at any age. -/
def womenPilot : Local → Outcome Age :=
  fun l =>
    if 40 < l.careerStart && l.born.year < 1954 then womenAge l
    else reachMilitary (l.careerStart + 19)

/-- The woman's age in the military with civilian years: thirty years in all, or the pension
by age of civilian workers if it comes first. -/
def womenCombined : Local → Outcome Age :=
  fun l =>
    if 30 < l.careerStart || l.careerStart == 26 && l.born.year < 1955 ||
        26 < l.careerStart && l.born.year < 1930 + l.careerStart then
      womenAge l
    else reachMilitary (l.careerStart + 29)

/-- The woman's age in the Ministry of the Interior: twenty-five years of active service at any
age, or twenty natural years from 60. -/
def womenInterior : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then reachInterior (l.careerStart + 24)
    else if l.careerStart < 41 then .determined { years := 60 } [interiorTypes]
    else if 40 < l.careerStart && l.born.year < 1954 then womenAge l
    else .undetermined [naturalYears]

/-- The woman's age when the Ministry of the Interior ends the service for a cause of article 16,
item 2: twenty years from 45, or twenty-five. -/
def womenRemoved : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 21 then reachInterior (l.careerStart + 24)
    else if l.careerStart < 26 then .determined { years := 45 } [interiorTypes, interiorFraction]
    else if 40 < l.careerStart && l.born.year < 1954 then womenAge l
    else reachInterior (l.careerStart + 19)

/-- The woman's age in the Ministry of the Interior with civilian years: thirty years in all, or the
pension by age of the general law if it comes first. -/
def womenJoined : Local → Outcome Age :=
  fun l =>
    if 30 < l.careerStart || l.careerStart == 26 && l.born.year < 1955 ||
        26 < l.careerStart && l.born.year < 1930 + l.careerStart then
      womenAge l
    else reachInterior (l.careerStart + 29)

/-- The woman's age as an athlete: thirty years of service at any age, or the pension by age of the
general law if it comes first. -/
def womenAthlete : Local → Outcome Age :=
  fun l =>
    if 29 < l.careerStart ||
        l.careerStart == 26 && l.born.year < 1956 ||
        26 < l.careerStart && l.born.year < 1931 + l.careerStart then
      womenAge l
    else reachAthlete (l.careerStart + 30)

/-- The man's age in the military: twenty-five years of active service at any age, or the
pension by age of civilian workers if it comes first. -/
def menMilitary : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 41 then reachMilitary (l.careerStart + 24)
    else menAge l

/-- The man's age when discharged from the military against their will: twenty years of active
service from 40, or twenty-five. -/
def menDischarged : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 16 then reachMilitary (l.careerStart + 24)
    else if l.careerStart < 21 then .determined { years := 40 } [militaryTypes, militaryFraction]
    else if 45 < l.careerStart && l.born.year < 1949 then menAge l
    else reachMilitary (l.careerStart + 19)

/-- The man's age as a pilot or in the crew of a submarine, when discharged against their will:
twenty years of active service at any age. -/
def menPilot : Local → Outcome Age :=
  fun l =>
    if 45 < l.careerStart && l.born.year < 1949 then menAge l
    else reachMilitary (l.careerStart + 19)

/-- The man's age in the military with civilian years: thirty years in all, or the pension
by age of civilian workers if it comes first. -/
def menCombined : Local → Outcome Age :=
  fun l =>
    if 35 < l.careerStart || l.careerStart == 31 && l.born.year < 1950 ||
        31 < l.careerStart && l.born.year < 1920 + l.careerStart then
      menAge l
    else reachMilitary (l.careerStart + 29)

/-- The man's age in the Ministry of the Interior: twenty-five years of active service at any
age, or twenty natural years from 60. -/
def menInterior : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then reachInterior (l.careerStart + 24)
    else if l.careerStart < 41 then .determined { years := 60 } [interiorTypes]
    else if 45 < l.careerStart && l.born.year < 1949 then menAge l
    else .undetermined [naturalYears]

/-- The man's age when the Ministry of the Interior ends the service for a cause of article 16,
item 2: twenty years from 45, or twenty-five. -/
def menRemoved : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 21 then reachInterior (l.careerStart + 24)
    else if l.careerStart < 26 then .determined { years := 45 } [interiorTypes, interiorFraction]
    else if 45 < l.careerStart && l.born.year < 1949 then menAge l
    else reachInterior (l.careerStart + 19)

/-- The man's age in the Ministry of the Interior with civilian years: thirty years in all, or the
pension by age of the general law if it comes first. -/
def menJoined : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then reachInterior (l.careerStart + 29)
    else if 44 < l.careerStart ||
        l.careerStart < 36 && l.born.le { year := 1949, month := 1, day := 22 } then
      menAge l
    else .undetermined [interiorActive]

/-- The man's age as an athlete: thirty years of service at any age, or the pension by age of the
general law if it comes first. -/
def menAthlete : Local → Outcome Age :=
  fun l =>
    if 34 < l.careerStart ||
        l.careerStart == 31 && l.born.year < 1951 ||
        31 < l.careerStart && l.born.year < 1921 + l.careerStart then
      menAge l
    else reachAthlete (l.careerStart + 30)

/-- The woman's age in a cooperative under Decreto-Ley 217/2001: twenty-five years from 55, or
fifteen from 60. -/
def womenCoop2001 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 55 } [coop2001Ordinary]
    else if l.careerStart < 35 then reachCoop2001 (l.careerStart + 25)
    else if l.careerStart < 46 then .determined { years := 60 } [coop2001Twenty]
    else if l.standing == .cooperativeFounder then .determined { years := 60 } [coop2001Founder]
    else if l.standing == .cooperativeElder then
      .determined { years := 60 } [coop2001Elder, coop2001Founder]
    else reachFifteen (l.careerStart + 15)

/-- Whether the woman has the age and the twenty-five years of service before 29 December 2010. -/
def womenWaits : Local → Bool :=
  fun l =>
    if l.careerStart < 31 then l.born.le { year := 1955, month := 12, day := 28 }
    else l.born.year + l.careerStart < 1985 ||
      l.born.year + l.careerStart == 1985 && (l.born.month < 12 || l.born.day < 29)

/-- Whether the woman has them in the year after that, from 29 December 2010 to 28 December 2011, or
before. -/
def womenFirstYear : Local → Bool :=
  fun l =>
    if l.careerStart < 31 then l.born.le { year := 1956, month := 12, day := 28 }
    else l.born.year + l.careerStart < 1986 ||
      l.born.year + l.careerStart == 1986 && (l.born.month < 12 || l.born.day < 29)

/-- The woman's age with land for tobacco, coffee or cocoa under Decreto-Ley 247/2007: twenty-five
years from 55. -/
def womenLand2007 : Local → Outcome Age :=
  fun l =>
    if womenWaits l then .undetermined [landYears]
    else if womenFirstYear l then .undetermined [landFirstYear]
    else if l.careerStart < 31 then
      .determined { years := 55 } [land2007Who, land2007Ordinary]
    else reachLand2007 (l.careerStart + 25)

/-- The woman's age as a creator under Decreto-Ley 270/2010: thirty years from 60. -/
def womenCreator2010 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 31 then .determined { years := 60 } [creators2010]
    else .undetermined [creatorsLate]

/-- The man's age in a cooperative under Decreto-Ley 217/2001: twenty-five years from 60, or
fifteen from 65. -/
def menCoop2001 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 60 } [coop2001Ordinary]
    else if l.careerStart < 40 then reachCoop2001 (l.careerStart + 25)
    else if l.careerStart < 51 then .determined { years := 65 } [coop2001Twenty]
    else if l.standing == .cooperativeFounder then .determined { years := 65 } [coop2001Founder]
    else if l.standing == .cooperativeElder then
      .determined { years := 65 } [coop2001Elder, coop2001Founder]
    else reachFifteen (l.careerStart + 15)

/-- Whether the man has the age and the twenty-five years of service before 29 December 2010. -/
def menWaits : Local → Bool :=
  fun l =>
    if l.careerStart < 36 then l.born.le { year := 1950, month := 12, day := 28 }
    else l.born.year + l.careerStart < 1985 ||
      l.born.year + l.careerStart == 1985 && (l.born.month < 12 || l.born.day < 29)

/-- Whether the man has them in the year after that, from 29 December 2010 to 28 December 2011, or
before. -/
def menFirstYear : Local → Bool :=
  fun l =>
    if l.careerStart < 36 then l.born.le { year := 1951, month := 12, day := 28 }
    else l.born.year + l.careerStart < 1986 ||
      l.born.year + l.careerStart == 1986 && (l.born.month < 12 || l.born.day < 29)

/-- The man's age with land for tobacco, coffee or cocoa under Decreto-Ley 247/2007: twenty-five
years from 60. -/
def menLand2007 : Local → Outcome Age :=
  fun l =>
    if menWaits l then .undetermined [landYears]
    else if menFirstYear l then .undetermined [landFirstYear]
    else if l.careerStart < 36 then
      .determined { years := 60 } [land2007Who, land2007Ordinary]
    else reachLand2007 (l.careerStart + 25)

/-- The man's age as a creator under Decreto-Ley 270/2010: thirty years from 65. -/
def menCreator2010 : Local → Outcome Age :=
  fun l =>
    if l.careerStart < 36 then .determined { years := 65 } [creators2010]
    else .undetermined [creatorsLate]

/-- The woman's age as a salaried artist of an activity of article 71 of Decreto-Ley 270/2010. -/
def womenSenior2010 : Local → Outcome Age :=
  fun l =>
    if womenEarly l || l.work == .figurant && 40 < l.careerStart then
      reachSeniority2010 (l.careerStart + seniorYears l)
    else womenAge l

/-- The man's age as a salaried artist of an activity of article 71 of Decreto-Ley 270/2010. -/
def menSenior2010 : Local → Outcome Age :=
  fun l =>
    if l.work == .figurant && l.careerStart < 45 then .undetermined [figurantMan2010]
    else if menEarly l && l.work != .figurant then
      reachSeniority2010 (l.careerStart + seniorYears l)
    else menAge l

/-- From the regulation: a career from 31 to 40, too late for the years of the ordinary pension at
the scale's age for a woman, and from 36 for a man. -/
def lateStart : Exception Local Answer :=
  { name := "late-start"
    summary := "A worker in Category I who has paid in since 31 to 40: the age with the years of \
      service of the scale, or the extraordinary pension at 60 for a woman and 65 for a man."
    basis := [womenScale, menScale, acquired, ordinary, extraordinary]
    applies := fun _ l =>
      l.work == .normal && 30 < l.careerStart && l.careerStart < 41 &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined
        { women :=
            if l.careerStart == 31 then women31.outcome l.born
            else if l.careerStart == 32 then women32.outcome l.born
            else if l.careerStart == 33 then women33.outcome l.born
            else if l.careerStart == 34 then women34.outcome l.born
            else .determined { years := 60 } [extraordinary]
          men :=
            if l.careerStart == 36 then men36.outcome l.born
            else if l.careerStart == 37 then men37.outcome l.born
            else if l.careerStart == 38 then men38.outcome l.born
            else if l.careerStart == 39 then men39.outcome l.born
            else if l.careerStart == 40 then .determined { years := 65 } [extraordinary]
            else men.outcome l.born }
        [womenScale, menScale, acquired, ordinary, extraordinary] }

/-- From the regulation: a career from 41 or later, with too few years of service at 60. -/
def shortCareer : Exception Local Answer :=
  { name := "short-career"
    summary := "A worker in Category I who has paid in since 41 or later: a woman reaches the \
      years of the extraordinary pension at 60 or after, and from 46 a man at 65 or after."
    basis :=
      [extraordinary, yearsScale]
    applies := fun _ l =>
      l.work == .normal && 40 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenTwenty l, men := menTwenty l }
        [extraordinary, yearsScale] }

/-- From the regulation: heavy work, by year of birth. -/
def heavyCareer : Exception Local Answer :=
  { name := "category-ii"
    summary := "A worker in Category II, heavy work, who has paid in since 25 or before."
    basis := [heavy, womenHeavyScale, menHeavyScale, heavyShare, acquired]
    applies := fun _ l =>
      l.work == .heavy && l.careerStart < 26 &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined
        { women :=
            if l.born.year < 1959 then .undetermined [earlierHeavy]
            else womenHeavy.outcome l.born
          men :=
            if l.born.year < 1954 then .undetermined [earlierHeavy]
            else menHeavy.outcome l.born }
        [heavy, womenHeavyScale, menHeavyScale, heavyShare] }

/-- From the regulation: heavy work, with a career from 26 or later. -/
def heavyLate : Exception Local Answer :=
  { name := "category-ii-late-start"
    summary := "A worker in Category II, heavy work, who has paid in since 26 or later: the age \
      with the years of service of the scale, or the extraordinary pension at 60 for a woman and \
      65 for a man, or after."
    basis :=
      [heavy, womenHeavyScale, menHeavyScale, heavyShare, acquired, extraordinary, yearsScale]
    applies := fun _ l =>
      l.work == .heavy && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenHeavyAge l, men := menHeavyAge l }
        [heavy, womenHeavyScale, menHeavyScale, heavyShare, acquired, extraordinary, yearsScale] }

/-- Before the regulation: a career from 31 to 40. -/
def lateStart2009 : Exception Local Answer :=
  { name := "late-start"
    summary := "A worker in Category I who has paid in since 31 to 40: the extraordinary pension \
      at 60 for a woman and 65 for a man, or an earlier age by the gradual rise."
    basis := [extraordinary, ordinary, acquired, gradual, gradualRules, regulator]
    applies := fun _ l =>
      l.work == .normal && 30 < l.careerStart && l.careerStart < 41 &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined
        { women :=
            if 34 < l.careerStart || !(l.born.le { year := 1961, month := 1, day := 21 }) then
              .determined { years := 60 } [extraordinary]
            else if 1953 < l.born.year then
              .delegated (.body .cabinet) [gradual, gradualRules, regulator]
            else if l.careerStart == 31 then women31.outcome l.born
            else if l.careerStart == 32 then women32.outcome l.born
            else if l.careerStart == 33 then women33.outcome l.born
            else women34.outcome l.born
          men :=
            if l.careerStart == 40 || !(l.born.le { year := 1956, month := 1, day := 21 }) then
              .determined { years := 65 } [ordinary, extraordinary]
            else if l.careerStart < 36 then
              if l.born.le { year := 1949, month := 1, day := 22 } then men.outcome l.born
              else .delegated (.body .cabinet) [gradual, gradualRules, regulator]
            else if 1948 < l.born.year then
              .delegated (.body .cabinet) [gradual, gradualRules, regulator]
            else if l.careerStart == 36 then men36.outcome l.born
            else if l.careerStart == 37 then men37.outcome l.born
            else if l.careerStart == 38 then men38.outcome l.born
            else men39.outcome l.born }
        [extraordinary, ordinary, acquired, gradual, gradualRules, regulator] }

/-- Before the regulation: a career from 41 or later. Who reaches 60, a woman, or 65, a man, after
the law's first five years needs twenty years of service; for the others the regulation was to set
the years. -/
def shortCareer2009 : Exception Local Answer :=
  { name := "short-career"
    summary := "A worker in Category I who has paid in since 41 or later: a woman reaches the \
      years of the extraordinary pension after 60, and from 46 a man after 65."
    basis := [extraordinary, gradualYears, regulator]
    applies := fun _ l =>
      l.work == .normal && 40 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenTwenty2009 l, men := menTwenty2009 l }
        [extraordinary, gradualYears, regulator] }

/-- Before the regulation: heavy work. The rise is of five years at most, so nobody whom it could
reach turns 50, a woman, or 55, a man, after its seven years. -/
def heavyCareer2009 : Exception Local Answer :=
  { name := "category-ii"
    summary := "A worker in Category II, heavy work, who has paid in since 25 or before."
    basis := [heavy, gradual]
    applies := fun _ l =>
      l.work == .heavy && l.careerStart < 26 &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined
        { women :=
            if l.born.le { year := 1966, month := 1, day := 21 } then .undetermined [heavyRise]
            else .determined { years := 55 } [heavy]
          men :=
            if l.born.le { year := 1961, month := 1, day := 21 } then .undetermined [heavyRise]
            else .determined { years := 60 } [heavy] }
        [heavy, gradual] }

/-- Before the regulation: heavy work, with a career from 26 or later. -/
def heavyLate2009 : Exception Local Answer :=
  { name := "category-ii-late-start"
    summary := "A worker in Category II, heavy work, who has paid in since 26 or later: a woman \
      has fewer than thirty years of service at 55, and from 31 a man has fewer at 60."
    basis :=
      [heavy, gradual, acquired, extraordinary, gradualYears, regulator]
    applies := fun _ l =>
      l.work == .heavy && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenHeavy2009 l, men := menHeavy2009 l }
        [heavy, gradual, acquired, extraordinary, gradualYears, regulator] }

/-- Until 24 November 2026: the special schemes. -/
def special2009 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom a special scheme protects that has no branch of its own here and \
      whose legislation the text mirror does not hold."
    basis := [schemes2009]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

/-- From 25 November 2026: the special schemes. -/
def special2026 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom a special scheme protects that has no branch of its own here and \
      whose legislation the text mirror does not hold."
    basis := [schemes2026]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

/-- Until 30 September 2012: the members of cooperatives. -/
def coopFirst : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis :=
      [schemes2009, coop2001Ordinary, coop2001Twenty, coop2001Founder, coop2001Elder,
       coop2001Choice]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder ||
        l.standing == .cooperativeElder)
    outcome := fun _ l =>
      .determined { women := womenCoop2001 l, men := menCoop2001 l }
        [schemes2009, coop2001Ordinary, coop2001Twenty, coop2001Founder, coop2001Elder,
         coop2001Choice] }

/-- From 1 October 2012 to 2 December 2024: the members of cooperatives. -/
def coopMember : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis :=
      [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
       menScale, yearsScale]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder ||
        l.standing == .cooperativeElder)
    outcome := fun _ l =>
      .determined { women := womenCoop l, men := menCoop l }
        [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
         menScale, yearsScale] }

/-- Until 30 September 2012: the holders of land for tobacco, coffee or cocoa. -/
def landFirst : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct for tobacco, coffee or cocoa, or a relative who \
      works it and is entered with the holder."
    basis :=
      [land2007Who, land2007Join, land2007Ordinary]
    applies := fun _ l =>
      l.standing == .tobaccoHolder
    outcome := fun _ l =>
      .determined { women := womenLand2007 l, men := menLand2007 l }
        [land2007Who, land2007Join, land2007Ordinary] }

/-- Until 30 September 2012: the holders of land for other crops. -/
def landOtherCrops : Exception Local Answer :=
  { name := "land-for-other-crops"
    summary := "A holder of land in usufruct for crops or activities other than tobacco, coffee \
      and cocoa, or a relative who works it and is entered with the holder."
    basis := [schemes2009, land2007Others]
    applies := fun _ l =>
      l.standing == .landHolder
    outcome := fun _ _ => .undetermined [landOthers] }

/-- From 1 October 2012 to 2 December 2024: the holders of land in usufruct. -/
def landUser : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct, or a relative who works it and is entered with the \
      holder."
    basis :=
      [landOrdinary, landTwenty]
    applies := fun _ l =>
      (l.standing == .landHolder || l.standing == .tobaccoHolder)
    outcome := fun _ l =>
      .determined { women := womenLand l, men := menLand l }
        [landOrdinary, landTwenty] }

/-- Until 3 February 2010: the creators of plastic and applied arts, under Decreto 259/1998. -/
def plasticFirst : Exception Local Answer :=
  { name := "plastic-artist"
    summary := "A creator of plastic or applied arts in the special scheme of those creators."
    basis := [schemes2009, plasticWho, plasticJoin, plasticOrdinary, plasticRest, extraordinary]
    applies := fun _ l =>
      l.standing == .plasticArtist
    outcome := fun _ l =>
      .determined { women := womenPlastic l, men := menPlastic l }
        [schemes2009, plasticWho, plasticJoin, plasticOrdinary, plasticRest, extraordinary] }

/-- Until 3 February 2010: the other creators and artists of a special scheme. -/
def artistFirst : Exception Local Answer :=
  { name := "artist-scheme"
    summary := "A creator of music, literature or audiovisual works, an artist or a member of the \
      support staff, in a special scheme."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .artist || l.standing == .performer)
    outcome := fun _ _ => .undetermined [artistsBefore] }

/-- From 4 February 2010 to 6 October 2013: the creators of the special scheme. -/
def creators2010Scheme : Exception Local Answer :=
  { name := "artist-scheme"
    summary := "A creator of plastic or applied arts, music, literature or audiovisual works in \
      the special scheme of creators."
    basis :=
      [creators2010Who, creators2010, creators2010Rest, extraordinary]
    applies := fun _ l =>
      l.standing == .artist || l.standing == .plasticArtist
    outcome := fun _ l =>
      .determined { women := womenCreator2010 l, men := menCreator2010 l }
        [creators2010Who, creators2010, creators2010Rest, extraordinary] }

/-- From 4 February 2010 to 6 October 2013: other artists who are not salaried. -/
def performerFirst : Exception Local Answer :=
  { name := "independent-artist"
    summary := "An artist or a member of the support staff who is neither a salaried worker nor a \
      creator."
    basis := [schemes2009, creators2010Who]
    applies := fun _ l =>
      l.standing == .performer
    outcome := fun _ _ => .undetermined [performersBefore] }

/-- From 7 October 2013: the creators and artists of the special scheme. -/
def artistScheme : Exception Local Answer :=
  { name := "artist-scheme"
    summary := "A creator, artist or member of the support staff in the special scheme of \
      artists, in work that article 77 of Decreto-Ley 312/2013 does not name."
    basis :=
      [artistOrdinary, artistTwenty]
    applies := fun _ l =>
      (l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer) &&
        (l.work == .normal || l.work == .heavy)
    outcome := fun _ l =>
      .determined { women := womenArtist l, men := menArtist l }
        [artistOrdinary, artistTwenty] }

/-- Until 3 February 2010: the salaried artists whom the later decree-laws name. -/
def seniorityFirst : Exception Local Answer :=
  { name := "artist-seniority"
    summary := "A salaried artist of an activity that article 71 of Decreto-Ley 270/2010 was to \
      name."
    basis := [schemes2009]
    applies := fun _ l =>
      l.work != .normal && l.work != .heavy &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ _ => .undetermined [artistsBefore] }

/-- From 4 February 2010 to 6 October 2013: salaried artists, by years of service at any age. -/
def seniority2010Scheme : Exception Local Answer :=
  { name := "artist-seniority"
    summary := "A salaried artist of an activity that article 71 of Decreto-Ley 270/2010 names, \
      such as a dancer, a singer or an actor."
    basis :=
      [artists2010, seniority2010, ordinary, extraordinary, womenScale, menScale, yearsScale]
    applies := fun _ l =>
      l.work != .normal && l.work != .heavy &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenSenior2010 l, men := menSenior2010 l }
        [artists2010, seniority2010, ordinary, extraordinary, womenScale, menScale, yearsScale] }

/-- From 7 October 2013: the artists with a pension by years of service, whatever the age. -/
def artistSeniority : Exception Local Answer :=
  { name := "artist-seniority"
    summary := "An artist of an activity that article 77 of Decreto-Ley 312/2013 names, such as a \
      dancer, a singer or an actor, a salaried worker or not."
    basis :=
      [artists, seniority, artistOrdinary, artistTwenty, ordinary, extraordinary, womenScale,
       menScale, yearsScale]
    applies := fun _ l =>
      l.work != .normal && l.work != .heavy &&
        (l.standing == .artist || l.standing == .plasticArtist || l.standing == .performer ||
          l.standing == .common ||
          l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenSenior l, men := menSenior l }
        [artists, seniority, artistOrdinary, artistTwenty, ordinary, extraordinary, womenScale,
         menScale, yearsScale] }

/-- Until 30 September 2010: the self-employed. -/
def selfFirst : Exception Local Answer :=
  { name := "self-employed"
    summary := "A self-employed worker, a trabajador por cuenta propia."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .selfEmployed
    outcome := fun _ _ => .undetermined [selfBefore] }

/-- From 1 October 2010 to 17 September 2021: the self-employed. -/
def selfScheme : Exception Local Answer :=
  { name := "self-employed"
    summary := "A self-employed worker, a trabajador por cuenta propia."
    basis :=
      [selfWho, selfOrdinary, selfTwenty]
    applies := fun _ l =>
      l.standing == .selfEmployed
    outcome := fun _ l =>
      .determined { women := womenSelf l, men := menSelf l }
        [selfWho, selfOrdinary, selfTwenty] }

/-- Until 10 December 2012: the members of non-agricultural cooperatives. -/
def partnerFirst : Exception Local Answer :=
  { name := "non-farm-cooperative"
    summary := "A member of a non-agricultural cooperative."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .cooperativePartner
    outcome := fun _ _ => .undetermined [partnerBefore] }

/-- From 11 December 2012 to 17 September 2021: the members of non-agricultural cooperatives. -/
def partnerScheme : Exception Local Answer :=
  { name := "non-farm-cooperative"
    summary := "A member of a non-agricultural cooperative."
    basis :=
      [partnerWho, partnerOrdinary, partnerTwenty]
    applies := fun _ l =>
      l.standing == .cooperativePartner
    outcome := fun _ l =>
      .determined { women := womenPartner l, men := menPartner l }
        [partnerWho, partnerOrdinary, partnerTwenty] }

/-- Until 17 September 2021: the partners of private companies. -/
def companyFirst : Exception Local Answer :=
  { name := "company-partner"
    summary := "A partner of a private company."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .companyPartner || l.standing == .largePartner)
    outcome := fun _ l =>
      if l.standing == .largePartner then .undetermined [largeBefore]
      else .undetermined [companyBefore] }

/-- From 18 September 2021 to 24 November 2026: the partners of larger private companies. -/
def largeFirst : Exception Local Answer :=
  { name := "company-partner"
    summary := "A partner of a private company with more than one hundred workers."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .largePartner
    outcome := fun _ _ => .undetermined [largeBefore] }

/-- Until 10 November 2022: the holders of local development projects. -/
def projectFirst : Exception Local Answer :=
  { name := "local-project"
    summary := "The holder of a local development project."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .projectHolder
    outcome := fun _ _ => .undetermined [projectBefore] }

/-- From 18 September 2021 to 17 September 2024: the private sector, in one scheme. -/
def private2021 : Exception Local Answer :=
  { name := "private-sector"
    summary := "A self-employed worker, a member of a non-agricultural cooperative or a partner \
      of a private micro, small or medium-sized company."
    basis :=
      [private2021Who, private2021Ordinary, private2021Twenty]
    applies := fun _ l =>
      (l.standing == .selfEmployed || l.standing == .cooperativePartner ||
        l.standing == .companyPartner)
    outcome := fun _ l =>
      .determined { women := womenPrivate2021 l, men := menPrivate2021 l }
        [private2021Who, private2021Ordinary, private2021Twenty] }

/-- From 18 September 2024 to 24 November 2026: the private sector, in one scheme. -/
def private2024 : Exception Local Answer :=
  { name := "private-sector"
    summary := "A self-employed worker, a member of a non-agricultural cooperative or a partner \
      of a private micro, small or medium-sized company, or the holder of a local development \
      project."
    basis :=
      [privateWho, privateOrdinary, privateTwenty]
    applies := fun _ l =>
      (l.standing == .selfEmployed || l.standing == .cooperativePartner ||
        l.standing == .companyPartner || l.standing == .projectHolder)
    outcome := fun _ l =>
      .determined { women := womenPrivate l, men := menPrivate l }
        [privateWho, privateOrdinary, privateTwenty] }

/-- From 25 November 2026: the private sector, in one scheme. -/
def private2026 : Exception Local Answer :=
  { name := "private-sector"
    summary := "A self-employed worker, a member of a non-agricultural cooperative, a partner of \
      a private company, or the holder of a local development project."
    basis :=
      [private2026Who, privateOrdinary, privateTwenty]
    applies := fun _ l =>
      (l.standing == .selfEmployed || l.standing == .cooperativePartner ||
        l.standing == .companyPartner || l.standing == .largePartner ||
        l.standing == .projectHolder)
    outcome := fun _ l =>
      .determined { women := womenPrivate l, men := menPrivate l }
        [private2026Who, privateOrdinary, privateTwenty] }

/-- From 11 November 2022 to 17 September 2024: these holders, by the rules of the self-employed. -/
def projectScheme : Exception Local Answer :=
  { name := "local-project"
    summary := "The holder of a local development project."
    basis :=
      [projectWho, private2021Ordinary, private2021Twenty]
    applies := fun _ l =>
      l.standing == .projectHolder
    outcome := fun _ l =>
      .determined { women := womenPrivate2021 l, men := menPrivate2021 l }
        [projectWho, private2021Ordinary, private2021Twenty] }

/-- Until 9 December 2021: the creators in social communication. -/
def creatorFirst : Exception Local Answer :=
  { name := "communication-creator"
    summary := "A creator in social communication, a creativo en la esfera de la comunicación \
      social."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .communicator
    outcome := fun _ _ => .undetermined [creatorBefore] }

/-- From 10 December 2021: the creators in social communication, by the rules on artists. -/
def creatorScheme : Exception Local Answer :=
  { name := "communication-creator"
    summary := "A creator in social communication, a creativo en la esfera de la comunicación \
      social."
    basis :=
      [creatorWho, creatorRule, artistOrdinary, artistTwenty]
    applies := fun _ l =>
      l.standing == .communicator
    outcome := fun _ l =>
      .determined { women := womenArtist l, men := menArtist l }
        [creatorWho, creatorRule, artistOrdinary, artistTwenty] }

/-- Until 16 August 2023: the representatives of foreign commercial offices. -/
def officeFirst : Exception Local Answer :=
  { name := "office-representative"
    summary := "A Cuban who represents a foreign commercial office in Cuba, in the special \
      scheme."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .representative
    outcome := fun _ _ => .undetermined [officeBefore] }

/-- From 17 August 2023 to 24 November 2026: the representatives of foreign commercial offices. -/
def officeScheme : Exception Local Answer :=
  { name := "office-representative"
    summary := "A Cuban who represents a foreign commercial office in Cuba, in the special \
      scheme."
    basis :=
      [officeWho, officeOrdinary, officeTwenty, officeRise]
    applies := fun _ l =>
      l.standing == .representative
    outcome := fun _ l =>
      .determined { women := womenOffice l, men := menOffice l }
        [officeWho, officeOrdinary, officeTwenty, officeRise] }

/-- From 25 November 2026: the representatives of foreign commercial offices. -/
def officeScheme2026 : Exception Local Answer :=
  { name := "office-representative"
    summary := "A Cuban who represents a foreign commercial office in Cuba, in the special \
      scheme."
    basis :=
      [office2026Who, officeOrdinary, officeTwenty, officeRise]
    applies := fun _ l =>
      l.standing == .representative
    outcome := fun _ l =>
      .determined { women := womenOffice l, men := menOffice l }
        [office2026Who, officeOrdinary, officeTwenty, officeRise] }

/-- Until 15 December 2025: those who contract individually to work abroad. -/
def abroadFirst : Exception Local Answer :=
  { name := "work-abroad"
    summary := "A worker who lives in Cuba and contracts individually to work abroad, in the \
      special scheme."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .contractor
    outcome := fun _ _ => .undetermined [abroadBefore] }

/-- From 16 December 2025 to 24 November 2026: those who contract individually to work abroad. -/
def abroadScheme : Exception Local Answer :=
  { name := "work-abroad"
    summary := "A worker who lives in Cuba and contracts individually to work abroad, in the \
      special scheme."
    basis :=
      [abroadWho, abroadOrdinary, abroadTwenty]
    applies := fun _ l =>
      l.standing == .contractor
    outcome := fun _ l =>
      .determined { women := womenAbroad l, men := menAbroad l }
        [abroadWho, abroadOrdinary, abroadTwenty] }

/-- From 25 November 2026: those who contract individually to work abroad. -/
def abroadScheme2026 : Exception Local Answer :=
  { name := "work-abroad"
    summary := "A worker who lives in Cuba and contracts individually to work abroad, in the \
      special scheme."
    basis :=
      [abroad2026Who, abroadOrdinary, abroadTwenty]
    applies := fun _ l =>
      l.standing == .contractor
    outcome := fun _ l =>
      .determined { women := womenAbroad l, men := menAbroad l }
        [abroad2026Who, abroadOrdinary, abroadTwenty] }

/-- Until 8 July 2020: the seafarers. -/
def seaFirst : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer whom the company Selecmar contracts out, in the special scheme of \
      seafarers."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .seafarer
    outcome := fun _ _ => .undetermined [seaBefore] }

/-- From 9 July 2020: the seafarers. -/
def seaScheme : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer whom the company Selecmar contracts out, in the special scheme of \
      seafarers."
    basis :=
      [seaWho, seaOrdinary, seaTwenty]
    applies := fun _ l =>
      l.standing == .seafarer
    outcome := fun _ l =>
      .determined { women := womenSea l, men := menSea l }
        [seaWho, seaOrdinary, seaTwenty] }

/-- Until 5 February 2018: the members of the basic units of production. -/
def unitFirst : Exception Local Answer :=
  { name := "basic-unit-member"
    summary := "A member of a basic unit of cooperative production, a Unidad Básica de Producción \
      Cooperativa."
    basis := [covered, schemes2009]
    applies := fun _ l =>
      l.standing == .unitMember
    outcome := fun _ _ => .undetermined [unitBefore] }

/-- From 6 February 2018 to 24 April 2021: the members of the basic units of production. -/
def unitScheme : Exception Local Answer :=
  { name := "basic-unit-member"
    summary := "A member of a basic unit of cooperative production, a Unidad Básica de Producción \
      Cooperativa."
    basis :=
      [unitWho, unitOrdinary, unitTwenty]
    applies := fun _ l =>
      l.standing == .unitMember
    outcome := fun _ l =>
      .determined { women := womenUnit l, men := menUnit l }
        [unitWho, unitOrdinary, unitTwenty] }

/-- From 25 April 2021 to 2 December 2024: the members of the basic units of production. -/
def unitScheme2021 : Exception Local Answer :=
  { name := "basic-unit-member"
    summary := "A member of a basic unit of cooperative production, a Unidad Básica de Producción \
      Cooperativa."
    basis :=
      [unit2021Who, unit2021Ordinary, unit2021Twenty]
    applies := fun _ l =>
      l.standing == .unitMember
    outcome := fun _ l =>
      .determined { women := womenUnit2021 l, men := menUnit2021 l }
        [unit2021Who, unit2021Ordinary, unit2021Twenty] }

/-- Until 2 December 2024: the other producers of the farming sector. -/
def producerFirst : Exception Local Answer :=
  { name := "farm-producer"
    summary := "Another producer of the farming and forestry sector, such as an owner of land."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .farmProducer
    outcome := fun _ _ => .undetermined [producerBefore] }

/-- Until 5 February 2018: a file open on 3 December 2024, before all three schemes exist. -/
def fileFirst : Exception Local Answer :=
  { name := "farm-file"
    summary := "A producer whose pension file was open when Decreto-Ley 80/2023 came into force."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .farmFile
    outcome := fun _ _ => .undetermined [fileScheme] }

/-- From 6 February 2018 to 24 April 2021: a file open on 3 December 2024. -/
def fileUnits : Exception Local Answer :=
  { name := "farm-file"
    summary := "A producer whose pension file was open when Decreto-Ley 80/2023 came into force."
    basis :=
      [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
       menScale, yearsScale, landOrdinary, landTwenty, unitOrdinary, unitTwenty]
    applies := fun _ l =>
      l.standing == .farmFile
    outcome := fun _ l =>
      .determined { women := womenFile l, men := menFile l }
        [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
         menScale, yearsScale, landOrdinary, landTwenty, unitOrdinary, unitTwenty] }

/-- From 25 April 2021 to 2 December 2024: a file still open on the next day. -/
def fileUnits2021 : Exception Local Answer :=
  { name := "farm-file"
    summary := "A producer whose pension file was open when Decreto-Ley 80/2023 came into force."
    basis :=
      [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
       menScale, yearsScale, landOrdinary, landTwenty, unit2021Ordinary, unit2021Twenty]
    applies := fun _ l =>
      l.standing == .farmFile
    outcome := fun _ l =>
      .determined { women := womenFile2021 l, men := menFile2021 l }
        [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
         menScale, yearsScale, landOrdinary, landTwenty, unit2021Ordinary,
         unit2021Twenty] }

/-- From 3 December 2024: a file open on that day keeps the rules it began under. -/
def fileOpen : Exception Local Answer :=
  { name := "farm-file"
    summary := "A producer whose pension file was open when Decreto-Ley 80/2023 came into force."
    basis :=
      [farmWho, farmFiles, coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears,
       coopFounder, womenScale, menScale, yearsScale, landOrdinary, landTwenty,
       unit2021Ordinary, unit2021Twenty]
    applies := fun _ l =>
      l.standing == .farmFile
    outcome := fun _ l =>
      .determined { women := womenFileOpen l, men := menFileOpen l }
        [farmWho, farmFiles, coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears,
         coopFounder, womenScale, menScale, yearsScale, landOrdinary, landTwenty,
         unit2021Ordinary, unit2021Twenty] }

/-- From 3 December 2024: the farming and forestry sector, in one scheme. -/
def farmSector : Exception Local Answer :=
  { name := "farming-sector"
    summary := "A producer of the farming and forestry sector: a member of a cooperative or a \
      basic unit of production, a holder or owner of land, or another whom article 1 of \
      Decreto-Ley 80/2023 names."
    basis :=
      [farmWho, farmOrdinary, farmTwenty, farmMonths]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder ||
        l.standing == .cooperativeElder || l.standing == .landHolder ||
        l.standing == .tobaccoHolder || l.standing == .unitMember ||
        l.standing == .farmProducer)
    outcome := fun _ l =>
      .determined { women := womenFarm l, men := menFarm l }
        [farmWho, farmOrdinary, farmTwenty, farmMonths] }

/-- Until 16 January 2017: the military. -/
def militaryFirst : Exception Local Answer :=
  { name := "military"
    summary := "A member of the military, a militar of the Fuerzas Armadas Revolucionarias."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .military ||
        l.standing == .militaryDischarged ||
        l.standing == .militaryPilot ||
        l.standing == .militaryCombined)
    outcome := fun _ _ => .undetermined [militaryBefore] }

/-- From 17 January 2017 to 30 July 2025: the military. -/
def militaryScheme : Exception Local Answer :=
  { name := "military"
    summary := "A member of the military whose career is active service, and who leaves it by \
      choice or with twenty-five years of it."
    basis :=
      [militaryTypes, militaryFraction, militaryAmount, militaryShorter, militaryCivil, ordinary,
       womenScale, menScale, acquired, extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .military
    outcome := fun _ l =>
      .determined { women := womenMilitary l, men := menMilitary l }
        [militaryTypes, militaryFraction, militaryAmount, militaryShorter, militaryCivil,
         ordinary, womenScale, menScale, acquired, extraordinary, yearsScale] }

/-- From 31 July 2025: the military, with the new wording of the amount. -/
def militaryScheme2025 : Exception Local Answer :=
  { name := "military"
    summary := "A member of the military whose career is active service, and who leaves it by \
      choice or with twenty-five years of it."
    basis :=
      [militaryTypes, militaryFraction, militaryAmount2025, militaryShorter, militaryCivil,
       ordinary, womenScale, menScale, acquired, extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .military
    outcome := fun _ l =>
      .determined { women := womenMilitary l, men := menMilitary l }
        [militaryTypes, militaryFraction, militaryAmount2025, militaryShorter, militaryCivil,
         ordinary, womenScale, menScale, acquired, extraordinary, yearsScale] }

/-- From 17 January 2017: the military discharged against their will. -/
def militaryLeavers : Exception Local Answer :=
  { name := "military-discharged"
    summary := "A member of the military who leaves active service for reasons beyond their will, \
      such as with twenty to twenty-four years of it."
    basis :=
      [militaryTypes, militaryFraction, militaryShorter, militaryCivil, ordinary, womenScale,
       menScale, acquired, extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .militaryDischarged
    outcome := fun _ l =>
      .determined { women := womenDischarged l, men := menDischarged l }
        [militaryTypes, militaryFraction, militaryShorter, militaryCivil, ordinary, womenScale,
         menScale, acquired, extraordinary, yearsScale] }

/-- From 17 January 2017: pilots and crews of submarines discharged against their will. -/
def militaryPilots : Exception Local Answer :=
  { name := "military-pilot"
    summary := "The same for a pilot or a member of the crew of a submarine, or who had twenty \
      years as one and was moved for age or health."
    basis :=
      [militaryTypes, militaryFraction, militaryShorter, militaryCivil, ordinary, womenScale,
       menScale, acquired, extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .militaryPilot
    outcome := fun _ l =>
      .determined { women := womenPilot l, men := menPilot l }
        [militaryTypes, militaryFraction, militaryShorter, militaryCivil, ordinary, womenScale,
         menScale, acquired, extraordinary, yearsScale] }

/-- From 17 January 2017: the military with civilian years. -/
def militaryMixed : Exception Local Answer :=
  { name := "military-with-civilian-years"
    summary := "A member of the military with civilian years in the career and from fifteen to \
      twenty-four years of active service."
    basis :=
      [militaryTypes, militaryFraction, militaryCivil, ordinary, womenScale, menScale, acquired,
       extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .militaryCombined
    outcome := fun _ l =>
      .determined { women := womenCombined l, men := menCombined l }
        [militaryTypes, militaryFraction, militaryCivil, ordinary, womenScale, menScale,
         acquired, extraordinary, yearsScale] }

/-- Until 31 July 2021: the Ministry of the Interior. -/
def interiorFirst : Exception Local Answer :=
  { name := "interior"
    summary := "A combatant of the Ministry of the Interior."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .interior ||
        l.standing == .interiorDischarged ||
        l.standing == .interiorCombined)
    outcome := fun _ _ => .undetermined [interiorBefore] }

/-- From 1 August 2021: the Ministry of the Interior. -/
def interiorScheme : Exception Local Answer :=
  { name := "interior"
    summary := "A combatant of the Ministry of the Interior whose career is active service."
    basis :=
      [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale, acquired,
       extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .interior
    outcome := fun _ l =>
      .determined { women := womenInterior l, men := menInterior l }
        [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale,
         acquired, extraordinary, yearsScale] }

/-- From 1 August 2021: who the Ministry of the Interior discharges for a cause in the law. -/
def interiorLeavers : Exception Local Answer :=
  { name := "interior-discharged"
    summary := "A combatant whose active service the Ministry of the Interior ends for health, \
      fewer posts, lack of ability or the needs of the service."
    basis :=
      [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale, acquired,
       extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .interiorDischarged
    outcome := fun _ l =>
      .determined { women := womenRemoved l, men := menRemoved l }
        [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale,
         acquired, extraordinary, yearsScale] }

/-- From 1 August 2021: the Ministry of the Interior, with civilian years. -/
def interiorMixed : Exception Local Answer :=
  { name := "interior-with-civilian-years"
    summary := "A combatant of the Ministry of the Interior with civilian years in the career and \
      from fifteen to twenty-four years of active service."
    basis :=
      [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale, acquired,
       extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .interiorCombined
    outcome := fun _ l =>
      .determined { women := womenJoined l, men := menJoined l }
        [interiorTypes, interiorFraction, interiorCivil, ordinary, womenScale, menScale,
         acquired, extraordinary, yearsScale] }

/-- Until 9 March 2021: athletes. -/
def athleteFirst : Exception Local Answer :=
  { name := "athlete"
    summary := "An athlete, an atleta activo categorizado, of a sport that Decreto-Ley 27/2020 \
      names."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .athlete
    outcome := fun _ _ => .undetermined [athletesBefore] }

/-- From 10 March 2021: athletes. -/
def athleteScheme : Exception Local Answer :=
  { name := "athlete"
    summary := "An athlete, an atleta activo categorizado, of a sport that Decreto-Ley 27/2020 \
      names."
    basis :=
      [athleteWho, athleteYears, athleteGeneral, ordinary, womenScale, menScale, acquired,
       extraordinary, yearsScale]
    applies := fun _ l =>
      l.standing == .athlete
    outcome := fun _ l =>
      .determined { women := womenAthlete l, men := menAthlete l }
        [athleteWho, athleteYears, athleteGeneral, ordinary, womenScale, menScale, acquired,
         extraordinary, yearsScale] }

/-- Until 16 January 2017: the combatants of the war and of the underground. -/
def veteranFirst : Exception Local Answer :=
  { name := "war-combatant"
    summary := "A combatant of the war of liberation or of the underground, the Guerra de \
      Liberación or the Lucha Clandestina."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .warCombatant
    outcome := fun _ _ => .undetermined [veteranLaw] }

/-- From 17 January 2017: the combatants of the war and of the underground. -/
def veteran : Exception Local Answer :=
  { name := "war-combatant"
    summary := "A combatant of the war of liberation or of the underground, the Guerra de \
      Liberación or the Lucha Clandestina."
    basis := [militaryVeterans]
    applies := fun _ l =>
      l.standing == .warCombatant
    outcome := fun _ _ => .undetermined [veteranLaw] }

/-- The professionals insured under the Ley No. 1165 of 1964. -/
def professional : Exception Local Answer :=
  { name := "insured-professional"
    summary := "A professional or other person insured under the Ley No. 1165 of 1964."
    basis := [insured]
    applies := fun _ l => l.standing == .insuredProfessional
    outcome := fun _ _ => .undetermined [insurance] }

/-- Before the regulation: a pension file open on 22 January 2009, with the ages of Ley 24/1979,
under which it was begun. -/
def openFileFirst : Exception Local Answer :=
  { name := "pending-file"
    summary := "A person whose pension file was open when Ley 105/2008 came into force."
    basis := [pending, repealed, earlierOrdinary, earlierFifteen, extraordinary]
    applies := fun _ l => l.standing == .pendingFile
    outcome := fun _ l =>
      if l.work == .normal || l.work == .heavy then
        .determined { women := womenOpen l, men := menOpen l }
          [pending, repealed, earlierOrdinary, earlierFifteen, extraordinary]
      else .undetermined [artistsBefore, openRules] }

/-- From the regulation: a pension file open on 22 January 2009: the ages of Ley
24/1979, under which it was begun. -/
def openFile : Exception Local Answer :=
  { name := "pending-file"
    summary := "A person whose pension file was open when Ley 105/2008 came into force."
    basis := [pending, repealed, earlierOrdinary, earlierFifteen, extraordinary, yearsScale]
    applies := fun _ l => l.standing == .pendingFile
    outcome := fun _ l =>
      if l.work == .normal || l.work == .heavy then
        .determined { women := womenOpenRow l, men := menOpenRow l }
          [pending, repealed, earlierOrdinary, earlierFifteen, extraordinary, yearsScale]
      else .undetermined [artistsBefore, openRules] }

/-- A worker who is not Cuban, in a mission or abroad. -/
def foreigner : Exception Local Answer :=
  { name := "foreigner-in-mission"
    summary := "A worker who is not Cuban, in a mission, an international body or a foreign \
      company in Cuba, or sent to work abroad."
    basis := [missions, everyone]
    applies := fun _ l => l.standing == .foreignerInMission
    outcome := fun _ _ => .undetermined [foreigners] }

/-- Under Ley 116/2013: a foreigner who is not a permanent resident. -/
def resident : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or person without citizenship who is not a permanent resident and \
      works in Cuba, with or without a work permit."
    basis := [worker2014, protected2014, covered, everyone]
    applies := fun _ l => l.standing == .notPermanentResident
    outcome := fun _ _ => .undetermined [residence] }

/-- Whether article 9 a) leaves the person out comes before the age, so it prevails. -/
def residentOverLate : Precedence :=
  { prevails := "not-permanent-resident", over := "late-start"
    basis := [worker2014] }

/-- Whether article 9 a) leaves the person out comes before the age, so it prevails. -/
def residentOverShort : Precedence :=
  { prevails := "not-permanent-resident", over := "short-career"
    basis := [worker2014] }

/-- Whether article 9 a) leaves the person out comes before the age, so it prevails. -/
def residentOverHeavy : Precedence :=
  { prevails := "not-permanent-resident", over := "category-ii"
    basis := [worker2014] }

/-- Whether article 9 a) leaves the person out comes before the age, so it prevails. -/
def residentOverHeavyLate : Precedence :=
  { prevails := "not-permanent-resident", over := "category-ii-late-start"
    basis := [worker2014] }

/-- Whether article 9 a) leaves the person out comes before the age, so it prevails. -/
def residentOverSeniority : Precedence :=
  { prevails := "not-permanent-resident", over := "artist-seniority"
    basis := [worker2014] }

/-- From 22 January to 23 April 2009: Ley 105/2008 without its regulation. -/
def beforeRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 2009, month := 1, day := 22 }
        stop := some { year := 2009, month := 4, day := 23 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, acquired, gradual, gradualRules, regulator]
        outcome := fun _ l =>
          .determined
            { women :=
                if l.born.le { year := 1954, month := 1, day := 22 } then women.outcome l.born
                else if l.born.le { year := 1961, month := 1, day := 21 } then
                  .delegated (.body .cabinet) [gradual, gradualRules, regulator]
                else .determined { years := 60 } [ordinary]
              men :=
                if l.born.le { year := 1949, month := 1, day := 22 } then men.outcome l.born
                else if l.born.le { year := 1956, month := 1, day := 21 } then
                  .delegated (.body .cabinet) [gradual, gradualRules, regulator]
                else .determined { years := 65 } [ordinary] }
            [ordinary, acquired, gradual, gradualRules, regulator] }
    exceptions :=
      [lateStart2009, shortCareer2009, heavyCareer2009, heavyLate2009, special2009, coopFirst,
       landFirst, landOtherCrops, plasticFirst, artistFirst, seniorityFirst, selfFirst,
       partnerFirst,
       companyFirst, projectFirst, seaFirst, unitFirst, producerFirst, fileFirst,
       creatorFirst, officeFirst, abroadFirst, militaryFirst, interiorFirst,
       athleteFirst, veteranFirst, professional, openFileFirst, foreigner] }

/-- From 24 April 2009 to 3 February 2010: with Decreto 283/2009. -/
def withRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 2009, month := 4, day := 24 }
        stop := some { year := 2010, month := 2, day := 3 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFirst, landFirst,
       landOtherCrops, plasticFirst, artistFirst, seniorityFirst, selfFirst, partnerFirst,
       companyFirst, projectFirst, seaFirst, unitFirst, producerFirst, fileFirst,
       creatorFirst, officeFirst, abroadFirst, militaryFirst, interiorFirst,
       athleteFirst, veteranFirst, professional, openFile, foreigner] }

/-- From 4 February to 30 September 2010: with Decreto-Ley 270/2010. -/
def withCreators2010 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2010, month := 2, day := 4 }
        stop := some { year := 2010, month := 9, day := 30 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFirst, landFirst,
       landOtherCrops, creators2010Scheme, seniority2010Scheme, selfFirst, partnerFirst,
       companyFirst, projectFirst, seaFirst, unitFirst, producerFirst, fileFirst,
       creatorFirst, officeFirst, abroadFirst, militaryFirst, interiorFirst,
       athleteFirst, veteranFirst, performerFirst, professional, openFile, foreigner] }

/-- From 1 October 2010 to 30 September 2012: with Decreto-Ley 278/2010. -/
def withSelfEmployed : Rule Local Answer :=
  { inForce :=
      { start := { year := 2010, month := 10, day := 1 }
        stop := some { year := 2012, month := 9, day := 30 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFirst, landFirst,
       landOtherCrops, creators2010Scheme, seniority2010Scheme, selfScheme,
       partnerFirst, companyFirst, projectFirst, seaFirst, unitFirst, producerFirst,
       fileFirst, creatorFirst, officeFirst, abroadFirst, militaryFirst, interiorFirst,
       athleteFirst, veteranFirst, performerFirst, professional, openFile, foreigner] }

/-- From 1 October to 10 December 2012: with Decretos-Leyes 297 and 298 of 2012. -/
def withFarmSchemes : Rule Local Answer :=
  { inForce :=
      { start := { year := 2012, month := 10, day := 1 }
        stop := some { year := 2012, month := 12, day := 10 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       creators2010Scheme, seniority2010Scheme, selfScheme, partnerFirst, companyFirst,
       projectFirst, seaFirst, unitFirst, producerFirst, fileFirst, creatorFirst,
       officeFirst, abroadFirst, militaryFirst, interiorFirst, athleteFirst,
       veteranFirst, performerFirst, professional, openFile, foreigner] }

/-- From 11 December 2012 to 6 October 2013: with Decreto-Ley 306/2012. -/
def withPartners : Rule Local Answer :=
  { inForce :=
      { start := { year := 2012, month := 12, day := 11 }
        stop := some { year := 2013, month := 10, day := 6 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       creators2010Scheme, seniority2010Scheme, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaFirst, unitFirst, producerFirst, fileFirst, creatorFirst,
       officeFirst, abroadFirst, militaryFirst, interiorFirst, athleteFirst,
       veteranFirst, performerFirst, professional, openFile, foreigner] }

/-- From 7 October 2013 to 17 June 2014: with Decreto-Ley 312/2013. -/
def withArtists : Rule Local Answer :=
  { inForce :=
      { start := { year := 2013, month := 10, day := 7 }
        stop := some { year := 2014, month := 6, day := 17 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaFirst, unitFirst, producerFirst, fileFirst, creatorFirst,
       officeFirst, abroadFirst, militaryFirst, interiorFirst, athleteFirst,
       veteranFirst, professional, openFile, foreigner] }

/-- From 18 June 2014 to 16 January 2017: with the definition of worker of Ley 116/2013. -/
def underLey116 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2017, month := 1, day := 16 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaFirst, unitFirst, producerFirst, fileFirst, creatorFirst,
       officeFirst, abroadFirst, militaryFirst, interiorFirst, athleteFirst,
       veteranFirst, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 17 January 2017 to 5 February 2018: with Decreto-Ley 344/2016. -/
def withMilitary : Rule Local Answer :=
  { inForce :=
      { start := { year := 2017, month := 1, day := 17 }
        stop := some { year := 2018, month := 2, day := 5 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaFirst, unitFirst, producerFirst, fileFirst, creatorFirst,
       officeFirst, abroadFirst, militaryScheme, interiorFirst, athleteFirst, veteran,
       militaryLeavers, militaryPilots, militaryMixed, professional, openFile,
       foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 6 February 2018 to 8 July 2020: with Decreto-Ley 351/2017. -/
def withUnits : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 2, day := 6 }
        stop := some { year := 2020, month := 7, day := 8 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaFirst, unitScheme, producerFirst, fileUnits, creatorFirst,
       officeFirst, abroadFirst, militaryScheme, interiorFirst, athleteFirst, veteran,
       militaryLeavers, militaryPilots, militaryMixed, professional, openFile,
       foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 9 July 2020 to 9 March 2021: with Decreto-Ley 382/2019. -/
def withSeafarers : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 7, day := 9 }
        stop := some { year := 2021, month := 3, day := 9 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaScheme, unitScheme, producerFirst, fileUnits, creatorFirst,
       officeFirst, abroadFirst, militaryScheme, interiorFirst, athleteFirst, veteran,
       militaryLeavers, militaryPilots, militaryMixed, professional, openFile,
       foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 10 March to 24 April 2021: with Decreto-Ley 27/2020. -/
def withAthletes : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 3, day := 10 }
        stop := some { year := 2021, month := 4, day := 24 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaScheme, unitScheme, producerFirst, fileUnits, creatorFirst,
       officeFirst, abroadFirst, militaryScheme, interiorFirst, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, professional, openFile,
       foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 25 April to 31 July 2021: with Decreto-Ley 5/2020. -/
def withNewUnits : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 4, day := 25 }
        stop := some { year := 2021, month := 7, day := 31 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaScheme, unitScheme2021, producerFirst, fileUnits2021,
       creatorFirst, officeFirst, abroadFirst, militaryScheme, interiorFirst,
       athleteScheme, veteran, militaryLeavers, militaryPilots, militaryMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 1 August to 17 September 2021: with Decreto-Ley 40/2021. -/
def withInterior : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 8, day := 1 }
        stop := some { year := 2021, month := 9, day := 17 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, selfScheme, partnerScheme, companyFirst,
       projectFirst, seaScheme, unitScheme2021, producerFirst, fileUnits2021,
       creatorFirst, officeFirst, abroadFirst, militaryScheme, interiorScheme,
       athleteScheme, veteran, militaryLeavers, militaryPilots, militaryMixed,
       interiorLeavers, interiorMixed, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 18 September to 9 December 2021: with Decreto-Ley 48/2021. -/
def withPrivateSector : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 9, day := 18 }
        stop := some { year := 2021, month := 12, day := 9 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, private2021, largeFirst, projectFirst, seaScheme,
       unitScheme2021, producerFirst, fileUnits2021, creatorFirst, officeFirst,
       abroadFirst, militaryScheme, interiorScheme, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, interiorLeavers, interiorMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 10 December 2021 to 10 November 2022: with Decreto-Ley 57/2021. -/
def withCreators : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 12, day := 10 }
        stop := some { year := 2022, month := 11, day := 10 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, private2021, largeFirst, projectFirst, seaScheme,
       unitScheme2021, producerFirst, fileUnits2021, creatorScheme, officeFirst,
       abroadFirst, militaryScheme, interiorScheme, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, interiorLeavers, interiorMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 11 November 2022 to 16 August 2023: with Decreto-Ley 65/2022. -/
def withProjects : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 11, day := 11 }
        stop := some { year := 2023, month := 8, day := 16 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, private2021, largeFirst, projectScheme, seaScheme,
       unitScheme2021, producerFirst, fileUnits2021, creatorScheme, officeFirst,
       abroadFirst, militaryScheme, interiorScheme, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, interiorLeavers, interiorMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 17 August 2023 to 17 September 2024: with Decreto-Ley 73/2023. -/
def withOffices : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 8, day := 17 }
        stop := some { year := 2024, month := 9, day := 17 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, private2021, largeFirst, projectScheme, seaScheme,
       unitScheme2021, producerFirst, fileUnits2021, creatorScheme, officeScheme,
       abroadFirst, militaryScheme, interiorScheme, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, interiorLeavers, interiorMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 18 September to 2 December 2024: with Decreto-Ley 92/2024. -/
def withNewPrivateSector : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 9, day := 18 }
        stop := some { year := 2024, month := 12, day := 2 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember, landUser,
       artistScheme, artistSeniority, private2024, largeFirst, seaScheme,
       unitScheme2021, producerFirst, fileUnits2021, creatorScheme, officeScheme,
       abroadFirst, militaryScheme, interiorScheme, athleteScheme, veteran,
       militaryLeavers, militaryPilots, militaryMixed, interiorLeavers, interiorMixed,
       professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 3 December 2024 to 30 July 2025: with Decreto-Ley 80/2023. -/
def withFarmSector : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 12, day := 3 }
        stop := some { year := 2025, month := 7, day := 30 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, farmSector, artistScheme,
       artistSeniority, private2024, largeFirst, seaScheme, fileOpen, creatorScheme,
       officeScheme, abroadFirst, militaryScheme, interiorScheme, athleteScheme,
       veteran, militaryLeavers, militaryPilots, militaryMixed, interiorLeavers,
       interiorMixed, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 31 July to 15 December 2025: with Decreto-Ley 105/2025. -/
def withMilitary2025 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2025, month := 7, day := 31 }
        stop := some { year := 2025, month := 12, day := 15 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, farmSector, artistScheme,
       artistSeniority, private2024, largeFirst, seaScheme, fileOpen, creatorScheme,
       officeScheme, abroadFirst, militaryScheme2025, interiorScheme, athleteScheme,
       veteran, militaryLeavers, militaryPilots, militaryMixed, interiorLeavers,
       interiorMixed, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 16 December 2025 to 24 September 2026: with Decreto-Ley 85/2024. -/
def withWorkAbroad : Rule Local Answer :=
  { inForce :=
      { start := { year := 2025, month := 12, day := 16 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, farmSector, artistScheme,
       artistSeniority, private2024, largeFirst, seaScheme, fileOpen, creatorScheme,
       officeScheme, abroadScheme, militaryScheme2025, interiorScheme, athleteScheme,
       veteran, militaryLeavers, militaryPilots, militaryMixed, interiorLeavers,
       interiorMixed, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 25 September to 24 November 2026: Ley 116/2013 is repealed. -/
def underLey189 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 25 }
        stop := some { year := 2026, month := 11, day := 24 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, farmSector, artistScheme,
       artistSeniority, private2024, largeFirst, seaScheme, fileOpen, creatorScheme,
       officeScheme, abroadScheme, militaryScheme2025, interiorScheme, athleteScheme,
       veteran, militaryLeavers, militaryPilots, militaryMixed, interiorLeavers,
       interiorMixed, professional, openFile, foreigner] }

/-- From 25 November 2026: with the new lists of the special schemes. -/
def sinceNovember2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 25 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2026, farmSector, artistScheme,
       artistSeniority, private2026, seaScheme, fileOpen, creatorScheme,
       officeScheme2026, abroadScheme2026, militaryScheme2025, interiorScheme,
       athleteScheme, veteran, militaryLeavers, militaryPilots, militaryMixed,
       interiorLeavers, interiorMixed, professional, openFile, foreigner] }

/-- Cuba's pension-age cell. The standard person is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2009, month := 1, day := 22 } }
    Local := Local
    fromStandard := fun f _ =>
      { born := f.born, careerStart := f.careerStart, work := .normal, standing := .common
        fieldwork := false }
    versions :=
      [beforeRegulation, withRegulation, withCreators2010, withSelfEmployed, withFarmSchemes,
       withPartners, withArtists, underLey116, withMilitary, withUnits, withSeafarers, withAthletes,
       withNewUnits, withInterior, withPrivateSector, withCreators, withProjects, withOffices,
       withNewPrivateSector, withFarmSector, withMilitary2025, withWorkAbroad, underLey189,
       sinceNovember2026] }

end OWL.World.CU.Cells.LaborPensionAge
