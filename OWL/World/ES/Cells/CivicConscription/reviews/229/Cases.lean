import OWL.World.ES.Cells.CivicConscription.Encoding

/-!
# Spain's conscription: the cases of review 229

Each case is a theorem that the kernel checks. The first ten were written from the text before the
cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading "After the
amendment" were written once the encoding, amended by pull request 329, had been read.
-/

namespace OWL.World.ES.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- 31 December 2007, the day before the Law 39/2007 came into force. -/
def r229_eve : Date := { year := 2007, month := 12, day := 31 }

/-- 1 January 2008, the day the Law 39/2007 came into force, by its twelfth final provision. -/
def r229_first : Date := { year := 2008, month := 1, day := 1 }

/-- 30 June 2009, the last day on which anyone was a temporary reservist. -/
def r229_lastTemporary : Date := { year := 2009, month := 6, day := 30 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r229_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The day before the Law 39/2007 came into force is before the cell's first day. -/
theorem r229_eve_is_outside :
    (cell.standard r229_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day the law keeps a duty to serve, as compulsory reservist, and calls no man up
until the Congress authorises it and the Government declares it: articles 122, 123.2 and 136. -/
theorem r229_men_on_the_first_day :
    ((cell.standard r229_first).2.bind (·.men)).value? = some .suspended := by
  and_intros <;> rfl

/-- On the first day the same holds of women: article 122.1 speaks of «los españoles». -/
theorem r229_women_on_the_first_day :
    ((cell.standard r229_first).2.bind (·.women)).value? = some .suspended := by
  and_intros <;> rfl

/-- The end of the temporary reservists, on 30 June 2009, does not change the duty of men. -/
theorem r229_men_when_temporary_reservists_end :
    ((cell.standard r229_lastTemporary).2.bind (·.men)).value? = some .suspended := by
  and_intros <;> rfl

/-- The end of the temporary reservists does not change the duty of women. -/
theorem r229_women_when_temporary_reservists_end :
    ((cell.standard r229_lastTemporary).2.bind (·.women)).value? = some .suspended := by
  and_intros <;> rfl

/-- In 2026 no man is called up, and the duty is kept. -/
theorem r229_men_in_2026 :
    ((cell.standard r229_in2026).2.bind (·.men)).value? = some .suspended := by
  and_intros <;> rfl

/-- In 2026 no woman is called up, and the duty is kept. -/
theorem r229_women_in_2026 :
    ((cell.standard r229_in2026).2.bind (·.women)).value? = some .suspended := by
  and_intros <;> rfl

/-- In 2026 the law asks the same of men and of women. -/
theorem r229_same_for_both_in_2026 :
    Same.same ((cell.standard r229_in2026).2.bind (·.men))
      ((cell.standard r229_in2026).2.bind (·.women)) = true := by
  and_intros <;> rfl

/-- On the first day the answer leaves nothing open. -/
theorem r229_nothing_open_on_the_first_day :
    isPartial (cell.standard r229_first).2 = false := by
  and_intros <;> rfl

/-- In 2026 the answer leaves nothing open. -/
theorem r229_nothing_open_in_2026 :
    isPartial (cell.standard r229_in2026).2 = false := by
  and_intros <;> rfl

/-! ## After the amendment

These cases were written after the encoding, amended by pull request 329, had been read. -/

/-- A person who reaches in the year an age outside nineteen to twenty-five. -/
def r229_outside : Local := { outsideAges := true }

/-- A person who reaches in the year an age from nineteen to twenty-five. -/
def r229_within : Local := { outsideAges := false }

/-- No declaration can reach a person outside the ages of article 136.1, so on the first day service
is voluntary for them, man or woman: article 3.1. -/
theorem r229_outside_the_ages_on_the_first_day :
    ((cell.fire r229_first r229_outside).2.bind (·.men)).value? = some .voluntary ∧
    ((cell.fire r229_first r229_outside).2.bind (·.women)).value? = some .voluntary := by
  and_intros <;> rfl

/-- The same when the temporary reservists end. -/
theorem r229_outside_the_ages_when_temporary_reservists_end :
    ((cell.fire r229_lastTemporary r229_outside).2.bind (·.men)).value? = some .voluntary ∧
    ((cell.fire r229_lastTemporary r229_outside).2.bind (·.women)).value? = some .voluntary := by
  and_intros <;> rfl

/-- The same in 2026, with nothing left open. -/
theorem r229_outside_the_ages_in_2026 :
    ((cell.fire r229_in2026 r229_outside).2.bind (·.men)).value? = some .voluntary ∧
    ((cell.fire r229_in2026 r229_outside).2.bind (·.women)).value? = some .voluntary ∧
    isPartial (cell.fire r229_in2026 r229_outside).2 = false := by
  and_intros <;> rfl

/-- Within the ages the duty is kept and no one is called up, on the first day and in 2026. -/
theorem r229_within_the_ages :
    ((cell.fire r229_first r229_within).2.bind (·.men)).value? = some .suspended ∧
    ((cell.fire r229_first r229_within).2.bind (·.women)).value? = some .suspended ∧
    ((cell.fire r229_in2026 r229_within).2.bind (·.men)).value? = some .suspended ∧
    ((cell.fire r229_in2026 r229_within).2.bind (·.women)).value? = some .suspended := by
  and_intros <;> rfl

/-- The day before the Law 39/2007 came into force, the cell does not answer for them either. -/
theorem r229_outside_the_ages_on_the_eve :
    (cell.fire r229_eve r229_outside).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicConscription
