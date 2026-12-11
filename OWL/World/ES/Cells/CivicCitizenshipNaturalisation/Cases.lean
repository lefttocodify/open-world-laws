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
    sephardic := false }

/-- A spouse of a Spaniard, in no other class. -/
def spouseOnly : Local :=
  { spouse := true, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := false }

/-- A refugee, in no other class. -/
def refugeeOnly : Local :=
  { spouse := false, refugee := true, bornHere := false, iberoamerican := false, listed := false
    sephardic := false }

/-- A national of origin of an Ibero-American country, in no other class. -/
def iberoOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false }

/-- A national of origin of Andorra, Equatorial Guinea or Portugal, in no other class. -/
def listedOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := true
    sephardic := false }

/-- A Sephardic person, in no other class. -/
def sephardicOnly : Local :=
  { spouse := false, refugee := false, bornHere := false, iberoamerican := false, listed := false
    sephardic := true }

/-- A national of origin of an Ibero-American country married to a Spaniard. -/
def iberoSpouse : Local :=
  { spouse := true, refugee := false, bornHere := false, iberoamerican := true, listed := false
    sephardic := false }

/-- A national of origin of an Ibero-American country born in Spain. -/
def iberoNative : Local :=
  { spouse := false, refugee := false, bornHere := true, iberoamerican := true, listed := false
    sephardic := false }

/-- A refugee born in Spain. -/
def nativeRefugee : Local :=
  { spouse := false, refugee := true, bornHere := true, iberoamerican := false, listed := false
    sephardic := false }

/-- A refugee who is a national of origin of an Ibero-American country. -/
def iberoRefugee : Local :=
  { spouse := false, refugee := true, bornHere := false, iberoamerican := true, listed := false
    sephardic := false }

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  decide

/-- The standard applicant on the first day needs ten years, under article 20 as worded in 1975.
-/
theorem ten_years_on_the_first_day :
    (cell.standard opening).1 = "residence" ∧
    (cell.standard opening).2 = .determined { residence := tenYears } [ten1975] := by
  decide +kernel

/-- Ten years in every wording, each version from the mirror's day. -/
theorem ten_years_in_every_wording :
    (cell.standard eve1982).2 = .determined { residence := tenYears } [ten1975] ∧
    (cell.standard day1982).2 = .determined { residence := tenYears } [ten1982] ∧
    (cell.standard eve1991).2 = .determined { residence := tenYears } [ten1982] ∧
    (cell.standard day1991).2 = .determined { residence := tenYears } [ten1991] ∧
    (cell.standard eve2003).2 = .determined { residence := tenYears } [ten1991] ∧
    (cell.standard day2003).2 = .determined { residence := tenYears } [ten2003] ∧
    (cell.standard later).1 = "residence" ∧
    (cell.standard later).2 = .determined { residence := tenYears } [ten2003] := by
  decide +kernel

/-- From 1978 to 1982: two years for one born in Spain who did not opt, and for a national of
origin of an Ibero-American country; the other classes have no period of their own. -/
theorem classes_from_1978 :
    cell.fire opening bornInSpain =
      ("born-in-spain",
        .determined { residence := twoYears } [two1975, option1954]) ∧
    cell.fire eve1982 bornInSpain =
      ("born-in-spain",
        .determined { residence := twoYears } [two1975, option1954]) ∧
    cell.fire opening iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [two1975]) ∧
    cell.fire opening spouseOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening refugeeOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening listedOnly = ("residence", .determined { residence := tenYears } [ten1975]) ∧
    cell.fire opening sephardicOnly =
      ("residence", .determined { residence := tenYears } [ten1975]) := by
  decide +kernel

/-- From 19 August 1982: one year for one born in Spain and for a spouse, two for the listed
nationals and Sephardic people, and none of their own for a refugee. -/
theorem classes_from_19_august_1982 :
    cell.fire day1982 bornInSpain =
      ("born-in-spain",
        .determined { residence := oneYear } [one1982, born1982]) ∧
    cell.fire day1982 spouseOnly =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire day1982 iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [two1982]) ∧
    cell.fire day1982 listedOnly =
      ("listed-country", .determined { residence := twoYears } [two1982]) ∧
    cell.fire day1982 sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [two1982]) ∧
    cell.fire day1982 refugeeOnly =
      ("residence", .determined { residence := tenYears } [ten1982]) := by
  decide +kernel

/-- From 7 January 1991: the same, and five years for a refugee. -/
theorem classes_from_7_january_1991 :
    cell.fire day1991 bornInSpain =
      ("born-in-spain",
        .determined { residence := oneYear } [one1991, born1991]) ∧
    cell.fire day1991 spouseOnly =
      ("spouse", .determined { residence := oneYear } [one1991, married1991]) ∧
    cell.fire day1991 iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 listedOnly =
      ("listed-country", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [shorter1991]) ∧
    cell.fire day1991 refugeeOnly =
      ("refugee", .determined { residence := fiveYears } [shorter1991]) := by
  decide +kernel

/-- From 9 January 2003: the same periods, citing the new wording. -/
theorem classes_from_9_january_2003 :
    cell.fire later bornInSpain =
      ("born-in-spain",
        .determined { residence := oneYear } [one2003, born2003]) ∧
    cell.fire later spouseOnly =
      ("spouse", .determined { residence := oneYear } [one2003, married2003]) ∧
    cell.fire later iberoOnly =
      ("ibero-american", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire later listedOnly =
      ("listed-country", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire later sephardicOnly =
      ("sephardic", .determined { residence := twoYears } [shorter2003]) ∧
    cell.fire later refugeeOnly =
      ("refugee", .determined { residence := fiveYears } [shorter2003]) := by
  decide +kernel

/-- An applicant in two classes needs only the shorter period: an Ibero-American spouse two years
before 19 August 1982 and one after it, one born in Spain who is also Ibero-American two years in
1978, a refugee born in Spain one year, and an Ibero-American refugee two. -/
theorem two_classes_at_once :
    cell.fire opening iberoSpouse =
      ("ibero-american", .determined { residence := twoYears } [two1975]) ∧
    cell.fire day1982 iberoSpouse =
      ("spouse", .determined { residence := oneYear } [one1982, married1982]) ∧
    cell.fire later iberoSpouse =
      ("spouse", .determined { residence := oneYear } [one2003, married2003]) ∧
    (cell.fire opening iberoNative).1 = "born-in-spain" ∧
    cell.fire later nativeRefugee =
      ("born-in-spain",
        .determined { residence := oneYear } [one2003, born2003]) ∧
    cell.fire later iberoRefugee =
      ("ibero-american", .determined { residence := twoYears } [shorter2003])
    := by
  decide +kernel

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
