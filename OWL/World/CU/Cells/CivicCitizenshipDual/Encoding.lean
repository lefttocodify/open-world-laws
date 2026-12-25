import OWL.World.CU.Cells.CivicCitizenshipDual.Local

/-!
# Cuba's dual citizenship: the encoding

What becomes of a Cuban citizen who acquires another citizenship changes with the Constitution. The
cell covers from 13 July 1992, the first day on which the text mirror holds article 32 of the
Constitution of 1976, in five versions:

- Until 9 April 2019 that citizen loses the Cuban one: article 32 says so. These days are two
  versions, divided on 4 January 2016.
- From 10 April 2019 that citizen keeps it: article 36 of the Constitution of 2019 says so. A new
  version starts on 16 September 2026, with the Ley 180 of 2025 on the civil registry.
- From 1 November 2026 article 14 of Ley 172/2024, the Ley de Ciudadanía, repeats it, and the lists
  of that law settle the two other parts. No requirement of naturalisation is to give up another
  citizenship, and no cause of loss or deprivation is to hold one from birth.

Whether a foreign national who is naturalised gives up another citizenship changes on other days.
From 4 January 2016 to 15 September 2026 they do: article 138 of Resolución 249 of 2015, the
regulation of the Ley 51 of 1985 on the civil registry, has every applicant declare it. Before and
after, until 31 October 2026, only the husband or wife of a Cuban surely does, by the Decreto 358 of
1944, the Reglamento de Ciudadanía. For the others the point is open.

Until 31 October 2026 whether one who held another citizenship from birth had to choose is left to a
person. Up to three persons get another answer until that day, each an exception on the fact
`standing`, whose values exclude one another.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- Constitution of 1976, article 32: dual citizenship is not admitted, and acquiring a foreign one
loses the Cuban one. -/
def c32 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-32"
    version := "1992-07-13", language := "es"
    quote := "No se admitirá la doble ciudadanía. En consecuencia, cuando se adquiera una \
      ciudadanía extranjera, se perderá la cubana." }

/-- Constitution of 1976, article 30 a): naturalisation follows what the law establishes. -/
def c30 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-30"
    version := "1992-07-13", language := "es"
    quote := "a) los extranjeros que adquieren la ciudadanía de acuerdo con lo establecido en la \
      ley;" }

/-- Decreto 358/1944, article 8 a): the residents, of whom no renunciation is asked. -/
def r8a : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8"
    version := "1961-01-23", language := "es"
    quote := "a) Los extranjeros que, después de cinco años de residencia continua en el \
      territorio de la República y no menos de uno después de haber declarado su intención de \
      adquirir la ciudadanía cubana, obtengan la Carta de Ciudadanía con arreglo a las leyes, \
      siempre que conozcan el idioma español." }

/-- Decreto 358/1944, article 8 b): the husband or wife of a Cuban gives up the other citizenship.
-/
def r8b : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8"
    version := "1961-01-23", language := "es"
    quote := "b) El extranjero que contraiga matrimonio con cubana, y la extranjera que lo \
      contraiga con cubano, tuvieren prole de esa unión o llevaren dos años de residencia \
      continua en el país después de la celebración del matrimonio, y siempre que hicieren \
      previa renuncia de su ciudadanía de origen." }

/-- Decreto 358/1944, article 8 g): the children of a parent who became Cuban by naturalisation. -/
def r8g : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-8"
    version := "1961-01-23", language := "es"
    quote := "g) Los nacidos en el extranjero, hijos de padre o madre que, durante la menor edad \
      de aquéllos, hubieren obtenido la ciudadanía cubana por naturalización." }

/-- Decreto 358/1944, article 33: whose loss of citizenship the Minister declares. -/
def r33 : Cite :=
  { source := "CU", provision := "go-1944-na112-decreto-358/articulo-33"
    version := "1944-03-03", language := "es"
    quote := "el Ministro de Estado declarará perdida la ciudadanía cubana, por ministerio de la \
      Constitución, de quien hubiere aceptado otra ciudadanía o del naturalizado que tuviere \
      doble ciudadanía, sin que haya recurso alguno contra esta resolución." }

/-- Ley 51/1985, seventh special provision: before whom a foreign national gives up a citizenship.
-/ def s7 : Cite :=
  { source := "CU", provision := "go-1985-o50-ley-51/disposicion-especial-septima"
    version := "1986-01-01", language := "es"
    quote := "La renuncia de la ciudadanía que hagan los extranjeros y el juramento respecto a la \
      adquisición de la ciudadanía cubana, se hará ante el registrador del estado civil \
      correspondiente a su domicilio en Cuba." }

/-- Resolución 249/2015, article 138: every applicant declares that they give up the other
citizenship. -/
def g138 : Cite :=
  { source := "CU", provision := "go-2015-ex38-resolucion-249/articulo-138"
    version := "2016-01-04", language := "es"
    quote := "ARTÍCULO 138.- La persona interesada en adquirir la ciudadanía cubana presentará, \
      ante el registrador, escrito de solicitud que contendrá, además de los requisitos \
      establecidos en el artículo 59 de este Reglamento, los particulares siguientes: a) Fecha y \
      lugar de su arribo a Cuba; b) nombre, apellidos y ciudadanía del cónyuge; c) nombres y \
      apellidos de los hijos cubanos; y d) declaración de su renuncia a la ciudadanía que posee y \
      su intención de obtener la cubana y de que acatará la Constitución de la República de Cuba y \
      sus leyes." }

/-- Constitution, article 36: acquiring another citizenship does not entail losing the Cuban one.
-/
def c36 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-36"
    version := "2019-04-10", language := "es"
    quote := "La adquisición de otra ciudadanía no implica la pérdida de la ciudadanía cubana." }

/-- Constitution, article 35 a): naturalisation follows what the law establishes. -/
def c35 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-35"
    version := "2019-04-10", language := "es"
    quote := "Son ciudadanos cubanos por naturalización: a) los extranjeros que adquieren la \
      ciudadanía de acuerdo con lo establecido en la ley;" }

/-- Constitution, article 38: citizenship is taken away only for the causes that the law
establishes. -/
def c38 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-38"
    version := "2019-04-10", language := "es"
    quote := "Los cubanos no pueden ser privados de su ciudadanía, salvo por causas legalmente \
      establecidas." }

/-- Ley 172/2024, article 14.1: acquiring another citizenship does not entail losing the Cuban one.
-/
def keeping : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-14"
    version := "2026-11-01", language := "es"
    quote := "La adquisición de otra ciudadanía no implica la pérdida de la ciudadanía cubana;" }

/-- Ley 172/2024, article 17: citizens who have other citizenships. -/
def several : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-17"
    version := "2026-11-01", language := "es"
    quote := "Los ciudadanos cubanos que tengan otras ciudadanías no disfrutan en el territorio \
      nacional de prerrogativas, beneficios o patrocinios relacionados con estas, y no \
      constituye impedimento para el ejercicio de los derechos y el cumplimiento de los \
      deberes previstos en la Constitución de la República de Cuba y las leyes." }

/-- Ley 172/2024, article 36.1: the list of requirements for naturalisation. -/
def requirements : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-36"
    version := "2026-11-01", language := "es"
    quote := "Los extranjeros que solicitan la ciudadanía cubana por naturalización cumplen los \
      requisitos siguientes: a) Ser mayor de edad; b) poseer la clasificación migratoria de \
      residente permanente por un período de cinco años o más; c) ser cónyuge, madre o \
      padre, de ciudadano cubano por nacimiento, siempre que posea la clasificación \
      migratoria de residente permanente por un período de dos años o más anteriores a la \
      solicitud; d) observar una adecuada inserción social y desarrollar o mantener una \
      actividad económica autorizada en el territorio nacional, siempre que se encuentre en \
      edad laboral; e) no poseer antecedentes penales en el exterior ni en Cuba por actos de \
      terrorismo, trata de personas y tráfico ilícito de migrantes, tráfico de drogas o \
      sustancias de efectos similares, lavado de activos, portación y tenencia ilegal de \
      armas, por actos lesivos contra la humanidad, la dignidad humana, la salud colectiva, \
      o perseguibles en virtud de tratados internacionales de los que Cuba es Parte; y f) \
      aprobar el examen de ciudadanía." }

/-- Ley 172/2024, article 38.1: the list of formalities for naturalisation. -/
def formalities : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-38"
    version := "2026-11-01", language := "es"
    quote := "Los extranjeros que solicitan la adquisición de la ciudadanía cubana por \
      naturalización cumplen, según corresponda, las formalidades siguientes: a) Solicitar \
      la adquisición de la ciudadanía cubana, a la que se acompaña Acta de Declaratoria de \
      Intención de obtener la ciudadanía cubana, formalizada ante notario público, donde \
      haga constar el compromiso de cumplir la Constitución de la República de Cuba, las \
      leyes y acatar las decisiones de las autoridades de la República de Cuba; b) \
      certificación de la clasificación migratoria de residente permanente por los períodos \
      previstos en los incisos b) o c), apartado 1 del Artículo 36 de la presente Ley; c) \
      entregar certificaciones de antecedentes penales en el país de origen o residencia \
      anterior y en Cuba; d) presentar dos cartas de ciudadanos cubanos por nacimiento que \
      ostenten residencia efectiva en el territorio nacional por un plazo superior a cinco \
      años continuos, autenticadas ante notario público, donde se avale la conducta e \
      inserción social del interesado, con los cuales no tenga lazos familiares y lo \
      conozcan al menos durante los últimos tres años naturales; e) documento otorgado ante \
      notario público del titular de un inmueble, donde conste la autorización para que se \
      domicilie en su vivienda el interesado, siempre que la pretensión sea residir en el \
      país; f) certificación de la inscripción del inmueble en el Registro de la Propiedad, \
      cuando los padres o madres cubanas o cualquier otra persona que ostente la \
      representación legal, según se trate, sean propietarios de la vivienda; en este caso \
      pueden optar por presentar el documento a que se refiere el inciso anterior o dicha \
      certificación que acredite ese particular; g) certificación de matrimonio, de unión de \
      hecho afectiva o de nacimiento, expedida por el Registro Civil de la República de \
      Cuba, para los casos previstos en el inciso c), apartado 1 del Artículo 36 y el \
      Artículo 37 de la presente Ley; y h) certificación de nacimiento expedida por el \
      Registro Civil de la República de Cuba de los padres o madres cubanos del interesado o \
      de las personas que tengan la responsabilidad parental, cuando se trate de menores de \
      edad adoptados." }

/-- Ley 172/2024, article 52: the list of causes of loss. -/
def losses : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-52"
    version := "2026-11-01", language := "es"
    quote := "Son causas para perder la ciudadanía cubana: a) Adquirir la ciudadanía cubana en \
      fraude de ley; y b) los ciudadanos cubanos por naturalización que, encontrándose en el \
      extranjero, no ratifiquen ante la oficina consular cubana correspondiente su voluntad \
      de mantener la ciudadanía cubana, conforme a lo establecido en el Artículo 25 de la \
      presente Ley." }

/-- Ley 172/2024, article 55.1: the list of causes of deprivation. -/
def deprivations : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-55"
    version := "2026-11-01", language := "es"
    quote := "Son causas para ser privado de la ciudadanía cubana, alistarse en cualquier tipo de \
      organización armada con el objetivo de atentar contra la integridad territorial del \
      Estado cubano, sus ciudadanos y demás personas residentes en el país, o desde el \
      extranjero realizar actos contrarios a los altos intereses políticos, económicos y \
      sociales de la República de Cuba, siempre que así se considere por la Autoridad de \
      Ciudadanía correspondiente." }

/-- Until 3 January 2016, whether the civil registry law asked every applicant for a renunciation.
-/ def asked : Blocker :=
  .human s7 "La renuncia de la ciudadanía que hagan los extranjeros"
    "Whether every foreign national who was naturalised had to give up another citizenship, from \
    13 July 1992 to 3 January 2016. The seventh special provision of the Ley 51 of 1985 says \
    before whom a foreign national gives up their citizenship and takes the oath to acquire the \
    Cuban one. It can be read as asking both acts of everyone who becomes Cuban, and then all of \
    them had to. Or it can be read as saying only where these acts are done when another rule asks \
    for them, and then it adds nothing to the Decreto 358 of 1944, whose article 8 asks the \
    husband or wife of a Cuban to give up the other citizenship and does not ask it of a resident."

/-- What the regulation of the civil registry law asked, until 3 January 2016. -/
def renouncing : Blocker :=
  .gap "the Resolución 157 of 25 December 1985 of the Ministerio de Justicia, the regulation of \
    the Ley 51 of 1985 on the civil registry, so far as it was in force from 13 July 1992 to 3 \
    January 2016, and which the text mirror does not hold: whether it had every foreign national \
    who asked for Cuban citizenship give up another one, as article 138 of Resolución 249 of 2015, \
    which took its place, does"

/-- What the declaration of intent held once the Ley 51 of 1985 and its regulation were repealed. -/
def intent : Blocker :=
  .gap "the Decreto 504 of 9 March 1938, on whose terms article 37 of the Decreto 358 of 1944 has \
    the civil registrars draw up the entries of a recovered citizenship, and any other rule on the \
    declaration of intent of article 8 a) of the Decreto 358, so far as in force from 16 September \
    to 31 October 2026, and which the text mirror does not hold: whether a foreign national gave \
    up another citizenship in that declaration, once the Ley 180 of 2025 and Resolución 61 of 2026 \
    had repealed the rule that asked for it"

/-- What the decree asked of the child of a parent who became Cuban by naturalisation. -/
def childhood : Blocker :=
  .gap "article 16 of the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, in the \
    wording that the Decreto 1815 of 1944 gave it, so far as it was in force from 13 July 1992 to \
    3 January 2016 and from 16 September to 31 October 2026, and which the text mirror records as \
    not held: whether the child of a parent who became Cuban by naturalisation had to show that \
    they had no other citizenship"

/-- Until 9 April 2019, whether another citizenship held from birth could be kept. -/
def admitted : Blocker :=
  .human c32 "No se admitirá la doble ciudadanía."
    "Whether a Cuban with another citizenship since birth could keep both as an adult, until 9 \
    April 2019. The first sentence of article 32 of the Constitution of 1976 can be read alone, \
    as a ban on every case of two citizenships, and then this person could not keep both. Or it \
    can be read with the second, which draws from it one consequence, the loss of the Cuban \
    citizenship on acquiring a foreign one. This person acquires none, so nothing makes them \
    choose."

/-- From 10 April 2019 to 31 October 2026, whether another citizenship held from birth could be
kept. -/
def causes : Blocker :=
  .human c38 "salvo por causas legalmente establecidas"
    "Whether a Cuban with another citizenship since birth could keep both as an adult, from 10 \
    April 2019 to 31 October 2026. Article 38 of the Constitution leaves the causes of loss to \
    the law, and the law held for those days is article 33 of the Decreto 358 of 1944. It can be \
    read as the list of causes: it names one who accepted another citizenship and the naturalised \
    Cuban with two, so this person keeps both. Or it can be read as a procedure for causes that \
    the Constitution of 1940 set, and then no law held lists the causes, and no written rule read \
    says whether this person has to choose. The Ley 51 of 1985, on the civil registry, does not \
    settle it: it enters a loss on the document that causes it, and names no cause."

/-- Until 31 October 2026, whether a Cuban by naturalisation could keep the citizenship they had
from birth. -/
def kept : Blocker :=
  .human r33 "del naturalizado que tuviere doble ciudadanía"
    "Whether a Cuban by naturalisation could keep the citizenship they had from birth, until 31 \
    October 2026. Article 33 of the Decreto 358 of 1944 has the Minister declare that a \
    naturalised Cuban with two citizenships has lost the Cuban one. It can be read as in force \
    until Ley 172/2024 repealed the decree, and then they could not keep both. Or it can be read \
    as the procedure for a cause that the Constitution of 1940 set and the later ones do not: \
    article 32 of that of 1976 and article 36 of that of 2019 speak only of acquiring another \
    citizenship, which this person does not do."

/-- Until 3 January 2016, the husband or wife of a Cuban gives up the other citizenship first. -/
def spouse1992 : Exception Local Answer :=
  { name := "spouse-of-a-cuban"
    summary := "A foreign national naturalised as the husband or wife of a Cuban, under the \
      Constitution of 1976."
    basis := [c32, r8b]
    applies := fun _ l => l.standing == .spouse
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .determined true [r8b]
          fromBirth := .undetermined [admitted] }
        [c32, r8b] }

/-- Until 3 January 2016, the child of a parent who became Cuban by naturalisation. -/
def child1992 : Exception Local Answer :=
  { name := "child-of-a-naturalised-parent"
    summary := "A person born abroad who is naturalised because a parent was while they were under \
      age, under the Constitution of 1976."
    basis := [c32, r8g, s7]
    applies := fun _ l => l.standing == .child
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .undetermined [childhood, asked, renouncing]
          fromBirth := .undetermined [admitted] }
        [c32, r8g] }

/-- Until 3 January 2016, a Cuban by naturalisation with a citizenship from birth. -/
def naturalised1992 : Exception Local Answer :=
  { name := "naturalised-citizen"
    summary := "A Cuban by naturalisation who still holds the citizenship they had from birth, \
      under the Constitution of 1976."
    basis := [c32, c30, r8a, s7, r33]
    applies := fun _ l => l.standing == .naturalised
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .undetermined [asked, renouncing]
          fromBirth := .undetermined [kept] }
        [c32, r33] }

/-- From 13 July 1992 to 3 January 2016: the Constitution of 1976 takes the citizenship of one who
acquires another. What was asked of one who is naturalised is open. -/
def underOldConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 7, day := 13 }
        stop := some { year := 2016, month := 1, day := 3 } }
    general :=
      { name := "lost-under-the-constitution-of-1976"
        summary := "Any other citizen or applicant, under the Constitution of 1976."
        basis := [c32, c30, r8a, s7]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .loses [c32]
              naturalising := .undetermined [asked, renouncing]
              fromBirth := .undetermined [admitted] }
            [c32] }
    exceptions := [spouse1992, child1992, naturalised1992] }

/-- From 4 January 2016 to 9 April 2019, a Cuban by naturalisation with a citizenship from birth. -/
def naturalised2016 : Exception Local Answer :=
  { name := "naturalised-citizen"
    summary := "A Cuban by naturalisation who still holds the citizenship they had from birth, \
      under the Constitution of 1976."
    basis := [c32, c30, s7, g138, r33]
    applies := fun _ l => l.standing == .naturalised
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .determined true [s7, g138]
          fromBirth := .undetermined [kept] }
        [c32, s7, g138, r33] }

/-- From 4 January 2016 to 9 April 2019: the same, and every foreign national who is naturalised
gives up the other citizenship. -/
def underOldRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 2016, month := 1, day := 4 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "lost-under-the-constitution-of-1976"
        summary := "Any other citizen or applicant, under the Constitution of 1976."
        basis := [c32, c30, s7, g138]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .loses [c32]
              naturalising := .determined true [s7, g138]
              fromBirth := .undetermined [admitted] }
            [c32, s7, g138] }
    exceptions := [naturalised2016] }

/-- From 10 April 2019 to 15 September 2026, a Cuban by naturalisation with a citizenship from
birth. -/
def naturalised2019 : Exception Local Answer :=
  { name := "naturalised-citizen"
    summary := "A Cuban by naturalisation who still holds the citizenship they had from birth, \
      before Ley 172/2024 came into force."
    basis := [c36, c35, c38, s7, g138, r33]
    applies := fun _ l => l.standing == .naturalised
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .determined true [c35, s7, g138]
          fromBirth := .undetermined [kept] }
        [c36, c35, s7, g138, r33] }

/-- From 10 April 2019 to 15 September 2026: the Constitution keeps the citizenship of one who
acquires another, and every foreign national who is naturalised gives up the other one. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2026, month := 9, day := 15 } }
    general :=
      { name := "kept-by-the-constitution"
        summary := "Any other citizen or applicant, before Ley 172/2024 came into force."
        basis := [c36, c35, c38, s7, g138, r33]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .keeps [c36]
              naturalising := .determined true [c35, s7, g138]
              fromBirth := .undetermined [causes] }
            [c36, c35, s7, g138] }
    exceptions := [naturalised2019] }

/-- From 16 September to 31 October 2026, the husband or wife of a Cuban gives up the other
citizenship first. -/
def spouse2026 : Exception Local Answer :=
  { name := "spouse-of-a-cuban"
    summary := "A foreign national naturalised as the husband or wife of a Cuban, before Ley \
      172/2024 came into force."
    basis := [c36, c35, c38, r8b]
    applies := fun _ l => l.standing == .spouse
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .determined true [c35, r8b]
          fromBirth := .undetermined [causes] }
        [c36, c35, r8b] }

/-- From 16 September to 31 October 2026, the child of a parent who became Cuban by naturalisation.
-/
def child2026 : Exception Local Answer :=
  { name := "child-of-a-naturalised-parent"
    summary := "A person born abroad who is naturalised because a parent was while they were under \
      age, before Ley 172/2024 came into force."
    basis := [c36, c35, c38, r8g]
    applies := fun _ l => l.standing == .child
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .undetermined [childhood, intent]
          fromBirth := .undetermined [causes] }
        [c36, r8g] }

/-- From 16 September to 31 October 2026, a Cuban by naturalisation with a citizenship from birth.
-/
def naturalised2026 : Exception Local Answer :=
  { name := "naturalised-citizen"
    summary := "A Cuban by naturalisation who still holds the citizenship they had from birth, \
      before Ley 172/2024 came into force."
    basis := [c36, c35, c38, r8a, r33]
    applies := fun _ l => l.standing == .naturalised
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .undetermined [intent]
          fromBirth := .undetermined [kept] }
        [c36, r33] }

/-- From 16 September to 31 October 2026: the Constitution keeps the citizenship of one who
acquires another, and the rule that had every applicant give up the other one is repealed. -/
def underRegistryLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 9, day := 16 }
        stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "kept-by-the-constitution"
        summary := "Any other citizen or applicant, before Ley 172/2024 came into force."
        basis := [c36, c35, c38, r8a, r33]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .keeps [c36]
              naturalising := .undetermined [intent]
              fromBirth := .undetermined [causes] }
            [c36] }
    exceptions := [spouse2026, child2026, naturalised2026] }

/-- From 1 November 2026: Ley 172/2024 settles the three parts. -/
def underCitizenshipLaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "kept-by-the-citizenship-law"
        summary := "Any citizen or applicant, since Ley 172/2024 came into force."
        basis := [c36, keeping, several, requirements, formalities, losses, deprivations]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .keeps [c36, keeping, losses]
              naturalising := .determined false [requirements, formalities]
              fromBirth := .determined true [losses, deprivations, keeping, several] }
            [c36, keeping, requirements, formalities, losses, deprivations, several] } }

/-- Cuba's dual citizenship cell. The standard citizen is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 7, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => { standing := .ordinary }
    versions :=
      [underOldConstitution, underOldRegulation, underConstitution, underRegistryLaw,
        underCitizenshipLaw] }

end OWL.World.CU.Cells.CivicCitizenshipDual
