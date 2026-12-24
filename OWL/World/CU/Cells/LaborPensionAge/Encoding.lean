import OWL.World.CU.Cells.LaborPensionAge.Local

/-!
# Cuba's pension age: the encoding

Ley 105/2008 gives the ordinary old-age pension at 65 to a man and 60 to a woman with thirty years
of service, and five years earlier in Category II, heavy work. The ages rose by five years from the
earlier law, gradually by year of birth: Decreto 283/2009, its regulation, writes the scale, and who
already met the earlier requirements keeps them. With twenty years of service the extraordinary
pension starts at 65 and 60. Before the regulation, from 22 January to 23 April 2009, the law left
the scale to the Council of Ministers. Other norms, which the text mirror does not hold, govern the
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

/-- The age for a career too late for twenty years of service at 60 or 65. -/
def lateYears : Blocker :=
  .human extraordinary "haber prestado no menos de 20 años de servicios"
    "The text gives the answer: the age at which twenty years of service are reached, which is \
    the age at which the career starts plus twenty years, or fewer years for a woman born before \
    1954 and a man born before 1949, by the scale of article 29 of Decreto 283/2009. That is one \
    age for each age at which a career starts, and a cell writes an age only as a literal. Core \
    has no kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- The same before the regulation, which was to set the scale of the years. -/
def lateYears2009 : Blocker :=
  .human extraordinary "haber prestado no menos de 20 años de servicios"
    "The text gives the answer: the age at which twenty years of service are reached, which is \
    the age at which the career starts plus twenty years, or fewer years for those whom the \
    regulation still to be made would name, since the fourth transitional provision raises the \
    years gradually from fifteen. That is one age for each age at which a career starts, and a \
    cell writes an age only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- The age for heavy work with a career too late for the years of the scale at its age. -/
def lateHeavy : Blocker :=
  .human heavyShare "no menos del 50 % del tiempo de servicio requerido"
    "The text gives the answer: the age at which the years of service that article 26 of Decreto \
    283/2009 asks for the year of birth are reached, and at most the 60 or 65 years of the \
    extraordinary pension if twenty years are reached by then. That is one age for each year of \
    birth and each age at which a career starts, and the cell does not write them all. Core has no \
    kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- The same before the regulation. -/
def lateHeavy2009 : Blocker :=
  .human heavy "haber prestado no menos de 30 años de servicios"
    "The text gives the answer for who is outside the gradual rise: the age at which thirty \
    years of service are reached, and at most the 60 or 65 years of the extraordinary pension if \
    twenty years are reached by then. For the others the regulation was still to be made. That is \
    one age for each age at which a career starts, and the cell does not write them all. Core has \
    no kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- Whether the gradual rise reached heavy work before the regulation. -/
def heavyRise : Blocker :=
  .human gradual "arriben a la edad de jubilación de 55 años las mujeres y 60 años los hombres"
    "The first transitional provision speaks of who reaches 55, a woman, or 60, a man, and does \
    not name Category II. Either the ages of article 22, item 2, 55 and 60, held at once for heavy \
    work, or the rise was gradual there too, from the earlier ages of Category II, which no text \
    read gives, until the regulation set it."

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

/-- The legislation of each special scheme. -/
def ownSchemes : Blocker :=
  .gap "the specific legislation that sets up each special scheme of social security under Ley \
    105/2008, so far as each was in force, which the text mirror does not hold: the Decreto-Ley \
    297 of 2012, on agricultural cooperatives, the Decreto-Ley 298 of 2012, on those who hold land \
    in usufruct, and the Decreto-Ley 312 of 2013, on artists; and the laws of every other scheme, \
    such as those of the military, the combatants of the Ministry of the Interior and the \
    self-employed, and the schemes that only article 3.3 names, from 25 November 2026. The age of \
    the pension in each"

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

/-- From the regulation: a career from 31 to 40, too late for the years of the ordinary pension at
the scale's age for a woman, and from 36 for a man. -/
def lateStart : Exception Local Answer :=
  { name := "late-start"
    summary := "A worker in Category I who has paid in since 31 to 40: the age with the years of \
      service of the scale, or the extraordinary pension at 60 for a woman and 65 for a man."
    basis := [womenScale, menScale, acquired, ordinary, extraordinary]
    applies := fun _ l =>
      !l.heavyWork && 30 < l.careerStart && l.careerStart < 41 &&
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
    summary := "A worker in Category I who has paid in since 41 or later: a woman has fewer than \
      twenty years of service at 60, and from 46 a man has fewer at 65."
    basis := [extraordinary, yearsScale]
    applies := fun _ l =>
      !l.heavyWork && 40 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      if l.careerStart < 46 then
        .determined
          { women := .undetermined [lateYears]
            men := .determined { years := 65 } [extraordinary] }
          [extraordinary, yearsScale]
      else .undetermined [lateYears] }

/-- From the regulation: heavy work, by year of birth. -/
def heavyCareer : Exception Local Answer :=
  { name := "category-ii"
    summary := "A worker in Category II, heavy work, who has paid in since 25 or before."
    basis := [heavy, womenHeavyScale, menHeavyScale, heavyShare, repealed]
    applies := fun _ l =>
      l.heavyWork && l.careerStart < 26 &&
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
    summary := "A worker in Category II, heavy work, who has paid in since 26 or later: a woman \
      has fewer years of service than the scale asks at its age, and from 31 a man has fewer too."
    basis := [heavy, womenHeavyScale, menHeavyScale, heavyShare, extraordinary]
    applies := fun _ l =>
      l.heavyWork && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      if l.careerStart < 31 then
        .determined
          { women := .undetermined [lateHeavy]
            men :=
              if l.born.year < 1954 then .undetermined [earlierHeavy]
              else menHeavy.outcome l.born }
          [heavy, womenHeavyScale, menHeavyScale, heavyShare, extraordinary]
      else .undetermined [lateHeavy] }

/-- Before the regulation: a career from 31 to 40. -/
def lateStart2009 : Exception Local Answer :=
  { name := "late-start"
    summary := "A worker in Category I who has paid in since 31 to 40: the extraordinary pension \
      at 60 for a woman and 65 for a man, or an earlier age by the gradual rise."
    basis := [extraordinary, ordinary, acquired, gradual, gradualRules, regulator]
    applies := fun _ l =>
      !l.heavyWork && 30 < l.careerStart && l.careerStart < 41 &&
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

/-- Before the regulation: a career from 41 or later. -/
def shortCareer2009 : Exception Local Answer :=
  { name := "short-career"
    summary := "A worker in Category I who has paid in since 41 or later: a woman has fewer than \
      twenty years of service at 60, and from 46 a man has fewer at 65."
    basis := [extraordinary, gradualYears]
    applies := fun _ l =>
      !l.heavyWork && 40 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      if l.careerStart < 46 then
        .determined
          { women := .undetermined [lateYears2009]
            men := .determined { years := 65 } [extraordinary] }
          [extraordinary, gradualYears]
      else .undetermined [lateYears2009] }

/-- Before the regulation: heavy work. The rise is of five years at most, so nobody whom it could
reach turns 50, a woman, or 55, a man, after its seven years. -/
def heavyCareer2009 : Exception Local Answer :=
  { name := "category-ii"
    summary := "A worker in Category II, heavy work, who has paid in since 25 or before."
    basis := [heavy, gradual]
    applies := fun _ l =>
      l.heavyWork && l.careerStart < 26 &&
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
    basis := [heavy, gradual, extraordinary]
    applies := fun _ l =>
      l.heavyWork && 25 < l.careerStart &&
        (l.standing == .common || l.standing == .notPermanentResident)
    outcome := fun _ l =>
      if l.careerStart < 31 then
        .determined
          { women := .undetermined [lateHeavy2009]
            men :=
              if l.born.le { year := 1961, month := 1, day := 21 } then .undetermined [heavyRise]
              else .determined { years := 60 } [heavy] }
          [heavy, gradual, extraordinary]
      else .undetermined [lateHeavy2009] }

/-- Until 24 November 2026: the special schemes. -/
def special2009 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom a special scheme protects, set up by legislation of its own, such \
      as the military, artists or the self-employed."
    basis := [schemes2009]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

/-- From 25 November 2026: the special schemes. -/
def special2026 : Exception Local Answer :=
  { name := "special-scheme"
    summary := "A person whom a special scheme protects, set up by legislation of its own, such \
      as the military, artists or the self-employed."
    basis := [schemes2026]
    applies := fun _ l => l.standing == .specialScheme
    outcome := fun _ _ => .undetermined [ownSchemes] }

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
      [lateStart2009, shortCareer2009, heavyCareer2009, heavyLate2009, special2009,
       professional, openFile, foreigner] }

/-- From 24 April 2009 to 17 June 2014: with Decreto 283/2009. -/
def withRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 2009, month := 4, day := 24 }
        stop := some { year := 2014, month := 6, day := 17 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, professional,
       openFile, foreigner] }

/-- From 18 June 2014 to 24 September 2026: with the definition of worker of Ley 116/2013. -/
def underLey116 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "old-age-pension"
        summary := "A worker in Category I, normal work, who has paid in since 30 or before."
        basis := [ordinary, womenScale, menScale, acquired]
        outcome := fun _ l =>
          .determined { women := women.outcome l.born, men := men.outcome l.born }
            [ordinary, womenScale, menScale, acquired] }
    exceptions :=
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, professional,
       openFile, foreigner, resident]
    precedence :=
      [residentOverLate, residentOverShort, residentOverHeavy, residentOverHeavyLate] }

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
      [lateStart, shortCareer, heavyCareer, heavyLate, special2009, professional,
       openFile, foreigner] }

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
      [lateStart, shortCareer, heavyCareer, heavyLate, special2026, professional,
       openFile, foreigner] }

/-- Cuba's pension-age cell. The standard person is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2009, month := 1, day := 22 } }
    Local := Local
    fromStandard := fun f _ =>
      { born := f.born, careerStart := f.careerStart, heavyWork := false, standing := .common }
    versions :=
      [beforeRegulation, withRegulation, underLey116, underLey189, sinceNovember2026] }

end OWL.World.CU.Cells.LaborPensionAge
