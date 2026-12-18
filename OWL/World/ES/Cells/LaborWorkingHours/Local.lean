import OWL.Topics.Labor.WorkingHours.V1

/-!
# Spain's working hours: local facts

The worker's age, which the standard question gives; whether the worker is a night worker as
article 36.1 of the Workers' Statute defines one; the kind of contract or relation under which
the worker works; whether the Government may set the worker's sector, work or category apart;
whether the worker's company applies a measure of article 47; and whether the hours are worked
to prevent or repair disasters, as article 35.3 says.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

/-- The kind of contract or relation under which a person works: an ordinary contract of the
Workers' Statute, one of the contracts to which it gives limits of their own, a service that
article 1.3 a) leaves out of it, or one of the special employment relationships of article 2.1.
A value names a class only in the versions whose wording gives it; on other days the cell
answers for it as for an ordinary contract. -/
inductive Relation where
  /-- An ordinary full-time contract of the Statute, of none of the kinds below: the standard
  question's. -/
  | common
  /-- A part-time contract, for «un número de horas al día, a la semana, al mes o al año,
  inferior a la jornada de trabajo de un trabajador a tiempo completo comparable» (article
  12.1). -/
  | partTime
  /-- «El contrato para la formación y el aprendizaje» of article 11.2 as worded until 29 March
  2022, in its first year. -/
  | apprenticeFirst
  /-- The same contract, in its second or third year. -/
  | apprenticeLater
  /-- «El contrato de formación en alternancia» of article 11.2 as worded from 30 March 2022, in
  its first year. -/
  | alternanceFirst
  /-- The same contract, in its second year. -/
  | alternanceSecond
  /-- «El contrato formativo para la obtención de la práctica profesional adecuada al nivel de
  estudios» of article 11.3 as worded from 30 March 2022. -/
  | practice
  /-- «La relación de servicio de los funcionarios públicos», and that of the staff of the
  public sector regulated «por normas administrativas o estatutarias» (article 1.3 a)), save the
  officials of the next value. -/
  | civilServant
  /-- An official of the corps at the service of the Administración de Justicia that article
  470.1 of the Ley Orgánica 6/1985 names, from the Médicos Forenses to the Auxilio Judicial. -/
  | courtOfficial
  /-- «La del personal de alta dirección no incluido en el artículo 1.3.c)» (article 2.1 a)). -/
  | manager
  /-- «La del servicio del hogar familiar» (article 2.1 b)). -/
  | household
  /-- «La de los penados en las instituciones penitenciarias» (article 2.1 c)). -/
  | prisoner
  /-- «La de los deportistas profesionales» (article 2.1 d)). -/
  | athlete
  /-- «La de los artistas en espectáculos públicos» (article 2.1 e) as worded until 30 March
  2022). -/
  | artist
  /-- An artist who develops the activity «en las artes escénicas, audiovisuales y musicales»
  (article 2.1 e) as worded from 31 March 2022) and is not an artist in public shows. -/
  | performer
  /-- One of «las personas que realizan actividades técnicas o auxiliares necesarias para el
  desarrollo de dicha actividad» (article 2.1 e) as worded from 31 March 2022). -/
  | technician
  /-- «La de las personas que intervengan en operaciones mercantiles por cuenta de uno o más
  empresarios sin asumir el riesgo y ventura de aquellas» (article 2.1 f)). -/
  | intermediary
  /-- «La de los trabajadores con discapacidad que presten sus servicios en los centros especiales
  de empleo» (article 2.1 g)). -/
  | disabled
  /-- «La de los estibadores portuarios que presten servicio a través de entidades de puesta a
  disposición de trabajadores» to the companies licensed for the port service of cargo handling
  (article 2.1 h), as worded until 25 February 2017 and from 24 March to 13 May 2017). -/
  | docker
  /-- «La de los menores sometidos a la ejecución de medidas de internamiento para el
  cumplimiento de su responsabilidad penal» (article 2.1 i)). -/
  | detainee
  /-- «La de residencia para la formación de especialistas en Ciencias de la Salud» (article 2.1
  j)). -/
  | resident
  /-- «La de los abogados que prestan servicios en despachos de abogados, individuales o
  colectivos» (article 2.1 k)). -/
  | lawyer
  /-- «Cualquier otro trabajo que sea expresamente declarado como relación laboral de carácter
  especial por una ley» (article 2.1 l)). -/
  | declared
  deriving DecidableEq, Repr

/-- Whether the worker's sector, work or category is one for which the Government may extend or
limit the working time, under articles 34.7 and 36.1 of the Statute. -/
inductive Sector where
  /-- None: the standard question's. -/
  | usual
  /-- One of «aquellos sectores y trabajos que por sus peculiaridades así lo requieran» (article
  34.7). -/
  | apart
  /-- One of the «categorías profesionales» that article 34.7 adds from 13 March 2019, and of no
  sector or work set apart. -/
  | category
  /-- Night work «en ciertas actividades o por determinada categoría de trabajadores» for which
  article 36.1 lets the Government set additional limits, in no sector, work or category of
  article 34.7. -/
  | nightRisk
  deriving DecidableEq, Repr

/-- Whether the worker's company applies a measure of article 47 of the Statute, or from 31
December 2021 of its article 47 bis, and how. -/
inductive Measure where
  /-- No measure: the standard question's. -/
  | regular
  /-- The company is in a period in which it reduces working time under article 47 or, from 31
  December 2021, article 47 bis («Durante el periodo de reducción de jornada»), and the hours are
  not worked for force majeure. -/
  | reduction
  /-- The same, and the hours are worked for «fuerza mayor». -/
  | majeure
  /-- The company is in the period in which it applies a procedure of article 47 or, from 31
  December 2021, article 47 bis that suspends contracts and reduces no working time. -/
  | suspension
  /-- The company applies a procedure of regulation of employment for the suspension of
  contracts or the reduction of working time that was being processed on 12 February 2012, or
  was resolved and being applied on that day, which the Statute's tenth transitional provision
  leaves under the rules of its day. -/
  | earlier
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The worker's age in years, from the standard question. -/
  age : Nat
  /-- Whether the worker is a night worker: one who normally works at least three hours of the
  daily working time between ten at night and six in the morning, or who is expected to work at
  least a third of the yearly working time in those hours. -/
  nightWorker : Bool
  /-- The kind of contract or relation under which the person works. -/
  relation : Relation
  /-- Whether the Government may set the worker's sector, work or category apart. -/
  sector : Sector
  /-- Whether the worker's company applies a measure of article 47, and how. -/
  measure : Measure
  /-- Whether the hours are worked «para prevenir o reparar siniestros y otros daños
  extraordinarios y urgentes» (article 35.3). -/
  emergency : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborWorkingHours
