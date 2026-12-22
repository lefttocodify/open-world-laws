import OWL.World.ZZ.Cells.CivicConscription.Encoding

/-!
# Zedland's conscription: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- A day in 2010. -/
def day2010 : Date := { year := 2010, month := 3, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- What men owed until 2014: 12 months from 19, with ministers of religion and conscientious
objectors excused. -/
def menUntil2014 : Duty :=
  .compulsory (.determined { count := 12, unit := .month } [s2])
    (.determined { years := 19 } [s2])
    (.determined [.clergy, .objectors] [s3clergy, s3objectors])

/-- In 2010 men must serve, as section 2 says. -/
theorem men_served_in_2010 :
    ((cell.standard day2010).2.map (·.men)).value? =
      some (.determined menUntil2014 [s2, s3clergy, s3objectors]) := by
  and_intros <;> rfl

/-- The groups excused are a set: listing them the other way round means the same. -/
theorem exemptions_in_any_order :
    Same.same menUntil2014
      (.compulsory (.determined { count := 12, unit := .month } [s2])
        (.determined { years := 19 } [s2])
        (.determined [.objectors, .clergy] [s3objectors])) = true := by
  and_intros <;> rfl

/-- From 2015 the duty is suspended, as section 4 says. -/
theorem suspended_since_2015 :
    (cell.standard { year := 2015, month := 1, day := 1 }).1 = "call-up-suspended" ∧
    ((cell.standard day2026).2.map (·.men)).value? = some (.determined .suspended [s2, s4]) := by
  and_intros <;> rfl

/-- Women have never had a duty to serve. -/
theorem women_never_called_up :
    ((cell.standard day2010).2.map (·.women)).value? = some (.determined .voluntary [s2]) ∧
    ((cell.standard day2026).2.map (·.women)).value? = some (.determined .voluntary [s2]) := by
  and_intros <;> rfl

/-- A suspended duty is not the same answer as a voluntary one, nor as the duty of 2010. -/
theorem suspended_is_neither_voluntary_nor_compulsory :
    Same.same (Duty.suspended) (Duty.voluntary) = false ∧
    Same.same (Duty.suspended) menUntil2014 = false := by
  and_intros <;> rfl

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 1990, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicConscription
