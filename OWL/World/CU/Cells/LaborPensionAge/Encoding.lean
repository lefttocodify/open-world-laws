import OWL.World.CU.Cells.LaborPensionAge.Local

/-!
# Cuba's pension age: the encoding

Ley 105/2008 gives the ordinary old-age pension at 65 to a man and 60 to a woman with thirty years
of service, and five years earlier in Category II, heavy work. The ages rose by five years from the
earlier law, gradually by year of birth: Decreto 283/2009, its regulation, writes the scale, and who
already met the earlier requirements keeps them. With twenty years of service the extraordinary
pension starts at 65 and 60. Before the regulation, from 22 January to 23 April 2009, the law left
the scale to the Council of Ministers. Three decree-laws give the ages of special schemes: those of
agricultural cooperatives and of land in usufruct, from 1 October 2012 to 2 December 2024, and that
of artists, from 7 October 2013. Other norms, which the text mirror does not hold, govern the other
special schemes, the insurance of professionals, the files open in 2009 and the earlier ages of
heavy work.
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
    after 55, or an artist started as a small child. A cell writes an age only as a literal. Core \
    has no kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- The years of the extraordinary pension for those the scale does not name. -/
def earlierYears : Blocker :=
  .gap "the Ley No. 24 of 28 August 1979, on social security, which the fourth final provision of \
    Ley 105/2008 repealed, and which the text mirror does not hold: the extraordinary pension of \
    women born before 1949 and men born before 1944, whom the scale of article 29 of Decreto \
    283/2009 does not name"

/-- The same for a member of a cooperative. -/
def earlierCoopYears : Blocker :=
  .gap "the Decreto-Ley 217 of 8 February 2001, on the social security of the members of \
    agricultural cooperatives, which the fifth final provision of Decreto-Ley 297/2012 repealed, \
    and which the text mirror does not hold: the extraordinary pension of women born before 1949 \
    and men born before 1944, whom the scale of article 29 of Decreto 283/2009 does not name"

/-- Whether the gradual rise reached heavy work before the regulation. -/
def heavyRise : Blocker :=
  .human gradual "arriben a la edad de jubilación de 55 años las mujeres y 60 años los hombres"
    "The first transitional provision speaks of who reaches 55, a woman, or 60, a man, and does \
    not name Category II. Either the ages of article 22, item 2, 55 and 60, held at once for heavy \
    work, or the rise was gradual there too, from the earlier ages of Category II, which no text \
    read gives, until the regulation set it. The answer is the same on both for a career so late \
    that the extraordinary pension comes first, from 35 for a woman and 40 for a man."

/-- The ages of heavy work under the earlier law. -/
def earlierHeavy : Blocker :=
  .gap "the Ley No. 24 of 28 August 1979, on social security, which the fourth final provision of \
    Ley 105/2008 repealed, and which the text mirror does not hold: the age of the pension for \
    Category II, for women born before 1959 and men born before 1954, whom the scale of article 26 \
    of Decreto 283/2009 does not name"

/-- The law that governs the files open on 22 January 2009. -/
def earlierLaw : Blocker :=
  .gap "the Ley No. 24 of 28 August 1979, on social security, which the fourth final provision of \
    Ley 105/2008 repealed, and which the text mirror does not hold: the ages under which it \
    resolves the pension files that were open when Ley 105/2008 came into force"

/-- The insurance of professionals. -/
def insurance : Blocker :=
  .gap "the Ley No. 1165 of 23 September 1964, and the third and fourth additional provisions \
    that its article 2 added to the Ley No. 1100 of 27 March 1963, which the fourth special \
    provision of Ley 105/2008 keeps in force, and which the text mirror does not hold: the age of \
    the old-age pension of the professionals and others they insure"

/-- The legislation of the other special schemes. -/
def ownSchemes : Blocker :=
  .gap "the specific legislation of each special scheme of social security under Ley 105/2008 \
    other than those of agricultural cooperatives, holders of land in usufruct, and creators and \
    artists, which the text mirror does not hold: those of the military, the combatants of the \
    Ministry of the Interior and the self-employed, that of the members of the Unidades Básicas de \
    Producción Cooperativa, the Decreto-Ley 5 of 2020, and those that only article 3.3 names, from \
    25 November 2026, such as seafarers, athletes and members of private companies. The age of the \
    pension in each"

/-- The scheme of the cooperatives before Decreto-Ley 297/2012. -/
def coopBefore : Blocker :=
  .gap "the Decreto-Ley 217 of 8 February 2001, on the social security of the members of \
    agricultural cooperatives, which the fifth final provision of Decreto-Ley 297/2012 repealed, \
    and which the text mirror does not hold: the ages of the pension until 30 September 2012"

/-- The scheme of the holders of land before Decreto-Ley 298/2012. -/
def landBefore : Blocker :=
  .gap "the Decreto-Ley 247 of 30 May 2007, on the social security of those who hold land in \
    usufruct to grow tobacco, coffee and cocoa, which the seventh final provision of Decreto-Ley \
    298/2012 repealed, and which the text mirror does not hold: the ages of the pension until 30 \
    September 2012, and whether it reached the holders of land for other crops"

/-- The scheme of the farming sector since 3 December 2024. -/
def farmScheme : Blocker :=
  .gap "the Decreto-Ley 80 of 27 November 2023, on the special scheme of social security of the \
    farming and forestry sector, which repealed the Decretos-Leyes 297 and 298 of 2012 from 3 \
    December 2024, and which the text mirror does not hold: the ages of the pension of members of \
    cooperatives and holders of land in usufruct from that day"

/-- The norms on artists before Decreto-Ley 312/2013. -/
def artistsBefore : Blocker :=
  .gap "the Decreto-Ley 270 of 8 January 2010, on creators and salaried workers of the arts, the \
    resolutions No. 2 of 6 January 1994 and No. 2 of 2 February 2005 of the Minister of Labour and \
    Social Security, and the joint resolutions No. 1 of 19 March 1998 and No. 1 of 8 June 2001, so \
    far as each was in force, which the ninth final provision of Decreto-Ley 312/2013 repealed, \
    and which the text mirror does not hold: the ages of the pension of creators and artists, and \
    any pension by seniority, until 6 October 2013"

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

/-- The woman's age in Category II, from the regulation, with a career from 26 or later. The years
of the scale are never fewer than twenty-five, so a career from 35 waits for 60 in every year of
birth. -/
def womenHeavyAge : Local → Outcome Age :=
  fun l =>
    if 40 < l.careerStart then womenTwenty l
    else if 34 < l.careerStart then .determined { years := 60 } [extraordinary]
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

/-- The man's age in Category II, from the regulation, with a career from 26 or later. The years
of the scale are never fewer than twenty-five, so a career from 40 waits for 65 in every year of
birth. -/
def menHeavyAge : Local → Outcome Age :=
  fun l =>
    if 45 < l.careerStart then menTwenty l
    else if 39 < l.careerStart then .determined { years := 65 } [extraordinary]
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
      (l.standing == .artist || 30 < l.careerStart || l.careerStart + seniorYears l < 56 ||
        l.careerStart + seniorYears l == 56 && 1955 < l.born.year ||
        l.careerStart + seniorYears l == 57 && 1957 < l.born.year ||
        l.careerStart + seniorYears l == 58 && 1958 < l.born.year ||
        l.careerStart + seniorYears l == 59 && 1959 < l.born.year)

/-- Whether the man's years of the pension by seniority come before the pension by age. -/
def menEarly : Local → Bool :=
  fun l =>
    l.careerStart + seniorYears l < 65 &&
      (l.standing == .artist || 35 < l.careerStart || l.careerStart + seniorYears l < 61 ||
        l.careerStart + seniorYears l == 61 && 1950 < l.born.year ||
        l.careerStart + seniorYears l == 62 && 1952 < l.born.year ||
        l.careerStart + seniorYears l == 63 && 1953 < l.born.year ||
        l.careerStart + seniorYears l == 64 && 1954 < l.born.year)

/-- The woman's age as an artist of an activity of article 77. -/
def womenSenior : Local → Outcome Age :=
  fun l =>
    if womenEarly l || l.work == .figurant && 40 < l.careerStart then
      reachSeniority (l.careerStart + seniorYears l)
    else if l.standing == .artist then womenArtist l
    else womenAge l

/-- The man's age as an artist of an activity of article 77. -/
def menSenior : Local → Outcome Age :=
  fun l =>
    if l.work == .figurant && l.careerStart < 45 then .undetermined [figurantMan]
    else if menEarly l && l.work != .figurant then
      reachSeniority (l.careerStart + seniorYears l)
    else if l.standing == .artist then menArtist l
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
    else if l.born.le { year := 1961, month := 1, day := 21 } then .undetermined [heavyRise]
    else if l.careerStart < 31 then .determined { years := 60 } [heavy]
    else menThirty (l.careerStart + 30)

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
    basis := [heavy, womenHeavyScale, menHeavyScale, heavyShare, repealed]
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
      [heavy, womenHeavyScale, menHeavyScale, heavyShare, extraordinary, yearsScale]
    applies := fun _ l =>
      l.work == .heavy && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenHeavyAge l, men := menHeavyAge l }
        [heavy, womenHeavyScale, menHeavyScale, heavyShare, extraordinary, yearsScale] }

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
      [heavy, gradual, extraordinary, gradualYears, regulator]
    applies := fun _ l =>
      l.work == .heavy && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenHeavy2009 l, men := menHeavy2009 l }
        [heavy, gradual, extraordinary, gradualYears, regulator] }

/-- Until 24 November 2026: the special schemes. -/
def special2009 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom another special scheme protects, set up by legislation of its own, \
      such as the military or the self-employed."
    basis := [schemes2009]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

/-- From 25 November 2026: the special schemes. -/
def special2026 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom another special scheme protects, set up by legislation of its own, \
      such as the military or the self-employed."
    basis := [schemes2026]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

/-- Until 30 September 2012: the members of cooperatives. -/
def coopFirst : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder)
    outcome := fun _ _ => .undetermined [coopBefore] }

/-- From 1 October 2012 to 2 December 2024: the members of cooperatives. -/
def coopMember : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis :=
      [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
       menScale, yearsScale]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder)
    outcome := fun _ l =>
      .determined { women := womenCoop l, men := menCoop l }
        [coopOrdinary, coopTwenty, coopRise, coopAcquired, coopYears, coopFounder, womenScale,
         menScale, yearsScale] }

/-- From 3 December 2024: the members of cooperatives. -/
def coopFarm : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis := [schemes2009]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder)
    outcome := fun _ _ => .undetermined [farmScheme] }

/-- From 25 November 2026: the members of cooperatives. -/
def coopFarm2026 : Exception Local Answer :=
  { name := "cooperative-member"
    summary := "A member of an agricultural cooperative, a Cooperativa de Producción \
      Agropecuaria."
    basis := [schemes2026]
    applies := fun _ l =>
      (l.standing == .cooperativeMember || l.standing == .cooperativeFounder)
    outcome := fun _ _ => .undetermined [farmScheme] }

/-- Until 30 September 2012: the holders of land in usufruct. -/
def landFirst : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct, or a relative who works it and is entered with the \
      holder."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .landHolder
    outcome := fun _ _ => .undetermined [landBefore] }

/-- From 1 October 2012 to 2 December 2024: the holders of land in usufruct. -/
def landUser : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct, or a relative who works it and is entered with the \
      holder."
    basis :=
      [landOrdinary, landTwenty]
    applies := fun _ l =>
      l.standing == .landHolder
    outcome := fun _ l =>
      .determined { women := womenLand l, men := menLand l }
        [landOrdinary, landTwenty] }

/-- From 3 December 2024: the holders of land in usufruct. -/
def landFarm : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct, or a relative who works it and is entered with the \
      holder."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .landHolder
    outcome := fun _ _ => .undetermined [farmScheme] }

/-- From 25 November 2026: the holders of land in usufruct. -/
def landFarm2026 : Exception Local Answer :=
  { name := "land-in-usufruct"
    summary := "A holder of land in usufruct, or a relative who works it and is entered with the \
      holder."
    basis := [schemes2026]
    applies := fun _ l =>
      l.standing == .landHolder
    outcome := fun _ _ => .undetermined [farmScheme] }

/-- Until 6 October 2013: the creators and artists of a special scheme. -/
def artistFirst : Exception Local Answer :=
  { name := "artist-scheme"
    summary := "A creator, artist or member of the support staff in a special scheme."
    basis := [schemes2009]
    applies := fun _ l =>
      l.standing == .artist
    outcome := fun _ _ => .undetermined [artistsBefore] }

/-- From 7 October 2013: the creators and artists of the special scheme. -/
def artistScheme : Exception Local Answer :=
  { name := "artist-scheme"
    summary := "A creator, artist or member of the support staff in the special scheme of \
      artists, in work that article 77 of Decreto-Ley 312/2013 does not name."
    basis :=
      [artistOrdinary, artistTwenty]
    applies := fun _ l =>
      l.standing == .artist && (l.work == .normal || l.work == .heavy)
    outcome := fun _ l =>
      .determined { women := womenArtist l, men := menArtist l }
        [artistOrdinary, artistTwenty] }

/-- Until 6 October 2013: the salaried artists whom the later decree-law names. -/
def seniorityFirst : Exception Local Answer :=
  { name := "artist-seniority"
    summary := "A salaried artist of an activity that article 77 of Decreto-Ley 312/2013 was to \
      name."
    basis := [schemes2009]
    applies := fun _ l =>
      l.work != .normal && l.work != .heavy &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ _ => .undetermined [artistsBefore] }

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
        (l.standing == .artist || l.standing == .common ||
          l.standing == .notPermanentResident)
    outcome := fun _ l =>
      .determined { women := womenSenior l, men := menSenior l }
        [artists, seniority, artistOrdinary, artistTwenty, ordinary, extraordinary, womenScale,
         menScale, yearsScale] }

/-- The professionals insured under the Ley No. 1165 of 1964. -/
def professional : Exception Local Answer :=
  { name := "insured-professional"
    summary := "A professional or other person insured under the Ley No. 1165 of 1964."
    basis := [insured]
    applies := fun _ l => l.standing == .insuredProfessional
    outcome := fun _ _ => .undetermined [insurance] }

/-- A pension file open on 22 January 2009. -/
def openFile : Exception Local Answer :=
  { name := "pending-file"
    summary := "A person whose pension file was open when Ley 105/2008 came into force."
    basis := [pending, repealed]
    applies := fun _ l => l.standing == .pendingFile
    outcome := fun _ _ => .undetermined [earlierLaw] }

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
       landFirst, artistFirst, seniorityFirst, professional, openFile, foreigner] }

/-- From 24 April 2009 to 30 September 2012: with Decreto 283/2009. -/
def withRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 2009, month := 4, day := 24 }
        stop := some { year := 2012, month := 9, day := 30 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFirst,
       landFirst, artistFirst, seniorityFirst, professional, openFile, foreigner] }

/-- From 1 October 2012 to 6 October 2013: with Decretos-Leyes 297 and 298 of 2012. -/
def withFarmSchemes : Rule Local Answer :=
  { inForce :=
      { start := { year := 2012, month := 10, day := 1 }
        stop := some { year := 2013, month := 10, day := 6 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember,
       landUser, artistFirst, seniorityFirst, professional, openFile, foreigner] }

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
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember,
       landUser, artistScheme, artistSeniority, professional, openFile, foreigner] }

/-- From 18 June 2014 to 2 December 2024: with the definition of worker of Ley 116/2013. -/
def underLey116 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2024, month := 12, day := 2 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopMember,
       landUser, artistScheme, artistSeniority, professional, openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate,
       residentOverSeniority] }

/-- From 3 December 2024 to 24 September 2026: Decretos-Leyes 297 and 298 are repealed. -/
def afterFarmSchemes : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 12, day := 3 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFarm,
       landFarm, artistScheme, artistSeniority, professional, openFile, foreigner, resident]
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
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, coopFarm,
       landFarm, artistScheme, artistSeniority, professional, openFile, foreigner] }

/-- From 25 November 2026: with the new list of special schemes. -/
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
      [lateStart, shortCareer, heavyCareer, heavyLate, special2026, coopFarm2026,
       landFarm2026, artistScheme, artistSeniority, professional, openFile, foreigner] }

/-- Cuba's pension-age cell. The standard person is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2009, month := 1, day := 22 } }
    Local := Local
    fromStandard := fun f _ =>
      { born := f.born, careerStart := f.careerStart, work := .normal, standing := .common }
    versions :=
      [beforeRegulation, withRegulation, withFarmSchemes, withArtists, underLey116,
       afterFarmSchemes, underLey189, sinceNovember2026] }

end OWL.World.CU.Cells.LaborPensionAge
