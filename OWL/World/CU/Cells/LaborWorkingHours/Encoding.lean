import OWL.World.CU.Cells.LaborWorkingHours.Local

/-!
# Cuba's working hours: the encoding

The labour code sets a working day of eight hours, which may be nine on some days, and lets the week
be set between forty and forty-four hours: the Ley 116, article 87, and from 25 September 2026 the
Ley 189, article 220. The Constitutions of 1976 and 2019 state the eight-hour day too. Overtime is
the work beyond the working time approved at the workplace. The codes say how much overtime a worker
can be made to work, and state no most that a worker may work.

Other answers go to those under fifteen, who may not work; to young workers; to exceptional regimes;
to reduced, part-time and shortened hours; to professional drivers; until 24 September 2026, to the
workers of an employer who is a natural person; and, from 25 September 2026, to shifts.

Prisoners who work follow the working time approved in the entity where they work, by a norm of
their own, the Decreto-Ley 81/2023, from 17 March 2024. Before that day the texts leave their hours
open. Norms that the text mirror does not hold govern the two armed ministries, the prisoners whom
the ministry of the armed forces rules, seafarers with foreign shipowners, on some days the staff
supplied to foreign entities, and, from 25 September 2026, those who work abroad.

No norm read gives a week, a start of overtime or a maximum to the foreigners whom each code leaves
out. Until 24 September 2026 the laws on foreign investment let the companies set the labour rules
of those who hold some of their posts, and the regulations on work there put overtime under the
general legislation: which prevails is left to a person.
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

/-- Constitution of 1976, article 45 of the mirror, printed as article 46: eight hours a day, until
9 April 2019. -/
def constitution76 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-45"
    version := "1992-07-13", language := "es"
    quote := "Todo el que trabaja tiene derecho al descanso, que se garantiza por la jornada \
      laboral de ocho horas, el descanso semanal y las vacaciones anuales pagadas." }

/-- Ley 77/1995, article 31.2: who sets the labour rules of the posts of foreign investment before
the Ley 118. -/
def posts1995 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-31"
    version := "1995-09-06", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional, pueden decidir que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico se desempeñen por personas no residentes \
      permanentes en el país y, en esos casos, determinar el régimen laboral a aplicar y los \
      derechos y obligaciones de esos trabajadores." }

/-- Ley 116, article 8: the code holds in foreign companies' branches, with the adaptations of other
norms. -/
def branches2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-8"
    version := "2014-06-18", language := "es"
    quote := "En las modalidades de la inversión extranjera, sucursales y agentes de sociedades \
      mercantiles extranjeras radicadas en Cuba se cumple en materia de trabajo, lo establecido \
      en este Código y su legislación complementaria, con las adecuaciones que establezca la Ley \
      de la Inversión Extranjera y las disposiciones legales a tales efectos." }

/-- Resolución 16/2014, article 2: under foreign investment the general legislation governs
overtime. -/
def extra2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/articulo-2"
    version := "2014-06-28", language := "es"
    quote := "trabajo extraordinario, pago de los días de conmemoración nacional, oficial, \
      feriados y de receso adicional retribuido, la seguridad y salud en el trabajo y las \
      acciones de control, se rigen por la legislación de aplicación general vigente en la \
      materia" }

/-- Resolución 16/2014, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-resolucion-16/articulo-3"
    version := "2014-06-28", language := "es"
    quote := "así como a los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 14/2018, article 2: under foreign investment the general legislation governs
overtime. -/
def extra2018 : Cite :=
  { source := "CU", provision := "goc-2018-503-ex38/articulo-2"
    version := "2018-09-01", language := "es"
    quote := "trabajo extraordinario, pago de los días de conmemoración nacional, oficial, \
      feriados y de receso adicional retribuido, la seguridad y salud en el trabajo y las \
      acciones de control, se rigen por la legislación de aplicación general vigente en la \
      materia" }

/-- Resolución 14/2018, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2018 : Cite :=
  { source := "CU", provision := "goc-2018-503-ex38/articulo-3"
    version := "2018-09-01", language := "es"
    quote := "así como los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 33/2020, article 2: under foreign investment the general legislation governs
overtime. -/
def extra2021 : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/articulo-2"
    version := "2021-01-01", language := "es"
    quote := "trabajo extraordinario, pago de los días de conmemoración nacional, oficial, \
      feriados y de receso adicional retribuido, la seguridad y salud en el trabajo y las \
      acciones de control, se rigen por la legislación de aplicación general vigente en la \
      materia" }

/-- Resolución 33/2020, article 3 c): it counts the holders of those posts among the persons hired.
-/
def hired2021 : Cite :=
  { source := "CU", provision := "goc-2020-798-ex69/articulo-3"
    version := "2021-01-01", language := "es"
    quote := "así como los extranjeros no residentes permanentes en el país que se contratan \
      para cubrir determinados cargos de dirección superior o de carácter técnico de alta \
      especialización" }

/-- Resolución 56/2026, article 1.2: under foreign investment the general legislation governs
overtime. -/
def extra2026 : Cite :=
  { source := "CU", provision := "goc-2026-489-o73/articulo-1"
    version := "2026-09-03", language := "es"
    quote := "trabajo extraordinario, pago de los días de conmemoración nacional, oficial, \
      feriados y de receso adicional retribuido, la seguridad y salud en el trabajo, la \
      disciplina de trabajo, solución de conflictos de trabajo, convenios colectivos de trabajo, \
      reglamento disciplinario interno, seguridad social y las acciones de control se rigen por \
      la legislación general vigente en la materia" }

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

/-- Decreto-Ley 81/2023, article 4: the general legislation governs their work and rest, and their
overtime, where it is not opposed. -/
def prisoners2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-4"
    version := "2024-03-17", language := "es"
    quote := "Las cuestiones relativas al trabajo de los jóvenes de entre dieciséis y dieciocho \
      años, el régimen de trabajo y descanso, trabajo extraordinario, tratamiento laboral y \
      salarial en los días de conmemoración nacional, oficial, feriados, de receso adicional \
      retribuido, disciplina, seguridad y salud en el trabajo, seguridad social y maternidad de \
      la persona privada de libertad se rigen por la legislación de aplicación general, en lo \
      que no se opongan a las adecuaciones previstas en este Decreto-Ley." }

/-- Decreto-Ley 81/2023, article 27: prisoners have the working time approved in the entity where
they work. -/
def entity2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-27"
    version := "2024-03-17", language := "es"
    quote := "La jornada de trabajo de las personas privadas de libertad y el horario de trabajo \
      se ajusta a los regímenes de trabajo aprobados en las entidades donde laboran." }

/-- Decreto-Ley 81/2023, article 18.1: the limits for prisoners of sixteen. -/
def youths2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/articulo-18"
    version := "2024-03-17", language := "es"
    quote := "La jornada de trabajo de los jóvenes privados de libertad de dieciséis años no \
      puede exceder de siete horas diarias ni de cuarenta semanales, no pueden laborar en días \
      de descanso y cobran la remuneración de la jornada completa." }

/-- Decreto-Ley 81/2023, only special provision: the ministry of the armed forces adapts it. -/
def forces2024 : Cite :=
  { source := "CU", provision := "goc-2024-19-o6/disposicion-especial-unica"
    version := "2024-03-17", language := "es"
    quote := "El Ministerio de las Fuerzas Armadas Revolucionarias a partir de sus \
      particularidades, adecua lo dispuesto en este Decreto-Ley y aprueba las disposiciones \
      normativas aplicables a los militares y a las personas civiles privadas de libertad que \
      trabajan dentro o fuera de los establecimientos penitenciarios." }

/-- Ley 189, article 446.1: the code governs the working time and the overtime of prisoners. -/
def prisoners26 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-446"
    version := "2026-09-25", language := "es"
    quote := "Las personas privadas de libertad que cumplen sanciones penales o se encuentran \
      bajo medida cautelar de prisión provisional dentro de los establecimientos penitenciarios, \
      y se incorporan al trabajo dentro o fuera de estos establecimientos, se rigen por lo \
      previsto en este Código en las cuestiones relativas a los adolescentes con edades entre \
      los dieciséis y hasta cumplir los dieciocho años autorizados a incorporarse al trabajo, el \
      régimen de trabajo y descanso, el trabajo extraordinario" }

/-- Where the law was searched for the most a worker may work, overtime included. -/
abbrev searches : List String :=
  ["text mirror, CU at 94b5f004, all 159 norms it holds, every provision and wording: máximo or \
    límite with horas or jornada, horas extra, horas extraordinarias, trabajo extraordinario, \
    doble turno, horas diarias, horas semanales, horas al año, cuarenta y cuatro, régimen de \
    trabajo, horario de trabajo",
   "text mirror, CU at 94b5f004, go-2014-ex29-ley-116, articles 84 to 93 and 118 to 122, \
    go-2014-ex29-decreto-326, articles 105, 106, 122 to 125, 147 and 226, goc-2024-19-o6, and \
    goc-2026-540-o78, articles 216 to 230 and 446 to 451, read in full"]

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

/-- From 17 March 2024 to 24 September 2026: whether the limits for prisoners of sixteen hold
overtime too. -/
def youthPrisonMost : Blocker :=
  .human youths2024 "no puede exceder de siete horas diarias ni de cuarenta semanales"
    "Whether the limit on the working time of a prisoner of sixteen is also the most they may \
      work, overtime included, or bounds only the ordinary working time. Article 4 of the \
      Decreto-Ley 81/2023 puts overtime under the general legislation, and no provision of the \
      Ley 116 or the Decreto 326 says that the young may work it or that they may not."

/-- From 28 June 2014 to 24 September 2026: the overtime of the holders of the posts of foreign
investment. -/
def postOpen : Blocker :=
  .human posts2014 "determinar el régimen laboral a aplicar"
    "Two readings stand. By article 28.2 of the Ley 118 the bodies of the company, or the \
      parties to the contract, set the whole labour regime of these persons, the start of \
      overtime and the most they may work among it. The regulations on work under foreign \
      investment put overtime under the general legislation, and speak of the holders of these \
      posts among those hired: then overtime is the work beyond the working time set for them, \
      by article 118 of the Ley 116, and article 121 limits what can be demanded and states no \
      most, although article 9 a) of that code leaves these persons out of its workers. A person \
      has to decide whether the regulations bind the bodies of the company."

/-- From 18 to 27 June 2014: the hours of the holders of the posts of foreign investment. -/
def postGap : Blocker :=
  .gap "Resolución 23 of 24 October 2003 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 16/2014, on work under foreign investment, repeals from 28 June 2014, and which \
    is not in the text mirror. Article 31.2 of the Ley 77 of 1995 leaves the labour rules of \
    these posts to the bodies of the company or to the parties to the contract, and article 37 \
    lets the ministry complete the law: whether that resolution puts the working time or the \
    overtime of these persons under the general legislation, as Resolución 16/2014 does with \
    overtime"

/-- From 18 June 2014 to 28 September 2015: the rules on staff supplied to foreign entities. -/
def staffGap2014 : Blocker :=
  .gap "Resolución 33 of 30 May 2007 of the Ministro de Trabajo y Seguridad Social, on the labour \
    regime of the staff hired to serve in branches of foreign companies, which Resolución \
    20/2015 repeals and which is not in the text mirror. Article 8 of the Ley 116 applies the \
    code there with the adaptations of other norms: whether that resolution adapts the working \
    time, the start of overtime or the maximum"

/-- From 31 May 2021 to 24 September 2026: the rules on staff supplied to foreign entities. -/
def staffGap2021 : Blocker :=
  .gap "Resolución 61 of 31 May 2021 of the Ministro de Trabajo y Seguridad Social, which \
    Resolución 62/2026 repeals by name, and whose text was not found. Article 8 of the Ley 116 \
    applies the code to these workers with the adaptations of other norms. Resolución 20/2015 \
    before it put their working time under the legislation in force, and Resolución 62/2026 \
    after it puts overtime there: whether Resolución 61/2021 did so too, or set another \
    working time, start of overtime or maximum"

/-- From 18 June 2014 to 28 November 2022: the hours of prisoners who work. -/
def prisonOpen1999 : Blocker :=
  .human prison1999 "el reposo diario normal y un día de descanso semanal"
    "Two readings stand. The Penal Code of 1987 lists what a prisoner who works has: pay, a \
      daily rest and a weekly day of rest, and no limit of hours; read as the whole of it, it \
      sets none. Article 9 a) of the Ley 116 counts as a worker any Cuban or permanent resident \
      who works for pay under another, and no provision of that code leaves prisoners out: then \
      they have the hours of every worker. The Constitution states a day of eight hours for who \
      works, and no week. A person has to decide which holds."

/-- From 29 November 2022 to 16 March 2024: the hours of prisoners who work. -/
def prisonOpen2022 : Blocker :=
  .human prison2022 "en lo que resulte de aplicación"
    "Article 109 a) of the Ley 152 of 2022 gives a prisoner who works the rights of the labour \
      code so far as they are applicable, and does not say which are. If the limits of the \
      working time are among them, they are the hours of every worker. The Decreto-Ley 81/2023 \
      states a rule on the hours of prisoners only from 17 March 2024. A person has to decide \
      whether those limits were applicable before."

/-- From 17 March 2024: the rules of the ministry of the armed forces on prisoners who work. -/
def prisonForcesGap : Blocker :=
  .gap "the norms by which the Ministerio de las Fuerzas Armadas Revolucionarias adapts the \
    Decreto-Ley 81/2023 for the military and the civilians deprived of liberty who work, under \
    its only special provision, and which the text mirror does not hold: what working time, \
    start of overtime and maximum they set"

/-- From 18 June 2014 to 8 July 2020: the rules on seafarers with foreign shipowners. -/
def seaGap2014 : Blocker :=
  .gap "Resolución 114 of 7 April 2009 and Resolución 408 of 7 October 2011 of the Ministro del \
    Transporte, which Resolución 467/2019, on hiring seafarers for foreign shipowners, repeals \
    and which are not in the text mirror. Article 4 of the Ley 116 applies the code to \
    employers established in the national territory: what working time, start of overtime and \
    maximum they set"

/-- From 9 July 2020: the rules that complete Resolución 467/2019. -/
def seaGap : Blocker :=
  .gap "the rules on the working time of seafarers who serve on ships of foreign owners or \
    operators, beyond Resolución 467/2019, which has the contract state the pay of overtime \
    and gives no hours. Its first final provision orders a procedure of the director of the \
    group GEMAR on their regime of work and rest, and its articles 17, 20.2 and 21 refer to \
    the international conventions on seafarers. The text mirror holds neither: what working \
    time, start of overtime and maximum they set"

/-- Until 24 September 2026: the hours of foreigners who are not permanent residents, outside the
posts of foreign investment. -/
def residentGap : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. The Constitutions of 1976 and \
    of 2019 state a working day of eight hours for who works, and no week, no start of \
    overtime and no maximum. Articles 4 and 9 a) of the Ley 116 limit the code to Cubans and \
    permanent residents, and no other norm read states the hours of these persons. The law on \
    foreigners of those days, the Ley 1313 of 1976, and any regulation of it are not in the \
    text mirror: what working time, start of overtime and maximum they set"

/-- From 25 September 2026: the hours of foreigners whom the code does not list. -/
def unlistedGap : Blocker :=
  .gap "the written law on the working time of a foreigner or stateless person whose migratory \
    classification is none of the five that article 3.2 of the Ley 189 lists. Article 3 \
    applies the code to Cubans and to foreigners under those five, and names no others. \
    Article 67 of the Constitution states a working day of eight hours for the person who \
    works, and no week, no start of overtime and no maximum, and no other norm read states the \
    hours of the others. Two norms are not in the text mirror: until 31 October 2026 the law \
    on foreigners, the Ley 1313 of 1976, with any regulation of it; and from 1 November 2026 \
    the regulation that the first final provision of the Ley de Extranjería of 2026 orders: \
    what working time, start of overtime and maximum they set"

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

/-- Until 24 September 2026: a worker of fifteen or sixteen, on the days when a resolution that the
mirror does not hold governs the staff supplied to foreign entities. -/
def minor14 : Exception Local Answer :=
  { name := "fifteen-or-sixteen"
    summary := "A worker of fifteen or sixteen."
    basis := [youths, extra, approval, agreement, clauses, fixed, parties]
    applies := fun _ l =>
      !(l.age < 15) && l.age < 17 && l.arrangement != .armed && l.arrangement != .seafarer &&
        l.arrangement != .prisoner && l.arrangement != .armedForcesPrisoner &&
        l.arrangement != .notPermanentResident && l.arrangement != .unlistedForeigner &&
        l.arrangement != .foreignInvestmentPost && l.arrangement != .foreignEntityStaff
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

/-- The same, from 29 September 2015 to 30 May 2021, when the legislation in force governs the hours
of the staff supplied to foreign entities. -/
def minor15 : Exception Local Answer :=
  { name := "fifteen-or-sixteen"
    summary := "A worker of fifteen or sixteen."
    basis := [youths, extra, approval, agreement, clauses, fixed, parties]
    applies := fun _ l =>
      !(l.age < 15) && l.age < 17 && l.arrangement != .armed && l.arrangement != .seafarer &&
        l.arrangement != .prisoner && l.arrangement != .armedForcesPrisoner &&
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

/-- From 18 June 2014 to 9 April 2019: foreigners who are not permanent residents. -/
def resident14 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with \
      or without a work permit, who holds no post of foreign investment under article 31.2 of \
      the Ley 77 or article 28.2 of the Ley 118."
    basis := [constitution76, scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.arrangement == .notPermanentResident || l.arrangement == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentGap] }

/-- From 10 April 2019 to 24 September 2026: the same persons, under the Constitution of 2019. -/
def resident19 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with \
      or without a work permit, who holds no post of foreign investment under article 31.2 of \
      the Ley 77 or article 28.2 of the Ley 118."
    basis := [constitution, scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.arrangement == .notPermanentResident || l.arrangement == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentGap] }

/-- From 18 to 27 June 2014: the posts of article 31.2 of the Ley 77. -/
def post1995 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts1995]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [postGap] }

/-- From 28 June 2014 to 31 August 2018: the posts of article 28.2 of the Ley 118, with Resolución
16/2014. -/
def post2014 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, extra2014, hired2014]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "órganos de dirección y administración de las empresas \
              mixtas o de las empresas de capital totalmente extranjero o las partes en los \
              contratos de asociación económica internacional")) [posts2014]
          overtime := .undetermined [postOpen]
          maximum := .undetermined [postOpen] }
        [posts2014, extra2014, hired2014] }

/-- From 1 September 2018 to 31 December 2020: the posts of article 28.2 of the Ley 118, with
Resolución 14/2018. -/
def post2018 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, extra2018, hired2018]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "órganos de dirección y administración de las empresas \
              mixtas o de las empresas de capital totalmente extranjero o las partes en los \
              contratos de asociación económica internacional")) [posts2014]
          overtime := .undetermined [postOpen]
          maximum := .undetermined [postOpen] }
        [posts2014, extra2018, hired2018] }

/-- From 1 January 2021 to 2 September 2026: the posts of article 28.2 of the Ley 118, with
Resolución 33/2020. -/
def post2021 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, extra2021, hired2021]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "órganos de dirección y administración de las empresas \
              mixtas o de las empresas de capital totalmente extranjero o las partes en los \
              contratos de asociación económica internacional")) [posts2014]
          overtime := .undetermined [postOpen]
          maximum := .undetermined [postOpen] }
        [posts2014, extra2021, hired2021] }

/-- From 3 to 24 September 2026: the posts of article 28.2 of the Ley 118, with Resolución 56/2026.
-/
def post2026 : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly \
      foreign company, or the parties to an international economic association contract, decided \
      to give to such a person."
    basis := [posts2014, extra2026, hired2026]
    applies := fun _ l => l.arrangement == .foreignInvestmentPost
    outcome := fun _ _ =>
      .determined
        { normal :=
            .delegated (.body (.other "órganos de dirección y administración de las empresas \
              mixtas o de las empresas de capital totalmente extranjero o las partes en los \
              contratos de asociación económica internacional")) [posts2014]
          overtime := .undetermined [postOpen]
          maximum := .undetermined [postOpen] }
        [posts2014, extra2026, hired2026] }

/-- From 18 June 2014 to 28 September 2015: staff supplied to foreign entities. -/
def staff2014 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2014] }

/-- From 31 May 2021 to 24 September 2026: staff supplied to foreign entities. -/
def staff2021 : Exception Local Answer :=
  { name := "foreign-entity-staff"
    summary := "A Cuban or a permanent resident whom a Cuban employing entity hires to serve in \
      a foreign company, representation, branch or institution established in Cuba, outside \
      foreign investment."
    basis := [branches2014]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .foreignEntityStaff
    outcome := fun _ _ => .undetermined [staffGap2021] }

/-- From 18 June 2014 to 8 July 2020: seafarers on the ships of foreign shipowners. -/
def sea2014 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign shipowner."
    basis := [scope2014]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .seafarer
    outcome := fun _ _ => .undetermined [seaGap2014] }

/-- From 9 July 2020 to 24 September 2026: seafarers on the ships of foreign shipowners. -/
def sea2020 : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign shipowner."
    basis := [sailor2020, procedure2020]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- From 18 June 2014 to 28 November 2022: prisoners who work. -/
def prisoner1999 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works."
    basis := [paid1999, prison1999, worker2014]
    applies := fun _ l =>
      !(l.age < 15) && (l.arrangement == .prisoner || l.arrangement == .armedForcesPrisoner)
    outcome := fun _ _ => .undetermined [prisonOpen1999] }

/-- From 29 November 2022 to 16 March 2024: prisoners who work. -/
def prisoner2022 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works."
    basis := [prison2022, hours, week]
    applies := fun _ l =>
      !(l.age < 15) && (l.arrangement == .prisoner || l.arrangement == .armedForcesPrisoner)
    outcome := fun _ _ => .undetermined [prisonOpen2022] }

/-- From 17 March 2024 to 24 September 2026: prisoners who work, under the Decreto-Ley 81/2023. -/
def prisoner2024 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works, of seventeen or more."
    basis := [entity2024, prisoners2024, hours, week, extra, approval, agreement, demand]
    applies := fun _ l => !(l.age < 17) && l.arrangement == .prisoner
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [entity2024, prisoners2024, hours, week]
          overtime :=
            .delegated (.body (.other "Convenio Colectivo de Trabajo"))
              [prisoners2024, extra, approval, agreement]
          maximum := .noRule searches [prisoners2024, demand] }
        [entity2024, prisoners2024, hours, week, extra, approval, agreement, demand] }

/-- From 17 March 2024 to 24 September 2026: young prisoners who work. -/
def prisonerYoung : Exception Local Answer :=
  { name := "young-prisoner"
    summary := "A person deprived of liberty who works, of fifteen or sixteen."
    basis := [youths2024, prisoners2024, youths, extra, approval, agreement]
    applies := fun _ l =>
      !(l.age < 15) && l.age < 17 && l.arrangement == .prisoner
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 7, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [youths2024, prisoners2024, youths]
          overtime :=
            .delegated (.body (.other "Convenio Colectivo de Trabajo"))
              [prisoners2024, extra, approval, agreement]
          maximum := .undetermined [youthPrisonMost] }
        [youths2024, prisoners2024, youths, extra, approval, agreement] }

/-- From 17 March 2024: prisoners whom the ministry of the armed forces rules. -/
def prisonerForces : Exception Local Answer :=
  { name := "armed-forces-prisoner"
    summary := "A person deprived of liberty who works, military or civilian, to whom the norms \
      that the ministry of the armed forces approves for them apply."
    basis := [forces2024]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .armedForcesPrisoner
    outcome := fun _ _ => .undetermined [prisonForcesGap] }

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
    basis := [sea26, procedure2020]
    applies := fun _ l => !(l.age < 15) && l.arrangement == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- From 25 September 2026: prisoners who work. -/
def prisoner26 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works, of eighteen or more."
    basis := [prisoners26, entity2024, hours26, week26, extra26, approval26, clauses26, regime483,
      demand26, yearly26]
    applies := fun _ l => !(l.age < 18) && l.arrangement == .prisoner
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [prisoners26, entity2024, hours26, week26]
          overtime :=
            .delegated (.body (.other "convenio colectivo de trabajo"))
              [prisoners26, extra26, approval26, clauses26, regime483]
          maximum := .noRule searches [prisoners26, demand26, yearly26] }
        [prisoners26, entity2024, hours26, week26, extra26, approval26, clauses26,
          regime483, demand26, yearly26] }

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
        l.arrangement != .workingAbroad && l.arrangement != .armedForcesPrisoner &&
        l.arrangement != .unlistedForeigner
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

/-- The hours of the Ley 116, the general branch until 9 April 2019, under the Constitution of 1976.
-/
def common14 : Branch Local Answer :=
  { name := "code-hours"
    summary := "A full-time worker under the labour code whom no exception covers."
    basis := [constitution76, hours, week, extra, approval, agreement, demand]
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 44, unit := .hour }, per := .week }]
              [constitution76, hours, week]
          overtime :=
            .delegated (.body (.other "Convenio Colectivo de Trabajo"))
              [extra, approval, agreement]
          maximum := .noRule searches [demand] }
        [constitution76, hours, week, extra, approval, agreement, demand] }

/-- The same from 10 April 2019 to 24 September 2026, under the Constitution of 2019. -/
def common19 : Branch Local Answer :=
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

/-- From 18 June 2014 to 27 June 2014: the Ley 116, with the Ley 77 on foreign investment. -/
def fromCode : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general := common14
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident14, post1995, staff2014, sea2014, prisoner1999] }

/-- From 28 June 2014 to 28 September 2015: with the Ley 118 and Resolución 16/2014. -/
def fromLey118 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2015, month := 9, day := 28 } }
    general := common14
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident14, post2014, staff2014, sea2014, prisoner1999] }

/-- From 29 September 2015 to 31 August 2018: with Resolución 20/2015, on the staff of foreign
entities. -/
def fromStaff : Rule Local Answer :=
  { inForce :=
      { start := { year := 2015, month := 9, day := 29 }
        stop := some { year := 2018, month := 8, day := 31 } }
    general := common14
    exceptions := [child, armed14, minor15, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident14, post2014, sea2014, prisoner1999] }

/-- From 1 September 2018 to 9 April 2019: with Resolución 14/2018, on foreign investment. -/
def fromPosts : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 9, day := 1 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general := common14
    exceptions := [child, armed14, minor15, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident14, post2018, sea2014, prisoner1999] }

/-- From 10 April 2019 to 8 July 2020: with the Constitution of 2019. -/
def fromConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 7, day := 8 } }
    general := common19
    exceptions := [child, armed14, minor15, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2018, sea2014, prisoner1999] }

/-- From 9 July 2020 to 31 December 2020: with Resolución 467/2019, on seafarers. -/
def fromSea : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 7, day := 9 }
        stop := some { year := 2020, month := 12, day := 31 } }
    general := common19
    exceptions := [child, armed14, minor15, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2018, sea2020, prisoner1999] }

/-- From 1 January 2021 to 30 May 2021: with Resolución 33/2020, on foreign investment. -/
def fromPay : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 1, day := 1 }
        stop := some { year := 2021, month := 5, day := 30 } }
    general := common19
    exceptions := [child, armed14, minor15, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2021, sea2020, prisoner1999] }

/-- From 31 May 2021 to 28 November 2022: with Resolución 61/2021, whose text was not found. -/
def fromUnread : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 5, day := 31 }
        stop := some { year := 2022, month := 11, day := 28 } }
    general := common19
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2021, staff2021, sea2020, prisoner1999] }

/-- From 29 November 2022 to 16 March 2024: with the Ley 152 of 2022, on the execution of sentences.
-/
def fromPrison : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 11, day := 29 }
        stop := some { year := 2024, month := 3, day := 16 } }
    general := common19
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2021, staff2021, sea2020, prisoner2022] }

/-- From 17 March 2024 to 2 September 2026: with the Decreto-Ley 81/2023, on the work of prisoners.
-/
def fromInmates : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 3, day := 17 }
        stop := some { year := 2026, month := 9, day := 2 } }
    general := common19
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2021, staff2021, sea2020, prisoner2024, prisonerYoung,
        prisonerForces] }

/-- From 3 September 2026 to 24 September 2026: with Resolución 56/2026, on foreign investment. -/
def fromInvestment : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 3 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general := common19
    exceptions := [child, armed14, minor14, regime14, exposure14, part14, ruled14, invalid14,
        driver14, person14, resident19, post2026, staff2021, sea2020, prisoner2024, prisonerYoung,
        prisonerForces] }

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
      exposure26, skilled, part26, cut26, ruled26, lessened26, driver26, prisoner26, prisonerForces,
      unlisted2026] }

/-- Cuba's working hours cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2014, month := 6, day := 18 } }
    Local := Local
    fromStandard := fun f _ => { age := f.age, arrangement := .ordinary }
    versions :=
      [fromCode, fromLey118, fromStaff, fromPosts, fromConstitution, fromSea, fromPay, fromUnread,
        fromPrison, fromInmates, fromInvestment, since2026] }

end OWL.World.CU.Cells.LaborWorkingHours
