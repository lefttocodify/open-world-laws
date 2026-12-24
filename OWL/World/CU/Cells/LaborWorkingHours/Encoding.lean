import OWL.World.CU.Cells.LaborWorkingHours.Local

/-!
# Cuba's working hours: the encoding

The labour code sets a working day of eight hours, which may be nine on some days, and lets the week
be set between forty and forty-four hours: the Ley 116, article 87, and from 25 September 2026 the
Ley 189, article 220. The Constitution of 2019, article 67, states the eight-hour day too. Overtime
is the work beyond the working time approved at the workplace. The codes say how much overtime a
worker can be made to work, and state no most that a worker may work.

Other answers go to those under fifteen, who may not work; to young workers; to exceptional regimes;
to reduced, part-time and shortened hours; to professional drivers; until 24 September 2026, to the
workers of an employer who is a natural person; to the armed forces and the Ministry of the
Interior; to the foreigners whom each code leaves out; until 24 September 2026, to those who hold
the posts of foreign investment that article 28.2 of the Ley 118 speaks of; and, from 25 September
2026, to shifts, to seafarers on foreign ships and to work in another country.
-/

namespace OWL.World.CU.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- Ley 116, article 87: eight hours a day, five days a week, and an hour more on some days. -/
def hours : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-87", version := "2014-06-18"
    language := "es"
    quote := "La duración de la jornada de trabajo es de ocho horas diarias como mínimo durante \
      cinco días a la semana; atendiendo a las condiciones técnico-organizativas existentes y las \
      necesidades de la producción o los servicios, la jornada diaria puede llegar en \
      determinados días de la semana hasta una hora adicional, siempre que no exceda el límite de \
      la jornada semanal." }

/-- Ley 116, article 87, second paragraph: the week may be set between forty and forty-four hours.
-/
def week : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-87", version := "2014-06-18"
    language := "es"
    quote := "La jornada semanal puede establecerse entre cuarenta y cuarenta y cuatro horas, en \
      dependencia de las labores y la necesidad de reducir gastos." }

/-- Ley 116, article 85: the heads of the entities set the working time, with the union. -/
def approval : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-85", version := "2014-06-18"
    language := "es"
    quote := "El régimen de trabajo y descanso se determina por los jefes de las organizaciones \
      superiores de dirección y las empresas, de acuerdo con la organización sindical." }

/-- Ley 116, article 85: what they approve is part of the collective agreement. -/
def agreement : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-85", version := "2014-06-18"
    language := "es"
    quote := "En ambos casos esta aprobación forma parte del Convenio Colectivo de Trabajo." }

/-- Ley 116, article 118: overtime is work beyond the working time or the one approved. -/
def extra : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-118", version := "2014-06-18"
    language := "es"
    quote := "Se considera trabajo extraordinario el que se convoca por iniciativa del empleador, \
      en exceso de la jornada de trabajo, o en su caso, de la jornada aprobada, y puede adoptar \
      la forma de horas extras, de doble turno o de habilitación como laborables de los días de \
      descanso semanal." }

/-- Ley 116, article 121: how much overtime a worker can be made to work. -/
def demand : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-121", version := "2014-06-18"
    language := "es"
    quote := "El trabajador no está obligado a laborar, por concepto de horas extras, más de \
      cuatro horas en dos días consecutivos, ni a doblar más de dos turnos en cada semana. \
      Tampoco le es exigible que labore más de ciento sesenta horas extraordinarias al año, \
      cuando concurran horas extras, doble turno y habilitación de los días de descanso semanal." }

/-- Ley 116, article 2 d): child labour is prohibited. -/
def childhood : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-2", version := "2014-06-18"
    language := "es"
    quote := "prohibición del trabajo infantil y la protección especial a los jóvenes en edades \
      comprendidas entre quince y dieciocho años de edad, que se incorporan al trabajo, con el \
      fin de garantizar su desarrollo integral;" }

/-- Ley 116, article 22: contracts from seventeen, and by way of exception from fifteen. -/
def capacity : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-22", version := "2014-06-18"
    language := "es"
    quote := "La capacidad para concertar contratos de trabajo se adquiere a los diecisiete años \
      de edad. Excepcionalmente los empleadores pueden concertar contratos de trabajo con los \
      jóvenes de quince y dieciséis años, con el consentimiento de los padres o tutores, en las \
      circunstancias y condiciones establecidas en este Código y su Reglamento." }

/-- Ley 116, article 65: at most seven hours a day and forty a week at fifteen and sixteen. -/
def youths : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-65", version := "2014-06-18"
    language := "es"
    quote := "La jornada de trabajo de los jóvenes de quince y dieciséis años no puede exceder de \
      siete horas diarias, ni de cuarenta semanales y no se les permite laborar en días de \
      descanso." }

/-- Ley 116, article 72: with an employer who is a natural person, the contract states what is
agreed. -/
def clauses : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-72", version := "2014-06-18"
    language := "es"
    quote := "En el sector no estatal las relaciones de trabajo entre trabajadores y personas \
      naturales autorizadas a actuar como empleadores se formalizan mediante un contrato de \
      trabajo o documento equivalente, donde se precisan las cláusulas y condiciones acordadas, \
      con copias para las partes." }

/-- Ley 116, article 72, second paragraph: the rules that govern these relations. -/
def fixed : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-72", version := "2014-06-18"
    language := "es"
    quote := "En estas relaciones rigen las disposiciones establecidas en esta Ley para el \
      contrato de trabajo por tiempo determinado o para la ejecución de un trabajo u obra." }

/-- Ley 116, article 73 c): the parties agree the working time. -/
def parties : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-73", version := "2014-06-18"
    language := "es"
    quote := "duración del trabajo, régimen de trabajo y descanso, cuantía y forma de la \
      remuneración;" }

/-- Ley 116, article 74 a): the working time that such an employer must guarantee. -/
def least : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-74", version := "2014-06-18"
    language := "es"
    quote := "la jornada de trabajo diaria es de ocho horas y puede llegar en determinados días \
      de la semana hasta una hora adicional siempre que no exceda el límite de cuarenta y cuatro \
      horas semanales;" }

/-- Ley 116, article 86: exceptional working regimes for certain posts or activities. -/
def regimes : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-86", version := "2014-06-18"
    language := "es"
    quote := "Los jefes de los órganos, organismos, entidades nacionales y organizaciones \
      superiores de dirección, para determinados cargos o actividades, pueden aprobar regímenes \
      de trabajo excepcionales cuando se requieran, ya sea por la naturaleza del trabajo, la \
      complejidad de su control, y porque se desarrollen en lugares inhóspitos, inaccesibles o \
      lejanos a la zona de residencia del trabajador, con una debida correspondencia entre el \
      tiempo de trabajo y descanso, en los períodos que comprenda." }

/-- Ley 116, article 88: reduced working time for those exposed to conditions that may harm them. -/
def exposed : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-88", version := "2014-06-18"
    language := "es"
    quote := "Excepcionalmente se establecen jornadas de trabajo reducidas con el cobro del \
      salario de la jornada completa, para los trabajadores que están expuestos de modo \
      prolongado a condiciones que pueden afectar su salud." }

/-- Ley 116, article 88, second paragraph: the Minister of Labour approves where it applies. -/
def minister : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-88", version := "2014-06-18"
    language := "es"
    quote := "Los cargos y actividades en las cuales se aplican jornadas reducidas son aprobados \
      por el Ministro de Trabajo y Seguridad Social, a propuesta de los jefes de los órganos, \
      organismos y entidades nacionales, cumplido el procedimiento regulado en el Reglamento de \
      este Código." }

/-- Ley 116, article 27: the parties may agree on less than the daily and weekly working time. -/
def shorter : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-27", version := "2014-06-18"
    language := "es"
    quote := "las partes pueden acordar la concertación de contratos con una duración inferior a \
      la jornada diaria y semanal, en cuyo caso la remuneración es proporcional al tiempo de \
      trabajo." }

/-- Ley 116, article 31: students work part time in term. -/
def students : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-31", version := "2014-06-18"
    language := "es"
    quote := "Los estudiantes de cursos diurnos, con diecisiete años de edad o más, pueden \
      contratarse por tiempo determinado o para la ejecución de un trabajo u obra, con jornada de \
      trabajo a tiempo parcial en los períodos docentes a los efectos de no afectar sus estudios \
      o en la totalidad de la jornada en las vacaciones o los períodos de receso" }

/-- Decreto 326, article 14: a shorter working time that the medical commissions rule. -/
def ruling : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-14", version := "2014-06-18"
    language := "es"
    quote := "En los casos en que las comisiones de Peritaje Médico Laboral dictaminan que estas \
      personas deben trabajar con una jornada de trabajo inferior a la establecida para la \
      entidad, se abona el salario en correspondencia con las horas trabajadas." }

/-- Decreto 326, article 14, first paragraph: whom the commissions assess. -/
def ruled : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-14", version := "2014-06-18"
    language := "es"
    quote := "Cuando resulte necesario avalar la capacidad de una persona con discapacidad o de \
      un egresado de la educación especial para un puesto de trabajo, la Dirección de Trabajo \
      Municipal, en coordinación con la Dirección Municipal de Salud, tramita su evaluación por \
      las comisiones de Peritaje Médico Laboral." }

/-- Ley 105, article 49: the employer may reduce the hours of a partially invalid worker. -/
def invalid : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-49", version := "2009-01-22"
    language := "es"
    quote := "Cuando la administración recibe el dictamen de la Comisión de Peritaje Médico \
      Laboral declarando la invalidez parcial del trabajador, de conformidad con lo prescrito por \
      ésta, procede de inmediato a aplicar alguna de las variantes siguientes:" }

/-- Ley 105, article 49, items b) and c): the last course is to reduce the hours. -/
def fewer : Cite :=
  { source := "CU", provision := "go-2009-ex4-ley-105/articulo-49", version := "2009-01-22"
    language := "es"
    quote := "b) lo reubica de forma priorizada en un cargo para el que se encuentre apto física \
      y mentalmente; y c) reduce su horario de trabajo." }

/-- Decreto 326, article 105 b): at most nine hours of driving a day. -/
def driving : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-105", version := "2014-06-18"
    language := "es"
    quote := "la duración efectiva de conducción no debe exceder de nueve (9) horas por día;" }

/-- Decreto 326, article 105: the heads who set the working time of professional drivers. -/
def drivers : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-105", version := "2014-06-18"
    language := "es"
    quote := "Los jefes de los órganos, organismos, entidades nacionales, organizaciones \
      superiores de dirección y empresas, para determinar el régimen de trabajo y descanso de los \
      conductores profesionales, tienen en cuenta lo siguiente:" }

/-- Ley 116, fourth final provision: the two ministries approve the labour rules of their own. -/
def forces : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-final-cuarta"
    version := "2014-06-18"
    language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo en \
      cuenta la política y los lineamientos trazados en el país y las características propias de \
      dichas instituciones, aprueban las normas y disposiciones que en materia laboral, salarial \
      y de otras retribuciones monetarias corresponda aplicar a los militares y a sus \
      trabajadores civiles." }

/-- Constitution, article 67: a working day of eight hours. -/
def constitution : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-67", version := "2019-04-10"
    language := "es"
    quote := "La persona que trabaja tiene derecho al descanso, que se garantiza por la jornada \
      de trabajo de ocho horas, el descanso semanal y las vacaciones anuales pagadas." }

/-- Ley 116, article 4, first paragraph: whose work the Code governs. -/
def scope2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-4"
    version := "2014-06-18", language := "es"
    quote := "Este Código regula las relaciones de trabajo que se establecen entre empleadores \
      radicados en el territorio nacional y las personas nacionales o extranjeras con residencia \
      permanente en el país, para el cumplimiento de los derechos y deberes recíprocos de las \
      partes." }

/-- Ley 116, article 9 a): who is a worker. -/
def worker2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-9"
    version := "2014-06-18", language := "es"
    quote := "trabajador: persona natural cubana o extranjera residente permanente en el \
      territorio nacional con capacidad jurídica, que labora con subordinación a una persona \
      jurídica o natural y percibe por ello una remuneración" }

/-- Ley 116, article 79: temporary residents need a permit to work. -/
def permit2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-79"
    version := "2014-06-18", language := "es"
    quote := "Los extranjeros y las personas sin ciudadanía residentes temporales en Cuba, están \
      obligados a obtener el permiso de trabajo para realizar cualquier labor, en cumplimiento \
      de las disposiciones contenidas al respecto en el Reglamento de este Código." }

/-- Decreto 326, article 224 a): the foreigners who need it are all but permanent residents. -/
def unpermitted2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-224"
    version := "2014-06-18", language := "es"
    quote := "a extranjeros no residentes permanentes en Cuba sin poseer el Permiso de Trabajo o \
      la autorización excepcional prevista en la ley a esos efectos" }

/-- Decreto 326, article 107: who may employ temporary residents, with the permit. -/
def employ2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-107"
    version := "2014-06-18", language := "es"
    quote := "pueden emplear extranjeros y personas sin ciudadanía residentes temporales en Cuba \
      solo cuando posean el Permiso de Trabajo actualizado" }

/-- Ley 118, article 28.2: who sets the labour rules of these posts in foreign investment. -/
def posts2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-28"
    version := "2014-06-28", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional pueden decidir, que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico, se desempeñen por personas no residentes \
      permanentes en el país y en esos casos determinar el régimen laboral a aplicar así como los \
      derechos y obligaciones de esos trabajadores." }

/-- Ley 189, article 3.1: the code applies to Cuban workers. -/
def scope2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Este Código se aplica a las relaciones de trabajo individuales que se establecen \
      entre empleadores radicados en el territorio nacional y trabajadoras cubanas" }

/-- Ley 189, article 3.2: the foreigners to whom it applies, by five classifications. -/
def listed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Es aplicable a los extranjeros bajo la clasificación migratoria de residente \
      permanente, provisional, temporal, de inmobiliaria y humanitario, según lo previsto en la \
      legislación migratoria." }

/-- Ley 189, article 220.3: eight hours a day, an hour more on some days, within 44 a week. -/
def hours26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-220", version := "2026-09-25"
    language := "es"
    quote := "La duración de la jornada diaria de trabajo es de ocho horas y puede llegar en \
      determinados días de la semana hasta una hora adicional, siempre que no exceda el límite de \
      la jornada semanal de cuarenta y cuatro horas." }

/-- Ley 189, article 220.1: the week may be set between forty and forty-four hours. -/
def week26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-220", version := "2026-09-25"
    language := "es"
    quote := "La jornada semanal puede establecerse entre cuarenta y cuarenta y cuatro horas, en \
      dependencia de las labores." }

/-- Ley 189, article 218.1: who approves the working time, with the union. -/
def approval26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-218", version := "2026-09-25"
    language := "es"
    quote := "El régimen de trabajo y descanso se aprueba por el jefe de la entidad, excepto en \
      las instituciones presupuestadas cuya aprobación corresponde a los jefes de los órganos del \
      Estado, organismos de la Administración Central del Estado, entidades nacionales y órganos \
      locales del Poder Popular, en todos los casos de común acuerdo con la organización \
      sindical." }

/-- Ley 189, article 483: what the clauses of the collective agreement must contain. -/
def clauses26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-483", version := "2026-09-25"
    language := "es"
    quote := "Las cláusulas del convenio colectivo de trabajo deben contener las especificidades \
      de la entidad para la mejor realización de los derechos, deberes y las condiciones de \
      trabajo que asumen las partes para el cumplimiento de lo previsto en este Código, las \
      disposiciones normativas complementarias y las especificaciones sobre:" }

/-- Ley 189, article 483 e): among them, the regime of work and rest. -/
def regime483 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-483", version := "2026-09-25"
    language := "es"
    quote := "el régimen de trabajo y descanso, horario de trabajo, pausas en la jornada de \
      trabajo y las previstas para el descanso y necesidades personales;" }

/-- Ley 189, article 227.1: overtime is work beyond the approved working time. -/
def extra26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-227", version := "2026-09-25"
    language := "es"
    quote := "El trabajo extraordinario es el que se convoca por iniciativa del empleador, en \
      exceso de la jornada aprobada, y puede adoptar la forma de horas extras, de doble turno o \
      de habilitación como laborables de los días de descanso semanal." }

/-- Ley 189, article 229.1: how much overtime a worker can be made to work. -/
def demand26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-229", version := "2026-09-25"
    language := "es"
    quote := "La persona trabajadora no está obligado a laborar, por concepto de horas extras, \
      más de cuatro horas en dos días consecutivos, ni a doblar más de dos turnos en cada semana." }

/-- Ley 189, article 229.2: no more than 160 hours of overtime a year can be required. -/
def yearly26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-229", version := "2026-09-25"
    language := "es"
    quote := "Tampoco le es exigible que labore más de ciento sesenta horas extraordinarias al \
      año, cuando concurran horas extras, doble turno y habilitación de los días de descanso \
      semanal." }

/-- Ley 189, article 11 i): work by those under fifteen is prohibited. -/
def childhood26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-11", version := "2026-09-25"
    language := "es"
    quote := "Se prohíbe toda forma de trabajo infantil, entendido como la participación de \
      niñas, niños, así como de los adolescentes menores de quince años de edad en actividades \
      laborales de cualquier índole y en cualquier sector" }

/-- Ley 189, article 27: work relations from eighteen, and by way of exception from fifteen. -/
def capacity26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-27", version := "2026-09-25"
    language := "es"
    quote := "La capacidad jurídica para establecer relaciones de trabajo se adquiere al cumplir \
      los dieciocho años de edad. 2. Excepcionalmente, los adolescentes entre quince y hasta \
      cumplir los dieciocho años de edad pueden incorporarse al trabajo en las circunstancias \
      excepcionales y condiciones establecidas en este Código." }

/-- Ley 189, article 133.3: from fifteen to seventeen, at most seven hours a day and forty a week,
and no overtime. -/
def youths26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-133", version := "2026-09-25"
    language := "es"
    quote := "Se prohíbe que los adolescentes de quince y hasta cumplir los dieciocho años de \
      edad realicen labores que excedan de siete horas diarias o cuarenta semanales; que realicen \
      trabajo extraordinario en cualquier modalidad;" }

/-- Ley 189, article 218.2: the same authorities may approve exceptional regimes. -/
def regimes26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-218", version := "2026-09-25"
    language := "es"
    quote := "Las autoridades previstas en el Apartado 1 de este artículo pueden aprobar \
      regímenes de trabajo y descanso excepcionales debido a la naturaleza del trabajo, la \
      complejidad de su control y la necesidad de reducir gastos, cuando el trabajo se realiza en \
      lugares inhóspitos, inaccesibles o lejanos al lugar de residencia de la persona \
      trabajadora, o para labores que se desarrollan en condiciones diferentes a las que se \
      establecen en este Código." }

/-- Ley 189, article 219.3: shifts may go beyond eight and forty-four hours if the average does not.
-/
def turns26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-219", version := "2026-09-25"
    language := "es"
    quote := "Cuando el trabajo se efectúe por turnos, la duración puede sobrepasar las ocho \
      horas diarias, y cuarenta y cuatro horas por semana, siempre que el promedio de horas de \
      trabajo calculado para un período de tres semanas, o un período más corto, no exceda de \
      ocho horas diarias ni de cuarenta y cuatro horas semanales." }

/-- Ley 189, article 224.1 a): reduced working time for those exposed to conditions that may harm
them. -/
def exposed26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-224", version := "2026-09-25"
    language := "es"
    quote := "A los trabajadores que en el desarrollo de su trabajo están expuestos de modo \
      prolongado a condiciones que pueden afectar su salud;" }

/-- Ley 189, article 225.1: the Minister of Labour approves where it applies. -/
def minister26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-225", version := "2026-09-25"
    language := "es"
    quote := "Los cargos y actividades en las cuales se aplican jornadas reducidas a las que se \
      hace referencia en el inciso a) del artículo anterior, se aprueban por el titular del \
      Ministerio de Trabajo y Seguridad Social" }

/-- Ley 189, article 224.1 c): reduced working time for professional and other activities. -/
def skilled26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-224", version := "2026-09-25"
    language := "es"
    quote := "para realizar actividades profesionales y otras de menor complejidad que lo \
      permitan, a partir de la capacidad demostrada de la persona trabajadora." }

/-- Ley 189, article 224.2: the employer authorises it, with the union. -/
def employer26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-224", version := "2026-09-25"
    language := "es"
    quote := "La jornada reducida a la que se hace referencia en el inciso c) del Apartado 1 de \
      este artículo, se autoriza por el empleador de común acuerdo con la organización sindical, \
      y en el convenio colectivo de trabajo se acuerdan las condiciones y el procedimiento para \
      su concertación." }

/-- Ley 189, article 54.1: the parties may agree on less than the daily and weekly working time. -/
def shorter26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-54", version := "2026-09-25"
    language := "es"
    quote := "Las partes pueden acordar realizar el trabajo en una jornada inferior a la jornada \
      diaria y semanal, en correspondencia con los requerimientos de la producción, los servicios \
      y la carga del puesto de trabajo" }

/-- Ley 189, article 55.4: the part-time hours are agreed in the contract. -/
def contract26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-55", version := "2026-09-25"
    language := "es"
    quote := "El horario de trabajo, la jornada de trabajo a tiempo parcial y la distribución de \
      las horas que deben laborar, se acuerdan en el contrato de trabajo que se suscribe \
      cumpliendo lo previsto en este Código." }

/-- Ley 189, article 61.1: students work part time in term. -/
def students26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-61", version := "2026-09-25"
    language := "es"
    quote := "pueden contratarse por tiempo determinado o mediante un contrato para la ejecución \
      de un trabajo u obra, con jornadas de trabajo a tiempo parcial en los períodos docentes \
      para no afectar sus estudios" }

/-- Ley 189, article 35.1: the medical commissions assess a person with a disability too. -/
def assessed26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-35", version := "2026-09-25"
    language := "es"
    quote := "Cuando resulte necesario avalar la aptitud para trabajar de una persona en \
      situación de discapacidad o de un egresado de la educación especial para un puesto de \
      trabajo, las direcciones municipales de Trabajo y Seguridad Social y de Salud, coordinan y \
      tramitan su evaluación por las comisiones de Peritaje Médico Laboral." }

/-- Ley 189, article 35.2: a shorter working time that the medical commissions rule. -/
def ruling26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-35", version := "2026-09-25"
    language := "es"
    quote := "Cuando las comisiones de Peritaje Médico Laboral dictaminan que los egresados de la \
      educación especial deben trabajar con una jornada de trabajo inferior a la establecida, se \
      abona la remuneración en correspondencia con las horas trabajadas" }

/-- Ley 189, article 300: the courses open to the employer of a partially invalid worker. -/
def invalid26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-300", version := "2026-09-25"
    language := "es"
    quote := "Si la Comisión de Peritaje Médico Laboral declara una reducción de la capacidad \
      laboral de la persona trabajadora para desempeñar el cargo que venía ocupando, y dictamina \
      su invalidez parcial, el empleador utiliza una de estas variantes:" }

/-- Ley 189, article 300, items b) and c): the last course is to reduce the hours. -/
def fewer26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-300", version := "2026-09-25"
    language := "es"
    quote := "b) lo reubica en un cargo para el que se encuentre apto física y mentalmente, con \
      preferencia en la entidad donde labora; o c) reduce su horario de trabajo." }

/-- Ley 189, article 460.1 b): at most nine hours of driving a day. -/
def driving26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-460", version := "2026-09-25"
    language := "es"
    quote := "la duración efectiva de conducción no debe exceder de nueve horas por día;" }

/-- Ley 189, article 203 c): a temporary reduction agreed with the worker. -/
def temporary26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-203", version := "2026-09-25"
    language := "es"
    quote := "pactar con la persona trabajadora la modificación de las condiciones iniciales \
      mediante la reducción temporal de la jornada de trabajo, en cuyo caso la remuneración se \
      abona por el tiempo real laborado." }

/-- Ley 189, article 449.1: seafarers on foreign ships are under rules of their own. -/
def sea26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-449", version := "2026-09-25"
    language := "es"
    quote := "Para la contratación de la Gente de Mar, que presta servicios en buques de navieras \
      o armadores extranjeros, destinados al transporte de mercancías y pasajeros por vía \
      marítima, lacustre y fluvial, embarcaciones de recreo u otros usos comerciales incluidos \
      los cruceros, los remolcadores, y de aquellos medios navales destinados a las actividades \
      auxiliares o conexas, se establecen una relación de trabajo especial que se rige por las \
      disposiciones normativas específicas." }

/-- Ley 189, article 444: the labour rights of those who work abroad follow specific rules. -/
def abroad444 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-444", version := "2026-09-25"
    language := "es"
    quote := "Durante el período en que la persona trabajadora labora en el exterior, le asisten \
      los derechos del trabajo y la seguridad social que le correspondan, según lo previsto en \
      las disposiciones normativas específicas." }

/-- Ley 189, article 445: specific rules govern the particulars of service abroad. -/
def abroad445 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-445", version := "2026-09-25"
    language := "es"
    quote := "Las particularidades para la prestación de servicio en el exterior, en cualquiera \
      de sus modalidades, se regulan en disposiciones normativas específicas." }

/-- Ley 189, tenth special provision: the two ministries approve the labour rules of their own. -/
def forces26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/disposicion-especial-decima"
    version := "2026-09-25"
    language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo en \
      cuenta la política y los lineamientos trazados en el país y las características propias de \
      sus instituciones, aprueban las disposiciones normativas que en materia del trabajo, \
      disciplina, solución de conflictos, salarial y de otras retribuciones monetarias, \
      corresponde aplicar a los militares, combatientes y a sus trabajadores civiles." }

/-- Where the law was searched for the most a worker may work, overtime included. -/
abbrev searches : List String :=
  ["text mirror, CU at 54cce84b, all 45 norms it holds, every provision and wording: máximo or \
    límite with horas or jornada, horas extra, trabajo extraordinario, doble turno, horas diarias, \
    horas semanales, horas al año, cuarenta y cuatro, régimen de trabajo, horario de trabajo",
   "text mirror, CU at 54cce84b, go-2014-ex29-ley-116, articles 84 to 93 and 118 to 122, \
    go-2014-ex29-decreto-326, articles 105, 106, 122 to 125, 147 and 226, and goc-2026-540-o78, \
    articles 216 to 230, read in full"]

/-- Until 24 September 2026: whether the limits at fifteen and sixteen hold overtime too. -/
def youthMost : Blocker :=
  .human youths "no puede exceder de siete horas diarias, ni de cuarenta semanales"
    "Whether the limit on the working time of those of fifteen and sixteen is also the most they \
      may work, overtime included, or bounds only the ordinary working time, beyond which article \
      118 puts overtime. No provision of the Ley 116 or the Decreto 326 says that they may work \
      overtime or that they may not."

/-- Until 24 September 2026: where the overtime of a worker on shorter hours starts. -/
def beyond : Blocker :=
  .human extra "en exceso de la jornada de trabajo, o en su caso, de la jornada aprobada"
    "Whether the overtime of a worker whose working time is shorter than the one approved for the \
      entity starts beyond the worker's own shorter hours or only beyond the full working time \
      approved. Article 118 speaks of the approved working time and does not say whose."

/-- From 25 September 2026: where the overtime of a worker on shorter hours starts. -/
def beyond26 : Blocker :=
  .human extra26 "en exceso de la jornada aprobada"
    "Whether the overtime of a worker whose working time is shorter than the one approved for the \
      entity starts beyond the worker's own shorter hours or only beyond the full working time \
      approved. Article 227.1 speaks of the approved working time and does not say whose."

/-- Until 24 September 2026: whether nine hours of driving is the most a driver may work. -/
def driverMost : Blocker :=
  .human driving "duración efectiva de conducción"
    "Whether the nine hours a day, which bound the effective driving, are also the most a \
      professional driver may work in a day, or leave other work and overtime beyond them without \
      a limit. Article 105 speaks only of driving."

/-- From 25 September 2026: whether nine hours of driving is the most a driver may work. -/
def driverMost26 : Blocker :=
  .human driving26 "duración efectiva de conducción"
    "Whether the nine hours a day, which bound the effective driving, are also the most a \
      professional driver may work in a day, or leave other work and overtime beyond them without \
      a limit. Article 460.1 speaks only of driving."

/-- Until 24 September 2026: the hours agreed with an employer who is a natural person. -/
def agreedPerson : Blocker :=
  .fact "the working time the parties agreed in the contract with an employer who is a natural \
    person, under article 73 c) of the Ley 116"

/-- Until 24 September 2026: whether the article on overtime reaches these workers. -/
def reaches : Blocker :=
  .human fixed "contrato de trabajo por tiempo determinado o para la ejecución de un trabajo u obra"
    "Whether article 118, which makes overtime the work beyond the working time or the one \
      approved, reaches the workers of an employer who is a natural person. It speaks of every \
      employer, and article 9 b) counts a natural person among them; but article 72 names, for \
      these relations, only the rules on the fixed-term contract and the contract for a piece of \
      work."

/-- Until 24 September 2026: the hours of a part-time contract. -/
def agreed : Blocker :=
  .fact "the working time the parties agreed in the contract, which article 27 of the Ley 116 \
    puts below the daily and weekly working time"

/-- From 25 September 2026: the hours of a part-time contract. -/
def agreed26 : Blocker :=
  .fact "the working time the parties agreed in the contract, which article 54.1 of the Ley 189 \
    puts below the daily and weekly working time"

/-- From 25 September 2026: the hours of a worker under a temporary reduction. -/
def reduced26 : Blocker :=
  .fact "the reduced working time agreed with the worker under article 203 c) of the Ley 189, for \
    which it states no figure"

/-- From 25 September 2026: the rules of seafarers on foreign ships. -/
def seaGap : Blocker :=
  .gap "the specific norms on seafarers who serve on ships of foreign owners or operators, to \
    which article 449.1 of the Ley 189 leaves their relation of work, and which the text mirror \
    does not hold: what working time, start of overtime and maximum they set"

/-- From 25 September 2026: the rules of work in another country. -/
def abroadGap : Blocker :=
  .gap "the specific norms on work in another country, to which articles 444 and 445 of the Ley \
    189 leave the rights of the worker, and which the text mirror does not hold: what working \
    time, start of overtime and maximum they set"

/-- Until 24 September 2026: the labour rules of the two ministries. -/
def armedGap : Blocker :=
  .gap "the labour rules that the ministries of the armed forces and of the Interior approve for \
    the military and for their civilian workers, under the fourth final provision of the Ley 116, \
    and which the text mirror does not hold: what working time, start of overtime and maximum \
    they set"

/-- From 18 to 27 June 2014: the hours of foreigners who are not permanent residents. -/
def firstDaysGap : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Articles 4 and 9 a) of the Ley 116 \
    limit the code to Cubans and permanent residents. Its article 79 and articles 107 and 224 a) \
    of the Decreto 326 speak of the work permit of these persons, and state no hours. The Ley 118, \
    on foreign investment, is held from 28 June 2014. The law before it, the Ley 77 of 1995, and \
    the norms on migration and on foreigners of those days are not in the text mirror: what \
    working time, start of overtime and maximum they set"

/-- From 28 June 2014 to 9 April 2019: the same hours, outside the posts of article 28.2 of the Ley
118. -/
def residentGap : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Articles 4 and 9 a) of the Ley 116 \
    limit the code to Cubans and permanent residents. Its article 79 and articles 107 and 224 a) \
    of the Decreto 326 speak of the work permit of these persons, and state no hours. Article 28 \
    of the Ley 118, on foreign investment, states none either, and leaves the labour rules of some \
    posts to the companies. Its Reglamento and the norms on migration and on foreigners of those \
    days are not in the text mirror: what working time, start of overtime and maximum they set"

/-- From 10 April 2019 to 24 September 2026: the same, beside the Constitution's eight hours. -/
def residentGap19 : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Article 67 of the Constitution \
    states a working day of eight hours for the person who works, and no week, no start of \
    overtime and no maximum. Articles 4 and 9 a) of the Ley 116 limit the code to Cubans and \
    permanent residents. Its article 79 and articles 107 and 224 a) of the Decreto 326 speak of \
    the work permit of these persons, and state no hours. Article 28 of the Ley 118, on foreign \
    investment, states none either, and leaves the labour rules of some posts to the companies. \
    Its Reglamento and the norms on migration and on foreigners of those days are not in the text \
    mirror: what working time, start of overtime and maximum they set"

/-- From 25 September 2026: the hours of foreigners whom the code does not list. -/
def unlistedGap : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person whose migratory \
    classification is none of the five that article 3.2 of the Ley 189 lists. Article 3 applies \
    the code to Cubans and to foreigners under those five, and names no others. Article 67 of the \
    Constitution states a working day of eight hours for the person who works, and no week, no \
    start of overtime and no maximum. The Ley 118, on foreign investment, states none. Its \
    Reglamento, and the norms on migration and on foreigners before 1 November 2026, are not in \
    the text mirror: what working time, start of overtime and maximum they set"

/-- From 25 September 2026: the labour rules of the two ministries. -/
def armedGap26 : Blocker :=
  .gap "the labour rules that the ministries of the armed forces and of the Interior approve for \
    the military and for their civilian workers, under the tenth special provision of the Ley \
    189, and which the text mirror does not hold: what working time, start of overtime and \
    maximum they set"

/-- Until 24 September 2026: a person under fifteen, who may not work. -/
def child : Exception Local Answer :=
  { name := "under-fifteen"
    summary := "A person under fifteen, who may not work."
    basis := [childhood, capacity]
    applies := fun _ l =>
      l.age < 15 && l.arrangement != .notPermanentResident && l.arrangement != .unlistedForeigner &&
        l.arrangement != .foreignInvestmentPost
    outcome := fun _ _ =>
      .notApplicable "A person under fifteen may not work, so the law sets no working time for \
        them." [childhood, capacity] }

/-- Until 24 September 2026: those who serve or work in the armed forces and the Ministry of the
Interior. -/
def armed14 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "A member of the armed forces or of the Ministry of the Interior, or one of their \
      civilian workers."
    basis := [forces]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .armed
    outcome := fun _ _ =>
      .undetermined [armedGap] }

/-- Until 24 September 2026: a worker of fifteen or sixteen. -/
def minor14 : Exception Local Answer :=
  { name := "fifteen-or-sixteen"
    summary := "A worker of fifteen or sixteen."
    basis := [youths, extra, approval, agreement, clauses, fixed, parties]
    applies := fun _ l =>
      !(l.age < 15) && l.age < 17 && l.arrangement != .armed &&
        l.arrangement != .notPermanentResident && l.arrangement != .unlistedForeigner &&
        l.arrangement != .foreignInvestmentPost
    outcome := fun _ l =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 7, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [youths]
          overtime :=
            if l.arrangement == .naturalPerson then .undetermined [agreedPerson, reaches]
            else
              .delegated (.body (.other "Convenio Colectivo de Trabajo"))
                [extra, approval, agreement]
          maximum := .undetermined [youthMost] }
        [youths, extra, approval, agreement, clauses, fixed, parties] }

/-- Until 24 September 2026: a worker under an exceptional working regime. -/
def regime14 : Exception Local Answer :=
  { name := "exceptional-regime"
    summary := "A worker whose post or activity has an exceptional working regime approved."
    basis := [regimes, extra, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .exceptional
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales \
              y organizaciones superiores de dirección")) [regimes]
          overtime :=
            .delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales \
              y organizaciones superiores de dirección")) [extra, regimes]
          maximum := .noRule searches [demand] }
        [regimes, extra, demand] }

/-- Until 24 September 2026: a worker on reduced hours for exposure to conditions that may harm
health. -/
def exposure14 : Exception Local Answer :=
  { name := "health-exposure"
    summary := "A worker on the reduced hours approved for prolonged exposure to conditions that \
      may harm health."
    basis := [exposed, minister, extra, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .exposure
    outcome := fun _ _ =>
      .determined
        { normal := .delegated (.body .minister) [exposed, minister]
          overtime := .delegated (.body .minister) [extra, minister]
          maximum := .noRule searches [demand] }
        [exposed, minister, extra, demand] }

/-- Until 24 September 2026: a part-time worker, a student in term time among them. -/
def part14 : Exception Local Answer :=
  { name := "part-time"
    summary := "A worker whose contract is for less than the daily and weekly working time."
    basis := [shorter, students, extra, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .partTime
    outcome := fun _ _ =>
      .determined
        { normal := .undetermined [agreed]
          overtime := .undetermined [beyond]
          maximum := .noRule searches [demand] }
        [shorter, students, extra, demand] }

/-- Until 24 September 2026: a person with a disability or a graduate of special education whom the
medical commissions rule must work less. -/
def ruled14 : Exception Local Answer :=
  { name := "medical-ruling"
    summary := "A person with a disability or a graduate of special education whom the medical \
      commissions rule must work a shorter working time."
    basis := [ruled, ruling, extra, demand]
    applies := fun _ l =>
      !(l.age < 17) && (l.arrangement == .graduate || l.arrangement == .disability)
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "comisiones de Peritaje Médico Laboral"))
              [ruled, ruling]
          overtime := .undetermined [beyond]
          maximum := .noRule searches [demand] }
        [ruled, ruling, extra, demand] }

/-- Until 24 September 2026: a partially invalid worker whose hours the employer reduces. -/
def invalid14 : Exception Local Answer :=
  { name := "partial-invalidity"
    summary := "A worker declared partially invalid, whose hours the employer reduces."
    basis := [invalid, fewer, extra, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .invalidity
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "administración"))
              [invalid, fewer]
          overtime := .undetermined [beyond]
          maximum := .noRule searches [demand] }
        [invalid, fewer, extra, demand] }

/-- Until 24 September 2026: a professional driver. -/
def driver14 : Exception Local Answer :=
  { name := "professional-driver"
    summary := "A professional driver, outside the urgent cases in which the limit on driving is \
      lifted."
    basis := [hours, week, extra, approval, agreement, drivers, driving]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .driver
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [hours, week]
          overtime :=
            .delegated (.body (.other "Convenio Colectivo de Trabajo"))
              [extra, approval, agreement]
          maximum := .undetermined [driverMost] }
        [hours, week, extra, approval, agreement, drivers, driving] }

/-- Until 24 September 2026: a worker whose employer is a natural person. -/
def person14 : Exception Local Answer :=
  { name := "natural-person-employer"
    summary := "A worker whose employer is a natural person."
    basis := [least, clauses, fixed, parties, extra, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .naturalPerson
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [least]
          overtime := .undetermined [agreedPerson, reaches]
          maximum := .noRule searches [demand, least] }
        [least, clauses, fixed, parties, extra, demand] }

/-- From 18 to 27 June 2014: foreigners who are not permanent residents. -/
def residentFirst : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.arrangement == .notPermanentResident || l.arrangement == .unlistedForeigner ||
        l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .undetermined [firstDaysGap] }

/-- From 28 June 2014 to 9 April 2019: foreigners who are not permanent residents. -/
def resident14 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds no post under article 28.2 of the Ley 118."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.arrangement == .notPermanentResident || l.arrangement == .unlistedForeigner
    outcome := fun _ _ =>
      .undetermined [residentGap] }

/-- From 10 April 2019 to 24 September 2026: the same persons, under the Constitution of 2019. -/
def resident19 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds no post under article 28.2 of the Ley 118."
    basis := [constitution, scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.arrangement == .notPermanentResident || l.arrangement == .unlistedForeigner
    outcome := fun _ _ =>
      .undetermined [residentGap19] }

/-- From 28 June 2014 to 24 September 2026: the posts of article 28.2 of the Ley 118. -/
def investmentPost : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly foreign \
      company, or the parties to an international economic association contract, decided to give \
      to such a person."
    basis := [posts2014]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
          o de las empresas de capital totalmente extranjero o las partes en los contratos de \
          asociación económica internacional"))
        [posts2014] }

/-- From 25 September 2026: a person under fifteen, who may not work. -/
def child26 : Exception Local Answer :=
  { name := "under-fifteen"
    summary := "A person under fifteen, who may not work."
    basis := [childhood26, capacity26]
    applies := fun _ l => l.age < 15 && l.arrangement != .unlistedForeigner
    outcome := fun _ _ =>
      .notApplicable "A person under fifteen may not work, so the law sets no working time for \
        them." [childhood26, capacity26] }

/-- From 25 September 2026: those who serve or work in the armed forces and the Ministry of the
Interior. -/
def armed26 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "A member of the armed forces or of the Ministry of the Interior, or one of their \
      civilian workers."
    basis := [forces26]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .armed
    outcome := fun _ _ =>
      .undetermined [armedGap26] }

/-- From 25 September 2026: seafarers on the ships of foreign shipowners. -/
def seafarer26 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign shipowner."
    basis := [sea26]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .seafarer
    outcome := fun _ _ =>
      .undetermined [seaGap] }

/-- From 25 September 2026: those who work in another country. -/
def abroad26 : Exception Local Answer :=
  { name := "working-abroad"
    summary := "A worker who works in another country for a Cuban or foreign entity."
    basis := [abroad444, abroad445]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .workingAbroad
    outcome := fun _ _ =>
      .undetermined [abroadGap] }

/-- From 25 September 2026: a worker from fifteen to seventeen. -/
def minor26 : Exception Local Answer :=
  { name := "fifteen-to-seventeen"
    summary := "A worker from fifteen to seventeen."
    basis := [youths26, extra26, approval26, clauses26, regime483]
    applies := fun _ l =>
      !(l.age < 15) && l.age < 18 && l.arrangement != .armed && l.arrangement != .seafarer &&
        l.arrangement != .workingAbroad && l.arrangement != .unlistedForeigner
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 7, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [youths26]
          overtime :=
            .delegated (.body (.other "convenio colectivo de trabajo"))
              [extra26, approval26, clauses26, regime483]
          maximum :=
            .determined
              [{ amount := { count := 7, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [youths26] }
        [youths26, extra26, approval26, clauses26, regime483] }

/-- From 25 September 2026: a worker under an exceptional regime of work and rest. -/
def regime26 : Exception Local Answer :=
  { name := "exceptional-regime"
    summary := "A worker for whose work an exceptional regime of work and rest is approved."
    basis := [regimes26, approval26, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .exceptional
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "jefe de la entidad, excepto en las instituciones \
              presupuestadas cuya aprobación corresponde a los jefes de los órganos del \
              Estado, organismos de la Administración Central del Estado, entidades \
              nacionales y órganos locales del Poder Popular"))
              [regimes26, approval26]
          overtime :=
            .delegated (.body (.other "jefe de la entidad, excepto en las instituciones \
              presupuestadas cuya aprobación corresponde a los jefes de los órganos del \
              Estado, organismos de la Administración Central del Estado, entidades \
              nacionales y órganos locales del Poder Popular"))
              [extra26, regimes26, approval26]
          maximum := .noRule searches [demand26, yearly26] }
        [regimes26, approval26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a worker on shifts, whose limits are averages over three weeks at most.
-/
def shift26 : Exception Local Answer :=
  { name := "shift-work"
    summary := "A worker on shifts, whose eight and forty-four hours are averages over three \
      weeks at most."
    basis := [turns26, extra26, approval26, clauses26, regime483, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .shifts
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [turns26]
          overtime :=
            .delegated (.body (.other "convenio colectivo de trabajo"))
              [extra26, approval26, clauses26, regime483]
          maximum := .noRule searches [demand26, yearly26] }
        [turns26, extra26, approval26, clauses26, regime483, demand26, yearly26] }

/-- From 25 September 2026: a worker on reduced hours for exposure to conditions that may harm
health. -/
def exposure26 : Exception Local Answer :=
  { name := "health-exposure"
    summary := "A worker on the reduced hours approved for prolonged exposure to conditions that \
      may harm health."
    basis := [exposed26, minister26, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .exposure
    outcome := fun _ _ =>
      .determined
        { normal := .delegated (.body .minister) [exposed26, minister26]
          overtime := .delegated (.body .minister) [extra26, minister26]
          maximum := .noRule searches [demand26, yearly26] }
        [exposed26, minister26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a worker on reduced hours for professional or less complex activities.
-/
def skilled : Exception Local Answer :=
  { name := "professional-reduction"
    summary := "A worker on the reduced hours authorised for professional activities and others \
      of less complexity."
    basis := [skilled26, employer26, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .professional
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "empleador de común acuerdo con la organización \
              sindical")) [skilled26, employer26]
          overtime :=
            .delegated (.body (.other "empleador de común acuerdo con la organización \
              sindical")) [extra26, employer26]
          maximum := .noRule searches [demand26, yearly26] }
        [skilled26, employer26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a part-time worker, a student in term time and a person with a
disability ruled to work less among them. -/
def part26 : Exception Local Answer :=
  { name := "part-time"
    summary := "A worker who agrees to work less than the daily and weekly working time, or a \
      person with a disability whom the medical commissions rule must do so."
    basis := [shorter26, contract26, students26, assessed26, extra26, demand26, yearly26]
    applies := fun _ l =>
      !(l.age < 18) && (l.arrangement == .partTime || l.arrangement == .disability)
    outcome := fun _ _ =>
      .determined
        { normal := .undetermined [agreed26]
          overtime := .undetermined [beyond26]
          maximum := .noRule searches [demand26, yearly26] }
        [shorter26, contract26, students26, assessed26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a worker whose working time is reduced for a time for economic reasons.
-/
def cut26 : Exception Local Answer :=
  { name := "temporary-reduction"
    summary := "A worker who has agreed to a temporary reduction of the working time for economic \
      reasons."
    basis := [temporary26, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .reduction
    outcome := fun _ _ =>
      .determined
        { normal := .undetermined [reduced26]
          overtime := .undetermined [beyond26]
          maximum := .noRule searches [demand26, yearly26] }
        [temporary26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a graduate of special education whom the medical commissions rule must
work less. -/
def ruled26 : Exception Local Answer :=
  { name := "medical-ruling"
    summary := "A graduate of special education whom the medical commissions rule must work a \
      shorter working time."
    basis := [ruling26, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .graduate
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "comisiones de Peritaje Médico Laboral"))
              [ruling26]
          overtime := .undetermined [beyond26]
          maximum := .noRule searches [demand26, yearly26] }
        [ruling26, extra26, demand26, yearly26] }

/-- From 25 September 2026: a partially invalid worker whose hours the employer reduces. -/
def lessened26 : Exception Local Answer :=
  { name := "partial-invalidity"
    summary := "A worker declared partially invalid, whose hours the employer reduces."
    basis := [invalid26, fewer26, invalid, fewer, extra26, demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .invalidity
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "empleador"))
              [invalid26, fewer26, invalid, fewer]
          overtime := .undetermined [beyond26]
          maximum := .noRule searches [demand26, yearly26] }
        [invalid26, fewer26, invalid, fewer, extra26, demand26, yearly26] }

/-- From 25 September 2026: a professional driver. -/
def driver26 : Exception Local Answer :=
  { name := "professional-driver"
    summary := "A professional driver, outside the urgent cases in which the limit on driving is \
      lifted."
    basis := [hours26, week26, extra26, approval26, clauses26, regime483, driving26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .driver
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [hours26, week26]
          overtime :=
            .delegated (.body (.other "convenio colectivo de trabajo"))
              [extra26, approval26, clauses26, regime483]
          maximum := .undetermined [driverMost26] }
        [hours26, week26, extra26, approval26, clauses26, regime483, driving26] }

/-- From 25 September 2026: foreigners under none of the classifications that the code lists. -/
def unlisted2026 : Exception Local Answer :=
  { name := "unlisted-foreigner"
    summary := "A foreigner or stateless person whose migratory classification is none of the five \
      that the labour code lists."
    basis := [constitution, scope2026, listed2026]
    applies := fun _ l => l.arrangement == .unlistedForeigner
    outcome := fun _ _ => .undetermined [unlistedGap] }

/-- The labour code of 2014, from 18 to 27 June 2014, before the Ley 118. -/
def firstDays : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "code-hours"
        summary := "A full-time worker under the labour code whom no exception covers."
        basis := [hours, week, extra, approval, agreement, demand]
        outcome := fun _ _ =>
          .determined
            { normal :=
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 44, unit := .hour }, per := .week }]
                  [hours, week]
              overtime :=
                .delegated (.body (.other "Convenio Colectivo de Trabajo"))
                  [extra, approval, agreement]
              maximum := .noRule searches [demand] }
            [hours, week, extra, approval, agreement, demand] }
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
      driver14, person14, residentFirst] }

/-- The labour code of 2014, with the Ley 118 and before the Constitution of 2019. -/
def since2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "code-hours"
        summary := "A full-time worker under the labour code whom no exception covers."
        basis := [hours, week, extra, approval, agreement, demand]
        outcome := fun _ _ =>
          .determined
            { normal :=
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 44, unit := .hour }, per := .week }]
                  [hours, week]
              overtime :=
                .delegated (.body (.other "Convenio Colectivo de Trabajo"))
                  [extra, approval, agreement]
              maximum := .noRule searches [demand] }
            [hours, week, extra, approval, agreement, demand] }
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
      driver14, person14, resident14, investmentPost] }

/-- The labour code of 2014 under the Constitution of 2019, which states the eight-hour day. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "code-hours"
        summary := "A full-time worker under the labour code whom no exception covers."
        basis := [constitution, hours, week, extra, approval, agreement, demand]
        outcome := fun _ _ =>
          .determined
            { normal :=
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 44, unit := .hour }, per := .week }]
                  [constitution, hours, week]
              overtime :=
                .delegated (.body (.other "Convenio Colectivo de Trabajo"))
                  [extra, approval, agreement]
              maximum := .noRule searches [demand] }
            [constitution, hours, week, extra, approval, agreement, demand] }
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
      driver14, person14, resident19, investmentPost] }

/-- The labour code of 2026. -/
def since2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "code-hours"
        summary := "A full-time worker under the labour code whom no exception covers."
        basis := [constitution, hours26, week26, extra26, approval26, clauses26, regime483,
          demand26, yearly26]
        outcome := fun _ _ =>
          .determined
            { normal :=
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 44, unit := .hour }, per := .week }]
                  [constitution, hours26, week26]
              overtime :=
                .delegated (.body (.other "convenio colectivo de trabajo"))
                  [extra26, approval26, clauses26, regime483]
              maximum := .noRule searches [demand26, yearly26] }
            [constitution, hours26, week26, extra26, approval26, clauses26, regime483,
              demand26, yearly26] }
    exceptions := [child26, armed26, seafarer26, abroad26, minor26, regime26, shift26,
      exposure26, skilled, part26, cut26, ruled26, lessened26, driver26, unlisted2026] }

/-- Cuba's working hours cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2014, month := 6, day := 18 } }
    Local := Local
    fromStandard := fun f _ => { age := f.age, arrangement := .ordinary }
    versions := [firstDays, since2014, since2019, since2026] }

end OWL.World.CU.Cells.LaborWorkingHours
