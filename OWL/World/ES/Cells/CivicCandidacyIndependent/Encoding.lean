import OWL.World.ES.Cells.CivicCandidacyIndependent.Local

/-!
# Spain's independent candidacy: the encoding

Article 56.1 of the Constitution makes the King the head of state, and article 57.1 makes the Crown
hereditary, so the voters elect no head of state. Article 66.1 forms the Cortes Generales of the
Congreso de los Diputados and the Senado. The voters elect the Diputados (article 68.1) and four
Senadores in each province (article 69.2). Until 20 June 1985 the eighth transitional provision
held elections under the earlier electoral rules, the Real Decreto-ley 20/1977. Its articles 30.Tres
and 34.Cuatro let the voters of a district propose a list of candidates, or candidates for the
Senado, beside the parties, and the Provincial electoral board proclaims a candidature unless one
of the grounds that article 33.Dos lists applies. How many voters it takes is left to a person,
since article 30.Tres c) asks for a number «inferior al uno por mil» of the voters registered and
of five hundred at least. In a district whose election a judgment annulled, no new candidature may
stand.

From 21 June 1985 article 44.1 of the Organic Law 5/1985 on the general electoral regime lets
groups of voters put forward candidates, and article 169.3 asks such a group for the signatures of
at least 1 per cent of the registered voters of the constituency, for the Congreso and the Senado
alike. No text sets a deposit. The Provincial electoral board receives the candidatures and
proclaims those that meet the written requirements (articles 47 and 169.1). From 29 June 2002
article 44.4 bars the groups that in fact continue a party declared illegal. From 2 November 2016
a group that had signatures enough at the last general election needs no new ones for an election
called because the Congreso invested no President.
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

/-- Real Decreto-ley 20/1977, article 5.Uno, as first published: the electoral boards run the
elections. -/
def d5 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-5", version := "1977-03-24"
    language := "es"
    quote := "La organización electoral corresponderá a las Juntas Electorales, que se \
      denominarán Central, Provincial y de Zona." }

/-- Real Decreto-ley 20/1977, article 30.Uno, as first published: the lists for the Congreso go to
the Provincial board. -/
def d30 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-30", version := "1977-03-24"
    language := "es"
    quote := "Las candidaturas o listas de candidatos para la elección de Diputados se \
      presentarán mediante solicitud de proclamación ante la Junta Electoral Provincial" }

/-- Real Decreto-ley 20/1977, article 30.Tres c), as first published: the voters of the district may
propose a candidature, in a number the text puts below one in a thousand and at five hundred at
least. -/
def d30c : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-30", version := "1977-03-24"
    language := "es"
    quote := "Los electores del distrito incluídos en el censo en número inferior al uno por mil \
      de los censados y, en todo caso, al menos, de quinientos." }

/-- Real Decreto-ley 20/1977, article 33.Uno, as first published: the Provincial boards proclaim the
candidatures. -/
def d33 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-33", version := "1977-03-24"
    language := "es"
    quote := "Las Juntas Electorales Provinciales efectuarán la proclamación de candidaturas el \
      trigésimo día siguiente a la fecha de publicación de la convocatoria." }

/-- Real Decreto-ley 20/1977, article 33.Dos, as first published: the grounds on which a candidature
is not proclaimed. -/
def d33refuse : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-33", version := "1977-03-24"
    language := "es"
    quote := "Las Juntas Provinciales no proclamarán las candidaturas en las que concurra alguna \
      de las circunstancias siguientes:" }

/-- Real Decreto-ley 20/1977, article 34.Cuatro, as first published: the groups of voters may put
forward candidates for the Senado too. -/
def d34 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-34", version := "1977-03-24"
    language := "es"
    quote := "Únicamente podrán presentar candidatos: Las asociaciones, federaciones, coaliciones \
      y agrupaciones de electores a que se refiere el número tres del artículo treinta." }

/-- Real Decreto-ley 20/1977, article 34.Dos, as first published: the rules on the candidatures for
the Congreso hold for the Senado. -/
def d34rules : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-34", version := "1977-03-24"
    language := "es"
    quote := "La presentación y proclamación de candidatos para Senadores se ajustará a lo \
      dispuesto en los artículos anteriores con las especialidades que figuran en los apartados \
      siguientes." }

/-- Real Decreto-ley 20/1977, article 29.Cuatro a), as first published: in an election held again
after a judgment, no candidature but the earlier ones. -/
def d29 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-29", version := "1977-03-24"
    language := "es"
    quote := "En el primer supuesto de los apartados uno y dos, no podrán presentarse otras \
      candidaturas que las habidas en las elecciones anteriores" }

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

/-- The electoral law, article 44.1, in the wording of 29 June 2002, unchanged. -/
def l44y2002 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2002-06-29"
    language := "es"
    quote := "Pueden presentar candidatos o listas de candidatos:" }

/-- The electoral law, article 44.1 c), in the wording of 29 June 2002, unchanged. -/
def l44cy2002 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2002-06-29"
    language := "es"
    quote := "Las agrupaciones de electores que reúnan los requisitos establecidos por las \
      disposiciones especiales de la presente Ley." }

/-- The electoral law, article 44.4, as added from 29 June 2002: the groups that continue an illegal
party may put forward no candidature. -/
def l44bar2002 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2002-06-29"
    language := "es"
    quote := "No podrán presentar candidaturas las agrupaciones de electores que, de hecho, \
      vengan a continuar o suceder la actividad de un partido político declarado judicialmente \
      ilegal y disuelto, o suspendido." }

/-- The electoral law, article 46.8, in the wording of 15 March 1991, unchanged. -/
def l46y1991 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-46", version := "1991-03-15"
    language := "es"
    quote := "Las candidaturas presentadas por agrupaciones de electores deben acompañarse de los \
      documentos acreditativos del número de firmas legalmente exigido para su participación en \
      las elecciones." }

/-- The electoral law, article 44.4, in the wording of 30 January 2011: the same bar, for parties
too. -/
def l44bar2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44", version := "2011-01-30"
    language := "es"
    quote := "En todo caso, los partidos políticos, las federaciones o coaliciones de partidos, y \
      las agrupaciones de electores no podrán presentar candidaturas que, de hecho, vengan a \
      continuar o suceder la actividad de un partido político declarado judicialmente ilegal y \
      disuelto, o suspendido." }

/-- The electoral law, seventh additional provision, 2 c), from 2 November 2016: signatures
presented for the last general election serve again. -/
def l7c : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/disposicion-adicional-septima"
    version := "2016-11-02", language := "es"
    quote := "no necesitarán recabar de nuevo las firmas que exige el apartado 3 del artículo 169 \
      de esta Ley Orgánica para presentar candidaturas cuando ya las hubieran presentado para las \
      elecciones inmediatamente anteriores a Cortes Generales y el número de firmas válidas \
      hubiera superado el número exigido." }

/-- The electoral law, seventh additional provision, 1, from 2 November 2016: the elections it is
for. -/
def l7 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/disposicion-adicional-septima"
    version := "2016-11-02", language := "es"
    quote := "En el supuesto de elecciones a Cortes Generales como consecuencia de lo dispuesto \
      en el apartado 5 del artículo 99 de la Constitución" }

/-- How many voters of the district a candidature takes under the decree of 1977. -/
def signatures : Blocker :=
  .human d30c "en número inferior al uno por mil de los censados y, en todo caso, al menos, de \
    quinientos"
    "As written, the voters who propose a candidature are fewer than one in a thousand of those \
    registered in the district and five hundred at least, which no number meets in a district of \
    500,000 registered voters or fewer. Read as «no inferior», the one in a thousand is a least \
    number too. The text does not say which."

/-- An election held again in a district after a judgment annulled it, under the decree of
1977. -/
def rerun : Blocker :=
  .human d29 "no podrán presentarse otras candidaturas que las habidas en las elecciones anteriores"
    "The text gives an answer that a cell cannot write: no one may put forward a new candidature, \
    a party or a group of voters, and a candidate stands only in one that stood in the annulled \
    election."

/-- A group of voters that in fact continues a party declared illegal, from 29 June 2002. -/
def barred2002 : Blocker :=
  .human l44bar2002 "de hecho, vengan a continuar o suceder la actividad de un partido político"
    "The text gives an answer that a cell cannot write: such a group may put forward no \
    candidature, though another group of voters may. Whether a group in fact continues the party \
    is judged by the signs article 44.4 lists."

/-- The same group, under article 44.4 as worded from 30 January 2011. -/
def barred2011 : Blocker :=
  .human l44bar2011 "de hecho, vengan a continuar o suceder la actividad de un partido político"
    "The text gives an answer that a cell cannot write: such a group may put forward no \
    candidature, though another group of voters may. Whether a candidature in fact continues the \
    party is judged by the signs article 44.4 lists."

/-- A group of voters whose signatures for the last general election serve again. -/
def served : Blocker :=
  .human l7c "no necesitarán recabar de nuevo las firmas"
    "The text gives an answer that a cell cannot write: the promoters of the group put the \
    candidature forward with no new signature, since those of 1 per cent of the registered \
    voters that it presented for the last general election serve again."

/-- Where the law was searched for a deposit, and for what. -/
abbrev depositSearches : List String :=
  ["text mirror, ES at 9d06deb, boe-a-1985-11672, every provision in every wording: depósito, \
    fianza, caución, consignación",
   "text mirror, ES at 9d06deb, every norm, every provision in every wording: candidat in the \
    same paragraph as depósito, fianza, caución or consignación"]

/-- Where the decree of 1977 was searched for a deposit, and for what. -/
abbrev decreeSearches : List String :=
  ["text mirror, ES at 73bd99d, boe-a-1977-7445, every provision it holds a wording of: depósit, \
    deposit, fianza, caución, consign",
   "text mirror, ES at 73bd99d, the 18 norms that 9d06deb does not hold, every provision in every \
    wording: candidat in the same paragraph as depósito, fianza, caución or consignación"]

/-- An election held again in a district after a final judgment annulled it. -/
def repeated : Exception Local Answer :=
  { name := "eleccion-anulada"
    summary := "A candidate in the election held again in a district after a final judgment \
      annulled it."
    basis := [a56, a57, cdt8, d29]
    applies := fun _ l => l.annulled
    outcome := fun _ _ =>
      .determined
        { headOfState :=
            .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
          lowerChamber := .undetermined [rerun]
          upperChamber := .undetermined [rerun] }
        [a56, a57, cdt8, d29] }

/-- Before the electoral law: the voters of a district may put a candidate forward under the decree
of 1977, in a number its words leave open. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "independiente"
        summary := "A citizen who belongs to no party, under the electoral decree of 1977."
        basis := [a56, a57, c66, c68, c69, cdt8, d5, d30, d30c, d33, d33refuse, d34, d34rules]
        searched := decreeSearches
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
              lowerChamber :=
                .determined
                  (.independent (.undetermined [signatures]) (.noRule decreeSearches [d30c])
                    (.determined [.formal .electionBody] [d30, d33, d33refuse, d5]))
                  [c68, cdt8, d30c]
              upperChamber :=
                .determined
                  (.independent (.undetermined [signatures]) (.noRule decreeSearches [d30c])
                    (.determined [.formal .electionBody] [d34rules, d33, d33refuse, d5]))
                  [c69, cdt8, d34, d30c] }
            [a56, a57, c66, c68, c69, cdt8, d30c, d34] }
    exceptions := [repeated] }

/-- The electoral law as first worded: a group of voters puts the candidate forward with the
signatures of 1 per cent of the constituency's registered voters. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 2002, month := 6, day := 28 } }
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

/-- From 29 June 2002, a group of voters that continues a party declared illegal. -/
def successor2002 : Exception Local Answer :=
  { name := "partido-ilegal"
    summary := "A candidate of a group of voters that in fact continues a party declared illegal \
      or suspended."
    basis := [a56, a57, l44bar2002]
    applies := fun _ l => l.continuesParty
    outcome := fun _ _ =>
      .determined
        { headOfState :=
            .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
          lowerChamber := .undetermined [barred2002]
          upperChamber := .undetermined [barred2002] }
        [a56, a57, l44bar2002] }

/-- From 29 June 2002: the same, but for the groups that continue a party declared illegal. -/
def since2002 : Rule Local Answer :=
  { inForce := { start := { year := 2002, month := 6, day := 29 },
                 stop := some { year := 2011, month := 1, day := 29 } }
    general :=
      { name := "independiente"
        summary := "A citizen who belongs to no party, under the electoral law."
        basis := [a56, a57, c66, c68, c69, l8, l44y2002, l44cy2002, l46y1991, l47, l47refuse,
          l169board, l169y1985, l171]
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
                      [l44y2002, l44cy2002, l169y1985, l46y1991])
                    (.noRule depositSearches [l169y1985])
                    (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
                  [c68, l44y2002, l44cy2002, l169y1985]
              upperChamber :=
                .determined
                  (.independent
                    (.determined
                      [.members .electorate
                        (.share { share := { num := 1, den := 100 }, base := .registeredVoters,
                                  bound := .atLeast })]
                      [l44y2002, l44cy2002, l169y1985, l46y1991, l171])
                    (.noRule depositSearches [l169y1985])
                    (.determined [.formal .electionBody] [l169board, l47, l47refuse, l8]))
                  [c69, l44y2002, l44cy2002, l169y1985, l171] }
            [a56, a57, c66, c68, c69, l44y2002, l44cy2002, l169y1985, l171] }
    exceptions := [successor2002] }

/-- The same group, from 30 January 2011. -/
def successor2011 : Exception Local Answer :=
  { name := "partido-ilegal"
    summary := "A candidate of a group of voters that in fact continues a party declared illegal \
      or suspended."
    basis := [a56, a57, l44bar2011]
    applies := fun _ l => l.continuesParty
    outcome := fun _ _ =>
      .determined
        { headOfState :=
            .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
          lowerChamber := .undetermined [barred2011]
          upperChamber := .undetermined [barred2011] }
        [a56, a57, l44bar2011] }

/-- From 30 January 2011: the same 1 per cent, in article 169.3's new wording. -/
def since2011 : Rule Local Answer :=
  { inForce := { start := { year := 2011, month := 1, day := 30 },
                 stop := some { year := 2016, month := 11, day := 1 } }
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
            [a56, a57, c66, c68, c69, l44y2011, l44cy2011, l169y2011, l171y2010] }
    exceptions := [successor2011] }

/-- From 2 November 2016, a group of voters whose signatures for the last general election serve
again. Article 44.4 bars a group that continues an illegal party «En todo caso», so such a group is
left to that exception. -/
def again : Exception Local Answer :=
  { name := "firmas-anteriores"
    summary := "A candidate of a group of voters that had signatures enough at the last general \
      election, in one called because the Congreso invested no President."
    basis := [a56, a57, c68, c69, l7, l7c, l44y2011, l44cy2011, l44bar2011, l169y2011,
      l169boardy2011, l47, l47refuse, l8, l171y2010]
    searched := depositSearches
    applies := fun _ l => l.signedBefore && !l.continuesParty
    outcome := fun _ _ =>
      .determined
        { headOfState :=
            .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]
          lowerChamber :=
            .determined
              (.independent (.undetermined [served]) (.noRule depositSearches [l169y2011])
                (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
              [c68, l44y2011, l44cy2011, l7, l7c]
          upperChamber :=
            .determined
              (.independent (.undetermined [served]) (.noRule depositSearches [l169y2011])
                (.determined [.formal .electionBody] [l169boardy2011, l47, l47refuse, l8]))
              [c69, l44y2011, l44cy2011, l171y2010, l7, l7c] }
        [a56, a57, c68, c69, l44y2011, l44cy2011, l7, l7c] }

/-- From 2 November 2016: the same, but for the groups whose signatures serve again. -/
def since2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 11, day := 2 } }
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
            [a56, a57, c66, c68, c69, l44y2011, l44cy2011, l169y2011, l171y2010] }
    exceptions := [successor2011, again] }

/-- Spain's independent candidacy cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { annulled := false, continuesParty := false, signedBefore := false }
    versions := [since1978, since1985, since2002, since2011, since2016] }

end OWL.World.ES.Cells.CivicCandidacyIndependent
