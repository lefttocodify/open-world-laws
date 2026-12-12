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

/-- Twins. -/
def twinBirth : Local :=
  { children := 2, disability := false, hospital := false, aboveCeiling := false }

/-- Triplets. -/
def tripletBirth : Local :=
  { children := 3, disability := false, hospital := false, aboveCeiling := false }

/-- Four children at one birth. -/
def fourChildren : Local :=
  { children := 4, disability := false, hospital := false, aboveCeiling := false }

/-- One child, with a disability. -/
def withDisability : Local :=
  { children := 1, disability := true, hospital := false, aboveCeiling := false }

/-- One child, in hospital for more than seven days after the birth. -/
def inHospital : Local :=
  { children := 1, disability := false, hospital := true, aboveCeiling := false }

/-- One child, and a parent whose pay exceeds the maximum contribution base. -/
def aboveMaximum : Local :=
  { children := 1, disability := false, hospital := false, aboveCeiling := true }

/-- Twins, one with a disability. -/
def twinsWithDisability : Local :=
  { children := 2, disability := true, hospital := false, aboveCeiling := false }

/-- Twins, in hospital for more than seven days. -/
def twinsInHospital : Local :=
  { children := 2, disability := false, hospital := true, aboveCeiling := false }

/-- A day in 2016. -/
def day2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A day in 2017. -/
def day2017 : Date := { year := 2017, month := 3, day := 1 }

/-- A day in the autumn of 2018. -/
def day2018 : Date := { year := 2018, month := 10, day := 1 }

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
  decide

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
  decide +kernel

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
  decide +kernel

/-- From 2 January 2016 to 31 December 2016: twins and triplets add two weeks a child to the
leave to share, and so does a disability; more children and a stay in hospital wait for a number
the cell is not given; pay above the maximum contribution base waits for that maximum. Where the
birth brings more than one child, the other parent's leave waits for the law that says whether it
makes the family large; for a child with a disability, it waits for a person's reading of the
twenty days; a newborn in hospital leaves the thirteen days as they are. -/
theorem exceptions_in_2016 :
    (cell.fire day2016 twinBirth).1 = "twins" ∧
    ((cell.fire day2016 twinBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 twinBirth).2.bind (·.otherParent)).stops = [law2003] ∧
    ((cell.fire day2016 twinBirth).2.bind (·.shared)).value? = some [weeks12] ∧
    (cell.fire day2016 tripletBirth).1 = "triplets" ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.otherParent)).stops = [law2003] ∧
    ((cell.fire day2016 tripletBirth).2.bind (·.shared)).value? = some [weeks14] ∧
    (cell.fire day2016 fourChildren).1 = "four-or-more" ∧
    ((cell.fire day2016 fourChildren).2.bind (·.mother)).value? = some [weeks6] ∧
    ((cell.fire day2016 fourChildren).2.bind (·.otherParent)).stops = [law2003, daysMore] ∧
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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

/-- In June 2019, for twins: the mother's leave and the week of article 48.6, less the four
weeks she may cede, and the other parent's left to a person, since no text says whether that
week adds to the total of eight weeks. -/
theorem twins_in_2019_left_to_a_person :
    (cell.fire june2019 twinBirth).1 = "twins" ∧
    ((cell.fire june2019 twinBirth).2.bind (·.mother)).value? = some [weeks13] ∧
    ((cell.fire june2019 twinBirth).2.bind (·.shared)).value? = some [weeks4] ∧
    ((cell.fire june2019 twinBirth).2.bind (·.otherParent)).stops = [totalEight] ∧
    humanPoints (cell.fire june2019 twinBirth).2 = [totalEight] := by
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

/-- On 30 June 2023 article 48.6 takes new words, and the answer is the same. -/
theorem new_words_of_june_2023_same_answer :
    (cell.standard { year := 2023, month := 6, day := 29 }).1 = "sixteen-weeks" ∧
    (cell.standard { year := 2023, month := 6, day := 30 }).1 = "sixteen-weeks" ∧
    Same.same (cell.standard { year := 2023, month := 6, day := 30 }).2
      (cell.standard { year := 2023, month := 6, day := 29 }).2 = true ∧
    Same.same (cell.fire { year := 2023, month := 6, day := 30 } twinBirth).2
      (cell.fire { year := 2023, month := 6, day := 29 } twinBirth).2 = true := by
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

/-- Twins with a disability, or in hospital, fire two exceptions, and no text says which
prevails: the text adds the extensions, which the cell cannot compute, so the answer is Core's
conflict gap. -/
theorem two_extensions_together_are_a_conflict :
    (cell.fire december2026 twinsWithDisability).1 = "conflict" ∧
    (cell.fire december2026 twinsInHospital).1 = "conflict" ∧
    (cell.fire june2019 twinsWithDisability).1 = "conflict" ∧
    (cell.fire day2017 twinsInHospital).1 = "conflict" := by
  decide +kernel

/-- The standard question today: twenty weeks for each parent, at full pay. -/
theorem standard_question_in_december_2026 :
    (cell.standard december2026).1 = "twenty-weeks" ∧
    ((cell.standard december2026).2.bind (·.mother)).value? = some [weeks20] ∧
    ((cell.standard december2026).2.bind (·.otherParent)).value? = some [weeks20] ∧
    (cell.standard december2026).2.bind (·.shared) = .noRule searches [individual2026] := by
  decide +kernel

end OWL.World.ES.Cells.LaborParentalLeave
