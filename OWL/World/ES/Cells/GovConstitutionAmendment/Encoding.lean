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
10 May 1994 the Senate's, say of whom the three fifths are. The standard amendment is a bill of
the Government. A proposal is first taken into consideration by the chamber it is put to, by the
Standing Orders that article 89 leaves it to: by the Congress from 24 February 1982, after the
Government's view, and by the Senate from 10 May 1994. Under article 134.6 a proposal that would
raise the budget's credits or lower its revenue needs the Government's consent too, by those
Standing Orders. Before those days the chambers' rules are not in the mirror. Article
169 lets no amendment begin in time of war or while a state of alarm, exception or siege is in
force, an answer the topic has no form for.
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

/-- Constitution, article 169: no amendment may begin in time of war or of a state of article
116. -/
def a169 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-169", version := "1978-12-29"
    language := "es"
    quote := "No podrá iniciarse la reforma constitucional en tiempo de guerra o de vigencia de \
      alguno de los estados previstos en el artículo 116." }

/-- Constitution, article 79.1: the quorum. -/
def a79quorum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con \
      asistencia de la mayoría de sus miembros." }

/-- Constitution, article 79.2: the majority. -/
def a79majority : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Dichos acuerdos, para ser válidos, deberán ser aprobados por la mayoría de los \
      miembros presentes" }

/-- Constitution, article 166: the initiative of a reform, through article 87.1 and 87.2. -/
def a166 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-166", version := "1978-12-29"
    language := "es"
    quote := "La iniciativa de reforma constitucional se ejercerá en los términos previstos en los \
      apartados 1 y 2 del artículo 87." }

/-- Constitution, article 87.1: the initiative of the Government, the Congress and the Senate. -/
def a87 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-87", version := "1978-12-29"
    language := "es"
    quote := "La iniciativa legislativa corresponde al Gobierno, al Congreso y al Senado, de \
      acuerdo con la Constitución y los Reglamentos de las Cámaras." }

/-- Constitution, article 87.2: a proposal of the assembly of an Autonomous Community, put to the
Congress. -/
def a87assembly : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-87", version := "1978-12-29"
    language := "es"
    quote := "Las Asambleas de las Comunidades Autónomas podrán solicitar del Gobierno la adopción \
      de un proyecto de ley o remitir a la Mesa del Congreso una proposición de ley" }

/-- Constitution, article 89.1: the chambers' Standing Orders regulate how a proposal goes. -/
def a89 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-89", version := "1978-12-29"
    language := "es"
    quote := "La tramitación de las proposiciones de ley se regulará por los Reglamentos de las \
      Cámaras" }

/-- Constitution, article 89.2: a proposal the Senate takes into consideration goes to the
Congress as such. -/
def a89senate : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-89", version := "1978-12-29"
    language := "es"
    quote := "Las proposiciones de ley que, de acuerdo con el artículo 87, tome en consideración \
      el Senado, se remitirán al Congreso para su trámite en éste como tal proposición." }

/-- The Congress's Standing Orders, article 146.1: a proposal of reform goes the way of a
proposal of law. -/
def rc146proposal : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-146", version := "1982-02-24"
    language := "es"
    quote := "se tramitarán conforme a las normas establecidas en este Reglamento para los \
      proyectos y proposiciones de ley" }

/-- The Congress's Standing Orders, article 126.5: the vote on taking a proposal into
consideration. -/
def rc126 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "si la Cámara toma o no en consideración la proposición de ley de que se trate. En \
      caso afirmativo, la Mesa de la Cámara acordará su envío a la Comisión competente" }

/-- The Congress's Standing Orders, article 127: a proposal of an Autonomous Community goes the
way of article 126. -/
def rc127 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-127", version := "1982-02-24"
    language := "es"
    quote := "Las proposiciones de ley de las Comunidades Autónomas y las de iniciativa popular \
      serán examinadas por la Mesa del Congreso a efectos de verificar el cumplimiento de los \
      requisitos legalmente establecidos. Si los cumplen, su tramitación se ajustará a lo \
      previsto en el artículo anterior" }

/-- The Congress's Standing Orders, article 125: a proposal the Senate took into consideration is
not taken into consideration again. -/
def rc125 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-125", version := "1982-02-24"
    language := "es"
    quote := "Las proposiciones de ley que, de acuerdo con la Constitución, hayan sido tomadas en \
      consideración por el Senado, serán tramitadas por el Congreso como tales proposiciones de \
      ley, excluido al trámite de toma en consideración." }

/-- Constitution, article 134.6: a proposal that would raise the credits or lower the budget's
revenue needs the Government's consent to go on. -/
def a134 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-134", version := "1978-12-29"
    language := "es"
    quote := "Toda proposición o enmienda que suponga aumento de los créditos o disminución de los \
      ingresos presupuestarios requerirá la conformidad del Gobierno para su tramitación." }

/-- The Congress's Standing Orders, article 126.2: every proposal goes to the Government, for its
view on taking it into consideration. -/
def rc126criterion : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "su remisión al Gobierno para que manifieste su criterio respecto a la toma en \
      consideración" }

/-- The Congress's Standing Orders, article 126.2: the proposal goes to the Government, for its
view, and for its consent where it would raise the credits or lower the budget's revenue. -/
def rc126consent : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "Ejercitada la iniciativa, la Mesa del Congreso ordenará la publicación de la \
      proposición de ley y su remisión al Gobierno para que manifieste su criterio respecto a la \
      toma en consideración, así como su conformidad o no a la tramitación si implicara aumento \
      de los créditos o disminución de los ingresos presupuestarios." }

/-- The Congress's Standing Orders, article 126.3: after thirty days without an express refusal,
the proposal can go on the plenary's agenda. -/
def rc126silence : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "Transcurridos treinta días sin que el Gobierno hubiera negado expresamente su \
      conformidad a la tramitación, la proposición de ley quedará en condiciones de ser incluida \
      en el orden del día del Pleno para su toma en consideración." }

/-- The Senate's Standing Orders, article 151.1: every proposal put to the Senate goes to the
Government, for its consent under article 134.6 of the Constitution. -/
def rs151 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-151", version := "1994-05-10"
    language := "es"
    quote := "Toda proposición de ley presentada en el Senado será remitida de inmediato al \
      Gobierno para que, al amparo del artículo 134. 6 de la Constitución, pueda manifestar su \
      conformidad o disconformidad con su tramitación, si en su opinión supusiese aumento de los \
      créditos o disminución de los ingresos presupuestarios." }

/-- The Senate's Standing Orders, article 151.3: the Government's silence is its consent. -/
def rs151silence : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-151", version := "1994-05-10"
    language := "es"
    quote := "Transcurridos dichos plazos se entenderá que el silencio del Gobierno expresa \
      conformidad con que prosiga la tramitación." }

/-- The Senate's Standing Orders, article 153: a proposal of reform is taken into
consideration. -/
def rs153 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-153", version := "1994-05-10"
    language := "es"
    quote := "Presentada una proposición de ley de reforma constitucional será sometida al trámite \
      de toma en consideración conforme a lo previsto en el artículo 108." }

/-- The Senate's Standing Orders, article 93.1: the majority and the quorum. -/
def rs93 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-93", version := "1994-05-10"
    language := "es"
    quote := "los acuerdos se adoptarán por la mayoría simple de Senadores presentes, siempre que \
      lo esté la mitad más uno de los miembros del órgano de que se trate." }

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

/-- More than half of the members present. -/
def majorityOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- The Government gives its view on taking the proposal into consideration, which does not
bind. -/
def view : Step := .consultation .cabinet

/-- The Government consents to the proposal going on, expressly or by its silence. -/
def consent : Step := .decision .cabinet

/-- The Congress takes the proposal into consideration, by article 79's majority and quorum. -/
def congressTakesUp : Step := .vote .lowerChamber [majorityOfPresent] [absoluteMajority]

/-- The Senate takes the proposal into consideration, by article 79's majority and quorum. -/
def senateTakesUp : Step := .vote .upperChamber [majorityOfPresent] [absoluteMajority]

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

/-- Article 169 lets no amendment begin in time of war or of a state of article 116, which the
topic's answer has no form for. -/
def noStart : Blocker :=
  .human a169 "No podrá iniciarse la reforma constitucional"
    "Article 169 lets no reform of the Constitution begin in time of war or while a state of \
      alarm, exception or siege is in force, so no step can start one on those days. The text \
      gives that answer, and the topic's answer, a list of steps, has no form for it. Core has no \
      kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- The Congress's rules before its Standing Orders of 1982, which the mirror does not hold. -/
def congress1977 : Blocker :=
  .gap "the Congress's provisional Standing Orders of 13 October 1977, which may set how the \
    Congress takes a proposal into consideration, and which the text mirror does not hold"

/-- The Senate's rules before 24 February 1982, which the mirror does not hold. -/
def senate1977 : Blocker :=
  .gap "the rules the Senate followed before its Standing Orders of 26 May 1982, which may set \
    how the Senate takes a proposal into consideration, and which the text mirror does not hold"

/-- The Senate's rules before its Standing Orders of 1994, which the mirror does not hold. -/
def senate1982 : Blocker :=
  .gap "the Senate's Standing Orders of 26 May 1982 and their amendments, which its Standing \
    Orders of 1994 repealed, and the rules the Senate followed before them, which the text \
    mirror does not hold"

/-- Article 169: an amendment to be started in time of war or of a state of article 116. -/
def emergencyBar : Exception Local Answer :=
  { name := "war-or-emergency"
    summary := "The amendment would be started in time of war, or while a state of alarm, \
      exception or siege is in force."
    basis := [a169]
    applies := fun _ l => l.emergency
    outcome := fun _ _ => .undetermined [noStart] }

/-- Under article 167, both chambers passed by three fifths, and a referendum was asked for. -/
def agreedReferendum : Exception Local Answer :=
  { name := "referendum"
    summary := "Each chamber passed the text by three fifths, and a referendum was asked for."
    basis := [a167, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .agreed && l.referendum
    outcome := fun _ _ => .undetermined [ratify167] }

/-- Under article 167, a bill of the Government, the joint committee's text, with no referendum:
the Constitution alone. -/
def committee1978 : Exception Local Answer :=
  { name := "committee"
    summary := "A bill of the Government. Each chamber passed by three fifths the text of a joint \
      committee, and no referendum was asked for."
    basis := [a167, a167committee, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .committee && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, congressVote, senateVote, fifteenDays] }
        [a167, a167committee, a167referendum] }

/-- Under article 167, the joint committee's text, with no referendum: with the Congress's
Standing Orders. -/
def committee1982 : Exception Local Answer :=
  { name := "committee"
    summary := "A bill of the Government. Each chamber passed by three fifths the text of a joint \
      committee, and no referendum was asked for."
    basis := [a167, a167committee, rc146, rc146committee, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .committee && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, congressVote, senateVote, fifteenDays] }
        [a167, a167committee, rc146, rc146committee, a167referendum] }

/-- Under article 167, the joint committee's text, with no referendum: with both chambers'
Standing Orders. -/
def committee1994 : Exception Local Answer :=
  { name := "committee"
    summary := "A bill of the Government. Each chamber passed by three fifths the text of a joint \
      committee, and no referendum was asked for."
    basis := [a167, a167committee, rc146, rc146committee, rs156committee, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .committee && !l.referendum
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

/-- Under article 167.2, a bill of the Government, the joint committee's text, with no referendum:
the Constitution alone. -/
def override1978 : Exception Local Answer :=
  { name := "override"
    summary := "A bill of the Government. The Senate passed the joint committee's text by an \
      absolute majority and the Congress by two thirds, and no referendum was asked for."
    basis := [a167committee, a167override, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .override && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, a167referendum] }

/-- Under article 167.2, the joint committee's text, with no referendum: with the Senate's
Standing Orders. -/
def override1994 : Exception Local Answer :=
  { name := "override"
    summary := "A bill of the Government. The Senate passed the joint committee's text by an \
      absolute majority and the Congress by two thirds, and no referendum was asked for."
    basis := [a167committee, a167override, rs156override, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .override && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, rs156override, a167referendum] }

/-- Under article 167.2, a bill of the Government, the joint committee's text, with no referendum:
with the Congress's Standing Orders, before the Senate's. -/
def override1982 : Exception Local Answer :=
  { name := "override"
    summary := "A bill of the Government. The Senate passed the joint committee's text by an \
      absolute majority and the Congress by two thirds, and no referendum was asked for."
    basis := [a167committee, a167override, a167referendum]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .bill && l.passage == .override && !l.referendum
    outcome := fun _ _ =>
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, a167referendum] }

/-- Under article 167.2, the joint committee's text, and a referendum was asked for. -/
def overrideReferendum : Exception Local Answer :=
  { name := "override-referendum"
    summary := "The Senate passed the joint committee's text by an absolute majority and the \
      Congress by two thirds, and a referendum was asked for."
    basis := [a167committee, a167override, a167referendum]
    applies := fun _ l => l.part == .ordinary && l.passage == .override && l.referendum
    outcome := fun _ _ => .undetermined [ratify167] }

/-- A proposal put to the Congress, with no referendum, before the Congress's Standing Orders of
1982: article 89.1 leaves how it goes to the Standing Orders, and the provisional ones of 1977 are
not in the mirror. -/
def congressProposal1978 : Exception Local Answer :=
  { name := "congress-proposal"
    summary := "A proposal put to the Congress, on which no referendum was asked for."
    basis := [a166, a87, a87assembly, a89]
    applies := fun _ l => l.part == .ordinary && l.brought == .congress && !l.referendum
    outcome := fun _ _ => .undetermined [congress1977] }

/-- A proposal of Senators, with no referendum, before 24 February 1982: article 89.2 has the
Senate take it into consideration and send it to the Congress, by rules the mirror does not
hold. -/
def senateProposal1978 : Exception Local Answer :=
  { name := "senate-proposal"
    summary := "A proposal of Senators, which the Senate takes into consideration, and on which \
      no referendum was asked for."
    basis := [a166, a87, a89senate]
    applies := fun _ l => l.part == .ordinary && l.brought == .senate && !l.referendum
    outcome := fun _ _ => .undetermined [senate1977] }

/-- A proposal put to the Congress, with no referendum: the Government gives its view, the Congress
takes it into consideration, then the way of article 167 the chambers went. With the Congress's
Standing Orders, before the Senate's. -/
def congressProposal1982 : Exception Local Answer :=
  { name := "congress-proposal"
    summary := "A proposal put to the Congress, which the Government gives its view on and the \
      Congress takes into consideration, which would not raise the budget's credits or lower its \
      revenue, and on which no referendum was asked for."
    basis := [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .congress && !l.budgetary && !l.referendum
    outcome := fun _ l =>
      if l.passage == .agreed then
        .determined { steps := [view, congressTakesUp, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167, rc146,
            a167referendum]
      else if l.passage == .committee then
        .determined
          { steps :=
              [view, congressTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167,
            a167committee, rc146, rc146committee, a167referendum]
      else
        .determined
          { steps :=
              [view, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds,
                fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167committee,
            a167override, a167referendum] }

/-- A proposal put to the Congress, with no referendum: the Government gives its view, the Congress
takes it into consideration, then the way of article 167. With both chambers' Standing Orders. -/
def congressProposal1994 : Exception Local Answer :=
  { name := "congress-proposal"
    summary := "A proposal put to the Congress, which the Government gives its view on and the \
      Congress takes into consideration, which would not raise the budget's credits or lower its \
      revenue, and on which no referendum was asked for."
    basis := [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .congress && !l.budgetary && !l.referendum
    outcome := fun _ l =>
      if l.passage == .agreed then
        .determined { steps := [view, congressTakesUp, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167, rc146,
            rs156, a167referendum]
      else if l.passage == .committee then
        .determined
          { steps :=
              [view, congressTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167,
            a167committee, rc146, rc146committee, rs156committee, a167referendum]
      else
        .determined
          { steps :=
              [view, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds,
                fifteenDays] }
          [a79quorum, a79majority, rc146proposal, rc126criterion, rc126, rc127, a167committee,
            a167override, rs156override, a167referendum] }

/-- A proposal of Senators, with no referendum, before the Senate's Standing Orders of 1994:
article 125 of the Congress's Standing Orders shows that the Senate took it into consideration
first, by rules the mirror does not hold. -/
def senateProposal1982 : Exception Local Answer :=
  { name := "senate-proposal"
    summary := "A proposal of Senators, which the Senate takes into consideration, and on which \
      no referendum was asked for."
    basis := [a89senate, rc125]
    applies := fun _ l => l.part == .ordinary && l.brought == .senate && !l.referendum
    outcome := fun _ _ => .undetermined [senate1982] }

/-- A proposal of Senators, with no referendum: the Senate first takes it into consideration, and
the Congress does not, then the way of article 167 the chambers went. -/
def senateProposal1994 : Exception Local Answer :=
  { name := "senate-proposal"
    summary := "A proposal of Senators, which the Senate takes into consideration, which would \
      not raise the budget's credits or lower its revenue, and on which no referendum was asked \
      for."
    basis := [a79quorum, a79majority, rs93, rs153, rc125, a89senate]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .senate && !l.budgetary && !l.referendum
    outcome := fun _ l =>
      if l.passage == .agreed then
        .determined { steps := [senateTakesUp, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rs93, rs153, rc125, a167, rc146, rs156, a167referendum]
      else if l.passage == .committee then
        .determined
          { steps := [senateTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] }
          [a79quorum, a79majority, rs93, rs153, rc125, a167, a167committee, rc146,
            rc146committee, rs156committee, a167referendum]
      else
        .determined
          { steps :=
              [senateTakesUp, jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
          [a79quorum, a79majority, rs93, rs153, rc125, a167committee, a167override,
            rs156override, a167referendum] }

/-- Under article 134.6 of the Constitution, a proposal put to the Congress that would raise the
budget's credits or lower its revenue, with no referendum: the Government gives its view and its
consent, then the steps of `congress-proposal`. With the Congress's Standing Orders, before the
Senate's. -/
def consent1982 : Exception Local Answer :=
  { name := "government-consent"
    summary := "A proposal put to the Congress that would raise the budget's credits or lower its \
      revenue, on which no referendum was asked for."
    basis := [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126,
      rc127]
    applies := fun _ l =>
      l.part == .ordinary && l.brought == .congress && l.budgetary && !l.referendum
    outcome := fun _ l =>
      if l.passage == .agreed then
        .determined
          { steps := [view, consent, congressTakesUp, congressVote, senateVote, fifteenDays] }
          [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126, rc127,
            a167, rc146, a167referendum]
      else if l.passage == .committee then
        .determined
          { steps :=
              [view, consent, congressTakesUp, jointCommittee, congressVote, senateVote,
                fifteenDays] }
          [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126, rc127,
            a167, a167committee, rc146, rc146committee, a167referendum]
      else
        .determined
          { steps :=
              [view, consent, congressTakesUp, jointCommittee, senateMajority, congressTwoThirds,
                fifteenDays] }
          [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126, rc127,
            a167committee, a167override, a167referendum] }

/-- Under article 134.6 of the Constitution, a proposal that would raise the budget's credits or
lower its revenue, with no referendum: put to the Congress, the Government gives its view and its
consent; of Senators, the Government gives its consent; then the steps of `congress-proposal` or
`senate-proposal`. With both chambers' Standing Orders. -/
def consent1994 : Exception Local Answer :=
  { name := "government-consent"
    summary := "A proposal put to the Congress, or of Senators, that would raise the budget's \
      credits or lower its revenue, on which no referendum was asked for."
    basis := [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126,
      rc127, rs151, rs151silence, rs93, rs153, rc125, a89senate]
    applies := fun _ l =>
      l.part == .ordinary && l.brought != .bill && l.budgetary && !l.referendum
    outcome := fun _ l =>
      if l.brought == .congress then
        if l.passage == .agreed then
          .determined
            { steps := [view, consent, congressTakesUp, congressVote, senateVote, fifteenDays] }
            [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126,
              rc127, a167, rc146, rs156, a167referendum]
        else if l.passage == .committee then
          .determined
            { steps :=
                [view, consent, congressTakesUp, jointCommittee, congressVote, senateVote,
                  fifteenDays] }
            [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126,
              rc127, a167, a167committee, rc146, rc146committee, rs156committee, a167referendum]
        else
          .determined
            { steps :=
                [view, consent, congressTakesUp, jointCommittee, senateMajority,
                  congressTwoThirds, fifteenDays] }
            [a134, rc126consent, rc126silence, a79quorum, a79majority, rc146proposal, rc126,
              rc127, a167committee, a167override, rs156override, a167referendum]
      else if l.passage == .agreed then
        .determined { steps := [consent, senateTakesUp, congressVote, senateVote, fifteenDays] }
          [a134, rs151, rs151silence, a79quorum, a79majority, rs93, rs153, rc125, a89senate, a167,
            rc146, rs156, a167referendum]
      else if l.passage == .committee then
        .determined
          { steps :=
              [consent, senateTakesUp, jointCommittee, congressVote, senateVote, fifteenDays] }
          [a134, rs151, rs151silence, a79quorum, a79majority, rs93, rs153, rc125, a89senate, a167,
            a167committee, rc146, rc146committee, rs156committee, a167referendum]
      else
        .determined
          { steps :=
              [consent, senateTakesUp, jointCommittee, senateMajority, congressTwoThirds,
                fifteenDays] }
          [a134, rs151, rs151silence, a79quorum, a79majority, rs93, rs153, rc125, a89senate,
            a167committee, a167override, rs156override, a167referendum] }

/-- Under article 168: a total revision, or an amendment to a part it names. -/
def protectedPart : Exception Local Answer :=
  { name := "protected-part"
    summary := "A total revision, or an amendment that touches the preliminary title, the first \
      section of the second chapter of title I, or title II."
    basis := [a168, a168new, a168referendum]
    applies := fun _ l => l.part != .ordinary
    outcome := fun _ _ => .undetermined [ratify168] }

/-- Article 169 prevails over the referendum asked for on the first way. -/
def barOverReferendum : Precedence :=
  { prevails := "war-or-emergency", over := "referendum", basis := [a169] }

/-- Article 169 prevails over the joint committee's way. -/
def barOverCommittee : Precedence :=
  { prevails := "war-or-emergency", over := "committee", basis := [a169] }

/-- Article 169 prevails over the joint committee's way with a referendum. -/
def barOverCommitteeReferendum : Precedence :=
  { prevails := "war-or-emergency", over := "committee-referendum", basis := [a169] }

/-- Article 169 prevails over the way of article 167.2. -/
def barOverOverride : Precedence :=
  { prevails := "war-or-emergency", over := "override", basis := [a169] }

/-- Article 169 prevails over the way of article 167.2 with a referendum. -/
def barOverOverrideReferendum : Precedence :=
  { prevails := "war-or-emergency", over := "override-referendum", basis := [a169] }

/-- Article 169 prevails over article 168: it bars every reform. -/
def barOverProtected : Precedence :=
  { prevails := "war-or-emergency", over := "protected-part", basis := [a169] }

/-- Article 169 prevails over a proposal put to the Congress. -/
def barOverCongressProposal : Precedence :=
  { prevails := "war-or-emergency", over := "congress-proposal", basis := [a169] }

/-- Article 169 prevails over a proposal of Senators. -/
def barOverSenateProposal : Precedence :=
  { prevails := "war-or-emergency", over := "senate-proposal", basis := [a169] }

/-- Article 169 prevails over the Government's consent. -/
def barOverConsent : Precedence :=
  { prevails := "war-or-emergency", over := "government-consent", basis := [a169] }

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
        protectedPart, congressProposal1978, senateProposal1978, emergencyBar]
    precedence :=
      [barOverReferendum, barOverCommittee, barOverCommitteeReferendum, barOverOverride,
        barOverOverrideReferendum, barOverProtected, barOverCongressProposal,
        barOverSenateProposal] }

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
      [agreedReferendum, committee1982, committeeReferendum, override1982, overrideReferendum,
        protectedPart, congressProposal1982, consent1982, senateProposal1982, emergencyBar]
    precedence :=
      [barOverReferendum, barOverCommittee, barOverCommitteeReferendum, barOverOverride,
        barOverOverrideReferendum, barOverProtected, barOverCongressProposal,
        barOverSenateProposal, barOverConsent] }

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
        protectedPart, congressProposal1994, senateProposal1994, consent1994, emergencyBar]
    precedence :=
      [barOverReferendum, barOverCommittee, barOverCommitteeReferendum, barOverOverride,
        barOverOverrideReferendum, barOverProtected, barOverCongressProposal,
        barOverSenateProposal, barOverConsent] }

/-- Spain's constitutional amendment cell. The standard amendment is a bill of the Government
that touches a part that article 168 does not name, begun in no time of war or of a state of
article 116, passes each chamber by three fifths, and draws no request for a referendum. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ =>
      { part := .ordinary, passage := .agreed, referendum := false, brought := .bill,
        emergency := false, budgetary := false }
    versions := [since1978, since1982, since1994] }

end OWL.World.ES.Cells.GovConstitutionAmendment
