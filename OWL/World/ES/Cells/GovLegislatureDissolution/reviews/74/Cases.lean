import OWL.World.ES.Cells.GovLegislatureDissolution.Encoding

/-!
# Spain's dissolution of the legislature: the cases of review 74

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 62, 64, 68, 99, 115, 116 and 168, its eighth transitional
provision and its final provision. The chamber is the Congress of Deputies.
-/

namespace OWL.World.ES.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r74first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r74late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 168.1: «mayoría de dos tercios de cada Cámara». -/
def r74twoThirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Article 115.2 bars the proposal while a motion of censure is in progress, article 115.3 bars
a new dissolution within a year of the last one, and article 116.5 bars a dissolution of the
Congress while a state of alarm, exception or siege is declared. The text gives no other bar. -/
theorem motion_year_and_emergency_bar_a_dissolution :
    (cell.standard r74late).2.value?.map (fun a => a.bars.value?.map (fun bs =>
      Same.sets bs [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency])) =
      some (some true) := by
  decide +kernel

/-- Article 115.3 counts the year «desde la anterior», from the last dissolution, and not from
the election of the Congress. -/
theorem the_year_runs_from_the_last_dissolution :
    (cell.standard r74late).2.value?.map (fun a => a.bars.value?.map (fun bs =>
      bs.any (fun b => Same.same b (.afterDissolution { count := 12, unit := .month })) &&
      !(bs.any (fun b => Same.same b (.afterElection { count := 1, unit := .year }))))) =
      some (some true) := by
  decide +kernel

/-- Article 115.1: the President of the Government may propose the dissolution, and the King
decrees it. The text puts the proposal under the President's sole responsibility and names no
ground, so the way is at discretion. -/
theorem president_proposes_and_king_decrees :
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.any (fun w => Same.same w.ground .discretion &&
        w.steps.any (fun s => Same.same s (.initiative [.actor .headOfGovernment])) &&
        w.steps.any (fun s => Same.same s (.decision .headOfState))))) =
      some (some true) := by
  decide +kernel

/-- Article 115.1 in full: «previa deliberación del Consejo de Ministros», the President
proposes, and the King decrees. The cabinet deliberates first and does not decide, since the
proposal is «bajo su exclusiva responsabilidad», the President's own. The eighth transitional
provision let the President of the day use the same power, so the way is there from the first
day. -/
theorem cabinet_deliberates_before_the_proposal :
    (cell.standard r74first).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.any (fun w => Same.same w
        { ground := .discretion
          steps := [.consultation .cabinet, .initiative [.actor .headOfGovernment],
            .decision .headOfState] }))) = some (some true) ∧
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.any (fun w => Same.same w
        { ground := .discretion
          steps := [.consultation .cabinet, .initiative [.actor .headOfGovernment],
            .decision .headOfState] }))) = some (some true) := by
  decide +kernel

/-- Article 99.5: if no candidate has won the confidence of the Congress two months after the
first vote of investiture, the King dissolves both chambers. The ground is stated, the King
acts, and neither chamber votes on it. -/
theorem king_dissolves_when_no_candidate_wins_confidence :
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.any (fun w => Same.same w.ground .stated &&
        w.steps.any (fun s => Same.same s (.decision .headOfState)) &&
        !(w.steps.any (fun s => Same.same s (.vote .lowerChamber [r74twoThirds]))) &&
        !(w.steps.any (fun s => Same.same s (.vote .upperChamber [r74twoThirds])))))) =
      some (some true) := by
  decide +kernel

/-- Article 168.1: when a total revision of the Constitution, or a partial one of the parts it
names, is proposed, each chamber approves the principle by a majority of two thirds, and the
Cortes are dissolved at once. The ground is stated, and the way holds a vote of two thirds of the
Congress and one of two thirds of the Senate. The text sets no order between the two votes and
does not say who dissolves, and the case says neither. -/
theorem revision_is_voted_by_two_thirds_of_each_chamber :
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.any (fun w => Same.same w.ground .stated &&
        w.steps.any (fun s => Same.same s (.vote .lowerChamber [r74twoThirds])) &&
        w.steps.any (fun s => Same.same s (.vote .upperChamber [r74twoThirds]))))) =
      some (some true) := by
  decide +kernel

/-- The text gives three ways and no more: articles 115.1, 99.5 and 168.1. One is at discretion
and two are on a stated ground, in whatever order the cell lists them. The end of the four years
of article 68.4 is not a dissolution. -/
theorem three_ways_and_one_at_discretion :
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.map (fun w => w.ground))) = some (some [.discretion, .stated, .stated]) ∨
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.map (fun w => w.ground))) = some (some [.stated, .discretion, .stated]) ∨
    (cell.standard r74late).2.value?.map (fun a => a.ways.value?.map (fun ws =>
      ws.map (fun w => w.ground))) = some (some [.stated, .stated, .discretion]) := by
  decide +kernel

/-- The answer leaves nothing open: no gap, no missing fact and no point left to a person, on the
first day as in December 2026. -/
theorem dissolution_answer_leaves_nothing_open :
    isPartial (cell.standard r74first).2 = false ∧ humanPoints (cell.standard r74first).2 = [] ∧
    isPartial (cell.standard r74late).2 = false ∧ humanPoints (cell.standard r74late).2 = [] := by
  decide +kernel

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_publication_has_no_answer :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r74first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026. None touches articles
62, 64, 68, 99, 115, 116 or 168, so the answer on each of those days is the answer of the first
day. -/
theorem later_wordings_leave_the_dissolution_as_it_was :
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r74first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r74first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r74first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r74first ∧
    cell.standard r74late = cell.standard r74first := by
  decide +kernel

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_fact_of_the_cell_changes_the_answer :
    cell.fire r74first {} = cell.standard r74first ∧
    cell.fire r74late {} = cell.standard r74late := by
  decide +kernel

end OWL.World.ES.Cells.GovLegislatureDissolution
