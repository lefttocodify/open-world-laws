import OWL.World.ES.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Spain's citizenship by birth: the cases of review 213

Each case is a theorem that the kernel checks. The first eighteen were written from the text before
the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading
"After the amendment" were written once the encoding, amended by pull request 327, had been read.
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

/-! ## After the amendment

These cases were written after the encoding, amended by pull request 327, had been read. -/

/-- A child born in Spain to a foreign parent in the diplomatic service there. -/
def r213_diplomat : Local := { service := .diplomatic, late := false, apart := false }

/-- A child born in Spain to a foreign parent in the consular service there. -/
def r213_consul : Local := { service := .consular, late := false, apart := false }

/-- A person whose filiation or birth in Spain is determined after the age of eighteen. -/
def r213_late : Local := { service := .ordinary, late := true, apart := false }

/-- The child of a Spanish mother who does not follow the foreign father's nationality. -/
def r213_apart : Local := { service := .ordinary, late := false, apart := true }

/-- Article 17, third, last sentence, as worded in 1954: birth in Spain gives nothing to the
children of foreigners in the diplomatic service, on the first day and the last of that wording. -/
theorem r213_diplomat_soil_none_under_1954 :
    ((cell.fire r213_first r213_diplomat).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_last1954 r213_diplomat).2.bind (·.soil)).value? = some .none := by
  and_intros <;> rfl

/-- Article 17.2 as worded in 1982 keeps the exception, on its first day and its last. -/
theorem r213_diplomat_soil_none_under_1982 :
    ((cell.fire r213_first1982 r213_diplomat).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_last1982 r213_diplomat).2.bind (·.soil)).value? = some .none := by
  and_intros <;> rfl

/-- Article 17.1 b) as worded in 1990 keeps it, on its first day and in 2026. -/
theorem r213_diplomat_soil_none_under_1991 :
    ((cell.fire r213_first1991 r213_diplomat).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_in2026 r213_diplomat).2.bind (·.soil)).value? = some .none := by
  and_intros <;> rfl

/-- The wording of 1954 names the diplomatic service alone, so a consul's child has the general
condition until 18 August 1982. -/
theorem r213_consul_not_excepted_under_1954 :
    ((cell.fire r213_first r213_consul).2.bind (·.soil)).value? = some .conditional ∧
    ((cell.fire r213_last1954 r213_consul).2.bind (·.soil)).value? = some .conditional := by
  and_intros <;> rfl

/-- From 19 August 1982 the exception reaches the consular service too. -/
theorem r213_consul_excepted_from_1982 :
    ((cell.fire r213_first1982 r213_consul).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_last1982 r213_consul).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_first1991 r213_consul).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_in2026 r213_consul).2.bind (·.soil)).value? = some .none := by
  and_intros <;> rfl

/-- The exception for the service speaks of birth in Spain and leaves descent as it is: the mother
is open until 18 August 1982 and gives nationality from the next day. -/
theorem r213_service_leaves_descent_alone :
    ((cell.fire r213_last1954 r213_diplomat).2.bind (·.throughMother)).value? = none ∧
    ((cell.fire r213_last1954 r213_diplomat).2.bind (·.throughFather)).value? = some true ∧
    ((cell.fire r213_first1982 r213_diplomat).2.bind (·.throughMother)).value? = some true ∧
    ((cell.fire r213_first1991 r213_consul).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- On 6 January 1991 a filiation determined late still gives nationality: the last paragraph of
article 17 as worded in 1982 says so. -/
theorem r213_late_is_no_class_until_1991 :
    ((cell.fire r213_last1982 r213_late).2.bind (·.soil)).value? = some .conditional ∧
    ((cell.fire r213_last1982 r213_late).2.bind (·.throughMother)).value? = some true ∧
    ((cell.fire r213_last1982 r213_late).2.bind (·.throughFather)).value? = some true := by
  and_intros <;> rfl

/-- From 7 January 1991 a filiation or a birth in Spain determined after eighteen is not by itself a
cause of acquisition: article 17.2. -/
theorem r213_late_gives_nothing_from_1991 :
    ((cell.fire r213_first1991 r213_late).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_first1991 r213_late).2.bind (·.throughMother)).value? = some false ∧
    ((cell.fire r213_first1991 r213_late).2.bind (·.throughFather)).value? = some false := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r213_late_gives_nothing_in_2026 :
    ((cell.fire r213_in2026 r213_late).2.bind (·.soil)).value? = some .none ∧
    ((cell.fire r213_in2026 r213_late).2.bind (·.throughMother)).value? = some false ∧
    ((cell.fire r213_in2026 r213_late).2.bind (·.throughFather)).value? = some false := by
  and_intros <;> rfl

/-- Article 17, second, as worded in 1954: the child of a Spanish mother who does not follow the
father's nationality is Spanish, on the first day and the last of that wording. -/
theorem r213_apart_mother_gives_it_under_1954 :
    ((cell.fire r213_first r213_apart).2.bind (·.throughMother)).value? = some true ∧
    ((cell.fire r213_last1954 r213_apart).2.bind (·.throughMother)).value? = some true := by
  and_intros <;> rfl

/-- From 19 August 1982 the fact no longer matters: the answer is the standard one. -/
theorem r213_apart_no_longer_matters_from_1982 :
    Same.same (cell.fire r213_first1982 r213_apart).2 (cell.standard r213_first1982).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipByBirth
