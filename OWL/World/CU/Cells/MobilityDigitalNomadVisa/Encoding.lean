import OWL.World.CU.Cells.MobilityDigitalNomadVisa.Local

/-!
# Cuba's remote work visa: the encoding

From 1 November 2026 Ley 171/2024, the Ley de Migración, and Decreto 136/2025, its regulation, list
the classifications under which a foreigner may enter Cuba or live there, and the visas that go
with them. None is for people who work remotely for employers or clients abroad, so the topic does
not apply: the answer cites the lists.
-/

namespace OWL.World.CU.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- Ley 171/2024, article 33: the three classifications of foreigners who are not residents. -/
def m33 : Cite :=
  { source := "CU", provision := "goc-2026-290-o39/articulo-33", version := "2026-11-01"
    language := "es"
    quote := "Artículo 33. Los extranjeros comprendidos en la categoría migratoria de no residente \
      se clasifican en: a) Visitantes; b) diplomáticos; e c) invitados." }

/-- Ley 171/2024, article 34: the five classifications of foreigners who are residents. -/
def m34 : Cite :=
  { source := "CU", provision := "goc-2026-290-o39/articulo-34", version := "2026-11-01"
    language := "es"
    quote := "Artículo 34. Los extranjeros comprendidos en la categoría migratoria de residente se \
      clasifican en: a) Residente temporal; b) residente de inmobiliaria; c) residente \
      humanitario; d) residente provisional; y e) residente permanente." }

/-- Ley 171/2024, article 72: the types of visa are those of the classifications and
subclassifications, which the regulation sets. -/
def m72 : Cite :=
  { source := "CU", provision := "goc-2026-290-o39/articulo-72", version := "2026-11-01"
    language := "es"
    quote := "Artículo 72. Los tipos de visas se corresponden con las clasificaciones y \
      subclasificaciones migratorias de los extranjeros y las actividades que solicitan \
      realizar en el territorio nacional, que se establecen por el Reglamento de la \
      presente Ley." }

/-- Decreto 136/2025, article 70: the subclassifications of foreigners who are not residents. -/
def r70 : Cite :=
  { source := "CU", provision := "goc-2026-293-o39/articulo-70", version := "2026-11-01"
    language := "es"
    quote := "Artículo 70. Los extranjeros comprendidos en la categoría migratoria de no \
      residente, dentro de las clasificaciones, tienen las subclasificaciones siguientes: \
      1. Visitantes: a) Turistas; b) transeúntes; c) pasajeros en tránsito o transbordo; \
      d) tripulantes; y e) participantes en eventos no gubernamentales. 2. Diplomáticos: \
      a) Agentes diplomáticos y consulares y sus familiares; b) funcionarios de Naciones \
      Unidas y de otros organismos internacionales; c) consejeros y agregados comerciales, \
      culturales, de prensa, militares, navales o aéreos; d) delegados a congresos o \
      conferencias internacionales o de carácter diplomático; e) personal técnico, \
      administrativo y de servicio, servidumbre particular de la Misión o de sus agentes \
      diplomáticos o consulares; f) personal de clasificación equivalente de las Naciones \
      Unidas y de otros organismos acreditados ante el Gobierno de la República de Cuba; \
      g) agentes diplomáticos en tránsito y sus familiares; h) personal técnico, \
      administrativo y de servicio, servidumbre particular de la Misión o de sus agentes \
      diplomáticos o consulares en tránsito; y i) funcionarios de gobiernos extranjeros en \
      Misión Oficial de su Gobierno en la República de Cuba, no agentes diplomáticos. 3. \
      Invitados: a) Extranjeros participantes en eventos internacionales; y b) extranjeros \
      invitados por el Estado y Gobierno cubanos, o el Comité Central del Partido \
      Comunista de Cuba, la Unión de Jóvenes Comunistas, organizaciones políticas, \
      sociales y de masas o de base asociativa de carácter profesional y con fines \
      públicos, y máximos directivos de los organismos de la Administración Central del \
      Estado." }

/-- Decreto 136/2025, article 96: the classifications and subclassifications of residents. -/
def r96 : Cite :=
  { source := "CU", provision := "goc-2026-293-o39/articulo-96", version := "2026-11-01"
    language := "es"
    quote := "Artículo 96. Para los extranjeros comprendidos en la categoría migratoria de \
      residentes, se establecen las clasificaciones y subclasificaciones siguientes: 1. \
      Residente Temporal: a) Técnicos y científicos; b) estudiantes y becarios \
      extranjeros; c) artistas de profesión; d) deportistas, auxiliares de equipos de \
      deportes e integrantes de delegaciones deportivas; e) periodistas, corresponsales, \
      representantes de la prensa, cine, televisión y otros medios de difusión; f) \
      religiosos y representantes de cualquier culto, religión o secta religiosa; g) \
      comerciantes, representantes y los que desempeñan cargos de confianza; h) empleados; \
      i) inversionistas y hombres de negocios; j) cooperantes; y k) familiar acompañante. \
      2. Residente Humanitario: a) Extranjero atendido por la Oficina del Alto Comisionado \
      de las Naciones Unidas para los Refugiados Habana; b) extranjero en estado de \
      vulnerabilidad; y c) extranjero bajo protección temporal, por razones humanitarias. \
      3. Residente de Inmobiliaria. 4. Residente Provisional. 5. Residente Permanente." }

/-- Decreto 136/2025, article 195: the eight kinds of visa. -/
def r195 : Cite :=
  { source := "CU", provision := "goc-2026-293-o39/articulo-195", version := "2026-11-01"
    language := "es"
    quote := "Artículo 195. Las visas, según la clasificación migratoria de los extranjeros que \
      las solicitan, se clasifican de acuerdo con las nomenclaturas siguientes: a) \
      Visitantes; b) diplomáticos; c) invitados; d) residente temporal; e) residente de \
      inmobiliaria; f) residente humanitario; g) residente provisional; y h) residente \
      permanente." }

/-- Where the law was searched for a visa or permit for remote work, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at 2477e0f, the thirty-four norms it holds, every provision and wording: \
    teletrabaj, a distancia, remot, nómada, visa, visado, subclasificaci, permiso de trabajo, \
    solvencia"]

/-- The rule from 1 November 2026, when Ley 171/2024 and Decreto 136/2025 came into force. -/
def sinceMigrationLaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "no-remote-work-permit"
        summary := "Any foreigner who works remotely for employers or clients abroad."
        basis := [m33, m34, m72, r70, r96, r195]
        searched := searches
        outcome := fun _ _ =>
          .notApplicable
            "Cuba sets up no visa or permit for people who work remotely for employers or clients \
              abroad." [m33, m34, m72, r70, r96, r195] } }

/-- Cuba's remote work visa cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2026, month := 11, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceMigrationLaw] }

end OWL.World.CU.Cells.MobilityDigitalNomadVisa
