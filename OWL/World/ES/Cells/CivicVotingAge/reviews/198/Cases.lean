import OWL.World.ES.Cells.CivicVotingAge.Encoding

/-!
# Spain's voting age: the cases of review 198

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r198_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the Constitution. -/
def r198_first : Date := { year := 1978, month := 12, day := 29 }

/-- 20 June 1985, the last day of the Real Decreto-ley 20/1977. -/
def r198_lastDecree : Date := { year := 1985, month := 6, day := 20 }

/-- 21 June 1985, the first day of the Organic Law 5/1985. -/
def r198_electoralAct : Date := { year := 1985, month := 6, day := 21 }

/-- 14 March 1991, the last day of article 85.2 as first worded. -/
def r198_lastMinors : Date := { year := 1991, month := 3, day := 14 }

/-- 15 March 1991, the first day of article 85.2 as reworded. -/
def r198_lists : Date := { year := 1991, month := 3, day := 15 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r198_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Constitution, article 56.1: the King is the head of state. -/
def r198_a56 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "El Rey es el Jefe del Estado" }

/-- The day before the Constitution is outside the cell. -/
theorem r198_eve_is_outside :
    (cell.standard r198_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The eighth transitional provision applies what the Constitution says «respecto a la edad para el
voto», and article 12 makes Spaniards of age at eighteen. -/
theorem r198_congress_on_the_first_day :
    ((cell.standard r198_first).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- The same provision covers the Senate, whose Senators for the provinces are elected. -/
theorem r198_senate_on_the_first_day :
    ((cell.standard r198_first).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- The Crown is hereditary: articles 56.1 and 57.1 of the Constitution. -/
theorem r198_no_vote_for_the_king_on_the_first_day :
    Same.same ((cell.standard r198_first).2.bind (·.headOfState))
      (.notApplicable "The head of state is a hereditary monarch." [r198_a56]) = true := by
  and_intros <;> rfl

/-- Article 2 of the Real Decreto-ley 20/1977: «todos los españoles mayores de edad». -/
theorem r198_congress_on_the_last_day_of_the_decree :
    ((cell.standard r198_lastDecree).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- The same article for the Senate. -/
theorem r198_senate_on_the_last_day_of_the_decree :
    ((cell.standard r198_lastDecree).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- Article 2.1 of the Organic Law 5/1985: «los españoles mayores de edad». -/
theorem r198_congress_from_the_electoral_act :
    ((cell.standard r198_electoralAct).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- The same article for the Senate. -/
theorem r198_senate_from_the_electoral_act :
    ((cell.standard r198_electoralAct).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- Article 85.2: those registered as minors may vote «si en la fecha de la votación han cumplido ya
dieciocho años». -/
theorem r198_day_of_the_vote_from_the_electoral_act :
    ((cell.standard r198_electoralAct).2.bind (·.reckoned)).value? = some .onTheDay := by
  and_intros <;> rfl

/-- The last day of that wording. -/
theorem r198_day_of_the_vote_to_the_last_day_of_that_wording :
    ((cell.standard r198_lastMinors).2.bind (·.reckoned)).value? = some .onTheDay := by
  and_intros <;> rfl

/-- Article 85.2 as reworded: the lists hold «los ciudadanos mayores de edad en la fecha de la
votación». -/
theorem r198_day_of_the_vote_when_reworded :
    ((cell.standard r198_lists).2.bind (·.reckoned)).value? = some .onTheDay := by
  and_intros <;> rfl

/-- In 2026 the age for the Congress is eighteen. -/
theorem r198_congress_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- In 2026 the age for the Senate is eighteen. -/
theorem r198_senate_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  and_intros <;> rfl

/-- In 2026 no one votes for the head of state. -/
theorem r198_no_vote_for_the_king_in_2026 :
    Same.same ((cell.standard r198_in2026).2.bind (·.headOfState))
      (.notApplicable "The head of state is a hereditary monarch." [r198_a56]) = true := by
  and_intros <;> rfl

/-- In 2026 the age is reckoned on the day of the vote. -/
theorem r198_day_of_the_vote_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.reckoned)).value? = some .onTheDay := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicVotingAge
