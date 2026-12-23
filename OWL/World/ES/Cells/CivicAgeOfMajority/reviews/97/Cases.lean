import OWL.World.ES.Cells.CivicAgeOfMajority.Encoding

/-!
# Spain's age of majority: the cases of review 97

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Civil Code, in the
wordings of its articles 320, 315 and 240 that say when a person comes of age and of its articles
9, 13, 14 and 16 that say whose civil law governs a person's capacity, and the Constitution of
1978, article 12 and the second additional provision, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- The day the mirror dates the wording of article 320 that says eighteen, 17 November 1978. -/
def r97first : Date := { year := 1978, month := 11, day := 17 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r97constitution : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r97late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 240 of the Civil Code, in the wording the mirror dates 3 September 2021: «La mayor
edad empieza a los dieciocho años cumplidos.» A Spaniard under the common civil law comes of age
at eighteen. -/
theorem common_spaniard_comes_of_age_at_eighteen :
    (cell.standard r97late).2.value?.map (·.age) = some { years := 18 } := by
  and_intros <;> rfl

/-- Article 320, in the wording the mirror dates 17 November 1978, says the same words, so the
age was eighteen from that day, before the Constitution too. -/
theorem eighteen_from_the_wording_of_1978 :
    (cell.standard r97first).2.value?.map (·.age) = some { years := 18 } ∧
    (cell.standard { year := 1978, month := 12, day := 28 }).2.value?.map (·.age) =
      some { years := 18 } := by
  and_intros <;> rfl

/-- Article 12 of the Constitution: «Los españoles son mayores de edad a los dieciocho años.» The
Constitution gives the age the Civil Code already gave, so the day it came into force changes
nothing for the standard person. -/
theorem eighteen_under_the_constitution :
    (cell.standard r97constitution).2.value?.map (·.age) = some { years := 18 } := by
  and_intros <;> rfl

/-- From 8 June 1981 the words are in article 315, and article 320 is on another matter. The age
is eighteen on the last day of the one wording and the first day of the other. -/
theorem eighteen_when_the_rule_moved_to_article_315 :
    (cell.standard { year := 1981, month := 6, day := 7 }).2.value?.map (·.age) =
      some { years := 18 } ∧
    (cell.standard { year := 1981, month := 6, day := 8 }).2.value?.map (·.age) =
      some { years := 18 } := by
  and_intros <;> rfl

/-- From 3 September 2021 the words are in article 240. The age is eighteen on the last day of the
one wording and the first day of the other. -/
theorem eighteen_when_the_rule_moved_to_article_240 :
    (cell.standard { year := 2021, month := 9, day := 2 }).2.value?.map (·.age) =
      some { years := 18 } ∧
    (cell.standard { year := 2021, month := 9, day := 3 }).2.value?.map (·.age) =
      some { years := 18 } := by
  and_intros <;> rfl

/-- A minor may be emancipated from sixteen, and the emancipated minor may not borrow money or
sell land without consent «hasta que llegue a la mayor edad». Emancipation is a first stage and
not full capacity, so the answer is not sixteen. -/
theorem emancipation_at_sixteen_is_not_majority :
    ¬ ((cell.standard r97first).2.value?.map (·.age) = some { years := 16 }) ∧
    ¬ ((cell.standard { year := 1981, month := 6, day := 8 }).2.value?.map (·.age) =
      some { years := 16 }) ∧
    ¬ ((cell.standard r97late).2.value?.map (·.age) = some { years := 16 }) := by
  decide +kernel

/-- The topic's standard person is a national under the general civil law: in the cell's own
terms, a Spaniard under the common civil law. -/
theorem standard_person_is_the_spaniard_under_common_law :
    cell.fire r97first { standing := .common } = cell.standard r97first ∧
    cell.fire r97constitution { standing := .common } = cell.standard r97constitution ∧
    cell.fire r97late { standing := .common } = cell.standard r97late := by
  and_intros <;> rfl

/-- Article 9.1 of the Civil Code: the personal law of a natural person is the law of their
nationality, and «Dicha ley regirá la capacidad y el estado civil». Spanish law sets no age for a
person who is not a Spaniard, so the cell gives no age for one. -/
theorem foreigner_gets_no_age_from_spanish_law :
    (cell.fire r97first { standing := .foreigner }).2.value? = none ∧
    (cell.fire r97constitution { standing := .foreigner }).2.value? = none ∧
    (cell.fire r97late { standing := .foreigner }).2.value? = none := by
  and_intros <;> rfl

/-- For a Spaniard under a foral or special civil law, article 16.1 makes the personal law the one
of the «vecindad civil», and the mirror holds no foral law. Article 12 of the Constitution gives
eighteen for every Spaniard, and its second additional provision keeps what the foral laws
protect. No text in the mirror gives such a person another age, so the cell answers eighteen or
gives no age. -/
theorem foral_spaniard_gets_eighteen_or_no_age :
    ((cell.fire r97first { standing := .foral }).2.value?.map (·.age) = some { years := 18 } ∨
      (cell.fire r97first { standing := .foral }).2.value? = none) ∧
    ((cell.fire r97constitution { standing := .foral }).2.value?.map (·.age) =
        some { years := 18 } ∨
      (cell.fire r97constitution { standing := .foral }).2.value? = none) ∧
    ((cell.fire r97late { standing := .foral }).2.value?.map (·.age) = some { years := 18 } ∨
      (cell.fire r97late { standing := .foral }).2.value? = none) := by
  decide +kernel

/-- For the standard person the answer leaves nothing open: no gap, no missing fact and no point
left to a person. -/
theorem majority_answer_leaves_nothing_open :
    isPartial (cell.standard r97first).2 = false ∧ humanPoints (cell.standard r97first).2 = [] ∧
    isPartial (cell.standard r97constitution).2 = false ∧
    humanPoints (cell.standard r97constitution).2 = [] ∧
    isPartial (cell.standard r97late).2 = false ∧ humanPoints (cell.standard r97late).2 = [] := by
  and_intros <;> rfl

/-- The cell's first day is 17 November 1978, the day of the wording that says eighteen. The day
before is outside what the cell covers, and the day itself is not. -/
theorem eve_of_the_wording_of_1978_is_before_the_cell :
    (cell.standard { year := 1978, month := 11, day := 16 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r97first).1 = "outside-coverage") := by
  decide +kernel

end OWL.World.ES.Cells.CivicAgeOfMajority
