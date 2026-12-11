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

/-- Where the texts were searched for the most a worker may work, overtime included, and for
what. Declared with `abbrev`, so that the proofs that a branch and an answer rest on something see
through the name to the list. -/
abbrev searches : List String :=
  ["text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: duración \
    máxima, jornada máxima, máximo de horas, número máximo, horas extraordinarias, cuarenta y \
    ocho horas, horas semanales, horas diarias, tiempo de trabajo",
   "text mirror, ES at 9d06deb, boe-a-2015-11430, articles 6, 34, 35 and 36, every wording, read \
    in full"]

/-- A worker under eighteen: eight hours a day and no overtime. -/
def young : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A worker under 18."
    basis := [minors, minorsExtra, ordinary, extra]
    applies := fun _ l => l.age < 18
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

/-- A night worker: eight hours a day on an average over fifteen days, and no overtime. -/
def nocturnal : Exception Local Answer :=
  { name := "night-worker"
    summary := "A night worker, as article 36.1 defines one."
    basis := [night, nightDefined, nightTime, ordinary, extra]
    applies := fun _ l => l.nightWorker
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

/-- Article 6.2 keeps workers under eighteen out of night work, so their own limits govern. -/
def youngOverNight : Precedence :=
  { prevails := "under-eighteen", over := "night-worker", basis := [minorsNight] }

/-- Since 13 November 2015, the first day of the Workers' Statute in the mirror. -/
def sinceStatute : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 11, day := 13 } }
    general :=
      { name := "statute"
        summary := "Any worker of 18 or over who is not a night worker."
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
    exceptions := [young, nocturnal]
    precedence := [youngOverNight] }

/-- Spain's working-hours cell. The standard worker is 30 and works by day, so is no night
worker. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun f _ => { age := f.age, nightWorker := false }
    versions := [sinceStatute] }

end OWL.World.ES.Cells.LaborWorkingHours
