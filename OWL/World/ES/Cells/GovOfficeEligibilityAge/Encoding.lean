import OWL.World.ES.Cells.GovOfficeEligibilityAge.Local

/-!
# Spain's eligibility age for office: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 57.1 makes the Crown
hereditary, so there is no elected head of state. Article 68.5 makes electors and eligible all the
Spaniards in full use of their political rights, and states no age. Until 20 June 1985 the eighth
transitional provision held elections under the earlier electoral rules, which the text mirror
does not hold, so until then both chambers are a gap.

From 21 June 1985 article 6.1 of the Organic Law 5/1985 on the general electoral regime makes
eligible the Spaniards of age who are electors, and article 12 of the Constitution sets the age
of majority at eighteen, so eighteen is the minimum age for the Congreso and for the Senadores the
voters elect.
-/

namespace OWL.World.ES.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- Constitution, article 12: the age of majority. -/
def c12 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-12", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son mayores de edad a los dieciocho años." }

/-- Constitution, article 56.1: the King is the head of state. -/
def a56 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "El Rey es el Jefe del Estado, símbolo de su unidad y permanencia" }

/-- Constitution, article 57.1: the Crown is hereditary. -/
def a57 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de \
      Borbón, legítimo heredero de la dinastía histórica." }

/-- Constitution, article 66.1: the Cortes Generales are the Congreso and the Senado. -/
def c66 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-66", version := "1978-12-29"
    language := "es"
    quote := "Las Cortes Generales representan al pueblo español y están formadas por el Congreso \
      de los Diputados y el Senado." }

/-- Constitution, article 68.5: electors and eligible are the Spaniards in full use of their
political rights. -/
def c68 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos \
      políticos." }

/-- Constitution, article 69.2: the voters of each province elect four Senadores. -/
def c69 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "En cada provincia se elegirán cuatro Senadores por sufragio universal, libre, \
      igual, directo y secreto por los votantes de cada una de ellas, en los términos que señale \
      una ley orgánica." }

/-- Constitution, eighth transitional provision, paragraph 3: until a law develops articles 68
and 69, elections follow the rules in force before. -/
def cdt8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Organic Law 5/1985 on the general electoral regime, article 1.1 a): it applies to the
elections of Diputados and Senadores. -/
def l1 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-1", version := "1985-06-21"
    language := "es"
    quote := "A las elecciones de Diputados y Senadores a Cortes Generales sin perjuicio de lo \
      dispuesto en los Estatutos de Autonomía para la designación de los Senadores previstos en el \
      artículo 69.5 de la Constitución." }

/-- The electoral law, article 6.1: the eligible are the Spaniards of age who are electors. -/
def l6 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-6", version := "1985-06-21"
    language := "es"
    quote := "Son elegibles los españoles mayores de edad, que poseyendo la cualidad de elector, \
      no se encuentren incursos en alguna de las siguientes causas de inelegibilidad:" }

/-- The earlier electoral rules, which the mirror does not hold. -/
def decree1977 : Blocker :=
  .gap "the Real Decreto-ley 20/1977 of 18 March on electoral rules, which the eighth \
    transitional provision of the Constitution applied to elections until the Organic Law on the \
    General Electoral Regime repealed it, and which the text mirror does not hold"

/-- Before the electoral law: the earlier electoral rules are not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "cortes-generales"
        summary := "The head of state and the two chambers, before the electoral law of 1985."
        basis := [a56, a57, c66, c68, c69, cdt8]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber := .undetermined [decree1977]
              upperChamber := .undetermined [decree1977] }
            [a56, a57, c66, c68, c69, cdt8] } }

/-- The electoral law: the Spaniards of age who are electors, from eighteen. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 } }
    general :=
      { name := "cortes-generales"
        summary := "The head of state and the two chambers, under the electoral law."
        basis := [a56, a57, c66, c68, c69, c12, l1, l6]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber := .determined { years := 18 } [l6, c12, l1, c68]
              upperChamber := .determined { years := 18 } [l6, c12, l1, c69] }
            [a56, a57, c66, l6, c12, l1, c68, c69] } }

/-- Spain's eligibility-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985] }

end OWL.World.ES.Cells.GovOfficeEligibilityAge
