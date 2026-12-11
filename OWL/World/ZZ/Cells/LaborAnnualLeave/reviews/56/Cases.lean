import OWL.World.ZZ.Cells.LaborAnnualLeave.Encoding

/-!
# Zedland's annual leave: the cases of review 56

The cases of a trial of the verdict's mutants job, each a theorem that the kernel checks. They
were written from sections 3 and 4 of the Working Time Act after the cell had been read, so they
are not blind, and none of them sits on the Act's first day. Zedland and its law are invented.
-/

namespace OWL.World.ZZ.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- In 2015 the standard worker is entitled to 25 working days of a five-day week. -/
theorem standard_worker_in_2015 :
    (cell.answer { year := 2015, month := 6, day := 1 } standardWorker).value? =
      some { leave := { count := 25, unit := .workingDay 5 } } := by
  decide +kernel

/-- In 2020 a worker of 17 is under 18, and is entitled to 30 working days. -/
theorem worker_of_17_in_2020 :
    (cell.answer { year := 2020, month := 2, day := 10 }
      { age := 17, daysPerWeek := 5, yearsOfService := 1 }).value? =
      some { leave := { count := 30, unit := .workingDay 5 } } := by
  decide +kernel

/-- In 2020 a worker of 18 is no longer under 18, and is entitled to 25 working days. -/
theorem worker_of_18_in_2020 :
    (cell.answer { year := 2020, month := 2, day := 10 }
      { age := 18, daysPerWeek := 5, yearsOfService := 1 }).value? =
      some { leave := { count := 25, unit := .workingDay 5 } } := by
  decide +kernel

/-- In 2030 a worker of 16 is entitled to 30 working days. -/
theorem worker_of_16_in_2030 :
    (cell.answer { year := 2030, month := 9, day := 1 }
      { age := 16, daysPerWeek := 5, yearsOfService := 1 }).value? =
      some { leave := { count := 30, unit := .workingDay 5 } } := by
  decide +kernel

/-- In 2026 a worker of 64 is entitled to 25 working days. -/
theorem worker_of_64_in_2026 :
    (cell.answer { year := 2026, month := 11, day := 30 }
      { age := 64, daysPerWeek := 5, yearsOfService := 1 }).value? =
      some { leave := { count := 25, unit := .workingDay 5 } } := by
  decide +kernel

/-- The Act's working days are the five from Monday to Friday, so a worker who works six days a
week is entitled to 25 working days of a five-day week. -/
theorem six_days_a_week_in_2026 :
    (cell.answer { year := 2026, month := 5, day := 4 }
      { age := 30, daysPerWeek := 6, yearsOfService := 1 }).value? =
      some { leave := { count := 25, unit := .workingDay 5 } } := by
  decide +kernel

/-- The Act gives no more leave for longer service: after 20 years, 25 working days. -/
theorem twenty_years_of_service :
    (cell.answer { year := 2026, month := 5, day := 4 }
      { age := 45, daysPerWeek := 5, yearsOfService := 20 }).value? =
      some { leave := { count := 25, unit := .workingDay 5 } } := by
  decide +kernel

/-- Before the Act, at the end of 2010, the cell gives no amount of leave. -/
theorem no_leave_before_the_act :
    (cell.answer { year := 2010, month := 12, day := 31 } standardWorker).value? = none := by
  decide +kernel

end OWL.World.ZZ.Cells.LaborAnnualLeave
