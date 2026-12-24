import OWL.World.CU.Cells.CivicCitizenshipByBirth.Local

/-!
# Cuba's citizenship by birth: the encoding

The cell covers from 1 January 2018, the first day of Decreto-Ley 352/2017, in three versions:

- Until 9 April 2019, Decreto-Ley 352: the child born abroad to a Cuban mother or father acquires
  citizenship by birth on application. What birth in Cuba gave waits for the Constitution of 1976,
  which the text mirror does not hold.
- From 10 April 2019, article 34 of the Constitution as well: birth in Cuba gives citizenship on a
  condition about the parents' service and residence.
- From 1 November 2026, Ley 172/2024, the Ley de Ciudadanía, which repeals the decree-law: the same
  answers, with the requirements for the children of foreigners who are not residents.

Four cases get another answer, each an exception on the fact `family`, whose values exclude one
another: the children of foreigners in the service of their government or of an international
organisation; until 31 October 2026, those of foreigners who are not permanent residents; those of
a parent who lost Cuban citizenship; and, until 31 October 2026, those whose application is
archived for acts against the State.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- Decreto-Ley 352/2017, article 1: the right of those born abroad to a Cuban parent. -/
def d1 : Cite :=
  { source := "CU", provision := "goc-2017-908-ex63/articulo-1", version := "2018-01-01"
    language := "es"
    quote := "ARTÍCULO 1. El derecho constitucional sobre la adquisición de la ciudadanía cubana \
      de los nacidos en el extranjero de padre o madre cubanos solo puede ser limitado por las \
      causas a que se refiere esta norma." }

/-- Decreto-Ley 352/2017, article 4: the parents apply for a child under age. -/
def d4 : Cite :=
  { source := "CU", provision := "goc-2017-908-ex63/articulo-4", version := "2018-01-01"
    language := "es"
    quote := "ARTÍCULO 4. La solicitud de adquisición de la ciudadanía cubana por nacimiento de \
      menores de edad o declarados incapaces se tramita, debidamente autorizada, por los padres o \
      sus representantes legales." }

/-- Decreto-Ley 352/2017, second special provision: the application is archived. -/
def archive : Cite :=
  { source := "CU", provision := "goc-2017-908-ex63/disposicion-especial-segunda"
    version := "2018-01-01", language := "es"
    quote := "SEGUNDA: Cuando el interesado, el padre o madre cubanos o representantes legales de \
      los menores de edad comprendidos en el presente Decreto-Ley, hayan cometido hechos o \
      realizado acciones contra los fundamentos políticos, sociales y económicos del Estado \
      cubano, se archiva el expediente iniciado y se notifica al solicitante." }

/-- Constitution, article 34 a): birth in Cuba. -/
def c34a : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-34", version := "2019-04-10"
    language := "es"
    quote := "a) los nacidos en el territorio nacional, con excepción de los hijos de extranjeros \
      que se encuentren al servicio de su gobierno o de organismos internacionales. La ley \
      establece los requisitos y las formalidades para el caso de los hijos de los extranjeros no \
      residentes permanentes en el país;" }

/-- Constitution, article 34 c): birth abroad to a Cuban parent. -/
def c34c : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-34", version := "2019-04-10"
    language := "es"
    quote := "c) los nacidos en el extranjero de padre o madre cubanos, previo cumplimiento de los \
      requisitos y las formalidades que la ley señala;" }

/-- Constitution, article 34 d): birth abroad to a parent who has lost Cuban citizenship. -/
def c34d : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-34", version := "2019-04-10"
    language := "es"
    quote := "d) los nacidos fuera del territorio nacional de padre o madre cubanos por nacimiento \
      que hayan perdido la ciudadanía cubana, siempre que la reclamen en la forma que señala la \
      ley." }

/-- Ley 172/2024, article 2.2 a) and b): birth in Cuba. -/
def l2soil : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-2", version := "2026-11-01"
    language := "es"
    quote := "a) Los nacidos en el territorio nacional, con excepción de los hijos e hijas de \
      extranjeros que se encuentren al servicio de su gobierno o de organismos internacionales; b) \
      los nacidos en el territorio nacional, hijos e hijas de extranjeros no residentes \
      permanentes en el país;" }

/-- Ley 172/2024, article 2.2 d): birth abroad to a Cuban parent. -/
def l2abroad : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-2", version := "2026-11-01"
    language := "es"
    quote := "d) los nacidos en el extranjero de padre o madre cubanos;" }

/-- Ley 172/2024, article 2.2 e): birth abroad to a parent who has lost Cuban citizenship. -/
def l2former : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-2", version := "2026-11-01"
    language := "es"
    quote := "e) los nacidos fuera del territorio nacional de padre o madre cubanos que hayan \
      perdido la ciudadanía cubana, siempre que la reclamen." }

/-- Ley 172/2024, article 11: who is in the service of a foreign government. -/
def l11 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-11", version := "2026-11-01"
    language := "es"
    quote := "se consideran extranjeros al servicio de su Gobierno aquellos acreditados por la \
      autoridad correspondiente de un Estado para cumplir una misión diplomática, militar, \
      política o administrativa en la República de Cuba y a los familiares que los acompañan" }

/-- Ley 172/2024, article 12: who is in the service of an international organisation. -/
def l12 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-12", version := "2026-11-01"
    language := "es"
    quote := "Artículo 12. Se consideran extranjeros al servicio de organismos internacionales los \
      acreditados por el organismo correspondiente de la Organización de Naciones Unidas, o del \
      organismo internacional de que se trate, para cumplir una misión en el territorio nacional, \
      así como a los familiares que los acompañan" }

/-- Ley 172/2024, article 28.1: the requirements of citizenship by birth in Cuba. -/
def l28birth : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-28", version := "2026-11-01"
    language := "es"
    quote := "Artículo 28.1. Son requisitos para la adquisición de la ciudadanía cubana por \
      nacimiento: a) Nacer en el territorio nacional, con excepción de los hijos e hijas de \
      extranjeros que se encuentren al servicio de su gobierno o de organismos internacionales; e \
      b) inscribir el nacimiento en el Registro Civil de la República de Cuba." }

/-- Ley 172/2024, article 28.2: what is asked besides of the children of non-residents. -/
def l28stay : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-28", version := "2026-11-01"
    language := "es"
    quote := "2. En el caso de los hijos e hijas de extranjeros no residentes, se requiere, \
      además: a) Que los padres o madres, según corresponda, permanezcan de forma regular en el \
      territorio nacional; b) que los padres o madres, según corresponda, posean los documentos de \
      identidad y viaje actualizados; y c) que los padres o madres, según corresponda, hayan \
      permanecido en el territorio nacional como mínimo por un período de ciento ochenta días \
      naturales ininterrumpidos antes del nacimiento del menor." }

/-- Ley 172/2024, article 30 a) and b): the requirements for those born abroad. -/
def l30 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-30", version := "2026-11-01"
    language := "es"
    quote := "Artículo 30. Son requisitos para la adquisición de la ciudadanía cubana por \
      nacimiento de los nacidos en el extranjero, los siguientes: a) Estar inscripto el nacimiento \
      en el Registro Civil de la República de Cuba; b) ser hijo de padres o madres ciudadanos \
      cubanos nacidos en Cuba;" }

/-- Ley 172/2024, article 33: the parents apply for their child born abroad. -/
def l33 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-33", version := "2026-11-01"
    language := "es"
    quote := "Artículo 33. Los padres o representantes legales designados de hijos e hijas de \
      ciudadanos cubanos nacidos en el extranjero, para interesar la ciudadanía cubana de sus \
      hijos o representados cumplen las formalidades siguientes:" }

/-- Ley 172/2024, article 34: the children of those who ceased to be Cuban apply once of age. -/
def l34 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-34", version := "2026-11-01"
    language := "es"
    quote := "Artículo 34. Los hijos e hijas de padres o madres cubanos nacidos en Cuba que hayan \
      obtenido la aceptación de la renuncia, perdido o privado de la ciudadanía cubana, pueden \
      solicitar la adquisición de esta cuando arriben a la mayoría de edad, siempre que cumplan \
      con las formalidades siguientes:" }

/-- Ley 172/2024, article 34 d): the residence asked of them. -/
def l34stay : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-34", version := "2026-11-01"
    language := "es"
    quote := "d) acreditar que residen de forma efectiva en el territorio nacional, durante un \
      término de tres años consecutivos o más anteriores a la fecha de la solicitud." }

/-- The Constitution of 1976, for the days before that of 2019. -/
def old : Blocker :=
  .gap "the Constitución de la República de Cuba of 24 February 1976, as the reforms of 1978, 1992 \
    and 2002 left it, which the first final provision of the Constitution of 2019 repeals, and \
    which the text mirror does not hold: who was Cuban by birth, from 1 January 2018 to 9 April \
    2019, among those born in Cuba and those born abroad to a parent who had lost Cuban \
    citizenship"

/-- The Decreto 358 of 1944, for the same days. -/
def oldDecree : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 1 January 2018 to 9 April \
    2019, and which the text mirror does not hold: what it asked of those born in Cuba and of \
    those born abroad to a parent who had lost Cuban citizenship"

/-- The Decreto 358 of 1944, for the children of foreigners who are not permanent residents. -/
def decreeSoil : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 10 April 2019 to 31 \
    October 2026, and which the text mirror does not hold: the requirements that article 34 a) of \
    the Constitution leaves to the law for the children, born in Cuba, of foreigners who are not \
    permanent residents"

/-- The Decreto 358 of 1944, for the claim of the child of a parent who lost citizenship. -/
def decreeClaim : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 10 April 2019 to 31 \
    October 2026, and which the text mirror does not hold: the form in which article 34 d) of the \
    Constitution has the child, born abroad, of a parent who lost Cuban citizenship claim it"

/-- Until 9 April 2019, the child of a parent who had lost Cuban citizenship. Decreto-Ley 352 is
about the children of a Cuban parent, so nothing read answers for this child. -/
def former2018 : Exception Local Answer :=
  { name := "former-citizen-parent"
    summary := "A child born abroad whose only parent who was ever Cuban, by birth, has lost that \
      citizenship, before the Constitution of 2019."
    basis := [d1]
    applies := fun _ l => l.family == .former
    outcome := fun _ _ => .undetermined [old, oldDecree] }

/-- Until 9 April 2019, an application that is archived for acts against the State. -/
def opposed2018 : Exception Local Answer :=
  { name := "archived-application"
    summary := "A child born abroad to a Cuban parent, where the child, that parent or the legal \
      representative acted against the foundations of the State, before the Constitution of 2019."
    basis := [d1, archive]
    applies := fun _ l => l.family == .opposed
    outcome := fun _ _ =>
      .determined
        { soil := .undetermined [old, oldDecree]
          throughMother := .determined false [archive]
          throughFather := .determined false [archive] }
        [d1, archive] }

/-- From 1 January 2018 to 9 April 2019: Decreto-Ley 352/2017, before the Constitution of 2019. -/
def from2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 1, day := 1 },
                 stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "decree-law-352"
        summary := "Any other child, before the Constitution of 2019."
        basis := [d1, d4]
        outcome := fun _ _ =>
          .determined
            { soil := .undetermined [old, oldDecree]
              throughMother := .determined true [d1, d4]
              throughFather := .determined true [d1, d4] }
            [d1, d4] }
    exceptions := [former2018, opposed2018] }

/-- From 10 April 2019 to 31 October 2026, the child of foreigners in the service of their
government or of an international organisation gets nothing from birth in Cuba. -/
def service2019 : Exception Local Answer :=
  { name := "foreign-service"
    summary := "A child born in Cuba to foreigners in the service of their government or of an \
      international organisation, under article 34 a) of the Constitution."
    basis := [c34a, c34c, d1, d4]
    applies := fun _ l => l.family == .service
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [c34a]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, c34c, d1, d4] }

/-- From 10 April 2019 to 31 October 2026, what the law asked of the child of foreigners who are
not permanent residents waits for the Decreto 358 of 1944. -/
def nonresident2019 : Exception Local Answer :=
  { name := "non-permanent-residents"
    summary := "A child born in Cuba to foreigners who are not permanent residents, nor in the \
      service of their government or of an international organisation."
    basis := [c34a, c34c, d1, d4]
    applies := fun _ l => l.family == .nonresident
    outcome := fun _ _ =>
      .determined
        { soil := .undetermined [decreeSoil]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, c34c, d1, d4] }

/-- From 10 April 2019 to 31 October 2026, the form of the claim waits for the Decreto 358 of
1944. -/
def former2019 : Exception Local Answer :=
  { name := "former-citizen-parent"
    summary := "A child born abroad whose only parent who was ever Cuban, by birth, has lost that \
      citizenship, under article 34 d) of the Constitution."
    basis := [c34a, c34d]
    applies := fun _ l => l.family == .former
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .undetermined [decreeClaim]
          throughFather := .undetermined [decreeClaim] }
        [c34a, c34d] }

/-- From 10 April 2019 to 31 October 2026, an application that is archived for acts against the
State. -/
def opposed2019 : Exception Local Answer :=
  { name := "archived-application"
    summary := "A child born abroad to a Cuban parent, where the child, that parent or the legal \
      representative acted against the foundations of the State."
    basis := [c34a, c34c, d1, archive]
    applies := fun _ l => l.family == .opposed
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .determined false [c34c, archive]
          throughFather := .determined false [c34c, archive] }
        [c34a, c34c, d1, archive] }

/-- From 10 April 2019 to 31 October 2026: article 34 of the Constitution, with Decreto-Ley
352/2017 for those born abroad. -/
def from2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "constitution-of-2019"
        summary := "Any other child, under article 34 of the Constitution and Decreto-Ley 352."
        basis := [c34a, c34c, d1, d4]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [c34a]
              throughMother := .determined true [c34c, d1, d4]
              throughFather := .determined true [c34c, d1, d4] }
            [c34a, c34c, d1, d4] }
    exceptions := [service2019, nonresident2019, former2019, opposed2019] }

/-- From 1 November 2026, the child of foreigners in the service of their government or of an
international organisation gets nothing from birth in Cuba. -/
def service2026 : Exception Local Answer :=
  { name := "foreign-service"
    summary := "A child born in Cuba to foreigners in the service of their government or of an \
      international organisation, under Ley 172/2024."
    basis := [c34a, c34c, l2soil, l2abroad, l11, l12, l28birth, l30, l33]
    applies := fun _ l => l.family == .service
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [c34a, l2soil, l11, l12, l28birth]
          throughMother := .determined true [c34c, l2abroad, l30, l33]
          throughFather := .determined true [c34c, l2abroad, l30, l33] }
        [c34a, c34c, l2soil, l2abroad, l11, l12, l28birth, l30, l33] }

/-- From 1 November 2026, the child of a parent who ceased to be Cuban may only apply once of age,
after three years of residence: no parent can make the child a citizen from birth. -/
def former2026 : Exception Local Answer :=
  { name := "former-citizen-parent"
    summary := "A child born abroad whose only parent who was ever Cuban, by birth, has lost that \
      citizenship, renounced it or been deprived of it, under Ley 172/2024."
    basis := [c34a, c34d, l2soil, l2former, l28birth, l28stay, l34, l34stay]
    applies := fun _ l => l.family == .former
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c34a, l2soil, l28birth, l28stay]
          throughMother := .determined false [c34d, l2former, l34, l34stay]
          throughFather := .determined false [c34d, l2former, l34, l34stay] }
        [c34a, c34d, l2soil, l2former, l28birth, l28stay, l34, l34stay] }

/-- From 1 November 2026: article 34 of the Constitution and Ley 172/2024. -/
def from2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "citizenship-law"
        summary := "Any other child, under article 34 of the Constitution and Ley 172/2024."
        basis := [c34a, c34c, l2soil, l2abroad, l28birth, l28stay, l30, l33]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [c34a, l2soil, l28birth, l28stay]
              throughMother := .determined true [c34c, l2abroad, l30, l33]
              throughFather := .determined true [c34c, l2abroad, l30, l33] }
            [c34a, c34c, l2soil, l2abroad, l28birth, l28stay, l30, l33] }
    exceptions := [service2026, former2026] }

/-- Cuba's citizenship by birth cell. The standard child is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2018, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { family := .ordinary }
    versions := [from2018, from2019, from2026] }

end OWL.World.CU.Cells.CivicCitizenshipByBirth
