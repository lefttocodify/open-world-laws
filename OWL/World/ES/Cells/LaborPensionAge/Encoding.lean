import OWL.World.ES.Cells.LaborPensionAge.Local

/-!
# Spain's pension age: the encoding

The General Social Security Act of 2015 gives the retirement pension at 67, or at 65 to a person
who has paid in for 38 years and 6 months, counting whole years and months, and after fifteen
years paid in at least. Its seventh transitional provision applies those ages and that period
year by year from 2013 to 2027: in each year 65 for a period paid in that rises from 35 years and
3 months to 38 years and 6 months, and for a shorter period an age that rises from 65 years and 1
month to 67. A person who has paid in for 39 whole years or more by 65 reaches every year's period
at 65, so the age is 65, the same for men and women. For a shorter career the age is the first at
which the period paid in reaches the period of the row for the year in which that age is reached,
or the person reaches that row's age, and never before fifteen years are paid in. The cell writes
that age by date of birth for each career that starts at 27 to 52. It leaves to a person a career
from 53, whose age is the one at which fifteen years are paid in, and a shorter career whose age
would fall before 2013, the table's first year. A royal decree may lower the age for some groups
of workers, or reduce it for some disabilities, the fourth transitional provision keeps an
earlier law for some people, and the eleventh keeps earlier rules on the reducing coefficients of
the special schemes; the mirror holds none of those texts. The Act lowers the age itself for the
members of three police forces by the years they served in them, which the question does not
give. Until 30 September 2023 it counts a period of part-time work by the share of the working
day, and the text leaves open whether the period for 65 is lowered with it.
-/

namespace OWL.World.ES.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- General Social Security Act, article 205.1 a): the ages and the period paid in. -/
def entitled : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-205", version := "2016-01-02"
    language := "es"
    quote := "Haber cumplido sesenta y siete años de edad, o sesenta y cinco años cuando se \
      acrediten treinta y ocho años y seis meses de cotización, sin que se tenga en cuenta la \
      parte proporcional correspondiente a las pagas extraordinarias." }

/-- Article 205.1 a), second paragraph: whole years and months. -/
def counting : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-205", version := "2016-01-02"
    language := "es"
    quote := "Para el cómputo de los períodos de cotización se tomarán años y meses completos, sin \
      que se equiparen a ellos las fracciones de los mismos." }

/-- Article 205.1 b): fifteen years paid in. -/
def fifteen : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-205", version := "2016-01-02"
    language := "es"
    quote := "Tener cubierto un período mínimo de cotización de quince años, de los cuales al \
      menos dos deberán estar comprendidos dentro de los quince años inmediatamente anteriores al \
      momento de causar el derecho." }

/-- The seventh transitional provision: the ages and the period apply year by year. -/
def gradual : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-septima"
    version := "2016-01-02", language := "es"
    quote := "Las edades de jubilación y el período de cotización a que se refiere el artículo \
      205.1.a), así como las referencias a la edad que se contienen en los artículos 152.1, \
      207.1.a) y 2, 208.1.a) y 2, 214.1.a) y 311.1 se aplicarán de forma gradual, en los términos \
      que resultan del siguiente cuadro:" }

/-- The seventh transitional provision: the table, by year, of the period paid in and the age. -/
def table : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-septima"
    version := "2016-01-02", language := "es"
    quote := "Año Períodos cotizados Edad exigida 2013 35 años y 3 meses o más. 65 años. Menos de \
      35 años y 3 meses. 65 años y 1 mes. 2014 35 años y 6 meses o más. 65 años. Menos de 35 años \
      y 6 meses. 65 años y 2 meses. 2015 35 años y 9 meses o más. 65 años. Menos de 35 años y 9 \
      meses. 65 años y 3 meses. 2016 36 o más años. 65 años. Menos de 36 años. 65 años y 4 meses. \
      2017 36 años y 3 meses o más. 65 años. Menos de 36 años y 3 meses. 65 años y 5 meses. 2018 \
      36 años y 6 meses o más. 65 años. Menos de 36 años y 6 meses. 65 años y 6 meses. 2019 36 \
      años y 9 meses o más. 65 años. Menos de 36 años y 9 meses. 65 años y 8 meses. 2020 37 o más \
      años. 65 años. Menos de 37 años. 65 años y 10 meses. 2021 37 años y 3 meses o más. 65 años. \
      Menos de 37 años y 3 meses. 66 años. 2022 37 años y 6 meses o más. 65 años. Menos de 37 años \
      y 6 meses. 66 años y 2 meses. 2023 37 años y 9 meses o más. 65 años. Menos de 37 años y 9 \
      meses. 66 años y 4 meses. 2024 38 o más años. 65 años. Menos de 38 años. 66 años y 6 meses. \
      2025 38 años y 3 meses o más. 65 años. Menos de 38 años y 3 meses. 66 años y 8 meses. 2026 \
      38 años y 3 meses o más. 65 años. Menos de 38 años y 3 meses. 66 años y 10 meses. A partir \
      del año 2027 38 años y 6 meses o más. 65 años. Menos de 38 años y 6 meses. 67 años." }

/-- Article 206.1, wording of 2 January 2016: a royal decree may lower the age for some groups. -/
def lowered2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-206", version := "2016-01-02"
    language := "es"
    quote := "La edad mínima de acceso a la pensión de jubilación a que se refiere el artículo \
      205.1.a) podrá ser rebajada por real decreto, a propuesta del titular del Ministerio de \
      Empleo y Seguridad Social, en aquellos grupos o actividades profesionales cuyos trabajos \
      sean de naturaleza excepcionalmente penosa, tóxica, peligrosa o insalubre y acusen elevados \
      índices de morbilidad o mortalidad, siempre que los trabajadores afectados acrediten en la \
      respectiva profesión o trabajo el mínimo de actividad que se establezca." }

/-- Article 206.1, wording of 1 January 2022: a royal decree may lower the age for some groups. -/
def lowered2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-206", version := "2022-01-01"
    language := "es"
    quote := "La edad mínima de acceso a la pensión de jubilación a la que se refiere el artículo \
      205.1.a) podrá ser rebajada por real decreto, a propuesta del titular del Ministerio de \
      Inclusión, Seguridad Social y Migraciones, en aquellos grupos o actividades profesionales \
      cuyos trabajos sean de naturaleza excepcionalmente penosa, tóxica, peligrosa o insalubre y \
      acusen elevados índices de morbilidad o mortalidad, siempre que los trabajadores afectados \
      acrediten en la respectiva profesión o trabajo el mínimo de actividad que se establezca." }

/-- Article 206.2, wording of 2 January 2016: the age may be reduced for a disability. -/
def reduced2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-206", version := "2016-01-02"
    language := "es"
    quote := "De igual modo, la edad mínima de acceso a la pensión de jubilación a que se refiere \
      el artículo 205.1.a) podrá ser reducida en el caso de personas con discapacidad en un grado \
      igual o superior al 65 por ciento, en los términos contenidos en el correspondiente real \
      decreto acordado a propuesta del titular del Ministerio de Empleo y Seguridad Social, o \
      también en un grado de discapacidad igual o superior al 45 por ciento, siempre que, en este \
      último supuesto, se trate de discapacidades reglamentariamente determinadas respecto de las \
      que existan evidencias de que determinan de forma generalizada y apreciable una reducción de \
      la esperanza de vida." }

/-- Article 206 bis.1, from 1 January 2022: the age may be reduced for a disability. -/
def reduced2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-206-bis", version := "2022-01-01"
    language := "es"
    quote := "La edad mínima de acceso a la pensión de jubilación a que se refiere el artículo \
      205.1.a) podrá ser reducida en el caso de personas con discapacidad en un grado igual o \
      superior al 65 por ciento, en los términos contenidos en el correspondiente real decreto \
      acordado a propuesta del titular del Ministerio de Inclusión, Seguridad Social y \
      Migraciones, o también en un grado de discapacidad igual o superior al 45 por ciento, \
      siempre que, en este último supuesto, se trate de discapacidades reglamentariamente \
      determinadas respecto de las que existan evidencias contrastadas que determinan de forma \
      generalizada una reducción significativa de la esperanza de vida." }

/-- The fourth transitional provision, paragraph 2, of 2 January 2016: before the Ley 26/1985. -/
def chosen2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2016-01-02", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a pensión de jubilación en la fecha de entrada en vigor de la Ley 26/1985, de 31 \
      de julio, de medidas urgentes para la racionalización de la estructura y de la acción \
      protectora de la Seguridad Social, no lo hubieran ejercitado, podrán acogerse a la \
      legislación anterior para obtener la pensión en las condiciones y cuantía a que hubieren \
      tenido derecho el día anterior al de entrada en vigor de dicha ley." }

/-- Paragraph 3, wording of 2 January 2016: aid equivalent to early retirement. -/
def aid2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2016-01-02", language := "es"
    quote := "Asimismo, podrán acogerse a la legislación anterior aquellos trabajadores que \
      tuvieran reconocidas, antes de la entrada en vigor de la Ley 26/1985, de 31 de julio, ayudas \
      equivalentes a jubilación anticipada, determinadas en función de su futura pensión de \
      jubilación del sistema de la Seguridad Social" }

/-- Paragraph 4, wording of 2 January 2016: the law before the Ley 24/1997. -/
def opted2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2016-01-02", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a la pensión de jubilación en la fecha de entrada en vigor de la Ley 24/1997, de \
      15 de julio, de Consolidación y Racionalización del Sistema de Seguridad Social, no lo \
      hubieran ejercitado, podrán optar por acogerse a la legislación anterior para obtener la \
      pensión en las condiciones y cuantía a que hubiesen tenido derecho el día anterior al de \
      entrada en vigor de dicha ley." }

/-- Paragraph 5, wording of 2 January 2016: the regulation before the Ley 27/2011. -/
def kept2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2016-01-02", language := "es"
    quote := "seguirá aplicando la regulación de la pensión de jubilación, en sus diferentes \
      modalidades, requisitos de acceso, condiciones y reglas de determinación de prestaciones, \
      vigentes antes de la entrada en vigor de la Ley 27/2011, de 1 de agosto" }

/-- The fourth transitional provision, paragraph 2, of 1 January 2022: before the Ley 26/1985. -/
def chosen2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2022-01-01", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a pensión de jubilación en la fecha de entrada en vigor de la Ley 26/1985, de 31 \
      de julio, de medidas urgentes para la racionalización de la estructura y de la acción \
      protectora de la Seguridad Social, no lo hubieran ejercitado, podrán acogerse a la \
      legislación anterior para obtener la pensión en las condiciones y cuantía a que hubieren \
      tenido derecho el día anterior al de entrada en vigor de dicha ley." }

/-- Paragraph 3, wording of 1 January 2022: aid equivalent to early retirement. -/
def aid2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2022-01-01", language := "es"
    quote := "Asimismo, podrán acogerse a la legislación anterior aquellos trabajadores que \
      tuvieran reconocidas, antes de la entrada en vigor de la Ley 26/1985, de 31 de julio, ayudas \
      equivalentes a jubilación anticipada, determinadas en función de su futura pensión de \
      jubilación del sistema de la Seguridad Social" }

/-- Paragraph 4, wording of 1 January 2022: the law before the Ley 24/1997. -/
def opted2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2022-01-01", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a la pensión de jubilación en la fecha de entrada en vigor de la Ley 24/1997, de \
      15 de julio, de Consolidación y Racionalización del Sistema de Seguridad Social, no lo \
      hubieran ejercitado, podrán optar por acogerse a la legislación anterior para obtener la \
      pensión en las condiciones y cuantía a que hubiesen tenido derecho el día anterior al de \
      entrada en vigor de dicha ley." }

/-- Paragraph 5, wording of 1 January 2022: the regulation before the Ley 27/2011. -/
def kept2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2022-01-01", language := "es"
    quote := "seguirá aplicando la regulación de la pensión de jubilación, en sus diferentes \
      modalidades, requisitos de acceso, condiciones y reglas de determinación de prestaciones, \
      vigentes antes de la entrada en vigor de la Ley 27/2011, de 1 de agosto" }

/-- Twentieth additional provision, paragraph 1: the ordinary age is lowered for the members of
the Ertzaintza. -/
def force20 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima"
    version := "2016-01-02", language := "es"
    quote := "La edad ordinaria exigida para el acceso a la pensión de jubilación conforme al \
      artículo 205.1.a), se reducirá en un período equivalente al que resulte de aplicar el \
      coeficiente reductor del 0,20 a los años completos efectivamente trabajados como miembros \
      del Cuerpo de la Ertzaintza o como integrantes de los colectivos que quedaron incluidos en \
      el mismo." }

/-- Twentieth additional provision, paragraph 4: it applies once the funding agreement is made
effective. -/
def funding20 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima"
    version := "2016-01-02", language := "es"
    quote := "El sistema establecido en la presente disposición adicional será de aplicación \
      después de que en la Comisión Mixta de Cupo se haga efectivo un acuerdo de financiación por \
      parte del Estado de la cuantía anual correspondiente a las cotizaciones recargadas" }

/-- Twentieth additional provision bis, paragraph 1: the ordinary age is lowered for the members of
the Mossos d'Esquadra. -/
def force20bis : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima-bis"
    version := "2022-01-01", language := "es"
    quote := "La edad ordinaria exigida para el acceso a la pensión de jubilación conforme al \
      artículo 205.1.a), se reducirá en un período equivalente al que resulte de aplicar el \
      coeficiente reductor del 0,20 a los años completos efectivamente trabajados como miembros \
      del Cuerpo de Mossos d’Esquadra." }

/-- Twentieth additional provision bis, paragraph 4: it applies from the law's coming into force. -/
def funding20bis : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima-bis"
    version := "2022-01-01", language := "es"
    quote := "El sistema establecido en la presente disposición adicional será de aplicación a \
      partir de la entrada en vigor de esta ley" }

/-- Twentieth additional provision ter, paragraph 1: the ordinary age is lowered for the members of
the Policía Foral de Navarra. -/
def force20ter : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima-ter"
    version := "2022-01-01", language := "es"
    quote := "La edad ordinaria exigida para el acceso a la pensión de jubilación conforme al \
      artículo 205.1.a), se reducirá en un período equivalente al que resulte de aplicar el \
      coeficiente reductor del 0,20 a los años completos efectivamente trabajados como miembros \
      de la Policía Foral de Navarra." }

/-- Twentieth additional provision ter, paragraph 4: it applies once the funding agreement is made
effective. -/
def funding20ter : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-adicional-vigesima-ter"
    version := "2022-01-01", language := "es"
    quote := "El sistema establecido en la presente disposición adicional será de aplicación \
      después de que en la Comisión Coordinadora Estado-Navarra se haga efectivo un acuerdo de \
      financiación por parte del Estado de la cuantía anual correspondiente a las cotizaciones \
      recargadas" }

/-- Article 247 a) (2016): a period of part-time work counts by the share of the working day. -/
def partDays : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-247"
    version := "2016-01-02", language := "es"
    quote := "A tal efecto, el coeficiente de parcialidad, que viene determinado por el \
      porcentaje de la jornada realizada a tiempo parcial respecto de la jornada realizada por un \
      trabajador a tiempo completo comparable, se aplicará sobre el período de alta con contrato \
      a tiempo parcial, siendo el resultado el número de días que se considerarán efectivamente \
      cotizados en cada período." }

/-- Article 247 c) (2016): the minimum period is lowered by the overall share of part-time work. -/
def partShare : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-247"
    version := "2016-01-02", language := "es"
    quote := "El período mínimo de cotización exigido a los trabajadores a tiempo parcial para \
      cada una de las prestaciones económicas que lo tengan establecido, será el resultado de \
      aplicar al período regulado con carácter general el coeficiente global de parcialidad a que \
      se refiere la letra b)." }

/-- Eleventh transitional provision (2016): earlier rules for the special schemes' reducing
coefficients. -/
def schemes2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-undecima"
    version := "2016-01-02", language := "es"
    quote := "lo previsto en el párrafo primero del artículo 206.3 no se aplicará a los \
      trabajadores incluidos en los diferentes regímenes especiales que, en la fecha de entrada \
      en vigor de la citada ley tuviesen reconocidos coeficientes reductores de la edad de \
      jubilación, siendo de aplicación las reglas establecidas en la normativa anterior." }

/-- Eleventh transitional provision (2022): earlier rules for the special schemes' reducing
coefficients. -/
def schemes2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-undecima"
    version := "2022-01-01", language := "es"
    quote := "lo previsto en el párrafo primero del artículo 206.6 de esta ley no se aplicará a \
      los trabajadores incluidos en los diferentes regímenes especiales que, en la fecha de \
      entrada en vigor de la citada ley tuviesen reconocidos coeficientes reductores de la edad \
      de jubilación, siendo de aplicación las reglas establecidas en la normativa anterior." }

/-- The fourth transitional provision, paragraph 2, of 1 April 2023: before the Ley 26/1985. -/
def chosen2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2023-04-01", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a pensión de jubilación en la fecha de entrada en vigor de la Ley 26/1985, de 31 \
      de julio, de medidas urgentes para la racionalización de la estructura y de la acción \
      protectora de la Seguridad Social, no lo hubieran ejercitado, podrán acogerse a la \
      legislación anterior para obtener la pensión en las condiciones y cuantía a que hubieren \
      tenido derecho el día anterior al de entrada en vigor de dicha ley." }

/-- Paragraph 3, wording of 1 April 2023: aid equivalent to early retirement. -/
def aid2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2023-04-01", language := "es"
    quote := "Asimismo, podrán acogerse a la legislación anterior aquellos trabajadores que \
      tuvieran reconocidas, antes de la entrada en vigor de la Ley 26/1985, de 31 de julio, ayudas \
      equivalentes a jubilación anticipada, determinadas en función de su futura pensión de \
      jubilación del sistema de la Seguridad Social" }

/-- Paragraph 4, wording of 1 April 2023: the law before the Ley 24/1997. -/
def opted2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2023-04-01", language := "es"
    quote := "Los trabajadores que, reuniendo todos los requisitos para obtener el reconocimiento \
      del derecho a la pensión de jubilación en la fecha de entrada en vigor de la Ley 24/1997, de \
      15 de julio, de Consolidación y Racionalización del Sistema de Seguridad Social, no lo \
      hubieran ejercitado, podrán optar por acogerse a la legislación anterior para obtener la \
      pensión en las condiciones y cuantía a que hubiesen tenido derecho el día anterior al de \
      entrada en vigor de dicha ley." }

/-- Paragraph 5, wording of 1 April 2023: the regulation before the Ley 27/2011. -/
def kept2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/disposicion-transitoria-cuarta"
    version := "2023-04-01", language := "es"
    quote := "seguirá aplicando la regulación de la pensión de jubilación, en sus diferentes \
      modalidades, requisitos de acceso, condiciones y reglas de determinación de prestaciones, \
      vigentes antes de la entrada en vigor de la Ley 27/2011, de 1 de agosto" }

/-- The age for a career that starts at 53 or later, which the cell does not write. -/
def working : Blocker :=
  .human fifteen "un período mínimo de cotización de quince años"
    "A career that starts at 53 or later has fifteen years paid in only after 67, the highest age \
    of article 205.1 a) and of every row of the table, so the pension starts at the age at which \
    fifteen years are paid in: the age at which the career starts, plus fifteen years. That is one \
    age for each age at which a career starts, and a cell writes an age only as a literal. Core \
    has no kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- A shorter career whose age would fall before 2013, the table's first year. -/
def beforeTable : Blocker :=
  .human gradual "se aplicarán de forma gradual"
    "The table's rows begin in 2013. A person born before 1 January 1948 whose career starts at \
    27 to 50 is 65 before 2013, with fewer than 38 years and 6 months paid in, and one born before \
    1 January 1947 whose career starts at 51 has fifteen years paid in at 66, before 2013. The Act \
    gives no row for those years and does not say which age applies to them. The Act of 1994, \
    which the Real Decreto Legislativo 8/2015 repeals from 2 January 2016, is not in the mirror."

/-- The royal decrees that lower the age for some groups or activities. -/
def lowering : Blocker :=
  .gap "the royal decrees that lower the age for the person's group or activity, made under \
    article 206.1 of the General Social Security Act, which the text mirror does not hold"

/-- The royal decree on a disability, until 31 December 2021. -/
def reduction : Blocker :=
  .gap "the royal decree that reduces the age for a person with a disability, made under \
    article 206.2 of the General Social Security Act, which the text mirror does not hold"

/-- The royal decree on a disability, from 1 January 2022. -/
def reductionBis : Blocker :=
  .gap "the royal decree that reduces the age for a person with a disability, made under \
    article 206 bis.1 of the General Social Security Act, which the text mirror does not hold"

/-- The earlier law that the fourth transitional provision keeps for the person. -/
def earlier : Blocker :=
  .gap "the earlier law that the fourth transitional provision of the General Social Security \
    Act keeps for the person or lets them choose: the law in force before the Ley 26/1985, de 31 \
    de julio, or before the Ley 24/1997, de 15 de julio (paragraphs 2 to 4), or the regulation \
    of the retirement pension in force before the Ley 27/2011, de 1 de agosto (paragraph 5), \
    none of which the text mirror holds"

/-- The years a member of the Ertzaintza has worked in it, on which the reduction turns. -/
def servedErtzaintza : Blocker :=
  .fact "the full years the person has worked as a member of the Cuerpo de la Ertzaintza, or of \
    the groups brought into it, and whether the person stays registered in that activity until \
    the pension arises: the twentieth additional provision of the General Social Security Act \
    lowers the ordinary age of article 205.1 a) by 0,20 of a year for each such year, to no less \
    than sixty, or fifty-nine with thirty-five years or more of activity and contributions in it"

/-- The years a member of the Mossos d'Esquadra has worked in it, on which the reduction
turns. -/
def servedMossos : Blocker :=
  .fact "the full years the person has worked as a member of the Cuerpo de Mossos d'Esquadra, \
    and whether the person stays registered in that activity until the pension arises: the \
    twentieth additional provision bis of the General Social Security Act lowers the ordinary \
    age of article 205.1 a) by 0,20 of a year for each such year, to no less than sixty, or \
    fifty-nine with thirty-five years or more of activity and contributions in it"

/-- The years a member of the Policía Foral de Navarra has worked in it, on which the reduction
turns. -/
def servedForal : Blocker :=
  .fact "the full years the person has worked as a member of the Policía Foral de Navarra, and \
    whether the person stays registered in that activity until the pension arises: the twentieth \
    additional provision ter of the General Social Security Act lowers the ordinary age of \
    article 205.1 a) by 0,20 of a year for each such year, to no less than sixty, or fifty-nine \
    with thirty-five years or more of activity and contributions in it"

/-- The funding agreement in the Comisión Mixta de Cupo, after which the Ertzaintza's reduction
applies. -/
def cupo : Blocker :=
  .gap "the agreement on the State's funding of the extra contributions, made effective in the \
    Comisión Mixta de Cupo, after which paragraph 4 of the twentieth additional provision of the \
    General Social Security Act applies its reduction of the age; the text mirror holds no text \
    that says whether or from when it was made effective"

/-- The funding agreement in the Comisión Coordinadora Estado-Navarra, after which the Policía
Foral's reduction applies. -/
def navarra : Blocker :=
  .gap "the agreement on the State's funding of the extra contributions, made effective in the \
    Comisión Coordinadora Estado-Navarra, after which paragraph 4 of the twentieth additional \
    provision ter of the General Social Security Act applies its reduction of the age; the text \
    mirror holds no text that says whether or from when it was made effective"

/-- Whether letter c) of article 247 lowers the period that article 205.1 a) asks for 65. -/
def share : Blocker :=
  .human partShare "El período mínimo de cotización exigido a los trabajadores a tiempo parcial"
    "Whether the thirty-eight years and six months that article 205.1 a) asks for the age of 65, \
    and the period of each row of the seventh transitional provision, are a «período mínimo de \
    cotización exigido» that letter c) of article 247 lowers by the overall share of part-time \
    work, as it lowers the fifteen years of article 205.1 b). Letter a) counts a period of \
    part-time work by the share of the working day. If letter c) lowers that period too, the \
    lowered period and the days counted shrink by the same overall share; if it does not, the \
    age turns on the share of the working day in each period, which the question does not give."

/-- The earlier rules on the special schemes' reducing coefficients. -/
def schemes : Blocker :=
  .gap "the earlier rules on the reducing coefficients of the age of retirement of the workers of \
    the special schemes who had them recognised on the day the Ley 40/2007, de 4 de diciembre, \
    came into force, which the eleventh transitional provision of the General Social Security \
    Act keeps for them, and which the text mirror does not hold"

/-- Since 2 January 2016: 65 for a person who has paid in for 39 whole years or more by that
age, since every row of the table gives 65 to 38 years and 6 months or more. -/
def statute : Branch Local Answer :=
  { name := "statute"
    summary := "A person who has paid in for 39 whole years or more by the age of 65."
    basis := [entitled, counting, fifteen, gradual, table]
    outcome := fun _ _ =>
      .determined
        { men := .determined { years := 65 } [entitled, gradual, table]
          women := .determined { years := 65 } [entitled, gradual, table] }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 27, by date of birth. -/
def ages27 : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1948, month := 1, day := 1 }
         bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 65 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1960, month := 1, day := 1 }
         bornUntil := some { year := 1961, month := 9, day := 30 }
         age := { years := 65, months := 3 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1961, month := 10, day := 1 }
         age := { years := 65, months := 6 }, basis := [entitled, counting, gradual, table] }] }

/-- A career from 28, by date of birth. -/
def ages28 : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1948, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 65 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 9, day := 30 }
         age := { years := 65, months := 3 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1956, month := 10, day := 1 }
         bornUntil := some { year := 1957, month := 6, day := 30 }
         age := { years := 65, months := 6 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1957, month := 7, day := 1 }
         bornUntil := some { year := 1958, month := 3, day := 31 }
         age := { years := 65, months := 9 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1958, month := 4, day := 1 }
         bornUntil := some { year := 1958, month := 12, day := 31 }
         age := { years := 66 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1959, month := 1, day := 1 }
         bornUntil := some { year := 1960, month := 9, day := 30 }
         age := { years := 66, months := 3 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1960, month := 10, day := 1 }
         age := { years := 66, months := 6 }, basis := [entitled, counting, gradual, table] }] }

/-- A career from 29, by date of birth. -/
def ages29 : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1948, month := 1, day := 1 }
         bornUntil := some { year := 1951, month := 12, day := 31 }
         age := { years := 65 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1952, month := 1, day := 1 }
         bornUntil := some { year := 1952, month := 9, day := 30 }
         age := { years := 65, months := 3 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1952, month := 10, day := 1 }
         bornUntil := some { year := 1953, month := 6, day := 30 }
         age := { years := 65, months := 6 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1953, month := 7, day := 1 }
         bornUntil := some { year := 1954, month := 4, day := 30 }
         age := { years := 65, months := 8 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1954, month := 5, day := 1 }
         bornUntil := some { year := 1955, month := 2, day := 28 }
         age := { years := 65, months := 10 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1955, month := 3, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 66 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 10, day := 31 }
         age := { years := 66, months := 2 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1956, month := 11, day := 1 }
         bornUntil := some { year := 1957, month := 8, day := 31 }
         age := { years := 66, months := 4 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1957, month := 9, day := 1 }
         bornUntil := some { year := 1958, month := 6, day := 30 }
         age := { years := 66, months := 6 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1958, month := 7, day := 1 }
         bornUntil := some { year := 1959, month := 4, day := 30 }
         age := { years := 66, months := 8 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1959, month := 5, day := 1 }
         bornUntil := some { year := 1960, month := 2, day := 29 }
         age := { years := 66, months := 10 }, basis := [entitled, counting, gradual, table] },
       { bornFrom := some { year := 1960, month := 3, day := 1 }
         age := { years := 67 }, basis := [entitled, counting, gradual, table] }] }

/-- A career from 30 to 50, by date of birth. -/
def agesLate : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1948, month := 1, day := 1 }
         bornUntil := some { year := 1948, month := 11, day := 30 }
         age := { years := 65, months := 1 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1948, month := 12, day := 1 }
         bornUntil := some { year := 1949, month := 10, day := 31 }
         age := { years := 65, months := 2 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1949, month := 11, day := 1 }
         bornUntil := some { year := 1950, month := 9, day := 30 }
         age := { years := 65, months := 3 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1950, month := 10, day := 1 }
         bornUntil := some { year := 1951, month := 8, day := 31 }
         age := { years := 65, months := 4 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1951, month := 9, day := 1 }
         bornUntil := some { year := 1952, month := 7, day := 31 }
         age := { years := 65, months := 5 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1952, month := 8, day := 1 }
         bornUntil := some { year := 1953, month := 6, day := 30 }
         age := { years := 65, months := 6 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1953, month := 7, day := 1 }
         bornUntil := some { year := 1954, month := 4, day := 30 }
         age := { years := 65, months := 8 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1954, month := 5, day := 1 }
         bornUntil := some { year := 1955, month := 2, day := 28 }
         age := { years := 65, months := 10 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1955, month := 3, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 66 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 10, day := 31 }
         age := { years := 66, months := 2 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1956, month := 11, day := 1 }
         bornUntil := some { year := 1957, month := 8, day := 31 }
         age := { years := 66, months := 4 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1957, month := 9, day := 1 }
         bornUntil := some { year := 1958, month := 6, day := 30 }
         age := { years := 66, months := 6 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1958, month := 7, day := 1 }
         bornUntil := some { year := 1959, month := 4, day := 30 }
         age := { years := 66, months := 8 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1959, month := 5, day := 1 }
         bornUntil := some { year := 1960, month := 2, day := 29 }
         age := { years := 66, months := 10 }, basis := [entitled, gradual, table] },
       { bornFrom := some { year := 1960, month := 3, day := 1 }
         age := { years := 67 }, basis := [entitled, gradual, table] }] }

/-- A career from 51, by date of birth. -/
def ages51 : Cohorts :=
  { rows :=
      [{ bornFrom := some { year := 1947, month := 1, day := 1 }
         bornUntil := some { year := 1955, month := 12, day := 31 }
         age := { years := 66 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1956, month := 1, day := 1 }
         bornUntil := some { year := 1956, month := 10, day := 31 }
         age := { years := 66, months := 2 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1956, month := 11, day := 1 }
         bornUntil := some { year := 1957, month := 8, day := 31 }
         age := { years := 66, months := 4 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1957, month := 9, day := 1 }
         bornUntil := some { year := 1958, month := 6, day := 30 }
         age := { years := 66, months := 6 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1958, month := 7, day := 1 }
         bornUntil := some { year := 1959, month := 4, day := 30 }
         age := { years := 66, months := 8 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1959, month := 5, day := 1 }
         bornUntil := some { year := 1960, month := 2, day := 29 }
         age := { years := 66, months := 10 }, basis := [entitled, fifteen, gradual, table] },
       { bornFrom := some { year := 1960, month := 3, day := 1 }
         age := { years := 67 }, basis := [entitled, fifteen, gradual, table] }] }

/-- A shorter career whose age would fall before 2013, the table's first year. -/
def early : Exception Local Answer :=
  { name := "before-the-table"
    summary := "A person born before 1948 who has paid in since 27 to 50, or born before 1947 \
      who has paid in since 51."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l =>
      26 < l.careerStart && l.careerStart < 51 && l.born.year < 1948 ||
        l.careerStart == 51 && l.born.year < 1947
    outcome := fun _ _ =>
      .determined { men := .undetermined [beforeTable], women := .undetermined [beforeTable] }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 27: 38 whole years paid in by 65. -/
def career27 : Exception Local Answer :=
  { name := "career-from-27"
    summary := "A person born in 1948 or later who has paid in since 27."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 27 && 1947 < l.born.year
    outcome := fun _ l =>
      .determined { men := ages27.outcome l.born, women := ages27.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 28: 37 whole years paid in by 65. -/
def career28 : Exception Local Answer :=
  { name := "career-from-28"
    summary := "A person born in 1948 or later who has paid in since 28."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 28 && 1947 < l.born.year
    outcome := fun _ l =>
      .determined { men := ages28.outcome l.born, women := ages28.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 29: 36 whole years paid in by 65. -/
def career29 : Exception Local Answer :=
  { name := "career-from-29"
    summary := "A person born in 1948 or later who has paid in since 29."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 29 && 1947 < l.born.year
    outcome := fun _ l =>
      .determined { men := ages29.outcome l.born, women := ages29.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 30 to 50: 35 to 15 whole years paid in by 65. -/
def late : Exception Local Answer :=
  { name := "career-from-30-to-50"
    summary := "A person born in 1948 or later who has paid in since 30 to 50."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => 29 < l.careerStart && l.careerStart < 51 && 1947 < l.born.year
    outcome := fun _ l =>
      .determined { men := agesLate.outcome l.born, women := agesLate.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 51: fifteen years paid in at 66. -/
def career51 : Exception Local Answer :=
  { name := "career-from-51"
    summary := "A person born in 1947 or later who has paid in since 51."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 51 && 1946 < l.born.year
    outcome := fun _ l =>
      .determined { men := ages51.outcome l.born, women := ages51.outcome l.born }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 52: fifteen years paid in at 67, the highest age of article 205.1 a) and of
every row of the table. -/
def career52 : Exception Local Answer :=
  { name := "career-from-52"
    summary := "A person who has paid in since 52."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => l.careerStart == 52
    outcome := fun _ _ =>
      .determined
        { men := .determined { years := 67 } [entitled, fifteen, table]
          women := .determined { years := 67 } [entitled, fifteen, table] }
        [entitled, counting, fifteen, gradual, table] }

/-- A career from 53 or later: fifteen years paid in only after 67. -/
def shorter : Exception Local Answer :=
  { name := "shorter-career"
    summary := "A person who has paid in since 53 or later, with fewer than fifteen years by 67."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => 52 < l.careerStart
    outcome := fun _ _ =>
      .determined { men := .undetermined [working], women := .undetermined [working] }
        [entitled, counting, fifteen, gradual, table] }

/-- A member of the Ertzaintza, from 2 January 2016: the age is lowered by the years worked in
the force, once the funding agreement is made effective. -/
def ertzaintzaForce : Exception Local Answer :=
  { name := "ertzaintza"
    summary := "A member of the Cuerpo de la Ertzaintza, or of the groups brought into it."
    basis := [force20, funding20]
    applies := fun _ l => l.group == .ertzaintza
    outcome := fun _ _ =>
      .determined
        { men := .undetermined [servedErtzaintza, cupo]
          women := .undetermined [servedErtzaintza, cupo] }
        [force20, funding20] }

/-- A member of the Mossos d'Esquadra, from 1 January 2022: the age is lowered by the years
worked in the force. -/
def mossosForce : Exception Local Answer :=
  { name := "mossos-d-esquadra"
    summary := "A member of the Cuerpo de Mossos d'Esquadra."
    basis := [force20bis, funding20bis]
    applies := fun _ l => l.group == .mossos
    outcome := fun _ _ =>
      .determined
        { men := .undetermined [servedMossos], women := .undetermined [servedMossos] }
        [force20bis, funding20bis] }

/-- A member of the Policía Foral de Navarra, from 1 January 2022: the age is lowered by the
years worked in the force, once the funding agreement is made effective. -/
def foralForce : Exception Local Answer :=
  { name := "policia-foral"
    summary := "A member of the Policía Foral de Navarra."
    basis := [force20ter, funding20ter]
    applies := fun _ l => l.group == .foral
    outcome := fun _ _ =>
      .determined
        { men := .undetermined [servedForal, navarra]
          women := .undetermined [servedForal, navarra] }
        [force20ter, funding20ter] }

/-- A part-time worker, from 2 January 2016 to 30 September 2023: whether the period for 65 is
lowered by the overall share of part-time work is left to a person. -/
def partTimeWork : Exception Local Answer :=
  { name := "part-time"
    summary := "A person who has worked part-time during the career."
    basis := [partDays, partShare]
    applies := fun _ l => l.partTime
    outcome := fun _ _ =>
      .determined { men := .undetermined [share], women := .undetermined [share] }
        [partDays, partShare] }

/-- A worker of a special scheme with reducing coefficients recognised in 2007, until 31
December 2021: the earlier rules. -/
def schemesIn2016 : Exception Local Answer :=
  { name := "special-scheme-coefficients"
    summary := "A worker of a special scheme who had reducing coefficients of the age recognised \
      when the Ley 40/2007 came into force."
    basis := [schemes2016]
    applies := fun _ l => l.group == .coefficients
    outcome := fun _ _ =>
      .determined { men := .undetermined [schemes], women := .undetermined [schemes] }
        [schemes2016] }

/-- A worker of a special scheme with reducing coefficients recognised in 2007, from 1 January
2022: the earlier rules. -/
def schemesIn2022 : Exception Local Answer :=
  { name := "special-scheme-coefficients"
    summary := "A worker of a special scheme who had reducing coefficients of the age recognised \
      when the Ley 40/2007 came into force."
    basis := [schemes2022]
    applies := fun _ l => l.group == .coefficients
    outcome := fun _ _ =>
      .determined { men := .undetermined [schemes], women := .undetermined [schemes] }
        [schemes2022] }

/-- Work of an arduous kind, until 31 December 2021. -/
def arduousIn2016 : Exception Local Answer :=
  { name := "arduous-work"
    summary := "A person in a group or activity whose work article 206.1 covers."
    basis := [lowered2016]
    applies := fun _ l => l.arduous
    outcome := fun _ _ =>
      .determined { men := .undetermined [lowering], women := .undetermined [lowering] }
        [lowered2016] }

/-- A disability, until 31 December 2021. -/
def disabilityIn2016 : Exception Local Answer :=
  { name := "disability"
    summary := "A person with a disability that article 206.2 covers."
    basis := [reduced2016]
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined { men := .undetermined [reduction], women := .undetermined [reduction] }
        [reduced2016] }

/-- An earlier law kept by the fourth transitional provision, until 31 December 2021. -/
def earlierIn2016 : Exception Local Answer :=
  { name := "earlier-law"
    summary := "A person for whom the fourth transitional provision keeps an earlier law."
    basis := [chosen2016, aid2016, opted2016, kept2016]
    applies := fun _ l => l.earlierLaw
    outcome := fun _ _ =>
      .determined { men := .undetermined [earlier], women := .undetermined [earlier] }
        [chosen2016, aid2016, opted2016, kept2016] }

/-- From 2 January 2016 to 31 December 2021. -/
def from2016 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2016, month := 1, day := 2 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general := statute
    exceptions :=
      [early, career27, career28, career29, late, career51, career52, shorter, arduousIn2016,
        disabilityIn2016, earlierIn2016, ertzaintzaForce, partTimeWork, schemesIn2016] }

/-- Work of an arduous kind, from 1 January 2022. -/
def arduousIn2022 : Exception Local Answer :=
  { name := "arduous-work"
    summary := "A person in a group or activity whose work article 206.1 covers."
    basis := [lowered2022]
    applies := fun _ l => l.arduous
    outcome := fun _ _ =>
      .determined { men := .undetermined [lowering], women := .undetermined [lowering] }
        [lowered2022] }

/-- A disability, from 1 January 2022. -/
def disabilityIn2022 : Exception Local Answer :=
  { name := "disability"
    summary := "A person with a disability that article 206 bis.1 covers."
    basis := [reduced2022]
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined { men := .undetermined [reductionBis], women := .undetermined [reductionBis] }
        [reduced2022] }

/-- An earlier law kept by the fourth transitional provision, from 1 January 2022. -/
def earlierIn2022 : Exception Local Answer :=
  { name := "earlier-law"
    summary := "A person for whom the fourth transitional provision keeps an earlier law."
    basis := [chosen2022, aid2022, opted2022, kept2022]
    applies := fun _ l => l.earlierLaw
    outcome := fun _ _ =>
      .determined { men := .undetermined [earlier], women := .undetermined [earlier] }
        [chosen2022, aid2022, opted2022, kept2022] }

/-- From 1 January 2022, when article 206.1 takes new words, the disability moves to article
206 bis, and the Act gives the Mossos d'Esquadra and the Policía Foral de Navarra a lower age, to
30 September 2023. -/
def from2022 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2023, month := 9, day := 30 } }
    general := statute
    exceptions :=
      [early, career27, career28, career29, late, career51, career52, shorter, arduousIn2022,
        disabilityIn2022, earlierIn2022, ertzaintzaForce, mossosForce, foralForce, partTimeWork,
        schemesIn2022] }

/-- An earlier law kept by the fourth transitional provision, from 1 October 2023. -/
def earlierIn2023 : Exception Local Answer :=
  { name := "earlier-law"
    summary := "A person for whom the fourth transitional provision keeps an earlier law."
    basis := [chosen2023, aid2023, opted2023, kept2023]
    applies := fun _ l => l.earlierLaw
    outcome := fun _ _ =>
      .determined { men := .undetermined [earlier], women := .undetermined [earlier] }
        [chosen2023, aid2023, opted2023, kept2023] }

/-- From 1 October 2023, when article 247 counts a period of part-time work whole. -/
def from2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 10, day := 1 } }
    general := statute
    exceptions :=
      [early, career27, career28, career29, late, career51, career52, shorter, arduousIn2022,
        disabilityIn2022, earlierIn2023, ertzaintzaForce, mossosForce, foralForce, schemesIn2022] }

/-- Spain's pension-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2016, month := 1, day := 2 } }
    Local := Local
    fromStandard := fun f _ =>
      { born := f.born, careerStart := f.careerStart, arduous := false, disability := false,
        earlierLaw := false, group := .other, partTime := false }
    versions := [from2016, from2022, from2023] }

end OWL.World.ES.Cells.LaborPensionAge
