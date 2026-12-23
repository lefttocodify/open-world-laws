import OWL.World.ES.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Spain's residence for naturalisation: the cases of review 214

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r214_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the cell. -/
def r214_first : Date := { year := 1978, month := 12, day := 29 }

/-- 18 August 1982, the last day of article 20 as worded in 1975. -/
def r214_last1975 : Date := { year := 1982, month := 8, day := 18 }

/-- 19 August 1982, the first day of article 22 as worded in 1982. -/
def r214_first1982 : Date := { year := 1982, month := 8, day := 19 }

/-- 6 January 1991, the last day of that wording. -/
def r214_last1982 : Date := { year := 1991, month := 1, day := 6 }

/-- 7 January 1991, the first day of article 22 as worded in 1991. -/
def r214_first1991 : Date := { year := 1991, month := 1, day := 7 }

/-- 8 January 2003, the last day of that wording. -/
def r214_last1991 : Date := { year := 2003, month := 1, day := 8 }

/-- 9 January 2003, the first day of article 22 as worded in 2003. -/
def r214_first2003 : Date := { year := 2003, month := 1, day := 9 }

/-- 3 September 2021, the first day of article 22 as worded in 2021. -/
def r214_first2021 : Date := { year := 2021, month := 9, day := 3 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r214_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- An applicant married to a Spaniard. -/
def r214_married : Local :=
  { spouse := true, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant with refugee status. -/
def r214_refugee : Local :=
  { spouse := false, refugee := true, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant born in Spain. -/
def r214_native : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant born in Spain who let a right to opt lapse. -/
def r214_nativeLapsed : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := true, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country. -/
def r214_iberoamerican : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An Ibero-American national of origin born in Spain. -/
def r214_nativeIberoamerican : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := true, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- A national of origin of Andorra, Equatorial Guinea or Portugal. -/
def r214_listed : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := true,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- A Sephardic applicant. -/
def r214_sephardic : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := true, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant whose services favoured Spanish interests. -/
def r214_merit : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := true, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant adopted by Spaniards while a minor. -/
def r214_adopted : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := true, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant born abroad to a parent originally Spanish. -/
def r214_descendant : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := true, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant born abroad with a grandparent originally Spanish. -/
def r214_grandchild : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := true,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant who let a right to opt lapse. -/
def r214_lapsed : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := true, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant two years under a Spaniard's guardianship. -/
def r214_ward : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := true, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- An applicant two years under a Spaniard's full representative curatorship. -/
def r214_curated : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := true, widowed := false, separated := false,
    annulled := false, asylum := false }

/-- A Spaniard's widow or widower, not separated at the death. -/
def r214_widowed : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := true, separated := false,
    annulled := false, asylum := false }

/-- An applicant once married to a Spaniard, now separated or divorced. -/
def r214_separated : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := true,
    annulled := false, asylum := false }

/-- An applicant with asylum and without refugee status. -/
def r214_asylum : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false,
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false,
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false,
    annulled := false, asylum := true }

/-- The day before the Constitution is outside the cell. -/
theorem r214_eve_is_outside :
    (cell.standard r214_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 20 as worded in 1975: «el de diez años». -/
theorem r214_ten_on_the_first_day :
    (cell.standard r214_first).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- The last day of that wording. -/
theorem r214_ten_to_the_end_of_the_wording_of_1975 :
    (cell.standard r214_last1975).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22 as worded in 1982: «por tiempo de diez años». -/
theorem r214_ten_from_1982 :
    (cell.standard r214_first1982).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 as worded in 1991: «diez años». -/
theorem r214_ten_from_1991 :
    (cell.standard r214_first1991).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 as worded in 2003: the same. -/
theorem r214_ten_from_2003 :
    (cell.standard r214_first2003).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- In 2026 the period is ten years. -/
theorem r214_ten_in_2026 :
    (cell.standard r214_in2026).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 20 as worded in 1975: «bastarán cinco años» for notable services. -/
theorem r214_merit_five_in_1978 :
    (cell.fire r214_first r214_merit).2.value? =
      some { residence := { count := 5, unit := .year } } := by
  and_intros <;> rfl

/-- The wording of 1982 gives notable services no shorter period. -/
theorem r214_merit_ten_from_1982 :
    (cell.fire r214_first1982 r214_merit).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 20 as worded in 1975: two years for nationals of origin of Ibero-American countries. -/
theorem r214_iberoamerican_two_in_1978 :
    (cell.fire r214_first r214_iberoamerican).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- Article 20 as worded in 1975: two years for those adopted by Spaniards while minors. -/
theorem r214_adopted_two_in_1978 :
    (cell.fire r214_first r214_adopted).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- Article 20 as worded in 1975, with article 18: two years for those who did not opt in time. -/
theorem r214_native_who_let_the_option_lapse_two_in_1978 :
    (cell.fire r214_first r214_nativeLapsed).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- The wording of 1975 does not name Andorra, Equatorial Guinea or Portugal. -/
theorem r214_listed_ten_in_1978 :
    (cell.fire r214_last1975 r214_listed).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22 as worded in 1982 names them: «dos años». -/
theorem r214_listed_two_from_1982 :
    (cell.fire r214_first1982 r214_listed).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- The same article names «sefardíes». -/
theorem r214_sephardic_two_from_1982 :
    (cell.fire r214_first1982 r214_sephardic).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22 as worded in 1982: one year for «El que haya nacido en territorio español». -/
theorem r214_native_one_from_1982 :
    (cell.fire r214_first1982 r214_native).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- One year for those born abroad to a parent originally Spanish. -/
theorem r214_descendant_one_from_1982 :
    (cell.fire r214_first1982 r214_descendant).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- One year for «Quien se haya casado con español o española». -/
theorem r214_married_one_from_1982 :
    (cell.fire r214_first1982 r214_married).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- The wording of 1982 adds «aunque el matrimonio se hubiere disuelto», and asks for no life
together. -/
theorem r214_separated_one_in_1982 :
    (cell.fire r214_last1982 r214_separated).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 d) as worded in 1991 leaves out the separated. -/
theorem r214_separated_ten_from_1991 :
    (cell.fire r214_first1991 r214_separated).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 e): one year for the widow or widower of a Spaniard. -/
theorem r214_widowed_one_from_1991 :
    (cell.fire r214_first1991 r214_widowed).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- The wording of 1982 names no refugee. -/
theorem r214_refugee_ten_in_1982 :
    (cell.fire r214_last1982 r214_refugee).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 as worded in 1991: «cinco años para los que hayan obtenido asilo o refugio». -/
theorem r214_refugee_five_from_1991 :
    (cell.fire r214_first1991 r214_refugee).2.value? =
      some { residence := { count := 5, unit := .year } } := by
  and_intros <;> rfl

/-- The last day of «asilo o refugio». -/
theorem r214_asylum_five_to_2003 :
    (cell.fire r214_last1991 r214_asylum).2.value? =
      some { residence := { count := 5, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 as worded in 2003 asks for «la condición de refugiado». -/
theorem r214_asylum_ten_from_2003 :
    (cell.fire r214_first2003 r214_asylum).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 c): one year after two under «tutela, guarda o acogimiento». -/
theorem r214_ward_one_from_1991 :
    (cell.fire r214_first1991 r214_ward).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 f) as worded in 1991 names a parent alone. -/
theorem r214_grandchild_ten_to_2003 :
    (cell.fire r214_last1991 r214_grandchild).2.value? =
      some { residence := { count := 10, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 f) as worded in 2003 adds «abuelo o abuela». -/
theorem r214_grandchild_one_from_2003 :
    (cell.fire r214_first2003 r214_grandchild).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 c) as worded in 2021 adds «curatela con facultades de representación plena». -/
theorem r214_curatorship_one_from_2021 :
    (cell.fire r214_first2021 r214_curated).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 b): one year for those who did not opt in time. -/
theorem r214_lapsed_one_in_2026 :
    (cell.fire r214_in2026 r214_lapsed).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Where two periods fit one applicant, the shorter is enough: «Bastará». -/
theorem r214_native_iberoamerican_one_in_2026 :
    (cell.fire r214_in2026 r214_nativeIberoamerican).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 in 2026: two years. -/
theorem r214_iberoamerican_two_in_2026 :
    (cell.fire r214_in2026 r214_iberoamerican).2.value? =
      some { residence := { count := 2, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.1 in 2026: five years for those with refugee status. -/
theorem r214_refugee_five_in_2026 :
    (cell.fire r214_in2026 r214_refugee).2.value? =
      some { residence := { count := 5, unit := .year } } := by
  and_intros <;> rfl

/-- Article 22.2 d) in 2026: one year for a spouse not separated. -/
theorem r214_married_one_in_2026 :
    (cell.fire r214_in2026 r214_married).2.value? =
      some { residence := { count := 1, unit := .year } } := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
