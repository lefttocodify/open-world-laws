import OWL.World.ES.Cells.CivicVotingAge.Encoding

/-!
# Spain's voting age: the cases of review 198

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- 28 December 1978, the day before the Constitution was published. -/
def r198_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r198_firstDay : Date := { year := 1978, month := 12, day := 29 }

/-- A day in 1980, under the Constitution and the electoral rules of 1977. -/
def r198_in1980 : Date := { year := 1980, month := 6, day := 1 }

/-- 20 June 1985, the last day before the Organic Law on the General Electoral Regime. -/
def r198_lastDayOfDecree : Date := { year := 1985, month := 6, day := 20 }

/-- 21 June 1985, the day the mirror dates the Organic Law on the General Electoral Regime. -/
def r198_firstDayOfLaw : Date := { year := 1985, month := 6, day := 21 }

/-- 14 March 1991, the last day of the first wording of article 85.2 of that law. -/
def r198_lastDayOfMinors : Date := { year := 1991, month := 3, day := 14 }

/-- 15 March 1991, the day the mirror dates the second wording of article 85.2. -/
def r198_firstDayOfLists : Date := { year := 1991, month := 3, day := 15 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r198_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Article 56.1 of the Constitution, for a case that says the head of state is not elected. -/
def r198_crown : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-56", version := "1978-12-29"
    language := "es"
    quote := "El Rey es el Jefe del Estado, símbolo de su unidad y permanencia" }

/-- In 2026 a Spaniard votes for the Congress from eighteen: article 2.1 of the electoral law
gives the vote to Spaniards of age, and article 12 of the Constitution puts majority at
eighteen. -/
theorem r198_congress_from_eighteen_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- In 2026 the same age holds for the Senators that each province elects: the electoral law
applies to both elections, by its article 1.1 a). -/
theorem r198_senate_from_eighteen_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- In 2026 the age must be reached by the day of the vote: the lists hold those of age «en la
fecha de la votación», article 85.2 of the electoral law. -/
theorem r198_reckoned_on_the_day_of_the_vote_in_2026 :
    ((cell.standard r198_in2026).2.bind (·.reckoned)).value? = some .onTheDay := by
  decide +kernel

/-- In 2026 nobody votes for the head of state: the King is the head of state and the Crown is
hereditary, so the field is not applicable. -/
theorem r198_no_vote_for_the_head_of_state_in_2026 :
    Same.same ((cell.standard r198_in2026).2.bind (·.headOfState))
      (.notApplicable "The King is the head of state and the Crown is hereditary." [r198_crown]) =
      true := by
  decide +kernel

/-- In 2026 the answer leaves nothing open. -/
theorem r198_nothing_open_in_2026 :
    isPartial (cell.standard r198_in2026).2 = false := by
  decide +kernel

/-- On the day the Constitution came into force a Spaniard votes for the Congress from eighteen:
its article 12, which its eighth transitional provision applies to the elections «respecto a la
edad para el voto», and the electoral rules of 1977, which give the vote to Spaniards of age. -/
theorem r198_congress_from_eighteen_on_the_first_day :
    ((cell.standard r198_firstDay).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- On the day the Constitution came into force the same age holds for the Senate. -/
theorem r198_senate_from_eighteen_on_the_first_day :
    ((cell.standard r198_firstDay).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- On the day the Constitution came into force there is already no vote for the head of
state. -/
theorem r198_no_vote_for_the_head_of_state_on_the_first_day :
    Same.same ((cell.standard r198_firstDay).2.bind (·.headOfState))
      (.notApplicable "The King is the head of state and the Crown is hereditary." [r198_crown]) =
      true := by
  decide +kernel

/-- The day before the Constitution was published is before the cell. -/
theorem r198_eve_of_the_constitution_is_outside :
    (cell.standard r198_eve).1 = "outside-coverage" := by
  decide +kernel

/-- In 1980, between the Constitution and the electoral law of 1985, the age for the Congress is
eighteen. -/
theorem r198_congress_from_eighteen_in_1980 :
    ((cell.standard r198_in1980).2.bind (·.lowerChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- In 1980 the age for the Senate is eighteen. -/
theorem r198_senate_from_eighteen_in_1980 :
    ((cell.standard r198_in1980).2.bind (·.upperChamber)).value? = some { years := 18 } := by
  decide +kernel

/-- In 1980 the rules of 1977 give the vote to those of age on the census and name no day by
which the age must be reached. The topic reads that as the day of the vote; the reader's notes
leave open whether the rules on the census, which the mirror does not hold, name another. So the
case holds for the day of the vote and for an answer that leaves the day open, and for no other
day. -/
theorem r198_day_of_reckoning_in_1980 :
    ((cell.standard r198_in1980).2.bind (·.reckoned)).value? = some .onTheDay ∨
      isPartial (cell.standard r198_in1980).2 = true := by
  decide +kernel

/-- On the last day before the electoral law of 1985 the age for the Congress is eighteen. -/
theorem r198_congress_from_eighteen_on_the_last_day_of_the_decree :
    ((cell.standard r198_lastDayOfDecree).2.bind (·.lowerChamber)).value? =
      some { years := 18 } := by
  decide +kernel

/-- On the first day of the electoral law of 1985 the age for the Congress is eighteen. -/
theorem r198_congress_from_eighteen_on_the_first_day_of_the_law :
    ((cell.standard r198_firstDayOfLaw).2.bind (·.lowerChamber)).value? =
      some { years := 18 } := by
  decide +kernel

/-- On the first day of the electoral law of 1985 the age for the Senate is eighteen. -/
theorem r198_senate_from_eighteen_on_the_first_day_of_the_law :
    ((cell.standard r198_firstDayOfLaw).2.bind (·.upperChamber)).value? =
      some { years := 18 } := by
  decide +kernel

/-- On the first day of the electoral law of 1985 the age is reckoned on the day of the vote:
one entered on the census as a minor votes «si en la fecha de la votación» they have reached
eighteen, article 85.2 as first worded. -/
theorem r198_reckoned_on_the_day_from_the_first_day_of_the_law :
    ((cell.standard r198_firstDayOfLaw).2.bind (·.reckoned)).value? = some .onTheDay := by
  decide +kernel

/-- On the last day of the first wording of article 85.2 the age is reckoned on the day of the
vote. -/
theorem r198_reckoned_on_the_day_on_the_last_day_of_the_first_wording :
    ((cell.standard r198_lastDayOfMinors).2.bind (·.reckoned)).value? = some .onTheDay := by
  decide +kernel

/-- On the first day of the second wording of article 85.2 the age is still reckoned on the day
of the vote: the lists hold those of age «en la fecha de la votación». -/
theorem r198_reckoned_on_the_day_on_the_first_day_of_the_second_wording :
    ((cell.standard r198_firstDayOfLists).2.bind (·.reckoned)).value? = some .onTheDay := by
  decide +kernel

/-- On the first day of the electoral law of 1985 the answer leaves nothing open. -/
theorem r198_nothing_open_on_the_first_day_of_the_law :
    isPartial (cell.standard r198_firstDayOfLaw).2 = false := by
  decide +kernel

end OWL.World.ES.Cells.CivicVotingAge
