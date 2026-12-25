import OWL.World.CU.Cells.GovLegislatureSelection.Encoding

/-!
# Cuba's selection of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- The first day of Ley 72/1992, and of the cell. -/
def first : Date := { year := 1992, month := 11, day := 2 }

/-- The first day of the Assembly's rules of 1996, which change nothing. -/
def rules : Date := { year := 1996, month := 12, day := 27 }

/-- The last day before Ley 110/2010. -/
def before2010 : Date := { year := 2010, month := 9, day := 1 }

/-- The first day of Ley 110/2010. -/
def map : Date := { year := 2010, month := 9, day := 2 }

/-- The last day before the Constitution of 2019. -/
def before2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def constitution : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 72/1992. -/
def eve : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127/2019. -/
def law : Date := { year := 2019, month := 7, day := 13 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The seats of the Assembly, for the facts on a day. -/
def lower : Date → Local → Option (Option (List Seats)) :=
  fun d l => (cell.fire d l).2.value?.map (·.lower.value?)

/-- Under Ley 72/1992 the voters elect every deputy, and the number turns on the municipalities and
their inhabitants. From 2 September 2010 Ley 110/2010 gives how many municipalities there are, and
those of ten provinces are still missing. -/
theorem the_voters_elect_the_deputies_under_ley_72 :
    (cell.standard first).1 = "asamblea-nacional" ∧
    (cell.standard first).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions, population], selection := .direct }]
        [k71, e14, e14voters]) ∧
    (cell.standard rules).2 = (cell.standard first).2 ∧
    (cell.standard before2010).2 = (cell.standard first).2 ∧
    (cell.standard map).1 = "asamblea-nacional" ∧
    (cell.standard map).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions2010, fullEffect, population], selection := .direct }]
        [k71, e14, e14voters, n1, nt1]) ∧
    (cell.standard before2019).2 = (cell.standard map).2 ∧
    (cell.standard constitution).1 = "asamblea-nacional" ∧
    (cell.standard constitution).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions2010, fullEffect, population], selection := .direct }]
        [c104, c209, e14, e14voters, n1, nt1]) ∧
    (cell.standard eve).2 = (cell.standard constitution).2 := by
  and_intros <;> rfl

/-- Under Ley 127/2019 the voters still elect every deputy, and the count is that law's. -/
theorem the_voters_elect_the_deputies_under_ley_127 :
    (cell.standard law).1 = "asamblea-nacional" ∧
    (cell.standard law).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [municipalities, fullEffect, inhabitants], selection := .direct }]
        [c104, c209, l21, l21two, l21voters, n1, nt1]) ∧
    (cell.standard day2026).2 = (cell.standard law).2 := by
  and_intros <;> rfl

/-- No day has an upper chamber: article 70 of the Constitution of 1976, as printed since 1992, and
then article 103 of the Constitution of 2019 give the Assembly alone the power to make laws. -/
theorem the_upper_chamber :
    (cell.standard first).2.value?.map (·.upper) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [k70, k71]) ∧
    (cell.standard map).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) ∧
    (cell.standard before2019).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) ∧
    (cell.standard constitution).2.value?.map (·.upper) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    (cell.standard day2026).2.value?.map (·.upper) =
      (cell.standard constitution).2.value?.map (·.upper) := by
  and_intros <;> rfl

/-- What stands in the way of the standard answer in each version. No point is left to a person. -/
theorem the_blockers_of_the_standard_answer :
    blockersOf (cell.standard first).2 = [divisions, population] ∧
    blockersOf (cell.standard before2010).2 = [divisions, population] ∧
    blockersOf (cell.standard map).2 = [divisions2010, fullEffect, population] ∧
    blockersOf (cell.standard eve).2 = [divisions2010, fullEffect, population] ∧
    blockersOf (cell.standard law).2 = [municipalities, fullEffect, inhabitants] ∧
    humanPoints (cell.standard first).2 = [] ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before Ley 72/1992 came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 11, day := 1 }).2 = true := by
  and_intros <;> rfl

/-- The constitutional reform of 18 July 2025 changes article 127 alone, and Ley 131/2019, from 16
January 2020, repeats article 104: the answer is the same on each side of both days. -/
theorem two_later_laws_change_nothing :
    (cell.standard { year := 2020, month := 1, day := 15 }).2 =
      (cell.standard { year := 2020, month := 1, day := 16 }).2 ∧
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

/-- A vacant seat that the municipal assembly fills as an electoral college, under Ley 72/1992: the
seats the voters filled, and those the college did. -/
theorem a_vacant_seat_under_ley_72 :
    (cell.fire first { assembly := .ordinary, college := true }).1 = "vacant-seat" ∧
    lower first { assembly := .ordinary, college := true } =
      some (some
        [{ seats := .undetermined [divisions, population, filled], selection := .direct },
          { seats := .undetermined [filled], selection := .indirect .electoralCollege }]) ∧
    (cell.fire before2010 { assembly := .ordinary, college := true }).2 =
      (cell.fire first { assembly := .ordinary, college := true }).2 ∧
    (cell.fire map { assembly := .ordinary, college := true }).1 = "vacant-seat" ∧
    lower map { assembly := .ordinary, college := true } =
      some (some
        [{ seats := .undetermined [divisions2010, fullEffect, population, filled]
           selection := .direct },
          { seats := .undetermined [filled], selection := .indirect .electoralCollege }]) ∧
    (cell.fire eve { assembly := .ordinary, college := true }).1 = "vacant-seat" ∧
    lower eve { assembly := .ordinary, college := true } =
      some (some
        [{ seats := .undetermined [divisions2010, fullEffect, population, filled]
           selection := .direct },
          { seats := .undetermined [filled], selection := .indirect .electoralCollege }]) := by
  and_intros <;> rfl

/-- The same under Ley 127/2019, with that law's count. -/
theorem a_vacant_seat_under_ley_127 :
    (cell.fire law { assembly := .ordinary, college := true }).1 = "vacant-seat" ∧
    lower law { assembly := .ordinary, college := true } =
      some (some
        [{ seats := .undetermined [municipalities, fullEffect, inhabitants, filled]
           selection := .direct },
          { seats := .undetermined [filled], selection := .indirect .electoralCollege }]) ∧
    (cell.fire day2026 { assembly := .ordinary, college := true }).2 =
      (cell.fire law { assembly := .ordinary, college := true }).2 := by
  and_intros <;> rfl

/-- The deputies in office when Ley 72/1992 came into force: the municipal assemblies elected them
under Ley 37/1982, and their number turns on the municipalities and the inhabitants of that time.
There was no other chamber. -/
theorem the_deputies_in_office_in_1992 :
    cell.fire first { assembly := .sitting, college := false } =
      ("deputies-in-office",
        .determined
          { lower := .determined
              [{ seats := .undetermined [divisions1982, population1982]
                 selection := .indirect (.other "Asamblea Municipal") }]
              [et2, efinal, p11, p120, p134, p159]
            upper := .notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
              legislative power, and has a single chamber, made up of deputies." [k70, k71] }
          [et2, efinal, p11, p120, p134, p159, k70, k71, k136, e153]) ∧
    blockersOf (cell.fire first { assembly := .sitting, college := false }).2 =
      [divisions1982, population1982] ∧
    cell.fire before2010 { assembly := .sitting, college := false } =
      cell.fire first { assembly := .sitting, college := false } ∧
    (cell.fire map { assembly := .sitting, college := false }).1 = "deputies-in-office" ∧
    cell.fire before2019 { assembly := .sitting, college := false } =
      cell.fire first { assembly := .sitting, college := false } := by
  and_intros <;> rfl

/-- A seat among those deputies that fell vacant from 2 November 1992: the municipal assembly, as an
electoral college, fills it under article 153 of Ley 72/1992, and the other seats keep their
answer. -/
theorem a_vacant_seat_among_the_deputies_of_1992 :
    (cell.fire first { assembly := .sitting, college := true }).1 = "deputies-in-office" ∧
    (cell.fire first { assembly := .sitting, college := true }).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions1982, population1982, filled1992]
           selection := .indirect (.other "Asamblea Municipal") },
          { seats := .undetermined [filled1992], selection := .indirect .electoralCollege }]
        [et2, efinal, p11, p120, p134, p159, k136, e153]) ∧
    cell.fire before2019 { assembly := .sitting, college := true } =
      cell.fire first { assembly := .sitting, college := true } := by
  and_intros <;> rfl

/-- An Assembly that the voters elected, in which a municipal assembly recalled a deputy and elected
another by article 159 of Ley 37/1982: whether it could is left to a person. A seat that a college
filled besides adds its own fact. There was no other chamber. -/
theorem a_successor_of_a_recalled_deputy :
    (cell.fire first { assembly := .recalled, college := false }).1 = "recalled-deputy" ∧
    blockersOf (cell.fire first { assembly := .recalled, college := false }).2 =
      [successor, divisions, population] ∧
    (cell.fire first { assembly := .recalled, college := false }).2.value?.map (·.upper) =
      (cell.standard first).2.value?.map (·.upper) ∧
    (cell.fire first { assembly := .recalled, college := true }).1 = "recalled-deputy" ∧
    blockersOf (cell.fire first { assembly := .recalled, college := true }).2 =
      [successor, divisions, population, filled] ∧
    (cell.fire map { assembly := .recalled, college := false }).1 = "recalled-deputy" ∧
    blockersOf (cell.fire map { assembly := .recalled, college := false }).2 =
      [successor, divisions2010, fullEffect, population] ∧
    blockersOf (cell.fire before2019 { assembly := .recalled, college := true }).2 =
      [successor, divisions2010, fullEffect, population, filled] := by
  and_intros <;> rfl

/-- The IX Legislatura has the standard answer until 12 July 2019. From 13 July 2019 its deputies
are still those the voters elected, and their number is still that of Ley 72/1992. -/
theorem the_ninth_legislature :
    cell.fire constitution { assembly := .ninth, college := false } =
      cell.standard constitution ∧
    cell.fire eve { assembly := .ninth, college := false } = cell.standard eve ∧
    (cell.fire law { assembly := .ninth, college := false }).1 = "ninth-legislature" ∧
    (cell.fire law { assembly := .ninth, college := false }).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions2010, fullEffect, population], selection := .direct }]
        [c104, special, e14, n1, nt1]) := by
  and_intros <;> rfl

/-- A vacant seat of the IX Legislatura that the municipal delegates fill: `vacant-seat` until 12
July 2019, and then the branch of the IX Legislatura, with the college's seats. From that day it
cites both laws, since the seat may have been filled under either. -/
theorem a_vacant_seat_in_the_ninth_legislature :
    (cell.fire eve { assembly := .ninth, college := true }).1 = "vacant-seat" ∧
    (cell.fire law { assembly := .ninth, college := true }).1 = "ninth-legislature" ∧
    (cell.fire law { assembly := .ninth, college := true }).2.value?.map (·.lower) =
      some (.determined
        [{ seats := .undetermined [divisions2010, fullEffect, population, filled]
           selection := .direct },
          { seats := .undetermined [filled], selection := .indirect .electoralCollege }]
        [c104, special, c210, e14, e125, e153, l232, n1, nt1]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureSelection
