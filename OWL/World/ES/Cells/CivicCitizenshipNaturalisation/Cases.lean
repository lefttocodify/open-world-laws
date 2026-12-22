import OWL.World.ES.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Spain's residence for naturalisation: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- The first day of the cell, the day the Constitution came into force. -/
def opening : Date := { year := 1978, month := 12, day := 29 }

/-- The last day of article 20 as worded in 1975. -/
def eve1982 : Date := { year := 1982, month := 8, day := 18 }

/-- The first day of article 22 as worded on 19 August 1982. -/
def day1982 : Date := { year := 1982, month := 8, day := 19 }

/-- The last day of article 22 as worded on 19 August 1982. -/
def eve1991 : Date := { year := 1991, month := 1, day := 6 }

/-- The first day of article 22 as worded on 7 January 1991. -/
def day1991 : Date := { year := 1991, month := 1, day := 7 }

/-- The last day of article 22 as worded on 7 January 1991. -/
def eve2003 : Date := { year := 2003, month := 1, day := 8 }

/-- The first day of article 22 as worded on 9 January 2003. -/
def day2003 : Date := { year := 2003, month := 1, day := 9 }

/-- The last day of article 22 as worded on 9 January 2003. -/
def eve2021 : Date := { year := 2021, month := 9, day := 2 }

/-- The first day of article 22 as worded on 3 September 2021. -/
def day2021 : Date := { year := 2021, month := 9, day := 3 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 11 }

/-- Ten years, the period of the standard applicant. -/
def tenYears : Duration := { count := 10, unit := .year }

/-- Five years. -/
def fiveYears : Duration := { count := 5, unit := .year }

/-- Two years. -/
def twoYears : Duration := { count := 2, unit := .year }

/-- One year. -/
def oneYear : Duration := { count := 1, unit := .year }

/-- One born in Spain, in no other class. -/
def bornInSpain : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A spouse of a Spaniard, not separated, in no other class. -/
def spouseOnly : Local :=
  { spouse := true, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A refugee, in no other class. -/
def refugeeOnly : Local :=
  { spouse := false, refugee := true, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country, in no other class. -/
def iberoOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of Andorra, Equatorial Guinea or Portugal, in no other class. -/
def listedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := true
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A Sephardic person, in no other class. -/
def sephardicOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := true, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- One who rendered «señalados servicios», in no other class. -/
def meritOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := true, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A foreign national adopted by Spaniards while a minor, in no other class. -/
def adoptedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := true, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- One born abroad to a parent originally Spanish, in no other class. -/
def descentOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := true, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- One born abroad to a grandparent originally Spanish, and to no parent originally Spanish, in no
other class. -/
def grandchildOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := true
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- One who did not opt in time, in no other class. -/
def lapsedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := true, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A ward of a Spanish citizen or institution for two years, in no other class. -/
def wardOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := true, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- One under the full «curatela» of a Spanish citizen or institution for two years, in no other
class. -/
def curatorshipOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := true, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A widow or widower of a Spaniard, not separated at the death, in no other class. -/
def widowedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := true, separated := false
    annulled := false, asylum := false }

/-- One separated or divorced from a Spaniard, in no other class. -/
def separatedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := true
    annulled := false, asylum := false }

/-- One whose marriage to a Spaniard was declared null, in no other class. -/
def annulledOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := true, asylum := false }

/-- One granted asylum without refugee status, in no other class. -/
def asylumOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := true }

/-- A national of origin of an Ibero-American country married to a Spaniard. -/
def iberoSpouse : Local :=
  { spouse := true, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country born in Spain. -/
def iberoNative : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A refugee born in Spain. -/
def nativeRefugee : Local :=
  { spouse := false, refugee := true, bornHere := true, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A refugee who is a national of origin of an Ibero-American country. -/
def iberoRefugee : Local :=
  { spouse := false, refugee := true, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country who rendered «señalados servicios». -/
def meritIbero : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := true, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country who was a ward of a Spanish citizen for two
years. -/
def wardIbero : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := true, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country separated from a Spaniard. -/
def separatedIbero : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := true
    annulled := false, asylum := false }

/-- A national of origin of an Ibero-American country whose marriage to a Spaniard was declared
null. -/
def annulledIbero : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false, merit := false, adopted := false, descent := false, grandchild := false
    lapsed := false, ward := false, curatorship := false, widowed := false, separated := false
    annulled := true, asylum := false }

/-- One born abroad to a parent originally Spanish who did not opt in time. -/
def descentLapsed : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false, merit := false, adopted := false, descent := true, grandchild := false
    lapsed := true, ward := false, curatorship := false, widowed := false, separated := false
    annulled := false, asylum := false }

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The standard applicant on the first day needs ten years, under article 20 as worded in 1975.
-/
theorem ten_years_on_the_first_day :
    (cell.standard opening).1 = "residence" ∧
    (cell.standard opening).2 = .determined { residence := tenYears } [ten1975] := by
  and_intros <;> rfl

/-- Ten years in every wording, each version from the mirror's day. -/
theorem ten_years_in_every_wording :
    (cell.standard eve1982).2 = .determined { residence := tenYears } [ten1975] ∧
    (cell.standard day1982).2 = .determined { residence := tenYears } [ten1982] ∧
    (cell.standard eve1991).2 = .determined { residence := tenYears } [ten1982] ∧
    (cell.standard day1991).2 = .determined { residence := tenYears } [ten1991] ∧
    (cell.standard eve2003).2 = .determined { residence := tenYears } [ten1991] ∧
    (cell.standard day2003).2 = .determined { residence := tenYears } [ten2003] ∧
    (cell.standard eve2021).2 = .determined { residence := tenYears } [ten2003] ∧
    (cell.standard day2021).2 = .determined { residence := tenYears } [ten2021] ∧
    (cell.standard later).1 = "residence" ∧
    (cell.standard later).2 = .determined { residence := tenYears } [ten2021] := by
  and_intros <;> rfl

/-- From 1978 to 1982: two years for one in a case of article 18 who did not opt, born in Spain or
born abroad to a parent originally Spanish, for one adopted as a minor by Spaniards and for a
national of origin of an Ibero-American country; five for «señalados servicios». -/
theorem shorter_periods_from_1978 :
    cell.fire opening bornInSpain =
      ("born-in-spain", .determined { residence := twoYears } [two1975, option1954]) ∧
    cell.fire eve1982 bornInSpain =
      ("born-in-spain", .determined { residence := twoYears } [two1975, option1954]) ∧
    cell.fire opening descentOnly =
      ("born-abroad", .determined { residence := twoYears } [two1975, abroad1954]) ∧
    cell.fire opening adoptedOnly =
      ("adopted", .determined { residence := twoYears } [two1975]) ∧
    cell.fire opening iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [two1975]) ∧
    cell.fire opening meritOnly =
      ("services", .determined { residence := fiveYears } [five1975]) := by
  and_intros <;> rfl

/-- From 1978 to 1982 the other classes have no period of their own: ten years. -/
theorem ten_years_for_the_other_classes_from_1978 :
    cell.fire opening spouseOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening refugeeOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening listedOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening sephardicOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening grandchildOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening lapsedOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening wardOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening curatorshipOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening widowedOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening separatedOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening annulledOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening asylumOnly = ("residence", .determined { residence := tenYears } [ten1975])
    := by
  and_intros <;> rfl

/-- From 19 August 1982: one year for one born in Spain, one born abroad to a parent originally
Spanish, one who did not opt in time and one who married a Spaniard, even if the marriage ended by
death, divorce or separation; two for the listed nationals and Sephardic people. -/
theorem classes_from_19_august_1982 :
    cell.fire day1982 bornInSpain =
      ("born-in-spain", .determined { residence := oneYear } [one1982, born1982]) ∧
    cell.fire day1982 descentOnly =
      ("born-abroad", .determined { residence := oneYear } [one1982, abroad1982]) ∧
    cell.fire day1982 lapsedOnly =
      ("did-not-opt", .determined { residence := oneYear } [one1982, opt1982]) ∧
    cell.fire day1982 spouseOnly =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire day1982 widowedOnly =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire eve1991 separatedOnly =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire day1982 iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [two1982]) ∧
    cell.fire day1982 listedOnly =
      ("listed-country", .determined { residence := twoYears } [two1982]) ∧
    cell.fire day1982 sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [two1982]) := by
  and_intros <;> rfl

/-- From 19 August 1982 to 6 January 1991 the other classes have no period of their own: ten
years. -/
theorem ten_years_for_the_other_classes_from_1982 :
    cell.fire day1982 refugeeOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 meritOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 adoptedOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 grandchildOnly =
      ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 wardOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 curatorshipOnly =
      ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1982 asylumOnly = ("residence", .determined { residence := tenYears } [ten1982])
    := by
  and_intros <;> rfl

/-- From 19 August 1982 to 6 January 1991, whether one whose marriage to a Spaniard was declared
null is in the class of article 22 for one who married a Spaniard is left to a person, even for
an Ibero-American national, whose period would otherwise be two years. From 7 January 1991 such a
person is in no class of their own. -/
theorem a_null_marriage_is_left_to_a_person :
    cell.fire day1982 annulledOnly = ("annulled", .undetermined [nullity]) ∧
    humanPoints (cell.fire day1982 annulledOnly).2 = [nullity] ∧
    cell.fire eve1991 annulledIbero = ("annulled", .undetermined [nullity]) ∧
    cell.fire day1991 annulledOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day1991 annulledIbero =
      ("ibero-american", .determined { residence := twoYears } [shorter1991]) := by
  and_intros <;> rfl

/-- From 7 January 1991: one year for one born in Spain, one who did not opt in time, a ward, a
spouse not separated, a widow or widower and one born abroad to a parent originally Spanish; two
for the listed nationals and Sephardic people; five for asylum or refuge. -/
theorem classes_from_7_january_1991 :
    cell.fire day1991 bornInSpain =
      ("born-in-spain", .determined { residence := oneYear } [one1991, born1991]) ∧
    cell.fire day1991 lapsedOnly =
      ("did-not-opt", .determined { residence := oneYear } [one1991, opt1991]) ∧
    cell.fire day1991 wardOnly =
      ("ward", .determined { residence := oneYear } [one1991, tutela1991]) ∧
    cell.fire day1991 spouseOnly =
      ("spouse", .determined { residence := oneYear } [one1991, married1991]) ∧
    cell.fire day1991 widowedOnly =
      ("widowed", .determined { residence := oneYear } [one1991, widow1991]) ∧
    cell.fire day1991 descentOnly =
      ("born-abroad", .determined { residence := oneYear } [one1991, abroad1991]) ∧
    cell.fire day1991 iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 listedOnly =
      ("listed-country", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 refugeeOnly =
      ("refugee", .determined { residence := fiveYears } [shorter1991]) ∧
    cell.fire eve2003 asylumOnly =
      ("refugee", .determined { residence := fiveYears } [shorter1991]) := by
  and_intros <;> rfl

/-- From 7 January 1991 to 8 January 2003 the other classes have no period of their own: ten
years, for one separated or divorced from a Spaniard too. -/
theorem ten_years_for_the_other_classes_from_1991 :
    cell.fire day1991 separatedOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day1991 meritOnly = ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day1991 adoptedOnly = ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day1991 grandchildOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day1991 curatorshipOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) := by
  and_intros <;> rfl

/-- From 9 January 2003: the same, with one year also for one born abroad to a grandparent
originally Spanish, and five years for a refugee alone. -/
theorem classes_from_9_january_2003 :
    cell.fire day2003 bornInSpain =
      ("born-in-spain", .determined { residence := oneYear } [one2003, born2003]) ∧
    cell.fire day2003 lapsedOnly =
      ("did-not-opt", .determined { residence := oneYear } [one2003, opt2003]) ∧
    cell.fire day2003 wardOnly =
      ("ward", .determined { residence := oneYear } [one2003, tutela2003]) ∧
    cell.fire day2003 spouseOnly =
      ("spouse", .determined { residence := oneYear } [one2003, married2003]) ∧
    cell.fire day2003 widowedOnly =
      ("widowed", .determined { residence := oneYear } [one2003, widow2003]) ∧
    cell.fire day2003 descentOnly =
      ("born-abroad", .determined { residence := oneYear } [one2003, abroad2003]) ∧
    cell.fire day2003 grandchildOnly =
      ("born-abroad", .determined { residence := oneYear } [one2003, abroad2003]) ∧
    cell.fire day2003 iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire day2003 listedOnly =
      ("listed-country", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire day2003 sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire day2003 refugeeOnly =
      ("refugee", .determined { residence := fiveYears } [shorter2003]) := by
  and_intros <;> rfl

/-- From 9 January 2003 to 2 September 2021 the other classes have no period of their own: ten
years, for one granted asylum without refugee status and one under a full «curatela» too. -/
theorem ten_years_for_the_other_classes_from_2003 :
    cell.fire day2003 asylumOnly = ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire eve2021 curatorshipOnly =
      ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire day2003 separatedOnly =
      ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire day2003 annulledOnly =
      ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire day2003 meritOnly = ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire day2003 adoptedOnly = ("residence", .determined { residence := tenYears } [ten2003])
    := by
  and_intros <;> rfl

/-- From 3 September 2021: the same, with one year also for one under the «curatela con facultades
de representación plena» of a Spanish citizen or institution. -/
theorem classes_from_3_september_2021 :
    cell.fire day2021 bornInSpain =
      ("born-in-spain", .determined { residence := oneYear } [one2021, born2021]) ∧
    cell.fire day2021 lapsedOnly =
      ("did-not-opt", .determined { residence := oneYear } [one2021, opt2021]) ∧
    cell.fire day2021 wardOnly =
      ("ward", .determined { residence := oneYear } [one2021, tutela2021]) ∧
    cell.fire day2021 curatorshipOnly =
      ("ward", .determined { residence := oneYear } [one2021, tutela2021]) ∧
    cell.fire later spouseOnly =
      ("spouse", .determined { residence := oneYear } [one2021, married2021]) ∧
    cell.fire later widowedOnly =
      ("widowed", .determined { residence := oneYear } [one2021, widow2021]) ∧
    cell.fire later descentOnly =
      ("born-abroad", .determined { residence := oneYear } [one2021, abroad2021]) ∧
    cell.fire later grandchildOnly =
      ("born-abroad", .determined { residence := oneYear } [one2021, abroad2021]) ∧
    cell.fire later iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [shorter2021]) ∧
    cell.fire later listedOnly =
      ("listed-country", .determined { residence := twoYears } [shorter2021]) ∧
    cell.fire later sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [shorter2021]) ∧
    cell.fire later refugeeOnly =
      ("refugee", .determined { residence := fiveYears } [shorter2021]) := by
  and_intros <;> rfl

/-- From 3 September 2021 the other classes have no period of their own: ten years. -/
theorem ten_years_for_the_other_classes_from_2021 :
    cell.fire later asylumOnly = ("residence", .determined { residence := tenYears } [ten2021]) ∧
    cell.fire later separatedOnly = ("residence", .determined { residence := tenYears } [ten2021]) ∧
    cell.fire later annulledOnly = ("residence", .determined { residence := tenYears } [ten2021]) ∧
    cell.fire later meritOnly = ("residence", .determined { residence := tenYears } [ten2021]) ∧
    cell.fire later adoptedOnly = ("residence", .determined { residence := tenYears } [ten2021])
    := by
  and_intros <;> rfl

/-- On each side of a wording's first day: «señalados servicios», adoption and birth abroad lose or
change their period on 19 August 1982; a ward gains one and one separated or divorced loses one on
7 January 1991. -/
theorem periods_change_with_the_wordings_of_1982_and_1991 :
    cell.fire eve1982 meritOnly = ("services", .determined { residence := fiveYears } [five1975]) ∧
    cell.fire day1982 meritOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire eve1982 adoptedOnly = ("adopted", .determined { residence := twoYears } [two1975]) ∧
    cell.fire day1982 adoptedOnly =
      ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire eve1982 descentOnly =
      ("born-abroad", .determined { residence := twoYears } [two1975, abroad1954]) ∧
    cell.fire day1982 descentOnly =
      ("born-abroad", .determined { residence := oneYear } [one1982, abroad1982]) ∧
    cell.fire eve1991 wardOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1991 wardOnly =
      ("ward", .determined { residence := oneYear } [one1991, tutela1991]) ∧
    cell.fire eve1991 separatedOnly =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire day1991 separatedOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) := by
  and_intros <;> rfl

/-- On each side of a wording's first day: asylum without refugee status gains five years on 7
January 1991 and loses them on 9 January 2003; a grandchild gains one year on 9 January 2003; one
under a full «curatela» gains one on 3 September 2021. -/
theorem periods_change_with_the_wordings_of_1991_2003_and_2021 :
    cell.fire eve1991 asylumOnly = ("residence", .determined { residence := tenYears } [ten1982]) ∧
    cell.fire day1991 asylumOnly =
      ("refugee", .determined { residence := fiveYears } [shorter1991]) ∧
    cell.fire eve2003 asylumOnly =
      ("refugee", .determined { residence := fiveYears } [shorter1991]) ∧
    cell.fire day2003 asylumOnly = ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire eve2003 grandchildOnly =
      ("residence", .determined { residence := tenYears } [ten1991]) ∧
    cell.fire day2003 grandchildOnly =
      ("born-abroad", .determined { residence := oneYear } [one2003, abroad2003]) ∧
    cell.fire eve2021 curatorshipOnly =
      ("residence", .determined { residence := tenYears } [ten2003]) ∧
    cell.fire day2021 curatorshipOnly =
      ("ward", .determined { residence := oneYear } [one2021, tutela2021]) := by
  and_intros <;> rfl

/-- An applicant in two classes needs only the shorter period: an Ibero-American spouse two years
before 19 August 1982 and one after it, one born in Spain who is also Ibero-American two years in
1978, a refugee born in Spain one year, and an Ibero-American refugee two. -/
theorem two_classes_at_once :
    cell.fire opening iberoSpouse =
      ("ibero-american", .determined { residence := twoYears } [two1975]) ∧
    cell.fire day1982 iberoSpouse =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire later iberoSpouse =
      ("spouse", .determined { residence := oneYear } [one2021, married2021]) ∧
    (cell.fire opening iberoNative).1 = "born-in-spain" ∧
    cell.fire later nativeRefugee =
      ("born-in-spain", .determined { residence := oneYear } [one2021, born2021]) ∧
    cell.fire later iberoRefugee =
      ("ibero-american", .determined { residence := twoYears } [shorter2021]) := by
  and_intros <;> rfl

/-- More applicants in two classes: an Ibero-American who rendered «señalados servicios» needs two
years in 1978, an Ibero-American ward one year from 1991, and an Ibero-American separated from a
Spaniard one year from 1982 and two from 1991. Within one period the text's order names the
branch: one born abroad who did not opt is "born-abroad" in the order of 1982 and "did-not-opt"
in that of 1991. -/
theorem more_classes_at_once :
    cell.fire opening meritIbero =
      ("ibero-american", .determined { residence := twoYears } [two1975]) ∧
    cell.fire day1991 wardIbero =
      ("ward", .determined { residence := oneYear } [one1991, tutela1991]) ∧
    cell.fire day1982 separatedIbero =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire day1991 separatedIbero =
      ("ibero-american", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1982 descentLapsed =
      ("born-abroad", .determined { residence := oneYear } [one1982, abroad1982]) ∧
    cell.fire day1991 descentLapsed =
      ("did-not-opt", .determined { residence := oneYear } [one1991, opt1991]) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
