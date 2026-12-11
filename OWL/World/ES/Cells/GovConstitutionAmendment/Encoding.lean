import OWL.World.ES.Cells.GovConstitutionAmendment.Local

/-!
# Spain's constitutional amendment: the encoding

Under article 167 of the Constitution an amendment passes each chamber by three fifths. Where the
chambers do not agree, a joint committee's text goes back to both; failing that, the Congress may
pass the committee's text by two thirds if the Senate passed it by an absolute majority. A
referendum follows when a
tenth of the members of either chamber asks for one within fifteen days of the approval. Article
168 sets a harder procedure for a total revision and for the parts it names: two thirds of each
chamber, a general election, the new chambers' ratification and two thirds, and a referendum in
every case. No text sets the majority by which a referendum ratifies the reform, so every way with
a referendum is left to a person. From 24 February 1982 the Congress's Standing Orders, and from
10 May 1994 the Senate's, say of whom the three fifths are.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- Constitution, article 167.1: three fifths of each chamber. -/
def a167 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-167", version := "1978-12-29"
    language := "es"
    quote := "Los proyectos de reforma constitucional deberán ser aprobados por una mayoría de \
      tres quintos de cada una de las Cámaras." }

/-- Constitution, article 167.1: the joint committee. -/
def a167committee : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-167", version := "1978-12-29"
    language := "es"
    quote := "Si no hubiera acuerdo entre ambas, se intentará obtenerlo mediante la creación de \
      una Comisión de composición paritaria de Diputados y Senadores, que presentará un texto \
      que será votado por el Congreso y el Senado." }

/-- Constitution, article 167.2: the Senate's absolute majority and the Congress's two thirds. -/
def a167override : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-167", version := "1978-12-29"
    language := "es"
    quote := "De no lograrse la aprobación mediante el procedimiento del apartado anterior, y \
      siempre que el texto hubiere obtenido el voto favorable de la mayoría absoluta del Senado, \
      el Congreso, por mayoría de dos tercios, podrá aprobar la reforma." }

/-- Constitution, article 167.3: the referendum asked for within fifteen days. -/
def a167referendum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-167", version := "1978-12-29"
    language := "es"
    quote := "Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su \
      ratificación cuando así lo soliciten, dentro de los quince días siguientes a su \
      aprobación, una décima parte de los miembros de cualquiera de las Cámaras." }

/-- Constitution, article 168.1: the parts it protects, two thirds, and the dissolution. -/
def a168 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Cuando se propusiere la revisión total de la Constitución o una parcial que afecte \
      al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al Título II, se \
      procederá a la aprobación del principio por mayoría de dos tercios de cada Cámara, y a la \
      disolución inmediata de las Cortes." }

/-- Constitution, article 168.2: the new chambers ratify and pass the text by two thirds. -/
def a168new : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Las Cámaras elegidas deberán ratificar la decisión y proceder al estudio del nuevo \
      texto constitucional, que deberá ser aprobado por mayoría de dos tercios de ambas \
      Cámaras." }

/-- Constitution, article 168.3: the referendum. -/
def a168referendum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su \
      ratificación." }

/-- The Congress's Standing Orders, article 146.2: three fifths of the members of the chamber. -/
def rc146 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-146", version := "1982-02-24"
    language := "es"
    quote := "El texto aprobado por el Pleno deberá someterse a una votación final en la que, para \
      quedar aprobado, se requerirá el voto favorable de los tres quintos de los miembros de la \
      Cámara." }

/-- The Congress's Standing Orders, article 146.3: the joint committee's text needs the same
majority. -/
def rc146committee : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-146", version := "1982-02-24"
    language := "es"
    quote := "Si ésta llegase a un acuerdo, el texto resultante será sometido a votación en la que \
      debe obtener la mayoría señalada en el apartado precedente." }

/-- The Senate's Standing Orders, article 156.1: three fifths of Senators. -/
def rs156 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-156", version := "1994-05-10"
    language := "es"
    quote := "La aprobación de la reforma constitucional requerirá la obtención de una mayoría \
      favorable de tres quintos de Senadores en una votación final sobre el conjunto." }

/-- The Senate's Standing Orders, article 156.4: the joint committee's text, by three fifths of
Senators, a number. -/
def rs156committee : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-156", version := "1994-05-10"
    language := "es"
    quote := "El texto elaborado por la Comisión a que se refiere el apartado anterior, deberá ser \
      aprobado por una mayoría de tres quintos de Senadores. Si no se alcanzase dicho número" }

/-- The Senate's Standing Orders, article 156.4: the joint committee's text, and the Senate's
absolute majority for article 167.2. -/
def rs156override : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-156", version := "1994-05-10"
    language := "es"
    quote := "El texto elaborado por la Comisión a que se refiere el apartado anterior, deberá ser \
      aprobado por una mayoría de tres quintos de Senadores. Si no se alcanzase dicho número, pero \
      fuese votada favorablemente por la mayoría absoluta del Senado, el Presidente lo comunicará \
      al del Congreso a los efectos previstos en el apartado segundo del artículo 167 de la \
      Constitución." }

/-- At least three fifths of all the members. -/
def threeFifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- At least two thirds of all the members. -/
def twoThirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- More than half of all the members. -/
def absoluteMajority : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Congress passes the text by three fifths. -/
def congressVote : Step := .vote .lowerChamber [threeFifths]

/-- The Senate passes the text by three fifths. -/
def senateVote : Step := .vote .upperChamber [threeFifths]

/-- The joint committee presents the text that the chambers then vote on. -/
def jointCommittee : Step :=
  .initiative [.actor (.other "Comisión de composición paritaria de Diputados y Senadores")]

/-- The Senate passes the text by an absolute majority. -/
def senateMajority : Step := .vote .upperChamber [absoluteMajority]

/-- The Congress passes the text by two thirds. -/
def congressTwoThirds : Step := .vote .lowerChamber [twoThirds]

/-- Fifteen days pass with no request for a referendum. -/
def fifteenDays : Step := .wait { count := 15, unit := .unqualifiedDay }

/-- No text sets the majority by which the referendum of article 167.3 ratifies the reform. -/
def ratify167 : Blocker :=
  .human a167referendum "sometida a referéndum para su ratificación"
    "The majority by which the voters ratify the reform: neither the Constitution nor the Organic \
      Law 2/1980 on the kinds of referendum sets it, though the law sets majorities for two other \
      kinds."

/-- No text sets the majority by which the referendum of article 168.3 ratifies the reform. -/
def ratify168 : Blocker :=
  .human a168referendum "sometida a referéndum para su ratificación"
    "The majority by which the voters ratify the reform: neither the Constitution nor the Organic \
      Law 2/1980 on the kinds of referendum sets it, though the law sets majorities for two other \
      kinds."

/-- Under article 167, both chambers passed by three fifths, and a referendum was asked for. -/
def agreedReferendum : Exception Local Answer :=
  { name := "referendum"
    summary := "Each chamber passed the text by three fifths, and a referendum was asked for."
    basis := [a167, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .agreed && l.referendum
    outcome := fun _ _ => .undetermined [ratify167] }

/-- Under article 167, the joint committee's text, with no referendum: the Constitution alone. -/
def committee1978 : Exception Local Answer :=
  { name := "committee"
    summary := "Each chamber passed by three fifths the text of a joint committee, and no \
      referendum was asked for."
    basis := [a167, a167committee, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .committee && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, congressVote, senateVote, fifteenDays] }
        [a167, a167committee, a167referendum] }

/-- Under article 167, the joint committee's text, with no referendum: with the Congress's
Standing Orders. -/
def committee1982 : Exception Local Answer :=
  { name := "committee"
    summary := "Each chamber passed by three fifths the text of a joint committee, and no \
      referendum was asked for."
    basis := [a167, a167committee, rc146, rc146committee, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .committee && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, congressVote, senateVote, fifteenDays] }
        [a167, a167committee, rc146, rc146committee, a167referendum] }

/-- Under article 167, the joint committee's text, with no referendum: with both chambers'
Standing Orders. -/
def committee1994 : Exception Local Answer :=
  { name := "committee"
    summary := "Each chamber passed by three fifths the text of a joint committee, and no \
      referendum was asked for."
    basis := [a167, a167committee, rc146, rc146committee, rs156committee, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .committee && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, congressVote, senateVote, fifteenDays] }
        [a167, a167committee, rc146, rc146committee, rs156committee, a167referendum] }

/-- Under article 167, the joint committee's text, and a referendum was asked for. -/
def committeeReferendum : Exception Local Answer :=
  { name := "committee-referendum"
    summary := "Each chamber passed by three fifths the text of a joint committee, and a \
      referendum was asked for."
    basis := [a167, a167committee, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .committee && l.referendum
    outcome := fun _ _ => .undetermined [ratify167] }

/-- Under article 167.2, the joint committee's text, with no referendum: the Constitution
alone. -/
def override1978 : Exception Local Answer :=
  { name := "override"
    summary := "The Senate passed the joint committee's text by an absolute majority and the \
      Congress by two thirds, and no referendum was asked for."
    basis := [a167committee, a167override, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .override && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, a167referendum] }

/-- Under article 167.2, the joint committee's text, with no referendum: with the Senate's
Standing Orders. -/
def override1994 : Exception Local Answer :=
  { name := "override"
    summary := "The Senate passed the joint committee's text by an absolute majority and the \
      Congress by two thirds, and no referendum was asked for."
    basis := [a167committee, a167override, rs156override, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .override && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, rs156override, a167referendum] }

/-- Under article 167.2, the joint committee's text, and a referendum was asked for. -/
def overrideReferendum : Exception Local Answer :=
  { name := "override-referendum"
    summary := "The Senate passed the joint committee's text by an absolute majority and the \
      Congress by two thirds, and a referendum was asked for."
    basis := [a167committee, a167override, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .override && l.referendum
    outcome := fun _ _ => .undetermined [ratify167] }

/-- Under article 168: a total revision, or an amendment to a part it names. -/
def protectedPart : Exception Local Answer :=
  { name := "protected-part"
    summary := "A total revision, or an amendment that touches the preliminary title, the first \
      section of the second chapter of title I, or title II."
    basis := [a168, a168new, a168referendum]
    applies := fun _ l => l.part != .ordinary
    outcome := fun _ _ => .undetermined [ratify168] }

/-- The Constitution alone, before the Congress's Standing Orders of 1982. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "three-fifths"
        summary := "Each chamber passed the text by three fifths, and no referendum was asked \
          for."
        basis := [a167, a167referendum]
        outcome := fun _ _ =>
          .determined { steps := [congressVote, senateVote, fifteenDays] } [a167, a167referendum] }
    exceptions :=
      [agreedReferendum, committee1978, committeeReferendum, override1978, overrideReferendum,
        protectedPart] }

/-- The Constitution and the Congress's Standing Orders of 1982, before the Senate's of 1994. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 },
                 stop := some { year := 1994, month := 5, day := 9 } }
    general :=
      { name := "three-fifths"
        summary := "Each chamber passed the text by three fifths, and no referendum was asked \
          for."
        basis := [a167, rc146, a167referendum]
        outcome := fun _ _ =>
          .determined { steps := [congressVote, senateVote, fifteenDays] }
            [a167, rc146, a167referendum] }
    exceptions :=
      [agreedReferendum, committee1982, committeeReferendum, override1978, overrideReferendum,
        protectedPart] }

/-- The Constitution and both chambers' Standing Orders. -/
def since1994 : Rule Local Answer :=
  { inForce := { start := { year := 1994, month := 5, day := 10 } }
    general :=
      { name := "three-fifths"
        summary := "Each chamber passed the text by three fifths, and no referendum was asked \
          for."
        basis := [a167, rc146, rs156, a167referendum]
        outcome := fun _ _ =>
          .determined { steps := [congressVote, senateVote, fifteenDays] }
            [a167, rc146, rs156, a167referendum] }
    exceptions :=
      [agreedReferendum, committee1994, committeeReferendum, override1994, overrideReferendum,
        protectedPart] }

/-- Spain's constitutional amendment cell. The standard amendment touches a part that article 168
does not name, passes each chamber by three fifths, and draws no request for a referendum. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { part := .ordinary, passage := .agreed, referendum := false }
    versions := [since1978, since1982, since1994] }

end OWL.World.ES.Cells.GovConstitutionAmendment
