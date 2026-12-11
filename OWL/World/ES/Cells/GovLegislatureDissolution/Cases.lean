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
  decide +kernel

/-- Three bars: a pending motion of censure, a year since the last dissolution, and a state of
alarm, exception or siege. -/
theorem three_bars :
    ((cell.standard day2026).2.value?.map (·.bars.value?)) =
      some (some
        [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency]) := by
  decide +kernel

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  decide +kernel

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "congress" := by
  decide

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  decide +kernel

end OWL.World.ES.Cells.GovLegislatureDissolution
