import OWL.World.ES.Cells.LaborMinimumWage.Local

/-!
# Spain's minimum wage: the encoding

Article 27.1 of the Workers' Statute has the Government fix the salario mínimo interprofesional
every year. From 13 November 2015 to 19 February 2026 the royal decrees that fixed it are not in
the text mirror, so the answer is a gap. Real Decreto 126/2026 fixes it from 20 February 2026 for
the rest of 2026, at 1 221 euros a month, or 40,70 euros a day where the salary is fixed by days;
Real Decreto 1013/2026 fixes it for 2027, at 1 286 euros a month, or 42,87 euros a day. Each
decree also sets a figure per legal working day for fixed-term contracts whose services to one
company do not exceed 120 days, and one per hour for domestic employees who work by the hour and
live out. From 1 January 2028 no decree in the mirror fixes it, and the answer is left to the
Government.
-/

namespace OWL.World.ES.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- Workers' Statute, article 27.1, from 13 November 2015: the Government fixes it every year. -/
def fixes : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-27", version := "2015-11-13"
    language := "es"
    quote := "El Gobierno fijará, previa consulta con las organizaciones sindicales y asociaciones \
      empresariales más representativas, anualmente, el salario mínimo interprofesional" }

/-- Workers' Statute, article 27.1, in the wording of 2 March 2023: the same words. -/
def fixes2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-27", version := "2023-03-02"
    language := "es"
    quote := "El Gobierno fijará, previa consulta con las organizaciones sindicales y asociaciones \
      empresariales más representativas, anualmente, el salario mínimo interprofesional" }

/-- Real Decreto 126/2026, article 1: 40,70 euros a day or 1 221 euros a month. -/
def rate2026 : Cite :=
  { source := "ES", provision := "boe-a-2026-3815/articulo-1", version := "2026-02-20"
    language := "es"
    quote := "El salario mínimo para cualesquiera actividades en la agricultura, en la industria y \
      en los servicios, sin distinción de sexo ni edad de las personas trabajadoras, queda fijado \
      en 40,70 euros/día o 1 221 euros/mes, según el salario esté fijado por días o por meses." }

/-- Real Decreto 126/2026, article 1: the daily figure leaves out Sundays and holidays. -/
def daily2026 : Cite :=
  { source := "ES", provision := "boe-a-2026-3815/articulo-1", version := "2026-02-20"
    language := "es"
    quote := "Este salario se entiende referido a la jornada legal de trabajo en cada actividad, \
      sin incluir en el caso del salario diario la parte proporcional de los domingos y festivos." }

/-- Real Decreto 126/2026, article 4.1: fixed-term contracts of up to 120 days with one company. -/
def short2026 : Cite :=
  { source := "ES", provision := "boe-a-2026-3815/articulo-4", version := "2026-02-20"
    language := "es"
    quote := "Las personas trabajadoras con contratos de trabajo de duración determinada cuyos \
      servicios a una misma empresa no excedan de ciento veinte días percibirán, conjuntamente con \
      el salario mínimo a que se refiere el artículo 1, la parte proporcional de la retribución de \
      los domingos y festivos, así como de las dos gratificaciones extraordinarias a que, como \
      mínimo, tiene derecho toda persona trabajadora, correspondientes al salario de treinta días \
      en cada una de ellas, sin que la cuantía del salario profesional pueda resultar inferior a \
      57,82 euros por jornada legal en la actividad." }

/-- Real Decreto 126/2026, article 4.2: domestic employees who work by the hour and live out. -/
def domestic2026 : Cite :=
  { source := "ES", provision := "boe-a-2026-3815/articulo-4", version := "2026-02-20"
    language := "es"
    quote := "De acuerdo con el artículo 8.5 del Real Decreto 1620/2011, de 14 de noviembre, por \
      el que se regula la relación laboral de carácter especial del servicio del hogar familiar, \
      que toma como referencia para la determinación del salario mínimo de las empleadas y \
      empleados de hogar que trabajen por horas, en régimen externo, el fijado para las personas \
      trabajadoras con contratos de trabajo de duración determinada cuyos servicios a una misma \
      empresa no exceda de ciento veinte días, y que incluye todos los conceptos retributivos, el \
      salario mínimo de dichas empleadas y empleados de hogar será de 9,55 euros por hora \
      efectivamente trabajada." }

/-- Real Decreto 126/2026, final provision 3: effects for 2026. -/
def effects2026 : Cite :=
  { source := "ES", provision := "boe-a-2026-3815/disposicion-final-tercera"
    version := "2026-02-20", language := "es"
    quote := "surtirá efectos durante el período comprendido entre el 1 de enero y el 31 de \
      diciembre de 2026" }

/-- Real Decreto 1013/2026, article 1: 42,87 euros a day or 1 286 euros a month for 2027. -/
def rate2027 : Cite :=
  { source := "ES", provision := "boe-a-2026-24189/articulo-1", version := "2027-01-01"
    language := "es"
    quote := "El salario mínimo para cualesquiera actividades en la agricultura, en la industria y \
      en los servicios, sin distinción de sexo ni edad de las personas trabajadoras, queda fijado \
      para 2027 en 42,87 euros/día o 1 286 euros/mes, según el salario esté fijado por días o por \
      meses." }

/-- Real Decreto 1013/2026, article 1: the daily figure leaves out Sundays and holidays. -/
def daily2027 : Cite :=
  { source := "ES", provision := "boe-a-2026-24189/articulo-1", version := "2027-01-01"
    language := "es"
    quote := "Este salario se entiende referido a la jornada legal de trabajo en cada actividad, \
      sin incluir en el caso del salario diario la parte proporcional de los domingos y festivos." }

/-- Real Decreto 1013/2026, article 4.1: fixed-term contracts of up to 120 days with one company. -/
def short2027 : Cite :=
  { source := "ES", provision := "boe-a-2026-24189/articulo-4", version := "2027-01-01"
    language := "es"
    quote := "Las personas trabajadoras con contratos de trabajo de duración determinada cuyos \
      servicios a una misma empresa no excedan de ciento veinte días percibirán, conjuntamente con \
      el salario mínimo a que se refiere el artículo 1, la parte proporcional de la retribución de \
      los domingos y festivos, así como de las dos gratificaciones extraordinarias a que, como \
      mínimo, tiene derecho toda persona trabajadora, correspondientes al salario de treinta días \
      en cada una de ellas, sin que la cuantía del salario profesional para 2027 pueda resultar \
      inferior a 60,88 euros por jornada legal en la actividad." }

/-- Real Decreto 1013/2026, article 4.2: domestic employees who work by the hour and live out. -/
def domestic2027 : Cite :=
  { source := "ES", provision := "boe-a-2026-24189/articulo-4", version := "2027-01-01"
    language := "es"
    quote := "De acuerdo con el artículo 8.5 del Real Decreto 1620/2011, de 14 de noviembre, por \
      el que se regula la relación laboral de carácter especial del servicio del hogar familiar, \
      que toma como referencia para la determinación del salario mínimo de las empleadas y \
      empleados de hogar que trabajen por horas, en régimen externo, el fijado para las personas \
      trabajadoras con contratos de trabajo de duración determinada cuyos servicios a una misma \
      empresa no exceda de ciento veinte días, y que incluye todos los conceptos retributivos, el \
      salario mínimo de dichas empleadas y empleados de hogar será para 2027 de 10,06 euros por \
      hora efectivamente trabajada." }

/-- Real Decreto 1013/2026, final provision 3: effects for 2027 alone. -/
def effects2027 : Cite :=
  { source := "ES", provision := "boe-a-2026-24189/disposicion-final-tercera"
    version := "2027-01-01", language := "es"
    quote := "surtirá efectos durante el período comprendido entre el 1 de enero y el 31 de \
      diciembre de 2027" }

/-- The royal decrees that fixed the minimum wage before 20 February 2026 are not in the mirror. -/
def earlier : Blocker :=
  .gap "the Real Decretos by which the Government fixed the salario mínimo interprofesional, \
    under article 27.1 of the Workers' Statute, for each day from 13 November 2015 to 19 February \
    2026, which the text mirror does not hold"

/-- 2026, a salary fixed by days: 40,70 euros a day. -/
def byDays2026 : Exception Local Answer :=
  { name := "by-days"
    summary := "The salary is fixed by days."
    basis := [rate2026, daily2026]
    applies := fun _ l => l.byDays
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 4070, currency := "EUR" }, per := .day } }
        [rate2026, daily2026] }

/-- 2026, a fixed-term contract whose services to one company do not exceed 120 days: 57,82 euros
per legal working day. -/
def shortContract2026 : Exception Local Answer :=
  { name := "short-contract"
    summary := "A fixed-term contract whose services to the same company do not exceed 120 days."
    basis := [short2026]
    applies := fun _ l => l.shortContract
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 5782, currency := "EUR" }, per := .day } }
        [short2026] }

/-- 2026, a domestic employee who works by the hour and lives out: 9,55 euros an hour. -/
def hourlyDomestic2026 : Exception Local Answer :=
  { name := "hourly-domestic"
    summary := "A domestic employee who works by the hour and lives out."
    basis := [domestic2026]
    applies := fun _ l => l.hourlyDomestic
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 955, currency := "EUR" }, per := .hour } }
        [domestic2026] }

/-- 2026: article 4.1 gives the short contract the article 1 figure together with its own parts,
so its figure prevails over the daily one. -/
def shortOverDays2026 : Precedence :=
  { prevails := "short-contract", over := "by-days", basis := [short2026] }

/-- 2026: article 4.2 fixes the hourly minimum of a domestic employee who works by the hour and
lives out with no condition on how the salary is fixed, so its figure prevails over the daily
one. -/
def domesticOverDays2026 : Precedence :=
  { prevails := "hourly-domestic", over := "by-days", basis := [domestic2026] }

/-- 2027, a salary fixed by days: 42,87 euros a day. -/
def byDays2027 : Exception Local Answer :=
  { name := "by-days"
    summary := "The salary is fixed by days."
    basis := [rate2027, daily2027]
    applies := fun _ l => l.byDays
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 4287, currency := "EUR" }, per := .day } }
        [rate2027, daily2027] }

/-- 2027, a fixed-term contract whose services to one company do not exceed 120 days: 60,88 euros
per legal working day. -/
def shortContract2027 : Exception Local Answer :=
  { name := "short-contract"
    summary := "A fixed-term contract whose services to the same company do not exceed 120 days."
    basis := [short2027]
    applies := fun _ l => l.shortContract
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 6088, currency := "EUR" }, per := .day } }
        [short2027] }

/-- 2027, a domestic employee who works by the hour and lives out: 10,06 euros an hour. -/
def hourlyDomestic2027 : Exception Local Answer :=
  { name := "hourly-domestic"
    summary := "A domestic employee who works by the hour and lives out."
    basis := [domestic2027]
    applies := fun _ l => l.hourlyDomestic
    outcome := fun _ _ =>
      .determined { rate := { amount := { minor := 1006, currency := "EUR" }, per := .hour } }
        [domestic2027] }

/-- 2027: article 4.1 gives the short contract the article 1 figure together with its own parts,
so its figure prevails over the daily one. -/
def shortOverDays2027 : Precedence :=
  { prevails := "short-contract", over := "by-days", basis := [short2027] }

/-- 2027: article 4.2 fixes the hourly minimum of a domestic employee who works by the hour and
lives out with no condition on how the salary is fixed, so its figure prevails over the daily
one. -/
def domesticOverDays2027 : Precedence :=
  { prevails := "hourly-domestic", over := "by-days", basis := [domestic2027] }

/-- Before Real Decreto 126/2026: the decrees then in force are not in the mirror. -/
def since2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 11, day := 13 },
                 stop := some { year := 2026, month := 2, day := 19 } }
    general :=
      { name := "earlier-decrees"
        summary := "Any worker, before Real Decreto 126/2026."
        basis := [fixes]
        outcome := fun _ _ => .undetermined [earlier] } }

/-- Real Decreto 126/2026, from 20 February to 31 December 2026. -/
def in2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 2, day := 20 },
                 stop := some { year := 2026, month := 12, day := 31 } }
    general :=
      { name := "by-months"
        summary := "Any worker whose salary is fixed by months."
        basis := [rate2026, effects2026]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 122100, currency := "EUR" }, per := .month } }
            [rate2026] }
    exceptions := [byDays2026, shortContract2026, hourlyDomestic2026]
    precedence := [shortOverDays2026, domesticOverDays2026] }

/-- Real Decreto 1013/2026, from 1 January to 31 December 2027. -/
def in2027 : Rule Local Answer :=
  { inForce := { start := { year := 2027, month := 1, day := 1 },
                 stop := some { year := 2027, month := 12, day := 31 } }
    general :=
      { name := "by-months"
        summary := "Any worker whose salary is fixed by months."
        basis := [rate2027, effects2027]
        outcome := fun _ _ =>
          .determined
            { rate := { amount := { minor := 128600, currency := "EUR" }, per := .month } }
            [rate2027] }
    exceptions := [byDays2027, shortContract2027, hourlyDomestic2027]
    precedence := [shortOverDays2027, domesticOverDays2027] }

/-- From 1 January 2028: no decree in the mirror fixes the minimum wage, which article 27.1 leaves
to the Government. -/
def since2028 : Rule Local Answer :=
  { inForce := { start := { year := 2028, month := 1, day := 1 } }
    general :=
      { name := "left-to-government"
        summary := "Any worker, after the year Real Decreto 1013/2026 fixes."
        basis := [fixes2023, effects2027]
        outcome := fun _ _ => .delegated (.body .cabinet) [fixes2023] } }

/-- Spain's minimum-wage cell. The standard worker's salary is fixed by months, and the worker is
in neither class that article 4 of each decree sets apart. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => { byDays := false, shortContract := false, hourlyDomestic := false }
    versions := [since2015, in2026, in2027, since2028] }

end OWL.World.ES.Cells.LaborMinimumWage
