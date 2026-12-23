import OWL.World.ES.Cells.CivicConscription.Encoding

/-!
# Spain's conscription: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- On 1 January 2008, the day the Law 39/2007 came into force, the duty of men is suspended,
citing article 30.1 of the Constitution, article 29 a) of the Organic Law 5/2005 and articles
122.1, 123.2 and 136.1 of the Law 39/2007. -/
theorem men_suspended_from_2008 :
    (cell.standard { year := 2008, month := 1, day := 1 }).1 = "reservistas-obligatorios" ∧
    ((cell.standard { year := 2008, month := 1, day := 1 }).2.map (·.men)).value? =
      some (.determined .suspended [c30, d29, l122, l123, l136]) := by
  and_intros <;> rfl

/-- The duty of women is suspended too, on the same words: the law draws no line by sex. -/
theorem women_suspended_from_2008 :
    (cell.standard { year := 2008, month := 1, day := 1 }).1 = "reservistas-obligatorios" ∧
    ((cell.standard { year := 2008, month := 1, day := 1 }).2.map (·.women)).value? =
      some (.determined .suspended [c30, d29, l122, l123, l136]) := by
  and_intros <;> rfl

/-- The whole answer is determined, and rests on the same five provisions. -/
theorem answer_rests_on_five_provisions :
    (cell.standard { year := 2016, month := 6, day := 1 }).2 =
      .determined
        { men := .determined .suspended [c30, d29, l122, l123, l136]
          women := .determined .suspended [c30, d29, l122, l123, l136] }
        [c30, d29, l122, l123, l136] := by
  and_intros <;> rfl

/-- On 11 December 2026 the duty is still suspended, for men and for women alike. -/
theorem still_suspended_in_2026 :
    (cell.standard { year := 2026, month := 12, day := 11 }).1 = "reservistas-obligatorios" ∧
    ((cell.standard { year := 2026, month := 12, day := 11 }).2.map (·.men)).value? =
      some (.determined .suspended [c30, d29, l122, l123, l136]) ∧
    ((cell.standard { year := 2026, month := 12, day := 11 }).2.map (·.women)).value? =
      some (.determined .suspended [c30, d29, l122, l123, l136]) := by
  and_intros <;> rfl

/-- The day before the Law 39/2007 came into force is outside the cell. -/
theorem outside_before_2008 :
    (cell.standard { year := 2007, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- A suspended duty is not the same answer as no duty at all. -/
theorem suspended_is_not_voluntary :
    Same.same Duty.suspended Duty.voluntary = false := by
  and_intros <;> rfl

/-- On 1 January 2008, a person who reaches in the year an age outside nineteen to twenty-five is
outside the duty: service is voluntary for men and for women, citing articles 3.1 and 136.1 of the
Law 39/2007. -/
theorem voluntary_outside_the_ages_from_2008 :
    (cell.fire { year := 2008, month := 1, day := 1 } { outsideAges := true }).1 =
      "fuera-de-edad" ∧
    (cell.fire { year := 2008, month := 1, day := 1 } { outsideAges := true }).2 =
      .determined
        { men := .determined .voluntary [l3, l136]
          women := .determined .voluntary [l3, l136] }
        [l3, l136] := by
  and_intros <;> rfl

/-- In 2026 the same: outside the ages, service is voluntary; within them, the duty is
suspended. -/
theorem ages_decide_in_2026 :
    (cell.fire { year := 2026, month := 12, day := 11 } { outsideAges := true }).1 =
      "fuera-de-edad" ∧
    ((cell.fire { year := 2026, month := 12, day := 11 } { outsideAges := true }).2.map
      (·.women)).value? = some (.determined .voluntary [l3, l136]) ∧
    (cell.fire { year := 2026, month := 12, day := 11 } { outsideAges := false }).1 =
      "reservistas-obligatorios" := by
  and_intros <;> rfl

/-- The day before the Law 39/2007 came into force is outside the cell for this person too. -/
theorem outside_the_ages_before_2008 :
    (cell.fire { year := 2007, month := 12, day := 31 } { outsideAges := true }).1 =
      "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicConscription
