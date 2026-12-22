import OWL.World.ES.Cells.GovPowersJudicialReview.Encoding

/-!
# Spain's review of laws: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- A day in 2026, after the newest wording of each provision that the cell cites. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- One court reviews a statute: the Tribunal Constitucional, whose ruling strikes it down for
everyone. -/
theorem the_tribunal_annuls :
    (cell.standard day2026).1 = "statute" ∧
    (cell.standard day2026).2.value?.map (·.courts.value?) =
      some (some [{ court := .apexCourt, remedy := .annul }]) := by
  and_intros <;> rfl

/-- No text lets anyone bring an ordinary statute before the Tribunal before it comes into
force. -/
theorem no_prior_appeal_against_a_statute :
    (cell.standard day2026).2.value?.map (·.before) =
      some (.noRule searches [lotc2y2015, lotc79y2015, lotc31]) := by
  and_intros <;> rfl

/-- A statute in force may be challenged by the President of the Government, the Defensor del
Pueblo, 50 Deputies, 50 Senators and the Autonomous Communities, and brought by a court in a case.
The municipality or province that the statute alone addresses, and the Basque Juntas Generales and
Diputaciones Forales, may bring it in a conflict. The rest is the conflict of the municipalities
and provinces counted as shares, which a mover cannot hold. -/
theorem who_may_challenge_a_statute :
    (cell.standard day2026).2.value?.map (·.after.value?.map (·.named)) =
      some (some
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts,
          .actor (.other "municipio o provincia que sea destinatario único de la ley"),
          .actor (.other "Juntas Generales"), .actor (.other "Diputaciones Forales")]) ∧
    (cell.standard day2026).2.value?.map (·.after.value?.map (·.rest.stops)) =
      some (some [localGap]) := by
  and_intros <;> rfl

/-- Nothing in the answer is left to a person, for an ordinary statute or for the draft of a
statute of autonomy. -/
theorem nothing_is_left_to_a_person :
    humanPoints (cell.standard day2026).2 = [] ∧
    humanPoints (cell.fire day2026 { statute := .autonomy }).2 = [] := by
  and_intros <;> rfl

/-- The draft of a statute of autonomy may be brought before the Tribunal, by those who may
challenge a statute of autonomy. -/
theorem a_statute_of_autonomy_before_it_comes_into_force :
    (cell.fire day2026 { statute := .autonomy }).1 = "statute-of-autonomy" ∧
    (cell.fire day2026 { statute := .autonomy }).2.value?.map (·.before) =
      some (.determined
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions]
        [lotc79y2015, lotc79whoy2015, lotc32, lotc32regions]) ∧
    (cell.fire day2026 { statute := .organic }).1 = "statute" := by
  and_intros <;> rfl

/-- The prior appeal against statutes of autonomy returns on 24 September 2015. -/
theorem the_prior_appeal_returns_on_24_september_2015 :
    (cell.fire { year := 2015, month := 9, day := 24 } { statute := .autonomy }).1 =
      "statute-of-autonomy" ∧
    (cell.fire { year := 2015, month := 9, day := 23 } { statute := .autonomy }).1 = "statute" ∧
    (cell.fire { year := 2015, month := 9, day := 23 } { statute := .autonomy }).2.value?.map
      (·.before) = some (.noRule searches [lotc2y1999, lotc31]) := by
  and_intros <;> rfl

/-- The local authorities' conflict comes in on 12 May 1999, with three more movers, and the
municipalities and provinces counted as shares left as a gap. -/
theorem local_authorities_from_12_may_1999 :
    (cell.standard { year := 1999, month := 5, day := 12 }).1 = "statute" ∧
    (cell.standard { year := 1999, month := 5, day := 12 }).2.value?.map
      (·.after.value?.map (·.named)) =
      some (some
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts,
          .actor (.other "municipio o provincia que sea destinatario único de la ley"),
          .actor (.other "Juntas Generales"), .actor (.other "Diputaciones Forales")]) ∧
    (cell.standard { year := 1999, month := 5, day := 12 }).2.value?.map
      (·.after.value?.map (·.rest.stops)) = some (some [localGap]) ∧
    (cell.standard { year := 1999, month := 5, day := 11 }).2.value?.map
      (·.after.value?.map (·.named)) =
      some (some
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts]) ∧
    (cell.standard { year := 1999, month := 5, day := 11 }).2.value?.map
      (·.after.value?.map (·.rest)) =
      some (some (.determined [] [lotc29, lotc32, lotc32regions, lotc35])) := by
  and_intros <;> rfl

/-- From 12 March 2010 the Basque Juntas Generales and Diputaciones Forales may also bring a
conflict in defence of foral autonomy: the movers are the same, and the citations add the fifth
additional provision and the wording of article 35 of 26 May 2007. -/
theorem foral_autonomy_from_12_march_2010 :
    (cell.standard { year := 2010, month := 3, day := 12 }).1 = "statute" ∧
    (cell.standard { year := 2010, month := 3, day := 12 }).2.value?.map (·.after) =
      some (.determined { named := movers, rest := .undetermined [localGap] }
        [a162, a163, lotc29, lotc32, lotc32regions, lotc35y2007, lotc75, lotc75who, lotcBasque,
          lotcForal, lotcForalWho]) ∧
    (cell.standard { year := 2010, month := 3, day := 11 }).2.value?.map (·.after) =
      some (.determined { named := movers, rest := .undetermined [localGap] }
        [a162, a163, lotc29, lotc32, lotc32regions, lotc35, lotc75, lotc75who, lotcBasque]) := by
  and_intros <;> rfl

/-- The prior appeal against organic laws ends on 8 June 1985. -/
theorem the_prior_appeal_ends_on_8_june_1985 :
    (cell.fire { year := 1985, month := 6, day := 8 } { statute := .organic }).1 = "statute" ∧
    (cell.fire { year := 1985, month := 6, day := 8 } { statute := .organic }).2.value?.map
      (·.before) = some (.noRule searches [lotc2y1985, lotc31]) ∧
    (cell.fire { year := 1985, month := 6, day := 7 } { statute := .organic }).1 =
      "organic-law" := by
  and_intros <;> rfl

/-- From 25 October 1979 the Organic Law gives the prior appeal against organic laws, a statute
of autonomy among them, to those who may challenge them in force, and none against an ordinary
statute, and names who may challenge a statute in force. -/
theorem the_organic_law_from_25_october_1979 :
    (cell.standard { year := 1979, month := 10, day := 25 }).1 = "statute" ∧
    (cell.standard { year := 1979, month := 10, day := 25 }).2.value?.map (·.before) =
      some (.noRule searches [lotc2, lotc79, lotc31]) ∧
    (cell.fire { year := 1979, month := 10, day := 25 } { statute := .organic }).2.value?.map
      (·.before) =
      some (.determined
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions]
        [lotc79, lotc79who, lotc32, lotc32regions]) ∧
    (cell.fire { year := 1979, month := 10, day := 25 } { statute := .autonomy }).1 =
      "organic-law" ∧
    (cell.standard { year := 1979, month := 10, day := 25 }).2.value?.map
      (·.after.value?.map (·.named)) =
      some (some
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts]) := by
  and_intros <;> rfl

/-- Until 24 October 1979 the Constitution alone: it names who may challenge a law, the
Autonomous Communities among them, and leaves the rest to the organic law. -/
theorem the_constitution_alone_until_24_october_1979 :
    (cell.standard { year := 1979, month := 10, day := 24 }).1 = "constitution" ∧
    (cell.standard { year := 1979, month := 10, day := 24 }).2.value?.map (·.before) =
      some (.delegated (.body .legislature) [a161others, a165]) ∧
    (cell.standard { year := 1979, month := 10, day := 24 }).2.value?.map
      (·.after.value?.map (·.named)) =
      some (some
        [.actor .headOfGovernment, .actor .ombudsman, .members .lowerChamber (.number 50),
          .members .upperChamber (.number 50), .actor .regions, .actor .courts]) ∧
    (cell.standard { year := 1979, month := 10, day := 24 }).2.value?.map
      (·.after.value?.map (·.rest)) =
      some (some (.delegated (.body .legislature) [a162others, a165])) := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "constitution" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersJudicialReview
