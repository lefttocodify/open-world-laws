import OWL.World.CU.Cells.GovOfficeEligibilityAge.Local

/-!
# Cuba's eligibility age for office: the encoding

Article 125 of the Constitution of 2019 makes the President of the Republic the head of state, and
article 127 asks the President to have reached thirty-five years of age. Article 207 asks a deputy
to the National Assembly to be over eighteen. The Assembly is the only chamber. The Ley Electoral,
in force from 13 July 2019, and the Ley No. 136/2020, in force from 24 December 2020, repeat these
ages.

Until 17 July 2025 article 127 also set an upper limit of sixty years to be elected President for a
first period. The reform in force from 18 July 2025 took it out of the Constitution, and the two
laws still print it, so what binds a person past sixty since then is left to a person.

When both offices fall vacant, article 131 has the President of the National Assembly take the
office in the interim. Whether that person must have reached thirty-five, or only the age of a
deputy, is left to a person too.
-/

namespace OWL.World.CU.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- Constitution, article 7: the Constitution is the supreme norm. -/
def c7 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-7", version := "2019-04-10"
    language := "es"
    quote := "La Constitución es la norma jurídica suprema del Estado. Todos están obligados a \
      cumplirla. Las disposiciones y actos de los órganos del Estado, sus directivos, \
      funcionarios y empleados, así como de las organizaciones, las entidades y los individuos \
      se ajustan a lo que esta dispone." }

/-- Constitution, article 103: the Assembly is the only body with legislative power. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 104: the Assembly is made up of deputies. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y \
      según el procedimiento que determina la ley." }

/-- Constitution, article 106: the President of the Assembly is one of its deputies. -/
def c106 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-106", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular, al constituirse para una nueva \
      legislatura, elige, de entre sus diputados, a su Presidente, al Vicepresidente \
      y al Secretario." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 127, first paragraph, as published in 2019: thirty-five years. -/
def c127 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-127", version := "2019-04-10"
    language := "es"
    quote := "Para ser Presidente de la República se requiere haber cumplido treinta y cinco \
      años de edad" }

/-- Constitution, article 127, second paragraph, as published in 2019: the limit of sixty. -/
def c127limit : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-127", version := "2019-04-10"
    language := "es"
    quote := "Se exige además tener hasta sesenta años de edad para ser elegido en este cargo en \
      un primer período." }

/-- Constitution, article 127, as the reform of 2025 words it: thirty-five years. -/
def c127reformed : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-127", version := "2025-07-18"
    language := "es"
    quote := "Para ser Presidente de la República se requiere haber cumplido treinta y cinco \
      años de edad" }

/-- Constitution, article 131, fourth paragraph: the interim holder of the office. -/
def c131 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-131", version := "2019-04-10"
    language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Constitution, article 207, first paragraph: the law may set further requirements. -/
def c207law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-207", version := "2019-04-10"
    language := "es"
    quote := "Tienen derecho a ser elegidos los ciudadanos cubanos, hombres y mujeres, que se \
      hallen en el pleno goce de sus derechos políticos y que cumplan con los demás requisitos \
      previstos en la ley." }

/-- Constitution, article 207, second paragraph: a deputy is over eighteen. -/
def c207 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-207", version := "2019-04-10"
    language := "es"
    quote := "Si la elección es para diputados a la Asamblea Nacional del Poder Popular deben, \
      además, ser mayores de dieciocho años de edad." }

/-- Ley Electoral of 2019, article 11 c): a deputy has reached eighteen. -/
def e11deputy : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "para diputado a la Asamblea Nacional del Poder Popular, tener cumplidos dieciocho \
      (18) años de edad" }

/-- Ley Electoral of 2019, article 11 d): the President of the Assembly is a deputy. -/
def e11assembly : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "para presidente, vicepresidente y secretario de la Asamblea Nacional del Poder \
      Popular, haber sido elegido previamente diputado a dicha asamblea" }

/-- Ley Electoral of 2019, article 11 f): the President has reached thirty-five. -/
def e11president : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "para presidente y vicepresidente de la República, haber sido elegido previamente \
      diputado a la Asamblea Nacional del Poder Popular, ser ciudadano cubano por nacimiento y \
      no tener otra ciudadanía, haber cumplido treinta y cinco (35) años de edad" }

/-- Ley Electoral of 2019, article 11 g): the limit of sixty. -/
def e11limit : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "para presidente de la República se exige, además, no haber ejercido este cargo por \
      dos períodos y tener hasta sesenta (60) años de edad para su primera elección" }

/-- Ley No. 136/2020, article 7: the President has reached thirty-five. -/
def p7 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-7", version := "2020-12-24"
    language := "es"
    quote := "Para ser Presidente de la República se requiere haber cumplido treinta y cinco \
      años de edad" }

/-- Ley No. 136/2020, article 7: the limit of sixty. -/
def p7limit : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-7", version := "2020-12-24"
    language := "es"
    quote := "tener hasta sesenta años de edad para ser elegido en este cargo en un primer \
      período" }

/-- Ley No. 136/2020, article 14.2: the interim holder of the office. -/
def p14 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-14", version := "2020-12-24"
    language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Ley de Reforma Constitucional of 2025, article 1: it takes the limit out of article 127. -/
def r1 : Cite :=
  { source := "CU", provision := "goc-2025-418-ex56/articulo-1", version := "2025-07-18"
    language := "es"
    quote := "Se suprime el párrafo segundo del Artículo 127 de la Constitución de la República, \
      el que queda redactado de la manera siguiente:" }

/-- A bar the text gives and the answer has no form for: past sixty, no first period. -/
def barred : Blocker :=
  .human c127limit "hasta sesenta años de edad"
    "The text gives the answer: a person past the limit of sixty years cannot be elected \
    President of the Republic for a first period, so there is no minimum age at which they may \
    be. The answer holds a minimum age and has no form for an upper limit. Core has no kind for \
    an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- Whether the limit of sixty that the two laws print still binds after the reform. -/
def limitAfterReform : Blocker :=
  .human p7limit "hasta sesenta años de edad"
    "Whether this limit still binds since the reform of 18 July 2025 took it out of article 127 \
    of the Constitution. The reform names neither this article nor article 11 g) of the Ley \
    Electoral, which print the limit too. The laws can be read to keep it, as a further \
    requirement that article 207 of the Constitution lets the law set, and then the person \
    cannot be elected for a first period at any age. Or the limit can be read to have ended with \
    the reform, since article 7 has every provision conform to the Constitution, whose article \
    127 now asks for thirty-five years and sets no upper limit, and then the minimum age is \
    thirty-five."

/-- What age is asked of the President of the National Assembly who takes the office in the
interim. -/
def interimAge : Blocker :=
  .human c131 "asume interinamente el cargo de Presidente de la República"
    "Whether the President of the National Assembly must have reached thirty-five to take the \
    office in the interim, or only eighteen. Thirty-five, since article 127 says what is asked to \
    be President of the Republic and makes no exception. Or eighteen, since this article gives \
    the office to whoever presides over the Assembly and states no age, article 106 has that \
    person elected from among the deputies, and article 207 asks a deputy to be over eighteen."

/-- The legislature has one chamber, so there is no upper one. -/
def single : Outcome Age :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- A person past sixty who would be elected President for a first period, under the Constitution
alone. -/
def pastSixty1 : Exception Local Answer :=
  { name := "past-sixty-first-period"
    summary := "A person past sixty who would be President for a first period."
    basis := [c125, c127limit, c207, c103, c104]
    applies := fun _ l => l.pastSixty && l.accession == .firstPeriod
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [barred]
          lowerChamber := .determined { years := 18 } [c207]
          upperChamber := single }
        [c125, c127limit, c207, c103, c104] }

/-- The same person, since the Ley Electoral. -/
def pastSixty2 : Exception Local Answer :=
  { name := "past-sixty-first-period"
    summary := "A person past sixty who would be President for a first period."
    basis := [c125, c127limit, e11limit, c207, e11deputy, c103, c104]
    applies := fun _ l => l.pastSixty && l.accession == .firstPeriod
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [barred]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127limit, e11limit, c207, e11deputy, c103, c104] }

/-- The same person, since the Ley No. 136/2020. -/
def pastSixty3 : Exception Local Answer :=
  { name := "past-sixty-first-period"
    summary := "A person past sixty who would be President for a first period."
    basis := [c125, c127limit, e11limit, p7limit, c207, e11deputy, c103, c104]
    applies := fun _ l => l.pastSixty && l.accession == .firstPeriod
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [barred]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127limit, e11limit, p7limit, c207, e11deputy, c103, c104] }

/-- The same person, since the reform took the limit out of the Constitution and not out of the
laws. -/
def pastSixty4 : Exception Local Answer :=
  { name := "past-sixty-first-period"
    summary := "A person past sixty who would be President for a first period."
    basis := [c125, c127reformed, r1, e11limit, p7limit, c207law, c7, c207, e11deputy, c103, c104]
    applies := fun _ l => l.pastSixty && l.accession == .firstPeriod
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [limitAfterReform]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127reformed, r1, e11limit, p7limit, c207law, c7, c207, e11deputy, c103, c104] }

/-- The President of the National Assembly who takes the office in the interim, under the
Constitution alone. -/
def interim1 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who takes the office in the interim."
    basis := [c125, c127, c131, c106, c207, c103, c104]
    applies := fun _ l => l.accession == .interim
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [interimAge]
          lowerChamber := .determined { years := 18 } [c207]
          upperChamber := single }
        [c125, c127, c131, c106, c207, c103, c104] }

/-- The President of the National Assembly who takes the office in the interim, since the
Ley Electoral. -/
def interim2 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who takes the office in the interim."
    basis := [c125, c127, c131, c106, e11president, e11assembly, c207, e11deputy, c103,
      c104]
    applies := fun _ l => l.accession == .interim
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [interimAge]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127, c131, c106, e11president, e11assembly, c207, e11deputy, c103,
          c104] }

/-- The President of the National Assembly who takes the office in the interim, since the
Ley No. 136/2020. -/
def interim3 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who takes the office in the interim."
    basis := [c125, c127, c131, c106, e11president, e11assembly, p7, p14, c207, e11deputy,
      c103, c104]
    applies := fun _ l => l.accession == .interim
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [interimAge]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127, c131, c106, e11president, e11assembly, p7, p14, c207, e11deputy,
          c103, c104] }

/-- The President of the National Assembly who takes the office in the interim, since the
reform of article 127. -/
def interim4 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who takes the office in the interim."
    basis := [c125, c127reformed, c131, c106, e11president, e11assembly, p7, p14, c207,
      e11deputy, c103, c104]
    applies := fun _ l => l.accession == .interim
    outcome := fun _ _ =>
      .determined
        { headOfState := .undetermined [interimAge]
          lowerChamber := .determined { years := 18 } [c207, e11deputy]
          upperChamber := single }
        [c125, c127reformed, c131, c106, e11president, e11assembly, p7, p14, c207,
          e11deputy, c103, c104] }

/-- From the Constitution's first day to the day before the Ley Electoral of 2019. -/
def beforeElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "president-and-deputies"
        summary := "The President of the Republic and the deputies to the National Assembly."
        basis := [c125, c127, c207, c103, c104]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 35 } [c125, c127]
              lowerChamber := .determined { years := 18 } [c207]
              upperChamber := single }
            [c125, c127, c207, c103, c104] }
    exceptions := [pastSixty1, interim1] }

/-- From the Ley Electoral of 2019 to the day before the Ley No. 136/2020. -/
def underElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "president-and-deputies"
        summary := "The President of the Republic and the deputies to the National Assembly."
        basis := [c125, c127, e11president, c207, e11deputy, c103, c104]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 35 } [c125, c127, e11president]
              lowerChamber := .determined { years := 18 } [c207, e11deputy]
              upperChamber := single }
            [c125, c127, e11president, c207, e11deputy, c103, c104] }
    exceptions := [pastSixty2, interim2] }

/-- From the Ley No. 136/2020 to the day before the reform of article 127. -/
def underLaw136 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 24 }
        stop := some { year := 2025, month := 7, day := 17 } }
    general :=
      { name := "president-and-deputies"
        summary := "The President of the Republic and the deputies to the National Assembly."
        basis := [c125, c127, e11president, p7, c207, e11deputy, c103, c104]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 35 } [c125, c127, e11president, p7]
              lowerChamber := .determined { years := 18 } [c207, e11deputy]
              upperChamber := single }
            [c125, c127, e11president, p7, c207, e11deputy, c103, c104] }
    exceptions := [pastSixty3, interim3] }

/-- Since the reform of article 127 of the Constitution. -/
def sinceReform : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 7, day := 18 } }
    general :=
      { name := "president-and-deputies"
        summary := "The President of the Republic and the deputies to the National Assembly."
        basis := [c125, c127reformed, e11president, p7, c207, e11deputy, c103, c104]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 35 } [c125, c127reformed, e11president, p7]
              lowerChamber := .determined { years := 18 } [c207, e11deputy]
              upperChamber := single }
            [c125, c127reformed, e11president, p7, c207, e11deputy, c103, c104] }
    exceptions := [pastSixty4, interim4] }

/-- Cuba's eligibility-age cell. The standard person is not past sixty, and would be elected
President for a first period. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { pastSixty := false, accession := .firstPeriod }
    versions := [beforeElectoralLaw, underElectoralLaw, underLaw136, sinceReform] }

end OWL.World.CU.Cells.GovOfficeEligibilityAge
