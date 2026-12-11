import OWL.World.ES.Cells.CivicCitizenshipDual.Encoding

/-!
# Spain's dual citizenship: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- The first day of the cell, the day the Constitution came into force. -/
def opening : Date := { year := 1978, month := 12, day := 29 }

/-- The last day of article 22 as worded in 1975. -/
def eve1982 : Date := { year := 1982, month := 8, day := 18 }

/-- The first day of article 23 as worded on 19 August 1982. -/
def day1982 : Date := { year := 1982, month := 8, day := 19 }

/-- The last day of article 23 as worded on 19 August 1982. -/
def eve1991 : Date := { year := 1991, month := 1, day := 6 }

/-- The first day of article 24 as worded on 7 January 1991. -/
def day1991 : Date := { year := 1991, month := 1, day := 7 }

/-- The last day of article 24 as worded on 7 January 1991. -/
def eve2003 : Date := { year := 2003, month := 1, day := 8 }

/-- The first day of article 24 as worded on 9 January 2003. -/
def day2003 : Date := { year := 2003, month := 1, day := 9 }

/-- The first day of article 23 as worded on 1 October 2015, which adds the Sephardic exemption.
-/
def day2015 : Date := { year := 2015, month := 10, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 11 }

/-- The other nationality is that of a country the Civil Code lists. -/
def listedCountry : Local := { listed := true }

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  decide

/-- The standard question on the first day: the loss waits for two facts, a naturalised foreigner
renounces their nationality, and a person with two nationalities from birth keeps both. -/
theorem standard_question_on_the_first_day :
    (cell.standard opening).1 = "wording-1975" ∧
    (cell.standard opening).2 =
      .determined
        { acquiring := .undetermined [abroad, service]
          naturalising := .determined true [renounce1978]
          fromBirth := .determined true [loss1975, also1975] }
        [law, loss1975, effects1975, renounce1978] := by
  decide +kernel

/-- Until 18 August 1982 the loss waits for the three years abroad and for whether the citizen is
a man in active military service: the answer is none of the four consequences, and nothing is left
to a person. -/
theorem acquiring_waits_for_two_facts_until_august_1982 :
    (cell.standard opening).2.bind (·.acquiring) = .undetermined [abroad, service] ∧
    ((cell.standard opening).2.bind (·.acquiring)).value? = none ∧
    (cell.standard eve1982).1 = "wording-1975" ∧
    (cell.standard eve1982).2.bind (·.acquiring) = .undetermined [abroad, service] ∧
    humanPoints (cell.standard opening).2 = [] := by
  decide +kernel

/-- From 29 December 1978 to 18 August 1982, an Ibero-American country or the Philippines: both
the loss and the renunciation turn on the agreements, and the loss on article 11.3 too. -/
theorem listed_from_1978 :
    cell.fire opening listedCountry =
      ("listed-country",
        .determined
          { acquiring := .undetermined [agreements, constitution]
            naturalising := .undetermined [agreements]
            fromBirth := .determined true [loss1975, also1975] }
          [agreed1975, correlative1975, renounce1978, treaties]) ∧
    (cell.fire eve1982 listedCountry).1 = "listed-country" ∧
    humanPoints (cell.fire opening listedCountry).2 = [constitution] := by
  decide +kernel

/-- The wording of 19 August 1982 starts that day: the loss waits for the three years abroad, and
a person decides whether the acquisition was by reason of emigration. -/
theorem wording_of_19_august_1982 :
    (cell.standard day1982).1 = "wording-1982" ∧
    (cell.standard day1982).2 =
      .determined
        { acquiring := .undetermined [threeYears, emigration]
          naturalising := .determined true [renounce1982, residence1982]
          fromBirth := .determined true [minor1982] }
        [law, loss1982, minor1982, renounce1982, residence1982] ∧
    (cell.standard eve1991).1 = "wording-1982" ∧
    humanPoints (cell.standard day1982).2 = [emigration] := by
  decide +kernel

/-- From 19 August 1982 to 6 January 1991, a listed country: the citizen keeps the nationality,
and a naturalised foreigner still renounces theirs. -/
theorem listed_from_19_august_1982 :
    cell.fire day1982 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed1982]
            naturalising := .determined true [renounce1982, residence1982]
            fromBirth := .determined true [minor1982] }
          [listed1982, renounce1982, residence1982, minor1982]) ∧
    (cell.fire eve1991 listedCountry).1 = "listed-country" := by
  decide +kernel

/-- The wording of 7 January 1991 starts that day: the loss follows, with nothing the citizen can
do. -/
theorem wording_of_7_january_1991 :
    (cell.standard day1991).1 = "wording-1991" ∧
    (cell.standard day1991).2 =
      .determined
        { acquiring := .determined .loses [loss1991, three1991]
          naturalising := .determined true [common1991, renounce1991]
          fromBirth := .determined true [loss1991] }
        [law, loss1991, three1991, common1991, renounce1991] ∧
    (cell.standard eve2003).1 = "wording-1991" := by
  decide +kernel

/-- From 7 January 1991 to 8 January 2003, a listed country: the citizen keeps the nationality,
and a naturalised national of it need not renounce theirs. -/
theorem listed_from_7_january_1991 :
    cell.fire day1991 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed1991]
            naturalising := .determined false [common1991, renounce1991, exempt1991, listed1991]
            fromBirth := .determined true [loss1991] }
          [listed1991, common1991, renounce1991, exempt1991, loss1991]) ∧
    (cell.fire eve2003 listedCountry).1 = "listed-country" := by
  decide +kernel

/-- The wording of 9 January 2003 starts that day: a declaration within the three years keeps the
nationality. The wording of 1 October 2015 starts no version. -/
theorem wording_of_9_january_2003 :
    (cell.standard day2003).1 = "wording-2003" ∧
    (cell.standard day2003).2 =
      .determined
        { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
          naturalising := .determined true [common2003, renounce2003]
          fromBirth := .determined true [loss2003, abroad2003] }
        [law, loss2003, three2003, keep2003, common2003, renounce2003, abroad2003] ∧
    (cell.standard day2015).1 = "wording-2003" ∧
    (cell.standard later).1 = "wording-2003" := by
  decide +kernel

/-- From 9 January 2003, a listed country: the citizen keeps the nationality, and a naturalised
national of it need not renounce theirs. -/
theorem listed_from_9_january_2003 :
    cell.fire day2003 listedCountry =
      ("listed-country",
        .determined
          { acquiring := .determined .keeps [listed2003]
            naturalising := .determined false [common2003, renounce2003, exempt2003, listed2003]
            fromBirth := .determined true [loss2003, abroad2003] }
          [listed2003, common2003, renounce2003, exempt2003, loss2003, abroad2003]) ∧
    (cell.fire later listedCountry).1 = "listed-country" := by
  decide +kernel

/-- In every version the answer for a listed country differs from the general answer. -/
theorem listed_differs_from_the_general_answer :
    Same.same (cell.standard opening).2 (cell.fire opening listedCountry).2 = false ∧
    Same.same (cell.standard day1982).2 (cell.fire day1982 listedCountry).2 = false ∧
    Same.same (cell.standard day1991).2 (cell.fire day1991 listedCountry).2 = false ∧
    Same.same (cell.standard day2003).2 (cell.fire day2003 listedCountry).2 = false ∧
    ((cell.standard day1991).2.bind (·.acquiring)).value? = some .loses ∧
    ((cell.fire day1991 listedCountry).2.bind (·.acquiring)).value? = some .keeps := by
  decide +kernel

/-- A person with two nationalities from birth keeps both in every wording, whatever the other
country. -/
theorem from_birth_keeps_both_in_every_wording :
    ((cell.standard opening).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard day1982).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard day1991).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.standard later).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.fire opening listedCountry).2.bind (·.fromBirth)).value? = some true ∧
    ((cell.fire later listedCountry).2.bind (·.fromBirth)).value? = some true := by
  decide +kernel

end OWL.World.ES.Cells.CivicCitizenshipDual
