import OWL.World.CU.Cells.LaborMinimumWage.Local

/-!
# Cuba's minimum wage: the encoding

The labour codes, Ley 116/2013 and then Ley 189/2026, give whoever works full time a monthly minimum
and leave its amount to a decision of the Government. The mirror holds three resolutions of the
Ministerio de Trabajo y Seguridad Social that set it: Resolución 11/2005, at 225 pesos a month until
30 November 2020, with 1.18 pesos where the wage is earned by an hourly rate; Resolución 29/2020, at
2100 pesos a month from 1 December 2020; and Resolución 14/2026, at 3210 pesos a month from 1 July
2026, with 16.84 pesos by the hour. Two others set a scale for the budgeted sector: Resolución
25/2019 from 1 July 2019, and Resolución 15/2026 from 1 July 2026, whose figures the mirror holds
from 28 July 2026.

The classes are part-time work, a week of 40 hours, pay by an hourly rate and the workers of the two
armed ministries; until 30 November 2020, companies in the «perfeccionamiento empresarial» and
entities with a wage system of their own; the foreigners whom each code leaves out; those who hold
the posts of foreign investment that article 31.2 of Ley 77/1995 and then article 28.2 of Ley
118/2014 speak of, until 24 September 2026; the workers supplied to companies with foreign
investment and to other foreign entities; the special development zone of Mariel, with 1.9 times the
country's minimum from 1 October 2021; prisoners; seafarers with foreign shipowners; and, from Ley
189/2026, graduates of special education on a shorter day, foreign investment and work abroad.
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

/-- Resolución 11/2005, item Primero: 225 pesos a month. -/
def rate2005 : Cite :=
  { source := "CU", provision := "go-2005-ex12-resolucion-11/primero"
    version := "2005-05-01", language := "es"
    quote := "Elevar el salario mínimo de la escala para los trabajadores de todas las categorías \
      ocupacionales a 225 pesos mensuales." }

/-- Resolución 11/2005, item Primero: 1.18 pesos where the wage is earned by an hourly rate. -/
def hourly2005 : Cite :=
  { source := "CU", provision := "go-2005-ex12-resolucion-11/primero"
    version := "2005-05-01", language := "es"
    quote := "Para los trabajadores que devengan el salario por tarifa horaria, la mínima es de 1 \
      peso con 18 centavos." }

/-- Resolución 11/2005, item Tercero: the minimum of companies in the «perfeccionamiento». -/
def improved2005 : Cite :=
  { source := "CU", provision := "go-2005-ex12-resolucion-11/tercero"
    version := "2005-05-01", language := "es"
    quote := "Las empresas en perfeccionamiento que aplican la escala pagarán el salario mínimo \
      de 225 pesos más el incremento del 30%, a lo cual se les deduce el 5% de contribución a la \
      Seguridad Social. El salario resultante a devengar mensualmente será de 277 pesos con 88 \
      centavos." }

/-- Resolución 11/2005, item Quinto: it applies from 1 May 2005. -/
def effect2005 : Cite :=
  { source := "CU", provision := "go-2005-ex12-resolucion-11/quinto"
    version := "2005-05-01", language := "es"
    quote := "Lo dispuesto en la presente Resolución se aplica a partir del 1ro. de mayo del \
      presente año." }

/-- Resolución 30/2005, item Primero: the first group of the single wage scale. -/
def scale2005 : Cite :=
  { source := "CU", provision := "go-2006-o16-resolucion-30/primero"
    version := "2006-03-28", language := "es"
    quote := "Establecer para todas las categorías ocupacionales la escala salarial única \
      siguiente: Grupos Coeficientes Salario escala (en pesos) I 1,00 225.00" }

/-- Resolución 30/2005, item Cuarto: the added pay of companies in the «perfeccionamiento». -/
def extra2005 : Cite :=
  { source := "CU", provision := "go-2006-o16-resolucion-30/cuarto"
    version := "2006-03-28", language := "es"
    quote := "Las empresas que aplican la escala del Perfeccionamiento Empresarial mantienen una \
      diferencia salarial en relación a las restantes, en forma de pago adicional mensual sobre \
      el salario de la escala única. El pago adicional es de 75 pesos para los grupos del I al \
      XIII de la escala única" }

/-- Resolución 30/2005, item Duodécimo: the two armed ministries order what applies to them. -/
def armed2005 : Cite :=
  { source := "CU", provision := "go-2006-o16-resolucion-30/decimosegundo"
    version := "2006-03-28", language := "es"
    quote := "En el caso de los ministerios de las Fuerzas Armadas Revolucionarias y del Interior \
      se aplica lo que dispongan dichos organismos, a partir de lo establecido en la presente \
      Resolución." }

/-- Decreto 326/2014, article 130: the same monthly salary is divided by the hours of a week of 44
or of 40. -/
def hours2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-130"
    version := "2014-06-18", language := "es"
    quote := "En el sistema de pago a sueldo, las deducciones se calculan multiplicando las horas \
      dejadas de laborar por ausencias, interrupciones e infracciones del horario, por el \
      coeficiente que resulte de dividir el sueldo mensual entre: a) 190.6 horas cuando la \
      jornada de trabajo es de cuarenta y cuatro (44) horas semanales; b) 173.3 horas cuando la \
      jornada es de cuarenta (40) horas semanales" }

/-- Decreto 326/2014, seventh transitional provision: the companies in that system keep the rules
made for them. -/
def ownRules2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/disposicion-transitoria-septima"
    version := "2014-06-18", language := "es"
    quote := "Las organizaciones superiores de dirección y las empresas que implantan el Sistema \
      de Dirección y Gestión Empresarial, continúan aplicando las disposiciones establecidas de \
      modo específico para ellas en la legislación vigente, en lo que no se oponga a lo que por \
      el presente Reglamento se dispone." }

/-- Resolución 29/2020, first final provision, 20: one of the wage systems of a sector that it
repeals. -/
def systems2020 : Cite :=
  { source := "CU", provision := "goc-2020-794-ex69/disposicion-final-primera"
    version := "2021-01-01", language := "es"
    quote := "Resolución 35, del 15 de septiembre de 2011, que establece el sistema salarial del \
      Sistema Bancario Nacional." }

/-- Resolución 25/2019, item Decimoséptimo: what it leaves without effect, it leaves so for the
budgeted activity. -/
def budgetedOnly2019 : Cite :=
  { source := "CU", provision := "goc-2019-628-ex13/decimoseptimo"
    version := "2019-07-01", language := "es"
    quote := "Se deja sin efecto, para la actividad presupuestada, la aplicación de las \
      resoluciones siguientes:" }

/-- Ley 77/1995, article 31.2: who sets the labour rules of these posts in foreign investment. -/
def posts1995 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-31"
    version := "1995-09-06", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional, pueden decidir que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico se desempeñen por personas no residentes \
      permanentes en el país y, en esos casos, determinar el régimen laboral a aplicar y los \
      derechos y obligaciones de esos trabajadores." }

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

/-- Ley 116/2013, article 8: the Code holds in foreign investment and in branches of foreign
companies, with the adaptations of other norms. -/
def branches2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-8"
    version := "2014-06-18", language := "es"
    quote := "En las modalidades de la inversión extranjera, sucursales y agentes de sociedades \
      mercantiles extranjeras radicadas en Cuba se cumple en materia de trabajo, lo establecido \
      en este Código y su legislación complementaria, con las adecuaciones que establezca la Ley \
      de la Inversión Extranjera y las disposiciones legales a tales efectos." }

/-- Resolución 16/2014, second final provision: the norm on work under foreign investment before it.
-/
def earlier2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/disposicion-final-segunda"
    version := "2014-06-28", language := "es"
    quote := "Se deroga la Resolución No. 23 de 24 de octubre de 2003 del Ministro de Trabajo y \
      Seguridad Social" }

/-- Resolución 16/2014, article 14: from what least wage the wages of supplied workers are set. -/
def supply2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/articulo-14"
    version := "2014-06-28", language := "es"
    quote := "Para fijar los salarios se parte de un mínimo, equivalente al salario promedio al \
      cierre del año anterior en el país, en el momento de la negociación." }

/-- Resolución 14/2018, article 13: the same, at the time of the contract for the supply of workers.
-/
def supply2018 : Cite :=
  { source := "CU", provision := "goc-2018-503-ex38/articulo-13"
    version := "2018-09-01", language := "es"
    quote := "Para fijar los salarios se parte de un mínimo, equivalente al salario promedio al \
      cierre del año anterior en el país, en el momento de la negociación del Contrato de \
      Suministro de Fuerza de Trabajo." }

/-- Resolución 42/2014, item Primero: the workers and the employers to whom its coefficient applies.
-/
def reach2014 : Cite :=
  { source := "CU", provision := "go-2014-ex53-resolucion-42/primero"
    version := "2014-12-16", language := "es"
    quote := "Se fija en dos (2) el coeficiente a tener en cuenta para el pago del salario por \
      la entidad empleadora a los trabajadores cubanos y extranjeros residentes permanentes en \
      Cuba que prestan servicios en las empresas mixtas o de capital totalmente extranjero y por \
      las empresas mixtas autorizadas a contratar directamente su fuerza de trabajo." }

/-- Resolución 42/2014, item Tercero: no post falls below the country's average wage of the year
before. -/
def floor2014 : Cite :=
  { source := "CU", provision := "go-2014-ex53-resolucion-42/tercero"
    version := "2014-12-16", language := "es"
    quote := "La aplicación de esta norma no puede implicar que ningún cargo se quede por debajo \
      del salario medio del país del año anterior, ni del que cobra el trabajador actualmente." }

/-- Resolución 42/2014, item Cuarto: it applies to the wages earned from October 2014. -/
def earned2014 : Cite :=
  { source := "CU", provision := "go-2014-ex53-resolucion-42/cuarto"
    version := "2014-12-16", language := "es"
    quote := "Lo dispuesto en la presente Resolución comienza a aplicarse con los pagos de \
      salario devengados a partir del mes de octubre de 2014." }

/-- Resolución 33/2020, article 12.2: for supplied workers, at least the scale's wage for the post.
-/
def supply2021 : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/articulo-12"
    version := "2021-01-01", language := "es"
    quote := "El salario acordado no puede ser inferior al que corresponde a cada cargo en la \
      escala salarial vigente." }

/-- Resolución 33/2020, fourth final provision: it applies from 1 December, with the wages paid in
January 2021. -/
def effectSupply : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/disposicion-final-cuarta"
    version := "2021-01-01", language := "es"
    quote := "Lo dispuesto en la presente Resolución se aplica a partir del 1ro. de diciembre, \
      con los pagos de salarios que se efectúan en el mes de enero de 2021." }

/-- Resolución 33/2020, only special provision: who works there keeps the income received. -/
def keepSupply : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/disposicion-especial-unica"
    version := "2021-01-01", language := "es"
    quote := "A la entrada en vigor de la presente, los trabajadores que laboran en las \
      entidades de la inversión extranjera, no pueden deteriorar los ingresos que reciben." }

/-- Resolución 56/2026, article 7.2: the same floor. -/
def supply2026 : Cite :=
  { source := "CU", provision := "goc-2026-489-o73/articulo-7"
    version := "2026-09-03", language := "es"
    quote := "La remuneración acordada no puede ser inferior al que corresponde a cada cargo en \
      la escala salarial vigente." }

/-- Resolución 56/2026, first special provision: who works in foreign investment keeps the income
received. -/
def keepInvestment : Cite :=
  { source := "CU", provision := "goc-2026-489-o73/disposicion-especial-primera"
    version := "2026-09-03", language := "es"
    quote := "Con la entrada en vigor de la presente Resolución, los trabajadores que laboran en \
      las modalidades de inversión extranjera. no pueden recibir ingresos inferiores a los que \
      perciben." }

/-- Resolución 20/2015, item Tercero: the norm on the staff of foreign entities before it. -/
def earlierStaff : Cite :=
  { source := "CU", provision := "go-2015-o40-resolucion-20/tercero"
    version := "2015-09-29", language := "es"
    quote := "Se deroga la Resolución No. 33 de 30 de mayo de 2007" }

/-- Resolución 20/2015, article 22: the staff supplied to foreign entities are paid from the least
wages that the ministry approved for each post. -/
def staffPay : Cite :=
  { source := "CU", provision := "go-2015-o40-resolucion-20/articulo-22"
    version := "2015-09-29", language := "es"
    quote := "La entidad empleadora efectúa el pago a los trabajadores por la remuneración por \
      el trabajo en pesos cubanos, a partir de los salarios mínimos aprobados por el Ministerio \
      de Trabajo y Seguridad Social para los cargos autorizados a contratar a las entidades \
      extranjeras." }

/-- Resolución 62/2026, second final provision: the norm on the same staff before it. -/
def staffRepeal : Cite :=
  { source := "CU", provision := "goc-2026-580-o82/disposicion-final-segunda"
    version := "2026-10-02", language := "es"
    quote := "Derogar la Resolución 61, de 31 de mayo de 2021, del titular del Ministerio de \
      Trabajo y Seguridad Social." }

/-- Resolución 62/2026, article 8.2: for the same staff, at least the scale's wage for the post. -/
def staffFloor : Cite :=
  { source := "CU", provision := "goc-2026-580-o82/articulo-8"
    version := "2026-10-02", language := "es"
    quote := "La remuneración acordada no puede ser inferior a la que corresponda a cada cargo \
      según la escala salarial vigente." }

/-- Resolución 62/2026, first special provision: who works in a foreign commercial representation
keeps the income received. -/
def keepStaff : Cite :=
  { source := "CU", provision := "goc-2026-580-o82/disposicion-especial-primera"
    version := "2026-10-02", language := "es"
    quote := "Con la entrada en vigor de la presente, los trabajadores que laboran en las \
      representaciones comerciales extranjeras, no pueden recibir ingresos inferiores a los que \
      perciben." }

/-- Resolución 42/2020, item Séptimo: the norms on the zone of Mariel before it. -/
def zoneRepeal : Cite :=
  { source := "CU", provision := "goc-2020-807-ex69/septimo"
    version := "2021-01-01", language := "es"
    quote := "Derogar las resoluciones 49, del 20 de septiembre de 2013 y 14, del 8 de abril de \
      2014, ambas dictadas por la Ministra de Trabajo y Seguridad Social." }

/-- Resolución 42/2020, item Tercero: with a foreign concessionaire or user, at least the scale's
wage for the post. -/
def zoneFloor : Cite :=
  { source := "CU", provision := "goc-2020-807-ex69/tercero"
    version := "2021-01-01", language := "es"
    quote := "el salario acordado no puede ser inferior al que corresponde a cada cargo en la \
      escala vigente." }

/-- Resolución 42/2020, item Tercero, second paragraph: who works there keeps the wage received. -/
def keepZone : Cite :=
  { source := "CU", provision := "goc-2020-807-ex69/tercero"
    version := "2021-01-01", language := "es"
    quote := "A la entrada en vigor de la presente, los trabajadores que laboran en las \
      entidades de la inversión extranjera, no pueden deteriorar los salarios que reciben." }

/-- Resolución 42/2020, item Octavo: it applies from 1 December, with the wages paid in January
2021. -/
def zoneEffect : Cite :=
  { source := "CU", provision := "goc-2020-807-ex69/octavo"
    version := "2021-01-01", language := "es"
    quote := "Lo dispuesto en la presente Resolución se aplica a partir del 1ro. de diciembre, \
      con los pagos de salarios que se efectúan en el mes de enero de 2021." }

/-- Ley 118/2014, second special provision: in the special development zones that law applies with
the adaptations of the special norms made for them. -/
def zoneAdapted : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-especial-segunda"
    version := "2014-06-28", language := "es"
    quote := "Las disposiciones de esta Ley, su Reglamento y las normas complementarias, son de \
      aplicación a la inversión extranjera que se establezca en las zonas especiales de \
      desarrollo con las adecuaciones que dispongan las normas especiales que para ellas se \
      dicten y siempre que no se opongan a su funcionamiento." }

/-- Resolución 78/2021, item Primero: to whom the wage regime of the zone applies. -/
def zoneReach : Cite :=
  { source := "CU", provision := "goc-2021-927-ex87/primero"
    version := "2021-10-01", language := "es"
    quote := "Establecer el régimen especial salarial para la Zona Especial de Desarrollo \
      Mariel, en lo adelante ZED Mariel, de aplicación a los concesionarios, usuarios y \
      entidades que intervienen en el desarrollo de infraestructuras en la Zona." }

/-- Resolución 78/2021, item Tercero: 1.9 times the country's minimum. -/
def zoneRate : Cite :=
  { source := "CU", provision := "goc-2021-927-ex87/tercero"
    version := "2021-10-01", language := "es"
    quote := "Establecer que el salario mínimo en la ZED Mariel es equivalente a 1,9 veces al \
      mínimo establecido en el país." }

/-- Resolución 78/2021, fourth final provision: it is in force from 1 October 2021. -/
def zoneStart : Cite :=
  { source := "CU", provision := "goc-2021-927-ex87/disposicion-final-cuarta"
    version := "2021-10-01", language := "es"
    quote := "Lo dispuesto en la presente Resolución entra en vigor a partir del 1ro. de octubre \
      de 2021." }

/-- Ley 189/2026, article 7: the Code holds in foreign investment, in foreign representations and in
the special development zones, with the adaptations of specific norms. -/
def zones2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-7"
    version := "2026-09-25", language := "es"
    quote := "En las modalidades de la inversión extranjera, en las representaciones comerciales \
      extranjeras radicadas en Cuba y en las zonas especiales de desarrollo se cumple en materia \
      de trabajo lo establecido en este Código y su legislación complementaria, con las \
      adecuaciones que establecen las disposiciones normativas específicas dictadas a tales \
      efectos, siempre que no afecte los derechos y garantías de los trabajadores." }

/-- Ley 62/1987, article 31.1 a): prisoners are paid for the work they do. -/
def paid1999 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-31"
    version := "1999-03-15", language := "es"
    quote := "se les remunera por el trabajo socialmente útil que realizan" }

/-- Decreto-Ley 81/2023, article 6 k): prisoners are paid by the forms and systems of pay of the
entity where they work. -/
def prisonPay2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-6"
    version := "2024-03-17", language := "es"
    quote := "el trabajo se remunera en correspondencia con las formas y sistemas de pago que se \
      aplican en la entidad donde laboran, con las adecuaciones que se establecen en este \
      Decreto-Ley" }

/-- Decreto-Ley 81/2023, first final provision: who completes it. -/
def prisonRules2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/primero"
    version := "2024-03-17", language := "es"
    quote := "Los ministerios del Interior y de Finanzas y Precios, dentro de los sesenta días \
      hábiles siguientes a la fecha de entrada en vigor del presente Decreto-Ley, establecen las \
      disposiciones complementarias necesarias para su cumplimiento." }

/-- Decreto-Ley 81/2023, only special provision: the ministry of the armed forces adapts it. -/
def forces2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/disposicion-especial-unica"
    version := "2024-03-17", language := "es"
    quote := "El Ministerio de las Fuerzas Armadas Revolucionarias a partir de sus \
      particularidades, adecua lo dispuesto en este Decreto-Ley y aprueba las disposiciones \
      normativas aplicables a los militares y a las personas civiles privadas de libertad que \
      trabajan dentro o fuera de los establecimientos penitenciarios." }

/-- Resolución 467/2019, fifth final provision: the norms on hiring seafarers before it. -/
def sailorRepeal : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/disposicion-final-quinta"
    version := "2020-07-09", language := "es"
    quote := "Se derogan la Resolución 114, de 7 de abril de 2009 y la Resolución 408, de 7 de \
      octubre de 2011, ambas dictadas por el Ministro del Transporte." }

/-- Resolución 467/2019, article 4: seafarers hired by a foreign shipowner count as employed abroad
and have the whole wage that their contract states. -/
def sailor2020 : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/articulo-4"
    version := "2020-07-09", language := "es"
    quote := "Los marinos contratados por EL EMPLEADOR, se consideran como trabajadores \
      asalariados en el exterior y reciben el ciento por ciento del salario total pactado en el \
      contrato de enrolo" }

/-- Resolución 467/2019, first final provision: who sets the rules on their conditions of work. -/
def procedure2020 : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/disposicion-final-primera"
    version := "2020-07-09", language := "es"
    quote := "El Director General del Grupo Empresarial de Transporte Marítimo Portuario, GEMAR, \
      dicta el procedimiento para la selección y permanencia de la Gente de Mar en el Registro \
      de Datos de la Empresa SELECMAR y sobre las condiciones laborales" }

/-- Ley 189/2026, article 444: who works abroad has the labour rights that specific norms give. -/
def abroad2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-444"
    version := "2026-09-25", language := "es"
    quote := "Durante el período en que la persona trabajadora labora en el exterior, le asisten \
      los derechos del trabajo y la seguridad social que le correspondan, según lo previsto en \
      las disposiciones normativas específicas." }

/-- Three readings of the minimum in the companies of the «perfeccionamiento empresarial». -/
def improvedAmount : Blocker :=
  .human improved2005 "salario mínimo de 225 pesos más el incremento del 30%"
    "Whether the minimum in these companies is 277.88 pesos a month, 300 or 225. Item Tercero of \
    Resolución 11/2005 has them pay the minimum of 225 pesos with 30 per cent more and a \
    deduction, 277.88. Item Cuarto of the later Resolución 30/2005 gives them 75 pesos a month \
    over the first group of the single scale, 300, and its item Decimotercero repeals what goes \
    against it. Article 126 of Decreto 326/2014, later than both, makes the minimum the salary of \
    the first group of the scale, 225, and counts added payments in the basic salary and not in \
    the minimum. For pay by an hourly rate neither resolution names an amount of these companies."

/-- The rules made for the companies of that system, which are not held. -/
def improvedRules : Blocker :=
  .gap "the rules made for the companies that apply the Sistema de Dirección y Gestión \
    Empresarial, which the seventh transitional provision of Decreto 326/2014 keeps in force, \
    Decreto 281 of 16 August 2007 among them, and which the text mirror does not hold: whether \
    they set a minimum wage from 18 June 2014 to 30 November 2020, and which"

/-- The wage systems of single companies and sectors, which are not held. -/
def ownSystems : Blocker :=
  .gap "the resolutions that gave one company, group or sector a wage system or a scale of its \
    own, in force on some day from 18 June 2014 to 30 November 2020, such as Resolución 35 of 15 \
    September 2011, on the banks, and the others that the first final provision of Resolución \
    29/2020 lists and repeals, which the text mirror does not hold: whether the first group of \
    any had a salary other than 225 pesos, since article 126 c) of Decreto 326/2014 makes the \
    salary of the first group the minimum"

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
    country, Resolución 11/2005 of the minimum of the scale for the workers of every category, \
    and Resolución 14/2026 of the minimum of the country's scale, with no word on residence, so \
    it is owed to everyone who works there. On the other it does not: the right \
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

/-- From 18 to 27 June 2014: the rules on work under foreign investment. -/
def investmentGap : Blocker :=
  .gap "Resolución 23 of 24 October 2003 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 16/2014, on work under foreign investment, repeals from 28 June 2014, and which \
    is not in the text mirror: whether it sets a least wage for the workers whom an employing \
    entity supplies, and which"

/-- The same days and the same norm, for those whom no employing entity supplies. -/
def directGap : Blocker :=
  .gap "Resolución 23 of 24 October 2003 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 16/2014, on work under foreign investment, repeals from 28 June 2014, and which \
    is not in the text mirror: whether it sets a least wage for those who work there and whom no \
    employing entity supplies, and which"

/-- From 28 June to 30 September 2014: what the least wage of article 14 binds. -/
def supplyOpen : Blocker :=
  .human supply2014 "se parte de un mínimo"
    "Two readings stand. The article sets the least wage of supplied workers: no wage may be set \
    under the country's average wage at the close of the year before the negotiation. Or it only \
    says where the parties start when they set the wages, among the elements of article 13, and \
    the least that a worker is owed stays the 225 pesos a month of every worker, since article 8 \
    of Ley 116/2013 applies the Code there. A person has to decide which holds."

/-- The figure on which article 14 of Resolución 16/2014 turns. -/
def averageBefore : Blocker :=
  .fact "the country's average wage at the close of the year before the wage was negotiated, \
    from which article 14 of Resolución 16/2014 starts, and which no text in the mirror states"

/-- The figure on which item Tercero of Resolución 42/2014 turns. -/
def average : Blocker :=
  .fact "the country's average wage of the year before, under which item Tercero of Resolución \
    42/2014 lets no post fall, and which no text in the mirror states"

/-- The other half of the same floor. -/
def paidBefore : Blocker :=
  .fact "what the worker was already paid when Resolución 42/2014 was applied, under which its \
    item Tercero lets no post fall either"

/-- From 1 December 2020 to 2 September 2026, for workers supplied to foreign investment. -/
def post2020 : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which article 12.2 of \
    Resolución 33/2020 makes the least wage of supplied workers turn"

/-- From 1 December 2020 to 2 September 2026, the other half of the same floor. -/
def paidSupply : Blocker :=
  .fact "what the worker received when Resolución 33/2020 came into force, if they worked under \
    foreign investment then, which its only special provision lets nobody lower"

/-- From 1 December 2020 to 30 September 2021, with a foreign concessionaire of the zone. -/
def postZone : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which item Tercero of \
    Resolución 42/2020 makes the least wage turn"

/-- On the same days, the other half of the same floor. -/
def paidZone : Blocker :=
  .fact "the wage the worker received when Resolución 42/2020 came into force, if they worked \
    under foreign investment then, which the second paragraph of its item Tercero lets nobody lower"

/-- From 3 to 24 September 2026, for workers supplied to foreign investment. -/
def postSupply : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which article 7.2 of \
    Resolución 56/2026 makes the least pay of supplied workers turn"

/-- From 3 September 2026, the other half of the floor by post in foreign investment. -/
def paidInvestment : Blocker :=
  .fact "what the worker received when Resolución 56/2026 came into force, on 3 September 2026, if \
    they worked in one of the forms of foreign investment then, under which its first special \
    provision lets nobody's income fall"

/-- From 29 September 2015 to 30 May 2021, for the staff of foreign entities. -/
def postStaff : Blocker :=
  .fact "the post the worker holds, since article 22 of Resolución 20/2015 has a least wage for \
    each post that a foreign entity may hire"

/-- From 2 October 2026, for the staff of foreign entities. -/
def postNow : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which article 8.2 of \
    Resolución 62/2026 makes the least pay of supplied staff turn"

/-- On the same days, the other half of the same floor, in commercial representations only. -/
def paidStaff : Blocker :=
  .fact "what the worker received when Resolución 62/2026 came into force, on 2 October 2026, if \
    they worked in a foreign commercial representation then, under which its first special \
    provision lets nobody's income fall; it does not name the other foreign companies, branches \
    and institutions"

/-- From 18 June 2014 to 28 September 2015: the rules on staff supplied to foreign entities. -/
def staffGap2014 : Blocker :=
  .gap "Resolución 33 of 30 May 2007 of the Ministro de Trabajo y Seguridad Social, on the \
    labour regime of the staff hired to serve in branches of foreign companies, which Resolución \
    20/2015 repeals and which is not in the text mirror. Article 8 of Ley 116/2013 applies the \
    Code there with the adaptations of other norms: whether that resolution sets a least wage, \
    and which"

/-- From 29 September 2015 to 30 May 2021: the least wages of article 22 of Resolución 20/2015. -/
def staffMinimums : Blocker :=
  .gap "the least wages that the Ministerio de Trabajo y Seguridad Social approved for the posts \
    that foreign entities may hire, in force on some day from 29 September 2015 to 30 May 2021, \
    from which article 22 of Resolución 20/2015 has the staff paid, and which the text mirror \
    does not hold"

/-- From 31 May 2021 to 1 October 2026: the rules on staff supplied to foreign entities. -/
def staffGap2021 : Blocker :=
  .gap "Resolución 61 of 31 May 2021 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 62/2026 repeals by name, and whose text was not found. Resolución 20/2015 before \
    it has the staff paid from the least wages approved for each post, and Resolución 62/2026 \
    after it sets the wage of the post in the scale as the least: whether Resolución 61/2021 set \
    a least wage, and which"

/-- From 18 June 2014 to 30 November 2020: the rules on wages in the zone of Mariel. -/
def zoneGap : Blocker :=
  .gap "Resolución 49 of 20 September 2013 and Resolución 14 of 8 April 2014 of the Ministra de \
    Trabajo y Seguridad Social, which Resolución 42/2020, on the pay of workers in the Zona \
    Especial de Desarrollo Mariel, repeals, and which are not in the text mirror: whether they \
    set a least wage for those who work in the zone, and which"

/-- A proportion of the minimum of the zone, which the cell does not write. -/
def zoneShare : Blocker :=
  .human zoneRate "equivalente a 1,9 veces al mínimo establecido en el país"
    "The text gives the answer: 1.9 times the country's minimum for part-time work, which is the \
    monthly minimum in proportion to the time worked. That is one amount for each number of \
    hours, and a cell writes an amount only as a literal. Core has no kind for an answer the \
    text gives and a cell cannot write, so `human` stands in for it."

/-- A week of 40 hours in the zone. -/
def zoneForty : Blocker :=
  .human zoneRate "mínimo establecido en el país"
    "Whether the minimum of the zone for a week of 40 hours is 1.9 times the one monthly amount \
    of the country, or 1.9 times the salary that the wage scale gives its first group for 40 \
    hours, if the country's own minimum for that week is the lower one. The question is the one \
    that `forty-hours` leaves open for the country."

/-- Pay by an hourly rate in the zone, from 1 July 2026. -/
def zoneHour : Blocker :=
  .human zoneRate "mínimo establecido en el país"
    "Whether the minimum of who is paid by an hourly rate in the zone is 1.9 times the 16.84 \
    pesos an hour of item Segundo of Resolución 14/2026, that is 31.996 pesos, or whether item \
    Tercero speaks only of the country's monthly minimum, so that 6099 pesos a month are owed \
    for the full time and no hourly amount is set."

/-- A graduate of special education on a shorter day in the zone, from 25 September 2026. -/
def zoneAssessed : Blocker :=
  .human special2026 "se garantiza una remuneración equivalente a este"
    "Whether article 35.2 of Ley 189/2026 guarantees this graduate, in the zone, the 3210 pesos \
    of the country's minimum, which it names, or the 6099 pesos of the minimum that holds in the \
    zone."

/-- From 25 September 2026: two floors with a foreign concessionaire or user of the zone. -/
def zoneForeign : Blocker :=
  .human foreign2026 "no puede ser inferior al que corresponde a cada cargo en la escala \
    salarial vigente"
    "Which floor holds for who works for a foreign concessionaire or user of the zone. Article \
    430.1 of Ley 189/2026 sets the wage of the post in the scale for all the forms of foreign \
    investment. Resolución 78/2021 sets a minimum of the zone, 1.9 times the country's, 6099 \
    pesos a month, and its first final provision leaves Resolución 29/2020, with its scale, \
    without effect in the companies there; article 7 of the law keeps such adaptations so long \
    as they do not affect the rights of workers. If both hold, the higher is the least."

/-- From 18 June 2014 to 28 November 2022: the least pay of prisoners who work. -/
def prisonOpen1999 : Blocker :=
  .human paid1999 "se les remunera por el trabajo socialmente útil que realizan"
    "Two readings stand. The Penal Code of 1987 has prisoners paid for their work and states no \
    least pay; read as the whole of what they are owed, it gives none. Article 9 a) of Ley \
    116/2013 counts as a worker any Cuban or permanent resident who works for pay under another, \
    and no provision of that Code leaves prisoners out: then they have the country's minimum by \
    its article 110. A person has to decide which holds."

/-- From 29 November 2022 to 16 March 2024: the least pay of prisoners who work. -/
def prisonOpen2022 : Blocker :=
  .human prisonPay2022 "de conformidad con las disposiciones salariales vigentes en el país"
    "Two readings stand. The rules on wages in force in the country take in the one that sets \
    the country's minimum, so a prisoner who works full time has it. Or the article only says by \
    which rules the pay is reckoned, as its item a) gives the rights of the Code only so far as \
    they are applicable, and names no minimum. A person has to decide which holds."

/-- From 17 March 2024 to 24 September 2026: the same, under Decreto-Ley 81/2023. -/
def prisonOpen2024 : Blocker :=
  .human prisonPay2024 "en correspondencia con las formas y sistemas de pago que se aplican en \
    la entidad donde laboran"
    "Two readings stand. The prisoner is paid as the other workers of the entity are, and by \
    article 109 b) of Ley 152/2022 under the rules on wages in force in the country, so the \
    country's minimum is the least. Or the special regime states all that holds for the pay of \
    prisoners: it names no least, and its article 4 lists the matters that the general \
    legislation governs, with no word on the pay of ordinary work. A person has to decide which \
    holds."

/-- From 25 September 2026: the same, under Ley 189/2026. -/
def prisonOpen2026 : Blocker :=
  .human prisonPay2026 "las condiciones de pago de la remuneración"
    "Two readings stand. Article 248.2 lets no one who works full time under an employer be paid \
    less than the country's minimum, whatever the sector, and Decreto-Ley 81/2023 has prisoners \
    paid as the entity where they work pays. Or article 446.1 lists the matters on which the \
    Code governs their work, with no word on ordinary pay, and article 447.2 leaves the \
    conditions of pay to the special regime, which names no least. A person has to decide which \
    holds."

/-- From 17 March 2024: the rules that complete Decreto-Ley 81/2023. -/
def prisonGap : Blocker :=
  .gap "the complementary provisions on the work of persons deprived of liberty that the first \
    final provision of Decreto-Ley 81/2023 orders from the ministries of the interior and of \
    finance and prices, and which the text mirror does not hold: whether they set a least pay, \
    and which. The decree-law itself names none"

/-- From 17 March 2024: the rules of the ministry of the armed forces on prisoners who work. -/
def prisonForcesGap : Blocker :=
  .gap "the norms by which the Ministerio de las Fuerzas Armadas Revolucionarias adapts \
    Decreto-Ley 81/2023 for the military and the civilians deprived of liberty who work, under \
    its only special provision, and which the text mirror does not hold: whether they set a \
    least pay, and which"

/-- From 18 June 2014 to 8 July 2020: the rules on seafarers with foreign shipowners. -/
def seaGap2014 : Blocker :=
  .gap "Resolución 114 of 7 April 2009 and Resolución 408 of 7 October 2011 of the Ministro del \
    Transporte, which Resolución 467/2019, on hiring seafarers for foreign shipowners, repeals \
    and which are not in the text mirror. Article 4 of Ley 116/2013 applies the Code to \
    employers established in the national territory: whether those resolutions give these \
    seafarers a least wage, and which"

/-- From 9 July 2020: the rules that complete Resolución 467/2019. -/
def seaGap : Blocker :=
  .gap "the rules on the least wage of seafarers who serve on ships of foreign owners or \
    operators, beyond Resolución 467/2019, which gives them the whole wage that their contract \
    states and names no least. Its first final provision orders a procedure of the director of \
    the group GEMAR on their conditions of work, and its articles 17, 20.2 and 21 refer to the \
    international conventions on seafarers. The text mirror holds neither: whether they set a \
    least wage, and which"

/-- The specific rules on work abroad. -/
def abroadGap : Blocker :=
  .gap "the specific norms on work in another country, by which article 444 of Ley 189/2026 has \
    the worker keep the labour rights that correspond, and which the text mirror does not hold: \
    whether they set a least wage, and which"

/-- From 25 September 2026: in foreign investment the lowest pay is that of the worker's post. -/
def post : Blocker :=
  .fact "the post the worker holds and its group in the wage scale, on which article 430.1 of \
    Ley 189/2026 makes the lowest pay in foreign investment turn"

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

/-- The regimes set apart on every day until 24 September 2026, whatever the hours and the form of
pay. -/
def apart : Local → Bool := fun l =>
  l.regime == .armedInstitutions || l.regime == .notPermanentResident ||
    l.regime == .unlistedForeigner || l.regime == .foreignInvestmentPost ||
    l.regime == .suppliedWorker || l.regime == .foreignEntityStaff ||
    l.regime == .marielForeign || l.regime == .prisoner ||
    l.regime == .armedForcesPrisoner || l.regime == .seafarer

/-- Part-time work from 1 July 2019 to 30 November 2020: a proportion of 225 pesos a month, or of
the scale's first group in the budgeted units. -/
def partTime2019 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2005, scale2019]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(apart l) && !(l.regime == .mariel)
    outcome := fun _ l =>
      if l.regime == .improvement then .undetermined [share2014, improvedAmount, improvedRules]
      else if l.regime == .ownSystem then .undetermined [share2014, ownSystems]
      else .undetermined [share2014] }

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

/-- Part-time work until 30 June 2019: a proportion of 225 pesos a month. -/
def partTime2014 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2005]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(apart l) && !(l.regime == .mariel)
    outcome := fun _ l =>
      if l.regime == .improvement then .undetermined [share2014, improvedAmount, improvedRules]
      else if l.regime == .ownSystem then .undetermined [share2014, ownSystems]
      else .undetermined [share2014] }

/-- Pay by an hourly rate, until 30 June 2019: 1.18 pesos an hour. -/
def hourlyRate2014 : Exception Local Answer :=
  { name := "hourly-rate"
    summary := "The wage is earned by an hourly rate."
    basis := [hourly2005, effect2005]
    applies := fun _ l =>
      l.hourly && !(apart l) && !(l.regime == .mariel) && !(l.regime == .improvement) &&
        !(l.regime == .ownSystem)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } }
        [hourly2005] }

/-- Pay by an hourly rate outside the budgeted units, from 1 July 2019 to 30 November 2020: 1.18
pesos an hour. -/
def hourlyRate2019 : Exception Local Answer :=
  { name := "hourly-rate"
    summary := "The wage is earned by an hourly rate, outside the budgeted units."
    basis := [hourly2005, effect2005, budgetedOnly2019, void2019]
    applies := fun _ l =>
      l.hourly && !(apart l) && !(l.regime == .mariel) && !(l.regime == .improvement) &&
        !(l.regime == .ownSystem) && !(l.regime == .budgetedUnit)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } }
        [hourly2005] }

/-- Companies in the «perfeccionamiento empresarial», until 30 November 2020. -/
def improvement2014 : Exception Local Answer :=
  { name := "business-improvement"
    summary := "A full-time worker of a company in the «perfeccionamiento empresarial»."
    basis := [improved2005, extra2005, scale2005, group2014, ownRules2014]
    applies := fun _ l =>
      l.regime == .improvement && (l.week == .fortyFour || l.week == .forty)
    outcome := fun _ _ => .undetermined [improvedAmount, improvedRules] }

/-- Entities with a wage system of their own, until 30 November 2020. -/
def ownSystem2014 : Exception Local Answer :=
  { name := "own-wage-system"
    summary := "A full-time worker of a company, group or sector whose wage system or scale was \
      approved by a resolution of its own."
    basis := [systems2020, group2014]
    applies := fun _ l =>
      l.regime == .ownSystem && (l.week == .fortyFour || l.week == .forty)
    outcome := fun _ _ => .undetermined [ownSystems] }

/-- Part-time work at 2100 pesos a month for the whole time. -/
def partTime2020 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2020]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(apart l)
    outcome := fun _ _ => .undetermined [share2014] }

/-- Part-time work at 3210 pesos a month for the whole time, under Ley 116/2013. -/
def partTime2026 : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones, or a medical commission \
      orders a shorter day."
    basis := [partial2014, assessed2014, rate2026]
    applies := fun _ l =>
      (l.week == .partTime || l.week == .assessed) && !(apart l) && !(l.regime == .mariel)
    outcome := fun _ _ => .undetermined [share2014] }

/-- Part-time work under Ley 189/2026. -/
def partTimeNow : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones."
    basis := [partial2026, hours2026, rate2026]
    applies := fun _ l =>
      l.week == .partTime && (l.regime == .ordinary || l.regime == .notPermanentResident ||
        l.regime == .budgetedUnit || l.regime == .improvement || l.regime == .ownSystem)
    outcome := fun _ _ => .undetermined [share2026] }

/-- A week of 40 hours while the mirror holds the scale. -/
def fortyHours2020 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours."
    basis := [rate2020, scale2020, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(apart l)
    outcome := fun _ _ => .undetermined [forty2020] }

/-- A week of 40 hours from 16 September 2021 to 30 June 2026. -/
def fortyHours2021 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours."
    basis := [rate2020, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(apart l)
    outcome := fun _ _ => .undetermined [forty2021, scaleGap2021] }

/-- A week of 40 hours from 1 July to 24 September 2026, outside the budgeted sector. -/
def fortyHours2026 : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours, outside the budgeted sector."
    basis := [rate2026, group2014, full2014, week2014]
    applies := fun _ l =>
      l.week == .forty && !(apart l) && !(l.regime == .mariel) && !(l.regime == .budgetedUnit)
    outcome := fun _ _ => .undetermined [forty2021, scaleGap2026] }

/-- A week of 40 hours under Ley 189/2026, outside the budgeted sector. -/
def fortyHoursNow : Exception Local Answer :=
  { name := "forty-hours"
    summary := "The full working week is 40 hours, outside the budgeted sector."
    basis := [rate2026, full2026, week2026]
    applies := fun _ l =>
      l.week == .forty && (l.regime == .ordinary || l.regime == .notPermanentResident ||
        l.regime == .improvement || l.regime == .ownSystem)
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
      l.hourly && !(apart l) && !(l.regime == .mariel)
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
        l.regime == .budgetedUnit || l.regime == .improvement || l.regime == .ownSystem)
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
        l.regime == .budgetedUnit || l.regime == .improvement || l.regime == .ownSystem)
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [special2026, rate2026] }

/-- Workers supplied to foreign investment, from 18 to 27 June 2014. -/
def supplied2003 : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [branches2014, earlier2014]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [investmentGap] }

/-- Those whom no employing entity supplies, from 18 to 27 June 2014. -/
def direct2003 : Exception Local Answer :=
  { name := "foreign-investment-not-supplied"
    summary := "A Cuban or a permanent resident who works in one of the forms of foreign \
      investment and whom no employing entity supplies."
    basis := [branches2014, earlier2014]
    applies := fun _ l => l.regime == .foreignInvestment || l.regime == .jointVentureHire
    outcome := fun _ _ => .undetermined [directGap] }

/-- Supplied workers from 28 June to 30 September 2014. -/
def supplied2014 : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [supply2014]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [supplyOpen, averageBefore] }

/-- The same from 1 October 2014 to 31 August 2018. -/
def suppliedFloor : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [floor2014, earned2014, reach2014, supply2014]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [average, paidBefore] }

/-- The same from 1 September 2018 to 30 November 2020. -/
def supplied2018 : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [floor2014, reach2014, supply2018]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [average, paidBefore] }

/-- Workers whom a joint venture hires itself, from 1 October 2014 to 30 November 2020. -/
def jointHire : Exception Local Answer :=
  { name := "joint-venture-hire"
    summary := "A Cuban or a permanent resident whom a joint venture authorised to do so hires \
      itself."
    basis := [floor2014, earned2014, reach2014]
    applies := fun _ l => l.regime == .jointVentureHire
    outcome := fun _ _ => .undetermined [average, paidBefore] }

/-- Workers supplied to foreign investment, while the mirror holds the scale. -/
def supplied2020 : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [supply2021, keepSupply, effectSupply, scale2020]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [post2020, paidSupply] }

/-- The same from 16 September 2021 to 30 June 2026. -/
def supplied2021 : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [supply2021, keepSupply]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [scaleGap2021, post2020, paidSupply] }

/-- The same from 1 July to 2 September 2026. -/
def suppliedJuly : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [supply2021, keepSupply]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [scaleGap2026, post2020, paidSupply] }

/-- The same from 3 to 24 September 2026. -/
def suppliedSeptember : Exception Local Answer :=
  { name := "supplied-worker"
    summary := "A Cuban or a permanent resident whom an employing entity supplies to a joint \
      venture or to a wholly foreign company, or who serves under an international economic \
      association contract with a pay agreed for the supply of workers."
    basis := [supply2026, keepInvestment]
    applies := fun _ l => l.regime == .suppliedWorker
    outcome := fun _ _ => .undetermined [scaleGap2026, postSupply, paidInvestment] }

/-- Foreign investment under Ley 189/2026: the scale's wage for the post. -/
def foreignInvestment : Exception Local Answer :=
  { name := "foreign-investment"
    summary := "The worker serves in one of the forms of foreign investment."
    basis := [foreign2026, keepInvestment, zones2026]
    applies := fun _ l =>
      l.regime == .foreignInvestment || l.regime == .foreignInvestmentPost ||
        l.regime == .suppliedWorker || l.regime == .jointVentureHire
    outcome := fun _ _ => .undetermined [scaleGap2026, post, paidInvestment] }

/-- Staff supplied to foreign entities, from 18 June 2014 to 28 September 2015. -/
def staff2014 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014, earlierStaff]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2014] }

/-- The same from 29 September 2015 to 30 May 2021. -/
def staff2015 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [staffPay]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffMinimums, postStaff] }

/-- The same from 31 May 2021 to 24 September 2026. -/
def staff2021 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014, staffRepeal]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2021] }

/-- The same from 25 September to 1 October 2026. -/
def staffCode : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [zones2026, staffRepeal]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2021] }

/-- The same from 2 October 2026. -/
def staffNow : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [staffFloor, keepStaff]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [scaleGap2026, postNow, paidStaff] }

/-- The zone of Mariel until 30 November 2020. -/
def zone2013 : Exception Local Answer :=
  { name := "mariel-zone"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure."
    basis := [branches2014, zoneRepeal]
    applies := fun _ l => l.regime == .mariel || l.regime == .marielForeign
    outcome := fun _ _ => .undetermined [zoneGap] }

/-- Foreign concessionaires and users of the zone, while the mirror holds the scale. -/
def zoneForeign2020 : Exception Local Answer :=
  { name := "mariel-zone-foreign-company"
    summary := "A Cuban or a permanent resident who works for a foreign concessionaire or user \
      of the Zona Especial de Desarrollo Mariel."
    basis := [zoneFloor, keepZone, zoneEffect, scale2020]
    applies := fun _ l => l.regime == .marielForeign
    outcome := fun _ _ => .undetermined [postZone, paidZone] }

/-- The same from 16 to 30 September 2021. -/
def zoneForeign2021 : Exception Local Answer :=
  { name := "mariel-zone-foreign-company"
    summary := "A Cuban or a permanent resident who works for a foreign concessionaire or user \
      of the Zona Especial de Desarrollo Mariel."
    basis := [zoneFloor, keepZone]
    applies := fun _ l => l.regime == .marielForeign
    outcome := fun _ _ => .undetermined [scaleGap2021, postZone, paidZone] }

/-- The zone from 1 October 2021 to 30 June 2026: 1.9 times 2100 pesos a month, 3990. -/
def zone2021 : Exception Local Answer :=
  { name := "mariel-zone"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 44 hours."
    basis := [zoneRate, zoneReach, zoneStart, rate2020, zoneAdapted]
    applies := fun _ l =>
      (l.regime == .mariel || l.regime == .marielForeign) && l.week == .fortyFour
    outcome := fun _ _ =>
      .determined
        { rate :=
            { amount :=
                Money.scale { minor := 210000, currency := "CUP" } { num := 19, den := 10 }
                  { step := 1, mode := .up }
              per := .month } }
        [zoneRate, zoneReach, rate2020] }

/-- The zone at 40 hours a week, on the same days. -/
def zoneForty2021 : Exception Local Answer :=
  { name := "mariel-zone-forty-hours"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 40 hours."
    basis := [zoneRate, zoneReach, rate2020, group2014, week2014]
    applies := fun _ l => (l.regime == .mariel || l.regime == .marielForeign) && l.week == .forty
    outcome := fun _ _ => .undetermined [zoneForty, scaleGap2021] }

/-- The zone part-time, from 1 October 2021 to 24 September 2026. -/
def zonePart2014 : Exception Local Answer :=
  { name := "mariel-zone-part-time"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, on a day and week \
      shorter than the full ones."
    basis := [zoneRate, zoneReach, partial2014, assessed2014]
    applies := fun _ l =>
      (l.regime == .mariel || l.regime == .marielForeign) &&
        (l.week == .partTime || l.week == .assessed)
    outcome := fun _ _ => .undetermined [zoneShare] }

/-- The zone from 1 July to 24 September 2026: 1.9 times 3210 pesos a month, 6099. -/
def zone2026 : Exception Local Answer :=
  { name := "mariel-zone"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 44 hours, who is not paid by an hourly rate."
    basis := [zoneRate, zoneReach, rate2026, zoneAdapted]
    applies := fun _ l =>
      (l.regime == .mariel || l.regime == .marielForeign) && l.week == .fortyFour && !l.hourly
    outcome := fun _ _ =>
      .determined
        { rate :=
            { amount :=
                Money.scale { minor := 321000, currency := "CUP" } { num := 19, den := 10 }
                  { step := 1, mode := .up }
              per := .month } }
        [zoneRate, zoneReach, rate2026] }

/-- The zone at 40 hours a week, on the same days. -/
def zoneForty2026 : Exception Local Answer :=
  { name := "mariel-zone-forty-hours"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 40 hours, who is not paid by an hourly rate."
    basis := [zoneRate, zoneReach, rate2026, group2014, week2014]
    applies := fun _ l =>
      (l.regime == .mariel || l.regime == .marielForeign) && l.week == .forty && !l.hourly
    outcome := fun _ _ => .undetermined [zoneForty, scaleGap2026] }

/-- The zone part-time, on the same days. -/
def zonePart2026 : Exception Local Answer :=
  { name := "mariel-zone-part-time"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, on a day and week \
      shorter than the full ones, who is not paid by an hourly rate."
    basis := [zoneRate, zoneReach, partial2014, assessed2014]
    applies := fun _ l =>
      (l.regime == .mariel || l.regime == .marielForeign) &&
        (l.week == .partTime || l.week == .assessed) && !l.hourly
    outcome := fun _ _ => .undetermined [zoneShare] }

/-- The zone by an hourly rate, from 1 July to 24 September 2026. -/
def zoneHourly : Exception Local Answer :=
  { name := "mariel-zone-hourly-rate"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, whose wage is \
      earned by an hourly rate."
    basis := [zoneRate, zoneReach, hourly2026]
    applies := fun _ l => (l.regime == .mariel || l.regime == .marielForeign) && l.hourly
    outcome := fun _ _ => .undetermined [zoneHour] }

/-- The zone under Ley 189/2026: 1.9 times 3210 pesos a month, 6099. -/
def zoneNow : Exception Local Answer :=
  { name := "mariel-zone"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 44 hours, who is not paid by an hourly rate and does not work for a foreign \
      concessionaire or user."
    basis := [zoneRate, zoneReach, zones2026, rate2026]
    applies := fun _ l => l.regime == .mariel && l.week == .fortyFour && !l.hourly
    outcome := fun _ _ =>
      .determined
        { rate :=
            { amount :=
                Money.scale { minor := 321000, currency := "CUP" } { num := 19, den := 10 }
                  { step := 1, mode := .up }
              per := .month } }
        [zoneRate, zoneReach, rate2026] }

/-- The zone at 40 hours a week, under Ley 189/2026. -/
def zoneFortyNow : Exception Local Answer :=
  { name := "mariel-zone-forty-hours"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, with a full week \
      of 40 hours, who is not paid by an hourly rate."
    basis := [zoneRate, zoneReach, rate2026, week2026]
    applies := fun _ l => l.regime == .mariel && l.week == .forty && !l.hourly
    outcome := fun _ _ => .undetermined [zoneForty, scaleGap2026] }

/-- The zone part-time, under Ley 189/2026. -/
def zonePartNow : Exception Local Answer :=
  { name := "mariel-zone-part-time"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, on an agreed day \
      and week shorter than the full ones, who is not paid by an hourly rate."
    basis := [zoneRate, zoneReach, partial2026]
    applies := fun _ l => l.regime == .mariel && l.week == .partTime && !l.hourly
    outcome := fun _ _ => .undetermined [zoneShare] }

/-- The zone by an hourly rate, under Ley 189/2026. -/
def zoneHourlyNow : Exception Local Answer :=
  { name := "mariel-zone-hourly-rate"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, whose wage is \
      earned by an hourly rate, save the graduates of `mariel-zone-special-education`."
    basis := [zoneRate, zoneReach, hourly2026]
    applies := fun _ l => l.regime == .mariel && !(l.week == .assessed) && l.hourly
    outcome := fun _ _ => .undetermined [zoneHour] }

/-- The zone and a graduate of special education on a shorter day. -/
def zoneSpecial : Exception Local Answer :=
  { name := "mariel-zone-special-education"
    summary := "Whoever works for a concessionaire or a user of the Zona Especial de Desarrollo \
      Mariel, or for an entity that takes part in building its infrastructure, where the worker \
      is a graduate of special education for whom a medical commission orders a shorter day."
    basis := [special2026, zoneRate, zoneReach]
    applies := fun _ l => l.regime == .mariel && l.week == .assessed
    outcome := fun _ _ => .undetermined [zoneAssessed] }

/-- Foreign concessionaires and users of the zone, under Ley 189/2026. -/
def zoneForeignNow : Exception Local Answer :=
  { name := "mariel-zone-foreign-company"
    summary := "A Cuban or a permanent resident who works for a foreign concessionaire or user \
      of the Zona Especial de Desarrollo Mariel."
    basis := [foreign2026, zoneRate, zones2026]
    applies := fun _ l => l.regime == .marielForeign
    outcome := fun _ _ => .undetermined [zoneForeign, scaleGap2026, post] }

/-- Prisoners who work, from 18 June 2014 to 28 November 2022. -/
def prisoner1999 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works in or outside the prison."
    basis := [paid1999, worker2014]
    applies := fun _ l => l.regime == .prisoner || l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonOpen1999] }

/-- The same from 29 November 2022 to 16 March 2024. -/
def prisoner2022 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works in or outside the prison."
    basis := [prisonPay2022]
    applies := fun _ l => l.regime == .prisoner || l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonOpen2022] }

/-- The same from 17 March 2024 to 24 September 2026, under Decreto-Ley 81/2023. -/
def prisoner2024 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works in or outside the prison."
    basis := [prisonPay2024, prisonRules2024, prisonPay2022]
    applies := fun _ l => l.regime == .prisoner
    outcome := fun _ _ => .undetermined [prisonOpen2024, prisonGap] }

/-- The same under Ley 189/2026. -/
def prisoner : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works in or outside the prison."
    basis := [prison2026, prisonPay2026, prisonPay2024, prisonRules2024]
    applies := fun _ l => l.regime == .prisoner
    outcome := fun _ _ => .undetermined [prisonOpen2026, prisonGap] }

/-- From 17 March 2024: prisoners whom the ministry of the armed forces rules. -/
def prisonerForces : Exception Local Answer :=
  { name := "armed-forces-prisoner"
    summary := "A person deprived of liberty, military or civilian, who works under the norms of \
      the ministry of the armed forces."
    basis := [forces2024]
    applies := fun _ l => l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonForcesGap] }

/-- Seafarers with foreign shipowners, from 18 June 2014 to 8 July 2020. -/
def seafarer2014 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [scope2014, sailorRepeal]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap2014] }

/-- The same from 9 July 2020 to 24 September 2026. -/
def seafarer2020 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sailor2020, procedure2020]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- The same under Ley 189/2026. -/
def seafarer : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sea2026, sailor2020, procedure2020]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- Work abroad under Ley 189/2026. -/
def abroad : Exception Local Answer :=
  { name := "working-abroad"
    summary := "A worker who works in another country under a cooperation agreement, a contract \
      for the export of services or the like."
    basis := [abroad2026]
    applies := fun _ l => l.regime == .workingAbroad
    outcome := fun _ _ => .undetermined [abroadGap] }

/-- The two armed ministries until 30 June 2019. -/
def armedInstitutions2014 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the two armed ministries."
    basis := [armed2014, armed2005]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2014] }

/-- The two armed ministries from 1 July 2019 to 24 September 2026. -/
def armedInstitutions2019 : Exception Local Answer :=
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

/-- The posts of article 31.2 of Ley 77/1995, until 27 June 2014. -/
def investmentPost1995 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly foreign \
      company, or the parties to an international economic association contract, decided to give \
      to such a person."
    basis := [posts1995]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ =>
      .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
          o de las empresas de capital totalmente extranjero o las partes en los contratos de \
          asociación económica internacional"))
        [posts1995] }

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

/-- Foreigners who are not permanent residents, from 18 June 2014 to 24 September 2026. -/
def resident2014 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds none of the posts of \
      `foreign-investment-post`."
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

/-- Item Primero of Resolución 11/2005 fixes the hourly minimum with no condition on the hours
worked, so it prevails over the proportion of the monthly one. -/
def hourlyFirst2005 : Precedence :=
  { prevails := "hourly-rate", over := "part-time", basis := [hourly2005] }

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

/-- Item Tercero of Resolución 42/2014 lets no post of a joint venture that hires its workers fall
under its floor, so it prevails over the hourly minimum. -/
def jointOverHourly : Precedence :=
  { prevails := "joint-venture-hire", over := "hourly-rate", basis := [floor2014] }

/-- And over the proportion of the monthly one. -/
def jointOverPart : Precedence :=
  { prevails := "joint-venture-hire", over := "part-time", basis := [floor2014] }

/-- Article 8 of Ley 116/2013 applies the Code in foreign investment with the adaptations of other
norms, so the norm on that work, which is not held, comes before the hourly minimum. -/
def directOverHourly : Precedence :=
  { prevails := "foreign-investment-not-supplied", over := "hourly-rate", basis := [branches2014] }

/-- And before the proportion of the monthly one. -/
def directOverPart : Precedence :=
  { prevails := "foreign-investment-not-supplied", over := "part-time", basis := [branches2014] }

/-- Item Tercero of Resolución 78/2021 sets a minimum for the zone, so it prevails over the general
one for part-time work. -/
def zoneOverPart : Precedence :=
  { prevails := "mariel-zone-part-time", over := "part-time", basis := [zoneRate] }

/-- And over the general one for a week of 40 hours. -/
def zoneOverForty : Precedence :=
  { prevails := "mariel-zone-forty-hours", over := "forty-hours", basis := [zoneRate] }

/-- 225 pesos a month, before Resolución 25/2019. -/
def monthly2005 : Branch Local Answer :=
  { name := "monthly-minimum"
    summary := "Any full-time worker, of 44 hours a week or of 40, who is not paid by an hourly \
      rate."
    basis := [rate2005, effect2005, scale2005, group2014, full2014, hours2014, fixes2014]
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } }
        [rate2005, scale2005, group2014, full2014, hours2014] }

/-- The same outside the budgeted units, from 1 July 2019. -/
def monthly2019 : Branch Local Answer :=
  { name := "monthly-minimum"
    summary := "Any full-time worker, of 44 hours a week or of 40, who is not paid by an hourly \
      rate, outside the budgeted units."
    basis := [rate2005, effect2005, scale2005, group2014, full2014, hours2014, fixes2014,
      budgetedOnly2019, void2019]
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } }
        [rate2005, scale2005, group2014, full2014, hours2014] }

/-- 2100 pesos a month. -/
def monthly2020 : Branch Local Answer :=
  { name := "monthly-minimum"
    summary := "Any worker with a full week of 44 hours."
    basis := [rate2020, effect2020, full2014, fixes2014]
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
        [rate2020, full2014] }

/-- 3210 pesos a month, under Ley 116/2013. -/
def monthly2026 : Branch Local Answer :=
  { name := "monthly-minimum"
    summary := "Any worker with a full week of 44 hours who is not paid by an hourly rate."
    basis := [rate2026, effect2026, full2014, fixes2014]
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [rate2026, full2014] }

/-- The same under Ley 189/2026. -/
def monthlyNow : Branch Local Answer :=
  { name := "monthly-minimum"
    summary := "Any worker with a full week of 44 hours who is not paid by an hourly rate."
    basis := [rate2026, full2026, fixes2026]
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [rate2026, full2026] }

/-- Resolución 11/2005, under Ley 116/2013, from 18 to 27 June 2014, before Ley 118/2014. -/
def firstDays : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general := monthly2005
    exceptions :=
      [hourlyRate2014, partTime2014, improvement2014, ownSystem2014, armedInstitutions2014,
       resident2014, investmentPost1995, supplied2003, direct2003, staff2014, zone2013,
       seafarer2014, prisoner1999]
    precedence :=
      [hourlyFirst2005, directOverHourly, directOverPart] }

/-- From 28 June to 30 September 2014: with Ley 118/2014 and Resolución 16/2014. -/
def since2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2014, month := 9, day := 30 } }
    general := monthly2005
    exceptions :=
      [hourlyRate2014, partTime2014, improvement2014, ownSystem2014, armedInstitutions2014,
       resident2014, investmentPost, supplied2014, staff2014, zone2013, seafarer2014,
       prisoner1999]
    precedence :=
      [hourlyFirst2005] }

/-- From 1 October 2014 to 28 September 2015: with Resolución 42/2014. -/
def sinceFloor : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 10, day := 1 }
        stop := some { year := 2015, month := 9, day := 28 } }
    general := monthly2005
    exceptions :=
      [hourlyRate2014, partTime2014, improvement2014, ownSystem2014, armedInstitutions2014,
       resident2014, investmentPost, suppliedFloor, jointHire, staff2014, zone2013,
       seafarer2014, prisoner1999]
    precedence :=
      [hourlyFirst2005, jointOverHourly, jointOverPart] }

/-- From 29 September 2015 to 31 August 2018: with Resolución 20/2015, on the staff of foreign
entities. -/
def sinceStaff : Rule Local Answer :=
  { inForce :=
      { start := { year := 2015, month := 9, day := 29 }
        stop := some { year := 2018, month := 8, day := 31 } }
    general := monthly2005
    exceptions :=
      [hourlyRate2014, partTime2014, improvement2014, ownSystem2014, armedInstitutions2014,
       resident2014, investmentPost, suppliedFloor, jointHire, staff2015, zone2013,
       seafarer2014, prisoner1999]
    precedence :=
      [hourlyFirst2005, jointOverHourly, jointOverPart] }

/-- From 1 September 2018 to 30 June 2019: with Resolución 14/2018. -/
def since2018 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 9, day := 1 }
        stop := some { year := 2019, month := 6, day := 30 } }
    general := monthly2005
    exceptions :=
      [hourlyRate2014, partTime2014, improvement2014, ownSystem2014, armedInstitutions2014,
       resident2014, investmentPost, supplied2018, jointHire, staff2015, zone2013,
       seafarer2014, prisoner1999]
    precedence :=
      [hourlyFirst2005, jointOverHourly, jointOverPart] }

/-- From 1 July 2019 to 8 July 2020: Resolución 25/2019 for the budgeted units, and Resolución
11/2005 elsewhere. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 1 }
        stop := some { year := 2020, month := 7, day := 8 } }
    general := monthly2019
    exceptions :=
      [hourlyRate2019, partTime2019, budgeted, budgetedForty, improvement2014, ownSystem2014,
       armedInstitutions2019, resident2014, investmentPost, supplied2018, jointHire,
       staff2015, zone2013, seafarer2014, prisoner1999]
    precedence :=
      [hourlyFirst2005, jointOverHourly, jointOverPart] }

/-- From 9 July to 30 November 2020: with Resolución 467/2019, on seafarers. -/
def sinceSea : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 7, day := 9 }
        stop := some { year := 2020, month := 11, day := 30 } }
    general := monthly2019
    exceptions :=
      [hourlyRate2019, partTime2019, budgeted, budgetedForty, improvement2014, ownSystem2014,
       armedInstitutions2019, resident2014, investmentPost, supplied2018, jointHire,
       staff2015, zone2013, seafarer2020, prisoner1999]
    precedence :=
      [hourlyFirst2005, jointOverHourly, jointOverPart] }

/-- From 1 December 2020 to 30 May 2021: Resolución 29/2020, with Resoluciones 33 and 42 of 2020. -/
def since2020 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 1 }
        stop := some { year := 2021, month := 5, day := 30 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2020, armedInstitutions2019, resident2014, investmentPost,
       supplied2020, staff2015, zoneForeign2020, seafarer2020, prisoner1999] }

/-- From 31 May to 15 September 2021: the same with no text on the staff of foreign entities. -/
def sinceMay2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 5, day := 31 }
        stop := some { year := 2021, month := 9, day := 15 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2020, armedInstitutions2019, resident2014, investmentPost,
       supplied2020, staff2021, zoneForeign2020, seafarer2020, prisoner1999] }

/-- From 16 to 30 September 2021: from the day the mirror holds no wording of the wage scale. -/
def since2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 9, day := 16 }
        stop := some { year := 2021, month := 9, day := 30 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2021, armedInstitutions2019, resident2014, investmentPost,
       supplied2021, staff2021, zoneForeign2021, seafarer2020, prisoner1999] }

/-- From 1 October 2021 to 28 November 2022: with Resolución 78/2021, on the zone of Mariel. -/
def sinceZone : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 10, day := 1 }
        stop := some { year := 2022, month := 11, day := 28 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2021, armedInstitutions2019, resident2014, investmentPost,
       supplied2021, staff2021, zone2021, zoneForty2021, zonePart2014, seafarer2020,
       prisoner1999]
    precedence :=
      [zoneOverPart, zoneOverForty] }

/-- From 29 November 2022 to 16 March 2024: with Ley 152/2022, on prisoners. -/
def since2022 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 11, day := 29 }
        stop := some { year := 2024, month := 3, day := 16 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2021, armedInstitutions2019, resident2014, investmentPost,
       supplied2021, staff2021, zone2021, zoneForty2021, zonePart2014, seafarer2020,
       prisoner2022]
    precedence :=
      [zoneOverPart, zoneOverForty] }

/-- From 17 March 2024 to 30 June 2026: with Decreto-Ley 81/2023, on the work of prisoners. -/
def since2024 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 3, day := 17 }
        stop := some { year := 2026, month := 6, day := 30 } }
    general := monthly2020
    exceptions :=
      [partTime2020, fortyHours2021, armedInstitutions2019, resident2014, investmentPost,
       supplied2021, staff2021, zone2021, zoneForty2021, zonePart2014, seafarer2020,
       prisoner2024, prisonerForces]
    precedence :=
      [zoneOverPart, zoneOverForty] }

/-- Resolución 14/2026, under Ley 116/2013, before the scale of Resolución 15/2026 is held. -/
def fromJuly2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 7, day := 1 }
        stop := some { year := 2026, month := 7, day := 27 } }
    general := monthly2026
    exceptions :=
      [hourlyRate2026, partTime2026, fortyHours2026, budgetedFortyJuly2026,
       armedInstitutions2019, resident2014, investmentPost, suppliedJuly, staff2021, zone2026,
       zoneForty2026, zonePart2026, zoneHourly, seafarer2020, prisoner2024, prisonerForces]
    precedence :=
      [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty] }

/-- From 28 July to 2 September 2026: with the scale of Resolución 15/2026, in its corrected
wording. -/
def fromScale2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 7, day := 28 }
        stop := some { year := 2026, month := 9, day := 2 } }
    general := monthly2026
    exceptions :=
      [hourlyRate2026, partTime2026, fortyHours2026, budgetedForty2026, armedInstitutions2019,
       resident2014, investmentPost, suppliedJuly, staff2021, zone2026, zoneForty2026,
       zonePart2026, zoneHourly, seafarer2020, prisoner2024, prisonerForces]
    precedence :=
      [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty] }

/-- From 3 to 24 September 2026: with Resolución 56/2026, on work under foreign investment. -/
def fromSupply2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 3 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general := monthly2026
    exceptions :=
      [hourlyRate2026, partTime2026, fortyHours2026, budgetedForty2026, armedInstitutions2019,
       resident2014, investmentPost, suppliedSeptember, staff2021, zone2026, zoneForty2026,
       zonePart2026, zoneHourly, seafarer2020, prisoner2024, prisonerForces]
    precedence :=
      [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty] }

/-- From 25 September to 1 October 2026: Resolución 14/2026, under Ley 189/2026. -/
def fromCode2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 25 }
        stop := some { year := 2026, month := 10, day := 1 } }
    general := monthlyNow
    exceptions :=
      [hourlyRateNow, partTimeNow, specialEducation, fortyHoursNow, budgetedFortyNow,
       foreignInvestment, staffCode, zoneNow, zoneFortyNow, zonePartNow, zoneHourlyNow,
       zoneSpecial, zoneForeignNow, prisoner, prisonerForces, seafarer, abroad,
       armedInstitutionsNow, unlisted2026]
    precedence :=
      [hourlyOverPartTime, hourlyOverForty, hourlyOverBudgetedForty, specialOverHourly] }

/-- From 2 October 2026: with Resolución 62/2026, on the staff of foreign entities. -/
def fromStaff2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 10, day := 2 } }
    general := monthlyNow
    exceptions :=
      [hourlyRateNow, partTimeNow, specialEducation, fortyHoursNow, budgetedFortyNow,
       foreignInvestment, staffNow, zoneNow, zoneFortyNow, zonePartNow, zoneHourlyNow,
       zoneSpecial, zoneForeignNow, prisoner, prisonerForces, seafarer, abroad,
       armedInstitutionsNow, unlisted2026]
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
      [firstDays, since2014, sinceFloor, sinceStaff, since2018, since2019, sinceSea,
       since2020, sinceMay2021, since2021, sinceZone, since2022, since2024, fromJuly2026,
       fromScale2026, fromSupply2026, fromCode2026, fromStaff2026] }

end OWL.World.CU.Cells.LaborMinimumWage
