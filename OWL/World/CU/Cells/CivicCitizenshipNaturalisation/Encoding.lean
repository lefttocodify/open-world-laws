import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Local

/-!
# Cuba's residence for naturalisation: the encoding

The cell covers from 13 July 1992, the first day on which the text mirror holds article 30 of the
Constitution of 1976. That article and article 35 of the Constitution of 2019 leave naturalisation
to the law. There are four versions:

- Until 9 April 2019, under the Constitution of 1976, and until 26 September 2022, under that of
  2019, article 8 of the Decreto 358 of 1944, the Reglamento de Ciudadanía, answers: five years of
  continuous residence; two after the marriage for the husband or wife of a Cuban; no written period
  for those with a child of that marriage, nor where an organ of the State decides.
- From 27 September 2022 to 31 October 2026 the same holds, and whether a registered partner counts
  as a husband or wife is left to a person, since the Código de las Familias came into force.
- From 1 November 2026, Ley 172/2024, the Ley de Ciudadanía: five years with the migratory
  classification of permanent resident; two for the spouse, the registered partner, the mother or
  the father of a Cuban citizen by birth; no written period where the President decides under
  article 40. The answers for two classes of minors are left to a person.

The exceptions exclude one another. The two classes of minors come first, since the requirements
of article 36.1 are those of an adult and article 40.2 does not lift that one.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- Constitution of 1976, article 30 a): naturalisation follows what the law establishes. -/
def c30 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-30"
    version := "1992-07-13", language := "es"
    quote := "a) los extranjeros que adquieren la ciudadanía de acuerdo con lo establecido en la \
      ley;" }

/-- Constitution of 1976, article 30 b) and c): those who served, and those deprived of their
citizenship. -/
def merits : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-30"
    version := "1992-07-13", language := "es"
    quote := "b) los que hubiesen servido a la lucha armada contra la tiranía derrocada el primero \
      de enero de 1959, siempre que acrediten esa condición en la forma legalmente establecida; c) \
      los que habiendo sido privados arbitrariamente de su ciudadanía de origen obtengan la cubana \
      por acuerdo expreso del Consejo de Estado." }

/-- Decreto 358/1944, article 8 a): five years of continuous residence. -/
def r8a : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8", version := "1961-01-23"
    language := "es"
    quote := "a) Los extranjeros que, después de cinco años de residencia continua en el \
      territorio de la República y no menos de uno después de haber declarado su intención de \
      adquirir la ciudadanía cubana, obtengan la Carta de Ciudadanía con arreglo a las leyes, \
      siempre que conozcan el idioma español." }

/-- Decreto 358/1944, article 8 b): the husband or wife of a Cuban. -/
def r8b : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8", version := "1961-01-23"
    language := "es"
    quote := "b) El extranjero que contraiga matrimonio con cubana, y la extranjera que lo \
      contraiga con cubano, tuvieren prole de esa unión o llevaren dos años de residencia continua \
      en el país después de la celebración del matrimonio, y siempre que hicieren previa renuncia \
      de su ciudadanía de origen." }

/-- Decreto 358/1944, article 8 c), number 2: the officers of the Rebel Army. -/
def officers : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8", version := "1961-01-23"
    language := "es"
    quote := "2) Los extranjeros que hubieren servido a la lucha armada contra la tiranía \
      derrocada el 31 de diciembre de 1958, que al finalizar la misma hubieren estado ostentando \
      grados de oficiales del Ejército Rebelde y que reclamaren la ciudadanía cubana, siempre que \
      no estén comprendidos en las circunstancias del Artículo 7 de este Reglamento." }

/-- Decreto 358/1944, article 8 c), number 3: the citizens of a nation of America. -/
def recognised : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8", version := "1961-01-23"
    language := "es"
    quote := "3.—El extranjero ciudadano de una Nación de América en quien concurran condiciones \
      excepcionales reconocidas por acuerdo expreso del Consejo de Ministros." }

/-- Decreto 358/1944, article 8 g): the children of a parent who became Cuban by naturalisation. -/
def r8g : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8", version := "1961-01-23"
    language := "es"
    quote := "g) Los nacidos en el extranjero, hijos de padre o madre que, durante la menor edad \
      de aquéllos, hubieren obtenido la ciudadanía cubana por naturalización." }

/-- Decreto 358/1944, article 10: what the husband or wife of a Cuban swears about residence. -/
def oath : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-10", version := "1944-03-03"
    language := "es"
    quote := "En ella jurarán que su residencia en Cuba ha sido continua durante el período de dos \
      años después de la celebración del matrimonio, si no tuvieren prole de esa unión. En caso de \
      que tuvieren prole de la misma unión declararán bajo juramento el tiempo que tienen de \
      residencia en Cuba." }

/-- Decreto 358/1944, first transitional and final provision: marriages before 10 October 1940. -/
def wives : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/disposicion-transitoria-y-final-primera"
    version := "1944-03-03", language := "es"
    quote := "No obstante lo anterior, se expedirá Carta de Ciudadanía a toda extranjera casada \
      con cubano antes del 10 de octubre de 1940, previo el cumplimiento de los requisitos \
      siguientes: 1) Con la certificación de su matrimonio y la prueba de ciudadanía o de \
      nacimiento del marido, concurrirá ante el Encargado del Registro Civil de su domicilio e \
      inscribirá su derecho a la ciudadanía cubana." }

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

/-- What residence the decree asked of the child of a naturalised parent. -/
def childhood : Blocker :=
  .gap "article 16 of the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, in the \
    wording that the Decreto 1815 of 1944 gave it, so far as it was in force from 13 July 1992 to \
    31 October 2026, and which the text mirror records as not held: the residence that the child \
    of a parent who became Cuban by naturalisation had to prove"

/-- Whether the rule of 1944 on the marriages before 10 October 1940 was still in force. -/
def standing : Blocker :=
  .gap "the Decreto 3214 of 1944, which applies the first transitional and final provision of the \
    Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, to more women, and whose words \
    were not found, and any other change to that provision or its repeal, from 1944 to 31 October \
    2026, which no list of changes read settles: as published it gives a foreign woman married to \
    a Cuban before 10 October 1940 the certificate of citizenship with no period of residence, and \
    no text of 1976 or later that was read says that it was still in force"

/-- From 27 September 2022 to 31 October 2026, whether a registered partner is a husband or wife. -/
def partnered : Blocker :=
  .human included "en toda norma del ordenamiento jurídico en que se haga referencia al cónyuge"
    "Whether the partner of a Cuban, in a registered «unión de hecho afectiva», had the shorter \
    residence of article 8 b) of the Decreto 358 of 1944, from 27 September 2022 to 31 October \
    2026. On one reading they did: that article is about the husband or wife of a Cuban, so the \
    Código de las Familias includes the partner, who needs two years of residence, or none with a \
    child of the union. On the other they did not: the article names who «contraiga matrimonio» \
    and counts from the celebration of the marriage, and does not refer to the «cónyuge», so the \
    partner needs the five years of anyone."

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
  ["text mirror, CU at 3b950d5, the 106 norms it holds, every provision and wording: naturaliz, \
    nacionaliz, carta de ciudadanía, and a number of years near residen or domicili",
   "text mirror, CU at 3b950d5, Ley 172/2024, every provision, read in full: a period of residence \
    for the cases of article 40"]

/-- Where the earlier law was searched for a period of residence, for those it gives none. -/
abbrev inquiries : List String :=
  ["text mirror, CU at 3b950d5, the 106 norms it holds, every provision and wording: naturaliz, \
    nacionaliz, carta de ciudadanía, and a number of years near residen or domicili",
   "text mirror, CU at 3b950d5, Decreto 358/1944, every provision held, read in full: a period of \
    residence for those with a child of the marriage and for the cases of article 8 c)"]

/-- Until 9 April 2019, one whose merits or whose case an organ of the State recognises. -/
def state1992 : Exception Local Answer :=
  { name := "state-decides"
    summary := "One who served before 1959, one deprived of their citizenship to whom the Council \
      of State grants the Cuban one, or a citizen of a nation of America whom the Council of \
      Ministers recognises."
    basis := [merits, officers, recognised]
    searched := inquiries
    applies := fun _ l => l.earlier == .honoured
    outcome := fun _ _ => .noRule inquiries [merits, officers, recognised] }

/-- From 10 April 2019 to 31 October 2026, the same, with the President's own decision. -/
def state2019 : Exception Local Answer :=
  { name := "state-decides"
    summary := "One to whom the President of the Republic grants citizenship, an officer of the \
      Rebel Army, or a citizen of a nation of America whom the Council of Ministers recognises."
    basis := [c35, officers, recognised]
    searched := inquiries
    applies := fun _ l => l.earlier == .honoured
    outcome := fun _ _ => .noRule inquiries [c35, officers, recognised] }

/-- Until 31 October 2026, one with a child of the marriage to a Cuban: no written period. -/
def issue : Exception Local Answer :=
  { name := "child-of-the-marriage"
    summary := "The husband or wife of a Cuban, with a child of that marriage."
    basis := [r8b, oath]
    searched := inquiries
    applies := fun _ l => l.earlier == .issue
    outcome := fun _ _ => .noRule inquiries [r8b, oath] }

/-- Until 31 October 2026, a woman married to a Cuban before 10 October 1940. -/
def wife : Exception Local Answer :=
  { name := "married-before-october-1940"
    summary := "A foreign woman married to a Cuban before 10 October 1940."
    basis := [wives]
    applies := fun _ l => l.earlier == .wife
    outcome := fun _ _ => .undetermined [standing] }

/-- Until 31 October 2026, the child of a parent who became Cuban by naturalisation. -/
def descendant : Exception Local Answer :=
  { name := "child-of-a-naturalised-parent"
    summary := "One born abroad whose father or mother became Cuban by naturalisation while they \
      were under age."
    basis := [r8g]
    applies := fun _ l =>
      l.earlier == .descendant || (l.child && l.earlier == .ordinary)
    outcome := fun _ _ => .undetermined [childhood] }

/-- Until 31 October 2026, the husband or wife of a Cuban: two years after the marriage. -/
def spouse : Exception Local Answer :=
  { name := "spouse-of-a-cuban"
    summary := "The husband or wife of a Cuban, with no child of that marriage."
    basis := [r8b, oath]
    applies := fun _ l =>
      l.earlier == .married || (l.spouse && !l.child && l.earlier == .ordinary)
    outcome := fun _ _ =>
      .determined { residence := { count := 2, unit := .year } } [r8b, oath] }

/-- From 27 September 2022 to 31 October 2026, the registered partner of a Cuban. -/
def companion : Exception Local Answer :=
  { name := "registered-partner"
    summary := "The partner of a Cuban, in a registered «unión de hecho afectiva», \
      before Ley 172/2024 came into force."
    basis := [included, registered, r8b]
    applies := fun _ l =>
      l.earlier == .united ||
        (l.partner && !l.spouse && !l.child && l.earlier == .ordinary)
    outcome := fun _ _ => .undetermined [partnered] }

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

/-- From 13 July 1992 to 9 April 2019: the decree, under the Constitution of 1976. -/
def underOldConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 7, day := 13 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "continuous-residence"
        summary := "Any applicant no exception covers, under the Constitution of 1976."
        basis := [c30, r8a]
        outcome := fun _ _ =>
          .determined { residence := { count := 5, unit := .year } } [c30, r8a] }
    exceptions := [state1992, issue, wife, descendant, spouse] }

/-- From 10 April 2019 to 26 September 2022: the decree, under the Constitution of 2019. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2022, month := 9, day := 26 } }
    general :=
      { name := "continuous-residence"
        summary := "Any applicant no exception covers, before Ley 172/2024 came into force."
        basis := [c35, r8a]
        outcome := fun _ _ =>
          .determined { residence := { count := 5, unit := .year } } [c35, r8a] }
    exceptions := [state2019, issue, wife, descendant, spouse] }

/-- From 27 September 2022 to 31 October 2026: the decree, beside the Código de las Familias. -/
def underFamilyCode : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 9, day := 27 }
        stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "continuous-residence"
        summary := "Any applicant no exception covers, before Ley 172/2024 came into force."
        basis := [c35, r8a]
        outcome := fun _ _ =>
          .determined { residence := { count := 5, unit := .year } } [c35, r8a] }
    exceptions := [state2019, issue, wife, descendant, spouse, companion] }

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
    covers := { start := { year := 1992, month := 7, day := 13 } }
    Local := Local
    fromStandard := fun _ _ =>
      { spouse := false, progenitor := false, partner := false, adopted := false, child := false
        presidential := false, earlier := .ordinary }
    versions := [underOldConstitution, underConstitution, underFamilyCode, since] }

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
