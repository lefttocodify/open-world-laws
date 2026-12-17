import OWL.World.ES.Cells.CivicVotingAge.Local

/-!
# Spain's voting age: the encoding

The head of state is the King, whose Crown is hereditary, so no election chooses the head of state.
The Congress and four senators in each province are elected by direct suffrage. From 29 December
1978 the Constitution rules the age for the vote: its eighth transitional provision applies the
earlier electoral rules with that point excepted, article 12 is the only age the Constitution sets,
eighteen, and its repealing provision removes any earlier rule that says otherwise. Those earlier
rules, the Real Decreto-ley 20/1977, give the vote to the Spaniards of age who are in the census,
and name no day by which the age must be reached. Who is in the census is a matter for the rules on
its revision that the decree keeps, which the text mirror does not hold, so the day is a gap. From
21 June 1985 the Organic Law on the General Electoral Regime gives the vote to Spaniards who are of
age, and lets a voter whom the register holds as a minor vote if they have turned eighteen on the
date of the vote. From 15 March 1991 the lists of voters hold only those who are of age on the date
of the vote.
-/

namespace OWL.World.ES.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- Constitution, article 1.3: a parliamentary monarchy. -/
def a1 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-1", version := "1978-12-29"
    language := "es"
    quote := "La forma política del Estado español es la Monarquía parlamentaria." }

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

/-- Constitution, article 12: Spaniards come of age at eighteen. -/
def a12 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-12", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son mayores de edad a los dieciocho años." }

/-- Constitution, article 69.2: four senators in each province, elected by direct suffrage. -/
def a69 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "En cada provincia se elegirán cuatro Senadores por sufragio universal, libre, \
      igual, directo y secreto por los votantes de cada una de ellas, en los términos que señale \
      una ley orgánica." }

/-- Constitution, eighth transitional provision, paragraph 3: the earlier rules apply to
elections, but for what the Constitution itself provides on the age for the vote. -/
def t8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad, con las solas excepciones de que en \
      lo referente a inelegibilidades e incompatibilidades se aplicará directamente lo previsto \
      en el inciso segundo de la letra b) del apartado 1 del artículo 70 de la Constitución, así \
      como lo dispuesto en la misma respecto a la edad para el voto y lo establecido en el \
      artículo 69,3." }

/-- Real Decreto-ley 20/1977, article 2.Uno, as first published: the vote of the Spaniards of age
who are in the census. -/
def d2 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-2", version := "1977-03-24"
    language := "es"
    quote := "Serán electores todos los españoles mayores de edad incluidos en el Censo y que se \
      hallen en pleno uso de sus derechos civiles y políticos." }

/-- Real Decreto-ley 20/1977, fourth transitional provision, as first published: the revision of
the census goes on under the rules that governed it. -/
def dt4 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/disposicion-transitoria-cuarta"
    version := "1977-03-24", language := "es"
    quote := "La revisión del Censo proseguirá de acuerdo con las normas que ahora la rigen" }

/-- Constitution, repealing provision, paragraph 3: whatever opposes the Constitution is
repealed. -/
def repeal : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-derogatoria"
    version := "1978-12-29", language := "es"
    quote := "Asimismo quedan derogadas cuantas disposiciones se opongan a lo establecido en esta \
      Constitución." }

/-- Organic Law on the General Electoral Regime, article 1.1 a), in its wording of 21 June 1985:
the law applies to the elections of Deputies and Senators. -/
def l1 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-1", version := "1985-06-21"
    language := "es"
    quote := "La presente Ley Orgánica es de aplicación: a) A las elecciones de Diputados y \
      Senadores a Cortes Generales sin perjuicio de lo dispuesto en los Estatutos de Autonomía \
      para la designación de los Senadores previstos en el artículo 69.5 de la Constitución." }

/-- Article 1.1 a), in its wording of 4 April 1987: the same words. -/
def l1y1987 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-1", version := "1987-04-04"
    language := "es"
    quote := "La presente Ley Orgánica es de aplicación: a) A las elecciones de Diputados y \
      Senadores a Cortes Generales sin perjuicio de lo dispuesto en los Estatutos de Autonomía \
      para la designación de los Senadores previstos en el artículo 69.5 de la Constitución." }

/-- Article 2.1, in its wording of 21 June 1985: the vote belongs to Spaniards who are of age. -/
def l2 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-2", version := "1985-06-21"
    language := "es"
    quote := "El derecho de sufragio corresponde a los españoles mayores de edad que no estén \
      comprendidos en ninguno de los supuestos previstos en el artículo siguiente." }

/-- Article 85.2, in its wording of 21 June 1985: eighteen on the date of the vote. -/
def l85 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-85", version := "1985-06-21"
    language := "es"
    quote := "Los inscritos como menores en el censo electoral pueden ejercer su derecho de \
      sufragio si en la fecha de la votación han cumplido ya dieciocho años." }

/-- Article 85.2, in its wording of 15 March 1991: of age on the date of the vote. -/
def l85y1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-85", version := "1991-03-15"
    language := "es"
    quote := "Los ejemplares certificados de las listas del censo a los que se refiere el párrafo \
      anterior contendrán exclusivamente los ciudadanos mayores de edad en la fecha de la \
      votación." }

/-- The rules on the revision of the census that the decree of 1977 keeps, which the mirror does
not hold. -/
def census : Blocker :=
  .gap "the rules on the revision of the census of voters to which the fourth transitional \
    provision of the Real Decreto-ley 20/1977 of 18 March sends («las normas que ahora la \
    rigen»), so far as they were in force from 29 December 1978 to 20 June 1985, which the text \
    mirror does not hold: by which day a voter had to reach the age, since the decree names none"

/-- The Constitution, with the earlier electoral rules: the age is the Constitution's, and the day
by which it is reached waits for the rules on the census that the decree of 1977 keeps. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "general-election"
        summary := "A Spaniard, in a general election to the Cortes Generales."
        basis := [a1, a56, a57, t8, a12, repeal, a69, d2, dt4]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch."
                  [a1, a56, a57]
              lowerChamber := .determined { years := 18 } [t8, a12, repeal]
              upperChamber := .determined { years := 18 } [t8, a12, repeal, a69]
              reckoned := .undetermined [census] }
            [a1, a56, a57, t8, a12, repeal, a69, d2, dt4] } }

/-- The Organic Law on the General Electoral Regime, in its first wording. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 1991, month := 3, day := 14 } }
    general :=
      { name := "general-election"
        summary := "A Spaniard, in a general election to the Cortes Generales."
        basis := [a1, a56, a57, l1, l2, a12, a69, l85]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch."
                  [a1, a56, a57]
              lowerChamber := .determined { years := 18 } [l1, l2, a12]
              upperChamber := .determined { years := 18 } [l1, l2, a12, a69]
              reckoned := .determined .onTheDay [l85] }
            [a1, a56, a57, l1, l2, a12, a69, l85] } }

/-- The Organic Law on the General Electoral Regime, from the wording of article 85 of 15 March
1991. -/
def since1991 : Rule Local Answer :=
  { inForce := { start := { year := 1991, month := 3, day := 15 } }
    general :=
      { name := "general-election"
        summary := "A Spaniard, in a general election to the Cortes Generales."
        basis := [a1, a56, a57, l1y1987, l2, a12, a69, l85y1991]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch."
                  [a1, a56, a57]
              lowerChamber := .determined { years := 18 } [l1y1987, l2, a12]
              upperChamber := .determined { years := 18 } [l1y1987, l2, a12, a69]
              reckoned := .determined .onTheDay [l85y1991] }
            [a1, a56, a57, l1y1987, l2, a12, a69, l85y1991] } }

/-- Spain's voting-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985, since1991] }

end OWL.World.ES.Cells.CivicVotingAge
