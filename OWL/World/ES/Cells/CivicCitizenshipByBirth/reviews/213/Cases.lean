import OWL.World.ES.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Spain's citizenship by birth: the cases of review 213

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r213_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r213_first : Date := { year := 1978, month := 12, day := 29 }

/-- 18 August 1982, the last day of article 17 of the Civil Code as worded in 1954. -/
def r213_last1954 : Date := { year := 1982, month := 8, day := 18 }

/-- 19 August 1982, the first day of article 17 as worded in 1982. -/
def r213_first1982 : Date := { year := 1982, month := 8, day := 19 }

/-- 6 January 1991, the last day of article 17 as worded in 1982. -/
def r213_last1982 : Date := { year := 1991, month := 1, day := 6 }

/-- 7 January 1991, the first day of article 17 as worded in 1990. -/
def r213_first1991 : Date := { year := 1991, month := 1, day := 7 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r213_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The day before the Constitution came into force is before the cell's first day. -/
theorem r213_eve_is_outside :
    (cell.standard r213_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the first day, a child born in Spain of foreign parents is Spanish if the parents were born
in Spain and were domiciled there: article 17, third, of the Civil Code as worded in 1954. -/
theorem r213_soil_conditional_on_first_day :
    ((cell.standard r213_first).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- On the first day, the children of a Spanish father are Spanish: article 17, first. -/
theorem r213_father_gives_it_on_first_day :
    ((cell.standard r213_first).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- On the first day, article 17, second, gives nationality through the mother only where the child
does not follow the father's, and the Constitution repeals what opposes its equality: the texts do
not settle the point. -/
theorem r213_mother_is_open_on_first_day :
    ((cell.standard r213_first).2.bind (·.throughMother)).value? = none := by
  and_intros <;> rfl

/-- The condition on birth in Spain holds on the last day of the wording of 1954. -/
theorem r213_soil_conditional_on_last_day_of_1954 :
    ((cell.standard r213_last1954).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- Descent through the father holds on the last day of the wording of 1954. -/
theorem r213_father_gives_it_on_last_day_of_1954 :
    ((cell.standard r213_last1954).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- Descent through the mother is still open on the last day of the wording of 1954. -/
theorem r213_mother_is_open_on_last_day_of_1954 :
    ((cell.standard r213_last1954).2.bind (·.throughMother)).value? = none := by
  and_intros <;> rfl

/-- From 19 August 1982 the children of a Spanish father or mother are Spanish by origin. -/
theorem r213_mother_gives_it_from_1982 :
    ((cell.standard r213_first1982).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- From 19 August 1982 the father gives it as before. -/
theorem r213_father_gives_it_from_1982 :
    ((cell.standard r213_first1982).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- From 19 August 1982 a child born in Spain of foreign parents is Spanish if one of them was born
in Spain too. -/
theorem r213_soil_conditional_from_1982 :
    ((cell.standard r213_first1982).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- Descent through the mother holds on the last day of the wording of 1982. -/
theorem r213_mother_gives_it_on_last_day_of_1982 :
    ((cell.standard r213_last1982).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- From 7 January 1991 the condition is still that one foreign parent was born in Spain:
article 17.1 b). -/
theorem r213_soil_conditional_from_1991 :
    ((cell.standard r213_first1991).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- From 7 January 1991 those born of a Spanish father or mother are Spanish by origin:
article 17.1 a), for the mother. -/
theorem r213_mother_gives_it_from_1991 :
    ((cell.standard r213_first1991).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- From 7 January 1991, article 17.1 a), for the father. -/
theorem r213_father_gives_it_from_1991 :
    ((cell.standard r213_first1991).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- In 2026 birth in Spain gives nationality on the condition of article 17.1 b). -/
theorem r213_soil_conditional_in_2026 :
    ((cell.standard r213_in2026).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- In 2026 a child born abroad to a Spanish mother is Spanish by origin. -/
theorem r213_mother_gives_it_in_2026 :
    ((cell.standard r213_in2026).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- In 2026 a child born abroad to a Spanish father is Spanish by origin. -/
theorem r213_father_gives_it_in_2026 :
    ((cell.standard r213_in2026).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- In 2026 the answer to the standard question leaves nothing open. -/
theorem r213_nothing_open_in_2026 :
    isPartial (cell.standard r213_in2026).2 = false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipByBirth
