import OWL.World.CU.Cells.CivicConscription.Encoding

/-!
# Cuba's conscription: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- The first day of the Ley No. 75, and of the cell. -/
def firstDay : Date := { year := 1995, month := 2, day := 24 }

/-- The last day before the Decreto-Ley No. 224. -/
def lastDayOfGap : Date := { year := 2001, month := 10, day := 24 }

/-- The first day of the Decreto-Ley No. 224. -/
def decreeDay : Date := { year := 2001, month := 10, day := 25 }

/-- The last day before the Constitution of 2019. -/
def lastDayBefore : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def constitutionDay : Date := { year := 2019, month := 4, day := 10 }

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Those excused until 24 October 2001: the unfit alone. -/
def unfit1995 : Outcome (List Group) :=
  .determined [.other "incapacitados físicos o mentales"] [l65]

/-- Those excused from 25 October 2001: the unfit alone. -/
def unfit2001 : Outcome (List Group) :=
  .determined [.other "incapacitados físicos o mentales"] [l65, d19]

/-- In December 2026 a man must serve two years, is called up from eighteen, and only the unfit
are excused. -/
theorem men_serve_two_years_from_eighteen :
    (cell.standard december2026).1 = "two-years-for-men" ∧
    ((cell.standard december2026).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.determined { years := 18 } [d3])
          unfit2001)
        [c90, c220, l67, d2, d3, l65, d19]) := by
  and_intros <;> rfl

/-- In December 2026 a woman serves only by choice. -/
theorem women_serve_by_choice :
    ((cell.standard december2026).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In December 2026 nothing in the standard answer is left open or to a person. -/
theorem nothing_left_open_in_2026 :
    blockersOf (cell.standard december2026).2 = [] ∧
    humanPoints (cell.standard december2026).2 = [] := by
  and_intros <;> rfl

/-- On the first day of the Ley No. 75 a man owes two years, and the age of call-up waits for
rules that the mirror does not hold. A woman serves by choice. -/
theorem first_day_of_the_law_of_1995 :
    (cell.standard firstDay).1 = "two-years-for-men" ∧
    ((cell.standard firstDay).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.undetermined [oldRules])
          unfit1995)
        [l67, l65]) ∧
    ((cell.standard firstDay).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 75 is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1995, month := 2, day := 23 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1995, month := 2, day := 23 }).2 = true := by
  and_intros <;> rfl

/-- On the last day before the Decreto-Ley No. 224 the age is still a gap. -/
theorem last_day_with_no_age :
    ((cell.standard lastDayOfGap).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.undetermined [oldRules])
          unfit1995)
        [l67, l65]) ∧
    blockersOf (cell.standard lastDayOfGap).2 = [oldRules] := by
  and_intros <;> rfl

/-- On the first day of the Decreto-Ley No. 224 a man is called up from eighteen, and a woman
serves by choice. -/
theorem first_day_of_the_age_of_eighteen :
    (cell.standard decreeDay).1 = "two-years-for-men" ∧
    ((cell.standard decreeDay).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.determined { years := 18 } [d3])
          unfit2001)
        [l67, d2, d3, l65, d19]) ∧
    ((cell.standard decreeDay).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- On the last day before the Constitution of 2019 the duty rests on the two laws alone. -/
theorem last_day_before_the_constitution :
    ((cell.standard lastDayBefore).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.determined { years := 18 } [d3])
          unfit2001)
        [l67, d2, d3, l65, d19]) := by
  and_intros <;> rfl

/-- On its first day the duty rests on the Constitution too, and the answer is the same. -/
theorem first_day_of_the_constitution :
    (cell.standard constitutionDay).1 = "two-years-for-men" ∧
    ((cell.standard constitutionDay).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.determined { years := 18 } [d3])
          unfit2001)
        [c90, c220, l67, d2, d3, l65, d19]) ∧
    ((cell.standard constitutionDay).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 1995 a man designated for the Ejército Juvenil del Trabajo serves two years and two months.
-/
theorem youth_labour_army_serves_two_months_more_in_1995 :
    (cell.fire firstDay { route := .youthArmy, deferred := false }).1 =
      "youth-labour-army" ∧
    ((cell.fire firstDay { route := .youthArmy, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
          (.undetermined [oldRules])
          unfit1995)
        [l67, l67army, l65]) ∧
    ((cell.fire firstDay { route := .youthArmy, deferred := false }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71]) := by
  and_intros <;> rfl

/-- In 2001 a man designated for the Ejército Juvenil del Trabajo serves two years and two months.
-/
theorem youth_labour_army_serves_two_months_more_in_2001 :
    (cell.fire decreeDay { route := .youthArmy, deferred := false }).1 =
      "youth-labour-army" ∧
    ((cell.fire decreeDay { route := .youthArmy, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
          (.determined { years := 18 } [d3])
          unfit2001)
        [l67, d2, l67army, d3, l65, d19]) ∧
    ((cell.fire decreeDay { route := .youthArmy, deferred := false }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2026 a man designated for the Ejército Juvenil del Trabajo serves two years and two months.
-/
theorem youth_labour_army_serves_two_months_more_in_2026 :
    (cell.fire december2026 { route := .youthArmy, deferred := false }).1 =
      "youth-labour-army" ∧
    ((cell.fire december2026 { route := .youthArmy, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
          (.determined { years := 18 } [d3])
          unfit2001)
        [c90, c220, l67, d2, l67army, d3, l65, d19]) ∧
    ((cell.fire december2026 { route := .youthArmy, deferred := false }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2001 a man whose recruitment was deferred owes the same two years, from an age the question
does not give. -/
theorem deferred_man_is_called_when_the_cause_ends_in_2001 :
    (cell.fire decreeDay { route := .ordinary, deferred := true }).1 = "deferred" ∧
    ((cell.fire decreeDay { route := .ordinary, deferred := true }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.undetermined [causeEnds])
          unfit2001)
        [l67, d2, d3, d21, l65, d19]) ∧
    ((cell.fire decreeDay { route := .ordinary, deferred := true }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2001 a man deferred and then designated for the Ejército Juvenil del Trabajo is in one
branch, with the longer service and the open age. -/
theorem deferred_then_youth_labour_army_in_2001 :
    (cell.fire decreeDay { route := .youthArmy, deferred := true }).1 =
      "deferred-youth-labour-army" ∧
    ((cell.fire decreeDay { route := .youthArmy, deferred := true }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
          (.undetermined [causeEnds])
          unfit2001)
        [l67, d2, l67army, d3, d21, l65, d19]) ∧
    ((cell.fire decreeDay { route := .youthArmy, deferred := true }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2001 a person who leaves a military career still owes service: how much is left turns on
the time served, and whether a woman owes it is for a person. -/
theorem leaving_a_military_career_in_2001 :
    (cell.fire decreeDay { route := .leftCareer, deferred := false }).1 =
      "left-military-career" ∧
    ((cell.fire decreeDay { route := .leftCareer, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [timeServed])
          (.undetermined [ageOnLeaving])
          unfit2001)
        [l67, d2, d45, d46, l65, d19]) ∧
    ((cell.fire decreeDay { route := .leftCareer, deferred := false }).2.map (·.women)).value? =
      some (.undetermined [womenLeaving]) := by
  and_intros <;> rfl

/-- In 2026 a man whose recruitment was deferred owes the same two years, from an age the question
does not give. -/
theorem deferred_man_is_called_when_the_cause_ends_in_2026 :
    (cell.fire december2026 { route := .ordinary, deferred := true }).1 = "deferred" ∧
    ((cell.fire december2026 { route := .ordinary, deferred := true }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 2, unit := .year } [l67])
          (.undetermined [causeEnds])
          unfit2001)
        [c90, c220, l67, d2, d3, d21, l65, d19]) ∧
    ((cell.fire december2026 { route := .ordinary, deferred := true }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2026 a man deferred and then designated for the Ejército Juvenil del Trabajo is in one
branch, with the longer service and the open age. -/
theorem deferred_then_youth_labour_army_in_2026 :
    (cell.fire december2026 { route := .youthArmy, deferred := true }).1 =
      "deferred-youth-labour-army" ∧
    ((cell.fire december2026 { route := .youthArmy, deferred := true }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
          (.undetermined [causeEnds])
          unfit2001)
        [c90, c220, l67, d2, l67army, d3, d21, l65, d19]) ∧
    ((cell.fire december2026 { route := .youthArmy, deferred := true }).2.map (·.women)).value? =
      some (.determined .voluntary [l67, l71, d2, d44, d44women]) := by
  and_intros <;> rfl

/-- In 2026 a person who leaves a military career still owes service: how much is left turns on
the time served, and whether a woman owes it is for a person. -/
theorem leaving_a_military_career_in_2026 :
    (cell.fire december2026 { route := .leftCareer, deferred := false }).1 =
      "left-military-career" ∧
    ((cell.fire december2026 { route := .leftCareer, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [timeServed])
          (.undetermined [ageOnLeaving])
          unfit2001)
        [c90, c220, l67, d2, d45, d46, l65, d19]) ∧
    ((cell.fire december2026 { route := .leftCareer, deferred := false }).2.map (·.women)).value? =
      some (.undetermined [womenLeaving]) := by
  and_intros <;> rfl

/-- In 2026 a person who leaves a military career after a deferment still owes service: how much
is left turns on the time served, and whether a woman owes it is for a person. -/
theorem leaving_a_military_career_after_a_deferment_in_2026 :
    (cell.fire december2026 { route := .leftCareer, deferred := true }).1 =
      "left-military-career" ∧
    ((cell.fire december2026 { route := .leftCareer, deferred := true }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [timeServed])
          (.undetermined [ageOnLeaving])
          unfit2001)
        [c90, c220, l67, d2, d45, d46, l65, d19]) ∧
    ((cell.fire december2026 { route := .leftCareer, deferred := true }).2.map (·.women)).value? =
      some (.undetermined [womenLeaving]) := by
  and_intros <;> rfl

/-- In 1995 the call-up of an exceptional situation lasts as long as is needed, and whether it
reaches women is for a person. -/
theorem exceptional_call_up_lasts_while_needed_in_1995 :
    (cell.fire firstDay { route := .exceptional, deferred := false }).1 =
      "exceptional-call-up" ∧
    ((cell.fire firstDay { route := .exceptional, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [whileNeeded])
          (.undetermined [whileNeeded])
          unfit1995)
        [l7, l11, l65]) ∧
    ((cell.fire firstDay { route := .exceptional, deferred := false }).2.map (·.women)).value? =
      some (.undetermined [womenInWar]) := by
  and_intros <;> rfl

/-- In 2001 the call-up of an exceptional situation lasts as long as is needed, and whether it
reaches women is for a person. -/
theorem exceptional_call_up_lasts_while_needed_in_2001 :
    (cell.fire decreeDay { route := .exceptional, deferred := false }).1 =
      "exceptional-call-up" ∧
    ((cell.fire decreeDay { route := .exceptional, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [whileNeeded])
          (.undetermined [whileNeeded])
          unfit2001)
        [l7, l11, l65, d19]) ∧
    ((cell.fire decreeDay { route := .exceptional, deferred := false }).2.map (·.women)).value? =
      some (.undetermined [womenInWar]) := by
  and_intros <;> rfl

/-- In 2026 the call-up of an exceptional situation lasts as long as is needed, and whether it
reaches women is for a person. -/
theorem exceptional_call_up_lasts_while_needed_in_2026 :
    (cell.fire december2026 { route := .exceptional, deferred := false }).1 =
      "exceptional-call-up" ∧
    ((cell.fire december2026 { route := .exceptional, deferred := false }).2.map (·.men)).value? =
      some (.determined
        (.compulsory (.undetermined [whileNeeded])
          (.undetermined [whileNeeded])
          unfit2001)
        [c90, c220, l7, l11, l65, d19]) ∧
    ((cell.fire december2026 { route := .exceptional, deferred := false }).2.map (·.women)).value? =
      some (.undetermined [womenInWar]) := by
  and_intros <;> rfl

/-- Before the Decreto-Ley No. 224 no text held gives a deferment or a military career left an
answer of its own. -/
theorem no_deferment_or_career_branch_before_the_decree :
    (cell.fire lastDayOfGap { route := .ordinary, deferred := true }).1 =
      "two-years-for-men" ∧
    (cell.fire lastDayOfGap { route := .leftCareer, deferred := false }).1 =
      "two-years-for-men" ∧
    (cell.fire lastDayOfGap { route := .youthArmy, deferred := true }).1 =
      "youth-labour-army" := by
  and_intros <;> rfl

/-- A man deferred and then called up in an exceptional situation is under that call-up. -/
theorem exceptional_call_up_after_a_deferment :
    (cell.fire december2026 { route := .exceptional, deferred := true }).1 =
      "exceptional-call-up" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicConscription
