import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Local

/-!
# Cuba's residence for naturalisation: the encoding

Article 35 of the Constitution leaves naturalisation to the law and to decisions of the President of
the Republic. The cell covers from 10 April 2019, the Constitution's first day, in two versions:

- Until 31 October 2026 the answer waits for the Decreto 358 of 1944, the Reglamento de Ciudadanía,
  which the text mirror does not hold.
- From 1 November 2026, Ley 172/2024, the Ley de Ciudadanía: five years with the migratory
  classification of permanent resident; two for the spouse, the registered partner, the mother or
  the father of a Cuban citizen by birth; no written period where the President decides under
  article 40. The answers for two classes of minors are left to a person.

The exceptions exclude one another. The two classes of minors come first, since the requirements
of article 36.1 are those of an adult and article 40.2 does not lift that one.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- Constitution, article 35: who is Cuban by naturalisation. -/
def c35 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-35", version := "2019-04-10"
    language := "es"
    quote := "ARTÍCULO 35. Son ciudadanos cubanos por naturalización: a) los extranjeros que \
      adquieren la ciudadanía de acuerdo con lo establecido en la ley; b) los que obtengan la \
      ciudadanía cubana por decisión del Presidente de la República." }

/-- Ley 172/2024, article 36.1 a) and b): an adult, with five years as a permanent resident. -/
def five : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-36", version := "2026-11-01"
    language := "es"
    quote := "Artículo 36.1. Los extranjeros que solicitan la ciudadanía cubana por naturalización \
      cumplen los requisitos siguientes: a) Ser mayor de edad; b) poseer la clasificación \
      migratoria de residente permanente por un período de cinco años o más;" }

/-- Ley 172/2024, article 36.1 c): two years for the family of a citizen by birth. -/
def two : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-36", version := "2026-11-01"
    language := "es"
    quote := "c) ser cónyuge, madre o padre, de ciudadano cubano por nacimiento, siempre que posea \
      la clasificación migratoria de residente permanente por un período de dos años o más \
      anteriores a la solicitud;" }

/-- Ley 172/2024, article 36.2: the minor children of a citizen by naturalisation. -/
def minors : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-36", version := "2026-11-01"
    language := "es"
    quote := "2. Los ciudadanos cubanos por naturalización pueden solicitar esta condición para \
      sus hijos e hijas menores de edad, previo cumplimiento de las formalidades previstas en la \
      presente Ley." }

/-- Ley 172/2024, article 37: minors adopted abroad, or with a kinship recognised abroad. -/
def adoption : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-37", version := "2026-11-01"
    language := "es"
    quote := "Artículo 37. Los hijos e hijas menores de edad, adoptados o con reconocimiento \
      judicial de parentesco socioafectivo en el exterior, de padre o madre cubanos o de alguno de \
      ellos, tienen derecho a solicitar la ciudadanía cubana por naturalización, siempre que sean \
      debidamente representados y cumplan los requisitos siguientes: a) Acreditar los padres o \
      madres residencia efectiva en el país por un período de dos años anteriores a la solicitud;" }

/-- Ley 172/2024, article 38.1 b): the certificate for the period of item b) or that of item c). -/
def certificate : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-38", version := "2026-11-01"
    language := "es"
    quote := "b) certificación de la clasificación migratoria de residente permanente por los \
      períodos previstos en los incisos b) o c), apartado 1 del Artículo 36 de la presente Ley;" }

/-- Ley 172/2024, article 38.1 g): the certificate of marriage, union or birth. -/
def bond : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-38", version := "2026-11-01"
    language := "es"
    quote := "g) certificación de matrimonio, de unión de hecho afectiva o de nacimiento, expedida \
      por el Registro Civil de la República de Cuba, para los casos previstos en el inciso c), \
      apartado 1 del Artículo 36 y el Artículo 37 de la presente Ley;" }

/-- Código de las Familias, thirty-sixth final provision: a norm that names the spouse includes the
partner. -/
def included : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-trigesimosexta"
    version := "2022-09-27", language := "es"
    quote := "TRIGESIMOSEXTA: Se entiende incluida a la pareja de hecho afectiva o al miembro \
      sobreviviente de la pareja de hecho afectiva, salvo disposición legal en contrario, en toda \
      norma del ordenamiento jurídico en que se haga referencia al cónyuge o al cónyuge \
      sobreviviente." }

/-- Código de las Familias, article 306.2: the union has to be instrumented and registered. -/
def registered : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/articulo-306", version := "2022-09-27"
    language := "es"
    quote := "2. Para que gocen de tal protección, se requiere su instrumentación notarial o \
      reconocimiento judicial, según corresponda, y la debida inscripción en el registro \
      correspondiente." }

/-- Ley 172/2024, article 40.1: the cases that the President decides. -/
def president : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-40", version := "2026-11-01"
    language := "es"
    quote := "Artículo 40.1. El Presidente de la República aprueba la adquisición de la ciudadanía \
      cubana por naturalización a los extranjeros que se encuentran comprendidos en los casos \
      siguientes: a) Resultar perseguidos por sus ideales o luchas por la liberación nacional, el \
      socialismo y la paz, los derechos democráticos o actividades progresistas; b) los que \
      alcancen méritos excepcionales en la defensa y apoyo a la Revolución y al Estado socialista \
      cubano encontrándose en el exterior; c) los que, siendo fieles y leales a los principios y \
      valores reconocidos en la Constitución, presten un servicio distinguido a la República de \
      Cuba; y d) otros que considere por su trascendencia social, económica y política." }

/-- Ley 172/2024, article 40.2: those cases need not meet the periods of article 36.1. -/
def waiver : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-40", version := "2026-11-01"
    language := "es"
    quote := "2. Estos casos pueden aprobarse de forma sumaria, sin atenerse al cumplimiento de \
      los requisitos establecidos en los incisos b), c), d) y f), apartado 1 del Artículo 36 de la \
      presente Ley." }

/-- The regulation of 1944, which the text mirror does not hold. -/
def decree : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 10 April 2019 to 31 \
    October 2026, and which the text mirror does not hold: the residence that naturalisation \
    required under article 35 of the Constitution, and any class of applicant with another period"

/-- What residence a minor child of a citizen by naturalisation needs. -/
def formalities : Blocker :=
  .human minors "previo cumplimiento de las formalidades previstas en la presente Ley"
    "Whether the child needs a period of residence. On one reading it does: the formalities are \
    those of article 38.1, and its item b) is a certificate of permanent residence for the periods \
    of article 36.1 b) or c), five years or two. On the other it does not: article 36.1 states the \
    periods as requirements of an adult applicant, article 36.2 asks of the child the formalities \
    and not the requirements, and article 38.1 asks for each document only «según corresponda»."

/-- The two years of article 37, which are the parents' and not the applicant's. -/
def parental : Blocker :=
  .human adoption "residencia efectiva en el país por un período de dos años"
    "The text gives an answer that the cell cannot write: two years of «residencia efectiva» in \
    Cuba before the application, which the father or mother has to show, and no period for the \
    minor who applies. The topic's answer is the applicant's own residence and has no form for a \
    period that another person has to meet, so `human` stands in for it."

/-- Where the law was searched for a period of residence in the cases the President decides. -/
abbrev searches : List String :=
  ["text mirror, CU at 2477e0f, the thirty-four norms it holds, every provision and wording: \
    naturaliz, nacionaliz, ciudadaní",
   "text mirror, CU at 2477e0f, Ley 172/2024, every provision, read in full: a period of residence \
    for the cases of article 40"]

/-- From 10 April 2019 to 31 October 2026: the period waits for the Decreto 358 of 1944. -/
def before : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "earlier-regulation"
        summary := "Any applicant, before Ley 172/2024 came into force."
        basis := [c35]
        outcome := fun _ _ => .undetermined [decree] } }

/-- A minor adopted abroad by a Cuban, or with a kinship recognised abroad. -/
def adoptee : Exception Local Answer :=
  { name := "adopted-minor"
    summary := "A minor whom a Cuban adopted abroad, or whose socio-affective kinship with a Cuban \
      a court abroad recognised."
    basis := [adoption]
    applies := fun _ l => l.adopted
    outcome := fun _ _ => .undetermined [parental] }

/-- A minor child of a citizen by naturalisation. -/
def offspring : Exception Local Answer :=
  { name := "minor-child"
    summary := "A minor for whom a parent who is Cuban by naturalisation asks for citizenship."
    basis := [minors, five, certificate]
    applies := fun _ l => l.child && !l.adopted
    outcome := fun _ _ => .undetermined [formalities] }

/-- A case the President decides: no written period. -/
def decided : Exception Local Answer :=
  { name := "president-decides"
    summary := "An adult in one of the cases of article 40, which the President decides."
    basis := [president, waiver, c35]
    searched := searches
    applies := fun _ l => l.presidential && !l.adopted && !l.child
    outcome := fun _ _ => .noRule searches [president, waiver] }

/-- The spouse, mother or father of a Cuban citizen by birth: two years. -/
def family : Exception Local Answer :=
  { name := "spouse-or-parent"
    summary := "The spouse, mother or father of a Cuban citizen by birth."
    basis := [two, certificate]
    applies := fun _ l =>
      (l.spouse || l.progenitor) && !l.adopted && !l.child && !l.presidential
    outcome := fun _ _ =>
      .determined { residence := { count := 2, unit := .year } } [two, certificate] }

/-- The registered partner of a Cuban citizen by birth: two years, as for a spouse. -/
def union : Exception Local Answer :=
  { name := "registered-partner"
    summary := "The partner of a Cuban citizen by birth, in a registered «unión de hecho afectiva»."
    basis := [two, bond, included, registered]
    applies := fun _ l =>
      l.partner && !l.spouse && !l.progenitor && !l.adopted && !l.child && !l.presidential
    outcome := fun _ _ =>
      .determined { residence := { count := 2, unit := .year } }
        [two, bond, included, registered] }

/-- From 1 November 2026: Ley 172/2024. -/
def since : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "permanent-residence"
        summary := "Any applicant no exception covers."
        basis := [c35, five, certificate]
        outcome := fun _ _ =>
          .determined { residence := { count := 5, unit := .year } } [five, certificate] }
    exceptions := [adoptee, offspring, decided, family, union] }

/-- Cuba's naturalisation cell. The standard applicant is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ =>
      { spouse := false, progenitor := false, partner := false, adopted := false, child := false
        presidential := false }
    versions := [before, since] }

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
