import OWL.World.ES.Cells.GovConstitutionAmendment.Encoding

/-!
# Spain's constitutional amendment: the cases of review 111

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 167 and 168, the Standing Orders of the Congress of 1982, articles 146 and 147, the
Standing Orders of the Senate of 1994, articles 156 to 159, and the organic law on the referendum
of 1980, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r111eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r111first : Date := { year := 1978, month := 12, day := 29 }

/-- The day the Standing Orders of the Congress came into force, 24 February 1982. -/
def r111orders : Date := { year := 1982, month := 2, day := 24 }

/-- The day from which the mirror holds the Standing Orders of the Senate, 10 May 1994. -/
def r111senate : Date := { year := 1994, month := 5, day := 10 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r111late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 167.1 of the Constitution: «una mayoría de tres quintos de cada una de las
Cámaras». -/
def r111fifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- Article 167.2 of the Constitution: «la mayoría absoluta del Senado». -/
def r111absolute : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Article 79.1 of the Constitution: «con asistencia de la mayoría de sus miembros». -/
def r111quorum : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Article 167.3 of the Constitution: «dentro de los quince días siguientes a su aprobación»,
days the text does not qualify, as a wait when nobody asks for a referendum. -/
def r111fifteen : Step := .wait { count := 15, unit := .unqualifiedDay }

/-- Whether a step is a vote of a body by one threshold, with or without the quorum of article
79.1 of the Constitution written beside it. -/
def r111votes : Actor → VoteThreshold → Step → Bool := fun a t s =>
  Same.same s (.vote a [t]) || Same.same s (.vote a [t] [r111quorum])

/-- Whether a step is a vote of the Congress by two thirds, whatever the two thirds are a share
of: article 167.2 of the Constitution says «por mayoría de dos tercios» and no more. -/
def r111thirds : Step → Bool := fun s =>
  r111votes .lowerChamber
      { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast } s ||
    r111votes .lowerChamber
      { share := { num := 2, den := 3 }, base := .membersPresent, bound := .atLeast } s ||
    r111votes .lowerChamber
      { share := { num := 2, den := 3 }, base := .votesCast, bound := .atLeast } s ||
    r111votes .lowerChamber
      { share := { num := 2, den := 3 }, base := .validVotes, bound := .atLeast } s

/-- A reform of a part that article 168 does not name, where a tenth of a chamber asks for a
referendum. -/
def r111asked : Local :=
  { part := .ordinary, passage := .agreed, referendum := true, brought := .bill,
    emergency := false, budgetary := false }

/-- A reform of such a part that each chamber passes on the text of the joint committee, with no
request for a referendum. -/
def r111joint : Local :=
  { part := .ordinary, passage := .committee, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A reform of such a part that the Congress passes under article 167.2, with no request for a
referendum. -/
def r111second : Local :=
  { part := .ordinary, passage := .override, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A total revision of the Constitution, with no request for a referendum. -/
def r111revision : Local :=
  { part := .revision, passage := .agreed, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A reform that touches the preliminary title, with no request for a referendum. -/
def r111preliminary : Local :=
  { part := .preliminary, passage := .agreed, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A reform that touches the first section of the second chapter of Title I, with no request for
a referendum. -/
def r111fundamental : Local :=
  { part := .fundamental, passage := .agreed, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- A reform that touches Title II, with no request for a referendum. -/
def r111crown : Local :=
  { part := .crown, passage := .agreed, referendum := false, brought := .bill,
    emergency := false, budgetary := false }

/-- Article 167.1 of the Constitution, «Los proyectos de reforma constitucional deberán ser
aprobados por una mayoría de tres quintos de cada una de las Cámaras»: in 2026 the Congress
passes a reform by three fifths of its members. -/
theorem congress_passes_a_reform_by_three_fifths :
    (cell.standard r111late).2.value?.map (·.steps.any (r111votes .lowerChamber r111fifths))
      = some true := by
  and_intros <;> rfl

/-- The same words: in 2026 the Senate passes it by three fifths of its members. -/
theorem senate_passes_a_reform_by_three_fifths :
    (cell.standard r111late).2.value?.map (·.steps.any (r111votes .upperChamber r111fifths))
      = some true := by
  and_intros <;> rfl

/-- Article 167.3: a tenth of either chamber may ask for a referendum «dentro de los quince días
siguientes a su aprobación». Where nobody asks, the fifteen days are a wait, in days the text
does not qualify. -/
theorem fifteen_days_pass_where_nobody_asks_for_a_referendum :
    (cell.standard r111late).2.value?.map (·.steps.any (fun s => Same.same s r111fifteen))
      = some true := by
  and_intros <;> rfl

/-- The standard reform in 2026 is those three steps and no other, the Congress first: no
referendum, no election, and no step of the King or the Government. -/
theorem standard_reform_is_two_votes_and_a_wait :
    (cell.standard r111late).2.value?.map (fun a =>
      Same.same a.steps
          [.vote .lowerChamber [r111fifths], .vote .upperChamber [r111fifths], r111fifteen] ||
        Same.same a.steps
          [.vote .lowerChamber [r111fifths] [r111quorum],
            .vote .upperChamber [r111fifths] [r111quorum], r111fifteen])
      = some true := by
  and_intros <;> rfl

/-- Article 167.1 was in force on the Constitution's first day, and its three fifths are «de cada
una de las Cámaras»: the Congress's vote is in the answer from then. -/
theorem three_fifths_of_the_congress_on_the_first_day :
    (cell.standard r111first).2.value?.map (·.steps.any (r111votes .lowerChamber r111fifths))
      = some true := by
  and_intros <;> rfl

/-- The same for the Senate's vote on the first day. -/
theorem three_fifths_of_the_senate_on_the_first_day :
    (cell.standard r111first).2.value?.map (·.steps.any (r111votes .upperChamber r111fifths))
      = some true := by
  and_intros <;> rfl

/-- Article 167.3 was in force on the first day too: the fifteen days are in the answer from
then. -/
theorem fifteen_days_on_the_first_day :
    (cell.standard r111first).2.value?.map (·.steps.any (fun s => Same.same s r111fifteen))
      = some true := by
  and_intros <;> rfl

/-- Article 146.2 of the Standing Orders of the Congress asks «el voto favorable de los tres
quintos de los miembros de la Cámara», which restates the Constitution: on the Standing Orders'
first day the standard answer is the one of 2026. -/
theorem congress_standing_orders_keep_the_standard_reform :
    Same.same (cell.standard r111orders).2 (cell.standard r111late).2 = true := by
  and_intros <;> rfl

/-- Article 156.1 of the Standing Orders of the Senate asks «una mayoría favorable de tres quintos
de Senadores en una votación final sobre el conjunto», which restates the Constitution: on the
first day the mirror holds them the standard answer is the one of 2026. -/
theorem senate_standing_orders_keep_the_standard_reform :
    Same.same (cell.standard r111senate).2 (cell.standard r111late).2 = true := by
  and_intros <;> rfl

/-- Article 167.3: where a tenth of a chamber asks, the reform «será sometida a referéndum para
su ratificación». No text in the mirror sets the majority by which the voters ratify, so the way
through a referendum is not determined and a point is left to a person. -/
theorem a_referendum_asked_for_has_no_set_majority :
    (cell.fire r111late r111asked).2.isDetermined = false ∧
    ¬ (humanPoints (cell.fire r111late r111asked).2 = []) := by
  decide +kernel

/-- On the Constitution's first day the way through a referendum is not determined either. -/
theorem a_referendum_asked_for_on_the_first_day_is_not_determined :
    (cell.fire r111first r111asked).2.isDetermined = false := by
  and_intros <;> rfl

/-- Article 168.3: a total revision «será sometida a referéndum para su ratificación», asked
for or not, and no text sets the majority. -/
theorem a_total_revision_has_no_set_majority :
    (cell.fire r111late r111revision).2.isDetermined = false ∧
    ¬ (humanPoints (cell.fire r111late r111revision).2 = []) := by
  decide +kernel

/-- Article 168.1 and 168.3: the same for a reform that touches «al Título preliminar». -/
theorem a_reform_of_the_preliminary_title_has_no_set_majority :
    (cell.fire r111late r111preliminary).2.isDetermined = false ∧
    ¬ (humanPoints (cell.fire r111late r111preliminary).2 = []) := by
  decide +kernel

/-- The same for a reform that touches «al Capítulo segundo, Sección primera del Título I». -/
theorem a_reform_of_the_fundamental_rights_has_no_set_majority :
    (cell.fire r111late r111fundamental).2.isDetermined = false ∧
    ¬ (humanPoints (cell.fire r111late r111fundamental).2 = []) := by
  decide +kernel

/-- The same for a reform that touches «al Título II». -/
theorem a_reform_of_the_crown_has_no_set_majority :
    (cell.fire r111late r111crown).2.isDetermined = false ∧
    ¬ (humanPoints (cell.fire r111late r111crown).2 = []) := by
  decide +kernel

/-- Article 167.1, «una Comisión de composición paritaria de Diputados y Senadores, que
presentará un texto que será votado por el Congreso y el Senado», with article 146.3 of the
Standing Orders of the Congress and article 156.4 of those of the Senate: in 2026 each chamber
passes the joint committee's text by three fifths. -/
theorem joint_committee_text_needs_three_fifths_of_each_chamber :
    (cell.fire r111late r111joint).2.value?.map (fun a =>
      a.steps.any (r111votes .lowerChamber r111fifths) &&
        a.steps.any (r111votes .upperChamber r111fifths))
      = some true := by
  and_intros <;> rfl

/-- The way through the joint committee has a step the standard reform lacks, the committee
putting its text to the chambers: the two answers are not the same. -/
theorem joint_committee_way_is_not_the_standard_one :
    Same.same (cell.fire r111late r111joint).2 (cell.standard r111late).2 = false := by
  and_intros <;> rfl

/-- Article 167.3 follows every approval by the Cortes: the fifteen days are in the way through
the joint committee too. -/
theorem joint_committee_way_keeps_the_fifteen_days :
    (cell.fire r111late r111joint).2.value?.map
      (·.steps.any (fun s => Same.same s r111fifteen))
      = some true := by
  and_intros <;> rfl

/-- Article 167.2: where the chambers do not pass the joint committee's text, the Congress may
pass the reform another way, which is not the standard one. -/
theorem second_way_of_article_167_is_not_the_standard_one :
    Same.same (cell.fire r111late r111second).2 (cell.standard r111late).2 = false := by
  and_intros <;> rfl

/-- Article 167.2, «siempre que el texto hubiere obtenido el voto favorable de la mayoría absoluta
del Senado»: where the answer on that way is determined, it holds a vote of the Senate by more
than half of its members. -/
theorem second_way_needs_an_absolute_majority_of_the_senate :
    ((cell.fire r111late r111second).2.value?.map
      (·.steps.any (r111votes .upperChamber r111absolute)) == some false) = false := by
  and_intros <;> rfl

/-- Article 167.2, «el Congreso, por mayoría de dos tercios, podrá aprobar la reforma»: where
the answer on that way is determined, it holds a vote of the Congress by two thirds. -/
theorem second_way_needs_two_thirds_in_the_congress :
    ((cell.fire r111late r111second).2.value?.map (·.steps.any r111thirds) == some false)
      = false := by
  and_intros <;> rfl

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem eve_of_the_constitution_is_not_covered :
    (cell.standard r111eve).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovConstitutionAmendment
