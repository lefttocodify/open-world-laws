import OWL.World.ES.Cells.LaborPensionAge.Local

/-!
# Spain's pension age: the encoding

The General Social Security Act of 2015 gives the retirement pension at 67, or at 65 to a person
who has paid in for 38 years and 6 months, counting whole years and months, and after fifteen
years paid in at least. Its seventh transitional provision applies those ages and that period
year by year from 2013 to 2027: in each year 65 for a period paid in that rises from 35 years and
3 months to 38 years and 6 months, and for a shorter period an age that rises from 65 years and 1
month to 67. A person who has paid in for 39 whole years or more by 65 reaches every year's period
at 65, so the age is 65, the same for men and women. For a shorter career the age turns on the
year in which it is reached, and the cell leaves that working out to a person. A royal decree may
lower the age for some groups of workers, or reduce it for some disabilities, and the fourth
transitional provision keeps an earlier law for some people; the mirror holds none of those
texts.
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

/-- The age for a career shorter than the table's period at 65, which the cell does not work
out. -/
def working : Blocker :=
  .human gradual "en los términos que resultan del siguiente cuadro"
    "The age is the first at which the period paid in reaches the table's period for the year in \
    which that age is reached, or at which the person reaches the table's age for that year, \
    whichever comes first, and never before fifteen years are paid in. The lint lets the cell \
    write no such working out."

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

/-- A career that reaches 38 whole years or fewer by 65, short of the 38 years and 6 months
that every row of the table finds enough for 65: the age turns on the year it is reached. -/
def shorter : Exception Local Answer :=
  { name := "shorter-career"
    summary := "A person who has paid in for fewer than 38 years and 6 months by the age of 65."
    basis := [entitled, counting, fifteen, gradual, table]
    applies := fun _ l => 65 - l.careerStart ≤ 38
    outcome := fun _ _ =>
      .determined { men := .undetermined [working], women := .undetermined [working] }
        [entitled, counting, fifteen, gradual, table] }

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
    exceptions := [shorter, arduousIn2016, disabilityIn2016, earlierIn2016] }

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

/-- From 1 January 2022, when article 206.1 takes new words and the disability moves to article
206 bis. -/
def from2022 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 1, day := 1 } }
    general := statute
    exceptions := [shorter, arduousIn2022, disabilityIn2022, earlierIn2022] }

/-- Spain's pension-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2016, month := 1, day := 2 } }
    Local := Local
    fromStandard := fun f _ =>
      { born := f.born, careerStart := f.careerStart, arduous := false, disability := false,
        earlierLaw := false }
    versions := [from2016, from2022] }

end OWL.World.ES.Cells.LaborPensionAge
