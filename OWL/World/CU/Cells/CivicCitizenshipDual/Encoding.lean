import OWL.World.CU.Cells.CivicCitizenshipDual.Local

/-!
# Cuba's dual citizenship: the encoding

A Cuban citizen who acquires another citizenship keeps the Cuban one: article 36 of the Constitution
says so from 10 April 2019, and article 14 of Ley 172/2024, the Ley de Ciudadanía, repeats it. The
cell has two versions:

- Until 31 October 2026 the two other parts, on naturalisation and on another citizenship held from
  birth, wait for the Decreto 358 of 1944, the Reglamento de Ciudadanía, which the text mirror does
  not hold.
- From 1 November 2026 the lists of Ley 172/2024 settle them. No requirement of naturalisation is to
  give up another citizenship, and no cause of loss or deprivation is to hold one from birth.

No class has an answer of its own, so there is no exception.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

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

/-- The regulation of 1944, for what it asked of a foreign national who was naturalised. -/
def decreeNaturalising : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 10 April 2019 to 31 \
    October 2026, and which the text mirror does not hold: whether naturalisation under article 35 \
    of the Constitution required giving up another citizenship"

/-- The regulation of 1944, for what it asked of a person with another citizenship from birth. -/
def decreeFromBirth : Blocker :=
  .gap "the Decreto 358, 'Reglamento de Ciudadanía', of 4 February 1944, which the third final \
    provision of Ley 172/2024 repeals, so far as it was in force from 10 April 2019 to 31 \
    October 2026, and which the text mirror does not hold: the causes of loss of citizenship that \
    article 38 of the Constitution leaves to the law, and whether one of them made a person with \
    another citizenship since birth choose between the two"

/-- From 10 April 2019 to 31 October 2026: the Constitution keeps the citizenship of one who
acquires another, and the rest waits for the Decreto 358 of 1944. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "kept-by-the-constitution"
        summary := "Any citizen or applicant, before Ley 172/2024 came into force."
        basis := [c36, c35, c38]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .keeps [c36]
              naturalising := .undetermined [decreeNaturalising]
              fromBirth := .undetermined [decreeFromBirth] }
            [c36] } }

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

/-- Cuba's dual citizenship cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underConstitution, underCitizenshipLaw] }

end OWL.World.CU.Cells.CivicCitizenshipDual
