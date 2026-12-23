import OWL.World.ES.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Spain's judge selection: the cases of review 311

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are the Constitution of 1978,
the Organic Law 1/1980 on the General Council of the Judiciary, the Organic Law 6/1985 of the
Judiciary and the laws that changed its retirement ages, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r311eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r311first : Date := { year := 1978, month := 12, day := 29 }

/-- 1 March 1980, after the Organic Law 1/1980 and before the first council. -/
def r311early : Date := { year := 1980, month := 3, day := 1 }

/-- 1 June 1982, under the first council and before the Judiciary Act. -/
def r311council : Date := { year := 1982, month := 6, day := 1 }

/-- 3 July 1985, the first day of the Judiciary Act. -/
def r311act : Date := { year := 1985, month := 7, day := 3 }

/-- 21 November 1992, the day before article 386 set seventy years. -/
def r311oldAge : Date := { year := 1992, month := 11, day := 21 }

/-- 22 November 1992, the first day of seventy years. -/
def r311seventy : Date := { year := 1992, month := 11, day := 22 }

/-- 9 December 1994, when prosecutors first enter by the specialisation tests. -/
def r311prosecutors : Date := { year := 1994, month := 12, day := 9 }

/-- 23 December 2000, the day before the transitional ages. -/
def r311beforeRise : Date := { year := 2000, month := 12, day := 23 }

/-- 24 December 2000, the first day of the thirty-sixth transitional provision. -/
def r311rise : Date := { year := 2000, month := 12, day := 24 }

/-- 31 December 2003, the last day of seventy-two years. -/
def r311lastTwo : Date := { year := 2003, month := 12, day := 31 }

/-- 1 January 2004, the first day of seventy-one years. -/
def r311one : Date := { year := 2004, month := 1, day := 1 }

/-- 29 December 2004, the day before the council votes by three fifths. -/
def r311beforeFifths : Date := { year := 2004, month := 12, day := 29 }

/-- 30 December 2004, the first day of the three fifths of article 127.1. -/
def r311fifths : Date := { year := 2004, month := 12, day := 30 }

/-- 31 December 2004, the last day of seventy-one years. -/
def r311lastOne : Date := { year := 2004, month := 12, day := 31 }

/-- 1 January 2005, the first day of seventy years again. -/
def r311back : Date := { year := 2005, month := 1, day := 1 }

/-- 5 November 2009, the first day of the tests in commercial law. -/
def r311mercantile : Date := { year := 2009, month := 11, day := 5 }

/-- 18 January 2019, the first day of the three fifths of those present. -/
def r311present : Date := { year := 2019, month := 1, day := 18 }

/-- 30 March 2021, the day before article 570 bis. -/
def r311beforeLimits : Date := { year := 2021, month := 3, day := 30 }

/-- 31 March 2021, the first day of article 570 bis. -/
def r311limits : Date := { year := 2021, month := 3, day := 31 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r311late : Date := { year := 2026, month := 12, day := 1 }

/-- A judge who comes by one route, on a day with a council in its term and tests called under the
Judiciary Act. -/
def r311by : Access → Local := fun a =>
  { access := a, unconstituted := false, called := false, lapsed := false }

/-- The same, while the council is in office past its term. -/
def r311acting : Access → Local := fun a =>
  { access := a, unconstituted := false, called := false, lapsed := true }

/-- The standard judge, before the first council was constituted. -/
def r311without : Local :=
  { access := .entry, unconstituted := true, called := false, lapsed := false }

/-- The standard judge, by tests called before the Judiciary Act. -/
def r311called : Local :=
  { access := .entry, unconstituted := false, called := true, lapsed := false }

/-- Article 117.2 of the Constitution, for the citation that a determined outcome carries. -/
def r311law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-117", version := "1978-12-29"
    language := "es"
    quote := "Los Jueces y Magistrados no podrán ser separados, suspendidos, trasladados ni" }

/-- Three fifths of a body, of all its members or of those present. -/
def r311fifthsOf : VoteBase → VoteThreshold := fun b =>
  { share := { num := 3, den := 5 }, base := b, bound := .atLeast }

/-- Whether, on a day and for a judge, a statement holds of the answer. -/
def r311says : Date → Local → (Appointment → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether any eligible person may apply. -/
def r311applies : Appointment → Bool := fun a =>
  Same.same a.nominate (.determined .application [r311law])

/-- Whether only the council may put a name forward. -/
def r311proposes : Appointment → Bool := fun a =>
  Same.same a.nominate (.determined (.only [.actor .judicialCouncil]) [r311law])

/-- Whether some step is more than a decision of the council or of the King: the tests that choose
the judge, whoever holds them. -/
def r311tested : Appointment → Bool := fun a =>
  a.appoint.value?.map (·.any (fun s => !(Same.same s (.decision .judicialCouncil) ||
    Same.same s (.decision .headOfState)))) == some true

/-- Whether a decision of this actor is one of the steps. -/
def r311names : Actor → Appointment → Bool := fun x a =>
  a.appoint.value?.map (·.any (fun s => Same.same s (.decision x))) == some true

/-- Whether the council decides by three fifths of this base, whatever attendance is written. -/
def r311votes : VoteBase → Appointment → Bool := fun b a =>
  a.appoint.value?.map (·.any (fun s => Same.same s (.vote .judicialCouncil [r311fifthsOf b])))
    == some true

/-- Whether the holder leaves at this age, with no term and no limit. -/
def r311leaves : Age → Appointment → Bool := fun n a =>
  Same.same a.term (.determined { retirement := some n } [r311law])

/-- Whether there is a way to remove a judge, and none by the council's will alone. -/
def r311secure : Appointment → Bool := fun a =>
  a.remove.value?.map (fun w => w.any (fun _ => true) &&
    w.all (fun r => !Same.same r (.atWill [.decision .judicialCouncil]))) == some true

/-- The council's decision alone, with the King's appointment after it left out. -/
def r311alone : Appointment → Bool := fun a =>
  r311names .judicialCouncil a && !r311names .headOfState a

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r311_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r311eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day article 122.1 leaves the statute of judges to an organic law, and the law then
in force is not in the mirror: no text gives who may put a name forward. -/
theorem r311_first_day_has_no_text_on_who_applies :
    r311says r311first (r311by .entry) (fun a => a.nominate.value? == none) = true := by
  and_intros <;> rfl

/-- On the first day no text in the mirror gives the age at which a judge retires. -/
theorem r311_first_day_has_no_text_on_the_age :
    r311says r311first (r311by .entry) (fun a => a.term.value? == none) = true := by
  and_intros <;> rfl

/-- Sixth transitional provision of the Organic Law 1/1980: until the council is constituted the
bodies of the earlier law go on, and the mirror does not hold that law. -/
theorem r311_before_the_first_council_earlier_bodies_appoint :
    r311says r311early r311without (fun a => a.appoint.value? == none) = true := by
  and_intros <;> rfl

/-- Second transitional provision of the Organic Law 1/1980: appointments follow the organic
legislation then in force, which the mirror does not hold. -/
theorem r311_in_1982_the_way_in_is_that_of_the_earlier_law :
    r311says r311council (r311by .entry) (fun a => a.nominate.value? == none) = true := by
  and_intros <;> rfl

/-- In 1982 no text in the mirror gives the age at which a judge retires. -/
theorem r311_in_1982_the_age_is_that_of_the_earlier_law :
    r311says r311council (r311by .entry) (fun a => a.term.value? == none) = true := by
  and_intros <;> rfl

/-- Articles 301.1 and 307.3 of the Judiciary Act, on its first day: an open examination, and the
council appoints by order, without the King. -/
theorem r311_open_tests_and_the_council_from_3_july_1985 :
    r311says r311act (r311by .entry)
      (fun a => r311applies a && r311tested a && r311alone a) = true := by
  and_intros <;> rfl

/-- The same in 2026, by articles 301.3 and 307.7. -/
theorem r311_open_tests_and_the_council_in_2026 :
    r311says r311late (r311by .entry)
      (fun a => r311applies a && r311tested a && r311alone a) = true := by
  and_intros <;> rfl

/-- No text asks another body to approve the appointment of a Juez. -/
theorem r311_no_confirmation_in_2026 :
    r311says r311late (r311by .entry) (fun a => Same.same a.confirm
      (.determined [] [r311law])) = true := by
  and_intros <;> rfl

/-- Thirty-third transitional provision: tests already called are resolved by the body of the
earlier law, which the mirror does not hold. -/
theorem r311_tests_called_before_the_act_are_not_answered :
    r311says r311act r311called (fun a => a.appoint.value? == none) = true := by
  and_intros <;> rfl

/-- Article 117.2 of the Constitution and article 379 of the Judiciary Act: a judge is removed only
for a cause of the law. -/
theorem r311_removal_is_not_at_will_in_1985 :
    r311says r311act (r311by .entry) (r311secure) = true := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r311_removal_is_not_at_will_in_2026 :
    r311says r311late (r311by .entry) (r311secure) = true := by
  and_intros <;> rfl

/-- The day before article 386 changed, the age was not seventy years. -/
theorem r311_not_yet_seventy_on_21_november_1992 :
    r311says r311oldAge (r311by .entry) (r311leaves { years := 70 }) = false := by
  and_intros <;> rfl

/-- Article 386.1 from 22 November 1992: seventy years. -/
theorem r311_70_years_on_22_november_1992 :
    r311says r311seventy (r311by .entry) (r311leaves { years := 70 }) = true := by
  and_intros <;> rfl

/-- On 23 December 2000, seventy years. -/
theorem r311_70_years_on_23_december_2000 :
    r311says r311beforeRise (r311by .entry) (r311leaves { years := 70 }) = true := by
  and_intros <;> rfl

/-- Thirty-sixth transitional provision, from 24 December 2000: seventy-two years. -/
theorem r311_72_years_on_24_december_2000 :
    r311says r311rise (r311by .entry) (r311leaves { years := 72 }) = true := by
  and_intros <;> rfl

/-- The same, on its last day, 31 December 2003. -/
theorem r311_72_years_on_31_december_2003 :
    r311says r311lastTwo (r311by .entry) (r311leaves { years := 72 }) = true := by
  and_intros <;> rfl

/-- The same provision, until 31 December 2004: seventy-one years. -/
theorem r311_71_years_on_1_january_2004 :
    r311says r311one (r311by .entry) (r311leaves { years := 71 }) = true := by
  and_intros <;> rfl

/-- The same, on its last day. -/
theorem r311_71_years_on_31_december_2004 :
    r311says r311lastOne (r311by .entry) (r311leaves { years := 71 }) = true := by
  and_intros <;> rfl

/-- From 1 January 2005, seventy years again, by article 386.1. -/
theorem r311_70_years_on_1_january_2005 :
    r311says r311back (r311by .entry) (r311leaves { years := 70 }) = true := by
  and_intros <;> rfl

/-- Article 386.1 speaks of judges of every category: seventy years in the Tribunal Supremo too. -/
theorem r311_a_magistrate_of_the_supreme_court_leaves_at_the_same_age :
    r311says r311mercantile (r311by .supreme) (r311leaves { years := 70 }) = true := by
  and_intros <;> rfl

/-- Articles 311.1 and 316.2: the first in the list are promoted, on the council's proposal, by
Royal Decree. -/
theorem r311_seniority_is_a_proposal_of_the_council :
    r311says r311late (r311by .seniority)
      (fun a => r311names .headOfState a && !r311applies a) = true := by
  and_intros <;> rfl

/-- Articles 311.1, 312 and 316.2, on the Act's first day: tests among judges, and the King appoints
a Magistrado. -/
theorem r311_tests_end_with_the_king :
    r311says r311act (r311by .tests)
      (fun a => r311applies a && r311tested a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- The same for the tests in commercial law, from 5 November 2009. -/
theorem r311_commercial_tests_end_with_the_king :
    r311says r311mercantile (r311by .commercial)
      (fun a => r311applies a && r311tested a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- The same for the tests on violence against women, from 18 January 2019. -/
theorem r311_violence_tests_end_with_the_king :
    r311says r311present (r311by .violence)
      (fun a => r311applies a && r311tested a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Article 311.2 from 9 December 1994: prosecutors enter by the specialisation tests, and the King
appoints. -/
theorem r311_prosecutor_tests_end_with_the_king :
    r311says r311prosecutors (r311by .prosecutor)
      (fun a => r311applies a && r311tested a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Article 311.2 from 18 January 2019: prosecutors enter by the other tests too. -/
theorem r311_prosecutor_by_the_wider_tests_end_with_the_king :
    r311says r311present (r311by .prosecutorWide)
      (fun a => r311applies a && r311tested a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Articles 311.1, 313 and 316.2: a competition among jurists, and the King appoints. -/
theorem r311_a_jurist_applies_and_the_king_appoints :
    r311says r311late (r311by .jurist)
      (fun a => r311applies a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Until 29 December 2004 article 127 sets no majority for a proposal to the Tribunal Supremo. -/
theorem r311_supreme_court_without_fifths_on_29_december_2004 :
    r311says r311beforeFifths (r311by .supreme)
      (fun a => r311votes .allMembers a || r311votes .membersPresent a) = false := by
  and_intros <;> rfl

/-- Article 127.1 c) from 30 December 2004: three fifths of the twenty-one members, then the King.
-/
theorem r311_supreme_court_by_three_fifths_of_all_from_30_december_2004 :
    r311says r311fifths (r311by .supreme)
      (fun a => r311votes .allMembers a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Article 630.1 from 18 January 2019: three fifths of the members present, then the King. -/
theorem r311_supreme_court_by_three_fifths_of_those_present_from_18_january_2019 :
    r311says r311present (r311by .supreme)
      (fun a => r311votes .membersPresent a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Article 326.2 from 18 January 2019: the posts are filled by an open call. -/
theorem r311_supreme_court_by_an_open_call_in_2026 :
    r311says r311late (r311by .supreme) (r311applies) = true := by
  and_intros <;> rfl

/-- Article 330.4: the regional assembly presents three names, so neither the council alone nor any
applicant puts a name forward; the King appoints. -/
theorem r311_an_assembly_names_three_jurists :
    r311says r311late (r311by .assembly)
      (fun a => !r311applies a && !r311proposes a && r311names .headOfState a) = true := by
  and_intros <;> rfl

/-- Articles 380, 381 and 388: the former judge asks, and the council decides without the King. -/
theorem r311_rehabilitation_is_the_councils :
    r311says r311act (r311by .rehabilitation) (fun a => r311applies a && r311alone a) = true := by
  and_intros <;> rfl

/-- Article 380 from 9 December 1994 reaches those who lost the post by a sentence. -/
theorem r311_rehabilitation_after_a_sentence_from_9_december_1994 :
    r311says r311prosecutors (r311by .sentenced)
      (fun a => r311applies a && r311alone a) = true := by
  and_intros <;> rfl

/-- Before article 570 bis a council in office past its term keeps its powers, by article 570.2. -/
theorem r311_a_council_past_its_term_still_proposes_on_30_march_2021 :
    Same.same (cell.fire r311beforeLimits (r311acting .supreme)).2
      (cell.fire r311beforeLimits (r311by .supreme)).2 = true := by
  and_intros <;> rfl

/-- Article 570 bis.1 from 31 March 2021 lists what such a council may do, and no proposal for the
Tribunal Supremo is in it. -/
theorem r311_a_council_past_its_term_does_not_propose_from_31_march_2021 :
    Same.same (cell.fire r311limits (r311acting .supreme)).2 (cell.fire r311limits
      (r311by .supreme)).2 = false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
