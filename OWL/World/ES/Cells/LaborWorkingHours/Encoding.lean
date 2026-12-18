import OWL.World.ES.Cells.LaborWorkingHours.Local

/-!
# Spain's working hours: the encoding

Article 34 of the Workers' Statute leaves the working time to collective agreements and contracts,
within at most forty ordinary hours a week on a yearly average and, unless an agreement sets
another daily distribution, nine ordinary hours a day. Article 35.1 makes overtime the hours worked
beyond the maximum ordinary working time, in the words of article 34.1, and no provision states
the most a worker may work, overtime included. Workers under eighteen work at most eight hours a
day and no overtime (articles 34.3 and 6.3), and night workers at most eight hours a day on an
average over fifteen days, and no overtime (article 36.1).

The Statute gives other classes answers of their own: part-time workers and those on training
contracts may work no overtime save the hours of article 35.3 (articles 12.4 c) and 11), the
training contracts hold the working time to a share of the maximum, and while a company applies
a measure of article 47 no overtime may be worked. The Government may extend or limit the working
time of sectors, work and categories (articles 34.7 and 36.1). The special employment
relationships of article 2, the civil servants whom article 1.3 a) leaves out of the Statute, and
the officials of the Administración de Justicia under the Ley Orgánica 6/1985 have rules of their
own. The versions start where a wording that changes a class starts: article 2 in 2017 and 2022,
article 34.7 in 2019, articles 47 and 47 bis on 31 December 2021, and article 11 on 30 March
2022.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- Workers' Statute, article 34.1: at most forty ordinary hours a week, on a yearly average. -/
def ordinary : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2015-11-13"
    language := "es"
    quote := "La duración máxima de la jornada ordinaria de trabajo será de cuarenta horas \
      semanales de trabajo efectivo de promedio en cómputo anual." }

/-- Workers' Statute, article 34.3: at most nine ordinary hours a day, unless agreed otherwise. -/
def daily : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2015-11-13"
    language := "es"
    quote := "El número de horas ordinarias de trabajo efectivo no podrá ser superior a nueve \
      diarias, salvo que por convenio colectivo o, en su defecto, acuerdo entre la empresa y los \
      representantes de los trabajadores, se establezca otra distribución del tiempo de trabajo \
      diario, respetando en todo caso el descanso entre jornadas." }

/-- Workers' Statute, article 35.1: overtime is work beyond the maximum ordinary working time. -/
def extra : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-35", version := "2015-11-13"
    language := "es"
    quote := "Tendrán la consideración de horas extraordinarias aquellas horas de trabajo que se \
      realicen sobre la duración máxima de la jornada ordinaria de trabajo, fijada de acuerdo con \
      el artículo anterior." }

/-- Workers' Statute, article 34.3: workers under eighteen work at most eight hours a day. -/
def minors : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2015-11-13"
    language := "es"
    quote := "Los trabajadores menores de dieciocho años no podrán realizar más de ocho horas \
      diarias de trabajo efectivo, incluyendo, en su caso, el tiempo dedicado a la formación y, si \
      trabajasen para varios empleadores, las horas realizadas con cada uno de ellos." }

/-- Workers' Statute, article 6.3: no overtime for workers under eighteen. -/
def minorsExtra : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-6", version := "2015-11-13"
    language := "es"
    quote := "Se prohíbe realizar horas extraordinarias a los menores de dieciocho años." }

/-- Workers' Statute, article 6.2: no night work for workers under eighteen. -/
def minorsNight : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-6", version := "2015-11-13"
    language := "es"
    quote := "Los trabajadores menores de dieciocho años no podrán realizar trabajos nocturnos" }

/-- Workers' Statute, article 36.1: night workers, eight hours a day on average and no overtime. -/
def night : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-36", version := "2015-11-13"
    language := "es"
    quote := "La jornada de trabajo de los trabajadores nocturnos no podrá exceder de ocho horas \
      diarias de promedio, en un periodo de referencia de quince días. Dichos trabajadores no \
      podrán realizar horas extraordinarias." }

/-- Workers' Statute, article 36.1: who is a night worker. -/
def nightDefined : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-36", version := "2015-11-13"
    language := "es"
    quote := "se considerará trabajador nocturno a aquel que realice normalmente en periodo \
      nocturno una parte no inferior a tres horas de su jornada diaria de trabajo, así como a \
      aquel que se prevea que puede realizar en tal periodo una parte no inferior a un tercio de \
      su jornada de trabajo anual." }

/-- Workers' Statute, article 36.1: night work is from ten at night to six in the morning. -/
def nightTime : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-36", version := "2015-11-13"
    language := "es"
    quote := "se considera trabajo nocturno el realizado entre las diez de la noche y las seis de \
      la mañana." }

/-- Workers' Statute, article 34.1 as worded from 13 March 2019: at most forty ordinary hours a
week, on a yearly average. -/
def ordinary19 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2019-03-13"
    language := "es"
    quote := "La duración máxima de la jornada ordinaria de trabajo será de cuarenta horas \
      semanales de trabajo efectivo de promedio en cómputo anual." }

/-- Workers' Statute, article 34.3 as worded from 13 March 2019: at most nine ordinary hours a day,
unless agreed otherwise. -/
def daily19 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2019-03-13"
    language := "es"
    quote := "El número de horas ordinarias de trabajo efectivo no podrá ser superior a nueve \
      diarias, salvo que por convenio colectivo o, en su defecto, acuerdo entre la empresa y los \
      representantes de los trabajadores, se establezca otra distribución del tiempo de trabajo \
      diario, respetando en todo caso el descanso entre jornadas." }

/-- Workers' Statute, article 34.3 as worded from 13 March 2019: workers under eighteen work at most
eight hours a day. -/
def minors19 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2019-03-13"
    language := "es"
    quote := "Los trabajadores menores de dieciocho años no podrán realizar más de ocho horas \
      diarias de trabajo efectivo, incluyendo, en su caso, el tiempo dedicado a la formación y, si \
      trabajasen para varios empleadores, las horas realizadas con cada uno de ellos." }

/-- Workers' Statute, article 34.7 as worded from 13 November 2015: the Government may extend or
limit the working time of sectors and work that require it. -/
def sectors1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2015-11-13"
    language := "es"
    quote := "El Gobierno, a propuesta del titular del Ministerio de Empleo y Seguridad Social y \
      previa consulta a las organizaciones sindicales y empresariales más representativas, podrá \
      establecer ampliaciones o limitaciones en la ordenación y duración de la jornada de trabajo \
      y de los descansos, para aquellos sectores y trabajos que por sus peculiaridades así lo \
      requieran." }

/-- Workers' Statute, article 34.7 as worded from 13 March 2019: the same, and for professional
categories. -/
def sectors5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-34", version := "2019-03-13"
    language := "es"
    quote := "El Gobierno, a propuesta de la persona titular del Ministerio de Trabajo, \
      Migraciones y Seguridad Social y previa consulta a las organizaciones sindicales y \
      empresariales más representativas, podrá establecer ampliaciones o limitaciones en la \
      ordenación y duración de la jornada de trabajo y de los descansos, así como especialidades \
      en las obligaciones de registro de jornada, para aquellos sectores, trabajos y categorías \
      profesionales que por sus peculiaridades así lo requieran." }

/-- Workers' Statute, article 36.1: the Government may set additional limits on night work in
certain activities or for a category of workers. -/
def nightRules : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-36", version := "2015-11-13"
    language := "es"
    quote := "el Gobierno podrá establecer limitaciones y garantías adicionales a las previstas en \
      el presente artículo para la realización de trabajo nocturno en ciertas actividades o por \
      determinada categoría de trabajadores, en función de los riesgos que comporten para su salud \
      y seguridad." }

/-- Workers' Statute, article 35.3: hours worked against disasters count neither towards the maximum
ordinary working time nor towards the most overtime. -/
def disasters : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-35", version := "2015-11-13"
    language := "es"
    quote := "No se tendrá en cuenta, a efectos de la duración máxima de la jornada ordinaria \
      laboral, ni para el cómputo del número máximo de las horas extraordinarias autorizadas, el \
      exceso de las trabajadas para prevenir o reparar siniestros y otros daños extraordinarios y \
      urgentes, sin perjuicio de su compensación como horas extraordinarias." }

/-- Workers' Statute, article 12.1 as worded from 13 November 2015: what a part-time contract is. -/
def shorter1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2015-11-13"
    language := "es"
    quote := "El contrato de trabajo se entenderá celebrado a tiempo parcial cuando se haya \
      acordado la prestación de servicios durante un número de horas al día, a la semana, al mes o \
      al año, inferior a la jornada de trabajo de un trabajador a tiempo completo comparable." }

/-- Workers' Statute, article 12.4 c) as worded from 13 November 2015: no overtime for part-time
workers, save the hours of article 35.3. -/
def partExtra1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2015-11-13"
    language := "es"
    quote := "Los trabajadores a tiempo parcial no podrán realizar horas extraordinarias, salvo en \
      los supuestos a los que se refiere el artículo 35.3." }

/-- Workers' Statute, article 12.4 c) as worded from 13 November 2015: ordinary and complementary
hours stay within the part-time limit. -/
def partSum1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2015-11-13"
    language := "es"
    quote := "En todo caso, la suma de las horas ordinarias y complementarias, incluidas las \
      previamente pactadas y las voluntarias, no podrá exceder del límite legal del trabajo a \
      tiempo parcial definido en el apartado 1." }

/-- Workers' Statute, article 12.1 as worded from 8 March 2019: what a part-time contract is. -/
def shorter5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2019-03-08"
    language := "es"
    quote := "El contrato de trabajo se entenderá celebrado a tiempo parcial cuando se haya \
      acordado la prestación de servicios durante un número de horas al día, a la semana, al mes o \
      al año, inferior a la jornada de trabajo de un trabajador a tiempo completo comparable." }

/-- Workers' Statute, article 12.4 c) as worded from 8 March 2019: no overtime for part-time
workers, save the hours of article 35.3. -/
def partExtra5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2019-03-08"
    language := "es"
    quote := "Los trabajadores a tiempo parcial no podrán realizar horas extraordinarias, salvo en \
      los supuestos a los que se refiere el artículo 35.3." }

/-- Workers' Statute, article 12.4 c) as worded from 8 March 2019: ordinary and complementary hours
stay within the part-time limit. -/
def partSum5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2019-03-08"
    language := "es"
    quote := "En todo caso, la suma de las horas ordinarias y complementarias, incluidas las \
      previamente pactadas y las voluntarias, no podrá exceder del límite legal del trabajo a \
      tiempo parcial definido en el apartado 1." }

/-- Workers' Statute, article 12.1 as worded from 31 December 2021: what a part-time contract is. -/
def shorter6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2021-12-31"
    language := "es"
    quote := "El contrato de trabajo se entenderá celebrado a tiempo parcial cuando se haya \
      acordado la prestación de servicios durante un número de horas al día, a la semana, al mes o \
      al año, inferior a la jornada de trabajo de un trabajador a tiempo completo comparable." }

/-- Workers' Statute, article 12.4 c) as worded from 31 December 2021: no overtime for part-time
workers, save the hours of article 35.3. -/
def partExtra6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2021-12-31"
    language := "es"
    quote := "Los trabajadores a tiempo parcial no podrán realizar horas extraordinarias, salvo en \
      los supuestos a los que se refiere el artículo 35.3." }

/-- Workers' Statute, article 12.4 c) as worded from 31 December 2021: ordinary and complementary
hours stay within the part-time limit. -/
def partSum6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-12", version := "2021-12-31"
    language := "es"
    quote := "En todo caso, la suma de las horas ordinarias y complementarias, incluidas las \
      previamente pactadas y las voluntarias, no podrá exceder del límite legal del trabajo a \
      tiempo parcial definido en el apartado 1." }

/-- Workers' Statute, article 11.2 as worded from 13 November 2015: the contract for training and
apprenticeship. -/
def apprenticeship1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2015-11-13"
    language := "es"
    quote := "El contrato para la formación y el aprendizaje tendrá por objeto la cualificación \
      profesional de los trabajadores en un régimen de alternancia de actividad laboral retribuida \
      en una empresa con actividad formativa recibida en el marco del sistema de formación \
      profesional para el empleo o del sistema educativo." }

/-- Workers' Statute, article 11.2 f) as worded from 13 November 2015: at most seventy-five per cent
of the maximum in the first year and eighty-five per cent in the second and third. -/
def share1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2015-11-13"
    language := "es"
    quote := "El tiempo de trabajo efectivo, que habrá de ser compatible con el tiempo dedicado a \
      las actividades formativas, no podrá ser superior al setenta y cinco por ciento, durante el \
      primer año, o al ochenta y cinco por ciento, durante el segundo y tercer año, de la jornada \
      máxima prevista en el convenio colectivo o, en su defecto, a la jornada máxima legal." }

/-- Workers' Statute, article 11.2 f) as worded from 13 November 2015: no overtime, save the hours
of article 35.3, and no night work. -/
def trainBar1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2015-11-13"
    language := "es"
    quote := "Los trabajadores no podrán realizar horas extraordinarias, salvo en el supuesto \
      previsto en el artículo 35.3. Tampoco podrán realizar trabajos nocturnos ni trabajo a \
      turnos." }

/-- Workers' Statute, article 11.2 as worded from 8 March 2019: the contract for training and
apprenticeship. -/
def apprenticeship5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2019-03-08"
    language := "es"
    quote := "El contrato para la formación y el aprendizaje tendrá por objeto la cualificación \
      profesional de los trabajadores en un régimen de alternancia de actividad laboral retribuida \
      en una empresa con actividad formativa recibida en el marco del sistema de formación \
      profesional para el empleo o del sistema educativo." }

/-- Workers' Statute, article 11.2 f) as worded from 8 March 2019: at most seventy-five per cent of
the maximum in the first year and eighty-five per cent in the second and third. -/
def share5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2019-03-08"
    language := "es"
    quote := "El tiempo de trabajo efectivo, que habrá de ser compatible con el tiempo dedicado a \
      las actividades formativas, no podrá ser superior al setenta y cinco por ciento, durante el \
      primer año, o al ochenta y cinco por ciento, durante el segundo y tercer año, de la jornada \
      máxima prevista en el convenio colectivo o, en su defecto, a la jornada máxima legal." }

/-- Workers' Statute, article 11.2 f) as worded from 8 March 2019: no overtime, save the hours of
article 35.3, and no night work. -/
def trainBar5 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2019-03-08"
    language := "es"
    quote := "Los trabajadores no podrán realizar horas extraordinarias, salvo en el supuesto \
      previsto en el artículo 35.3. Tampoco podrán realizar trabajos nocturnos ni trabajo a \
      turnos." }

/-- Workers' Statute, article 11.2 as worded from 1 January 2021: the contract for training and
apprenticeship. -/
def apprenticeship6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2021-01-01"
    language := "es"
    quote := "El contrato para la formación y el aprendizaje tendrá por objeto la cualificación \
      profesional de los trabajadores en un régimen de alternancia de actividad laboral retribuida \
      en una empresa con actividad formativa recibida en el marco del sistema de formación \
      profesional para el empleo o del sistema educativo." }

/-- Workers' Statute, article 11.2 f) as worded from 1 January 2021: at most seventy-five per cent
of the maximum in the first year and eighty-five per cent in the second and third. -/
def share6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2021-01-01"
    language := "es"
    quote := "El tiempo de trabajo efectivo, que habrá de ser compatible con el tiempo dedicado a \
      las actividades formativas, no podrá ser superior al setenta y cinco por ciento, durante el \
      primer año, o al ochenta y cinco por ciento, durante el segundo y tercer año, de la jornada \
      máxima prevista en el convenio colectivo o, en su defecto, a la jornada máxima legal." }

/-- Workers' Statute, article 11.2 f) as worded from 1 January 2021: no overtime, save the hours of
article 35.3, and no night work. -/
def trainBar6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2021-01-01"
    language := "es"
    quote := "Los trabajadores no podrán realizar horas extraordinarias, salvo en el supuesto \
      previsto en el artículo 35.3. Tampoco podrán realizar trabajos nocturnos ni trabajo a \
      turnos." }

/-- Workers' Statute, article 11.2 as worded from 30 March 2022: the contract for training in
alternation. -/
def alternation7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "El contrato de formación en alternancia, que tendrá por objeto compatibilizar la \
      actividad laboral retribuida con los correspondientes procesos formativos en el ámbito de la \
      formación profesional, los estudios universitarios o del Catálogo de especialidades \
      formativas del Sistema Nacional de Empleo, se realizará de acuerdo con las siguientes \
      reglas:" }

/-- Workers' Statute, article 11.2 i) as worded from 30 March 2022: at most sixty-five per cent of
the maximum in the first year and eighty-five in the second. -/
def alternationShare7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "El tiempo de trabajo efectivo, que habrá de ser compatible con el tiempo dedicado a \
      las actividades formativas en el centro de formación, no podrá ser superior al 65 por \
      ciento, durante el primer año, o al 85 por ciento, durante el segundo, de la jornada máxima \
      prevista en el convenio colectivo de aplicación en la empresa, o, en su defecto, de la \
      jornada máxima legal." }

/-- Workers' Statute, article 11.2 k) as worded from 30 March 2022: no complementary hours and no
overtime, save the hours of article 35.3, and no night work. -/
def alternationBar7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "Las personas contratadas con contrato de formación en alternancia no podrán realizar \
      horas complementarias ni horas extraordinarias, salvo en el supuesto previsto en el artículo \
      35.3. Tampoco podrán realizar trabajos nocturnos ni trabajo a turnos." }

/-- Workers' Statute, article 11.2 k) as worded from 30 March 2022: night work and shifts by way of
exception. -/
def alternationNight7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "Excepcionalmente, podrán realizarse actividades laborales en los citados periodos \
      cuando las actividades formativas para la adquisición de los aprendizajes previstos en el \
      plan formativo no puedan desarrollarse en otros periodos, debido a la naturaleza de la \
      actividad." }

/-- Workers' Statute, article 11.3 as worded from 30 March 2022: the contract for professional
practice. -/
def practiceRules7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "El contrato formativo para la obtención de la práctica profesional adecuada al nivel \
      de estudios se regirá por las siguientes reglas:" }

/-- Workers' Statute, article 11.3 h) as worded from 30 March 2022: no overtime, save the hours of
article 35.3. -/
def practiceBar7 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-11", version := "2022-03-30"
    language := "es"
    quote := "Las personas contratadas con contrato de formación para la obtención de práctica \
      profesional no podrán realizar horas extraordinarias, salvo en el supuesto previsto en el \
      artículo 35.3." }

/-- Workers' Statute, article 47.2 as worded from 13 November 2015: the reduction of working time.
-/
def layoffRule1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-47", version := "2015-11-13"
    language := "es"
    quote := "La jornada de trabajo podrá reducirse por causas económicas, técnicas, organizativas \
      o de producción con arreglo al procedimiento previsto en el apartado anterior." }

/-- Workers' Statute, article 47.2 as worded from 13 November 2015: no overtime while working time
is reduced, save force majeure. -/
def layoffBan1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-47", version := "2015-11-13"
    language := "es"
    quote := "Durante el periodo de reducción de jornada no podrán realizarse horas \
      extraordinarias salvo fuerza mayor." }

/-- Workers' Statute, article 47.1 as worded from 31 December 2021: the company may reduce working
time or suspend contracts for a time. -/
def layoffRule6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-47", version := "2021-12-31"
    language := "es"
    quote := "La empresa podrá reducir temporalmente la jornada de trabajo de las personas \
      trabajadoras o suspender temporalmente los contratos de trabajo, por causas económicas, \
      técnicas, organizativas o de producción de carácter temporal, con arreglo a lo previsto en \
      este artículo y al procedimiento que se determine reglamentariamente." }

/-- Workers' Statute, article 47.7 d) as worded from 31 December 2021: no overtime while the
procedure applies. -/
def layoffBan6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-47", version := "2021-12-31"
    language := "es"
    quote := "Dentro del periodo de aplicación del expediente no podrán realizarse horas \
      extraordinarias, establecerse nuevas externalizaciones de actividad ni concertarse nuevas \
      contrataciones laborales." }

/-- Workers' Statute, article 47 bis.5 a) as worded from 31 December 2021: the rules of article 47.7
apply to the RED Mechanism. -/
def red6 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-47-bis", version := "2021-12-31"
    language := "es", quote := "Las previsiones recogidas en el artículo 47.4 y 7." }

/-- Workers' Statute, tenth transitional provision: procedures being processed on 12 February 2012
stay under the rules of their start. -/
def pending : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decima"
    version := "2015-11-13", language := "es"
    quote := "Los expedientes de regulación de empleo para la extinción o suspensión de los \
      contratos de trabajo o para la reducción de jornada que estuvieran en tramitación a 12 de \
      febrero de 2012 se regirán por la normativa vigente en el momento de su inicio." }

/-- Workers' Statute, tenth transitional provision: procedures resolved and being applied on 12
February 2012 stay under the rules of their resolution. -/
def resolved : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decima"
    version := "2015-11-13", language := "es"
    quote := "Los expedientes de regulación de empleo para la extinción o la suspensión de los \
      contratos de trabajo o para la reducción de jornada resueltos por la autoridad laboral y con \
      vigencia en su aplicación a 12 de febrero de 2012 se regirán por la normativa en vigor \
      cuando se dictó la resolución del expediente." }

/-- Workers' Statute, article 1.3: what the Statute leaves out. -/
def excluded : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-1", version := "2015-11-13"
    language := "es", quote := "Se excluyen del ámbito regulado por esta ley:" }

/-- Workers' Statute, article 1.3 a): the service of civil servants and of staff under
administrative or statutory rules. -/
def servants : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-1", version := "2015-11-13"
    language := "es"
    quote := "La relación de servicio de los funcionarios públicos, que se regirá por las \
      correspondientes normas legales y reglamentarias, así como la del personal al servicio de \
      las Administraciones Públicas y demás entes, organismos y entidades del sector público, \
      cuando, al amparo de una ley, dicha relación se regule por normas administrativas o \
      estatutarias." }

/-- Ley Orgánica 6/1985, article 470.1: the corps at the service of the Administración de Justicia.
-/
def corps : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acuatrocientossetenta", version := "2015-10-01"
    language := "es"
    quote := "Este Libro tiene por objeto la determinación del estatuto jurídico, de conformidad \
      con lo previsto en el artículo 122 de la Constitución Española, de los funcionarios que \
      integran los Cuerpos de Médicos Forenses, de Facultativos del Instituto Nacional de \
      Toxicología y Ciencias Forenses, de Gestión Procesal y Administrativa, de Técnicos \
      Especialistas del Instituto Nacional de Toxicología y Ciencias Forenses, de Tramitación \
      Procesal y Administrativa, de Auxilio Judicial y de Ayudantes de Laboratorio del Instituto \
      Nacional de Toxicología y Ciencias Forenses." }

/-- Ley Orgánica 6/1985, article 500.1: a resolution of the Ministerio de Justicia sets the yearly
working time. -/
def yearly : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientos", version := "2015-10-01"
    language := "es"
    quote := "La duración de la jornada general de trabajo efectivo en cómputo anual y de aquellas \
      jornadas que hayan de ser realizadas en régimen de dedicación especial, así como sus \
      especificidades, será fijada por resolución del órgano competente del Ministerio de \
      Justicia, previo informe de las comunidades autónomas con competencias asumidas y \
      negociación con las organizaciones sindicales más representativas." }

/-- Ley Orgánica 6/1985, article 500.1: the Ministerio de Justicia sets how hours beyond the working
time are compensated and counted. -/
def excess : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientos", version := "2015-10-01"
    language := "es"
    quote := "se determinarán las compensaciones horarias y cómputos especiales cuando la atención \
      de actuaciones procesales urgentes e inaplazables suponga un exceso de horas sobre la \
      jornada a realizar." }

/-- Ley Orgánica 6/1985, article 500.2: the weekly working time is that of the State's general
administration. -/
def weekly : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientos", version := "2015-10-01"
    language := "es"
    quote := "La duración de la jornada general semanal será igual a la establecida para la \
      Administración General del Estado." }

/-- Ley Orgánica 6/1985, article 474.1: the State's civil-service rules apply where the law says
nothing. -/
def supplementary : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acuatrocientossetentaycuatro"
    version := "2004-01-15", language := "es"
    quote := "El personal funcionario de carrera de los Cuerpos al servicio de la Administración \
      de Justicia se regirá por las normas contenidas en esta ley orgánica, en las disposiciones \
      que se dicten en su desarrollo y, con carácter supletorio, en lo no regulado expresamente en \
      las mismas, por la normativa del Estado sobre Función Pública." }

/-- Workers' Statute, article 2.1 as worded from 13 November 2015: the special employment
relationships. -/
def special1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 as worded from 26 February 2017: the special employment
relationships. -/
def special2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 as worded from 24 March 2017: the special employment
relationships. -/
def special3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 as worded from 14 May 2017: the special employment relationships.
-/
def special4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 as worded from 31 March 2022: the special employment
relationships. -/
def special8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 a) as worded from 13 November 2015: senior management staff. -/
def managers1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La del personal de alta dirección no incluido en el artículo 1.3.c)." }

/-- Workers' Statute, article 2.1 a) as worded from 26 February 2017: senior management staff. -/
def managers2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La del personal de alta dirección no incluido en el artículo 1.3.c)." }

/-- Workers' Statute, article 2.1 a) as worded from 24 March 2017: senior management staff. -/
def managers3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La del personal de alta dirección no incluido en el artículo 1.3.c)." }

/-- Workers' Statute, article 2.1 a) as worded from 14 May 2017: senior management staff. -/
def managers4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La del personal de alta dirección no incluido en el artículo 1.3.c)." }

/-- Workers' Statute, article 2.1 a) as worded from 31 March 2022: senior management staff. -/
def managers8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La del personal de alta dirección no incluido en el artículo 1.3.c)." }

/-- Workers' Statute, article 2.1 b) as worded from 13 November 2015: domestic service. -/
def households1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "La del servicio del hogar familiar." }

/-- Workers' Statute, article 2.1 b) as worded from 26 February 2017: domestic service. -/
def households2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es", quote := "La del servicio del hogar familiar." }

/-- Workers' Statute, article 2.1 b) as worded from 24 March 2017: domestic service. -/
def households3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es", quote := "La del servicio del hogar familiar." }

/-- Workers' Statute, article 2.1 b) as worded from 14 May 2017: domestic service. -/
def households4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "La del servicio del hogar familiar." }

/-- Workers' Statute, article 2.1 b) as worded from 31 March 2022: domestic service. -/
def households8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es", quote := "La del servicio del hogar familiar." }

/-- Workers' Statute, article 2.1 c) as worded from 13 November 2015: prisoners. -/
def prisoners1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "La de los penados en las instituciones penitenciarias." }

/-- Workers' Statute, article 2.1 c) as worded from 26 February 2017: prisoners. -/
def prisoners2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es", quote := "La de los penados en las instituciones penitenciarias." }

/-- Workers' Statute, article 2.1 c) as worded from 24 March 2017: prisoners. -/
def prisoners3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es", quote := "La de los penados en las instituciones penitenciarias." }

/-- Workers' Statute, article 2.1 c) as worded from 14 May 2017: prisoners. -/
def prisoners4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "La de los penados en las instituciones penitenciarias." }

/-- Workers' Statute, article 2.1 c) as worded from 31 March 2022: prisoners. -/
def prisoners8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es", quote := "La de los penados en las instituciones penitenciarias." }

/-- Workers' Statute, article 2.1 d) as worded from 13 November 2015: professional athletes. -/
def athletes1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "La de los deportistas profesionales." }

/-- Workers' Statute, article 2.1 d) as worded from 26 February 2017: professional athletes. -/
def athletes2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es", quote := "La de los deportistas profesionales." }

/-- Workers' Statute, article 2.1 d) as worded from 24 March 2017: professional athletes. -/
def athletes3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es", quote := "La de los deportistas profesionales." }

/-- Workers' Statute, article 2.1 d) as worded from 14 May 2017: professional athletes. -/
def athletes4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "La de los deportistas profesionales." }

/-- Workers' Statute, article 2.1 d) as worded from 31 March 2022: professional athletes. -/
def athletes8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es", quote := "La de los deportistas profesionales." }

/-- Workers' Statute, article 2.1 e) as worded from 13 November 2015: artists in public shows. -/
def artists1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "La de los artistas en espectáculos públicos." }

/-- Workers' Statute, article 2.1 e) as worded from 26 February 2017: artists in public shows. -/
def artists2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es", quote := "La de los artistas en espectáculos públicos." }

/-- Workers' Statute, article 2.1 e) as worded from 24 March 2017: artists in public shows. -/
def artists3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es", quote := "La de los artistas en espectáculos públicos." }

/-- Workers' Statute, article 2.1 e) as worded from 14 May 2017: artists in public shows. -/
def artists4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "La de los artistas en espectáculos públicos." }

/-- Workers' Statute, article 2.1 f) as worded from 13 November 2015: those who take part in
commercial operations for others. -/
def intermediaries1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de las personas que intervengan en operaciones mercantiles por cuenta de uno o \
      más empresarios sin asumir el riesgo y ventura de aquellas." }

/-- Workers' Statute, article 2.1 f) as worded from 26 February 2017: those who take part in
commercial operations for others. -/
def intermediaries2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La de las personas que intervengan en operaciones mercantiles por cuenta de uno o \
      más empresarios sin asumir el riesgo y ventura de aquellas." }

/-- Workers' Statute, article 2.1 f) as worded from 24 March 2017: those who take part in commercial
operations for others. -/
def intermediaries3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de las personas que intervengan en operaciones mercantiles por cuenta de uno o \
      más empresarios sin asumir el riesgo y ventura de aquellas." }

/-- Workers' Statute, article 2.1 f) as worded from 14 May 2017: those who take part in commercial
operations for others. -/
def intermediaries4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La de las personas que intervengan en operaciones mercantiles por cuenta de uno o \
      más empresarios sin asumir el riesgo y ventura de aquellas." }

/-- Workers' Statute, article 2.1 f) as worded from 31 March 2022: those who take part in commercial
operations for others. -/
def intermediaries8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de las personas que intervengan en operaciones mercantiles por cuenta de uno o \
      más empresarios sin asumir el riesgo y ventura de aquellas." }

/-- Workers' Statute, article 2.1 g) as worded from 13 November 2015: workers with disabilities in
special employment centres. -/
def centres1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de los trabajadores con discapacidad que presten sus servicios en los centros \
      especiales de empleo." }

/-- Workers' Statute, article 2.1 g) as worded from 26 February 2017: workers with disabilities in
special employment centres. -/
def centres2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La de los trabajadores con discapacidad que presten sus servicios en los centros \
      especiales de empleo." }

/-- Workers' Statute, article 2.1 g) as worded from 24 March 2017: workers with disabilities in
special employment centres. -/
def centres3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de los trabajadores con discapacidad que presten sus servicios en los centros \
      especiales de empleo." }

/-- Workers' Statute, article 2.1 g) as worded from 14 May 2017: workers with disabilities in
special employment centres. -/
def centres4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La de los trabajadores con discapacidad que presten sus servicios en los centros \
      especiales de empleo." }

/-- Workers' Statute, article 2.1 g) as worded from 31 March 2022: workers with disabilities in
special employment centres. -/
def centres8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de los trabajadores con discapacidad que presten sus servicios en los centros \
      especiales de empleo." }

/-- Workers' Statute, article 2.1 h) as worded from 13 November 2015: port dockers. -/
def dockers1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de los estibadores portuarios que presten servicio a través de entidades de \
      puesta a disposición de trabajadores a las empresas titulares de licencias del servicio \
      portuario de manipulación de mercancías, siempre y cuando dichas entidades desarrollen su \
      actividad exclusivamente en el ámbito portuario." }

/-- Workers' Statute, article 2.1 h) as worded from 24 March 2017: port dockers. -/
def dockers3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de los estibadores portuarios que presten servicio a través de entidades de \
      puesta a disposición de trabajadores a las empresas titulares de licencias del servicio \
      portuario de manipulación de mercancías, siempre y cuando dichas entidades desarrollen su \
      actividad exclusivamente en el ámbito portuario." }

/-- Workers' Statute, article 2.1 i) as worded from 13 November 2015: minors serving measures of
internment. -/
def detainees1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de los menores sometidos a la ejecución de medidas de internamiento para el \
      cumplimiento de su responsabilidad penal." }

/-- Workers' Statute, article 2.1 i) as worded from 26 February 2017: minors serving measures of
internment. -/
def detainees2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La de los menores sometidos a la ejecución de medidas de internamiento para el \
      cumplimiento de su responsabilidad penal." }

/-- Workers' Statute, article 2.1 i) as worded from 24 March 2017: minors serving measures of
internment. -/
def detainees3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de los menores sometidos a la ejecución de medidas de internamiento para el \
      cumplimiento de su responsabilidad penal." }

/-- Workers' Statute, article 2.1 i) as worded from 14 May 2017: minors serving measures of
internment. -/
def detainees4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La de los menores sometidos a la ejecución de medidas de internamiento para el \
      cumplimiento de su responsabilidad penal." }

/-- Workers' Statute, article 2.1 i) as worded from 31 March 2022: minors serving measures of
internment. -/
def detainees8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de los menores sometidos a la ejecución de medidas de internamiento para el \
      cumplimiento de su responsabilidad penal." }

/-- Workers' Statute, article 2.1 j) as worded from 13 November 2015: residents training as
specialists in the health sciences. -/
def residents1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de residencia para la formación de especialistas en Ciencias de la Salud." }

/-- Workers' Statute, article 2.1 j) as worded from 26 February 2017: residents training as
specialists in the health sciences. -/
def residents2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La de residencia para la formación de especialistas en Ciencias de la Salud." }

/-- Workers' Statute, article 2.1 j) as worded from 24 March 2017: residents training as specialists
in the health sciences. -/
def residents3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de residencia para la formación de especialistas en Ciencias de la Salud." }

/-- Workers' Statute, article 2.1 j) as worded from 14 May 2017: residents training as specialists
in the health sciences. -/
def residents4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La de residencia para la formación de especialistas en Ciencias de la Salud." }

/-- Workers' Statute, article 2.1 j) as worded from 31 March 2022: residents training as specialists
in the health sciences. -/
def residents8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de residencia para la formación de especialistas en Ciencias de la Salud." }

/-- Workers' Statute, article 2.1 k) as worded from 13 November 2015: lawyers in law firms. -/
def lawyers1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "La de los abogados que prestan servicios en despachos de abogados, individuales o \
      colectivos." }

/-- Workers' Statute, article 2.1 k) as worded from 26 February 2017: lawyers in law firms. -/
def lawyers2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "La de los abogados que prestan servicios en despachos de abogados, individuales o \
      colectivos." }

/-- Workers' Statute, article 2.1 k) as worded from 24 March 2017: lawyers in law firms. -/
def lawyers3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "La de los abogados que prestan servicios en despachos de abogados, individuales o \
      colectivos." }

/-- Workers' Statute, article 2.1 k) as worded from 14 May 2017: lawyers in law firms. -/
def lawyers4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "La de los abogados que prestan servicios en despachos de abogados, individuales o \
      colectivos." }

/-- Workers' Statute, article 2.1 k) as worded from 31 March 2022: lawyers in law firms. -/
def lawyers8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de los abogados que prestan servicios en despachos de abogados, individuales o \
      colectivos." }

/-- Workers' Statute, article 2.1 l) as worded from 13 November 2015: other work that a law declares
special. -/
def statutes1 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es"
    quote := "Cualquier otro trabajo que sea expresamente declarado como relación laboral de \
      carácter especial por una ley." }

/-- Workers' Statute, article 2.1 l) as worded from 26 February 2017: other work that a law declares
special. -/
def statutes2 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-02-26"
    language := "es"
    quote := "Cualquier otro trabajo que sea expresamente declarado como relación laboral de \
      carácter especial por una ley." }

/-- Workers' Statute, article 2.1 l) as worded from 24 March 2017: other work that a law declares
special. -/
def statutes3 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-03-24"
    language := "es"
    quote := "Cualquier otro trabajo que sea expresamente declarado como relación laboral de \
      carácter especial por una ley." }

/-- Workers' Statute, article 2.1 l) as worded from 14 May 2017: other work that a law declares
special. -/
def statutes4 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es"
    quote := "Cualquier otro trabajo que sea expresamente declarado como relación laboral de \
      carácter especial por una ley." }

/-- Workers' Statute, article 2.1 l) as worded from 31 March 2022: other work that a law declares
special. -/
def statutes8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "Cualquier otro trabajo que sea expresamente declarado como relación laboral de \
      carácter especial por una ley." }

/-- Workers' Statute, article 2.1 e) as worded from 31 March 2022: artists in the performing,
audiovisual and musical arts, and the technical and auxiliary staff they need. -/
def artists8 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es"
    quote := "La de las personas artistas que desarrollan su actividad en las artes escénicas, \
      audiovisuales y musicales, así como las personas que realizan actividades técnicas o \
      auxiliares necesarias para el desarrollo de dicha actividad." }

/-- Where the texts were searched for the most a worker may work, overtime included, and for
what. Declared with `abbrev`, so that the proofs that a branch and an answer rest on something see
through the name to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at 73bd99d, all 51 norms it holds, every provision and wording: duración \
    máxima, jornada máxima, máximo de horas, número máximo, horas extraordinarias, cuarenta y \
    ocho horas, horas semanales, horas diarias, tiempo de trabajo",
   "text mirror, ES at 73bd99d, boe-a-2015-11430, articles 6, 34, 35 and 36, every wording, read \
    in full"]

/-- The rules of the senior management staff. -/
def seniorGap : Blocker :=
  .gap "the Real Decreto 1382/1985, de 1 de agosto, which regulates the special employment \
    relationship of senior management staff, and which the text mirror does not hold"

/-- The rules of domestic service. -/
def homeGap : Blocker :=
  .gap "the Real Decreto 1620/2011, de 14 de noviembre, which regulates the special employment \
    relationship of domestic service, and which the text mirror does not hold"

/-- The rules of prisoners who work. -/
def prisonGap : Blocker :=
  .gap "the Real Decreto 782/2001, de 6 de julio, which regulates the special employment \
    relationship of prisoners who work in prison workshops, and which the text mirror does not hold"

/-- The rules of professional athletes. -/
def sportGap : Blocker :=
  .gap "the Real Decreto 1006/1985, de 26 de junio, which regulates the special employment \
    relationship of professional athletes, and which the text mirror does not hold"

/-- The rules of artists in public shows. -/
def showGap : Blocker :=
  .gap "the Real Decreto 1435/1985, de 1 de agosto, which regulates the special employment \
    relationship of artists in public shows, and which the text mirror does not hold"

/-- The rules of artists and of the technical and auxiliary staff they need, from 31 March 2022. -/
def stageGap : Blocker :=
  .gap "the rules of the special employment relationship of artists in the performing, audiovisual \
    and musical arts and of those who do the technical or auxiliary activities needed for it: the \
    Real Decreto 1435/1985, de 1 de agosto, which the Statute's twenty-eighth additional \
    provision, as worded from 21 December 2023, names as regulating that relationship, the Real \
    Decreto-ley 5/2022, de 22 de marzo, which adapts it, and the Real Decreto 607/2026, de 22 de \
    julio, which the mirror's records give in force from 25 May 2027; the text mirror holds none \
    of them"

/-- The rules of those who take part in commercial operations for others. -/
def agentGap : Blocker :=
  .gap "the Real Decreto 1438/1985, de 1 de agosto, which regulates the special employment \
    relationship of those who take part in commercial operations for one or more employers without \
    bearing their risk, and which the text mirror does not hold"

/-- The rules of workers with disabilities in special employment centres. -/
def centreGap : Blocker :=
  .gap "the Real Decreto 1368/1985, de 17 de julio, which regulates the special employment \
    relationship of workers with disabilities in special employment centres, as the Statute's \
    twentieth additional provision names it, and which the text mirror does not hold"

/-- The rules of the port dockers of article 2.1 h). -/
def portGap : Blocker :=
  .gap "the rules of the special employment relationship of the port dockers of article 2.1 h), \
    which the text mirror does not hold"

/-- The rules of minors serving measures of internment. -/
def detentionGap : Blocker :=
  .gap "the rules of the special employment relationship of minors serving measures of internment, \
    which the text mirror does not hold"

/-- The rules of residents in the health sciences. -/
def residencyGap : Blocker :=
  .gap "the Real Decreto 1146/2006, de 6 de octubre, which regulates the special employment \
    relationship of residency for the training of specialists in the health sciences, and which \
    the text mirror does not hold"

/-- The rules of lawyers in law firms. -/
def firmGap : Blocker :=
  .gap "the Real Decreto 1331/2006, de 17 de noviembre, which regulates the special employment \
    relationship of lawyers who work in law firms, and which the text mirror does not hold"

/-- The rules of other work that a law declares special. -/
def byLawGap : Blocker :=
  .gap "the laws that expressly declare other work a special employment relationship, and the \
    rules of each, which the text mirror does not hold"

/-- The rules of civil servants. -/
def servantGap : Blocker :=
  .gap "the rules that govern the service of civil servants and of the staff of the public sector \
    under administrative or statutory rules, which article 1.3 a) of the Workers' Statute leaves \
    out of it, such as the Real Decreto Legislativo 5/2015, de 30 de octubre, por el que se \
    aprueba el texto refundido de la Ley del Estatuto Básico del Empleado Público, and the rules \
    of each corps; the text mirror does not hold them"

/-- The working time of the officials of the Administración de Justicia. -/
def weeklyGap : Blocker :=
  .gap "the general weekly working time of the Administración General del Estado, which article \
    500.2 of the Ley Orgánica 6/1985 makes that of these corps, and the yearly working time that \
    article 500.1 leaves to a resolution of the Ministerio de Justicia; the text mirror holds \
    neither"

/-- The State civil-service rules that apply to these officials where the law says nothing. -/
def stateGap : Blocker :=
  .gap "the State's rules on the civil service, which article 474.1 of the Ley Orgánica 6/1985 \
    applies to these officials in what it does not regulate, such as the Real Decreto Legislativo \
    5/2015, de 30 de octubre, which the text mirror does not hold"

/-- The Government's extensions and limits for sectors and work. -/
def sectorGap1 : Blocker :=
  .gap "the extensions and limits of the working time and of rest that the Government sets under \
    article 34.7 of the Workers' Statute for sectors and work that require them, such as the Real \
    Decreto 1561/1995, de 21 de septiembre, sobre jornadas especiales de trabajo, which the text \
    mirror does not hold"

/-- The Government's extensions and limits for sectors, work and categories. -/
def sectorGap5 : Blocker :=
  .gap "the extensions and limits of the working time and of rest that the Government sets under \
    article 34.7 of the Workers' Statute, as worded from 13 March 2019, for sectors, work and \
    professional categories that require them, such as the Real Decreto 1561/1995, de 21 de \
    septiembre, sobre jornadas especiales de trabajo, which the text mirror does not hold"

/-- The Government's additional limits on night work. -/
def riskGap : Blocker :=
  .gap "the additional limits and guarantees for night work in certain activities or by a certain \
    category of workers that article 36.1 of the Workers' Statute lets the Government set, in \
    rules the text mirror does not hold"

/-- The rules of the contracts for training and apprenticeship made before 30 March 2022. -/
def apprenticeGap : Blocker :=
  .gap "the rules that govern, from 30 March 2022, the contracts for training and apprenticeship \
    made before that day: no text the mirror holds says which, and it does not hold the Real \
    Decreto-ley 32/2021, de 28 de diciembre, which gave article 11 its wording of that day"

/-- The rules of a procedure under the tenth transitional provision. -/
def earlierGap : Blocker :=
  .gap "the rules in force when the procedure began or was resolved, before 12 February 2012, \
    which the Statute's tenth transitional provision applies to it, such as article 47 of the Real \
    Decreto Legislativo 1/1995, de 24 de marzo, as then worded; the text mirror does not hold them"

/-- From 31 March 2022: whether an artist in public shows is among the artists of letter e). -/
def stageHuman : Blocker :=
  .human artists8 "personas artistas que desarrollan su actividad en las artes escénicas, \
    audiovisuales y musicales"
    "Whether an artist in public shows, whom letter e) of article 2.1 named until 30 March 2022, \
      develops the activity in the performing, audiovisual or musical arts that it names from 31 \
      March 2022, and so stays in a special employment relationship rather than under the \
      Statute's ordinary rules."

/-- The working time of a comparable full-time worker, which a part-time worker's hours stay below.
-/
def comparable : Blocker :=
  .fact "the working time of a comparable full-time worker, below which article 12.1 puts the \
    hours of a part-time contract and article 12.4 c) its ordinary and complementary hours together"

/-- Whether the person works under a relation that has a branch of its own in every version: the
service that article 1.3 a) leaves out of the Statute, the officials of the Administración de
Justicia, and the special employment relationships of article 2.1 save the dockers of letter h) and
the classes that letter e) adds on 31 March 2022. -/
def outside : Local → Bool := fun l =>
  l.relation == .civilServant || l.relation == .courtOfficial || l.relation == .manager ||
    l.relation == .household || l.relation == .prisoner || l.relation == .athlete ||
    l.relation == .artist || l.relation == .intermediary || l.relation == .disabled ||
    l.relation == .detainee || l.relation == .resident || l.relation == .lawyer ||
    l.relation == .declared

/-- From 13 November 2015 to 25 February 2017 and from 24 March to 13 May 2017: whether the person
works under a contract of the Statute, a docker of article 2.1 h) not among them. -/
def contract1 : Local → Bool := fun l =>
  !outside l && l.relation != .docker

/-- From 26 February to 23 March 2017 and from 14 May 2017 to 30 March 2022: whether the person
works under a contract of the Statute. -/
def contract2 : Local → Bool := fun l =>
  !outside l

/-- From 31 March 2022: whether the person works under a contract of the Statute, the classes that
article 2.1 e) adds not among them. -/
def contract8 : Local → Bool := fun l =>
  !outside l && l.relation != .performer && l.relation != .technician

/-- Until 12 March 2019: whether the Government may set the worker's sector or work apart under none
of articles 34.7 and 36.1. Article 34.7 names no categories until 13 March 2019. -/
def usual1 : Local → Bool := fun l =>
  l.sector == .usual || l.sector == .category

/-- From 13 November 2015 to 25 February 2017 and from 24 March to 13 May 2017: whether the worker
is on an ordinary full-time contract, or on one that names no class yet. -/
def basic1 : Local → Bool := fun l =>
  l.relation == .common || l.relation == .alternanceFirst || l.relation == .alternanceSecond ||
    l.relation == .practice || l.relation == .performer || l.relation == .technician

/-- From 26 February to 23 March 2017 and from 14 May 2017 to 29 March 2022: the same, a docker
among them. -/
def basic2 : Local → Bool := fun l =>
  l.relation == .common || l.relation == .alternanceFirst || l.relation == .alternanceSecond ||
    l.relation == .practice || l.relation == .performer || l.relation == .technician ||
    l.relation == .docker

/-- On 30 March 2022: the same, the training contracts of article 11 as worded that day not among
them. -/
def basic7 : Local → Bool := fun l =>
  l.relation == .common || l.relation == .docker || l.relation == .performer ||
    l.relation == .technician

/-- From 31 March 2022: the same, the classes that article 2.1 e) adds not among them. -/
def basic8 : Local → Bool := fun l =>
  l.relation == .common || l.relation == .docker

/-- From 13 November 2015 to 25 February 2017 and from 24 March to 13 May 2017: an ordinary contract
in a sector or work that is not set apart. -/
def plain1 : Local → Bool := fun l =>
  basic1 l && usual1 l

/-- From 26 February to 23 March 2017 and from 14 May 2017 to 12 March 2019: the same. -/
def plain2 : Local → Bool := fun l =>
  basic2 l && usual1 l

/-- From 13 March 2019 to 29 March 2022: the same, in no category set apart either. -/
def plain5 : Local → Bool := fun l =>
  basic2 l && l.sector == .usual

/-- On 30 March 2022: the same. -/
def plain7 : Local → Bool := fun l =>
  basic7 l && l.sector == .usual

/-- From 31 March 2022: the same. -/
def plain8 : Local → Bool := fun l =>
  basic8 l && l.sector == .usual

/-- Until 30 December 2021: whether article 47.2 bars overtime, «Durante el periodo de reducción de
jornada», save force majeure. -/
def banned1 : Local → Bool := fun l =>
  l.measure == .reduction

/-- From 31 December 2021: whether article 47.7 d) bars overtime, «Dentro del periodo de aplicación
del expediente», of article 47 or of article 47 bis. -/
def banned6 : Local → Bool := fun l =>
  l.measure == .reduction || l.measure == .majeure || l.measure == .suspension

/-- Whether the worker is 18 or over and works by day: one whom neither article 6.3 nor article 36.1
bars from overtime. -/
def adult : Local → Bool := fun l =>
  !(l.age < 18) && !l.nightWorker

/-- One of the senior management staff. A special employment relationship of article 2.1 as worded
from 13 November 2015. -/
def senior1 : Exception Local Answer :=
  { name := "senior-manager"
    summary := "One of the senior management staff."
    basis := [special1, managers1]
    applies := fun _ l => l.relation == .manager
    outcome := fun _ _ =>
      .undetermined [seniorGap] }

/-- One of the senior management staff. A special employment relationship of article 2.1 as worded
from 26 February 2017. -/
def senior2 : Exception Local Answer :=
  { name := "senior-manager"
    summary := "One of the senior management staff."
    basis := [special2, managers2]
    applies := fun _ l => l.relation == .manager
    outcome := fun _ _ =>
      .undetermined [seniorGap] }

/-- One of the senior management staff. A special employment relationship of article 2.1 as worded
from 24 March 2017. -/
def senior3 : Exception Local Answer :=
  { name := "senior-manager"
    summary := "One of the senior management staff."
    basis := [special3, managers3]
    applies := fun _ l => l.relation == .manager
    outcome := fun _ _ =>
      .undetermined [seniorGap] }

/-- One of the senior management staff. A special employment relationship of article 2.1 as worded
from 14 May 2017. -/
def senior4 : Exception Local Answer :=
  { name := "senior-manager"
    summary := "One of the senior management staff."
    basis := [special4, managers4]
    applies := fun _ l => l.relation == .manager
    outcome := fun _ _ =>
      .undetermined [seniorGap] }

/-- One of the senior management staff. A special employment relationship of article 2.1 as worded
from 31 March 2022. -/
def senior8 : Exception Local Answer :=
  { name := "senior-manager"
    summary := "One of the senior management staff."
    basis := [special8, managers8]
    applies := fun _ l => l.relation == .manager
    outcome := fun _ _ =>
      .undetermined [seniorGap] }

/-- One who works in domestic service. A special employment relationship of article 2.1 as worded
from 13 November 2015. -/
def home1 : Exception Local Answer :=
  { name := "domestic-service"
    summary := "One who works in domestic service."
    basis := [special1, households1]
    applies := fun _ l => l.relation == .household
    outcome := fun _ _ =>
      .undetermined [homeGap] }

/-- One who works in domestic service. A special employment relationship of article 2.1 as worded
from 26 February 2017. -/
def home2 : Exception Local Answer :=
  { name := "domestic-service"
    summary := "One who works in domestic service."
    basis := [special2, households2]
    applies := fun _ l => l.relation == .household
    outcome := fun _ _ =>
      .undetermined [homeGap] }

/-- One who works in domestic service. A special employment relationship of article 2.1 as worded
from 24 March 2017. -/
def home3 : Exception Local Answer :=
  { name := "domestic-service"
    summary := "One who works in domestic service."
    basis := [special3, households3]
    applies := fun _ l => l.relation == .household
    outcome := fun _ _ =>
      .undetermined [homeGap] }

/-- One who works in domestic service. A special employment relationship of article 2.1 as worded
from 14 May 2017. -/
def home4 : Exception Local Answer :=
  { name := "domestic-service"
    summary := "One who works in domestic service."
    basis := [special4, households4]
    applies := fun _ l => l.relation == .household
    outcome := fun _ _ =>
      .undetermined [homeGap] }

/-- One who works in domestic service. A special employment relationship of article 2.1 as worded
from 31 March 2022. -/
def home8 : Exception Local Answer :=
  { name := "domestic-service"
    summary := "One who works in domestic service."
    basis := [special8, households8]
    applies := fun _ l => l.relation == .household
    outcome := fun _ _ =>
      .undetermined [homeGap] }

/-- A prisoner who works in a prison. A special employment relationship of article 2.1 as worded
from 13 November 2015. -/
def prison1 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A prisoner who works in a prison."
    basis := [special1, prisoners1]
    applies := fun _ l => l.relation == .prisoner
    outcome := fun _ _ =>
      .undetermined [prisonGap] }

/-- A prisoner who works in a prison. A special employment relationship of article 2.1 as worded
from 26 February 2017. -/
def prison2 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A prisoner who works in a prison."
    basis := [special2, prisoners2]
    applies := fun _ l => l.relation == .prisoner
    outcome := fun _ _ =>
      .undetermined [prisonGap] }

/-- A prisoner who works in a prison. A special employment relationship of article 2.1 as worded
from 24 March 2017. -/
def prison3 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A prisoner who works in a prison."
    basis := [special3, prisoners3]
    applies := fun _ l => l.relation == .prisoner
    outcome := fun _ _ =>
      .undetermined [prisonGap] }

/-- A prisoner who works in a prison. A special employment relationship of article 2.1 as worded
from 14 May 2017. -/
def prison4 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A prisoner who works in a prison."
    basis := [special4, prisoners4]
    applies := fun _ l => l.relation == .prisoner
    outcome := fun _ _ =>
      .undetermined [prisonGap] }

/-- A prisoner who works in a prison. A special employment relationship of article 2.1 as worded
from 31 March 2022. -/
def prison8 : Exception Local Answer :=
  { name := "prisoner"
    summary := "A prisoner who works in a prison."
    basis := [special8, prisoners8]
    applies := fun _ l => l.relation == .prisoner
    outcome := fun _ _ =>
      .undetermined [prisonGap] }

/-- A professional athlete. A special employment relationship of article 2.1 as worded from 13
November 2015. -/
def sport1 : Exception Local Answer :=
  { name := "professional-athlete"
    summary := "A professional athlete."
    basis := [special1, athletes1]
    applies := fun _ l => l.relation == .athlete
    outcome := fun _ _ =>
      .undetermined [sportGap] }

/-- A professional athlete. A special employment relationship of article 2.1 as worded from 26
February 2017. -/
def sport2 : Exception Local Answer :=
  { name := "professional-athlete"
    summary := "A professional athlete."
    basis := [special2, athletes2]
    applies := fun _ l => l.relation == .athlete
    outcome := fun _ _ =>
      .undetermined [sportGap] }

/-- A professional athlete. A special employment relationship of article 2.1 as worded from 24 March
2017. -/
def sport3 : Exception Local Answer :=
  { name := "professional-athlete"
    summary := "A professional athlete."
    basis := [special3, athletes3]
    applies := fun _ l => l.relation == .athlete
    outcome := fun _ _ =>
      .undetermined [sportGap] }

/-- A professional athlete. A special employment relationship of article 2.1 as worded from 14 May
2017. -/
def sport4 : Exception Local Answer :=
  { name := "professional-athlete"
    summary := "A professional athlete."
    basis := [special4, athletes4]
    applies := fun _ l => l.relation == .athlete
    outcome := fun _ _ =>
      .undetermined [sportGap] }

/-- A professional athlete. A special employment relationship of article 2.1 as worded from 31 March
2022. -/
def sport8 : Exception Local Answer :=
  { name := "professional-athlete"
    summary := "A professional athlete."
    basis := [special8, athletes8]
    applies := fun _ l => l.relation == .athlete
    outcome := fun _ _ =>
      .undetermined [sportGap] }

/-- An artist in public shows. A special employment relationship of article 2.1 as worded from 13
November 2015. -/
def show1 : Exception Local Answer :=
  { name := "artist"
    summary := "An artist in public shows."
    basis := [special1, artists1]
    applies := fun _ l => l.relation == .artist
    outcome := fun _ _ =>
      .undetermined [showGap] }

/-- An artist in public shows. A special employment relationship of article 2.1 as worded from 26
February 2017. -/
def show2 : Exception Local Answer :=
  { name := "artist"
    summary := "An artist in public shows."
    basis := [special2, artists2]
    applies := fun _ l => l.relation == .artist
    outcome := fun _ _ =>
      .undetermined [showGap] }

/-- An artist in public shows. A special employment relationship of article 2.1 as worded from 24
March 2017. -/
def show3 : Exception Local Answer :=
  { name := "artist"
    summary := "An artist in public shows."
    basis := [special3, artists3]
    applies := fun _ l => l.relation == .artist
    outcome := fun _ _ =>
      .undetermined [showGap] }

/-- An artist in public shows. A special employment relationship of article 2.1 as worded from 14
May 2017. -/
def show4 : Exception Local Answer :=
  { name := "artist"
    summary := "An artist in public shows."
    basis := [special4, artists4]
    applies := fun _ l => l.relation == .artist
    outcome := fun _ _ =>
      .undetermined [showGap] }

/-- One who takes part in commercial operations for others, without their risk. A special employment
relationship of article 2.1 as worded from 13 November 2015. -/
def agent1 : Exception Local Answer :=
  { name := "commercial-intermediary"
    summary := "One who takes part in commercial operations for others, without their risk."
    basis := [special1, intermediaries1]
    applies := fun _ l => l.relation == .intermediary
    outcome := fun _ _ =>
      .undetermined [agentGap] }

/-- One who takes part in commercial operations for others, without their risk. A special employment
relationship of article 2.1 as worded from 26 February 2017. -/
def agent2 : Exception Local Answer :=
  { name := "commercial-intermediary"
    summary := "One who takes part in commercial operations for others, without their risk."
    basis := [special2, intermediaries2]
    applies := fun _ l => l.relation == .intermediary
    outcome := fun _ _ =>
      .undetermined [agentGap] }

/-- One who takes part in commercial operations for others, without their risk. A special employment
relationship of article 2.1 as worded from 24 March 2017. -/
def agent3 : Exception Local Answer :=
  { name := "commercial-intermediary"
    summary := "One who takes part in commercial operations for others, without their risk."
    basis := [special3, intermediaries3]
    applies := fun _ l => l.relation == .intermediary
    outcome := fun _ _ =>
      .undetermined [agentGap] }

/-- One who takes part in commercial operations for others, without their risk. A special employment
relationship of article 2.1 as worded from 14 May 2017. -/
def agent4 : Exception Local Answer :=
  { name := "commercial-intermediary"
    summary := "One who takes part in commercial operations for others, without their risk."
    basis := [special4, intermediaries4]
    applies := fun _ l => l.relation == .intermediary
    outcome := fun _ _ =>
      .undetermined [agentGap] }

/-- One who takes part in commercial operations for others, without their risk. A special employment
relationship of article 2.1 as worded from 31 March 2022. -/
def agent8 : Exception Local Answer :=
  { name := "commercial-intermediary"
    summary := "One who takes part in commercial operations for others, without their risk."
    basis := [special8, intermediaries8]
    applies := fun _ l => l.relation == .intermediary
    outcome := fun _ _ =>
      .undetermined [agentGap] }

/-- A worker with a disability in a special employment centre. A special employment relationship of
article 2.1 as worded from 13 November 2015. -/
def centre1 : Exception Local Answer :=
  { name := "special-employment-centre"
    summary := "A worker with a disability in a special employment centre."
    basis := [special1, centres1]
    applies := fun _ l => l.relation == .disabled
    outcome := fun _ _ =>
      .undetermined [centreGap] }

/-- A worker with a disability in a special employment centre. A special employment relationship of
article 2.1 as worded from 26 February 2017. -/
def centre2 : Exception Local Answer :=
  { name := "special-employment-centre"
    summary := "A worker with a disability in a special employment centre."
    basis := [special2, centres2]
    applies := fun _ l => l.relation == .disabled
    outcome := fun _ _ =>
      .undetermined [centreGap] }

/-- A worker with a disability in a special employment centre. A special employment relationship of
article 2.1 as worded from 24 March 2017. -/
def centre3 : Exception Local Answer :=
  { name := "special-employment-centre"
    summary := "A worker with a disability in a special employment centre."
    basis := [special3, centres3]
    applies := fun _ l => l.relation == .disabled
    outcome := fun _ _ =>
      .undetermined [centreGap] }

/-- A worker with a disability in a special employment centre. A special employment relationship of
article 2.1 as worded from 14 May 2017. -/
def centre4 : Exception Local Answer :=
  { name := "special-employment-centre"
    summary := "A worker with a disability in a special employment centre."
    basis := [special4, centres4]
    applies := fun _ l => l.relation == .disabled
    outcome := fun _ _ =>
      .undetermined [centreGap] }

/-- A worker with a disability in a special employment centre. A special employment relationship of
article 2.1 as worded from 31 March 2022. -/
def centre8 : Exception Local Answer :=
  { name := "special-employment-centre"
    summary := "A worker with a disability in a special employment centre."
    basis := [special8, centres8]
    applies := fun _ l => l.relation == .disabled
    outcome := fun _ _ =>
      .undetermined [centreGap] }

/-- A port docker of article 2.1 h). A special employment relationship of article 2.1 as worded from
13 November 2015. -/
def port1 : Exception Local Answer :=
  { name := "port-docker"
    summary := "A port docker of article 2.1 h)."
    basis := [special1, dockers1]
    applies := fun _ l => l.relation == .docker
    outcome := fun _ _ =>
      .undetermined [portGap] }

/-- A port docker of article 2.1 h). A special employment relationship of article 2.1 as worded from
24 March 2017. -/
def port3 : Exception Local Answer :=
  { name := "port-docker"
    summary := "A port docker of article 2.1 h)."
    basis := [special3, dockers3]
    applies := fun _ l => l.relation == .docker
    outcome := fun _ _ =>
      .undetermined [portGap] }

/-- A minor serving a measure of internment. A special employment relationship of article 2.1 as
worded from 13 November 2015. -/
def detention1 : Exception Local Answer :=
  { name := "minor-in-detention"
    summary := "A minor serving a measure of internment."
    basis := [special1, detainees1]
    applies := fun _ l => l.relation == .detainee
    outcome := fun _ _ =>
      .undetermined [detentionGap] }

/-- A minor serving a measure of internment. A special employment relationship of article 2.1 as
worded from 26 February 2017. -/
def detention2 : Exception Local Answer :=
  { name := "minor-in-detention"
    summary := "A minor serving a measure of internment."
    basis := [special2, detainees2]
    applies := fun _ l => l.relation == .detainee
    outcome := fun _ _ =>
      .undetermined [detentionGap] }

/-- A minor serving a measure of internment. A special employment relationship of article 2.1 as
worded from 24 March 2017. -/
def detention3 : Exception Local Answer :=
  { name := "minor-in-detention"
    summary := "A minor serving a measure of internment."
    basis := [special3, detainees3]
    applies := fun _ l => l.relation == .detainee
    outcome := fun _ _ =>
      .undetermined [detentionGap] }

/-- A minor serving a measure of internment. A special employment relationship of article 2.1 as
worded from 14 May 2017. -/
def detention4 : Exception Local Answer :=
  { name := "minor-in-detention"
    summary := "A minor serving a measure of internment."
    basis := [special4, detainees4]
    applies := fun _ l => l.relation == .detainee
    outcome := fun _ _ =>
      .undetermined [detentionGap] }

/-- A minor serving a measure of internment. A special employment relationship of article 2.1 as
worded from 31 March 2022. -/
def detention8 : Exception Local Answer :=
  { name := "minor-in-detention"
    summary := "A minor serving a measure of internment."
    basis := [special8, detainees8]
    applies := fun _ l => l.relation == .detainee
    outcome := fun _ _ =>
      .undetermined [detentionGap] }

/-- A resident training as a specialist in the health sciences. A special employment relationship of
article 2.1 as worded from 13 November 2015. -/
def residency1 : Exception Local Answer :=
  { name := "health-resident"
    summary := "A resident training as a specialist in the health sciences."
    basis := [special1, residents1]
    applies := fun _ l => l.relation == .resident
    outcome := fun _ _ =>
      .undetermined [residencyGap] }

/-- A resident training as a specialist in the health sciences. A special employment relationship of
article 2.1 as worded from 26 February 2017. -/
def residency2 : Exception Local Answer :=
  { name := "health-resident"
    summary := "A resident training as a specialist in the health sciences."
    basis := [special2, residents2]
    applies := fun _ l => l.relation == .resident
    outcome := fun _ _ =>
      .undetermined [residencyGap] }

/-- A resident training as a specialist in the health sciences. A special employment relationship of
article 2.1 as worded from 24 March 2017. -/
def residency3 : Exception Local Answer :=
  { name := "health-resident"
    summary := "A resident training as a specialist in the health sciences."
    basis := [special3, residents3]
    applies := fun _ l => l.relation == .resident
    outcome := fun _ _ =>
      .undetermined [residencyGap] }

/-- A resident training as a specialist in the health sciences. A special employment relationship of
article 2.1 as worded from 14 May 2017. -/
def residency4 : Exception Local Answer :=
  { name := "health-resident"
    summary := "A resident training as a specialist in the health sciences."
    basis := [special4, residents4]
    applies := fun _ l => l.relation == .resident
    outcome := fun _ _ =>
      .undetermined [residencyGap] }

/-- A resident training as a specialist in the health sciences. A special employment relationship of
article 2.1 as worded from 31 March 2022. -/
def residency8 : Exception Local Answer :=
  { name := "health-resident"
    summary := "A resident training as a specialist in the health sciences."
    basis := [special8, residents8]
    applies := fun _ l => l.relation == .resident
    outcome := fun _ _ =>
      .undetermined [residencyGap] }

/-- A lawyer who works in a law firm. A special employment relationship of article 2.1 as worded
from 13 November 2015. -/
def firm1 : Exception Local Answer :=
  { name := "lawyer-in-firm"
    summary := "A lawyer who works in a law firm."
    basis := [special1, lawyers1]
    applies := fun _ l => l.relation == .lawyer
    outcome := fun _ _ =>
      .undetermined [firmGap] }

/-- A lawyer who works in a law firm. A special employment relationship of article 2.1 as worded
from 26 February 2017. -/
def firm2 : Exception Local Answer :=
  { name := "lawyer-in-firm"
    summary := "A lawyer who works in a law firm."
    basis := [special2, lawyers2]
    applies := fun _ l => l.relation == .lawyer
    outcome := fun _ _ =>
      .undetermined [firmGap] }

/-- A lawyer who works in a law firm. A special employment relationship of article 2.1 as worded
from 24 March 2017. -/
def firm3 : Exception Local Answer :=
  { name := "lawyer-in-firm"
    summary := "A lawyer who works in a law firm."
    basis := [special3, lawyers3]
    applies := fun _ l => l.relation == .lawyer
    outcome := fun _ _ =>
      .undetermined [firmGap] }

/-- A lawyer who works in a law firm. A special employment relationship of article 2.1 as worded
from 14 May 2017. -/
def firm4 : Exception Local Answer :=
  { name := "lawyer-in-firm"
    summary := "A lawyer who works in a law firm."
    basis := [special4, lawyers4]
    applies := fun _ l => l.relation == .lawyer
    outcome := fun _ _ =>
      .undetermined [firmGap] }

/-- A lawyer who works in a law firm. A special employment relationship of article 2.1 as worded
from 31 March 2022. -/
def firm8 : Exception Local Answer :=
  { name := "lawyer-in-firm"
    summary := "A lawyer who works in a law firm."
    basis := [special8, lawyers8]
    applies := fun _ l => l.relation == .lawyer
    outcome := fun _ _ =>
      .undetermined [firmGap] }

/-- Other work that a law declares a special relationship. A special employment relationship of
article 2.1 as worded from 13 November 2015. -/
def byLaw1 : Exception Local Answer :=
  { name := "special-by-law"
    summary := "Other work that a law declares a special relationship."
    basis := [special1, statutes1]
    applies := fun _ l => l.relation == .declared
    outcome := fun _ _ =>
      .undetermined [byLawGap] }

/-- Other work that a law declares a special relationship. A special employment relationship of
article 2.1 as worded from 26 February 2017. -/
def byLaw2 : Exception Local Answer :=
  { name := "special-by-law"
    summary := "Other work that a law declares a special relationship."
    basis := [special2, statutes2]
    applies := fun _ l => l.relation == .declared
    outcome := fun _ _ =>
      .undetermined [byLawGap] }

/-- Other work that a law declares a special relationship. A special employment relationship of
article 2.1 as worded from 24 March 2017. -/
def byLaw3 : Exception Local Answer :=
  { name := "special-by-law"
    summary := "Other work that a law declares a special relationship."
    basis := [special3, statutes3]
    applies := fun _ l => l.relation == .declared
    outcome := fun _ _ =>
      .undetermined [byLawGap] }

/-- Other work that a law declares a special relationship. A special employment relationship of
article 2.1 as worded from 14 May 2017. -/
def byLaw4 : Exception Local Answer :=
  { name := "special-by-law"
    summary := "Other work that a law declares a special relationship."
    basis := [special4, statutes4]
    applies := fun _ l => l.relation == .declared
    outcome := fun _ _ =>
      .undetermined [byLawGap] }

/-- Other work that a law declares a special relationship. A special employment relationship of
article 2.1 as worded from 31 March 2022. -/
def byLaw8 : Exception Local Answer :=
  { name := "special-by-law"
    summary := "Other work that a law declares a special relationship."
    basis := [special8, statutes8]
    applies := fun _ l => l.relation == .declared
    outcome := fun _ _ =>
      .undetermined [byLawGap] }

/-- An artist in public shows, from 31 March 2022: whether letter e) still names them is left to a
person, and their rules are not in the mirror. -/
def stage8 : Exception Local Answer :=
  { name := "artist"
    summary := "An artist in public shows."
    basis := [special8, artists8]
    applies := fun _ l => l.relation == .artist
    outcome := fun _ _ =>
      .undetermined [stageHuman, stageGap] }

/-- An artist in the performing, audiovisual or musical arts who is not one in public shows, from 31
March 2022, a special employment relationship. -/
def performing8 : Exception Local Answer :=
  { name := "performer"
    summary := "An artist in the performing, audiovisual or musical arts, not in public shows."
    basis := [special8, artists8]
    applies := fun _ l => l.relation == .performer
    outcome := fun _ _ =>
      .undetermined [stageGap] }

/-- One who does the technical or auxiliary activities that the artistic activity needs, from 31
March 2022, a special employment relationship. -/
def crew8 : Exception Local Answer :=
  { name := "artistic-technician"
    summary := "One who does the technical or auxiliary activities that artists need."
    basis := [special8, artists8]
    applies := fun _ l => l.relation == .technician
    outcome := fun _ _ =>
      .undetermined [stageGap] }

/-- The service of civil servants, and of staff of the public sector under administrative or
statutory rules, which article 1.3 a) leaves out of the Statute. -/
def service : Exception Local Answer :=
  { name := "civil-servant"
    summary := "A civil servant, or public-sector staff under administrative or statutory rules."
    basis := [excluded, servants]
    applies := fun _ l => l.relation == .civilServant
    outcome := fun _ _ =>
      .undetermined [servantGap] }

/-- An official of the corps at the service of the Administración de Justicia, whose working time
the Ley Orgánica 6/1985 sets. -/
def justice : Exception Local Answer :=
  { name := "justice-official"
    summary := "An official of the corps at the service of the Administración de Justicia."
    basis := [corps, weekly, yearly, excess, supplementary]
    applies := fun _ l => l.relation == .courtOfficial
    outcome := fun _ _ =>
      .undetermined [weeklyGap, stateGap] }

/-- A worker in a sector or work for which article 34.7 lets the Government extend or limit the
working time. -/
def apart1 : Exception Local Answer :=
  { name := "sector-apart"
    summary := "A worker in a sector or work that the Government may set apart."
    basis := [sectors1]
    applies := fun _ l => l.sector == .apart && contract1 l
    outcome := fun _ _ =>
      .undetermined [sectorGap1] }

/-- A worker in a sector or work for which article 34.7 lets the Government extend or limit the
working time. -/
def apart2 : Exception Local Answer :=
  { name := "sector-apart"
    summary := "A worker in a sector or work that the Government may set apart."
    basis := [sectors1]
    applies := fun _ l => l.sector == .apart && contract2 l
    outcome := fun _ _ =>
      .undetermined [sectorGap1] }

/-- A worker in a sector or work for which article 34.7 lets the Government extend or limit the
working time. -/
def apart5 : Exception Local Answer :=
  { name := "sector-apart"
    summary := "A worker in a sector or work that the Government may set apart."
    basis := [sectors5]
    applies := fun _ l => l.sector == .apart && contract2 l
    outcome := fun _ _ =>
      .undetermined [sectorGap5] }

/-- A worker in a sector or work for which article 34.7 lets the Government extend or limit the
working time. -/
def apart8 : Exception Local Answer :=
  { name := "sector-apart"
    summary := "A worker in a sector or work that the Government may set apart."
    basis := [sectors5]
    applies := fun _ l => l.sector == .apart && contract8 l
    outcome := fun _ _ =>
      .undetermined [sectorGap5] }

/-- From 13 March 2019, a worker in a professional category for which article 34.7 lets the
Government extend or limit the working time. -/
def category5 : Exception Local Answer :=
  { name := "category-apart"
    summary := "A worker in a professional category that the Government may set apart."
    basis := [sectors5]
    applies := fun _ l => l.sector == .category && contract2 l
    outcome := fun _ _ =>
      .undetermined [sectorGap5] }

/-- From 13 March 2019, a worker in a professional category for which article 34.7 lets the
Government extend or limit the working time. -/
def category8 : Exception Local Answer :=
  { name := "category-apart"
    summary := "A worker in a professional category that the Government may set apart."
    basis := [sectors5]
    applies := fun _ l => l.sector == .category && contract8 l
    outcome := fun _ _ =>
      .undetermined [sectorGap5] }

/-- Night work in an activity, or by a category of workers, for which article 36.1 lets the
Government set additional limits. -/
def risk1 : Exception Local Answer :=
  { name := "night-activity"
    summary := "Night work in an activity or a category that the Government may limit further."
    basis := [nightRules, nightTime]
    applies := fun _ l => l.sector == .nightRisk && contract1 l
    outcome := fun _ _ =>
      .undetermined [riskGap] }

/-- Night work in an activity, or by a category of workers, for which article 36.1 lets the
Government set additional limits. -/
def risk2 : Exception Local Answer :=
  { name := "night-activity"
    summary := "Night work in an activity or a category that the Government may limit further."
    basis := [nightRules, nightTime]
    applies := fun _ l => l.sector == .nightRisk && contract2 l
    outcome := fun _ _ =>
      .undetermined [riskGap] }

/-- Night work in an activity, or by a category of workers, for which article 36.1 lets the
Government set additional limits. -/
def risk8 : Exception Local Answer :=
  { name := "night-activity"
    summary := "Night work in an activity or a category that the Government may limit further."
    basis := [nightRules, nightTime]
    applies := fun _ l => l.sector == .nightRisk && contract8 l
    outcome := fun _ _ =>
      .undetermined [riskGap] }

/-- A part-time worker: hours below those of a comparable full-time worker, and no overtime save the
hours of article 35.3. -/
def part1 : Exception Local Answer :=
  { name := "part-time"
    summary := "A part-time worker."
    basis := [shorter1, partExtra1, partSum1, disasters, extra, ordinary, minorsExtra, night,
     layoffBan1, pending, resolved]
    applies := fun _ l => l.relation == .partTime && usual1 l
    outcome := fun _ l =>
      .determined
        { normal := .undetermined [comparable]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            if adult l && l.emergency && !banned1 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [partExtra1, disasters]
            else .undetermined [comparable] }
        [shorter1, partExtra1, partSum1, extra, ordinary] }

/-- A part-time worker: hours below those of a comparable full-time worker, and no overtime save the
hours of article 35.3. -/
def part5 : Exception Local Answer :=
  { name := "part-time"
    summary := "A part-time worker."
    basis := [shorter5, partExtra5, partSum5, disasters, extra, ordinary19, minorsExtra, night,
     layoffBan1, pending, resolved]
    applies := fun _ l => l.relation == .partTime && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal := .undetermined [comparable]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned1 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [partExtra5, disasters]
            else .undetermined [comparable] }
        [shorter5, partExtra5, partSum5, extra, ordinary19] }

/-- A part-time worker: hours below those of a comparable full-time worker, and no overtime save the
hours of article 35.3. -/
def part6 : Exception Local Answer :=
  { name := "part-time"
    summary := "A part-time worker."
    basis := [shorter6, partExtra6, partSum6, disasters, extra, ordinary19, minorsExtra, night,
     layoffBan6, red6, pending, resolved]
    applies := fun _ l => l.relation == .partTime && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal := .undetermined [comparable]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned6 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [partExtra6, disasters]
            else .undetermined [comparable] }
        [shorter6, partExtra6, partSum6, extra, ordinary19] }

/-- A worker on a contract for training and apprenticeship: seventy-five per cent of the maximum
working time in the first year and eighty-five per cent in the second and third, and no overtime
save the hours of article 35.3. -/
def apprentice1 : Exception Local Answer :=
  { name := "apprenticeship"
    summary := "A worker on a contract for training and apprenticeship."
    basis := [apprenticeship1, share1, trainBar1, disasters, minors, night, daily, extra, ordinary,
     minorsExtra, layoffBan1, pending, resolved]
    applies := fun _ l =>
      (l.relation == .apprenticeFirst || l.relation == .apprenticeLater) && usual1 l
    outcome := fun _ l =>
      .determined
        { normal :=
            if l.relation == .apprenticeFirst then
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [minors, share1]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [night, share1]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [daily, share1]
            else
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [minors, share1]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [night, share1]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [daily, share1]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            if adult l && l.emergency && !banned1 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [trainBar1, disasters]
            else
              if l.relation == .apprenticeFirst then
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [minors, minorsExtra, share1, trainBar1]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [night, share1, trainBar1]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [daily, share1, trainBar1]
              else
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [minors, minorsExtra, share1, trainBar1]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [night, share1, trainBar1]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [daily, share1, trainBar1] }
        [apprenticeship1, share1, trainBar1, extra, ordinary] }

/-- A worker on a contract for training and apprenticeship: seventy-five per cent of the maximum
working time in the first year and eighty-five per cent in the second and third, and no overtime
save the hours of article 35.3. -/
def apprentice5 : Exception Local Answer :=
  { name := "apprenticeship"
    summary := "A worker on a contract for training and apprenticeship."
    basis := [apprenticeship5, share5, trainBar5, disasters, minors19, night, daily19, extra,
     ordinary19, minorsExtra, layoffBan1, pending, resolved]
    applies := fun _ l =>
      (l.relation == .apprenticeFirst || l.relation == .apprenticeLater) && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal :=
            if l.relation == .apprenticeFirst then
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [minors19, share5]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [night, share5]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [daily19, share5]
            else
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [minors19, share5]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [night, share5]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [daily19, share5]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned1 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [trainBar5, disasters]
            else
              if l.relation == .apprenticeFirst then
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, share5, trainBar5]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [night, share5, trainBar5]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [daily19, share5, trainBar5]
              else
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, share5, trainBar5]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [night, share5, trainBar5]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [daily19, share5, trainBar5] }
        [apprenticeship5, share5, trainBar5, extra, ordinary19] }

/-- A worker on a contract for training and apprenticeship: seventy-five per cent of the maximum
working time in the first year and eighty-five per cent in the second and third, and no overtime
save the hours of article 35.3. -/
def apprentice6 : Exception Local Answer :=
  { name := "apprenticeship"
    summary := "A worker on a contract for training and apprenticeship."
    basis := [apprenticeship6, share6, trainBar6, disasters, minors19, night, daily19, extra,
     ordinary19, minorsExtra, layoffBan6, red6, pending, resolved]
    applies := fun _ l =>
      (l.relation == .apprenticeFirst || l.relation == .apprenticeLater) && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal :=
            if l.relation == .apprenticeFirst then
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [minors19, share6]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [night, share6]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 30, unit := .hour }, per := .week }]
                  [daily19, share6]
            else
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [minors19, share6]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [night, share6]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [daily19, share6]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned6 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [trainBar6, disasters]
            else
              if l.relation == .apprenticeFirst then
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, share6, trainBar6]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [night, share6, trainBar6]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 30, unit := .hour }, per := .week }]
                    [daily19, share6, trainBar6]
              else
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, share6, trainBar6]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [night, share6, trainBar6]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [daily19, share6, trainBar6] }
        [apprenticeship6, share6, trainBar6, extra, ordinary19] }

/-- From 30 March 2022, a worker on a contract for training and apprenticeship made before that day,
whose rules are in a norm the mirror does not hold. -/
def apprentice7 : Exception Local Answer :=
  { name := "apprenticeship"
    summary := "A worker on a contract for training and apprenticeship."
    basis := [alternation7]
    applies := fun _ l =>
      (l.relation == .apprenticeFirst || l.relation == .apprenticeLater) && l.sector == .usual
    outcome := fun _ _ =>
      .undetermined [apprenticeGap] }

/-- From 30 March 2022, a worker on a contract for training in alternation: sixty-five per cent of
the maximum working time in the first year and eighty-five per cent in the second, and no overtime
save the hours of article 35.3. -/
def alternance7 : Exception Local Answer :=
  { name := "training-in-alternation"
    summary := "A worker on a contract for training in alternation."
    basis := [alternation7, alternationShare7, alternationBar7, alternationNight7, disasters,
     minors19, night, daily19, extra, ordinary19, minorsExtra, layoffBan6, red6, pending, resolved]
    applies := fun _ l =>
      (l.relation == .alternanceFirst || l.relation == .alternanceSecond) && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal :=
            if l.relation == .alternanceFirst then
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 26, unit := .hour }, per := .week }]
                  [minors19, alternationShare7]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 26, unit := .hour }, per := .week }]
                  [night, alternationNight7, alternationShare7]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 26, unit := .hour }, per := .week }]
                  [daily19, alternationShare7]
            else
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [minors19, alternationShare7]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [night, alternationNight7, alternationShare7]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 34, unit := .hour }, per := .week }]
                  [daily19, alternationShare7]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned6 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [alternationBar7, disasters]
            else
              if l.relation == .alternanceFirst then
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 26, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, alternationShare7, alternationBar7]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 26, unit := .hour }, per := .week }]
                    [night, alternationNight7, alternationShare7, alternationBar7]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 26, unit := .hour }, per := .week }]
                    [daily19, alternationShare7, alternationBar7]
              else
                if l.age < 18 then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [minors19, minorsExtra, alternationShare7, alternationBar7]
                else if l.nightWorker then
                  .determined
                    [{ amount := { count := 8, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [night, alternationNight7, alternationShare7, alternationBar7]
                else
                  .determined
                    [{ amount := { count := 9, unit := .hour }, per := .day },
                      { amount := { count := 34, unit := .hour }, per := .week }]
                    [daily19, alternationShare7, alternationBar7] }
        [alternation7, alternationShare7, alternationBar7, extra, ordinary19] }

/-- From 30 March 2022, a worker on a contract for professional practice: no overtime save the hours
of article 35.3. -/
def trainee7 : Exception Local Answer :=
  { name := "professional-practice"
    summary := "A worker on a contract for professional practice."
    basis := [practiceRules7, practiceBar7, disasters, minors19, minorsExtra, night, daily19, extra,
     ordinary19, layoffBan6, red6, pending, resolved]
    applies := fun _ l => l.relation == .practice && l.sector == .usual
    outcome := fun _ l =>
      .determined
        { normal :=
            if l.age < 18 then
              .determined
                [{ amount := { count := 8, unit := .hour }, per := .day },
                  { amount := { count := 40, unit := .hour }, per := .week }]
                [minors19, ordinary19]
            else if l.nightWorker then
              .determined
                [{ amount := { count := 8, unit := .hour }, per := .day },
                  { amount := { count := 40, unit := .hour }, per := .week }]
                [night, ordinary19]
            else
              .determined
                [{ amount := { count := 9, unit := .hour }, per := .day },
                  { amount := { count := 40, unit := .hour }, per := .week }]
                [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            if adult l && l.emergency && !banned6 l then
              if l.measure == .earlier then .undetermined [earlierGap]
              else .noRule searches [practiceBar7, disasters]
            else
              if l.age < 18 then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 40, unit := .hour }, per := .week }]
                  [minors19, minorsExtra, practiceBar7, ordinary19]
              else if l.nightWorker then
                .determined
                  [{ amount := { count := 8, unit := .hour }, per := .day },
                    { amount := { count := 40, unit := .hour }, per := .week }]
                  [night, practiceBar7, ordinary19]
              else
                .determined
                  [{ amount := { count := 9, unit := .hour }, per := .day },
                    { amount := { count := 40, unit := .hour }, per := .week }]
                  [daily19, practiceBar7, ordinary19] }
        [practiceRules7, practiceBar7, extra, ordinary19] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff1 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule1, layoffBan1, daily, ordinary, extra]
    applies := fun _ l => banned1 l && plain1 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan1, daily, ordinary] }
        [layoffRule1, layoffBan1, daily, ordinary, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff2 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule1, layoffBan1, daily, ordinary, extra]
    applies := fun _ l => banned1 l && plain2 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan1, daily, ordinary] }
        [layoffRule1, layoffBan1, daily, ordinary, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff5 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule1, layoffBan1, daily19, ordinary19, extra]
    applies := fun _ l => banned1 l && plain5 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan1, daily19, ordinary19] }
        [layoffRule1, layoffBan1, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff6 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra]
    applies := fun _ l => banned6 l && plain5 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan6, daily19, ordinary19] }
        [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff7 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra]
    applies := fun _ l => banned6 l && plain7 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan6, daily19, ordinary19] }
        [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a measure of
article 47 under which no overtime may be worked. -/
def layoff8 : Exception Local Answer :=
  { name := "temporary-measure"
    summary := "A worker while the company applies a measure of article 47."
    basis := [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra]
    applies := fun _ l => banned6 l && plain8 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [layoffBan6, daily19, ordinary19] }
        [layoffRule6, layoffBan6, red6, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a procedure
that the tenth transitional provision leaves under the rules of its day. -/
def transitional1 : Exception Local Answer :=
  { name := "earlier-procedure"
    summary := "A worker while the company applies a procedure begun before 12 February 2012."
    basis := [pending, resolved, daily, ordinary, extra]
    applies := fun _ l => l.measure == .earlier && plain1 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum := .undetermined [earlierGap] }
        [pending, resolved, daily, ordinary, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a procedure
that the tenth transitional provision leaves under the rules of its day. -/
def transitional2 : Exception Local Answer :=
  { name := "earlier-procedure"
    summary := "A worker while the company applies a procedure begun before 12 February 2012."
    basis := [pending, resolved, daily, ordinary, extra]
    applies := fun _ l => l.measure == .earlier && plain2 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum := .undetermined [earlierGap] }
        [pending, resolved, daily, ordinary, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a procedure
that the tenth transitional provision leaves under the rules of its day. -/
def transitional5 : Exception Local Answer :=
  { name := "earlier-procedure"
    summary := "A worker while the company applies a procedure begun before 12 February 2012."
    basis := [pending, resolved, daily19, ordinary19, extra]
    applies := fun _ l => l.measure == .earlier && plain5 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum := .undetermined [earlierGap] }
        [pending, resolved, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a procedure
that the tenth transitional provision leaves under the rules of its day. -/
def transitional7 : Exception Local Answer :=
  { name := "earlier-procedure"
    summary := "A worker while the company applies a procedure begun before 12 February 2012."
    basis := [pending, resolved, daily19, ordinary19, extra]
    applies := fun _ l => l.measure == .earlier && plain7 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum := .undetermined [earlierGap] }
        [pending, resolved, daily19, ordinary19, extra] }

/-- A worker of 18 or over, by day, on an ordinary contract, while the company applies a procedure
that the tenth transitional provision leaves under the rules of its day. -/
def transitional8 : Exception Local Answer :=
  { name := "earlier-procedure"
    summary := "A worker while the company applies a procedure begun before 12 February 2012."
    basis := [pending, resolved, daily19, ordinary19, extra]
    applies := fun _ l => l.measure == .earlier && plain8 l && adult l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum := .undetermined [earlierGap] }
        [pending, resolved, daily19, ordinary19, extra] }

/-- A worker under eighteen on an ordinary contract: eight hours a day and no overtime. -/
def young1 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors, minorsExtra, ordinary, extra]
    applies := fun _ l => l.age < 18 && plain1 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors, minorsExtra, ordinary] }
        [minors, minorsExtra, ordinary, extra] }

/-- A night worker on an ordinary contract: eight hours a day on an average over fifteen days, and
no overtime. -/
def nocturnal1 : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary, extra]
    applies := fun _ l => l.nightWorker && plain1 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary] }
        [night, ordinary, extra] }

/-- A worker under eighteen on an ordinary contract: eight hours a day and no overtime. -/
def young2 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors, minorsExtra, ordinary, extra]
    applies := fun _ l => l.age < 18 && plain2 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors, minorsExtra, ordinary] }
        [minors, minorsExtra, ordinary, extra] }

/-- A night worker on an ordinary contract: eight hours a day on an average over fifteen days, and
no overtime. -/
def nocturnal2 : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary, extra]
    applies := fun _ l => l.nightWorker && plain2 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary] }
        [night, ordinary, extra] }

/-- A worker under eighteen on an ordinary contract: eight hours a day and no overtime. -/
def young5 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors19, minorsExtra, ordinary19, extra]
    applies := fun _ l => l.age < 18 && plain5 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, minorsExtra, ordinary19] }
        [minors19, minorsExtra, ordinary19, extra] }

/-- A night worker on an ordinary contract: eight hours a day on an average over fifteen days, and
no overtime. -/
def nocturnal5 : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary19, extra]
    applies := fun _ l => l.nightWorker && plain5 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19] }
        [night, ordinary19, extra] }

/-- A worker under eighteen on an ordinary contract: eight hours a day and no overtime. -/
def young7 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors19, minorsExtra, ordinary19, extra]
    applies := fun _ l => l.age < 18 && plain7 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, minorsExtra, ordinary19] }
        [minors19, minorsExtra, ordinary19, extra] }

/-- A night worker on an ordinary contract: eight hours a day on an average over fifteen days, and
no overtime. -/
def nocturnal7 : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary19, extra]
    applies := fun _ l => l.nightWorker && plain7 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19] }
        [night, ordinary19, extra] }

/-- A worker under eighteen on an ordinary contract: eight hours a day and no overtime. -/
def young8 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors19, minorsExtra, ordinary19, extra]
    applies := fun _ l => l.age < 18 && plain8 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [minors19, minorsExtra, ordinary19] }
        [minors19, minorsExtra, ordinary19, extra] }

/-- A night worker on an ordinary contract: eight hours a day on an average over fifteen days, and
no overtime. -/
def nocturnal8 : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary19, extra]
    applies := fun _ l => l.nightWorker && plain8 l
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum :=
            .determined
              [{ amount := { count := 8, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [night, ordinary19] }
        [night, ordinary19, extra] }

/-- Article 6.2 keeps workers under eighteen out of night work, so their own limits govern. -/
def youngOverNight : Precedence :=
  { prevails := "under-eighteen", over := "night-worker", basis := [minorsNight] }

/-- Until 12 March 2019, the general branch: a worker of 18 or over, by day, on an ordinary
contract, in no class of the exceptions. -/
def statute1 : Branch Local Answer :=
  { name := "statute"
    summary := "A worker of 18 or over, by day, on an ordinary contract and in no other class."
    basis := [ordinary, daily, extra]
    searched := searches
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum := .noRule searches [] }
        [ordinary, daily, extra] }

/-- From 13 March 2019, the general branch: a worker of 18 or over, by day, on an ordinary contract,
in no class of the exceptions. -/
def statute5 : Branch Local Answer :=
  { name := "statute"
    summary := "A worker of 18 or over, by day, on an ordinary contract and in no other class."
    basis := [ordinary19, daily19, extra]
    searched := searches
    outcome := fun _ _ =>
      .determined
        { normal :=
            .determined
              [{ amount := { count := 9, unit := .hour }, per := .day },
                { amount := { count := 40, unit := .hour }, per := .week }]
              [daily19, ordinary19]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary19]
          maximum := .noRule searches [] }
        [ordinary19, daily19, extra] }

/-- From 13 November 2015, the first day of the Workers' Statute in the mirror, to 25 February 2017.
-/
def version1 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 11, day := 13 },
                 stop := some { year := 2017, month := 2, day := 25 } }
    general := statute1
    exceptions := [service, justice, senior1, home1, prison1, sport1, show1, agent1, centre1, port1,
     detention1, residency1, firm1, byLaw1, apart1, risk1, part1, apprentice1, layoff1,
     transitional1, young1, nocturnal1]
    precedence := [youngOverNight] }

/-- From 26 February to 23 March 2017, while letter h) of article 2.1 is repealed. -/
def version2 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 2, day := 26 },
                 stop := some { year := 2017, month := 3, day := 23 } }
    general := statute1
    exceptions := [service, justice, senior2, home2, prison2, sport2, show2, agent2, centre2,
     detention2, residency2, firm2, byLaw2, apart2, risk2, part1, apprentice1, layoff2,
     transitional2, young2, nocturnal2]
    precedence := [youngOverNight] }

/-- From 24 March to 13 May 2017, with letter h) of article 2.1 as it was. -/
def version3 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 3, day := 24 },
                 stop := some { year := 2017, month := 5, day := 13 } }
    general := statute1
    exceptions := [service, justice, senior3, home3, prison3, sport3, show3, agent3, centre3, port3,
     detention3, residency3, firm3, byLaw3, apart1, risk1, part1, apprentice1, layoff1,
     transitional1, young1, nocturnal1]
    precedence := [youngOverNight] }

/-- From 14 May 2017, when letter h) of article 2.1 is repealed again, to 12 March 2019. -/
def version4 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 5, day := 14 },
                 stop := some { year := 2019, month := 3, day := 12 } }
    general := statute1
    exceptions := [service, justice, senior4, home4, prison4, sport4, show4, agent4, centre4,
     detention4, residency4, firm4, byLaw4, apart2, risk2, part1, apprentice1, layoff2,
     transitional2, young2, nocturnal2]
    precedence := [youngOverNight] }

/-- From 13 March 2019, when article 34.7 adds professional categories, to 30 December 2021. -/
def version5 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 3, day := 13 },
                 stop := some { year := 2021, month := 12, day := 30 } }
    general := statute5
    exceptions := [service, justice, senior4, home4, prison4, sport4, show4, agent4, centre4,
     detention4, residency4, firm4, byLaw4, apart5, category5, risk2, part5, apprentice5, layoff5,
     transitional5, young5, nocturnal5]
    precedence := [youngOverNight] }

/-- From 31 December 2021, when article 47.7 d) bars overtime while any measure of article 47 or 47
bis applies, to 29 March 2022. -/
def version6 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 12, day := 31 },
                 stop := some { year := 2022, month := 3, day := 29 } }
    general := statute5
    exceptions := [service, justice, senior4, home4, prison4, sport4, show4, agent4, centre4,
     detention4, residency4, firm4, byLaw4, apart5, category5, risk2, part6, apprentice6, layoff6,
     transitional5, young5, nocturnal5]
    precedence := [youngOverNight] }

/-- On 30 March 2022, when article 11 sets the contracts for training in alternation and for
professional practice. -/
def version7 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 3, day := 30 },
                 stop := some { year := 2022, month := 3, day := 30 } }
    general := statute5
    exceptions := [service, justice, senior4, home4, prison4, sport4, show4, agent4, centre4,
     detention4, residency4, firm4, byLaw4, apart5, category5, risk2, part6, apprentice7,
     alternance7, trainee7, layoff7, transitional7, young7, nocturnal7]
    precedence := [youngOverNight] }

/-- From 31 March 2022, when letter e) of article 2.1 names the artists in the performing,
audiovisual and musical arts and the technical and auxiliary staff they need. -/
def version8 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 3, day := 31 } }
    general := statute5
    exceptions := [service, justice, senior8, home8, prison8, sport8, agent8, centre8, detention8,
     residency8, firm8, byLaw8, stage8, performing8, crew8, apart8, category8, risk8, part6,
     apprentice7, alternance7, trainee7, layoff8, transitional8, young8, nocturnal8]
    precedence := [youngOverNight] }

/-- Spain's working-hours cell. The standard worker is 30, works by day on an ordinary
full-time contract, in no sector, work or category set apart, while the company applies no
measure of article 47, and on no hours against disasters. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun f _ =>
      { age := f.age, nightWorker := false, relation := .common, sector := .usual,
        measure := .regular, emergency := false }
    versions := [version1, version2, version3, version4, version5, version6, version7, version8] }

end OWL.World.ES.Cells.LaborWorkingHours
