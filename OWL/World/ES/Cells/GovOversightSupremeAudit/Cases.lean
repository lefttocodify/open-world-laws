import OWL.World.ES.Cells.GovOversightSupremeAudit.Encoding

/-!
# Spain's supreme audit body: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the Organic Law of the Tribunal, the President rests on the earlier law, which the
mirror does not hold: on the Constitution's first day and on 9 June 1982. -/
theorem the_earlier_law_is_a_gap_until_9_june_1982 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "tribunal-de-cuentas" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
        (·.appointment.appoint) = some (.undetermined [law1953]) ∧
    (cell.standard { year := 1982, month := 6, day := 9 }).2.value?.map
        (·.appointment.nominate) = some (.undetermined [law1953]) ∧
    (cell.standard { year := 1982, month := 6, day := 9 }).2.value?.map
        (·.appointment.term) = some (.undetermined [law1953]) ∧
    (cell.standard { year := 1982, month := 6, day := 9 }).2.value?.map
        (·.appointment.remove) = some (.undetermined [law1953]) ∧
    isPartial (cell.standard { year := 1982, month := 6, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- Under the Constitution alone, the Tribunal reports to the Cortes Generales. -/
theorem the_constitution_has_it_report_to_the_cortes :
    (cell.standard { year := 1980, month := 1, day := 1 }).1 = "tribunal-de-cuentas" ∧
    (cell.standard { year := 1980, month := 1, day := 1 }).2.value?.map
        (·.reports.value?) = some (some [.legislature]) := by
  and_intros <;> rfl

/-- From 10 June 1982 the Tribunal in plenary proposes the President, by a majority of those
attending with two thirds of its members present, and the King appoints. -/
theorem the_plenary_proposes_and_the_king_appoints_from_10_june_1982 :
    (cell.standard { year := 1982, month := 6, day := 10 }).1 = "tribunal-de-cuentas" ∧
    (cell.standard { year := 1982, month := 6, day := 10 }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some
        [.vote .auditBody
          [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
          [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
         .decision .headOfState]) ∧
    (cell.standard { year := 1982, month := 6, day := 10 }).2.value?.map
        (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 10 June 1982 the President serves three years. Who puts a name forward, and how a
President is removed, still rest on the earlier law. -/
theorem three_years_from_10_june_1982 :
    (cell.standard { year := 1982, month := 6, day := 10 }).2.value?.map
        (·.appointment.term.value?) =
      some (some { term := some { count := 3, unit := .year } }) ∧
    (cell.standard { year := 1988, month := 4, day := 26 }).2.value?.map
        (·.appointment.term.value?) =
      some (some { term := some { count := 3, unit := .year } }) ∧
    (cell.standard { year := 1988, month := 4, day := 26 }).2.value?.map
        (·.appointment.nominate) = some (.undetermined [law1953]) ∧
    (cell.standard { year := 1988, month := 4, day := 26 }).2.value?.map
        (·.appointment.remove) = some (.undetermined [law1953]) := by
  and_intros <;> rfl

/-- From 10 June 1982 the Tribunal reports to the Cortes Generales, to the regions' assemblies
and to the Government. -/
theorem reports_to_the_cortes_the_regions_and_the_government_from_10_june_1982 :
    (cell.standard { year := 1982, month := 6, day := 10 }).2.value?.map
        (·.reports.value?) = some (some [.legislature, .regions, .cabinet]) ∧
    (cell.standard { year := 1988, month := 4, day := 26 }).2.value?.map
        (·.reports.value?) = some (some [.legislature, .regions, .cabinet]) := by
  and_intros <;> rfl

/-- From 27 April 1988 the Consejeros elect the President, by an absolute majority of them with
two thirds of them present, and the King appoints. No text says who puts candidates forward. -/
theorem the_consejeros_elect_and_the_king_appoints_from_27_april_1988 :
    (cell.standard { year := 1988, month := 4, day := 27 }).1 = "tribunal-de-cuentas" ∧
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some
        [.vote .auditBody
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]
          [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
         .decision .headOfState]) ∧
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.appointment.nominate) = some (.noRule searches [o29, f21elect]) ∧
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 27 April 1988 the President serves three years, and leaves at the latest when the
Tribunal is renewed. -/
theorem three_years_ending_with_the_renewal_from_27_april_1988 :
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.appointment.term.value?) =
      some (some { term := some { count := 3, unit := .year }, endsWith := some .auditBody }) := by
  and_intros <;> rfl

/-- From 27 April 1988 who removes the President turns on which chamber designated them, a fact
the question does not give, and, for incapacity or incompatibility, on a reading left to a
person. -/
theorem removal_turns_on_the_chamber_and_on_a_reading_from_27_april_1988 :
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.appointment.remove) = some (.undetermined [chamber, incapacity]) ∧
    isPartial (cell.standard { year := 1988, month := 4, day := 27 }).2 = true ∧
    humanPoints (cell.standard { year := 1988, month := 4, day := 27 }).2 = [incapacity] := by
  and_intros <;> rfl

/-- From 27 April 1988 the Tribunal reports to the local councils' plenaries too. -/
theorem reports_reach_the_local_councils_from_27_april_1988 :
    (cell.standard { year := 1988, month := 4, day := 27 }).2.value?.map
        (·.reports.value?) =
      some (some
        [.legislature, .regions, .cabinet, .other "Plenos de las Corporaciones Locales"]) := by
  and_intros <;> rfl

/-- In 2026 the answer is that of 27 April 1988. -/
theorem same_in_2026 :
    (cell.standard day2026).1 = "tribunal-de-cuentas" ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some
        [.vote .auditBody
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]
          [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
         .decision .headOfState]) ∧
    (cell.standard day2026).2.value?.map (·.appointment.remove) =
      some (.undetermined [chamber, incapacity]) ∧
    (cell.standard day2026).2.value?.map (·.reports.value?) =
      some (some
        [.legislature, .regions, .cabinet, .other "Plenos de las Corporaciones Locales"]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOversightSupremeAudit
