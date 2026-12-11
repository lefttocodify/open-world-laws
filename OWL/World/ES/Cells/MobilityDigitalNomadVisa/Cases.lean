import OWL.World.ES.Cells.MobilityDigitalNomadVisa.Encoding

/-!
# Spain's remote work visa: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- The first day of the cell and of its first version. -/
def opening : Date := { year := 2022, month := 12, day := 23 }

/-- The last day of the first version. -/
def eve : Date := { year := 2023, month := 5, day := 9 }

/-- The first day of the version of 10 May 2023. -/
def reform : Date := { year := 2023, month := 5, day := 10 }

/-- A day in June 2026. -/
def later : Date := { year := 2026, month := 6, day := 1 }

/-- The standard applicant, in Spain regularly. -/
def resident : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := true, unmet := false, threat := false }

/-- Three years of experience exactly, with no degree, vocational training or business school. -/
def experienced : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 3, hasDegree := false, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- Two years of experience, with no degree, vocational training or business school. -/
def novice : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 2, hasDegree := false, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- Two years of experience and a university degree. -/
def graduate : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- Two years of experience and vocational training or a business school, with no degree. -/
def trained : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 2, hasDegree := false, meetsIncome := true
    training := true, inSpain := false, unmet := false, threat := false }

/-- A graduate of two years' experience, two months of remote work and a report of a threat. -/
def doubtful : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := true }

/-- A graduate of two years' experience, in Spain regularly, with a report of a threat. -/
def doubtfulResident : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := true, unmet := false, threat := true }

/-- A graduate of two years' experience, aged 17. -/
def young : Local :=
  { age := 17, monthsRemote := 12, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- A graduate of two years' experience, aged 18. -/
def graduateEighteen : Local :=
  { age := 18, monthsRemote := 12, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- A graduate of two years' experience, with three months of remote work. -/
def graduateQuarter : Local :=
  { age := 35, monthsRemote := 3, yearsExperience := 2, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, aged 17. -/
def minor : Local :=
  { age := 17, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, aged 18. -/
def adult : Local :=
  { age := 18, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, with an income below the minimum. -/
def poor : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := false
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, failing a requirement the topic's facts do not give. -/
def failing : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := true, threat := false }

/-- The standard applicant, with two months of remote work. -/
def recent : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, with two months of remote work, in Spain regularly. -/
def recentResident : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := true, unmet := false, threat := false }

/-- The standard applicant, with two months of remote work and a report of a threat. -/
def recentFlagged : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := true }

/-- The standard applicant, with three months of remote work. -/
def quarter : Local :=
  { age := 35, monthsRemote := 3, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := false }

/-- The standard applicant, with a report of a threat. -/
def flagged : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := false, unmet := false, threat := true }

/-- The standard applicant, in Spain regularly, with a report of a threat. -/
def flaggedResident : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true
    training := false, inSpain := true, unmet := false, threat := true }

/-- The day before the cell's first day is outside its coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2022, month := 12, day := 22 }).1 = "outside-coverage" := by
  decide

/-- The standard question on the first day: the applicant, taken to be abroad, may apply; the
minimum income waits for the instructions, and the grant of the visa for the law it is issued
under. -/
theorem standard_applicant_on_the_first_day :
    (cell.standard opening).1 = "visa" ∧
    (cell.standard opening).2 =
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .undetermined [visa] }
        [teleworkers2022, qualified, abroad] := by
  decide +kernel

/-- The first version runs to 9 May 2023, and the version of 10 May 2023 cites the new wording of
article 61.1 from that day. -/
theorem new_wording_from_10_may_2023 :
    (cell.standard eve).2 =
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .undetermined [visa] }
        [teleworkers2022, qualified, abroad] ∧
    (cell.standard reform).1 = "visa" ∧
    (cell.standard reform).2 =
      .determined
        { mayApply := .determined true [qualified]
          income := .undetermined [instructions]
          granted := .undetermined [visa] }
        [teleworkers2023, qualified, abroad] := by
  decide +kernel

/-- An applicant in Spain regularly applies for the authorisation, which the Act grants on the
requirements of article 74 ter and by silence under article 76.1, in both versions. -/
theorem authorisation_for_an_applicant_in_spain :
    (cell.fire opening resident).1 = "authorisation" ∧
    (cell.fire opening resident).2.bind (·.granted) = .determined true [besides, silence2022] ∧
    (cell.fire later resident).1 = "authorisation" ∧
    (cell.fire later resident).2.bind (·.granted) = .determined true [besides, silence2023] := by
  decide +kernel

/-- Three years of professional experience is enough to apply without a degree; two, with no
degree, vocational training or business school, is not, and the grant does not arise. -/
theorem three_years_of_experience :
    (cell.fire opening experienced).1 = "visa" ∧
    (cell.fire later experienced).1 = "visa" ∧
    (cell.fire opening novice).1 = "no-route" ∧
    (cell.fire opening novice).2.bind (·.mayApply) = .determined false [qualified] ∧
    (cell.fire opening novice).2.bind (·.granted) =
      .notApplicable "The applicant may not apply." [qualified] ∧
    (cell.fire later novice).1 = "no-route" ∧
    (cell.fire later novice).2.bind (·.mayApply) = .determined false [qualified] := by
  decide +kernel

/-- With fewer than three years, a degree, vocational training or a business school lets the
applicant apply only if it is of recognised standing, which is left to a person; the grant waits
for that and for the visa's law. -/
theorem graduates_wait_for_recognised_standing :
    (cell.fire opening graduate).1 = "recognised-standing" ∧
    (cell.fire opening graduate).2.bind (·.mayApply) = .undetermined [standing] ∧
    (cell.fire opening graduate).2.bind (·.granted) = .undetermined [standing, visa] ∧
    (cell.fire opening trained).1 = "recognised-standing" ∧
    (cell.fire opening trained).2.bind (·.mayApply) = .undetermined [standing] ∧
    (cell.fire later graduate).1 = "recognised-standing" ∧
    (cell.fire later trained).2.bind (·.granted) = .undetermined [standing, visa] := by
  decide +kernel

/-- For a graduate, the grant lists every point that stands in its way once the standing is
settled; where a requirement fails, only the standing does. -/
theorem graduates_list_every_point :
    (cell.fire later doubtful).2.bind (·.granted) =
      .undetermined [standing, relationship, judgment, visa] ∧
    (cell.fire later doubtfulResident).2.bind (·.granted) = .undetermined [standing, judgment] ∧
    (cell.fire opening doubtful).2.bind (·.granted) =
      .undetermined [standing, relationship, visa] ∧
    (cell.fire opening doubtfulResident).2.bind (·.granted) = .undetermined [standing] ∧
    (cell.fire later young).2.bind (·.granted) = .undetermined [standing] := by
  decide +kernel

/-- For a graduate, the age of 18 and three months of remote work are the same boundaries as for
an applicant with three years of experience: at 17 the grant waits for the standing alone, at 18
it waits for the law of the visa too, and three months of remote work leave no question on the
relationship. -/
theorem graduates_at_eighteen_and_three_months :
    (cell.fire opening young).2.bind (·.granted) = .undetermined [standing] ∧
    (cell.fire opening graduateEighteen).2.bind (·.granted) = .undetermined [standing, visa] ∧
    (cell.fire later graduateEighteen).2.bind (·.granted) = .undetermined [standing, visa] ∧
    (cell.fire opening graduateQuarter).2.bind (·.granted) = .undetermined [standing, visa] ∧
    (cell.fire later graduateQuarter).2.bind (·.granted) = .undetermined [standing, visa] := by
  decide +kernel

/-- Under 18 an applicant who may apply does not get the permit; at 18 the requirement is met. -/
theorem eighteen_is_old_enough :
    (cell.fire opening minor).1 = "under-age" ∧
    (cell.fire opening minor).2.bind (·.granted) =
      .determined false [general2022, adult2022] ∧
    (cell.fire later minor).1 = "under-age" ∧
    (cell.fire later minor).2.bind (·.granted) = .determined false [general2023, adult2023] ∧
    (cell.fire opening adult).1 = "visa" ∧
    (cell.fire later adult).1 = "visa" := by
  decide +kernel

/-- An income below the minimum fails the sufficient resources of article 62.3 f). -/
theorem income_below_the_minimum :
    (cell.fire opening poor).1 = "income-too-low" ∧
    (cell.fire opening poor).2.bind (·.granted) =
      .determined false [general2022, resources2022] ∧
    (cell.fire later poor).1 = "income-too-low" ∧
    (cell.fire later poor).2.bind (·.granted) =
      .determined false [general2023, resources2023] := by
  decide +kernel

/-- A requirement of article 62.3 a), c), d) or e) or of article 74 ter a) that fails. -/
theorem a_requirement_unmet :
    (cell.fire opening failing).1 = "requirement-unmet" ∧
    (cell.fire opening failing).2.bind (·.granted) =
      .determined false
        [general2022, irregular2022, record2022, refusable2022, insured2022, besides, activity] ∧
    (cell.fire later failing).1 = "requirement-unmet" ∧
    (cell.fire later failing).2.bind (·.granted) =
      .determined false
        [general2023, irregular2023, record2023, refusable2023, insured2023, besides,
          activity] := by
  decide +kernel

/-- Fewer than three months of remote work leaves the length of the relationship with the
company outside Spain as a missing fact; three months meet article 74 ter c) and d). -/
theorem three_months_of_remote_work :
    (cell.fire opening recent).1 = "short-remote-work" ∧
    (cell.fire opening recent).2.bind (·.granted) = .undetermined [relationship, visa] ∧
    (cell.fire opening recentResident).2.bind (·.granted) = .undetermined [relationship] ∧
    (cell.fire later recent).1 = "short-remote-work" ∧
    (cell.fire later recentResident).2.bind (·.granted) = .undetermined [relationship] ∧
    (cell.fire later recentFlagged).2.bind (·.granted) =
      .undetermined [relationship, judgment, visa] ∧
    (cell.fire opening quarter).1 = "visa" ∧
    (cell.fire later quarter).1 = "visa" := by
  decide +kernel

/-- Article 62.7 applies from 10 May 2023: before it a report of a threat changes nothing, and
from it the competent body's judgment stands in the way. -/
theorem a_threat_from_10_may_2023 :
    (cell.fire eve flagged).1 = "visa" ∧
    (cell.fire eve flaggedResident).1 = "authorisation" ∧
    (cell.fire reform flagged).1 = "threat" ∧
    (cell.fire reform flagged).2.bind (·.granted) = .undetermined [judgment, visa] ∧
    (cell.fire reform flaggedResident).1 = "threat" ∧
    (cell.fire reform flaggedResident).2.bind (·.granted) = .undetermined [judgment] := by
  decide +kernel

/-- The minimum income waits for the competent bodies' instructions for every applicant, those
who may not apply too. -/
theorem income_waits_for_the_instructions :
    (cell.standard opening).2.bind (·.income) = .undetermined [instructions] ∧
    (cell.standard later).2.bind (·.income) = .undetermined [instructions] ∧
    (cell.fire later novice).2.bind (·.income) = .undetermined [instructions] ∧
    (cell.fire later resident).2.bind (·.income) = .undetermined [instructions] := by
  decide +kernel

/-- The human points of a graduate's answer: the standing, once for applying and once for the
grant. -/
theorem graduates_human_points :
    humanPoints (cell.fire later graduate).2 = [standing, standing] := by
  decide +kernel

end OWL.World.ES.Cells.MobilityDigitalNomadVisa
