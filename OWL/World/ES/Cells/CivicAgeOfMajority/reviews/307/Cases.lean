import OWL.World.ES.Cells.CivicAgeOfMajority.Encoding

/-!
# Spain's age of majority: the cases of review 307

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- 16 November 1978, the day before article 320 of the Civil Code gave eighteen. -/
def r307_eve : Date := { year := 1978, month := 11, day := 16 }

/-- 17 November 1978, the first day of eighteen in article 320 of the Civil Code. -/
def r307_first : Date := { year := 1978, month := 11, day := 17 }

/-- 28 December 1978, the day before the Constitution came into force. -/
def r307_eveOfConstitution : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the Constitution. -/
def r307_constitution : Date := { year := 1978, month := 12, day := 29 }

/-- 7 June 1981, the last day of the age in article 320. -/
def r307_last320 : Date := { year := 1981, month := 6, day := 7 }

/-- 8 June 1981, the first day of the age in article 315. -/
def r307_first315 : Date := { year := 1981, month := 6, day := 8 }

/-- 2 September 2021, the last day of the age in article 315. -/
def r307_last315 : Date := { year := 2021, month := 9, day := 2 }

/-- 3 September 2021, the first day of the age in article 240. -/
def r307_first240 : Date := { year := 2021, month := 9, day := 3 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r307_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The day before is outside the cell. -/
theorem r307_eve_is_outside :
    (cell.standard r307_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 320 as worded on 17 November 1978: «La mayor edad empieza a los dieciocho años
cumplidos.» -/
theorem r307_eighteen_on_the_first_day :
    (cell.standard r307_first).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The day before the Constitution the age is that of article 320. -/
theorem r307_eighteen_before_the_constitution :
    (cell.standard r307_eveOfConstitution).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- Article 12 of the Constitution: «Los españoles son mayores de edad a los dieciocho años.» -/
theorem r307_eighteen_from_the_constitution :
    (cell.standard r307_constitution).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The last day of article 320 as the article that gives the age. -/
theorem r307_eighteen_on_the_last_day_of_320 :
    (cell.standard r307_last320).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- From 8 June 1981 article 315 gives the same age. -/
theorem r307_eighteen_when_315_takes_it :
    (cell.standard r307_first315).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The last day of article 315. -/
theorem r307_eighteen_on_the_last_day_of_315 :
    (cell.standard r307_last315).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- From 3 September 2021 article 240 gives the same age. -/
theorem r307_eighteen_when_240_takes_it :
    (cell.standard r307_first240).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- In 2026 the age is eighteen. -/
theorem r307_eighteen_in_2026 :
    (cell.standard r307_in2026).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- Article 9.1 of the Civil Code sends a foreigner to the law of their nationality, which the
question does not give. -/
theorem r307_foreigner_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .foreigner }).2.value? = none := by
  and_intros <;> rfl

/-- The same rule held on the first day, in the wording of 1974. -/
theorem r307_foreigner_not_answered_on_the_first_day :
    (cell.fire r307_first { standing := .foreigner }).2.value? = none := by
  and_intros <;> rfl

/-- Article 9.10 sends a person with no nationality to the law of the place where they live. -/
theorem r307_stateless_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .stateless }).2.value? = none := by
  and_intros <;> rfl

/-- Article 9.9 sends a person with several nationalities, none Spanish, to article 9.10. -/
theorem r307_several_nationalities_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .several }).2.value? = none := by
  and_intros <;> rfl

/-- Article 9.9 sends a case of dual nationality that Spanish law provides for to the treaties, then
to the last habitual residence. -/
theorem r307_dual_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .dual }).2.value? = none := by
  and_intros <;> rfl

/-- Article 9.1, second paragraph: a majority reached under the earlier personal law is kept, and
that law gives its age. -/
theorem r307_changed_law_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .changed }).2.value? = none := by
  and_intros <;> rfl

/-- The second additional provision of the Constitution keeps the situations that foral laws protect
in private law, and the mirror holds none of those laws. -/
theorem r307_foral_not_answered_in_2026 :
    (cell.fire r307_in2026 { standing := .foral }).2.value? = none := by
  and_intros <;> rfl

/-- Before the Constitution, article 13.2 of the Civil Code already gave way to the foral laws. -/
theorem r307_foral_not_answered_before_the_constitution :
    (cell.fire r307_eveOfConstitution { standing := .foral }).2.value? = none := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicAgeOfMajority
