import OWL.World.ES.Cells.GovPowersJudicialReview.Encoding

/-!
# Spain's review of laws: the cases of review 313

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are the Constitution of 1978,
articles 161 to 165, and the Organic Law 2/1979 of the Constitutional Court in its wordings, as
the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r313eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r313first : Date := { year := 1978, month := 12, day := 29 }

/-- 24 October 1979, the day before the Court's organic law came into force. -/
def r313actEve : Date := { year := 1979, month := 10, day := 24 }

/-- 25 October 1979, the first day of the Court's organic law. -/
def r313act : Date := { year := 1979, month := 10, day := 25 }

/-- 7 June 1985, the last day of the first prior appeal. -/
def r313lastPrior : Date := { year := 1985, month := 6, day := 7 }

/-- 8 June 1985, the first day without a prior appeal. -/
def r313noPrior : Date := { year := 1985, month := 6, day := 8 }

/-- 11 May 1999, the day before the conflict in defence of local autonomy. -/
def r313localEve : Date := { year := 1999, month := 5, day := 11 }

/-- 12 May 1999, the first day of the conflict in defence of local autonomy. -/
def r313localDay : Date := { year := 1999, month := 5, day := 12 }

/-- 23 September 2015, the day before the second prior appeal. -/
def r313priorEve : Date := { year := 2015, month := 9, day := 23 }

/-- 24 September 2015, the first day of the second prior appeal. -/
def r313prior : Date := { year := 2015, month := 9, day := 24 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r313late : Date := { year := 2026, month := 12, day := 1 }

/-- An ordinary statute, the standard law. -/
def r313ordinary : Local := { statute := .ordinary }

/-- An organic law that is not a statute of autonomy. -/
def r313organic : Local := { statute := .organic }

/-- A statute of autonomy, or a reform of one. -/
def r313autonomy : Local := { statute := .autonomy }

/-- Article 161.1 a) of the Constitution, for the citation that a determined outcome carries. -/
def r313law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-161", version := "1978-12-29"
    language := "es"
    quote := "Del recurso de inconstitucionalidad contra leyes y disposiciones normativas con" }

/-- Whether, on a day and for a kind of statute, a statement holds of the answer. -/
def r313says : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether the Constitutional Court alone reviews laws, and its ruling strikes them down. -/
def r313annuls : Answer → Bool := fun a =>
  Same.outcomesBy Same.sets a.courts
    (.determined [{ court := .apexCourt, remedy := .annul }] [r313law])

/-- Fifty members of a chamber. -/
def r313fifty : Actor → Mover := fun c => .members c (.number 50)

/-- Whether this mover is on a list. -/
def r313on : List Mover → Mover → Bool := fun ms m => ms.any (fun x => Same.same x m)

/-- Whether this mover may challenge a law in force, named by the text or among the rest. -/
def r313after : Mover → Answer → Bool := fun m a =>
  a.after.value?.map (fun o => r313on o.named m ||
    o.rest.value?.map (fun ms => r313on ms m) == some true) == some true

/-- Whether this mover may bring a law before the Court before it comes into force. -/
def r313before : Mover → Answer → Bool := fun m a =>
  a.before.value?.map (fun ms => r313on ms m) == some true

/-- Whether some mover may bring a law before the Court before it comes into force. -/
def r313drafts : Answer → Bool := fun a =>
  a.before.value?.map (fun ms => ms.any (fun _ => true)) == some true

/-- The President of the Government, the Defensor del Pueblo, fifty Deputies and fifty Senators. -/
def r313four : List Mover :=
  [ .actor .headOfGovernment, .actor .ombudsman, r313fifty .lowerChamber, r313fifty .upperChamber ]

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r313_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r313eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Articles 161.1 a) and 164.1 of the Constitution: the Constitutional Court hears the appeal, and
its ruling has full effect for everyone. -/
theorem r313_the_court_strikes_down_laws_from_the_first_day :
    r313says r313first r313ordinary r313annuls = true := by
  and_intros <;> rfl

/-- Article 162.1 a): the President of the Government, the Defensor del Pueblo, fifty Deputies and
fifty Senators. -/
theorem r313_four_movers_from_the_first_day :
    r313says r313first r313ordinary (fun a => r313four.all (fun m => r313after m a)) = true := by
  and_intros <;> rfl

/-- Article 162.1 a): the executives of the Comunidades Autónomas and, where it applies, their
assemblies. -/
theorem r313_the_regions_from_the_first_day :
    r313says r313first r313ordinary (r313after (.actor .regions)) = true := by
  and_intros <;> rfl

/-- Article 163: a court puts the question to the Constitutional Court. -/
theorem r313_the_courts_refer_a_question_from_the_first_day :
    r313says r313first r313ordinary (r313after (.actor .courts)) = true := by
  and_intros <;> rfl

/-- Article 39.1 of the Court's organic law: a law found unconstitutional is declared void. -/
theorem r313_the_court_annuls_from_25_october_1979 :
    r313says r313act r313ordinary r313annuls = true := by
  and_intros <;> rfl

/-- Articles 32 and 35 of the Court's organic law: the same four, the regions and the courts. -/
theorem r313_six_movers_from_25_october_1979 :
    r313says r313act r313ordinary (fun a => r313four.all (fun m => r313after m a) &&
      r313after (.actor .regions) a && r313after (.actor .courts) a) = true := by
  and_intros <;> rfl

/-- Article 79.1 in its first wording reaches the drafts of statutes of autonomy and organic laws
alone. -/
theorem r313_no_prior_appeal_against_an_ordinary_statute_in_1979 :
    r313says r313act r313ordinary r313drafts = false := by
  and_intros <;> rfl

/-- Article 79.1 and 79.2 in its first wording: whoever may appeal against an organic law in force
may appeal against its draft. -/
theorem r313_prior_appeal_against_an_organic_law_from_25_october_1979 :
    r313says r313act r313organic (fun a => r313four.all (fun m => r313before m a)) = true := by
  and_intros <;> rfl

/-- Article 79.1 a) and 79.2 in its first wording: the same for the draft of a statute of autonomy.
-/
theorem r313_prior_appeal_against_a_statute_of_autonomy_from_25_october_1979 :
    r313says r313act r313autonomy (fun a => r313four.all (fun m => r313before m a)) = true := by
  and_intros <;> rfl

/-- Before the Court's organic law no text gives an appeal against the draft of an organic law. -/
theorem r313_no_prior_appeal_on_24_october_1979 :
    r313says r313actEve r313organic r313drafts = false := by
  and_intros <;> rfl

/-- Article 35: a court refers a law that applies to its case, and a draft does not. -/
theorem r313_the_courts_do_not_refer_a_draft :
    r313says r313act r313organic (r313before (.actor .courts)) = false := by
  and_intros <;> rfl

/-- The last day of the first wording of article 79. -/
theorem r313_prior_appeal_still_on_7_june_1985 :
    r313says r313lastPrior r313organic (fun a => r313four.all
      (fun m => r313before m a)) = true := by
  and_intros <;> rfl

/-- Article 79 is repealed from 8 June 1985. -/
theorem r313_no_prior_appeal_against_an_organic_law_from_8_june_1985 :
    r313says r313noPrior r313organic r313drafts = false := by
  and_intros <;> rfl

/-- The same for the draft of a statute of autonomy. -/
theorem r313_no_prior_appeal_against_a_statute_of_autonomy_from_8_june_1985 :
    r313says r313noPrior r313autonomy r313drafts = false := by
  and_intros <;> rfl

/-- The day before article 79 came back. -/
theorem r313_no_prior_appeal_against_a_statute_of_autonomy_on_23_september_2015 :
    r313says r313priorEve r313autonomy r313drafts = false := by
  and_intros <;> rfl

/-- Article 79.1 and 79.3 from 24 September 2015: whoever may appeal against a statute of autonomy
may appeal against its draft, or that of its reform. -/
theorem r313_prior_appeal_against_a_statute_of_autonomy_from_24_september_2015 :
    r313says r313prior r313autonomy (fun a => r313four.all (fun m => r313before m a)) = true := by
  and_intros <;> rfl

/-- The new article 79 does not reach the other organic laws. -/
theorem r313_no_prior_appeal_against_an_organic_law_from_24_september_2015 :
    r313says r313prior r313organic r313drafts = false := by
  and_intros <;> rfl

/-- Nor does it reach ordinary statutes. -/
theorem r313_no_prior_appeal_against_an_ordinary_statute_in_2026 :
    r313says r313late r313ordinary r313drafts = false := by
  and_intros <;> rfl

/-- Articles 75 bis and 75 ter from 12 May 1999: municipalities and provinces may bring a law of the
State before the Court, in defence of local autonomy. -/
theorem r313_local_bodies_join_on_12_may_1999 :
    Same.same (cell.fire r313localEve r313ordinary).2
      (cell.fire r313localDay r313ordinary).2 = false := by
  and_intros <;> rfl

/-- Articles 32 and 35 are not touched by the conflict in defence of local autonomy. -/
theorem r313_the_six_movers_stay_on_12_may_1999 :
    r313says r313localDay r313ordinary (fun a => r313four.all (fun m => r313after m a) &&
      r313after (.actor .regions) a && r313after (.actor .courts) a) = true := by
  and_intros <;> rfl

/-- Articles 32 and 35 stand as they did in 1979 on who may ask. -/
theorem r313_six_movers_in_2026 :
    r313says r313late r313ordinary (fun a => r313four.all (fun m => r313after m a) &&
      r313after (.actor .regions) a && r313after (.actor .courts) a) = true := by
  and_intros <;> rfl

/-- Articles 161 and 163 of the Constitution and 5.2 of the Judiciary Act: a court that doubts a law
refers it, and does not set it aside. -/
theorem r313_the_court_alone_in_2026 :
    r313says r313late r313ordinary r313annuls = true := by
  and_intros <;> rfl

/-- Article 162.1 a) names the President of the Government, and not the Government. -/
theorem r313_the_cabinet_is_not_a_mover :
    r313says r313late r313ordinary (r313after (.actor .cabinet)) = false := by
  and_intros <;> rfl

/-- Article 162.1 a) asks for fifty Deputies. -/
theorem r313_forty_nine_deputies_are_too_few :
    r313says r313late r313ordinary (r313after (.members .lowerChamber (.number 49))) = false := by
  and_intros <;> rfl

/-- Article 32.1: the same movers for statutes of autonomy, organic laws and the other laws of the
State. -/
theorem r313_the_kind_of_statute_changes_nothing_once_in_force :
    Same.same ((cell.fire r313late r313organic).2.value?.map (fun a => a.after))
      ((cell.fire r313late r313ordinary).2.value?.map (fun a => a.after)) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersJudicialReview
