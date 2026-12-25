import OWL.World.CU.Cells.LaborAnnualLeave.Local

/-!
# Cuba's annual leave: the encoding

Both labour codes give a month of paid annual leave, of thirty calendar days, for each eleven
months of effective work: article 101 of Ley 116/2013 until 24 September 2026, and article 238 of
Ley 189/2026 since. Who works less has leave in proportion. Until 24 September 2026 an employer
who is a natural person had to guarantee seven days only. Who stays at work instead of the leave,
by agreement, keeps a least rest of seven days, and of fifteen under Ley 189/2026.

Prisoners who work have the same month by a norm of their own, Decreto-Ley 81/2023, from 17 March
2024. Before that day the texts leave their leave open. Other norms, which the text mirror does not
hold, govern the two armed ministries, the prisoners whom the ministry of the armed forces rules,
seafarers with foreign shipowners, on some days the staff supplied to foreign entities, and, under
Ley 189/2026, those who work abroad.

Ley 116/2013 governs the work of Cubans and permanent residents only, and Ley 189/2026 that of
Cubans and of foreigners under five migratory classifications. No norm read gives a leave to the
foreigners whom each leaves out. Until 24 September 2026 the laws on foreign investment let the
companies set the labour rules of those who hold some of their posts, and the regulations on work
there put the leave under the general legislation: which prevails is left to a person.
-/

namespace OWL.World.CU.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Ley 116/2013, article 101, first paragraph: a month of thirty calendar days. -/
def month2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-101"
    version := "2014-06-18", language := "es"
    quote := "Los trabajadores tienen derecho al disfrute de un mes de vacaciones anuales \
      pagadas por cada once meses de trabajo efectivo. El mes de vacaciones se considera de \
      treinta días naturales." }

/-- Ley 116/2013, article 101, second paragraph: leave in proportion for fewer months of work. -/
def share2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-101"
    version := "2014-06-18", language := "es"
    quote := "El trabajador que por la índole de la actividad que desempeña u otras \
      circunstancias, no labora once meses, tiene derecho a vacaciones pagadas de duración \
      proporcional a los días efectivamente laborados." }

/-- Ley 116/2013, article 74 c): the least that an employer who is a natural person guarantees. -/
def floor2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-74"
    version := "2014-06-18", language := "es"
    quote := "un día de descanso semanal y siete días naturales de vacaciones anuales pagadas, \
      como mínimo" }

/-- Ley 116/2013, article 74, opening words: they are minimum rights. -/
def minimum2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-74"
    version := "2014-06-18", language := "es"
    quote := "Los derechos mínimos que debe garantizar el empleador son:" }

/-- Ley 116/2013, article 72, first paragraph: who the employer of article 74 is. -/
def private2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-72"
    version := "2014-06-18", language := "es"
    quote := "En el sector no estatal las relaciones de trabajo entre trabajadores y personas \
      naturales autorizadas a actuar como empleadores se formalizan mediante un contrato de \
      trabajo o documento equivalente, donde se precisan las cláusulas y condiciones acordadas, \
      con copias para las partes." }

/-- Ley 116/2013, article 107, second paragraph: seven days of rest for who stays at work. -/
def kept2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-107"
    version := "2014-06-18", language := "es"
    quote := "puede posponer su disfrute o acordar con el trabajador simultanear el cobro de \
      las vacaciones acumuladas y el salario por el trabajo realizado, garantizando el descanso \
      efectivo de siete días al año como mínimo." }

/-- Ley 116/2013, first special provision: its days are calendar days. -/
def calendar2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-especial-primera"
    version := "2014-06-18", language := "es"
    quote := "Los términos establecidos en el presente Código y en la legislación \
      complementaria se consideran referidos a días naturales, salvo cuando expresamente se \
      dispone que sean días hábiles." }

/-- Ley 116/2013, fourth final provision: the two ministries approve their own labour rules. -/
def armed2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-final-cuarta"
    version := "2014-06-18", language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de dichas instituciones, aprueban las normas y disposiciones que en materia \
      laboral, salarial y de otras retribuciones monetarias corresponda aplicar a los militares \
      y a sus trabajadores civiles." }

/-- Decreto 326/2014, article 143: the two ministries grant a reservist in service the leave. -/
def reservist2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-143"
    version := "2014-06-18", language := "es"
    quote := "los ministerios de las Fuerzas Armadas Revolucionarias y del Interior les \
      conceden los períodos de vacaciones que les correspondan durante el tiempo que presten \
      servicios en estos." }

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

/-- Ley 77/1995, article 31.2: who sets the labour rules of the same posts before Ley 118/2014. -/
def posts1995 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-31"
    version := "1995-09-06", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional, pueden decidir que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico se desempeñen por personas no residentes \
      permanentes en el país y, en esos casos, determinar el régimen laboral a aplicar y los \
      derechos y obligaciones de esos trabajadores." }

/-- Ley 116/2013, article 8: the Code holds in foreign companies' branches, with the adaptations of
other norms. -/
def branches2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-8"
    version := "2014-06-18", language := "es"
    quote := "En las modalidades de la inversión extranjera, sucursales y agentes de sociedades \
      mercantiles extranjeras radicadas en Cuba se cumple en materia de trabajo, lo establecido \
      en este Código y su legislación complementaria, con las adecuaciones que establezca la Ley \
      de la Inversión Extranjera y las disposiciones legales a tales efectos." }

/-- Resolución 16/2014, article 2: under foreign investment the general legislation governs the
leave. -/
def leave2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/articulo-2"
    version := "2014-06-28", language := "es"
    quote := "vacaciones anuales pagadas, trabajo extraordinario, pago de los días de \
      conmemoración nacional, oficial, feriados y de receso adicional retribuido, la seguridad y \
      salud en el trabajo y las acciones de control, se rigen por la legislación de aplicación \
      general vigente en la materia" }

/-- Resolución 16/2014, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/articulo-3"
    version := "2014-06-28", language := "es"
    quote := "así como a los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 14/2018, article 2: under foreign investment the general legislation governs the
leave. -/
def leave2018 : Cite :=
  { source := "CU", provision := "goc-2018-503-ex38/articulo-2"
    version := "2018-09-01", language := "es"
    quote := "vacaciones anuales pagadas, trabajo extraordinario, pago de los días de \
      conmemoración nacional, oficial, feriados y de receso adicional retribuido, la seguridad y \
      salud en el trabajo y las acciones de control, se rigen por la legislación de aplicación \
      general vigente en la materia" }

/-- Resolución 14/2018, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2018 : Cite :=
  { source := "CU", provision := "goc-2018-503-ex38/articulo-3"
    version := "2018-09-01", language := "es"
    quote := "así como los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 33/2020, article 2: under foreign investment the general legislation governs the
leave. -/
def leave2021 : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/articulo-2"
    version := "2021-01-01", language := "es"
    quote := "vacaciones anuales pagadas, trabajo extraordinario, pago de los días de \
      conmemoración nacional, oficial, feriados y de receso adicional retribuido, la seguridad y \
      salud en el trabajo y las acciones de control, se rigen por la legislación de aplicación \
      general vigente en la materia" }

/-- Resolución 33/2020, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2021 : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/articulo-3"
    version := "2021-01-01", language := "es"
    quote := "así como los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 56/2026, article 1.2: under foreign investment the general legislation governs the
leave. -/
def leave2026 : Cite :=
  { source := "CU", provision := "goc-2026-489-o73/articulo-1"
    version := "2026-09-03", language := "es"
    quote := "vacaciones anuales pagadas, trabajo extraordinario, pago de los días de \
      conmemoración nacional, oficial, feriados y de receso adicional retribuido, la seguridad y \
      salud en el trabajo, la disciplina de trabajo, solución de conflictos de trabajo, \
      convenios colectivos de trabajo, reglamento disciplinario interno, seguridad social y las \
      acciones de control se rigen por la legislación general vigente en la materia" }

/-- Resolución 56/2026, article 3: it speaks of the foreigners who hold those posts. -/
def hired2026 : Cite :=
  { source := "CU", provision := "goc-2026-489-o73/articulo-3"
    version := "2026-09-03", language := "es"
    quote := "Los extranjeros con la clasificación migratoria de residente temporal, residente \
      de inmobiliaria, residente humanitario autorizados a integrar los órganos de dirección y \
      administración de las modalidades de la inversión extranjera o algunos puestos de trabajo \
      de carácter técnico de alta especialización" }

/-- Resolución 467/2019, article 4: seafarers hired by a foreign shipowner count as employed abroad.
-/
def sailor2020 : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/articulo-4"
    version := "2020-07-09", language := "es"
    quote := "Los marinos contratados por EL EMPLEADOR, se consideran como trabajadores \
      asalariados en el exterior" }

/-- Resolución 467/2019, article 19: their leave is taken in Cuba. It states no length. -/
def sailing2020 : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/articulo-19"
    version := "2020-07-09", language := "es"
    quote := "las vacaciones de los marinos se disfrutan en el territorio de la República de \
      Cuba, y que EL EMPLEADOR se compromete a no disuadirlo ni establecer ningún acuerdo para \
      que este renuncie a su disfrute" }

/-- Resolución 467/2019, first final provision: who sets the rules on their work and rest. -/
def procedure2020 : Cite :=
  { source := "CU", provision := "goc-2020-482-o48/disposicion-final-primera"
    version := "2020-07-09", language := "es"
    quote := "El Director General del Grupo Empresarial de Transporte Marítimo Portuario, GEMAR, \
      dicta el procedimiento para la selección y permanencia de la Gente de Mar en el Registro \
      de Datos de la Empresa SELECMAR y sobre las condiciones laborales, régimen de trabajo y \
      descanso" }

/-- Ley 62/1987, article 31.1 c): the rest of prisoners. -/
def prison1999 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-31"
    version := "1999-03-15", language := "es"
    quote := "se les facilita el reposo diario normal y un día de descanso semanal" }

/-- Ley 62/1987, article 31.1 a): prisoners are paid for the work they do. -/
def paid1999 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-31"
    version := "1999-03-15", language := "es"
    quote := "se les remunera por el trabajo socialmente útil que realizan" }

/-- Ley 152/2022, article 109 a): the rights of the labour code for a prisoner who works. -/
def prison2022 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-109"
    version := "2022-11-29", language := "es"
    quote := "Los derechos y deberes que establece el Código del Trabajo, la Ley de Seguridad \
      Social y demás disposiciones, en lo que resulte de aplicación" }

/-- Decreto-Ley 81/2023, article 1: whose work it governs. -/
def scope2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-1"
    version := "2024-03-17", language := "es"
    quote := "Este Decreto-Ley tiene como objeto establecer el régimen laboral especial \
      aplicable a las personas naturales cubanas o extranjeras, que cumplen sanciones penales en \
      los establecimientos penitenciarios, en lo adelante personas privadas de libertad, que se \
      incorporan al trabajo dentro o fuera de dichos establecimientos durante la sanción penal o \
      medida cautelar de prisión provisional impuesta." }

/-- Decreto-Ley 81/2023, article 29.1: a month of thirty calendar days for prisoners who work. -/
def month2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-29"
    version := "2024-03-17", language := "es"
    quote := "Las personas privadas de libertad tienen derecho al disfrute de un mes de \
      vacaciones anuales pagadas por cada once meses de trabajo efectivo, para reposar la fatiga \
      laboral que produce el trabajo; el mes de vacaciones se considera de treinta días \
      naturales." }

/-- Decreto-Ley 81/2023, article 29.2: leave in proportion for fewer months of work. -/
def share2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-29"
    version := "2024-03-17", language := "es"
    quote := "Si no labora once meses, tiene derecho a vacaciones pagadas de duración \
      proporcional a los días efectivamente laborados." }

/-- Decreto-Ley 81/2023, article 4: the general legislation governs their work and rest where it is
not opposed. -/
def general2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-4"
    version := "2024-03-17", language := "es"
    quote := "el régimen de trabajo y descanso, trabajo extraordinario, tratamiento laboral y \
      salarial en los días de conmemoración nacional, oficial, feriados, de receso adicional \
      retribuido, disciplina, seguridad y salud en el trabajo, seguridad social y maternidad de \
      la persona privada de libertad se rigen por la legislación de aplicación general, en lo \
      que no se opongan a las adecuaciones previstas en este Decreto-Ley." }

/-- Decreto-Ley 81/2023, article 32.2: their leave is granted by periods of seven days, away from
work. -/
def grant2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-32"
    version := "2024-03-17", language := "es"
    quote := "Las vacaciones se otorgan por períodos de siete días, en cuyo caso la persona \
      privada de libertad no asiste al trabajo, para que el descanso sea efectivo" }

/-- Decreto-Ley 81/2023, only special provision: the ministry of the armed forces adapts it. -/
def forces2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/disposicion-especial-unica"
    version := "2024-03-17", language := "es"
    quote := "El Ministerio de las Fuerzas Armadas Revolucionarias a partir de sus \
      particularidades, adecua lo dispuesto en este Decreto-Ley y aprueba las disposiciones \
      normativas aplicables a los militares y a las personas civiles privadas de libertad que \
      trabajan dentro o fuera de los establecimientos penitenciarios." }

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

/-- Ley 189/2026, article 238.1: a month for each eleven months of effective work. -/
def month2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "Los trabajadores tienen derecho al disfrute de un mes de vacaciones anuales \
      pagadas por cada once meses de trabajo efectivo." }

/-- Ley 189/2026, article 238.2: the month is of thirty calendar days. -/
def thirty2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "El mes de vacaciones se considera de treinta días naturales." }

/-- Ley 189/2026, article 238.3: leave in proportion for fewer months of work. -/
def share2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "La persona trabajadora que por la índole de la actividad que desempeña u otras \
      circunstancias, no labora once meses, tiene derecho a vacaciones pagadas de duración \
      proporcional a los días efectivamente laborados." }

/-- Ley 189/2026, article 55.3: leave in proportion for part-time workers. -/
def partial2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-55"
    version := "2026-09-25", language := "es"
    quote := "La persona trabajadora que labora a tiempo parcial tiene derecho al disfrute de \
      vacaciones anuales pagadas de duración proporcional a los días efectivamente laborados." }

/-- Ley 189/2026, article 243.2 b): who stays at work loses the days of rest. -/
def kept2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "acordar de forma excepcional que permanezca en sus labores, abonar el salario por \
      el trabajo realizado y la cuantía de las vacaciones acumuladas, de forma simultánea, en \
      cuyo caso pierde el derecho a disfrutar los días de descanso." }

/-- Ley 189/2026, article 243.4: fifteen days of rest all the same. -/
def rest2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "el empleador viene obligado a garantizar un descanso efectivo de quince días como \
      mínimo en un año de trabajo." }

/-- Ley 189/2026, article 243.1: the leave is taken in calendar days. -/
def calendar2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "Las vacaciones se disfrutan por la persona trabajadora en días naturales, en el \
      transcurso del año de trabajo." }

/-- Ley 189/2026, tenth special provision: the two ministries approve their own labour rules. -/
def armed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/disposicion-especial-decima"
    version := "2026-09-25", language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de sus instituciones, aprueban las disposiciones normativas que en materia del \
      trabajo, disciplina, solución de conflictos, salarial y de otras retribuciones \
      monetarias, corresponde aplicar a los militares, combatientes y a sus trabajadores \
      civiles." }

/-- Ley 189/2026, article 108.2: the two ministries grant a reservist in service the leave. -/
def reservist2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-108"
    version := "2026-09-25", language := "es"
    quote := "los ministerios de las Fuerzas Armadas Revolucionarias y del Interior les \
      conceden los períodos de vacaciones que les correspondan durante el tiempo que presten \
      servicios en estos." }

/-- Ley 189/2026, article 446.1: the matters on which the Code governs the work of prisoners. -/
def prison2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-446"
    version := "2026-09-25", language := "es"
    quote := "Las personas privadas de libertad que cumplen sanciones penales o se encuentran \
      bajo medida cautelar de prisión provisional dentro de los establecimientos \
      penitenciarios, y se incorporan al trabajo dentro o fuera de estos establecimientos, se \
      rigen por lo previsto en este Código en las cuestiones relativas a los adolescentes con \
      edades entre los dieciséis y hasta cumplir los dieciocho años autorizados a incorporarse \
      al trabajo, el régimen de trabajo y descanso, el trabajo extraordinario, el tratamiento \
      laboral y salarial en los días de conmemoración nacional, oficial, feriados y de receso \
      adicional retribuido, la seguridad y salud en el trabajo." }

/-- Ley 189/2026, article 447.1: a specific norm regulates their special relation of work. -/
def prisonNorm2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-447"
    version := "2026-09-25", language := "es"
    quote := "Para los sujetos de este régimen laboral especial se regula mediante la \
      disposición normativa específica, la relación de trabajo especial que establece la \
      autoridad penitenciaria con la persona privada de libertad apta y en condiciones de \
      trabajar" }

/-- Ley 189/2026, article 449.1: seafarers with foreign shipowners have their own rules. -/
def sea2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-449"
    version := "2026-09-25", language := "es"
    quote := "Para la contratación de la Gente de Mar, que presta servicios en buques de \
      navieras o armadores extranjeros, destinados al transporte de mercancías y pasajeros por \
      vía marítima, lacustre y fluvial, embarcaciones de recreo u otros usos comerciales \
      incluidos los cruceros, los remolcadores, y de aquellos medios navales destinados a las \
      actividades auxiliares o conexas, se establecen una relación de trabajo especial que se \
      rige por las disposiciones normativas específicas." }

/-- Ley 189/2026, article 444: work abroad has the labour rights that specific norms give. -/
def abroad2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-444"
    version := "2026-09-25", language := "es"
    quote := "Durante el período en que la persona trabajadora labora en el exterior, le \
      asisten los derechos del trabajo y la seguridad social que le correspondan, según lo \
      previsto en las disposiciones normativas específicas." }

/-- A proportion of the month, under Ley 116/2013, which the cell does not write. -/
def part2014 : Blocker :=
  .human share2014 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- A proportion of the month, under Ley 189/2026, which the cell does not write. -/
def part2026 : Blocker :=
  .human share2026 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- The same proportion for part-time workers. -/
def hours2026 : Blocker :=
  .human partial2026 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- The two ministries' labour rules, under Ley 116/2013. -/
def armedGap2014 : Blocker :=
  .gap "the labour rules that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    fourth final provision of Ley 116/2013, which the text mirror does not hold: whether they \
    set a paid annual leave of their own, and how long"

/-- Until 24 September 2026: the leave of foreigners who are not permanent residents, outside the
posts of foreign investment. -/
def residentGap : Blocker :=
  .gap "the written law on the paid annual leave of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Articles 4 and 9 a) of Ley \
    116/2013 limit the Code to Cubans and permanent residents, and no other norm read states a \
    leave for these persons. The law on foreigners of those days, Ley 1313 of 1976, and any \
    regulation of it are not in the text mirror: whether they give a paid annual leave, and \
    how long"

/-- From 18 to 27 June 2014: the leave of the holders of the posts of foreign investment. -/
def postGap : Blocker :=
  .gap "Resolución 23 of 24 October 2003 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 16/2014, on work under foreign investment, repeals from 28 June 2014, and which \
    is not in the text mirror. Article 31.2 of Ley 77/1995 leaves the labour rules of these \
    posts to the bodies of the company or to the parties to the contract, and article 37 lets \
    the ministry complete the law: whether that resolution puts the leave of these persons \
    under the general legislation, as Resolución 16/2014 does"

/-- From 28 June 2014 to 24 September 2026: the leave of the holders of the posts of foreign
investment. -/
def postOpen : Blocker :=
  .human posts2014 "determinar el régimen laboral a aplicar"
    "Two readings stand. By article 28.2 of Ley 118/2014 the bodies of the company, or the \
    parties to the contract, set the whole labour regime of these persons, the leave among it, \
    and the law states no least leave. The regulations on work under foreign investment put the \
    leave there under the general legislation, and speak of the holders of these posts among \
    those hired: then the month of thirty calendar days of article 101 of Ley 116/2013 is their \
    least leave, although article 9 a) of that Code leaves them out of its workers. A person has \
    to decide whether the regulations bind the bodies of the company."

/-- From 18 June 2014 to 28 September 2015: the rules on staff supplied to foreign entities. -/
def staffGap2014 : Blocker :=
  .gap "Resolución 33 of 30 May 2007 of the Ministro de Trabajo y Seguridad Social, on the labour \
    regime of the staff hired to serve in branches of foreign companies, which Resolución \
    20/2015 repeals and which is not in the text mirror. Article 8 of Ley 116/2013 applies the \
    Code there with the adaptations of other norms: whether that resolution sets another paid \
    annual leave, and how long"

/-- From 31 May 2021 to 24 September 2026: the rules on staff supplied to foreign entities. -/
def staffGap2021 : Blocker :=
  .gap "Resolución 61 of 31 May 2021 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 62/2026 repeals by name, and whose text was not found. Article 8 of Ley \
    116/2013 applies the Code to these workers with the adaptations of other norms. Resolución \
    20/2015 before it, and Resolución 62/2026 after it, put the leave under the general \
    legislation: whether Resolución 61/2021 did so too, or set another paid annual leave, and \
    how long"

/-- The two ministries' labour rules, under Ley 189/2026. -/
def armedGap2026 : Blocker :=
  .gap "the labour rules that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    tenth special provision of Ley 189/2026, which the text mirror does not hold: whether they \
    set a paid annual leave of their own, and how long"

/-- From 25 September 2026: the leave of foreigners whom the Code does not list. -/
def unlistedGap : Blocker :=
  .gap "the written law on the paid annual leave of a foreigner or stateless person whose \
    migratory classification is none of the five that article 3.2 of Ley 189/2026 lists. \
    Article 3 applies the Code to Cubans and to foreigners under those five, and no norm read \
    states a leave for the others. Two norms are not in the text mirror: until 31 October 2026 \
    the law on foreigners, Ley 1313 of 1976, with any regulation of it; and from 1 November \
    2026 the regulation that the first final provision of the Ley de Extranjería of 2026 \
    orders: whether they give a paid annual leave, and how long"

/-- From 18 June 2014 to 28 November 2022: the leave of prisoners who work. -/
def prisonOpen1999 : Blocker :=
  .human prison1999 "el reposo diario normal y un día de descanso semanal"
    "Two readings stand. The Penal Code of 1987 lists what a prisoner who works has: pay, a daily \
    rest and a weekly day of rest, and no annual leave; read as the whole of it, it gives none. \
    Article 9 a) of Ley 116/2013 counts as a worker any Cuban or permanent resident who works \
    for pay under another, and no provision of that Code leaves prisoners out: then they have \
    the month of thirty calendar days of its article 101. A person has to decide which holds."

/-- From 29 November 2022 to 16 March 2024: the leave of prisoners who work. -/
def prisonOpen2022 : Blocker :=
  .human prison2022 "en lo que resulte de aplicación"
    "Article 109 a) of Ley 152/2022 gives a prisoner who works the rights of the labour code so \
    far as they are applicable, and does not say which are. If the paid annual leave is among \
    them, it is the month of thirty calendar days of article 101 of Ley 116/2013. The Decreto- \
    Ley 81/2023 gives that month in its own words only from 17 March 2024. A person has to \
    decide whether the leave was applicable before."

/-- A proportion of the month, under Decreto-Ley 81/2023, which the cell does not write. -/
def prisonShare : Blocker :=
  .human share2024 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell writes \
    a length only as a literal. Core has no kind for an answer the text gives and a cell cannot \
    write, so `human` stands in for it."

/-- Whether a prisoner may be kept at work instead of the leave. -/
def prisonKept : Blocker :=
  .human general2024 "en lo que no se opongan a las adecuaciones previstas en este Decreto-Ley"
    "The labour codes let a worker be kept at work, by agreement, with a least rest of seven days \
    and, from 25 September 2026, of fifteen. Two readings stand. The general legislation governs \
    the regime of work and rest of prisoners, so that least rest is theirs too. Or Decreto-Ley \
    81/2023 opposes it: its article 29 gives the month, its article 32.2 has the prisoner not go \
    to work in the days of leave, so that the rest is effective, and no article speaks of \
    staying at work: then the month holds whole. A person has to decide."

/-- The rules of the ministry of the armed forces on prisoners who work. -/
def prisonForcesGap : Blocker :=
  .gap "the norms by which the Ministerio de las Fuerzas Armadas Revolucionarias adapts Decreto- \
    Ley 81/2023 for the military and the civilians deprived of liberty who work, under its \
    only special provision, and which the text mirror does not hold: whether they set a paid \
    annual leave other than the month of article 29, and how long"

/-- From 18 June 2014 to 8 July 2020: the rules on seafarers with foreign shipowners. -/
def seaGap2014 : Blocker :=
  .gap "Resolución 114 of 7 April 2009 and Resolución 408 of 7 October 2011 of the Ministro del \
    Transporte, which Resolución 467/2019, on hiring seafarers for foreign shipowners, repeals \
    and which are not in the text mirror. Article 4 of Ley 116/2013 applies the Code to \
    employers established in the national territory: whether those resolutions give these \
    seafarers a paid annual leave, and how long"

/-- From 9 July 2020: the rules that complete Resolución 467/2019. -/
def seaGap : Blocker :=
  .gap "the rules on the paid annual leave of seafarers who serve on ships of foreign owners or \
    operators, beyond Resolución 467/2019, which has the leave taken in Cuba and the contract \
    state its pay, and gives no length. Its first final provision orders a procedure of the \
    director of the group GEMAR on their regime of work and rest, and its articles 17, 20.2 \
    and 21 refer to the international conventions on seafarers. The text mirror holds neither: \
    whether they give a least paid annual leave, and how long"

/-- The specific rules on work abroad. -/
def abroadGap : Blocker :=
  .gap "the specific norms on work in another country, by which article 444 of Ley 189/2026 has \
    the worker keep the labour rights that correspond, and which the text mirror does not hold: \
    whether they give another paid annual leave, and how long"

/-- Ley 116/2013: fewer than eleven months of work give leave in proportion. -/
def fewer2014 : Exception Local Answer :=
  { name := "under-eleven-months"
    summary := "The worker, by the nature of the activity or for other circumstances, does not \
      work eleven months."
    basis := [share2014, month2014]
    applies := fun _ l =>
      l.underElevenMonths &&
        (l.regime == .ordinary || l.regime == .naturalPerson || l.regime == .workingAbroad)
    outcome := fun _ _ => .undetermined [part2014] }

/-- The same, from 29 September 2015 to 30 May 2021, when the general legislation governs the
leave of the staff supplied to foreign entities. -/
def fewer2015 : Exception Local Answer :=
  { name := "under-eleven-months"
    summary := "The worker, by the nature of the activity or for other circumstances, does not \
      work eleven months."
    basis := [share2014, month2014]
    applies := fun _ l =>
      l.underElevenMonths &&
        (l.regime == .ordinary || l.regime == .naturalPerson || l.regime == .workingAbroad ||
          l.regime == .foreignEntityStaff)
    outcome := fun _ _ => .undetermined [part2014] }

/-- Ley 116/2013: a worker kept at work rests seven days a year at least. -/
def atWork2014 : Exception Local Answer :=
  { name := "kept-at-work"
    summary := "In exceptional circumstances the employer and the worker agree that the worker \
      stays at work and is paid the leave and the wage at the same time."
    basis := [kept2014, calendar2014]
    applies := fun _ l =>
      l.keptAtWork &&
        (l.regime == .ordinary || l.regime == .naturalPerson || l.regime == .workingAbroad)
    outcome := fun _ _ =>
      .determined { leave := { count := 7, unit := .day } } [kept2014, calendar2014] }

/-- The same, on the days when it reaches the staff supplied to foreign entities. -/
def atWork2015 : Exception Local Answer :=
  { name := "kept-at-work"
    summary := "In exceptional circumstances the employer and the worker agree that the worker \
      stays at work and is paid the leave and the wage at the same time."
    basis := [kept2014, calendar2014]
    applies := fun _ l =>
      l.keptAtWork &&
        (l.regime == .ordinary || l.regime == .naturalPerson || l.regime == .workingAbroad ||
          l.regime == .foreignEntityStaff)
    outcome := fun _ _ =>
      .determined { leave := { count := 7, unit := .day } } [kept2014, calendar2014] }

/-- Ley 116/2013: an employer who is a natural person guarantees seven days at least. -/
def person2014 : Exception Local Answer :=
  { name := "natural-person-employer"
    summary := "The employer is a natural person authorised to act as an employer."
    basis := [private2014, minimum2014, floor2014]
    applies := fun _ l => l.regime == .naturalPerson
    outcome := fun _ _ =>
      .determined { leave := { count := 7, unit := .day } }
        [private2014, minimum2014, floor2014] }

/-- Ley 116/2013: the armed forces and the Ministry of the Interior. -/
def forces2014 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the ministries of the armed forces and \
      of the interior, and the reservists in active service there."
    basis := [armed2014, reservist2014]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2014] }

/-- Until 24 September 2026: foreigners who are not permanent residents, outside Ley 116/2013. -/
def resident2014 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with \
      or without a work permit, who holds no post of foreign investment under article 31.2 of \
      Ley 77/1995 or article 28.2 of Ley 118/2014."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentGap] }

/-- From 18 to 27 June 2014: the posts of article 31.2 of Ley 77/1995. -/
def post1995 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts1995]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postGap] }

/-- From 28 June 2014 to 31 August 2018: the posts of article 28.2 of Ley 118/2014, with
Resolución 16/2014. -/
def post2014 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, leave2014, hired2014]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postOpen] }

/-- From 1 September 2018 to 31 December 2020: the posts of article 28.2 of Ley 118/2014, with
Resolución 14/2018. -/
def post2018 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, leave2018, hired2018]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postOpen] }

/-- From 1 January 2021 to 2 September 2026: the posts of article 28.2 of Ley 118/2014, with
Resolución 33/2020. -/
def post2021 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, leave2021, hired2021]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postOpen] }

/-- From 3 to 24 September 2026: the posts of article 28.2 of Ley 118/2014, with
Resolución 56/2026. -/
def post2026 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, leave2026, hired2026]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postOpen] }

/-- From 18 June 2014 to 28 September 2015: staff supplied to foreign entities. -/
def staff2014 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2014] }

/-- From 31 May 2021 to 24 September 2026: staff supplied to foreign entities. -/
def staff2021 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014]
    applies := fun _ l => l.regime == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2021] }

/-- From 18 June 2014 to 8 July 2020: seafarers on ships of foreign owners. -/
def sea2014 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [scope2014]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap2014] }

/-- From 9 July 2020 to 24 September 2026: seafarers on ships of foreign owners. -/
def sea2020 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sailor2020, sailing2020, procedure2020]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- From 18 June 2014 to 28 November 2022: prisoners who work. -/
def prisoner1999 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works."
    basis := [paid1999, prison1999, worker2014]
    applies := fun _ l =>
      l.regime == .prisoner || l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonOpen1999] }

/-- From 29 November 2022 to 16 March 2024: prisoners who work. -/
def prisoner2022 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works."
    basis := [prison2022, month2014]
    applies := fun _ l =>
      l.regime == .prisoner || l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonOpen2022] }

/-- From 17 March 2024 to 24 September 2026: prisoners who work, under Decreto-Ley 81/2023. -/
def prisoner2024 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works eleven months in the year and is not \
      kept at work."
    basis := [scope2024, month2024]
    applies := fun _ l =>
      l.regime == .prisoner && !l.underElevenMonths && !l.keptAtWork
    outcome := fun _ _ =>
      .determined { leave := { count := 30, unit := .day } } [month2024] }

/-- From 17 March 2024: prisoners who work less than eleven months. -/
def prisonerFewer : Exception Local Answer :=
  { name := "prisoner-under-eleven-months"
    summary := "A person deprived of liberty who does not work eleven months."
    basis := [share2024, month2024]
    applies := fun _ l => l.regime == .prisoner && l.underElevenMonths
    outcome := fun _ _ => .undetermined [prisonShare] }

/-- From 17 March 2024: prisoners kept at work instead of the leave. -/
def prisonerKept : Exception Local Answer :=
  { name := "prisoner-kept-at-work"
    summary := "A person deprived of liberty who agrees to stay at work and be paid the leave \
      and the wage at the same time."
    basis := [month2024, general2024, grant2024]
    applies := fun _ l => l.regime == .prisoner && l.keptAtWork
    outcome := fun _ _ => .undetermined [prisonKept] }

/-- From 17 March 2024: prisoners whom the ministry of the armed forces rules. -/
def prisonerForces : Exception Local Answer :=
  { name := "armed-forces-prisoner"
    summary := "A person deprived of liberty who works, military or civilian, to whom the norms \
      that the ministry of the armed forces approves for them apply."
    basis := [forces2024]
    applies := fun _ l => l.regime == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonForcesGap] }

/-- Article 74 c) sets its seven days with no condition on the time worked, while its item b), on
pay, sets one, so it prevails over the proportion of article 101. -/
def personOverFewer : Precedence :=
  { prevails := "natural-person-employer", over := "under-eleven-months"
    basis := [minimum2014, floor2014] }

/-- Article 74 c) is the minimum of every worker of these employers, so it prevails over the
guarantee of article 107, which is of seven days too. -/
def personOverKept : Precedence :=
  { prevails := "natural-person-employer", over := "kept-at-work"
    basis := [minimum2014, floor2014] }

/-- Ley 116/2013: the month of leave, the general branch until 24 September 2026. -/
def common : Branch Local Answer :=
  { name := "month-of-leave"
    summary := "A worker who works eleven months in the year."
    basis := [month2014]
    outcome := fun _ _ =>
      .determined { leave := { count := 30, unit := .day } } [month2014] }

/-- From 18 June 2014 to 27 June 2014: Ley 116/2013, with Ley 77/1995 on foreign investment. -/
def fromCode : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post1995,
        staff2014, sea2014, prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 28 June 2014 to 28 September 2015: with Ley 118/2014 and Resolución 16/2014. -/
def fromLey118 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2015, month := 9, day := 28 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post2014,
        staff2014, sea2014, prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 29 September 2015 to 31 August 2018: with Resolución 20/2015, on the staff of foreign
entities. -/
def fromStaff : Rule Local Answer :=
  { inForce :=
      { start := { year := 2015, month := 9, day := 29 }
        stop := some { year := 2018, month := 8, day := 31 } }
    general := common
    exceptions := [fewer2015, atWork2015, person2014, forces2014, resident2014, post2014, sea2014,
        prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 1 September 2018 to 8 July 2020: with Resolución 14/2018, on foreign investment. -/
def fromPosts : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 9, day := 1 }
        stop := some { year := 2020, month := 7, day := 8 } }
    general := common
    exceptions := [fewer2015, atWork2015, person2014, forces2014, resident2014, post2018, sea2014,
        prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 9 July 2020 to 31 December 2020: with Resolución 467/2019, on seafarers. -/
def fromSea : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 7, day := 9 }
        stop := some { year := 2020, month := 12, day := 31 } }
    general := common
    exceptions := [fewer2015, atWork2015, person2014, forces2014, resident2014, post2018, sea2020,
        prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 1 January 2021 to 30 May 2021: with Resolución 33/2020, on foreign investment. -/
def fromPay : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 1, day := 1 }
        stop := some { year := 2021, month := 5, day := 30 } }
    general := common
    exceptions := [fewer2015, atWork2015, person2014, forces2014, resident2014, post2021, sea2020,
        prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 31 May 2021 to 28 November 2022: with Resolución 61/2021, whose text was not found. -/
def fromUnread : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 5, day := 31 }
        stop := some { year := 2022, month := 11, day := 28 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post2021,
        staff2021, sea2020, prisoner1999]
    precedence := [personOverFewer, personOverKept] }

/-- From 29 November 2022 to 16 March 2024: with Ley 152/2022, on the execution of sentences. -/
def fromPrison : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 11, day := 29 }
        stop := some { year := 2024, month := 3, day := 16 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post2021,
        staff2021, sea2020, prisoner2022]
    precedence := [personOverFewer, personOverKept] }

/-- From 17 March 2024 to 2 September 2026: with Decreto-Ley 81/2023, on the work of prisoners. -/
def fromInmates : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 3, day := 17 }
        stop := some { year := 2026, month := 9, day := 2 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post2021,
        staff2021, sea2020, prisoner2024, prisonerFewer, prisonerKept, prisonerForces]
    precedence := [personOverFewer, personOverKept] }

/-- From 3 September 2026 to 24 September 2026: with Resolución 56/2026, on foreign investment. -/
def fromInvestment : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 3 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general := common
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, post2026,
        staff2021, sea2020, prisoner2024, prisonerFewer, prisonerKept, prisonerForces]
    precedence := [personOverFewer, personOverKept] }

/-- Ley 189/2026: fewer than eleven months of work give leave in proportion. -/
def fewer2026 : Exception Local Answer :=
  { name := "under-eleven-months"
    summary := "The worker, by the nature of the activity or for other circumstances, does not \
      work eleven months, and does not work part-time."
    basis := [share2026, month2026, thirty2026]
    applies := fun _ l =>
      l.underElevenMonths && !l.partTime &&
        (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost ||
          l.regime == .foreignEntityStaff)
    outcome := fun _ _ => .undetermined [part2026] }

/-- Ley 189/2026: part-time work gives leave in proportion. -/
def part2026Leave : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones."
    basis := [partial2026, month2026, thirty2026]
    applies := fun _ l =>
      l.partTime && (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost ||
          l.regime == .foreignEntityStaff)
    outcome := fun _ _ => .undetermined [hours2026] }

/-- Ley 189/2026: a worker kept at work rests fifteen days a year at least. -/
def atWork2026 : Exception Local Answer :=
  { name := "kept-at-work"
    summary := "In unforeseen circumstances of the work, and with the worker's written consent, \
      the worker stays at work and is paid the leave and the wage at the same time."
    basis := [kept2026, rest2026, calendar2026]
    applies := fun _ l =>
      l.keptAtWork && (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost ||
          l.regime == .foreignEntityStaff)
    outcome := fun _ _ =>
      .determined { leave := { count := 15, unit := .day } } [kept2026, rest2026, calendar2026] }

/-- Ley 189/2026: the armed forces and the Ministry of the Interior. -/
def forces2026 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the ministries of the armed forces and \
      of the interior, and the reservists in active service there."
    basis := [armed2026, reservist2026]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2026] }

/-- Ley 189/2026: prisoners who work, whose specific norm is Decreto-Ley 81/2023. -/
def prisoners : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works eleven months in the year and is not \
      kept at work."
    basis := [prison2026, prisonNorm2026, month2024]
    applies := fun _ l =>
      l.regime == .prisoner && !l.underElevenMonths && !l.keptAtWork
    outcome := fun _ _ =>
      .determined { leave := { count := 30, unit := .day } } [prisonNorm2026, month2024] }

/-- Ley 189/2026: seafarers on ships of foreign owners. -/
def seafarers : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sea2026, sailor2020, sailing2020, procedure2020]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- Ley 189/2026: work in another country. -/
def abroad : Exception Local Answer :=
  { name := "working-abroad"
    summary := "A worker who works in another country under a cooperation agreement, a contract \
      for the export of services or the like."
    basis := [abroad2026]
    applies := fun _ l => l.regime == .workingAbroad
    outcome := fun _ _ => .undetermined [abroadGap] }

/-- From 25 September 2026: foreigners under none of the classifications that the code lists. -/
def unlisted2026 : Exception Local Answer :=
  { name := "unlisted-foreigner"
    summary := "A foreigner or stateless person whose migratory classification is none of the five \
      that the labour code lists."
    basis := [scope2026, listed2026]
    applies := fun _ l => l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [unlistedGap] }

/-- From 25 September 2026: Ley 189/2026. -/
def underLey189 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "month-of-leave"
        summary := "A worker who works full time and eleven months in the year."
        basis := [month2026, thirty2026]
        outcome := fun _ _ =>
          .determined { leave := { count := 30, unit := .day } } [month2026, thirty2026] }
    exceptions :=
      [fewer2026, part2026Leave, atWork2026, forces2026, prisoners, prisonerFewer, prisonerKept,
        prisonerForces, seafarers, abroad, unlisted2026] }

/-- Cuba's annual-leave cell. The standard worker is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2014, month := 6, day := 18 } }
    Local := Local
    fromStandard := fun _ _ =>
      { underElevenMonths := false, partTime := false, keptAtWork := false, regime := .ordinary }
    versions :=
      [fromCode, fromLey118, fromStaff, fromPosts, fromSea, fromPay, fromUnread, fromPrison,
        fromInmates, fromInvestment, underLey189] }

end OWL.World.CU.Cells.LaborAnnualLeave
