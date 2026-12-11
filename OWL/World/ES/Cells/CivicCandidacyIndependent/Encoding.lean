import OWL.World.ES.Cells.CivicCandidacyIndependent.Local

/-!
# Spain's independent candidacy: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 57.1 makes the Crown
hereditary, so the voters elect no head of state. Article 66.1 forms the Cortes Generales of the
Congreso de los Diputados and the Senado. The voters elect the Diputados (article 68.1) and four
Senadores in each province (article 69.2). Until 20 June 1985 the eighth transitional provision
held elections under the earlier electoral rules, which the text mirror does not hold, so until
then both chambers are a gap.

From 21 June 1985 article 44.1 of the Organic Law 5/1985 on the general electoral regime lets
groups of voters put forward candidates, and article 169.3 asks such a group for the signatures of
at least 1 per cent of the registered voters of the constituency, for the Congreso and the Senado
alike. No text sets a deposit. The Provincial electoral board receives the candidatures and
proclaims those that meet the written requirements (articles 47 and 169.1).
-/

namespace OWL.World.ES.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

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

/-- Constitution, article 68.1: the voters elect the Diputados. -/
def c68 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "El Congreso se compone de un mínimo de 300 y un máximo de 400 Diputados, elegidos \
      por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la \
      ley." }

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

/-- Organic Law 5/1985 on the general electoral regime, article 8.2: the electoral boards make
up the electoral administration. -/
def l8 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-8", version := "1985-06-21"
    language := "es"
    quote := "Integran la Administración Electoral las Juntas Electorales, Central, Provincial, de \
      Zona y, en su caso, de Comunidad Autónoma, así como las Mesas Electorales." }

/-- The electoral law, article 44.1: who may put forward candidates. -/
def l44 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "1985-06-21"
    language := "es"
    quote := "Pueden presentar candidatos o listas de candidatos:" }

/-- The electoral law, article 44.1 c): groups of voters, on the conditions the special
provisions set. -/
def l44c : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "1985-06-21"
    language := "es"
    quote := "Las agrupaciones de electores que reúnan los requisitos establecidos por las \
      disposiciones especiales de la presente Ley." }

/-- The electoral law, article 46.8: a group of voters' candidature comes with proof of the
signatures. -/
def l46 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-46", version := "1985-06-21"
    language := "es"
    quote := "Las candidaturas presentadas por agrupaciones de electores deben acompañarse de los \
      documentos acreditativos del número de firmas legalmente exigido para su participación en \
      las elecciones." }

/-- The electoral law, article 47.3: the boards proclaim the candidates. -/
def l47 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-47", version := "1985-06-21"
    language := "es"
    quote := "Las Juntas Electorales competentes realizan la proclamación de candidatos" }

/-- The electoral law, article 47.4: no candidature that fails the written requirements is
proclaimed. -/
def l47refuse : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-47", version := "1985-06-21"
    language := "es"
    quote := "No procederá la proclamación de candidaturas que incumplan los requisitos señalados \
      en los artículos anteriores o los que establecen las disposiciones especiales de esta Ley." }

/-- The electoral law, article 169.1: the Provincial board receives and proclaims the
candidatures for both chambers. -/
def l169board : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaynueve", version := "1985-06-21"
    language := "es"
    quote := "Para las elecciones al Congreso de los Diputados y al Senado la Junta Electoral \
      competente para todas las operaciones previstas en el Título I, Capítulo VI, Sección II de \
      esta Ley, en relación a la presentación y proclamación de candidatos es la Junta Electoral \
      Provincial." }

/-- The electoral law, article 169.3, as first worded: the signatures of 1 per cent of the
registered voters of the constituency. -/
def l169y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaynueve", version := "1985-06-21"
    language := "es"
    quote := "Para presentar candidaturas, las agrupaciones de electores necesitaran, al menos, la \
      firma del 1 por 100 de los inscritos en el censo electoral de la circunscripción." }

/-- The electoral law, article 169.1, in the wording of 30 January 2011, unchanged. -/
def l169boardy2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaynueve", version := "2011-01-30"
    language := "es"
    quote := "Para las elecciones al Congreso de los Diputados y al Senado la Junta Electoral \
      competente para todas las operaciones previstas en el Título I, Capítulo VI, Sección II de \
      esta Ley, en relación a la presentación y proclamación de candidatos es la Junta Electoral \
      Provincial." }

/-- The electoral law, article 169.3, in the wording of 30 January 2011: the same 1 per cent,
written as a sign. -/
def l169y2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaynueve", version := "2011-01-30"
    language := "es"
    quote := "Para presentar candidaturas, las agrupaciones de electores necesitarán, al menos, la \
      firma del 1 % de los inscritos en el censo electoral de la circunscripción." }

/-- The electoral law, article 171.1: the candidatures for the Senado are individual. -/
def l171 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosetentayuno", version := "1985-06-21"
    language := "es"
    quote := "Las candidaturas para el Senado son individuales a efectos de votación y escrutinio \
      aunque pueden agruparse en listas a efectos de presentación y campaña electoral." }

/-- The electoral law, article 44.1, in the wording of 30 January 2011, unchanged. -/
def l44y2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2011-01-30"
    language := "es"
    quote := "Pueden presentar candidatos o listas de candidatos:" }

/-- The electoral law, article 44.1 c), in the wording of 30 January 2011, unchanged. -/
def l44cy2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2011-01-30"
    language := "es"
    quote := "Las agrupaciones de electores que reúnan los requisitos establecidos por las \
      disposiciones especiales de la presente Ley." }

/-- The electoral law, article 46.8, in the wording of 12 March 2003, unchanged. -/
def l46y2003 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-46", version := "2003-03-12"
    language := "es"
    quote := "Las candidaturas presentadas por agrupaciones de electores deben acompañarse de los \
      documentos acreditativos del número de firmas legalmente exigido para su participación en \
      las elecciones." }

/-- The electoral law, article 171.1, in the wording of 5 November 2010, unchanged. -/
def l171y2010 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosetentayuno", version := "2010-11-05"
    language := "es"
    quote := "Las candidaturas para el Senado son individuales a efectos de votación y escrutinio \
      aunque pueden agruparse en listas a efectos de presentación y campaña electoral." }

/-- The earlier electoral rules, which the mirror does not hold. -/
def decree1977 : Blocker :=
  .gap "the Real Decreto-ley 20/1977 of 18 March on electoral rules, which the eighth \
    transitional provision of the Constitution applied to elections until the Organic Law on the \
    General Electoral Regime repealed it, and which the text mirror does not hold"

/-- Where the law was searched for a deposit, and for what. -/
abbrev depositSearches : List String :=
  ["text mirror, ES at 9d06deb, boe-a-1985-11672, every provision in every wording: depósito, \
    fianza, caución, consignación",
   "text mirror, ES at 9d06deb, every norm, every provision in every wording: candidat in the \
    same paragraph as depósito, fianza, caución or consignación"]

/-- Before the electoral law: the earlier electoral rules are not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "independiente"
        summary := "A citizen who belongs to no party, before the electoral law of 1985."
        basis := [a56, a57, c66, c68, c69, cdt8]
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber := .undetermined [decree1977]
              upperChamber := .undetermined [decree1977] }
            [a56, a57, c66, c68, c69, cdt8] } }

/-- The electoral law as first worded: a group of voters puts the candidate forward with the
signatures of 1 per cent of the constituency's registered voters. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 2011, month := 1, day := 29 } }
    general :=
      { name := "independiente"
        summary := "A citizen who belongs to no party, under the electoral law."
        basis := [a56, a57, c66, c68, c69, l8, l44, l44c, l46, l47, l47refuse, l169board,
          l169y1985, l171]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber :=
                .determined
                  (.independent
                    (.determined
                      [.members .electorate
                        (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                                  bound := .atLeast })]
                      [l44, l44c, l169y1985, l46])
                    (.noRule depositSearches [l169y1985])
                    (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
                  [c68, l44, l44c, l169y1985]
              upperChamber :=
                .determined
                  (.independent
                    (.determined
                      [.members .electorate
                        (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                                  bound := .atLeast })]
                      [l44, l44c, l169y1985, l46, l171])
                    (.noRule depositSearches [l169y1985])
                    (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
                  [c69, l44, l44c, l169y1985, l171] }
            [a56, a57, c66, c68, c69, l44, l44c, l169y1985, l171] } }

/-- From 30 January 2011: the same 1 per cent, in article 169.3's new wording. -/
def since2011 : Rule Local Answer :=
  { inForce := { start := { year := 2011, month := 1, day := 30 } }
    general :=
      { name := "independiente"
        summary := "A citizen who belongs to no party, under the electoral law."
        basis := [a56, a57, c66, c68, c69, l8, l44y2011, l44cy2011, l46y2003, l47, l47refuse,
          l169boardy2011, l169y2011, l171y2010]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber :=
                .determined
                  (.independent
                    (.determined
                      [.members .electorate
                        (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                                  bound := .atLeast })]
                      [l44y2011, l44cy2011, l169y2011, l46y2003])
                    (.noRule depositSearches [l169y2011])
                    (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
                  [c68, l44y2011, l44cy2011, l169y2011]
              upperChamber :=
                .determined
                  (.independent
                    (.determined
                      [.members .electorate
                        (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                                  bound := .atLeast })]
                      [l44y2011, l44cy2011, l169y2011, l46y2003, l171y2010])
                    (.noRule depositSearches [l169y2011])
                    (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
                  [c69, l44y2011, l44cy2011, l169y2011, l171y2010] }
            [a56, a57, c66, c68, c69, l44y2011, l44cy2011, l169y2011, l171y2010] } }

/-- Spain's independent candidacy cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985, since2011] }

end OWL.World.ES.Cells.CivicCandidacyIndependent
