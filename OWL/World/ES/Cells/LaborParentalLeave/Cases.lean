import OWL.World.ES.Cells.LaborParentalLeave.Encoding

/-!
# Spain's parental leave: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Two weeks at full pay. -/
def weeks2 : Part :=
  { lasts := { count := 2, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Four weeks at full pay. -/
def weeks4 : Part :=
  { lasts := { count := 4, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Five weeks at full pay. -/
def weeks5 : Part :=
  { lasts := { count := 5, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Six weeks at full pay. -/
def weeks6 : Part :=
  { lasts := { count := 6, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Eight weeks at full pay. -/
def weeks8 : Part :=
  { lasts := { count := 8, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Ten weeks at full pay. -/
def weeks10 : Part :=
  { lasts := { count := 10, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twelve weeks at full pay. -/
def weeks12 : Part :=
  { lasts := { count := 12, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirteen weeks at full pay. -/
def weeks13 : Part :=
  { lasts := { count := 13, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Fourteen weeks at full pay. -/
def weeks14 : Part :=
  { lasts := { count := 14, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Fifteen weeks at full pay. -/
def weeks15 : Part :=
  { lasts := { count := 15, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Sixteen weeks at full pay. -/
def weeks16 : Part :=
  { lasts := { count := 16, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Seventeen weeks at full pay. -/
def weeks17 : Part :=
  { lasts := { count := 17, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Eighteen weeks at full pay. -/
def weeks18 : Part :=
  { lasts := { count := 18, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Nineteen weeks at full pay. -/
def weeks19 : Part :=
  { lasts := { count := 19, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty weeks at full pay. -/
def weeks20 : Part :=
  { lasts := { count := 20, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty-one weeks at full pay. -/
def weeks21 : Part :=
  { lasts := { count := 21, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty-two weeks at full pay. -/
def weeks22 : Part :=
  { lasts := { count := 22, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Two days, as the text counts them, at full pay. -/
def days2 : Part :=
  { lasts := { count := 2, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Four days, as the text counts them, at full pay. -/
def days4 : Part :=
  { lasts := { count := 4, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Thirteen days, as the text counts them, at full pay. -/
def days13 : Part :=
  { lasts := { count := 13, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Fifteen days, as the text counts them, at full pay. -/
def days15 : Part :=
  { lasts := { count := 15, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Twenty days, as the text counts them, at full pay. -/
def days20 : Part :=
  { lasts := { count := 20, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Thirty-two weeks at full pay. -/
def weeks32 : Part :=
  { lasts := { count := 32, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-four weeks at full pay. -/
def weeks34 : Part :=
  { lasts := { count := 34, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-six weeks at full pay. -/
def weeks36 : Part :=
  { lasts := { count := 36, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-eight weeks at full pay. -/
def weeks38 : Part :=
  { lasts := { count := 38, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twins. -/
def twinBirth : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Triplets. -/
def tripletBirth : Local :=
  { children := 3, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Four children at one birth. -/
def fourChildren : Local :=
  { children := 4, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, with a disability. -/
def withDisability : Local :=
  { children := 1, disability := true, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, in hospital for more than seven days after the birth. -/
def inHospital : Local :=
  { children := 1, disability := false, hospital := true, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and a parent whose pay exceeds the maximum contribution base. -/
def aboveMaximum : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := true
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Twins, one with a disability. -/
def twinsWithDisability : Local :=
  { children := 2, disability := true, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Twins, in hospital for more than seven days. -/
def twinsInHospital : Local :=
  { children := 2, disability := false, hospital := true, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }


/-- One child, and a mother employed under a special relationship of employment. -/
def motherSpecial : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .special, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and a mother on the public staff. -/
def motherStaff : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .statutory, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and a mother who is a judge. -/
def motherJudge : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .judge, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and another parent employed under a special relationship of employment. -/
def otherSpecial : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .special, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and another parent on the public staff. -/
def otherStaff : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .statutory, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and another parent who is a judge. -/
def otherJudge : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .judge, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, and the mother dies. -/
def motherDead : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .motherDies
    largeFamily := false, disabledMember := false }

/-- One child, and the other parent dies. -/
def otherDead : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .otherDies
    largeFamily := false, disabledMember := false }

/-- One child, and the mother is the only parent. -/
def alone : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .single
    largeFamily := false, disabledMember := false }

/-- One child, in a family that is or becomes large. -/
def largeHousehold : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := true, disabledMember := false }

/-- One child, in a family with a member with a disability. -/
def memberDisabled : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := true }

/-- One child, in a large family with a member with a disability. -/
def largeAndMember : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := true, disabledMember := true }

/-- Twins, and the mother dies. -/
def twinsMotherDead : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .motherDies
    largeFamily := false, disabledMember := false }

/-- Four children, and the mother dies. -/
def moreMotherDead : Local :=
  { children := 4, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .motherDies
    largeFamily := false, disabledMember := false }

/-- Twins in a large family. -/
def twinsLarge : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .couple
    largeFamily := true, disabledMember := false }

/-- One child in a large family, and another parent who is a judge. -/
def otherJudgeLarge : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .judge, parents := .couple
    largeFamily := true, disabledMember := false }

/-- One child, a mother under a special relationship and another parent who is a judge. -/
def specialAndJudge : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := false
    motherWork := .special, otherWork := .judge, parents := .couple
    largeFamily := false, disabledMember := false }

/-- One child, a mother under a special relationship, and pay above the maximum base. -/
def specialAbove : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := true
    motherWork := .special, otherWork := .ordinary, parents := .couple
    largeFamily := false, disabledMember := false }

/-- Twins, and the mother is the only parent. -/
def twinsAlone : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .single
    largeFamily := false, disabledMember := false }

/-- Triplets, and the mother is the only parent. -/
def tripletsAlone : Local :=
  { children := 3, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .single
    largeFamily := false, disabledMember := false }

/-- One child with a disability, and the mother is the only parent. -/
def disabilityAlone : Local :=
  { children := 1, disability := true, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .single
    largeFamily := false, disabledMember := false }

/-- Four children, and the other parent dies. -/
def moreOtherDead : Local :=
  { children := 4, disability := false, hospital := false, aboveCeiling := false
    motherWork := .ordinary, otherWork := .ordinary, parents := .otherDies
    largeFamily := false, disabledMember := false }


/-- A day in December 2015. -/
def day2015 : Date := { year := 2015, month := 12, day := 1 }

/-- A day in 2016. -/
def day2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A day in 2017. -/
def day2017 : Date := { year := 2017, month := 3, day := 1 }

/-- A day in the autumn of 2018. -/
def day2018 : Date := { year := 2018, month := 10, day := 1 }

/-- A day in January 2019. -/
def january2019 : Date := { year := 2019, month := 1, day := 15 }

/-- A day in March 2019, after the 8th. -/
def march2019 : Date := { year := 2019, month := 3, day := 15 }

/-- A day in June 2019. -/
def june2019 : Date := { year := 2019, month := 6, day := 1 }

/-- A day in 2020. -/
def day2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day in 2022. -/
def day2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day in 2024. -/
def day2024 : Date := { year := 2024, month := 6, day := 1 }

/-- A day in January 2026. -/
def day2026 : Date := { year := 2026, month := 1, day := 15 }

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 11 }

/-- The day before the Statute's first day in the mirror is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2015, month := 11, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the Statute's first day, every field waits for the Act of 1994. The Ley 9/2009 is not in
force, so the other parent's leave is the thirteen days, whose pay waits for that Act too. On 1
January 2016 the mirror holds the wording of the second final provision that puts the law's first
day on 1 January 2017, so the same holds. -/
theorem first_day_waits_for_the_act_of_1994 :
    (cell.standard { year := 2015, month := 11, day := 13 }).1 = "before-the-act" ∧
    ((cell.standard { year := 2015, month := 11, day := 13 }).2.bind (·.mother)).stops =
      [act1994] ∧
    ((cell.standard { year := 2015, month := 11, day := 13 }).2.bind (·.otherParent)).stops =
      [act1994] ∧
    ((cell.standard { year := 2015, month := 11, day := 13 }).2.bind (·.shared)).stops =
      [act1994] ∧
    ((cell.standard { year := 2016, month := 1, day := 1 }).2.bind (·.otherParent)).stops =
      [act1994] ∧
    before2016.general.basis = [birth2015, paternity2015, thirteenDays, entry2016, entry2017] := by
  and_intros <;> rfl

/-- From 2 January 2016 to 31 December 2016: the mother's six weeks, ten to share, and the
thirteen days of the seventh transitional provision for the other parent, since the second final
provision of the Ley 9/2009 brings that law into force only on 1 January 2017. The day before is
still the first version. -/
theorem from_2016_thirteen_days :
    (cell.standard { year := 2016, month := 1, day := 1 }).1 = "before-the-act" ∧
    (cell.standard { year := 2016, month := 1, day := 2 }).1 = "thirteen-days" ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.mother)).value? =
      some [weeks6] ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.shared)).value? =
      some [weeks10] ∧
    (cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.otherParent) =
      .determined [days13] [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016] ∧
    (cell.standard { year := 2016, month := 12, day := 31 }).1 = "thirteen-days" ∧
    ((cell.standard { year := 2016, month := 12, day := 31 }).2.bind (·.otherParent)).value? =
      some [days13] := by
  and_intros <;> rfl

/-- From 2 January 2016 to 31 December 2016: twins and triplets add two weeks a child to the
leave to share, and so does a disability; more children and a stay in hospital wait for a number
the cell is not given; pay above the maximum contribution base waits for that maximum. Twins and
triplets add two days a child to the other parent's thirteen days, in a family that is not large;
more children wait for their number; for a child with a disability, the other parent's leave
waits for a person's reading of the twenty days; a newborn in hospital leaves the thirteen days as
they are. -/
theorem exceptions_in_2016 :
    (cell.fire day2016 twinBirth).1 = "twins" ∧
    ((cell.fire day2016 twinBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 twinBirth).2.bind (·.otherParent)).value? = some [days13, days2] ∧
    ((cell.fire day2016 twinBirth).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2016 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.otherParent)).value? = some [days13, days4] ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.shared)).value? = some [weeks14] ∧
    (cell.fire day2016 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2016 fourChildren).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 fourChildren).2.bind (·.otherParent)).stops = [daysMore] ∧
    ((cell.fire day2016 fourChildren).2.bind (·.shared)).stops = [weeksMore] ∧
    (cell.fire day2016 withDisability).1 = "disability" ∧
    ((cell.fire day2016 withDisability).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 withDisability).2.bind (·.otherParent)).stops = [disabled2016] ∧
    humanPoints (cell.fire day2016 withDisability).2 = [disabled2016] ∧
    ((cell.fire day2016 withDisability).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2016 inHospital).1 = "hospital" ∧
    ((cell.fire day2016 inHospital).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 inHospital).2.bind (·.otherParent)).value? = some [days13] ∧
    ((cell.fire day2016 inHospital).2.bind (·.shared)).stops = [stay] ∧
    (cell.fire day2016 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2016 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2016 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire day2016 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 1 January 2017, the day the second final provision of the Ley 9/2009 names, to 4 July
2018: four weeks for the other parent, as article 48.7 says. The version cites that provision. -/
theorem from_2017_four_weeks :
    (cell.standard { year := 2016, month := 12, day := 31 }).1 = "thirteen-days" ∧
    (cell.standard { year := 2017, month := 1, day := 1 }).1 = "four-weeks" ∧
    (cell.standard { year := 2017, month := 1, day := 1 }).2.bind (·.otherParent) =
      .determined [weeks4] [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016] ∧
    ((cell.standard { year := 2017, month := 1, day := 1 }).2.bind (·.mother)).value? =
      some [weeks6] ∧
    ((cell.standard { year := 2017, month := 1, day := 1 }).2.bind (·.shared)).value? =
      some [weeks10] ∧
    (cell.standard { year := 2018, month := 7, day := 4 }).1 = "four-weeks" ∧
    ((cell.standard { year := 2018, month := 7, day := 4 }).2.bind (·.otherParent)).value? =
      some [weeks4] := by
  and_intros <;> rfl

/-- From 1 January 2017 to 4 July 2018: twins and triplets also add two days a child to the
paternity leave; a disability and a stay in hospital leave the four weeks as they are. -/
theorem exceptions_from_2017 :
    (cell.fire day2017 twinBirth).1 = "twins" ∧
    ((cell.fire day2017 twinBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2017 twinBirth).2.bind (·.otherParent)).value? = some [weeks4, days2] ∧
    ((cell.fire day2017 twinBirth).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2017 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2017 tripletBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2017 tripletBirth).2.bind (·.otherParent)).value? = some [weeks4, days4] ∧
    ((cell.fire day2017 tripletBirth).2.bind (·.shared)).value? = some [weeks14] ∧
    (cell.fire day2017 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2017 fourChildren).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2017 fourChildren).2.bind (·.otherParent)).stops = [daysMore] ∧
    ((cell.fire day2017 fourChildren).2.bind (·.shared)).stops = [weeksMore] ∧
    (cell.fire day2017 withDisability).1 = "disability" ∧
    ((cell.fire day2017 withDisability).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2017 withDisability).2.bind (·.otherParent)).value? = some [weeks4] ∧
    ((cell.fire day2017 withDisability).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2017 inHospital).1 = "hospital" ∧
    ((cell.fire day2017 inHospital).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2017 inHospital).2.bind (·.otherParent)).value? = some [weeks4] ∧
    ((cell.fire day2017 inHospital).2.bind (·.shared)).stops = [stay] ∧
    (cell.fire day2017 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2017 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2017 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire day2017 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 5 July 2018 the other parent has five weeks of paternity leave. -/
theorem from_july_2018_five_weeks :
    (cell.standard { year := 2018, month := 7, day := 4 }).1 = "four-weeks" ∧
    (cell.standard { year := 2018, month := 7, day := 5 }).1 = "five-weeks" ∧
    ((cell.standard { year := 2018, month := 7, day := 5 }).2.bind (·.otherParent)).value? =
      some [weeks5] ∧
    ((cell.standard { year := 2018, month := 7, day := 5 }).2.bind (·.mother)).value? =
      some [weeks6] ∧
    ((cell.standard { year := 2018, month := 7, day := 5 }).2.bind (·.shared)).value? =
      some [weeks10] := by
  and_intros <;> rfl

/-- From 5 July 2018: twins and triplets also add two days a child to the paternity leave. -/
theorem exceptions_from_july_2018 :
    (cell.fire day2018 twinBirth).1 = "twins" ∧
    ((cell.fire day2018 twinBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2018 twinBirth).2.bind (·.otherParent)).value? = some [weeks5, days2] ∧
    ((cell.fire day2018 twinBirth).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2018 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2018 tripletBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2018 tripletBirth).2.bind (·.otherParent)).value? = some [weeks5, days4] ∧
    ((cell.fire day2018 tripletBirth).2.bind (·.shared)).value? = some [weeks14] ∧
    (cell.fire day2018 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2018 fourChildren).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2018 fourChildren).2.bind (·.otherParent)).stops = [daysMore] ∧
    ((cell.fire day2018 fourChildren).2.bind (·.shared)).stops = [weeksMore] ∧
    (cell.fire day2018 withDisability).1 = "disability" ∧
    ((cell.fire day2018 withDisability).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2018 withDisability).2.bind (·.otherParent)).value? = some [weeks5] ∧
    ((cell.fire day2018 withDisability).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2018 inHospital).1 = "hospital" ∧
    ((cell.fire day2018 inHospital).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2018 inHospital).2.bind (·.otherParent)).value? = some [weeks5] ∧
    ((cell.fire day2018 inHospital).2.bind (·.shared)).stops = [stay] ∧
    (cell.fire day2018 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2018 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2018 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire day2018 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 8 March 2019 the General Social Security Act no longer has the paternity benefit, while
article 48.7 still gives the leave: the other parent's answer waits for the decree-law of 2019.
The mother's leave and the leave to share stay as they were. -/
theorem march_2019_waits_for_the_decree_law :
    (cell.standard { year := 2019, month := 3, day := 7 }).1 = "five-weeks" ∧
    (cell.standard { year := 2019, month := 3, day := 8 }).1 = "march-2019" ∧
    ((cell.standard { year := 2019, month := 3, day := 8 }).2.bind (·.otherParent)).stops =
      [decree2019] ∧
    ((cell.standard { year := 2019, month := 3, day := 8 }).2.bind (·.mother)).value? =
      some [weeks6] ∧
    ((cell.standard { year := 2019, month := 3, day := 8 }).2.bind (·.shared)).value? =
      some [weeks10] := by
  and_intros <;> rfl

/-- In March 2019 the exceptions keep the mother's leave and the leave to share as before. -/
theorem exceptions_in_march_2019 :
    (cell.fire march2019 twinBirth).1 = "twins" ∧
    ((cell.fire march2019 twinBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire march2019 twinBirth).2.bind (·.otherParent)).stops = [decree2019] ∧
    ((cell.fire march2019 twinBirth).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire march2019 tripletBirth).1 = "triplets" ∧
    ((cell.fire march2019 tripletBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire march2019 tripletBirth).2.bind (·.otherParent)).stops = [decree2019] ∧
    ((cell.fire march2019 tripletBirth).2.bind (·.shared)).value? = some [weeks14] ∧
    (cell.fire march2019 fourChildren).1 = "four-or-more" ∧
    ((cell.fire march2019 fourChildren).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire march2019 fourChildren).2.bind (·.otherParent)).stops =
      [decree2019, daysMore] ∧
    ((cell.fire march2019 fourChildren).2.bind (·.shared)).stops = [weeksMore] ∧
    (cell.fire march2019 withDisability).1 = "disability" ∧
    ((cell.fire march2019 withDisability).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire march2019 withDisability).2.bind (·.otherParent)).stops = [decree2019] ∧
    ((cell.fire march2019 withDisability).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire march2019 inHospital).1 = "hospital" ∧
    ((cell.fire march2019 inHospital).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire march2019 inHospital).2.bind (·.otherParent)).stops = [decree2019] ∧
    ((cell.fire march2019 inHospital).2.bind (·.shared)).stops = [stay] ∧
    (cell.fire march2019 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire march2019 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire march2019 aboveMaximum).2.bind (·.otherParent)).stops = [decree2019, ceiling] ∧
    ((cell.fire march2019 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 1 April 2019: the mother's twelve weeks, the other parent's eight, and the four weeks
she may cede. -/
theorem from_april_2019_eight_weeks :
    (cell.standard { year := 2019, month := 3, day := 31 }).1 = "march-2019" ∧
    (cell.standard { year := 2019, month := 4, day := 1 }).1 = "eight-weeks" ∧
    ((cell.standard { year := 2019, month := 4, day := 1 }).2.bind (·.mother)).value? =
      some [weeks12] ∧
    ((cell.standard { year := 2019, month := 4, day := 1 }).2.bind (·.otherParent)).value? =
      some [weeks8] ∧
    ((cell.standard { year := 2019, month := 4, day := 1 }).2.bind (·.shared)).value? =
      some [weeks4] := by
  and_intros <;> rfl

/-- In June 2019, for twins: the mother's leave and the week of article 48.6, less the four
weeks she may cede, and the other parent's left to a person, since no text says whether that
week adds to the total of eight weeks. -/
theorem twins_in_2019_left_to_a_person :
    (cell.fire june2019 twinBirth).1 = "twins" ∧
    ((cell.fire june2019 twinBirth).2.bind (·.mother)).value? = some [weeks13] ∧
    ((cell.fire june2019 twinBirth).2.bind (·.shared)).value? = some [weeks4] ∧
    ((cell.fire june2019 twinBirth).2.bind (·.otherParent)).stops = [totalEight] ∧
    humanPoints (cell.fire june2019 twinBirth).2 = [totalEight] := by
  and_intros <;> rfl

/-- The other exceptions from 1 April 2019. -/
theorem exceptions_from_april_2019 :
    (cell.fire june2019 tripletBirth).1 = "triplets" ∧
    ((cell.fire june2019 tripletBirth).2.bind (·.mother)).value? = some [weeks14] ∧
    ((cell.fire june2019 tripletBirth).2.bind (·.otherParent)).stops = [totalEight] ∧
    ((cell.fire june2019 tripletBirth).2.bind (·.shared)).value? = some [weeks4] ∧
    (cell.fire june2019 fourChildren).1 = "four-or-more" ∧
    ((cell.fire june2019 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire june2019 fourChildren).2.bind (·.otherParent)).stops = [weekMore, totalEight] ∧
    ((cell.fire june2019 fourChildren).2.bind (·.shared)).value? = some [weeks4] ∧
    (cell.fire june2019 withDisability).1 = "disability" ∧
    ((cell.fire june2019 withDisability).2.bind (·.mother)).value? = some [weeks13] ∧
    ((cell.fire june2019 withDisability).2.bind (·.otherParent)).stops = [totalEight] ∧
    ((cell.fire june2019 withDisability).2.bind (·.shared)).value? = some [weeks4] ∧
    (cell.fire june2019 inHospital).1 = "hospital" ∧
    ((cell.fire june2019 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire june2019 inHospital).2.bind (·.otherParent)).stops = [stay, totalEight] ∧
    ((cell.fire june2019 inHospital).2.bind (·.shared)).value? = some [weeks4] ∧
    (cell.fire june2019 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire june2019 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire june2019 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire june2019 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 1 January 2020: the mother's fourteen weeks, the other parent's twelve, and the two
weeks she may cede. -/
theorem from_2020_twelve_weeks :
    (cell.standard { year := 2019, month := 12, day := 31 }).1 = "eight-weeks" ∧
    (cell.standard { year := 2020, month := 1, day := 1 }).1 = "twelve-weeks" ∧
    ((cell.standard { year := 2020, month := 1, day := 1 }).2.bind (·.mother)).value? =
      some [weeks14] ∧
    ((cell.standard { year := 2020, month := 1, day := 1 }).2.bind (·.otherParent)).value? =
      some [weeks12] ∧
    ((cell.standard { year := 2020, month := 1, day := 1 }).2.bind (·.shared)).value? =
      some [weeks2] := by
  and_intros <;> rfl

/-- The exceptions in 2020, with the other parent's week of article 48.6 left to a person. -/
theorem exceptions_in_2020 :
    (cell.fire day2020 twinBirth).1 = "twins" ∧
    ((cell.fire day2020 twinBirth).2.bind (·.mother)).value? = some [weeks15] ∧
    ((cell.fire day2020 twinBirth).2.bind (·.otherParent)).stops = [totalTwelve] ∧
    ((cell.fire day2020 twinBirth).2.bind (·.shared)).value? = some [weeks2] ∧
    (cell.fire day2020 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2020 tripletBirth).2.bind (·.mother)).value? = some [weeks16] ∧
    ((cell.fire day2020 tripletBirth).2.bind (·.otherParent)).stops = [totalTwelve] ∧
    ((cell.fire day2020 tripletBirth).2.bind (·.shared)).value? = some [weeks2] ∧
    (cell.fire day2020 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2020 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire day2020 fourChildren).2.bind (·.otherParent)).stops = [weekMore, totalTwelve] ∧
    ((cell.fire day2020 fourChildren).2.bind (·.shared)).value? = some [weeks2] ∧
    (cell.fire day2020 withDisability).1 = "disability" ∧
    ((cell.fire day2020 withDisability).2.bind (·.mother)).value? = some [weeks15] ∧
    ((cell.fire day2020 withDisability).2.bind (·.otherParent)).stops = [totalTwelve] ∧
    ((cell.fire day2020 withDisability).2.bind (·.shared)).value? = some [weeks2] ∧
    (cell.fire day2020 inHospital).1 = "hospital" ∧
    ((cell.fire day2020 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire day2020 inHospital).2.bind (·.otherParent)).stops = [stay, totalTwelve] ∧
    ((cell.fire day2020 inHospital).2.bind (·.shared)).value? = some [weeks2] ∧
    (cell.fire day2020 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2020 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2020 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire day2020 aboveMaximum).2.bind (·.shared)).stops = [ceiling] := by
  and_intros <;> rfl

/-- From 1 January 2021: sixteen weeks for each parent, and no leave to share. -/
theorem from_2021_sixteen_weeks_each :
    (cell.standard { year := 2020, month := 12, day := 31 }).1 = "twelve-weeks" ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).1 = "sixteen-weeks" ∧
    ((cell.standard { year := 2021, month := 1, day := 1 }).2.bind (·.mother)).value? =
      some [weeks16] ∧
    ((cell.standard { year := 2021, month := 1, day := 1 }).2.bind (·.otherParent)).value? =
      some [weeks16] ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).2.bind (·.shared) =
      .noRule searches [individual2019] := by
  and_intros <;> rfl

/-- From 1 January 2021: a week more for each parent for twins and for a disability, two for
triplets. -/
theorem exceptions_from_2021 :
    (cell.fire day2022 twinBirth).1 = "twins" ∧
    ((cell.fire day2022 twinBirth).2.bind (·.mother)).value? = some [weeks17] ∧
    ((cell.fire day2022 twinBirth).2.bind (·.otherParent)).value? = some [weeks17] ∧
    (cell.fire day2022 twinBirth).2.bind (·.shared) = .noRule searches [individual2019] ∧
    (cell.fire day2022 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2022 tripletBirth).2.bind (·.mother)).value? = some [weeks18] ∧
    ((cell.fire day2022 tripletBirth).2.bind (·.otherParent)).value? = some [weeks18] ∧
    (cell.fire day2022 tripletBirth).2.bind (·.shared) = .noRule searches [individual2019] ∧
    (cell.fire day2022 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2022 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire day2022 fourChildren).2.bind (·.otherParent)).stops = [weekMore] ∧
    (cell.fire day2022 fourChildren).2.bind (·.shared) = .noRule searches [individual2019] ∧
    (cell.fire day2022 withDisability).1 = "disability" ∧
    ((cell.fire day2022 withDisability).2.bind (·.mother)).value? = some [weeks17] ∧
    ((cell.fire day2022 withDisability).2.bind (·.otherParent)).value? = some [weeks17] ∧
    (cell.fire day2022 withDisability).2.bind (·.shared) = .noRule searches [individual2019] ∧
    (cell.fire day2022 inHospital).1 = "hospital" ∧
    ((cell.fire day2022 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire day2022 inHospital).2.bind (·.otherParent)).stops = [stay] ∧
    (cell.fire day2022 inHospital).2.bind (·.shared) = .noRule searches [individual2019] ∧
    (cell.fire day2022 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2022 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2022 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    (cell.fire day2022 aboveMaximum).2.bind (·.shared) = .noRule searches [individual2019] := by
  and_intros <;> rfl

/-- On 30 June 2023 article 48.6 takes new words, and the answer is the same. -/
theorem new_words_of_june_2023_same_answer :
    (cell.standard { year := 2023, month := 6, day := 29 }).1 = "sixteen-weeks" ∧
    (cell.standard { year := 2023, month := 6, day := 30 }).1 = "sixteen-weeks" ∧
    Same.same (cell.standard { year := 2023, month := 6, day := 30 }).2
      (cell.standard { year := 2023, month := 6, day := 29 }).2 = true ∧
    Same.same (cell.fire { year := 2023, month := 6, day := 30 } twinBirth).2
      (cell.fire { year := 2023, month := 6, day := 29 } twinBirth).2 = true := by
  and_intros <;> rfl

/-- The exceptions from 30 June 2023. -/
theorem exceptions_from_june_2023 :
    (cell.fire day2024 twinBirth).1 = "twins" ∧
    ((cell.fire day2024 twinBirth).2.bind (·.mother)).value? = some [weeks17] ∧
    ((cell.fire day2024 twinBirth).2.bind (·.otherParent)).value? = some [weeks17] ∧
    (cell.fire day2024 twinBirth).2.bind (·.shared) = .noRule searches [individual2023] ∧
    (cell.fire day2024 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2024 tripletBirth).2.bind (·.mother)).value? = some [weeks18] ∧
    ((cell.fire day2024 tripletBirth).2.bind (·.otherParent)).value? = some [weeks18] ∧
    (cell.fire day2024 tripletBirth).2.bind (·.shared) = .noRule searches [individual2023] ∧
    (cell.fire day2024 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2024 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire day2024 fourChildren).2.bind (·.otherParent)).stops = [weekMore] ∧
    (cell.fire day2024 fourChildren).2.bind (·.shared) = .noRule searches [individual2023] ∧
    (cell.fire day2024 withDisability).1 = "disability" ∧
    ((cell.fire day2024 withDisability).2.bind (·.mother)).value? = some [weeks17] ∧
    ((cell.fire day2024 withDisability).2.bind (·.otherParent)).value? = some [weeks17] ∧
    (cell.fire day2024 withDisability).2.bind (·.shared) = .noRule searches [individual2023] ∧
    (cell.fire day2024 inHospital).1 = "hospital" ∧
    ((cell.fire day2024 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire day2024 inHospital).2.bind (·.otherParent)).stops = [stay] ∧
    (cell.fire day2024 inHospital).2.bind (·.shared) = .noRule searches [individual2023] ∧
    (cell.fire day2024 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2024 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2024 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    (cell.fire day2024 aboveMaximum).2.bind (·.shared) = .noRule searches [individual2023] := by
  and_intros <;> rfl

/-- From 31 July 2025: nineteen weeks for each parent. -/
theorem from_july_2025_nineteen_weeks_each :
    (cell.standard { year := 2025, month := 7, day := 30 }).1 = "sixteen-weeks" ∧
    (cell.standard { year := 2025, month := 7, day := 31 }).1 = "nineteen-weeks" ∧
    ((cell.standard { year := 2025, month := 7, day := 31 }).2.bind (·.mother)).value? =
      some [weeks19] ∧
    ((cell.standard { year := 2025, month := 7, day := 31 }).2.bind (·.otherParent)).value? =
      some [weeks19] ∧
    (cell.standard { year := 2025, month := 7, day := 31 }).2.bind (·.shared) =
      .noRule searches [individual2025] := by
  and_intros <;> rfl

/-- The exceptions from 31 July 2025. -/
theorem exceptions_from_july_2025 :
    (cell.fire day2026 twinBirth).1 = "twins" ∧
    ((cell.fire day2026 twinBirth).2.bind (·.mother)).value? = some [weeks20] ∧
    ((cell.fire day2026 twinBirth).2.bind (·.otherParent)).value? = some [weeks20] ∧
    (cell.fire day2026 twinBirth).2.bind (·.shared) = .noRule searches [individual2025] ∧
    (cell.fire day2026 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2026 tripletBirth).2.bind (·.mother)).value? = some [weeks21] ∧
    ((cell.fire day2026 tripletBirth).2.bind (·.otherParent)).value? = some [weeks21] ∧
    (cell.fire day2026 tripletBirth).2.bind (·.shared) = .noRule searches [individual2025] ∧
    (cell.fire day2026 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2026 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire day2026 fourChildren).2.bind (·.otherParent)).stops = [weekMore] ∧
    (cell.fire day2026 fourChildren).2.bind (·.shared) = .noRule searches [individual2025] ∧
    (cell.fire day2026 withDisability).1 = "disability" ∧
    ((cell.fire day2026 withDisability).2.bind (·.mother)).value? = some [weeks20] ∧
    ((cell.fire day2026 withDisability).2.bind (·.otherParent)).value? = some [weeks20] ∧
    (cell.fire day2026 withDisability).2.bind (·.shared) = .noRule searches [individual2025] ∧
    (cell.fire day2026 inHospital).1 = "hospital" ∧
    ((cell.fire day2026 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire day2026 inHospital).2.bind (·.otherParent)).stops = [stay] ∧
    (cell.fire day2026 inHospital).2.bind (·.shared) = .noRule searches [individual2025] ∧
    (cell.fire day2026 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire day2026 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire day2026 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    (cell.fire day2026 aboveMaximum).2.bind (·.shared) = .noRule searches [individual2025] := by
  and_intros <;> rfl

/-- From 26 November 2026: twenty weeks for each parent. -/
theorem from_november_2026_twenty_weeks_each :
    (cell.standard { year := 2026, month := 11, day := 25 }).1 = "nineteen-weeks" ∧
    (cell.standard { year := 2026, month := 11, day := 26 }).1 = "twenty-weeks" ∧
    ((cell.standard { year := 2026, month := 11, day := 26 }).2.bind (·.mother)).value? =
      some [weeks20] ∧
    ((cell.standard { year := 2026, month := 11, day := 26 }).2.bind (·.otherParent)).value? =
      some [weeks20] ∧
    (cell.standard { year := 2026, month := 11, day := 26 }).2.bind (·.shared) =
      .noRule searches [individual2026] := by
  and_intros <;> rfl

/-- The exceptions from 26 November 2026. -/
theorem exceptions_from_november_2026 :
    (cell.fire december2026 twinBirth).1 = "twins" ∧
    ((cell.fire december2026 twinBirth).2.bind (·.mother)).value? = some [weeks21] ∧
    ((cell.fire december2026 twinBirth).2.bind (·.otherParent)).value? = some [weeks21] ∧
    (cell.fire december2026 twinBirth).2.bind (·.shared) = .noRule searches [individual2026] ∧
    (cell.fire december2026 tripletBirth).1 = "triplets" ∧
    ((cell.fire december2026 tripletBirth).2.bind (·.mother)).value? = some [weeks22] ∧
    ((cell.fire december2026 tripletBirth).2.bind (·.otherParent)).value? = some [weeks22] ∧
    (cell.fire december2026 tripletBirth).2.bind (·.shared) =
      .noRule searches [individual2026] ∧
    (cell.fire december2026 fourChildren).1 = "four-or-more" ∧
    ((cell.fire december2026 fourChildren).2.bind (·.mother)).stops = [weekMore] ∧
    ((cell.fire december2026 fourChildren).2.bind (·.otherParent)).stops = [weekMore] ∧
    (cell.fire december2026 fourChildren).2.bind (·.shared) =
      .noRule searches [individual2026] ∧
    (cell.fire december2026 withDisability).1 = "disability" ∧
    ((cell.fire december2026 withDisability).2.bind (·.mother)).value? = some [weeks21] ∧
    ((cell.fire december2026 withDisability).2.bind (·.otherParent)).value? = some [weeks21] ∧
    (cell.fire december2026 withDisability).2.bind (·.shared) =
      .noRule searches [individual2026] ∧
    (cell.fire december2026 inHospital).1 = "hospital" ∧
    ((cell.fire december2026 inHospital).2.bind (·.mother)).stops = [stay] ∧
    ((cell.fire december2026 inHospital).2.bind (·.otherParent)).stops = [stay] ∧
    (cell.fire december2026 inHospital).2.bind (·.shared) = .noRule searches [individual2026] ∧
    (cell.fire december2026 aboveMaximum).1 = "above-ceiling" ∧
    ((cell.fire december2026 aboveMaximum).2.bind (·.mother)).stops = [ceiling] ∧
    ((cell.fire december2026 aboveMaximum).2.bind (·.otherParent)).stops = [ceiling] ∧
    (cell.fire december2026 aboveMaximum).2.bind (·.shared) =
      .noRule searches [individual2026] := by
  and_intros <;> rfl

/-- Twins with a disability, or in hospital, fire two exceptions, and no text says which
prevails: the text adds the extensions, which the cell cannot compute, so the answer is Core's
conflict gap. -/
theorem two_extensions_together_are_a_conflict :
    (cell.fire december2026 twinsWithDisability).1 = "conflict" ∧
    (cell.fire december2026 twinsInHospital).1 = "conflict" ∧
    (cell.fire june2019 twinsWithDisability).1 = "conflict" ∧
    (cell.fire day2017 twinsInHospital).1 = "conflict" := by
  and_intros <;> rfl

/-- From 13 November 2015 to 1 January 2016 each class has a branch of its own. Every field
waits for the Act of 1994, and that of a parent of another kind of employment for that kind's
rules too, but a judge as the other parent has the fifteen days of article 373.6 of the Organic
Law of the Judiciary, at the pay article 375.3 leaves as it is. Pay above the maximum base has no
branch: the Act of 1994, which sets the pay, is the gap of every field. -/
theorem classes_before_2016 :
    (cell.fire day2015 twinBirth).1 = "twins" ∧
    ((cell.fire day2015 twinBirth).2.bind (·.otherParent)).stops = [act1994] ∧
    (cell.fire day2015 tripletBirth).1 = "triplets" ∧
    (cell.fire day2015 fourChildren).1 = "four-or-more" ∧
    (cell.fire day2015 withDisability).1 = "disability" ∧
    (cell.fire day2015 inHospital).1 = "hospital" ∧
    (cell.fire day2015 aboveMaximum).1 = "before-the-act" ∧
    (cell.fire day2015 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2015 motherSpecial).2.bind (·.mother)).stops = [relationship, act1994] ∧
    ((cell.fire day2015 motherSpecial).2.bind (·.otherParent)).stops = [act1994] ∧
    (cell.fire day2015 motherStaff).1 = "mother-public-staff" ∧
    ((cell.fire day2015 motherStaff).2.bind (·.mother)).stops = [servant, act1994] ∧
    (cell.fire day2015 motherJudge).1 = "mother-judge" ∧
    ((cell.fire day2015 motherJudge).2.bind (·.shared)).stops = [judiciary, act1994] ∧
    (cell.fire day2015 otherSpecial).1 = "other-parent-special-relationship" ∧
    ((cell.fire day2015 otherSpecial).2.bind (·.otherParent)).stops =
      [relationship, act1994] ∧
    (cell.fire day2015 otherStaff).1 = "other-parent-public-staff" ∧
    ((cell.fire day2015 otherStaff).2.bind (·.otherParent)).stops = [servant, act1994] ∧
    (cell.fire day2015 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire day2015 otherJudge).2.bind (·.otherParent) =
      .determined [days15] [judgeLeave2014, salary] ∧
    ((cell.fire day2015 otherJudge).2.bind (·.mother)).stops = [act1994] ∧
    (cell.fire day2015 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire day2015 motherDead).2.bind (·.otherParent)).stops = [remains, act1994] ∧
    (cell.fire day2015 largeHousehold).1 = "large-family" ∧
    ((cell.fire day2015 largeHousehold).2.bind (·.otherParent)).stops = [act1994] ∧
    (cell.fire day2015 memberDisabled).1 = "family-member-with-disability" := by
  and_intros <;> rfl

/-- The first day the cell covers already has the classes' branches. -/
theorem classes_on_the_first_day :
    (cell.fire { year := 2015, month := 11, day := 13 } largeHousehold).1 = "large-family" ∧
    (cell.fire { year := 2015, month := 11, day := 13 } otherJudge).2.bind (·.otherParent) =
      .determined [days15] [judgeLeave2014, salary] := by
  and_intros <;> rfl

/-- From 2 January 2016 to 31 December 2016: the seventh transitional provision gives the other
parent twenty days in a large family, or one with a member with a disability; a judge as the other
parent has the fifteen days of article 373.6; a parent of another kind of employment waits for
that kind's rules; and on the mother's death the other parent may take her leave, so each field
waits for the day she dies. -/
theorem classes_in_2016 :
    (cell.fire day2016 largeHousehold).1 = "large-family" ∧
    (cell.fire day2016 largeHousehold).2.bind (·.otherParent) =
      .determined [days20] [twentyDays, exclusive2015, entry2017, paternityPay2016, pay2016] ∧
    ((cell.fire day2016 largeHousehold).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 largeHousehold).2.bind (·.shared)).value? = some [weeks10] ∧
    (cell.fire day2016 memberDisabled).1 = "family-member-with-disability" ∧
    ((cell.fire day2016 memberDisabled).2.bind (·.otherParent)).value? = some [days20] ∧
    (cell.fire day2016 largeAndMember).1 = "large-family" ∧
    (cell.fire day2016 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2016 motherSpecial).2.bind (·.mother)).stops = [relationship] ∧
    ((cell.fire day2016 motherSpecial).2.bind (·.otherParent)).value? = some [days13] ∧
    ((cell.fire day2016 motherSpecial).2.bind (·.shared)).stops = [relationship] ∧
    (cell.fire day2016 motherStaff).1 = "mother-public-staff" ∧
    ((cell.fire day2016 motherStaff).2.bind (·.mother)).stops = [servant] ∧
    (cell.fire day2016 motherJudge).1 = "mother-judge" ∧
    ((cell.fire day2016 motherJudge).2.bind (·.mother)).stops = [judiciary] ∧
    (cell.fire day2016 otherSpecial).1 = "other-parent-special-relationship" ∧
    ((cell.fire day2016 otherSpecial).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 otherSpecial).2.bind (·.otherParent)).stops = [relationship] ∧
    ((cell.fire day2016 otherSpecial).2.bind (·.shared)).stops = [relationship] ∧
    (cell.fire day2016 otherStaff).1 = "other-parent-public-staff" ∧
    ((cell.fire day2016 otherStaff).2.bind (·.otherParent)).stops = [servant] ∧
    (cell.fire day2016 otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire day2016 otherJudge).2.bind (·.otherParent)).value? = some [days15] ∧
    ((cell.fire day2016 otherJudge).2.bind (·.shared)).stops = [judiciary] ∧
    (cell.fire day2016 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire day2016 motherDead).2.bind (·.mother)).stops = [remains] ∧
    ((cell.fire day2016 motherDead).2.bind (·.otherParent)).stops = [remains] ∧
    ((cell.fire day2016 motherDead).2.bind (·.shared)).stops = [remains] := by
  and_intros <;> rfl

/-- On 31 December 2016 a large family still gives the other parent twenty days; on 1 January
2017 the Ley 9/2009 is in force, the seventh transitional provision no longer applies, and the
other parent has the four weeks of article 48.7, whatever the family. -/
theorem large_family_until_2016 :
    (cell.fire { year := 2016, month := 12, day := 31 } largeHousehold).1 = "large-family" ∧
    ((cell.fire { year := 2016, month := 12, day := 31 } largeHousehold).2.bind
      (·.otherParent)).value? = some [days20] ∧
    (cell.fire { year := 2017, month := 1, day := 1 } largeHousehold).1 = "four-weeks" ∧
    ((cell.fire { year := 2017, month := 1, day := 1 } largeHousehold).2.bind
      (·.otherParent)).value? = some [weeks4] ∧
    (cell.fire { year := 2017, month := 1, day := 1 } memberDisabled).1 = "four-weeks" := by
  and_intros <;> rfl

/-- From 1 January 2017 to 4 July 2018: the kinds of employment and the mother's death. -/
theorem classes_from_2017 :
    (cell.fire day2017 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2017 motherSpecial).2.bind (·.otherParent)).value? = some [weeks4] ∧
    (cell.fire day2017 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2017 motherJudge).1 = "mother-judge" ∧
    (cell.fire day2017 otherSpecial).1 = "other-parent-special-relationship" ∧
    ((cell.fire day2017 otherSpecial).2.bind (·.otherParent)).stops = [relationship] ∧
    (cell.fire day2017 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire day2017 otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire day2017 otherJudge).2.bind (·.otherParent)).value? = some [days15] ∧
    (cell.fire day2017 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire day2017 motherDead).2.bind (·.otherParent)).stops = [remains] := by
  and_intros <;> rfl

/-- From 5 July 2018 to 29 December 2018: the same classes, with the five weeks. -/
theorem classes_from_july_2018 :
    (cell.fire day2018 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2018 motherSpecial).2.bind (·.otherParent)).value? = some [weeks5] ∧
    (cell.fire day2018 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2018 motherJudge).1 = "mother-judge" ∧
    (cell.fire day2018 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire day2018 otherStaff).1 = "other-parent-public-staff" ∧
    ((cell.fire day2018 otherStaff).2.bind (·.otherParent)).stops = [servant] ∧
    (cell.fire day2018 otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire day2018 otherJudge).2.bind (·.otherParent)).value? = some [days15] ∧
    (cell.fire day2018 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire day2018 motherDead).2.bind (·.shared)).stops = [remains] := by
  and_intros <;> rfl

/-- On 29 December 2018 a judge as the other parent has the fifteen days of article 373.6; on 30
December 2018 article 373.6 gives four weeks, and article 373.7 at least every right of the
State's own staff, whose rules the mirror does not hold, so the field waits for them. The
standard answer stays the same. -/
theorem judges_leave_from_30_december_2018 :
    (cell.fire { year := 2018, month := 12, day := 29 } otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire { year := 2018, month := 12, day := 29 } otherJudge).2.bind
      (·.otherParent)).value? = some [days15] ∧
    (cell.fire { year := 2018, month := 12, day := 30 } otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire { year := 2018, month := 12, day := 30 } otherJudge).2.bind
      (·.otherParent)).stops = [judiciary] ∧
    (cell.standard { year := 2018, month := 12, day := 30 }).1 = "five-weeks" ∧
    Same.same (cell.standard { year := 2018, month := 12, day := 30 }).2
      (cell.standard { year := 2018, month := 12, day := 29 }).2 = true := by
  and_intros <;> rfl

/-- From 30 December 2018 to 7 March 2019: a judge's leave waits for the rules on it, and the
other classes keep their branches, pay above the ceiling among them. -/
theorem classes_from_december_2018 :
    (cell.fire january2019 motherSpecial).1 = "mother-special-relationship" ∧
    (cell.fire january2019 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire january2019 motherJudge).1 = "mother-judge" ∧
    ((cell.fire january2019 motherJudge).2.bind (·.mother)).stops = [judiciary] ∧
    ((cell.fire january2019 motherJudge).2.bind (·.otherParent)).value? = some [weeks5] ∧
    (cell.fire january2019 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire january2019 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire january2019 otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire january2019 otherJudge).2.bind (·.otherParent)).stops = [judiciary] ∧
    (cell.fire january2019 aboveMaximum).1 = "above-ceiling" ∧
    (cell.fire january2019 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire january2019 motherDead).2.bind (·.mother)).stops = [remains] := by
  and_intros <;> rfl

/-- From 8 to 31 March 2019: on the mother's death the other parent's field waits for the
decree-law and for the day she dies. -/
theorem classes_in_march_2019 :
    (cell.fire march2019 motherSpecial).1 = "mother-special-relationship" ∧
    (cell.fire march2019 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire march2019 motherJudge).1 = "mother-judge" ∧
    (cell.fire march2019 otherSpecial).1 = "other-parent-special-relationship" ∧
    ((cell.fire march2019 otherSpecial).2.bind (·.otherParent)).stops = [relationship] ∧
    (cell.fire march2019 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire march2019 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire march2019 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire march2019 motherDead).2.bind (·.otherParent)).stops = [remains, decree2019] ∧
    ((cell.fire march2019 motherDead).2.bind (·.mother)).stops = [remains] := by
  and_intros <;> rfl

/-- During the phase-in, from 1 April 2019 to 31 December 2020: on the mother's death the
thirteenth transitional provision gives the other parent the whole of her sixteen weeks, and
whether they add to the other parent's own weeks is a person's to read. -/
theorem classes_in_the_phase_in :
    (cell.fire june2019 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire june2019 motherSpecial).2.bind (·.otherParent)).value? = some [weeks8] ∧
    (cell.fire june2019 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire june2019 motherJudge).1 = "mother-judge" ∧
    (cell.fire june2019 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire june2019 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire june2019 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire june2019 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire june2019 motherDead).2.bind (·.otherParent)).stops = [phase] ∧
    ((cell.fire june2019 motherDead).2.bind (·.mother)).stops = [phase] ∧
    (cell.fire day2020 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2020 motherSpecial).2.bind (·.otherParent)).value? = some [weeks12] ∧
    (cell.fire day2020 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2020 motherJudge).1 = "mother-judge" ∧
    (cell.fire day2020 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire day2020 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire day2020 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire day2020 motherDead).1 = "death-of-the-mother" ∧
    ((cell.fire day2020 motherDead).2.bind (·.shared)).stops = [phase] := by
  and_intros <;> rfl

/-- On 31 March 2019 the mother's death leaves her leave to the other parent under article 48.4,
and on 1 April 2019 under the thirteenth transitional provision. From 1 January 2021 no text
gives the other parent her leave, and the answer is the standard one. -/
theorem the_mothers_death_until_2020 :
    ((cell.fire { year := 2019, month := 3, day := 31 } motherDead).2.bind
      (·.otherParent)).stops = [remains, decree2019] ∧
    ((cell.fire { year := 2019, month := 4, day := 1 } motherDead).2.bind
      (·.otherParent)).stops = [phase] ∧
    (cell.fire { year := 2020, month := 12, day := 31 } motherDead).1 = "death-of-the-mother" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } motherDead).1 = "sixteen-weeks" ∧
    Same.same (cell.fire { year := 2021, month := 1, day := 1 } motherDead).2
      (cell.standard { year := 2021, month := 1, day := 1 }).2 = true := by
  and_intros <;> rfl

/-- From 1 January 2021 to 29 June 2023: the kinds of employment. -/
theorem classes_from_2021 :
    (cell.fire day2022 motherSpecial).1 = "mother-special-relationship" ∧
    ((cell.fire day2022 motherSpecial).2.bind (·.mother)).stops = [relationship] ∧
    ((cell.fire day2022 motherSpecial).2.bind (·.otherParent)).value? = some [weeks16] ∧
    ((cell.fire day2022 motherSpecial).2.bind (·.shared)).stops = [relationship] ∧
    (cell.fire day2022 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2022 motherJudge).1 = "mother-judge" ∧
    (cell.fire day2022 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire day2022 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire day2022 otherJudge).1 = "other-parent-judge" ∧
    ((cell.fire day2022 otherJudge).2.bind (·.otherParent)).stops = [judiciary] ∧
    (cell.fire day2022 alone).1 = "sixteen-weeks" ∧
    (cell.fire day2022 twinsAlone).2.bind (·.otherParent) =
      .determined [weeks17] [other2019, phaseEqual, pay2019, extension2019] := by
  and_intros <;> rfl

/-- From 30 June 2023 article 48.6 lets a single parent take the extensions of both parents: the
mother of twins has eighteen weeks, and there is no other parent. The day before, the twins'
other parent has seventeen weeks, as for any twins. -/
theorem single_parent_from_june_2023 :
    ((cell.fire { year := 2023, month := 6, day := 29 } twinsAlone).2.bind (·.mother)).value? =
      some [weeks17] ∧
    ((cell.fire { year := 2023, month := 6, day := 29 } twinsAlone).2.bind
      (·.otherParent)).value? = some [weeks17] ∧
    (cell.fire { year := 2023, month := 6, day := 30 } twinsAlone).1 = "twins" ∧
    (cell.fire { year := 2023, month := 6, day := 30 } twinsAlone).2.bind (·.mother) =
      .determined [weeks18] [mother2023, alone2023, extension2023, pay2023] ∧
    (cell.fire { year := 2023, month := 6, day := 30 } twinsAlone).2.bind (·.otherParent) =
      .notApplicable "There is one parent." [alone2023] := by
  and_intros <;> rfl

/-- From 30 June 2023 to 30 July 2025: the kinds of employment, and a single parent, who has the
extensions of both parents and, for one child, the standard leave. -/
theorem classes_from_june_2023 :
    (cell.fire day2024 motherSpecial).1 = "mother-special-relationship" ∧
    (cell.fire day2024 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2024 motherJudge).1 = "mother-judge" ∧
    (cell.fire day2024 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire day2024 otherStaff).1 = "other-parent-public-staff" ∧
    ((cell.fire day2024 otherStaff).2.bind (·.otherParent)).stops = [servant] ∧
    (cell.fire day2024 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire day2024 alone).1 = "sixteen-weeks" ∧
    ((cell.fire day2024 tripletsAlone).2.bind (·.mother)).value? = some [weeks20] ∧
    ((cell.fire day2024 disabilityAlone).2.bind (·.mother)).value? = some [weeks18] ∧
    ((cell.fire day2024 disabilityAlone).2.bind (·.otherParent)).isDetermined = false := by
  and_intros <;> rfl

/-- From 31 July 2025 article 48.4 gives a single parent thirty-two weeks, and on a parent's death
lets the other use the whole of that parent's leave or the part that remains. On 30 July 2025
both are the standard answer. -/
theorem single_parent_and_death_from_july_2025 :
    (cell.fire { year := 2025, month := 7, day := 30 } alone).1 = "sixteen-weeks" ∧
    (cell.fire { year := 2025, month := 7, day := 30 } otherDead).1 = "sixteen-weeks" ∧
    (cell.fire { year := 2025, month := 7, day := 31 } alone).1 = "single-parent" ∧
    (cell.fire { year := 2025, month := 7, day := 31 } alone).2.bind (·.mother) =
      .determined [weeks32] [single2025, pay2023] ∧
    (cell.fire { year := 2025, month := 7, day := 31 } alone).2.bind (·.otherParent) =
      .notApplicable "There is one parent." [single2025] ∧
    (cell.fire { year := 2025, month := 7, day := 31 } alone).2.bind (·.shared) =
      .noRule searches [individual2025] ∧
    (cell.fire { year := 2025, month := 7, day := 31 } otherDead).1 = "death-of-a-parent" := by
  and_intros <;> rfl

/-- From 31 July 2025 to 25 November 2026: the kinds of employment, a single parent, and a
parent's death. -/
theorem classes_from_july_2025 :
    (cell.fire day2026 motherSpecial).1 = "mother-special-relationship" ∧
    (cell.fire day2026 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire day2026 motherJudge).1 = "mother-judge" ∧
    ((cell.fire day2026 motherJudge).2.bind (·.otherParent)).value? = some [weeks19] ∧
    (cell.fire day2026 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire day2026 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire day2026 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire day2026 alone).1 = "single-parent" ∧
    ((cell.fire day2026 alone).2.bind (·.mother)).value? = some [weeks32] ∧
    (cell.fire day2026 motherDead).1 = "death-of-a-parent" ∧
    ((cell.fire day2026 motherDead).2.bind (·.mother)).stops = [survivor] ∧
    ((cell.fire day2026 motherDead).2.bind (·.otherParent)).stops = [survivor] ∧
    (cell.fire day2026 otherDead).1 = "death-of-a-parent" ∧
    ((cell.fire day2026 otherDead).2.bind (·.mother)).stops = [survivor] ∧
    ((cell.fire day2026 otherDead).2.bind (·.shared)) = .noRule searches [individual2025] ∧
    ((cell.fire day2026 twinsAlone).2.bind (·.mother)).value? = some [weeks34] ∧
    ((cell.fire day2026 twinsAlone).2.bind (·.otherParent)).isDetermined = false ∧
    ((cell.fire day2026 tripletsAlone).2.bind (·.mother)).value? = some [weeks36] ∧
    ((cell.fire day2026 disabilityAlone).2.bind (·.mother)).value? = some [weeks34] := by
  and_intros <;> rfl

/-- From 26 November 2026: thirty-four weeks for a single parent, and the extensions of both
parents on top. On 25 November 2026, thirty-two. -/
theorem classes_from_november_2026 :
    ((cell.fire { year := 2026, month := 11, day := 25 } alone).2.bind (·.mother)).value? =
      some [weeks32] ∧
    (cell.fire { year := 2026, month := 11, day := 26 } alone).2.bind (·.mother) =
      .determined [weeks34] [single2026, pay2023] ∧
    (cell.fire december2026 alone).1 = "single-parent" ∧
    (cell.fire december2026 alone).2.bind (·.otherParent) =
      .notApplicable "There is one parent." [single2026] ∧
    ((cell.fire december2026 twinsAlone).2.bind (·.mother)).value? = some [weeks36] ∧
    ((cell.fire december2026 tripletsAlone).2.bind (·.mother)).value? = some [weeks38] ∧
    (cell.fire december2026 motherSpecial).1 = "mother-special-relationship" ∧
    (cell.fire december2026 motherStaff).1 = "mother-public-staff" ∧
    (cell.fire december2026 motherJudge).1 = "mother-judge" ∧
    (cell.fire december2026 otherSpecial).1 = "other-parent-special-relationship" ∧
    (cell.fire december2026 otherStaff).1 = "other-parent-public-staff" ∧
    (cell.fire december2026 otherJudge).1 = "other-parent-judge" ∧
    (cell.fire december2026 otherDead).1 = "death-of-a-parent" ∧
    ((cell.fire december2026 otherDead).2.bind (·.otherParent)).stops = [survivor] := by
  and_intros <;> rfl

/-- Where a class of the merged branches meets a new one, the merged branch answers, and each
field follows its own parent's class: twins whose mother dies, more children whose mother dies,
twins in a large family, and a mother under a special relationship with pay above the maximum
base. A judge in a large family keeps the fifteen days, and a mother under a special relationship
with another parent who is a judge waits for both kinds' rules in the leave they share. -/
theorem classes_together :
    (cell.fire day2016 twinsMotherDead).1 = "twins" ∧
    ((cell.fire day2016 twinsMotherDead).2.bind (·.otherParent)).stops = [remains] ∧
    ((cell.fire day2016 moreMotherDead).2.bind (·.otherParent)).stops = [remains, daysMore] ∧
    ((cell.fire day2016 moreMotherDead).2.bind (·.shared)).stops = [remains, weeksMore] ∧
    (cell.fire day2016 twinsLarge).1 = "twins" ∧
    ((cell.fire day2016 twinsLarge).2.bind (·.otherParent)).value? = some [days20, days2] ∧
    (cell.fire day2016 otherJudgeLarge).1 = "other-parent-judge" ∧
    ((cell.fire day2016 otherJudgeLarge).2.bind (·.otherParent)).value? = some [days15] ∧
    (cell.fire day2016 specialAndJudge).1 = "mother-special-relationship" ∧
    ((cell.fire day2016 specialAndJudge).2.bind (·.otherParent)).value? = some [days15] ∧
    ((cell.fire day2016 specialAndJudge).2.bind (·.shared)).stops = [relationship, judiciary] ∧
    (cell.fire day2017 specialAbove).1 = "above-ceiling" ∧
    ((cell.fire day2017 specialAbove).2.bind (·.mother)).stops = [relationship] ∧
    ((cell.fire day2017 specialAbove).2.bind (·.otherParent)).stops = [ceiling] ∧
    ((cell.fire day2017 specialAbove).2.bind (·.shared)).stops = [relationship] ∧
    (cell.fire day2026 twinsAlone).1 = "twins" ∧
    (cell.fire day2026 moreOtherDead).1 = "four-or-more" ∧
    ((cell.fire day2026 moreOtherDead).2.bind (·.mother)).stops = [survivor, weekMore] := by
  and_intros <;> rfl

/-- The standard question today: twenty weeks for each parent, at full pay. -/
theorem standard_question_in_december_2026 :
    (cell.standard december2026).1 = "twenty-weeks" ∧
    ((cell.standard december2026).2.bind (·.mother)).value? = some [weeks20] ∧
    ((cell.standard december2026).2.bind (·.otherParent)).value? = some [weeks20] ∧
    (cell.standard december2026).2.bind (·.shared) = .noRule searches [individual2026] := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborParentalLeave
