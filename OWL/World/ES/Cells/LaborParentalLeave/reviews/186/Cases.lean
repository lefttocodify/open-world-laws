import OWL.World.ES.Cells.LaborParentalLeave.Encoding

/-!
# Spain's parental leave: the cases of review 186

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is article 48 of the Workers'
Statute of 2015 in its eight wordings, its seventh and thirteenth transitional provisions, and
articles 177 to 185 of the General Social Security Act of 2015, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Article 179.1 of the General Social Security Act: 100 per cent of the regulatory base. -/
def r186full : Pay := .share { num := 100, den := 100 } none

/-- Two weeks, paid at 100 per cent of the regulatory base. -/
def r186w2 : Part := { lasts := { count := 2, unit := .week }, pay := r186full }

/-- Three weeks, paid at 100 per cent of the regulatory base. -/
def r186w3 : Part := { lasts := { count := 3, unit := .week }, pay := r186full }

/-- Four weeks, paid at 100 per cent of the regulatory base. -/
def r186w4 : Part := { lasts := { count := 4, unit := .week }, pay := r186full }

/-- Six weeks, paid at 100 per cent of the regulatory base. -/
def r186w6 : Part := { lasts := { count := 6, unit := .week }, pay := r186full }

/-- Eight weeks, paid at 100 per cent of the regulatory base. -/
def r186w8 : Part := { lasts := { count := 8, unit := .week }, pay := r186full }

/-- Ten weeks, paid at 100 per cent of the regulatory base. -/
def r186w10 : Part := { lasts := { count := 10, unit := .week }, pay := r186full }

/-- Eleven weeks, paid at 100 per cent of the regulatory base. -/
def r186w11 : Part := { lasts := { count := 11, unit := .week }, pay := r186full }

/-- Twelve weeks, paid at 100 per cent of the regulatory base. -/
def r186w12 : Part := { lasts := { count := 12, unit := .week }, pay := r186full }

/-- Thirteen weeks, paid at 100 per cent of the regulatory base. -/
def r186w13 : Part := { lasts := { count := 13, unit := .week }, pay := r186full }

/-- Fourteen weeks, paid at 100 per cent of the regulatory base. -/
def r186w14 : Part := { lasts := { count := 14, unit := .week }, pay := r186full }

/-- Sixteen weeks, paid at 100 per cent of the regulatory base. -/
def r186w16 : Part := { lasts := { count := 16, unit := .week }, pay := r186full }

/-- Seventeen weeks, paid at 100 per cent of the regulatory base. -/
def r186w17 : Part := { lasts := { count := 17, unit := .week }, pay := r186full }

/-- Eighteen weeks, paid at 100 per cent of the regulatory base. -/
def r186w18 : Part := { lasts := { count := 18, unit := .week }, pay := r186full }

/-- Nineteen weeks, paid at 100 per cent of the regulatory base. -/
def r186w19 : Part := { lasts := { count := 19, unit := .week }, pay := r186full }

/-- Twenty weeks, paid at 100 per cent of the regulatory base. -/
def r186w20 : Part := { lasts := { count := 20, unit := .week }, pay := r186full }

/-- What the rule gives the mother alone, on a day, for local facts. -/
def r186m : Date → Local → Outcome (List Part) := fun d l =>
  (cell.fire d l).2.bind (fun a => a.mother)

/-- What the rule gives the other parent alone. -/
def r186o : Date → Local → Outcome (List Part) := fun d l =>
  (cell.fire d l).2.bind (fun a => a.otherParent)

/-- What the rule gives the parents to share. -/
def r186s : Date → Local → Outcome (List Part) := fun d l =>
  (cell.fire d l).2.bind (fun a => a.shared)

/-- Whether an outcome is one of several lists of parts: the same leave, whole or cut where the
text cuts it. -/
def r186is : List (List Part) → Outcome (List Part) → Bool := fun shapes o =>
  o.value?.map (fun l => shapes.any (fun x => Same.same l x)) == some true

/-- Whether an outcome gives no list of parts. -/
def r186open : Outcome (List Part) → Bool := fun o =>
  !(o.value?.map (fun _ => true) == some true)

/-- Whether an outcome gives no leave: no list, or an empty one. -/
def r186nothing : Outcome (List Part) → Bool := fun o =>
  !(o.value?.map (fun l => Same.same l []) == some false)

/-- Nineteen weeks: six, eleven and two, whole or cut where article 48.4 cuts them. -/
def r186nineteen : List (List Part) :=
  [[r186w19], [r186w6, r186w13], [r186w6, r186w11, r186w2], [r186w17, r186w2]]

/-- Twenty weeks: six, eleven and three, whole or cut where article 48.4 cuts them. -/
def r186twenty : List (List Part) :=
  [[r186w20], [r186w6, r186w14], [r186w6, r186w11, r186w3], [r186w17, r186w3]]

/-- Nineteen weeks or seventeen. -/
def r186nineteenish : List (List Part) :=
  [[r186w19], [r186w6, r186w13], [r186w6, r186w11, r186w2], [r186w17, r186w2], [r186w17],
    [r186w6, r186w11]]

/-- Twenty weeks or seventeen. -/
def r186twentyish : List (List Part) :=
  [[r186w20], [r186w6, r186w14], [r186w6, r186w11, r186w3], [r186w17, r186w3], [r186w17],
    [r186w6, r186w11]]

/-- One child, with none of the other local facts. -/
def r186one : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Twins. -/
def r186twins : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Triplets. -/
def r186triplets : Local :=
  { children := 3, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child with a disability. -/
def r186disabled : Local :=
  { children := 1, disability := true, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child who stays in hospital after the birth for more than seven days. -/
def r186ward : Local :=
  { children := 1, disability := false, hospital := true, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and a parent whose pay exceeds the maximum contribution base. -/
def r186above : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := true
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- The day before the Workers' Statute of 2015: 12 November 2015. -/
def r186before : Date := { year := 2015, month := 11, day := 12 }

/-- The first day of the Workers' Statute of 2015: 13 November 2015. -/
def r186start : Date := { year := 2015, month := 11, day := 13 }

/-- The first day of the General Social Security Act of 2015: 2 January 2016. -/
def r186act : Date := { year := 2016, month := 1, day := 2 }

/-- The first day of the second wording of article 48: 5 July 2018. -/
def r186y2018 : Date := { year := 2018, month := 7, day := 5 }

/-- The first day of the third wording of article 48: 1 April 2019. -/
def r186april : Date := { year := 2019, month := 4, day := 1 }

/-- The last day of 2019. -/
def r186late2019 : Date := { year := 2019, month := 12, day := 31 }

/-- The first day of 2020. -/
def r186y2020 : Date := { year := 2020, month := 1, day := 1 }

/-- The last day of 2020. -/
def r186late2020 : Date := { year := 2020, month := 12, day := 31 }

/-- The first day of 2021. -/
def r186y2021 : Date := { year := 2021, month := 1, day := 1 }

/-- The last day before the wording of nineteen weeks: 30 July 2025. -/
def r186eve2025 : Date := { year := 2025, month := 7, day := 30 }

/-- The first day of the wording of nineteen weeks: 31 July 2025. -/
def r186y2025 : Date := { year := 2025, month := 7, day := 31 }

/-- The last day of the wording of nineteen weeks: 25 November 2026. -/
def r186eve2026 : Date := { year := 2026, month := 11, day := 25 }

/-- The first day of the wording of twenty weeks: 26 November 2026. -/
def r186y2026 : Date := { year := 2026, month := 11, day := 26 }

/-- The mirror holds the Workers' Statute of 2015 from 13 November 2015. The day before gives no
leave to name. -/
theorem r186_no_answer_on_the_day_before_the_statute :
    (r186open (r186m r186before r186one) && r186open (r186o r186before r186one) &&
      r186open (r186s r186before r186one)) = true := by
  and_intros <;> rfl

/-- From 13 November 2015 to 1 January 2016 the Statute gives the leave, and the pay rests on a
Social Security Act that the mirror does not hold: the Act of 2015 starts on 2 January 2016. No
part can be written with its pay. -/
theorem r186_no_paid_part_before_the_social_security_act_of_2015 :
    (r186open (r186m r186start r186one) && r186open (r186o r186start r186one) &&
      r186open (r186s r186start r186one)) = true := by
  and_intros <;> rfl

/-- Article 48.4 as first worded: of the sixteen weeks, the six after the birth are the
mother's own. Article 179.1 of the Act: 100 per cent of the regulatory base. -/
theorem r186_six_weeks_are_the_mothers_own_on_2_january_2016 :
    r186is [[r186w6]] (r186m r186act r186one) = true := by
  and_intros <;> rfl

/-- Article 48.4 as first worded: the mother may have the other parent take a part of the rest
of the sixteen weeks, so ten weeks are for either. -/
theorem r186_ten_weeks_are_shared_on_2_january_2016 :
    r186is [[r186w10]] (r186s r186act r186one) = true := by
  and_intros <;> rfl

/-- Article 48.4 as first worded: two weeks more for each child from the second, on the
sixteen weeks. The mother's own six weeks stay. -/
theorem r186_twins_add_two_weeks_to_the_shared_leave_on_2_january_2016 :
    (r186is [[r186w6]] (r186m r186act r186twins) &&
      r186is [[r186w12]] (r186s r186act r186twins)) = true := by
  and_intros <;> rfl

/-- Article 48.6 as first worded: two weeks more for a child with a disability, which the
parents share as they choose. -/
theorem r186_a_disability_adds_two_weeks_to_the_shared_leave_on_2_january_2016 :
    (r186is [[r186w6]] (r186m r186act r186disabled) &&
      r186is [[r186w12]] (r186s r186act r186disabled)) = true := by
  and_intros <;> rfl

/-- The second wording of article 48, of 5 July 2018, changes paragraph 7 alone: the mother's
six weeks and the ten shared weeks stay. -/
theorem r186_the_mothers_and_the_shared_leave_stay_on_5_july_2018 :
    (r186is [[r186w6]] (r186m r186y2018 r186one) &&
      r186is [[r186w10]] (r186s r186y2018 r186one)) = true := by
  and_intros <;> rfl

/-- The thirteenth transitional provision, 1 b): until the end of 2019 the mother may give the
other parent up to four of her sixteen weeks, so twelve are her own. -/
theorem r186_twelve_weeks_are_the_mothers_own_on_1_april_2019 :
    r186is [[r186w12], [r186w6, r186w6]] (r186m r186april r186one) = true := by
  and_intros <;> rfl

/-- The thirteenth transitional provision, 1 b): four weeks that the mother may give. -/
theorem r186_four_weeks_are_shared_on_1_april_2019 :
    r186is [[r186w4]] (r186s r186april r186one) = true := by
  and_intros <;> rfl

/-- The thirteenth transitional provision, 1 b): eight weeks for the other parent, the first
two right after the birth. -/
theorem r186_eight_weeks_are_the_other_parents_on_1_april_2019 :
    r186is [[r186w8], [r186w2, r186w6]] (r186o r186april r186one) = true := by
  and_intros <;> rfl

/-- The same three on the last day of 2019. -/
theorem r186_twelve_four_and_eight_weeks_on_31_december_2019 :
    (r186is [[r186w12], [r186w6, r186w6]] (r186m r186late2019 r186one) &&
      r186is [[r186w4]] (r186s r186late2019 r186one) &&
      r186is [[r186w8], [r186w2, r186w6]] (r186o r186late2019 r186one)) = true := by
  and_intros <;> rfl

/-- The thirteenth transitional provision, 1 d): from 1 January 2020 the other parent has
twelve weeks, the first four right after the birth, and the mother may give up to two of her
sixteen. -/
theorem r186_fourteen_two_and_twelve_weeks_on_1_january_2020 :
    (r186is [[r186w14], [r186w6, r186w8]] (r186m r186y2020 r186one) &&
      r186is [[r186w2]] (r186s r186y2020 r186one) &&
      r186is [[r186w12], [r186w4, r186w8]] (r186o r186y2020 r186one)) = true := by
  and_intros <;> rfl

/-- The same three on the last day of 2020. -/
theorem r186_fourteen_two_and_twelve_weeks_on_31_december_2020 :
    (r186is [[r186w14], [r186w6, r186w8]] (r186m r186late2020 r186one) &&
      r186is [[r186w2]] (r186s r186late2020 r186one) &&
      r186is [[r186w12], [r186w4, r186w8]] (r186o r186late2020 r186one)) = true := by
  and_intros <;> rfl

/-- The thirteenth transitional provision, 1 f), and article 48.4: from 1 January 2021 sixteen
weeks for the mother. -/
theorem r186_sixteen_weeks_are_the_mothers_own_on_1_january_2021 :
    r186is [[r186w16], [r186w6, r186w10]] (r186m r186y2021 r186one) = true := by
  and_intros <;> rfl

/-- And sixteen weeks for the other parent. -/
theorem r186_sixteen_weeks_are_the_other_parents_on_1_january_2021 :
    r186is [[r186w16], [r186w6, r186w10]] (r186o r186y2021 r186one) = true := by
  and_intros <;> rfl

/-- Article 48.4: the right is each worker's own and cannot be passed to the other parent, so
no leave is shared. -/
theorem r186_no_leave_is_shared_on_1_january_2021 :
    r186nothing (r186s r186y2021 r186one) = true := by
  and_intros <;> rfl

/-- With none of the local facts, the rule gives the standard answer. -/
theorem r186_plain_local_facts_give_the_standard_answer_on_1_january_2021 :
    Same.same (cell.fire r186y2021 r186one).2 (cell.standard r186y2021).2 = true := by
  and_intros <;> rfl

/-- Article 48.6 from 1 April 2019: one week more for each parent for each child after the
first. -/
theorem r186_twins_add_a_week_to_each_parent_on_1_january_2021 :
    (r186is [[r186w17], [r186w6, r186w11]] (r186m r186y2021 r186twins) &&
      r186is [[r186w17], [r186w6, r186w11]] (r186o r186y2021 r186twins)) = true := by
  and_intros <;> rfl

/-- Two weeks more for each parent at a birth of three. -/
theorem r186_triplets_add_two_weeks_to_each_parent_on_1_january_2021 :
    (r186is [[r186w18], [r186w6, r186w12]] (r186m r186y2021 r186triplets) &&
      r186is [[r186w18], [r186w6, r186w12]] (r186o r186y2021 r186triplets)) = true := by
  and_intros <;> rfl

/-- Article 48.6 from 1 April 2019: two weeks more for a child with a disability, one for each
parent. -/
theorem r186_a_disability_adds_a_week_to_each_parent_on_1_january_2021 :
    (r186is [[r186w17], [r186w6, r186w11]] (r186m r186y2021 r186disabled) &&
      r186is [[r186w17], [r186w6, r186w11]] (r186o r186y2021 r186disabled)) = true := by
  and_intros <;> rfl

/-- Article 48.4: the leave grows by as many days as the newborn stays in hospital, up to
thirteen weeks. The facts do not say how many days, so neither parent's leave has a length. -/
theorem r186_a_hospital_stay_leaves_the_length_open_on_1_january_2021 :
    (r186open (r186m r186y2021 r186ward) && r186open (r186o r186y2021 r186ward)) = true := by
  and_intros <;> rfl

/-- Article 19.2 of the Act leaves the maximum contribution base to each year's budget law,
which the mirror does not hold: for pay above it, no part can be written with its pay. -/
theorem r186_pay_above_the_ceiling_leaves_the_pay_open_on_1_january_2021 :
    (r186open (r186m r186y2021 r186above) && r186open (r186o r186y2021 r186above)) = true := by
  and_intros <;> rfl

/-- The last day before the wording of nineteen weeks: sixteen weeks each. -/
theorem r186_sixteen_weeks_each_on_30_july_2025 :
    (r186is [[r186w16], [r186w6, r186w10]] (r186m r186eve2025 r186one) &&
      r186is [[r186w16], [r186w6, r186w10]] (r186o r186eve2025 r186one)) = true := by
  and_intros <;> rfl

/-- Article 48.4 from 31 July 2025: nineteen weeks for each parent, of which two may be taken
until the child is eight. Whether those two are within the topic's question is the topic's to
say, so the case takes nineteen weeks or seventeen. -/
theorem r186_nineteen_weeks_each_or_seventeen_on_31_july_2025 :
    (r186is r186nineteenish (r186m r186y2025 r186one) &&
      r186is r186nineteenish (r186o r186y2025 r186one)) = true := by
  and_intros <;> rfl

/-- No longer sixteen weeks on 31 July 2025. -/
theorem r186_no_longer_sixteen_weeks_on_31_july_2025 :
    (r186is [[r186w16], [r186w6, r186w10]] (r186m r186y2025 r186one) ||
      r186is [[r186w16], [r186w6, r186w10]] (r186o r186y2025 r186one)) = false := by
  and_intros <;> rfl

/-- No leave is shared from 31 July 2025 either. -/
theorem r186_no_leave_is_shared_on_31_july_2025 :
    r186nothing (r186s r186y2025 r186one) = true := by
  and_intros <;> rfl

/-- The last day of the wording of nineteen weeks: not yet twenty. -/
theorem r186_not_yet_twenty_weeks_on_25_november_2026 :
    (r186is r186nineteenish (r186m r186eve2026 r186one) &&
      r186is r186nineteenish (r186o r186eve2026 r186one)) = true := by
  and_intros <;> rfl

/-- Article 48.4 from 26 November 2026: twenty weeks for each parent, of which three may be
taken until the child is eight. As above, the case takes twenty weeks or seventeen. -/
theorem r186_twenty_weeks_each_or_seventeen_on_26_november_2026 :
    (r186is r186twentyish (r186m r186y2026 r186one) &&
      r186is r186twentyish (r186o r186y2026 r186one)) = true := by
  and_intros <;> rfl

/-- No longer nineteen weeks on 26 November 2026. -/
theorem r186_no_longer_nineteen_weeks_on_26_november_2026 :
    (r186is r186nineteen (r186m r186y2026 r186one) ||
      r186is r186nineteen (r186o r186y2026 r186one)) = false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborParentalLeave
