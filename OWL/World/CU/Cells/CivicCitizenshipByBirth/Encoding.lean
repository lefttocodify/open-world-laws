import OWL.World.CU.Cells.CivicCitizenshipByBirth.Local

/-!
# Cuba's citizenship by birth: the encoding

The cell covers from 13 July 1992, the first day on which the text mirror holds article 29 of the
Constitution of 1976, in four versions:

- Until 31 December 2017, article 29: birth in Cuba gives citizenship on a condition about the
  parents' service and residence. Whether a child born abroad to a Cuban parent had to settle in
  Cuba, as the Decreto 358 of 1944 says, is left to a person.
- From 1 January 2018, Decreto-Ley 352/2017 as well: the child born abroad to a Cuban mother or
  father acquires citizenship by birth on application.
- From 10 April 2019, article 34 of the Constitution of 2019 in place of article 29, with the same
  answers.
- From 1 November 2026, Ley 172/2024, the Ley de Ciudadanía, which repeals the decree and the
  decree-law: the same answers, with the requirements for the children of foreigners who are not
  residents.

Five cases get another answer, each an exception on the fact `family`, whose values exclude one
another: the children of foreigners in the service of their government or of an international
organisation; until 31 October 2026, those of foreigners who are not permanent residents; until 31
December 2017, those of a Cuban on an official mission abroad; those of a parent who lost Cuban
citizenship; and, from 1 January 2018 to 31 October 2026, those whose application is archived for
acts against the State.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- Constitution of 1976, article 29 a): birth in Cuba. -/
def c29a : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-29"
    version := "1992-07-13", language := "es"
    quote := "a) los nacidos en el territorio nacional, con excepción de los hijos de extranjeros \
      que se encuentren al servicio de su gobierno o de organismos internacionales. La ley \
      establece los requisitos y las formalidades para el caso de los hijos de los extranjeros \
      residentes no permanentes en el país;" }

/-- Constitution of 1976, article 29 b): birth abroad to a Cuban on an official mission. -/
def c29b : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-29"
    version := "1992-07-13", language := "es"
    quote := "b) los nacidos en el extranjero de padre o madre cubanos, que se hallen cumpliendo \
      misión oficial;" }

/-- Constitution of 1976, article 29 c): birth abroad to a Cuban parent. -/
def c29c : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-29"
    version := "1992-07-13", language := "es"
    quote := "c) los nacidos en el extranjero de padre o madre cubanos, previo el cumplimiento de \
      las formalidades que la ley señala;" }

/-- Constitution of 1976, article 29 ch): birth abroad to a parent who has lost Cuban citizenship.
-/
def c29ch : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-29"
    version := "1992-07-13", language := "es"
    quote := "ch) los nacidos fuera del territorio nacional, de padre o madre naturales de la \
      República de Cuba que hayan perdido la ciudadanía cubana, siempre que la reclamen en la \
      forma que señala la ley;" }

/-- Decreto 358/1944, article 3 a): birth in Cuba. -/
def r3a : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-3", version := "1959-04-24"
    language := "es"
    quote := "a) Todos los nacidos en el territorio de la República, con excepción de los hijos de \
      los extranjeros que se encuentren al servicio de su Gobierno." }

/-- Decreto 358/1944, article 3 b): birth abroad to a Cuban parent. -/
def r3b : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-3", version := "1959-04-24"
    language := "es"
    quote := "b) Los nacidos en territorio extranjero, de padre o madre cubanos, por el solo hecho \
      de avecindarse aquéllos en Cuba." }

/-- Decreto 358/1944, article 3 c): birth abroad to a parent who has lost Cuban citizenship. -/
def r3c : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-3", version := "1959-04-24"
    language := "es"
    quote := "c) Los que, habiendo nacido fuera del territorio de la República de padre o madre \
      natural de Cuba que hubiesen perdido la ciudadanía cubana, reclamen ésta en la forma y con \
      sujeción a las condiciones que señale la Ley." }

/-- Decreto 358/1944, article 6: the entry in the registry that this child has to show. -/
def r6 : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-6", version := "1944-03-03"
    language := "es"
    quote := "una certificación, expedida por el Encargado del Registro Civil correspondiente, de \
      la inscripción de su derecho a disfrutar de la ciudadanía cubana, expresiva de todas las \
      circunstancias que se mencionan en los artículos 13 y 35 del Decreto número 504, de fecha 9 \
      de marzo de 1938." }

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

/-- Whether a child born abroad to a Cuban parent had to settle in Cuba, until 31 December 2017. -/
def settling : Blocker :=
  .human r3b "por el solo hecho de avecindarse aquéllos en Cuba"
    "Whether a child born abroad to a Cuban parent had to settle in Cuba to be a citizen by \
    birth, until 31 December 2017. Article 29 c) of the Constitution of 1976 asks only that the \
    formalities the law sets be met first. The only law held that speaks of it is the Decreto 358 \
    of 1944, whose article 3 b) makes the child a Cuban by settling in Cuba. It can be read as one \
    of those formalities, and then a child who lives abroad is not a citizen. Or it can be read as \
    a condition from before the Constitution, which article 29 c) does not name, and then the \
    child is a citizen once the parents have done the paperwork."

/-- The law on the civil registry, for the child born abroad to a Cuban parent. -/
def entry : Blocker :=
  .gap "the Ley 51 of 15 July 1985, 'Del Registro del Estado Civil', so far as it was in force \
    from 13 July 1992 to 31 December 2017, and which the text mirror does not hold: the \
    formalities for a child born abroad to a Cuban parent to be a citizen by birth, under article \
    29 c) of the Constitution of 1976, and whether the parents could complete them from abroad"

/-- The same law, for the children of foreigners who are not permanent residents. -/
def births : Blocker :=
  .gap "the Ley 51 of 15 July 1985, 'Del Registro del Estado Civil', on the entry of births, so \
    far as it was in force from 13 July 1992 to 31 October 2026, and which the text mirror does \
    not hold: the requirements and formalities for a child born in Cuba to foreigners who were not \
    permanent residents to be a citizen by birth, which article 29 a) of the Constitution of 1976 \
    and article 34 a) of that of 2019 leave to the law"

/-- What the law asked of the children of foreigners who were not permanent residents, under the
Constitution of 1976. -/
def stay1976 : Blocker :=
  .human c29a "La ley establece los requisitos y las formalidades"
    "Whether a child born in Cuba to foreigners who were not permanent residents was a citizen by \
    birth, until 9 April 2019. Article 29 a) of the Constitution of 1976 has the law set \
    requirements for these children, and no provision read sets any. Article 3 a) of the Decreto \
    358 of 1944 can be read as that law. It makes everyone born in Cuba a Cuban, save the \
    children of foreigners in the service of their government, and asks nothing about residence. \
    Or the decree can be read as silent on requirements that came after it, and then the law that \
    the Constitution announces for these children was never made."

/-- The same under the Constitution of 2019, until Ley 172/2024. -/
def stay2019 : Blocker :=
  .human c34a "La ley establece los requisitos y las formalidades"
    "Whether a child born in Cuba to foreigners who are not permanent residents was a citizen by \
    birth, from 10 April 2019 to 31 October 2026. Article 34 a) of the Constitution has the law \
    set requirements for these children, and no provision read sets any for those days. Article 3 \
    a) of the Decreto 358 of 1944 can be read as that law. It makes everyone born in Cuba a Cuban, \
    save the children of foreigners in the service of their government, and asks nothing about \
    residence. Or the decree can be read as silent on requirements that came after it, and then \
    these children waited for Ley 172/2024, which sets them."

/-- The entry in the civil registry by which the child of a parent who lost citizenship claims it.
-/
def claim : Blocker :=
  .gap "the articles 13 and 35 of the Decreto 504 of 9 March 1938, to which article 6 of the \
    Decreto 358 of 1944 refers, and the Ley 51 of 15 July 1985, 'Del Registro del Estado Civil', \
    on the entry of the acquisition of Cuban citizenship, so far as each was in force from 13 July \
    1992 to 31 October 2026, and which the text mirror does not hold: how the child, born abroad, \
    of a parent who had lost Cuban citizenship claims it, and whether the parents can do so"

/-- Until 31 December 2017, the child of foreigners in the service of their government or of an
international organisation gets nothing from birth in Cuba. -/
def service1992 : Exception Local Answer :=
  { name := "foreign-service"
    summary := "A child born in Cuba to foreigners in the service of their government or of an \
      international organisation, under article 29 a) of the Constitution of 1976."
    basis := [c29a, c29c, r3b]
    applies := fun _ l => l.family == .service
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [c29a]
          throughMother := .undetermined [settling, entry]
          throughFather := .undetermined [settling, entry] }
        [c29a, c29c, r3b] }

/-- Until 31 December 2017, the child of foreigners who are not permanent residents. -/
def nonresident1992 : Exception Local Answer :=
  { name := "non-permanent-residents"
    summary := "A child born in Cuba to foreigners who are not permanent residents, nor in the \
      service of their government or of an international organisation, under the Constitution of \
      1976."
    basis := [c29a, r3a, c29c, r3b]
    applies := fun _ l => l.family == .nonresident
    outcome := fun _ _ =>
      .determined
        { soil := .undetermined [stay1976, births]
          throughMother := .undetermined [settling, entry]
          throughFather := .undetermined [settling, entry] }
        [c29a, r3a, c29c, r3b] }

/-- Until 31 December 2017, the child of a Cuban on an official mission is a citizen with no
formality: article 29 b) sets none. -/
def mission1992 : Exception Local Answer :=
  { name := "official-mission"
    summary := "A child born abroad to a Cuban mother or father who is on an official mission, \
      under article 29 b) of the Constitution of 1976."
    basis := [c29a, c29b]
    applies := fun _ l => l.family == .mission
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .determined true [c29b]
          throughFather := .determined true [c29b] }
        [c29a, c29b] }

/-- Until 9 April 2019, the child of a parent who had lost Cuban citizenship. How the child claims
it waits for the law on the civil registry. -/
def former1976 : Exception Local Answer :=
  { name := "former-citizen-parent"
    summary := "A child born abroad whose only parent who was ever Cuban, by birth, has lost that \
      citizenship, under article 29 ch) of the Constitution of 1976."
    basis := [c29a, c29ch, r3c, r6]
    applies := fun _ l => l.family == .former
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .undetermined [claim]
          throughFather := .undetermined [claim] }
        [c29a, c29ch, r3c, r6] }

/-- From 13 July 1992 to 31 December 2017: article 29 of the Constitution of 1976, with the Decreto
358 of 1944. -/
def from1992 : Rule Local Answer :=
  { inForce := { start := { year := 1992, month := 7, day := 13 },
                 stop := some { year := 2017, month := 12, day := 31 } }
    general :=
      { name := "constitution-of-1976"
        summary := "Any other child, under article 29 of the Constitution of 1976."
        basis := [c29a, c29c, r3b]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [c29a]
              throughMother := .undetermined [settling, entry]
              throughFather := .undetermined [settling, entry] }
            [c29a, c29c, r3b] }
    exceptions := [service1992, nonresident1992, mission1992, former1976] }

/-- From 1 January 2018 to 9 April 2019, the child of foreigners in the service of their government
or of an international organisation gets nothing from birth in Cuba. -/
def service2018 : Exception Local Answer :=
  { name := "foreign-service"
    summary := "A child born in Cuba to foreigners in the service of their government or of an \
      international organisation, under article 29 a) of the Constitution of 1976."
    basis := [c29a, c29c, d1, d4]
    applies := fun _ l => l.family == .service
    outcome := fun _ _ =>
      .determined
        { soil := .determined .none [c29a]
          throughMother := .determined true [c29c, d1, d4]
          throughFather := .determined true [c29c, d1, d4] }
        [c29a, c29c, d1, d4] }

/-- From 1 January 2018 to 9 April 2019, the child of foreigners who are not permanent residents.
-/
def nonresident2018 : Exception Local Answer :=
  { name := "non-permanent-residents"
    summary := "A child born in Cuba to foreigners who are not permanent residents, nor in the \
      service of their government or of an international organisation, under the Constitution of \
      1976."
    basis := [c29a, r3a, c29c, d1, d4]
    applies := fun _ l => l.family == .nonresident
    outcome := fun _ _ =>
      .determined
        { soil := .undetermined [stay1976, births]
          throughMother := .determined true [c29c, d1, d4]
          throughFather := .determined true [c29c, d1, d4] }
        [c29a, r3a, c29c, d1, d4] }

/-- From 1 January 2018 to 9 April 2019, an application that is archived for acts against the State.
-/
def opposed2018 : Exception Local Answer :=
  { name := "archived-application"
    summary := "A child born abroad to a Cuban parent, where the child, that parent or the legal \
      representative acted against the foundations of the State, before the Constitution of 2019."
    basis := [c29a, c29c, d1, archive]
    applies := fun _ l => l.family == .opposed
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c29a]
          throughMother := .determined false [c29c, archive]
          throughFather := .determined false [c29c, archive] }
        [c29a, c29c, d1, archive] }

/-- From 1 January 2018 to 9 April 2019: article 29 of the Constitution of 1976, with Decreto-Ley
352/2017 for those born abroad. -/
def from2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 1, day := 1 },
                 stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "decree-law-352"
        summary := "Any other child, under article 29 of the Constitution of 1976 and Decreto-Ley \
          352."
        basis := [c29a, c29c, d1, d4]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [c29a]
              throughMother := .determined true [c29c, d1, d4]
              throughFather := .determined true [c29c, d1, d4] }
            [c29a, c29c, d1, d4] }
    exceptions := [service2018, nonresident2018, former1976, opposed2018] }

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
not permanent residents is left to a person. -/
def nonresident2019 : Exception Local Answer :=
  { name := "non-permanent-residents"
    summary := "A child born in Cuba to foreigners who are not permanent residents, nor in the \
      service of their government or of an international organisation."
    basis := [c34a, r3a, c34c, d1, d4]
    applies := fun _ l => l.family == .nonresident
    outcome := fun _ _ =>
      .determined
        { soil := .undetermined [stay2019, births]
          throughMother := .determined true [c34c, d1, d4]
          throughFather := .determined true [c34c, d1, d4] }
        [c34a, r3a, c34c, d1, d4] }

/-- From 10 April 2019 to 31 October 2026, how the child of a parent who lost Cuban
citizenship claims it waits for the law on the civil registry. -/
def former2019 : Exception Local Answer :=
  { name := "former-citizen-parent"
    summary := "A child born abroad whose only parent who was ever Cuban, by birth, has lost that \
      citizenship, under article 34 d) of the Constitution."
    basis := [c34a, c34d, r3c, r6]
    applies := fun _ l => l.family == .former
    outcome := fun _ _ =>
      .determined
        { soil := .determined .conditional [c34a]
          throughMother := .undetermined [claim]
          throughFather := .undetermined [claim] }
        [c34a, c34d, r3c, r6] }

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
    covers := { start := { year := 1992, month := 7, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => { family := .ordinary }
    versions := [from1992, from2018, from2019, from2026] }

end OWL.World.CU.Cells.CivicCitizenshipByBirth
