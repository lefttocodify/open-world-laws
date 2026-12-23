import OWL.World.ES.Cells.GovLegislatureStructure.Encoding

/-!
# Spain's structure of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- A day in 1990. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A Senator that an Autonomous Community designates. -/
def designatedFacts : Local := { designated := true, deputation := false, constituent := false }

/-- A member of a chamber's Diputación Permanente. -/
def deputationFacts : Local := { designated := false, deputation := true, constituent := false }

/-- A Senator that an Autonomous Community designates, who sits on the Senate's Diputación
Permanente. -/
def bothFacts : Local := { designated := true, deputation := true, constituent := false }

/-- The chambers that approved the Constitution. -/
def constituentFacts : Local := { designated := false, deputation := false, constituent := true }

/-- A member of the Diputación Permanente of a chamber that approved the Constitution. -/
def constituentDeputation : Local :=
  { designated := false, deputation := true, constituent := true }

/-- A Senator that a Community designates, asked about with the chambers that approved the
Constitution. -/
def constituentDesignated : Local :=
  { designated := true, deputation := false, constituent := true }

/-- The lower chamber's term, for the facts on a day. -/
def lowerTerm : Date → Local → Option (Outcome Tenure) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.term)

/-- The upper chamber's term, for the facts on a day. -/
def upperTerm : Date → Local → Option (Option (Outcome Tenure)) :=
  fun d l => (cell.fire d l).2.value?.map (·.upper.value?.map (·.term))

/-- From the Constitution's first day the Cortes Generales have two chambers, each elected for
four years. -/
theorem two_chambers_of_four_years_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 4, unit := .year } }) ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
      (·.upper.value?.map (·.term.value?)) =
      some (some (some { term := some { count := 4, unit := .year } })) := by
  and_intros <;> rfl

/-- From the Constitution's first day the Congress has 350 Deputies: those that article 19 of the
Real Decreto-ley 20/1977 gives the provinces, Ceuta and Melilla. The Senate's seats leave the answer
open. -/
theorem three_hundred_and_fifty_deputies_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.seats) =
      some (.determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.lower.seats) =
      some (.determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities]) ∧
    isPartial (cell.standard { year := 1985, month := 6, day := 20 }).2 = true := by
  and_intros <;> rfl

/-- From 21 June 1985 the Congress has 350 Deputies. -/
theorem three_hundred_and_fifty_deputies_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.standard day2026).2.value?.map (·.lower.seats.value?) = some (some (.exactly 350)) := by
  and_intros <;> rfl

/-- The Senate's size turns on which provinces and Communities there are and on the Communities'
populations, by the census of article 165.4 from 21 June 1985; before then, on which of the
provinces are the island provinces, since the Real Decreto-ley 20/1977 names the provinces. -/
theorem the_senators_turn_on_the_provinces_and_the_communities :
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [islandProvinces, statutes, inhabitants])) ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (·.upper.value?.map (·.seats)) = some (some (.undetermined [provinces, statutes, census])) ∧
    (cell.standard day2026).2.value?.map (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [provinces, statutes, census])) := by
  and_intros <;> rfl

/-- Four years are the same term as 48 months, for each chamber, and no person's judgment is
needed anywhere in the answer. -/
theorem forty_eight_months_and_nothing_for_a_person :
    (cell.standard day1990).2.value?.map (fun a => Same.same a.lower.term
      (.determined { term := some { count := 48, unit := .month } } [c68term])) = some true ∧
    (cell.standard day1990).2.value?.map (fun a => Same.same (a.upper.value?.map (·.term))
      (some (.determined { term := some { count := 48, unit := .month } } [c69term]))) =
      some true ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The standard question has one answer on each side of the first days that the classes add to
the cell's versions: 16 June 1981, 24 February 1982, 10 May 1994 and 13 May 2008. -/
theorem the_standard_answer_is_the_same_on_each_side_of_each_new_version :
    (cell.standard { year := 1981, month := 6, day := 16 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1981, month := 6, day := 16 }).2 =
      (cell.standard { year := 1981, month := 6, day := 15 }).2 ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).2 =
      (cell.standard { year := 1982, month := 2, day := 23 }).2 ∧
    (cell.standard { year := 1994, month := 5, day := 10 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1994, month := 5, day := 10 }).2 =
      (cell.standard { year := 1994, month := 5, day := 9 }).2 ∧
    (cell.standard { year := 2008, month := 5, day := 13 }).1 = "cortes-generales" ∧
    (cell.standard { year := 2008, month := 5, day := 13 }).2 =
      (cell.standard { year := 2008, month := 5, day := 12 }).2 := by
  and_intros <;> rfl

/-- Until 15 June 1981 the chambers that approved the Constitution hold the functions of the
Congress and the Senate: their seats rest on the law for the political reform, which the text mirror
does not hold, and the Senate's on which are the island provinces too, and their term on a last day,
which a tenure cannot write. From 16 June 1981 the fact changes nothing. -/
theorem the_chambers_that_approved_the_constitution_until_15_june_1981 :
    (cell.fire { year := 1978, month := 12, day := 29 } constituentFacts).1 =
      "constituent-chambers" ∧
    (cell.fire { year := 1978, month := 12, day := 29 } constituentFacts).2.value?.map
      (·.lower.seats) = some (.undetermined [reform]) ∧
    (cell.fire { year := 1978, month := 12, day := 29 } constituentFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
        some (some (.undetermined [reform, islandProvinces])) ∧
    lowerTerm { year := 1978, month := 12, day := 29 } constituentFacts =
      some (.undetermined [mandate]) ∧
    upperTerm { year := 1978, month := 12, day := 29 } constituentFacts =
      some (some (.undetermined [mandate])) ∧
    (cell.fire { year := 1981, month := 6, day := 15 } constituentFacts).1 =
      "constituent-chambers" ∧
    (cell.fire { year := 1981, month := 6, day := 16 } constituentFacts).1 = "cortes-generales" ∧
    (cell.fire { year := 1981, month := 6, day := 16 } constituentFacts).2 =
      (cell.standard { year := 1981, month := 6, day := 16 }).2 := by
  and_intros <;> rfl

/-- Until 15 June 1981 the class of the chambers that approved the Constitution takes in the other
two, whose exceptions apply then only to the chambers of the Constitution: a member of their
Diputación Permanente also serves on until the new chambers, and a Senator designated by a
Community has their answer. From 16 June 1981 each class has its own branch. -/
theorem the_chambers_that_approved_the_constitution_with_the_other_classes :
    (cell.fire { year := 1980, month := 1, day := 1 } constituentDeputation).1 =
      "constituent-chambers" ∧
    lowerTerm { year := 1980, month := 1, day := 1 } constituentDeputation =
      some (.undetermined [mandate, holdover]) ∧
    upperTerm { year := 1980, month := 1, day := 1 } constituentDeputation =
      some (some (.undetermined [mandate, holdover])) ∧
    (cell.fire { year := 1980, month := 1, day := 1 } constituentDesignated).1 =
      "constituent-chambers" ∧
    upperTerm { year := 1980, month := 1, day := 1 } constituentDesignated =
      some (some (.undetermined [mandate])) ∧
    (cell.fire { year := 1981, month := 6, day := 16 } constituentDeputation).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 1981, month := 6, day := 16 } constituentDesignated).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 29 December 1978 to 15 June 1981, under the Constitution: a Senator that an Autonomous
Community designates serves for the period of the designation, which the Statutes of Autonomy set
and the mirror does not hold, and a member of a Diputación Permanente serves on until the new
chambers, in each chamber. A designated Senator who sits on the Senate's has both. The seats are the
general answer's. -/
theorem every_class_has_its_branch_from_29_december_1978_to_15_june_1981 :
    (cell.fire { year := 1978, month := 12, day := 29 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 1978, month := 12, day := 29 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 1978, month := 12, day := 29 } designatedFacts = some deputies ∧
    (cell.fire { year := 1978, month := 12, day := 29 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [islandProvinces, statutes, inhabitants])) ∧
    (cell.fire { year := 1978, month := 12, day := 29 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 1978, month := 12, day := 29 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1978, month := 12, day := 29 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 1978, month := 12, day := 29 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 1981, month := 6, day := 15 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 1981, month := 6, day := 15 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1981, month := 6, day := 15 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 1981, month := 6, day := 15 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 1981, month := 6, day := 15 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 16 June 1981 to 23 February 1982, once the chambers that approved the Constitution can no
longer sit: the same classes, with the same answers. -/
theorem every_class_has_its_branch_from_16_june_1981_to_23_february_1982 :
    (cell.fire { year := 1981, month := 6, day := 16 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 1981, month := 6, day := 16 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 1981, month := 6, day := 16 } designatedFacts = some deputies ∧
    (cell.fire { year := 1981, month := 6, day := 16 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [islandProvinces, statutes, inhabitants])) ∧
    (cell.fire { year := 1981, month := 6, day := 16 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 1981, month := 6, day := 16 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1981, month := 6, day := 16 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 1981, month := 6, day := 16 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 1982, month := 2, day := 23 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 1982, month := 2, day := 23 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1982, month := 2, day := 23 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 1982, month := 2, day := 23 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 24 February 1982, when the Congress's Standing Orders keep the members of its Diputación
Permanente in office until the new chamber, to 20 June 1985: the same answers. -/
theorem every_class_has_its_branch_from_24_february_1982_to_20_june_1985 :
    (cell.fire { year := 1982, month := 2, day := 24 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 1982, month := 2, day := 24 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 1982, month := 2, day := 24 } designatedFacts = some deputies ∧
    (cell.fire { year := 1982, month := 2, day := 24 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [islandProvinces, statutes, inhabitants])) ∧
    (cell.fire { year := 1982, month := 2, day := 24 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 1982, month := 2, day := 24 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1982, month := 2, day := 24 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 1982, month := 2, day := 24 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 1985, month := 6, day := 20 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 1985, month := 6, day := 20 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1985, month := 6, day := 20 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 1985, month := 6, day := 20 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 1985, month := 6, day := 20 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 21 June 1985 to 9 May 1994, under the electoral law: the classes keep the 350 Deputies and
the Senate's seats of the general answer. -/
theorem every_class_has_its_branch_from_21_june_1985_to_9_may_1994 :
    (cell.fire { year := 1985, month := 6, day := 21 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 1985, month := 6, day := 21 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 1985, month := 6, day := 21 } designatedFacts = some deputies ∧
    (cell.fire { year := 1985, month := 6, day := 21 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [provinces, statutes, census])) ∧
    (cell.fire { year := 1985, month := 6, day := 21 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 1985, month := 6, day := 21 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1985, month := 6, day := 21 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 1985, month := 6, day := 21 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 1994, month := 5, day := 9 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 1994, month := 5, day := 9 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1994, month := 5, day := 9 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 1994, month := 5, day := 9 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 1994, month := 5, day := 9 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 10 May 1994 to 12 May 2008, under the Senate's Standing Orders of 1994, which speak of the
Senators designated for a period that is not the Senate's: the same answers. -/
theorem every_class_has_its_branch_from_10_may_1994_to_12_may_2008 :
    (cell.fire { year := 1994, month := 5, day := 10 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 1994, month := 5, day := 10 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 1994, month := 5, day := 10 } designatedFacts = some deputies ∧
    (cell.fire { year := 1994, month := 5, day := 10 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [provinces, statutes, census])) ∧
    (cell.fire { year := 1994, month := 5, day := 10 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 1994, month := 5, day := 10 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 1994, month := 5, day := 10 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 1994, month := 5, day := 10 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 2008, month := 5, day := 12 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 2008, month := 5, day := 12 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 2008, month := 5, day := 12 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 2008, month := 5, day := 12 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 2008, month := 5, day := 12 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- From 13 May 2008, under the wording of 2008 of the Senate's Standing Orders, which keeps the
substitutes of its Diputación Permanente in office with its members: the same answers. -/
theorem every_class_has_its_branch_from_13_may_2008 :
    (cell.fire { year := 2008, month := 5, day := 13 } designatedFacts).1 =
      "designated-senator" ∧
    upperTerm { year := 2008, month := 5, day := 13 } designatedFacts =
      some (some (.undetermined [designation])) ∧
    lowerTerm { year := 2008, month := 5, day := 13 } designatedFacts = some deputies ∧
    (cell.fire { year := 2008, month := 5, day := 13 } designatedFacts).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [provinces, statutes, census])) ∧
    (cell.fire { year := 2008, month := 5, day := 13 } deputationFacts).1 =
      "permanent-deputation" ∧
    lowerTerm { year := 2008, month := 5, day := 13 } deputationFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 2008, month := 5, day := 13 } deputationFacts =
      some (some (.undetermined [holdover])) ∧
    (cell.fire { year := 2008, month := 5, day := 13 } deputationFacts).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.fire { year := 2026, month := 6, day := 1 } bothFacts).1 = "designated-senator" ∧
    lowerTerm { year := 2026, month := 6, day := 1 } bothFacts =
      some (.undetermined [holdover]) ∧
    upperTerm { year := 2026, month := 6, day := 1 } bothFacts =
      some (some (.undetermined [designation, holdover])) ∧
    (cell.fire { year := 2026, month := 6, day := 1 } deputationFacts).1 =
      "permanent-deputation" ∧
    (cell.fire { year := 2026, month := 6, day := 1 } designatedFacts).1 =
      "designated-senator" := by
  and_intros <;> rfl

/-- A member of a Diputación Permanente leaves how long they serve to a person in each chamber, a
point that the standard answer does not have; a designated Senator's term is a gap. -/
theorem a_person_reads_the_holdover_and_the_statutes_the_designation :
    (cell.fire { year := 2026, month := 6, day := 1 } deputationFacts).1 =
      "permanent-deputation" ∧
    humanPoints (cell.fire { year := 2026, month := 6, day := 1 } deputationFacts).2 =
      [holdover, holdover] ∧
    (cell.fire { year := 2026, month := 6, day := 1 } designatedFacts).1 = "designated-senator" ∧
    humanPoints (cell.fire { year := 2026, month := 6, day := 1 } designatedFacts).2 = [] ∧
    isPartial (cell.fire { year := 2026, month := 6, day := 1 } designatedFacts).2 = true := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureStructure
