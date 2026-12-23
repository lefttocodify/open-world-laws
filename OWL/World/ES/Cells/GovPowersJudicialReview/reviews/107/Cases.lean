import OWL.World.ES.Cells.GovPowersJudicialReview.Encoding

/-!
# Spain's judicial review: the cases of review 107

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 53, 123, 153 and 161 to 165, and the Organic Law of the Constitutional Court of 1979,
articles 2, 27, 29, 31, 32, 35, 38, 39, 55, 75 bis to 75 quinquies and 79, as the text mirror
holds them.
-/

namespace OWL.World.ES.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r107first : Date := { year := 1978, month := 12, day := 29 }

/-- The day from which the mirror holds the Organic Law of the Constitutional Court, 25 October
1979. -/
def r107court : Date := { year := 1979, month := 10, day := 25 }

/-- A day in 1980, while article 79 of the Organic Law gave a prior appeal against the drafts of
statutes of autonomy and of organic laws. -/
def r107prior : Date := { year := 1980, month := 6, day := 1 }

/-- A day in 1990, between the repeal of article 79 and its new wording of 2015. -/
def r107between : Date := { year := 1990, month := 1, day := 1 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r107late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 162.1 a) of the Constitution and article 32.1 of the Organic Law: «el Presidente del
Gobierno». -/
def r107president : Mover := .actor .headOfGovernment

/-- The same provisions: «el Defensor del Pueblo». -/
def r107defender : Mover := .actor .ombudsman

/-- The same provisions: «50 Diputados». -/
def r107deputies : Mover := .members .lowerChamber (.number 50)

/-- The same provisions: «50 Senadores». -/
def r107senators : Mover := .members .upperChamber (.number 50)

/-- Article 163 of the Constitution and article 35 of the Organic Law: a judge or court, in a
case. -/
def r107judges : Mover := .actor .courts

/-- Article 162.1 a) of the Constitution: «los órganos colegiados ejecutivos de las Comunidades
Autónomas y, en su caso, las Asambleas de las mismas». -/
def r107regions : Mover := .actor .regions

/-- Whether a list of movers holds the President of the Government, the Defender of the People,
fifty deputies and fifty senators. -/
def r107four : List Mover → Bool := fun s =>
  s.any (fun x => Same.same x r107president) && s.any (fun x => Same.same x r107defender) &&
    s.any (fun x => Same.same x r107deputies) && s.any (fun x => Same.same x r107senators)

/-- Whether an outcome names nobody: no rule, or the empty list. -/
def r107nobody : Outcome (List Mover) → Bool := fun o =>
  Same.same o (.noRule ["review 107"] []) || o.value? == some []

/-- Article 161.1 a) of the Constitution gives the review of laws to the Constitutional Court, and
article 39.1 of the Organic Law has a ruling of unconstitutionality declare the provisions void.
On the first day of the Organic Law and in 2026 the one court is the Constitutional Court, and
its ruling strikes the law down for everyone. -/
theorem constitutional_court_alone_strikes_a_law_down :
    (cell.standard r107court).2.value?.map (·.courts.value?) =
      some (some [{ court := .apexCourt, remedy := .annul }]) ∧
    (cell.standard r107late).2.value?.map (·.courts.value?) =
      some (some [{ court := .apexCourt, remedy := .annul }]) := by
  and_intros <;> rfl

/-- Article 164.1 of the Constitution: the rulings that declare a law unconstitutional «tienen
plenos efectos frente a todos», and under article 164.2 the law stays in force only in the part
the ruling does not reach. So on the Constitution alone, on its first day, the court is the
Constitutional Court and its ruling is for everyone. -/
theorem constitution_alone_gives_effects_against_all :
    (cell.standard r107first).2.value?.map (·.courts.value?) =
      some (some [{ court := .apexCourt, remedy := .annul }]) := by
  and_intros <;> rfl

/-- A judge who thinks a law may be contrary to the Constitution «planteará la cuestión ante el
Tribunal Constitucional» (Constitution, article 163). The ordinary courts refer and do not
review: no review in the answer is theirs, on the first day or in 2026. -/
theorem ordinary_courts_refer_and_do_not_review :
    (cell.standard r107first).2.value?.map
      (·.courts.value?.map (·.any fun r => r.court == .courts)) = some (some false) ∧
    (cell.standard r107late).2.value?.map
      (·.courts.value?.map (·.any fun r => r.court == .courts)) = some (some false) := by
  and_intros <;> rfl

/-- In 2026 a law in force may be challenged by the President of the Government, the Defender of
the People, fifty deputies and fifty senators (Constitution, article 162.1 a); Organic Law,
article 32.1), and by a judge or court in a case (Constitution, article 163; Organic Law,
article 35). -/
theorem four_state_movers_and_the_judges_challenge_a_law_in_force :
    (cell.standard r107late).2.value?.map (·.after.value?.map fun l =>
      r107four l.named && l.named.any (fun x => Same.same x r107judges)) =
        some (some true) := by
  and_intros <;> rfl

/-- The same movers are in the Constitution's first wording: on its first day, before the Organic
Law, articles 162.1 a) and 163 already name them. -/
theorem constitution_names_the_challengers_from_its_first_day :
    (cell.standard r107first).2.value?.map (·.after.value?.map fun l =>
      r107four l.named && l.named.any (fun x => Same.same x r107judges)) =
        some (some true) := by
  and_intros <;> rfl

/-- Article 162.1 a) of the Constitution names the executives and the assemblies of the
Autonomous Communities with no condition. Article 32.2 of the Organic Law gives them standing
against the laws of the State «que puedan afectar a su propio ámbito de autonomía». The topic
names a mover whose standing has a condition like any other, so the regions are among the
challengers on the first day, in 1980 and in 2026. -/
theorem regions_challenge_and_are_named_with_their_condition :
    (cell.standard r107first).2.value?.map (·.after.value?.map fun l =>
      l.named.any (fun x => Same.same x r107regions)) = some (some true) ∧
    (cell.standard r107prior).2.value?.map (·.after.value?.map fun l =>
      l.named.any (fun x => Same.same x r107regions)) = some (some true) ∧
    (cell.standard r107late).2.value?.map (·.after.value?.map fun l =>
      l.named.any (fun x => Same.same x r107regions)) = some (some true) := by
  and_intros <;> rfl

/-- Article 162.1 a) does not name a person, the public prosecutor, the King or the Government as
a body: article 162.1 b) gives a person and the prosecutor the appeal for protection, which
article 42 of the Organic Law keeps for acts «sin valor de Ley», and where a law is behind the
violation it is the Court's own chamber that takes the question to the full Court (Organic Law,
article 55.2). None of the four is named among the challengers in 2026. -/
theorem no_person_prosecutor_king_or_cabinet_challenges_a_law :
    (cell.standard r107late).2.value?.map (·.after.value?.map fun l =>
      l.named.any (fun x => Same.same x (.actor .person)) ||
      l.named.any (fun x => Same.same x (.actor .chiefProsecutor)) ||
      l.named.any (fun x => Same.same x (.actor .headOfState)) ||
      l.named.any (fun x => Same.same x (.actor .cabinet))) = some (some false) := by
  and_intros <;> rfl

/-- Article 79 of the Organic Law in its first wording: the drafts of statutes of autonomy and of
organic laws may be appealed before they are law, by those who may appeal against such laws once
in force. In 1980 the four movers of article 32.1 may bring either kind of draft. -/
theorem prior_appeal_of_1979_reaches_organic_laws_and_statutes :
    (cell.fire r107prior { statute := .organic }).2.value?.map
      (·.before.value?.map r107four) = some (some true) ∧
    (cell.fire r107prior { statute := .autonomy }).2.value?.map
      (·.before.value?.map r107four) = some (some true) := by
  and_intros <;> rfl

/-- Between the repeal of 1985 and the wording of 2015 no draft of any kind can be brought before
the Court: in 1990, and on 23 September 2015. -/
theorem no_prior_appeal_between_1985_and_2015 :
    (cell.fire r107between { statute := .organic }).2.value?.map
      (fun a => r107nobody a.before) = some true ∧
    (cell.fire r107between { statute := .autonomy }).2.value?.map
      (fun a => r107nobody a.before) = some true ∧
    (cell.fire { year := 2015, month := 9, day := 23 } { statute := .autonomy }).2.value?.map
      (fun a => r107nobody a.before) = some true := by
  and_intros <;> rfl

/-- Article 79 in its wording of 24 September 2015 gives the prior appeal back for the drafts of
statutes of autonomy and of their reforms, and for nothing else: from that day the four movers
may bring a statute of autonomy, and in 2026 nobody may bring another organic law. -/
theorem prior_appeal_of_2015_reaches_statutes_of_autonomy_only :
    (cell.fire { year := 2015, month := 9, day := 24 } { statute := .autonomy }).2.value?.map
      (·.before.value?.map r107four) = some (some true) ∧
    (cell.fire r107late { statute := .autonomy }).2.value?.map
      (·.before.value?.map r107four) = some (some true) ∧
    (cell.fire r107late { statute := .organic }).2.value?.map
      (fun a => r107nobody a.before) = some true := by
  and_intros <;> rfl

/-- Article 79 gives the prior appeal to those who may appeal against a statute of autonomy once
it is law. Article 32.2 of the Organic Law gives the regions' executives and assemblies that
appeal against a law of the State that may affect their own autonomy, and from 2015 article 79.3
sends to the Constitution too, whose article 162.1 a) names them. So the regions are among those
who may bring a draft statute of autonomy, in 1980 and in 2026. -/
theorem regions_join_the_prior_appeal_against_a_statute_of_autonomy :
    (cell.fire r107prior { statute := .autonomy }).2.value?.map
      (·.before.value?.map fun s => s.any (fun x => Same.same x r107regions)) =
        some (some true) ∧
    (cell.fire r107late { statute := .autonomy }).2.value?.map
      (·.before.value?.map fun s => s.any (fun x => Same.same x r107regions)) =
        some (some true) := by
  and_intros <;> rfl

/-- Statutes of autonomy and the other organic laws are laws that the Court reviews like any other
(Organic Law, article 27.2 a)). In 2026 the kind of statute changes neither the court nor who may
challenge the law in force. -/
theorem kind_of_statute_changes_nothing_once_in_force :
    (cell.standard r107late).2.value?.map (fun a =>
      (cell.fire r107late { statute := .organic }).2.value?.map (fun b =>
        Same.outcomesBy Same.sets a.courts b.courts && Same.same a.after b.after)) =
        some (some true) ∧
    (cell.standard r107late).2.value?.map (fun a =>
      (cell.fire r107late { statute := .autonomy }).2.value?.map (fun b =>
        Same.outcomesBy Same.sets a.courts b.courts && Same.same a.after b.after)) =
        some (some true) := by
  and_intros <;> rfl

/-- The Constitution was published and came into force on 29 December 1978. The day before is
outside the cell, and the first day is not. -/
theorem review_of_laws_starts_with_the_constitution :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r107first).1 = "outside-coverage") ∧
    (cell.standard r107first).2.isDetermined = true := by
  decide +kernel

end OWL.World.ES.Cells.GovPowersJudicialReview
