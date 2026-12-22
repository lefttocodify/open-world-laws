import OWL.World.ES.Cells.GovLegislatureDissolution.Encoding

/-!
# Spain's dissolution of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- A day in 2026, after the newest wording of the Constitution that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- Three ways, written out: the King's decree on the President's proposal, made at discretion
after the Council of Ministers deliberates; the King's dissolution after a failed investiture;
and the King's dissolution once each chamber approves a revision's principle by two thirds of all
its members. -/
theorem three_ways :
    ((cell.standard day2026).2.value?.map (·.ways.value?)) =
      some (some
        [ { ground := .discretion
            steps :=
              [.consultation .cabinet, .initiative [.actor .headOfGovernment],
                .decision .headOfState] },
          { ground := .stated
            steps := [.decision .headOfState] },
          { ground := .stated
            steps :=
              [.vote .lowerChamber
                  [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
                .vote .upperChamber
                  [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
                .decision .headOfState] } ]) := by
  and_intros <;> rfl

/-- Until 17 December 1997, three bars: a pending motion of censure, a year since the last
dissolution, and a state of alarm, exception or siege. -/
theorem three_bars :
    ((cell.standard { year := 1997, month := 12, day := 17 }).2.value?.map (·.bars.value?)) =
      some (some
        [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency]) := by
  and_intros <;> rfl

/-- From 18 December 1997, a fourth bar: an acting President of the Government may not propose a
dissolution. -/
theorem four_bars :
    ((cell.standard day2026).2.value?.map (·.bars.value?)) =
      some (some
        [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency,
          .other "Presidente del Gobierno en funciones"]) := by
  and_intros <;> rfl

/-- From 24 February 1982 the ways cite article 147.2 of the Congress's Standing Orders, and the
day before they do not. -/
theorem the_congress_standing_orders_from_24_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "congress" ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).2.value?.map (·.ways) =
      some (.determined threeWays [a115, a99, a168, rc147, a62]) ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2.value?.map (·.ways) =
      some (.determined threeWays [a115, a99, a168, a62]) := by
  and_intros <;> rfl

/-- From 10 May 1994 the ways cite article 158.3 of the Senate's Standing Orders as well, and the
day before they do not. -/
theorem the_senate_standing_orders_from_10_may_1994 :
    (cell.standard { year := 1994, month := 5, day := 10 }).1 = "congress" ∧
    (cell.standard { year := 1994, month := 5, day := 10 }).2.value?.map (·.ways) =
      some (.determined threeWays [a115, a99, a168, rc147, rs158, a62]) ∧
    (cell.standard { year := 1994, month := 5, day := 9 }).2.value?.map (·.ways) =
      some (.determined threeWays [a115, a99, a168, rc147, a62]) := by
  and_intros <;> rfl

/-- From 18 December 1997 the bars cite article 21.4 a) of the Act on the Government, and the day
before there are three, citing the Constitution alone. -/
theorem the_act_on_the_government_from_18_december_1997 :
    (cell.standard { year := 1997, month := 12, day := 18 }).1 = "congress" ∧
    (cell.standard { year := 1997, month := 12, day := 18 }).2.value?.map (·.bars) =
      some (.determined
        [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency,
          .other "Presidente del Gobierno en funciones"]
        [a115motion, a115year, a116, gov21]) ∧
    (cell.standard { year := 1997, month := 12, day := 17 }).2.value?.map (·.bars) =
      some (.determined
        [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency]
        [a115motion, a115year, a116]) := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "congress" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureDissolution
