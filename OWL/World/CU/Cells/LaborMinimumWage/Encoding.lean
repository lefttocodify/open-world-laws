import OWL.World.CU.Cells.LaborMinimumWage.Local

/-!
# Cuba's minimum wage: the encoding

The labour codes, Ley 116/2013 and then Ley 189/2026, give whoever works full time a monthly minimum
and leave its amount to a decision of the Government. The mirror holds two resolutions of the
Ministerio de Trabajo y Seguridad Social that set it: Resolución 29/2020, at 2100 pesos a month from
1 December 2020, and Resolución 14/2026, at 3210 pesos a month from 1 July 2026, with 16.84 pesos
where the wage is earned by an hourly rate. From 18 June 2014 to 30 November 2020 the amount is a
gap, save in the budgeted units from 1 July 2019, whose scale Resolución 25/2019 sets. Resolución
15/2026 sets another scale for the budgeted sector from 1 July 2026, whose figures the mirror holds
from 28 July 2026.

The classes are part-time work, a week of 40 hours, pay by an hourly rate and the workers of the two
armed ministries; the foreigners whom each code leaves out; those who hold the posts of foreign
investment that article 28.2 of Ley 118/2014 speaks of, until 24 September 2026; and, from Ley
189/2026, graduates of special education on a shorter day, foreign investment, prisoners and
seafarers with foreign shipowners.
-/

namespace OWL.World.CU.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- Ley 116/2013, article 110, first sentence: who works full time is owed the monthly minimum. -/
def full2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-110", version := "2014-06-18"
    language := "es"
    quote := "Los trabajadores que laboran a tiempo de trabajo completo tienen derecho a cobrar \
      el salario mínimo mensual." }

/-- Ley 116/2013, article 110, second sentence: part-time, the minimum is proportional. -/
def partial2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-110", version := "2014-06-18"
    language := "es"
    quote := "El salario mínimo de los trabajadores de ocupación parcial es proporcional a la \
      duración del tiempo trabajado." }

/-- Ley 116/2013, article 113: the Council of Ministers approves the country's minimum wage. -/
def fixes2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-113", version := "2014-06-18"
    language := "es"
    quote := "El salario mínimo del país, así como el nivel general de los salarios se aprueban \
      por el Consejo de Ministros, atendiendo al desarrollo económico-social alcanzado, oído el \
      parecer de las organizaciones sindicales correspondientes." }

/-- Ley 116/2013, article 87: the working week is set between 40 and 44 hours. -/
def week2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-87", version := "2014-06-18"
    language := "es"
    quote := "La jornada semanal puede establecerse entre cuarenta y cuarenta y cuatro horas, \
      en dependencia de las labores y la necesidad de reducir gastos." }

/-- Ley 116/2013, fourth final provision: the two ministries approve their own rules on wages. -/
def armed2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-final-cuarta"
    version := "2014-06-18"
    language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de dichas instituciones, aprueban las normas y disposiciones que en materia \
      laboral, salarial y de otras retribuciones monetarias corresponda aplicar a los militares \
      y a sus trabajadores civiles." }

/-- Ley 116/2013, article 4, first paragraph: whose work the Code governs. -/
def scope2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-4"
    version := "2014-06-18", language := "es"
    quote := "Este Código regula las relaciones de trabajo que se establecen entre empleadores \
      radicados en el territorio nacional y las personas nacionales o extranjeras con residencia \
      permanente en el país, para el cumplimiento de los derechos y deberes recíprocos de las \
      partes." }

/-- Ley 116/2013, article 9 a): who is a worker. -/
def worker2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-9"
    version := "2014-06-18", language := "es"
    quote := "trabajador: persona natural cubana o extranjera residente permanente en el \
      territorio nacional con capacidad jurídica, que labora con subordinación a una persona \
      jurídica o natural y percibe por ello una remuneración" }

/-- Ley 116/2013, article 79: temporary residents need a permit to work. -/
def permit2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-79"
    version := "2014-06-18", language := "es"
    quote := "Los extranjeros y las personas sin ciudadanía residentes temporales en Cuba, están \
      obligados a obtener el permiso de trabajo para realizar cualquier labor, en cumplimiento \
      de las disposiciones contenidas al respecto en el Reglamento de este Código." }

/-- Decreto 326/2014, article 224 a): the foreigners who need it are all but permanent residents. -/
def unpermitted2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-224"
    version := "2014-06-18", language := "es"
    quote := "a extranjeros no residentes permanentes en Cuba sin poseer el Permiso de Trabajo o \
      la autorización excepcional prevista en la ley a esos efectos" }

/-- Decreto 326/2014, article 107: who may employ temporary residents, with the permit. -/
def employ2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-107"
    version := "2014-06-18", language := "es"
    quote := "pueden emplear extranjeros y personas sin ciudadanía residentes temporales en Cuba \
      solo cuando posean el Permiso de Trabajo actualizado" }

/-- Decreto 326/2014, article 126 c): the minimum wage is that of the scale's first group. -/
def group2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-126", version := "2014-06-18"
    language := "es"
    quote := "salario mínimo: se corresponde con el salario del primer grupo de complejidad de \
      la escala salarial;" }

/-- Decreto 326/2014, article 14: a shorter day ordered by a commission is paid by its hours. -/
def assessed2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-14", version := "2014-06-18"
    language := "es"
    quote := "En los casos en que las comisiones de Peritaje Médico Laboral dictaminan que \
      estas personas deben trabajar con una jornada de trabajo inferior a la establecida para \
      la entidad, se abona el salario en correspondencia con las horas trabajadas." }

/-- Resolución 25/2019, item Primero: the scale's first group in the budgeted units, at 44 and 40
hours a week. -/
def scale2019 : Cite :=
  { source := "CU", provision := "goc-2019-628-ex13/primero", version := "2019-07-01"
    language := "es"
    quote := "Aprobar la escala y tarifas salariales de aplicación a los trabajadores de todas \
      las categorías ocupacionales que laboran en las unidades presupuestadas: Grupo de \
      Complejidad Coeficiente Salario Escala (pesos) según régimen de trabajo y descanso 44 horas \
      semanales 40 horas semanales I 1.00 400.00 364.00" }

/-- Resolución 25/2019, item Decimoséptimo, 3: the earlier minimum of the scale no longer holds for
the budgeted activity. -/
def void2019 : Cite :=
  { source := "CU", provision := "goc-2019-628-ex13/decimoseptimo", version := "2019-07-01"
    language := "es"
    quote := "Resolución No. 11, dictada por el ministro de Trabajo y Seguridad Social, del 23 de \
      abril de 2005, que aprueba el salario mínimo de la escala." }

/-- Resolución 25/2019, item Decimoctavo: it applies from 1 July 2019. -/
def effect2019 : Cite :=
  { source := "CU", provision := "goc-2019-628-ex13/decimoctavo", version := "2019-07-01"
    language := "es"
    quote := "Lo dispuesto en la presente Resolución se aplica a partir del 1 de julio con los \
      pagos de salarios que se realizan en el mes de agosto de 2019." }

/-- Ley 118/2014, article 28.2: who sets the labour rules of these posts in foreign investment. -/
def posts2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-28"
    version := "2014-06-28", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional pueden decidir, que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico, se desempeñen por personas no residentes \
      permanentes en el país y en esos casos determinar el régimen laboral a aplicar así como los \
      derechos y obligaciones de esos trabajadores." }

/-- Resolución 29/2020, item Primero: 2100 pesos a month. -/
def rate2020 : Cite :=
  { source := "CU", provision := "goc-2020-794-ex69/primero", version := "2021-01-01"
    language := "es"
    quote := "Establecer el salario mínimo del país en 2100 pesos mensuales." }

/-- Resolución 29/2020, second final provision: it applies from 1 December, with the wages paid in
January 2021. -/
def effect2020 : Cite :=
  { source := "CU", provision := "goc-2020-794-ex69/disposicion-final-segunda"
    version := "2021-01-01"
    language := "es"
    quote := "Lo dispuesto en la presente Resolución se aplica a partir del 1ro. de diciembre, \
      con los pagos de salarios que se efectúan en el mes de enero de 2021." }

/-- Resolución 29/2020, item Segundo: the scale's first group, at 44 and 40 hours a week. -/
def scale2020 : Cite :=
  { source := "CU", provision := "goc-2020-794-ex69/segundo", version := "2021-01-01"
    language := "es"
    quote := "Aprobar la escala y tarifas salariales siguientes, de aplicación a todos los \
      trabajadores: Grupo de Complejidad Salario Escala (pesos) según régimen de trabajo y \
      descanso 44 horas semanales 40 horas semanales I 2100 1910" }

/-- Resolución 14/2026, item Primero: 3210 pesos a month. -/
def rate2026 : Cite :=
  { source := "CU", provision := "goc-2026-393-o60/primero", version := "2026-07-01"
    language := "es"
    quote := "Actualizar el salario mínimo de la escala del país, el que queda fijado en 3 210 \
      pesos mensuales." }

/-- Resolución 14/2026, item Segundo: 16.84 pesos where the wage is earned by an hourly rate. -/
def hourly2026 : Cite :=
  { source := "CU", provision := "goc-2026-393-o60/segundo", version := "2026-07-01"
    language := "es"
    quote := "Para los trabajadores que devengan el salario por tarifa horaria, la mínima es de \
      16 pesos con 84 centavos." }

/-- Resolución 14/2026, second final provision: it takes effect from 1 July 2026. -/
def effect2026 : Cite :=
  { source := "CU", provision := "goc-2026-393-o60/disposicion-final-segunda"
    version := "2026-07-01"
    language := "es"
    quote := "La presente Resolución surte efectos a partir del primero de julio de 2026 con \
      los pagos de salarios que se efectúan en el mes de agosto de 2026." }

/-- Resolución 15/2026, item Primero, in the corrected copy: the scale's first group in the budgeted
sector, at 44 and 40 hours a week. -/
def scale2026 : Cite :=
  { source := "CU", provision := "goc-2026-394-o60/primero", version := "2026-07-28"
    language := "es"
    quote := "Aprobar la escala y tarifas salariales de aplicación a los trabajadores de todas \
      las categorías ocupacionales que laboran en sector presupuestado: Grupo de complejidad \
      Salario escala (pesos) según régimen de trabajo y descanso 44 horas semanales 40 horas \
      semanales I 3 210 2 920" }

/-- Resolución 15/2026, first final provision, in the corrected copy: Resolución 29/2020 has no
effect in the budgeted sector. -/
def void2026 : Cite :=
  { source := "CU", provision := "goc-2026-394-o60/disposicion-final-primera"
    version := "2026-07-28"
    language := "es"
    quote := "Dejar sin efecto la Resolución 29, de 25 de noviembre de 2020, del titular de \
      trabajo y Seguridad Social para el sector presupuestado." }

/-- Resolución 15/2026, second final provision: it takes effect from 1 July 2026. -/
def effectScale2026 : Cite :=
  { source := "CU", provision := "goc-2026-394-o60/disposicion-final-segunda"
    version := "2026-07-01"
    language := "es"
    quote := "La presente Resolución surte efectos a partir del primero de julio de 2026 con \
      los pagos de salarios que se efectúan en el mes de agosto de 2026." }

/-- Ley 152/2022, article 109 b): prisoners who work are paid by the country's rules on wages. -/
def prisonPay2022 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-109", version := "2022-11-29"
    language := "es"
    quote := "la remuneración de conformidad con las disposiciones salariales vigentes en el \
      país" }

/-- Ley 189/2026, article 3.1: the Code applies to Cuban workers. -/
def scope2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Este Código se aplica a las relaciones de trabajo individuales que se establecen \
      entre empleadores radicados en el territorio nacional y trabajadoras cubanas" }

/-- Ley 189/2026, article 3.2: the foreigners to whom it applies, by five classifications. -/
def listed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Es aplicable a los extranjeros bajo la clasificación migratoria de residente \
      permanente, provisional, temporal, de inmobiliaria y humanitario, según lo previsto en la \
      legislación migratoria." }

/-- Ley 189/2026, article 248.1: the Council of Ministers fixes the minimum wage each year. -/
def fixes2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-248", version := "2026-09-25"
    language := "es"
    quote := "El salario mínimo del país, el nivel general del salario y los incrementos \
      salariales se fijan anualmente por el Consejo de Ministros, a propuesta del titular del \
      Ministerio de Trabajo y Seguridad Social," }

/-- Ley 189/2026, article 248.2: no one who works full time may be paid less than the minimum. -/
def full2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-248", version := "2026-09-25"
    language := "es"
    quote := "Ninguna persona trabajadora que labore con subordinación a un empleador a tiempo \
      completo, con independencia del sector o forma de gestión donde labore, puede recibir un \
      salario inferior al mínimo establecido en el país." }

/-- Ley 189/2026, article 248.3: part-time, the minimum is proportional. -/
def partial2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-248", version := "2026-09-25"
    language := "es"
    quote := "El salario mínimo de los trabajadores de ocupación parcial es proporcional a la \
      duración del tiempo trabajado." }

/-- Ley 189/2026, article 55.2: part-time pay is at least the minimum in proportion. -/
def hours2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-55", version := "2026-09-25"
    language := "es"
    quote := "La remuneración se abona en proporción al tiempo trabajado, para asegurar la \
      igualdad de trato y que reciban una remuneración ajustada por su trabajo, y el salario \
      percibido no puede ser inferior al salario mínimo legal vigente proporcional a las horas \
      laboradas." }

/-- Ley 189/2026, article 220.1: the working week is set between 40 and 44 hours. -/
def week2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-220", version := "2026-09-25"
    language := "es"
    quote := "La jornada semanal puede establecerse entre cuarenta y cuarenta y cuatro horas, \
      en dependencia de las labores." }

/-- Ley 189/2026, article 35.2: the whole minimum for a graduate of special education. -/
def special2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-35", version := "2026-09-25"
    language := "es"
    quote := "Cuando las comisiones de Peritaje Médico Laboral dictaminan que los egresados de \
      la educación especial deben trabajar con una jornada de trabajo inferior a la \
      establecida, se abona la remuneración en correspondencia con las horas trabajadas, y si \
      es inferior al salario mínimo vigente en el país, se garantiza una remuneración \
      equivalente a este." }

/-- Ley 189/2026, article 430.1: in foreign investment, at least the scale's wage for a post. -/
def foreign2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-430", version := "2026-09-25"
    language := "es"
    quote := "La cuantía de la remuneración de los trabajadores que prestan servicios en las \
      modalidades de la inversión extranjera, no puede ser inferior al que corresponde a cada \
      cargo en la escala salarial vigente." }

/-- Ley 189/2026, article 446.1: on which matters the Code governs the work of prisoners. -/
def prison2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-446", version := "2026-09-25"
    language := "es"
    quote := "Las personas privadas de libertad que cumplen sanciones penales o se encuentran \
      bajo medida cautelar de prisión provisional dentro de los establecimientos \
      penitenciarios, y se incorporan al trabajo dentro o fuera de estos establecimientos, se \
      rigen por lo previsto en este Código en las cuestiones relativas a los adolescentes con \
      edades entre los dieciséis y hasta cumplir los dieciocho años autorizados a incorporarse \
      al trabajo, el régimen de trabajo y descanso, el trabajo extraordinario, el tratamiento \
      laboral y salarial en los días de conmemoración nacional, oficial, feriados y de receso \
      adicional retribuido, la seguridad y salud en el trabajo." }

/-- Ley 189/2026, article 447.2: a special regime adapts the Code on the conditions of their pay. -/
def prisonPay2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-447", version := "2026-09-25"
    language := "es"
    quote := "El régimen laboral especial establece las adecuaciones a lo previsto en este \
      Código, respecto a la incorporación al empleo, la calificación para el cargo, las \
      condiciones de pago de la remuneración y otros descuentos," }

/-- Ley 189/2026, article 449.1: seafarers with foreign shipowners have their own rules. -/
def sea2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-449", version := "2026-09-25"
    language := "es"
    quote := "Para la contratación de la Gente de Mar, que presta servicios en buques de \
      navieras o armadores extranjeros, destinados al transporte de mercancías y pasajeros por \
      vía marítima, lacustre y fluvial, embarcaciones de recreo u otros usos comerciales \
      incluidos los cruceros, los remolcadores, y de aquellos medios navales destinados a las \
      actividades auxiliares o conexas, se establecen una relación de trabajo especial que se \
      rige por las disposiciones normativas específicas." }

/-- Ley 189/2026, tenth special provision: the two ministries approve their own rules on wages. -/
def armed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/disposicion-especial-decima"
    version := "2026-09-25"
    language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de sus instituciones, aprueban las disposiciones normativas que en materia del \
      trabajo, disciplina, solución de conflictos, salarial y de otras retribuciones \
      monetarias, corresponde aplicar a los militares, combatientes y a sus trabajadores \
      civiles." }
/-- Before Resolución 29/2020: the norms that set the amount are not in the mirror. -/
def earlier : Blocker :=
  .gap "the amount of the minimum wage from 18 June 2014 to 30 November 2020: Resolución 11 of 23 \
    April 2005, «que aprueba el salario mínimo de la escala», and the wage scale of Resolución 30 \
    of 25 November 2005, so far as each was in force, both of the Ministerio de Trabajo y \
    Seguridad Social, which the first final provision of Resolución 29/2020 repealed, and which \
    the text mirror does not hold. From 1 July 2019 Resolución 25/2019 leaves both without effect \
    for the budgeted units, and for no other employer"

/-- The scale from 16 September 2021 to 30 June 2026, which the mirror records as not held. -/
def scaleGap2021 : Blocker :=
  .gap "the wording, from 16 September 2021 to 30 June 2026, of item Segundo of Resolución 29/2020 \
    (GOC-2020-794-EX69), the wage scale with its column for a week of 40 hours, which the text \
    mirror records as not held"

/-- The budgeted sector's scale from 1 to 27 July 2026, which the mirror records as not held. -/
def scaleGapJuly2026 : Blocker :=
  .gap "the wording, from 1 to 27 July 2026, of item Primero of Resolución 15/2026 \
    (GOC-2026-394-O60), the wage scale of the budgeted sector with its column for a week of 40 \
    hours, which the text mirror records as not held: the Gazette corrected it on 28 July 2026, \
    and the mirror holds the corrected wording from that day"

/-- The scale of the other employers from 1 July 2026, which the mirror records as not held. -/
def scaleGap2026 : Blocker :=
  .gap "the wording, from 1 July 2026, of item Segundo of Resolución 29/2020 (GOC-2020-794-EX69), \
    the wage scale of the employers outside the budgeted sector, which the text mirror records as \
    not held"

/-- Until 24 September 2026: whether the minimum reaches those who are not permanent residents. -/
def residentScope : Blocker :=
  .human worker2014
    "persona natural cubana o extranjera residente permanente en el territorio nacional"
    "Whether the minimum wage reaches a foreigner or stateless person who is not a permanent \
    resident in Cuba, with or without a work permit. On one reading it does: article 113 of \
    Ley 116/2013 and item Primero of Resolución 29/2020 speak of the minimum wage of the \
    country, and Resolución 14/2026 of the minimum of the country's scale, with no word on \
    residence, so it is owed to everyone who works there. On the other it does not: the right \
    to the minimum is the one that article 110 gives to the workers, whom article 9 a) defines \
    as Cubans and permanent residents, and article 4 limits the Code to them, so no text read \
    gives it to these persons."

/-- The two ministries' rules on wages, under Ley 116/2013. -/
def armedGap2014 : Blocker :=
  .gap "the rules on wages that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    fourth final provision of Ley 116/2013, which the text mirror does not hold: whether they set \
    a minimum wage other than the country's"

/-- From 25 September 2026: whether the minimum reaches foreigners whom the Code does not list. -/
def unlistedScope : Blocker :=
  .human listed2026
    "extranjeros bajo la clasificación migratoria de residente permanente, provisional, temporal, \
    de inmobiliaria y humanitario"
    "Whether the minimum wage reaches a foreigner or stateless person whose migratory \
    classification is none of the five that article 3.2 of Ley 189/2026 lists. On one reading it \
    does: Resolución 14/2026 sets the minimum of the country's scale, with no word on residence, \
    so it is owed to everyone who works there. On the other it does not: the right to the minimum \
    is the one that article 248.2 gives to the working person, and article 3 applies the Code to \
    Cubans and to foreigners under those five, so no text read gives it to the others."

/-- The two ministries' rules on wages, under Ley 189/2026. -/
def armedGap2026 : Blocker :=
  .gap "the rules on wages that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    tenth special provision of Ley 189/2026, which the text mirror does not hold: whether they set \
    a minimum wage other than the country's"

/-- The special regime of prisoners' work. -/
def prisonGap : Blocker :=
  .gap "the specific norm on the work of persons deprived of liberty, to which article 447 of Ley \
    189/2026 leaves the conditions of their pay, and which the text mirror does not hold: whether \
    it sets a minimum wage, and which"

/-- The specific rules on seafarers with foreign shipowners. -/
def seaGap : Blocker :=
  .gap "the specific norms on seafarers who serve on ships of foreign owners or operators, to \
    which article 449.1 of Ley 189/2026 leaves their relation of work, and which the text mirror \
    does not hold: whether they set a minimum wage, and which"

/-- In foreign investment the lowest pay is that of the worker's post. -/
def post : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which article 430.1 of Ley \
    189/2026 makes the lowest pay in foreign investment turn"

/-- A proportion of the monthly minimum, under Ley 116/2013, which the cell does not write. -/
def share2014 : Blocker :=
  .human partial2014 "proporcional a la duración del tiempo trabajado"
    "The text gives the answer: the monthly minimum, in proportion to the time worked. That is one \
    amount for each number of hours, and a cell writes an amount only as a literal. Core has no \
    kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- A proportion of the monthly minimum, under Ley 189/2026, which the cell does not write. -/
def share2026 : Blocker :=
  .human partial2026 "proporcional a la duración del tiempo trabajado"
    "The text gives the answer: the monthly minimum, in proportion to the time worked. That is one \
    amount for each number of hours, and a cell writes an amount only as a literal. Core has no \
    kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- Two readings for a week of 40 hours while the mirror holds the scale. -/
def forty2020 : Blocker :=
  .human scale2020 "según régimen de trabajo y descanso"
    "Whether the minimum for a week of 40 hours is 2100 pesos a month or 1910. Item Primero sets \
    one minimum for the country, and by articles 87 and 110 of Ley 116/2013 a week of 40 hours is \
    a full one: 2100. Article 126 c) of Decreto 326/2014 makes the minimum the salary of the first \
    group of the scale, which item Segundo puts at 1910 for 40 hours."

/-- The same two readings while the mirror holds article 126 c) and no scale. -/
def forty2021 : Blocker :=
  .human group2014 "salario del primer grupo de complejidad"
    "Whether the minimum for a week of 40 hours is the country's one monthly amount, since by \
    articles 87 and 110 of Ley 116/2013 a week of 40 hours is a full one, or the salary that the \
    wage scale gives its first group for 40 hours, if it has a lower one."

/-- The two readings under Ley 189/2026. -/
def fortyNow : Blocker :=
  .human rate2026 "salario mínimo de la escala del país"
    "Whether the minimum for a week of 40 hours is the 3210 pesos of item Primero, since by \
    articles 220.1 and 248.2 of Ley 189/2026 a week of 40 hours is a full one and no one who works \
    full time may be paid less than the country's minimum, or the salary that the wage scale \
    gives its first group for 40 hours, if it has a lower one, since item Primero speaks of the \
    minimum of the scale."

/-- The two readings in the budgeted sector, from 28 July to 24 September 2026. -/
def fortyBudgeted2026 : Blocker :=
  .human scale2026 "según régimen de trabajo y descanso"
    "Whether the minimum for a week of 40 hours in the budgeted sector is 3210 pesos a month or \
    2920. Item Primero of Resolución 14/2026 sets one minimum, and by articles 87 and 110 of Ley \
    116/2013 a week of 40 hours is a full one: 3210. Article 126 c) of Decreto 326/2014 makes the \
    minimum the salary of the first group of the scale, which item Primero of Resolución 15/2026 \
    puts at 2920 for 40 hours."

/-- The two readings in the budgeted sector under Ley 189/2026. -/
def fortyBudgetedNow : Blocker :=
  .human scale2026 "según régimen de trabajo y descanso"
    "Whether the minimum for a week of 40 hours in the budgeted sector is 3210 pesos a month or \
    2920. By articles 220.1 and 248.2 of Ley 189/2026 a week of 40 hours is a full one, and no one \
    who works full time may be paid less than the country's minimum, whatever the sector: 3210. \
    Item Primero of Resolución 14/2026 speaks of the minimum of the scale, and item Primero of \
    Resolución 15/2026 gives the first group of the sector's scale 2920 for 40 hours."

/-- Part-time work from 1 July 2019 to 30 November 2020: a proportion of the scale's first group in
the budgeted units, and of an amount that is a gap elsewhere. -/
def partTime2019 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, scale2019]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ l =>
      if l.regime == .budgetedUnit then .undetermined [share2014]
      else .undetermined [share2014, earlier] }

/-- The budgeted units from 1 July 2019 to 30 November 2020: 400 pesos a month. -/
def budgeted : Exception Local Answer :=
  { name := "budgeted-unit"
    summary := "A worker of a budgeted unit with a full week of 44 hours."
    basis := [scale2019, void2019, effect2019, group2014, full2014]
    applies := fun _ l => l.regime == .budgetedUnit && l.week == .fortyFour
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } }
        [scale2019, group2014, full2014] }

/-- The same units, with a full week of 40 hours: 364 pesos a month. -/
def budgetedForty : Exception Local Answer :=
  { name := "budgeted-unit-forty-hours"
    summary := "A worker of a budgeted unit with a full week of 40 hours."
    basis := [scale2019, void2019, effect2019, group2014, full2014, week2014]
    applies := fun _ l => l.regime == .budgetedUnit && l.week == .forty
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 36400, currency := "CUP" }, per := .month } }
        [scale2019, group2014, full2014, week2014] }

/-- Part-time work before Resolución 29/2020: a proportion of an amount that is a gap. -/
def partTime2014 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [share2014, earlier] }

/-- Part-time work at 2100 pesos a month for the whole time. -/
def partTime2020 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2020]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [share2014] }

/-- Part-time work at 3210 pesos a month for the whole time, under Ley 116/2013. -/
def partTime2026 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2026]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [share2014] }

/-- Part-time work under Ley 189/2026. -/
def partTimeNow : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones."
    basis := [partial2026, hours2026, rate2026]
    applies := fun _ l =>
      l.week == .partTime && (l.regime == .ordinary || l.regime == .notPermanentResident ||
        l.regime == .budgetedUnit)
    outcome := fun _ _ => .undetermined [share2026] }

/-- A week of 40 hours while the mirror holds the scale. -/
def fortyHours2020 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours."
    basis := [rate2020, scale2020, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [forty2020] }

/-- A week of 40 hours from 16 September 2021 to 30 June 2026. -/
def fortyHours2021 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours."
    basis := [rate2020, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [forty2021, scaleGap2021] }

/-- A week of 40 hours from 1 July to 24 September 2026, outside the budgeted sector. -/
def fortyHours2026 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours, outside the budgeted sector."
    basis := [rate2026, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost) && !(l.regime == .budgetedUnit)
    outcome := fun _ _ => .undetermined [forty2021, scaleGap2026] }

/-- A week of 40 hours under Ley 189/2026, outside the budgeted sector. -/
def fortyHoursNow : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours, outside the budgeted sector."
    basis := [rate2026, full2026, week2026]
    applies := fun _ l =>
      l.week == .forty && (l.regime == .ordinary || l.regime == .notPermanentResident)
    outcome := fun _ _ => .undetermined [fortyNow, scaleGap2026] }

/-- The budgeted sector at 40 hours a week, from 1 to 27 July 2026: the scale is a gap. -/
def budgetedFortyJuly2026 : Exception Local Answer :=
  { name := "budgeted-unit-forty-hours"
    summary := "A worker of the budgeted sector with a full week of 40 hours."
    basis := [rate2026, effectScale2026, group2014, full2014, week2014]
    applies := fun _ l => l.regime == .budgetedUnit && l.week == .forty
    outcome := fun _ _ => .undetermined [forty2021, scaleGapJuly2026] }

/-- The same from 28 July to 24 September 2026, with the scale. -/
def budgetedForty2026 : Exception Local Answer :=
  { name := "budgeted-unit-forty-hours"
    summary := "A worker of the budgeted sector with a full week of 40 hours."
    basis := [rate2026, scale2026, void2026, effectScale2026, group2014, full2014, week2014]
    applies := fun _ l => l.regime == .budgetedUnit && l.week == .forty
    outcome := fun _ _ => .undetermined [fortyBudgeted2026] }

/-- The same under Ley 189/2026. -/
def budgetedFortyNow : Exception Local Answer :=
  { name := "budgeted-unit-forty-hours"
    summary := "A worker of the budgeted sector with a full week of 40 hours."
    basis := [rate2026, scale2026, void2026, full2026, week2026]
    applies := fun _ l => l.regime == .budgetedUnit && l.week == .forty
    outcome := fun _ _ => .undetermined [fortyBudgetedNow] }

/-- Pay by an hourly rate, from 1 July to 24 September 2026: 16.84 pesos an hour. -/
def hourlyRate2026 : Exception Local Answer :=
  { name := "hourly-rate"
    summary := "The wage is earned by an hourly rate."
    basis := [hourly2026, effect2026]
    applies := fun _ l =>
      l.hourly && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } }
        [hourly2026] }

/-- Pay by an hourly rate under Ley 189/2026: 16.84 pesos an hour. -/
def hourlyRateNow : Exception Local Answer :=
  { name := "hourly-rate"
    summary := "The wage is earned by an hourly rate."
    basis := [hourly2026]
    applies := fun _ l =>
      l.hourly && (l.regime == .ordinary || l.regime == .notPermanentResident ||
        l.regime == .budgetedUnit)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } }
        [hourly2026] }

/-- A graduate of special education on a shorter day has the whole minimum, 3210 pesos a month. -/
def specialEducation : Exception Local Answer :=
  { name := "special-education"
    summary := "A graduate of special education for whom a medical commission orders a shorter \
    day."
    basis := [special2026, rate2026]
    applies := fun _ l =>
      l.week == .assessed && (l.regime == .ordinary || l.regime == .notPermanentResident ||
        l.regime == .budgetedUnit)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [special2026, rate2026] }

/-- Foreign investment: the scale's wage for the post. -/
def foreignInvestment : Exception Local Answer :=
  { name := "foreign-investment"
    summary := "The worker serves in one of the forms of foreign investment."
    basis := [foreign2026]
    applies := fun _ l =>
      l.regime == .foreignInvestment || l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [scaleGap2026, post] }

/-- Prisoners who work. -/
def prisoner : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works in or outside the prison."
    basis := [prison2026, prisonPay2026, prisonPay2022]
    applies := fun _ l => l.regime == .prisoner
    outcome := fun _ _ => .undetermined [prisonGap] }

/-- Seafarers with foreign shipowners. -/
def seafarer : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sea2026]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- The two armed ministries before Resolución 29/2020. -/
def armedInstitutions2014 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the two armed ministries."
    basis := [armed2014]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2014, earlier] }

/-- The two armed ministries from 1 December 2020 to 24 September 2026. -/
def armedInstitutions2020 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the two armed ministries."
    basis := [armed2014]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2014] }

/-- The two armed ministries under Ley 189/2026. -/
def armedInstitutionsNow : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the two armed ministries."
    basis := [armed2026]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2026] }

/-- Foreigners who are not permanent residents, from 18 to 27 June 2014. -/
def residentFirst : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner ||
        l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [residentScope, earlier] }

/-- The posts of article 28.2 of Ley 118/2014, from 28 June 2014 to 24 September 2026. -/
def investmentPost : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly foreign \
      company, or the parties to an international economic association contract, decided to give \
      to such a person."
    basis := [posts2014]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ =>
      .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
          o de las empresas de capital totalmente extranjero o las partes en los contratos de \
          asociación económica internacional"))
        [posts2014] }

/-- Foreigners who are not permanent residents, from 28 June 2014 to 30 November 2020. -/
def resident2014 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds no post under article 28.2 of Ley 118/2014."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentScope, earlier] }

/-- Foreigners who are not permanent residents, from 1 December 2020 to 24 September 2026. -/
def resident2020 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds no post under article 28.2 of Ley 118/2014."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentScope] }

/-- From 25 September 2026: foreigners under none of the classifications that the code lists. -/
def unlisted2026 : Exception Local Answer :=
  { name := "unlisted-foreigner"
    summary := "A foreigner or stateless person whose migratory classification is none of the five \
      that the labour code lists."
    basis := [scope2026, listed2026, rate2026]
    applies := fun _ l => l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [unlistedScope] }

/-- Item Segundo of Resolución 14/2026 fixes the hourly minimum with no condition on the hours
worked, so it prevails over the proportion of the monthly one. -/
def hourlyOverPartTime : Precedence :=
  { prevails := "hourly-rate", over := "part-time", basis := [hourly2026] }

/-- For the same reason it prevails where the week is of 40 hours. -/
def hourlyOverForty : Precedence :=
  { prevails := "hourly-rate", over := "forty-hours", basis := [hourly2026] }

/-- And where that week is in the budgeted sector. -/
def hourlyOverBudgetedForty : Precedence :=
  { prevails := "hourly-rate", over := "budgeted-unit-forty-hours", basis := [hourly2026] }

/-- Article 35.2 pays the hours worked and then makes up the whole minimum, so it prevails over the
hourly one. -/
def specialOverHourly : Precedence :=
  { prevails := "special-education", over := "hourly-rate", basis := [special2026] }

/-- Ley 116/2013, from 18 to 27 June 2014, before Ley 118/2014: the amount is a gap. -/
def firstDays : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "earlier-amount"
        summary := "Any full-time worker, before Resolución 29/2020."
        basis := [full2014, fixes2014, group2014]
        outcome := fun _ _ => .undetermined [earlier] }
    exceptions := [partTime2014, armedInstitutions2014, residentFirst] }

/-- Ley 116/2013, with Ley 118/2014 and before Resolución 25/2019: the amount is a gap. -/
def since2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2019, month := 6, day := 30 } }
    general :=
      { name := "earlier-amount"
        summary := "Any full-time worker, before Resolución 29/2020."
        basis := [full2014, fixes2014, group2014]
        outcome := fun _ _ => .undetermined [earlier] }
    exceptions := [partTime2014, armedInstitutions2014, resident2014, investmentPost] }

/-- Resolución 25/2019, for the budgeted units; elsewhere the amount is a gap. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 1 }
        stop := some { year := 2020, month := 11, day := 30 } }
    general :=
      { name := "earlier-amount"
        summary := "Any full-time worker outside the budgeted units, before Resolución 29/2020."
        basis := [full2014, fixes2014, group2014]
        outcome := fun _ _ => .undetermined [earlier] }
    exceptions :=
      [partTime2019, budgeted, budgetedForty, armedInstitutions2014, resident2014,
        investmentPost] }

/-- Resolución 29/2020, while the mirror holds its wage scale. -/
def since2020 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 1 }
        stop := some { year := 2021, month := 9, day := 15 } }
    general :=
      { name := "monthly-minimum"
        summary := "Any worker with a full week of 44 hours."
        basis := [rate2020, effect2020, full2014, fixes2014]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
            [rate2020, full2014] }
    exceptions := [partTime2020, fortyHours2020, armedInstitutions2020, resident2020,
      investmentPost] }

/-- Resolución 29/2020, from the day the mirror holds no wording of its wage scale. -/
def since2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 9, day := 16 }
        stop := some { year := 2026, month := 6, day := 30 } }
    general :=
      { name := "monthly-minimum"
        summary := "Any worker with a full week of 44 hours."
        basis := [rate2020, full2014, fixes2014]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
            [rate2020, full2014] }
    exceptions := [partTime2020, fortyHours2021, armedInstitutions2020, resident2020,
      investmentPost] }

/-- Resolución 14/2026, under Ley 116/2013, before the scale of Resolución 15/2026 is held. -/
def fromJuly2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 7, day := 1 }
        stop := some { year := 2026, month := 7, day := 27 } }
    general :=
      { name := "monthly-minimum"
        summary := "Any worker with a full week of 44 hours who is not paid by an hourly rate."
        basis := [rate2026, effect2026, full2014, fixes2014]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
            [rate2026, full2014] }
    exceptions :=
      [hourlyRate2026, partTime2026, fortyHours2026, budgetedFortyJuly2026, armedInstitutions2020,
        resident2020, investmentPost]
    precedence := [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty] }

/-- The same with the scale of Resolución 15/2026, in its corrected wording. -/
def fromScale2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 7, day := 28 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "monthly-minimum"
        summary := "Any worker with a full week of 44 hours who is not paid by an hourly rate."
        basis := [rate2026, effect2026, full2014, fixes2014]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
            [rate2026, full2014] }
    exceptions :=
      [hourlyRate2026, partTime2026, fortyHours2026, budgetedForty2026, armedInstitutions2020,
        resident2020, investmentPost]
    precedence := [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty] }

/-- Resolución 14/2026, under Ley 189/2026. -/
def fromCode2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "monthly-minimum"
        summary := "Any worker with a full week of 44 hours who is not paid by an hourly rate."
        basis := [rate2026, full2026, fixes2026]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
            [rate2026, full2026] }
    exceptions :=
      [hourlyRateNow, partTimeNow, specialEducation, fortyHoursNow, budgetedFortyNow,
        foreignInvestment, prisoner, seafarer, armedInstitutionsNow, unlisted2026]
    precedence :=
      [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty, specialOverHourly] }

/-- Cuba's minimum wage cell. The standard worker has a full week of 44 hours, is not paid by an
hourly rate and is under no special regime. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2014, month := 6, day := 18 } }
    Local := Local
    fromStandard := fun _ _ => { week := .fortyFour, hourly := false, regime := .ordinary }
    versions :=
      [firstDays, since2014, since2019, since2020, since2021, fromJuly2026, fromScale2026,
        fromCode2026] }

end OWL.World.CU.Cells.LaborMinimumWage
