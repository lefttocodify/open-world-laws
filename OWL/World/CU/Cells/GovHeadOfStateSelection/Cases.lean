import OWL.World.CU.Cells.GovHeadOfStateSelection.Encoding

/-!
# Cuba's selection of the head of state: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- The first day of the Constitution of 2019. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley Electoral of 2019 came into force. -/
def lastBefore127 : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of the Ley Electoral of 2019. -/
def firstOf127 : Date := { year := 2019, month := 7, day := 13 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day before the Ley No. 136/2020 came into force. -/
def lastBefore136 : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def firstOf136 : Date := { year := 2020, month := 12, day := 24 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today the National Assembly elects the President, the Comisión de Candidaturas Nacional alone
presents the candidates, and the Assembly approves them before the vote. -/
theorem assembly_elects_from_the_commissions_list :
    (cell.standard day2026).1 = "assembly-election" ∧
    ((cell.standard day2026).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126, e224, n20, p8]) ∧
    ((cell.standard day2026).2.value?.map (·.nominate)) =
      some (.determined (.only [.actor (.other "Comisión de Candidaturas Nacional")])
        [e166, e221]) ∧
    ((cell.standard day2026).2.value?.map (·.vetting)) =
      some (.determined [.legislature] [e221approval, e141, e222]) := by
  and_intros <;> rfl

/-- Today's standard answer is finished: nothing in it is left open or to a person. -/
theorem standard_answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- On the Constitution's first day the Assembly already elects, and who puts candidates forward and
approves them is left to the electoral law to come. -/
theorem first_day_leaves_the_candidates_to_the_law :
    (cell.standard firstDay).1 = "assembly-election" ∧
    ((cell.standard firstDay).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126]) ∧
    ((cell.standard firstDay).2.value?.map (·.nominate)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) ∧
    ((cell.standard firstDay).2.value?.map (·.vetting)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The Ley Electoral settles who presents the candidates from 13 July 2019, and not the day before.
-/
theorem electoral_law_settles_the_nomination :
    ((cell.standard lastBefore127).2.value?.map (·.nominate)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) ∧
    ((cell.standard firstOf127).2.value?.map (·.nominate)) =
      some (.determined (.only [.actor (.other "Comisión de Candidaturas Nacional")])
        [e166, e221]) := by
  and_intros <;> rfl

/-- The Ley Electoral settles who approves the candidates from 13 July 2019, and not the day before.
-/
theorem electoral_law_settles_the_approval :
    ((cell.standard lastBefore127).2.value?.map (·.vetting)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) ∧
    ((cell.standard firstOf127).2.value?.map (·.vetting)) =
      some (.determined [.legislature] [e221approval, e141, e222]) ∧
    (cell.standard firstOf127).1 = "assembly-election" := by
  and_intros <;> rfl

/-- The Ley No. 131/2019 backs the election by the Assembly from 16 January 2020, and not the day
before. -/
theorem law_131_joins_the_method :
    (cell.standard lastBefore131).1 = "assembly-election" ∧
    ((cell.standard lastBefore131).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126, e224]) ∧
    (cell.standard firstOf131).1 = "assembly-election" ∧
    ((cell.standard firstOf131).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126, e224, n20]) := by
  and_intros <;> rfl

/-- The Ley No. 136/2020 backs the election by the Assembly from 24 December 2020, and not the day
before. -/
theorem law_136_joins_the_method :
    ((cell.standard lastBefore136).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126, e224, n20]) ∧
    (cell.standard firstOf136).1 = "assembly-election" ∧
    ((cell.standard firstOf136).2.value?.map (·.method)) =
      some (.determined (.indirect .legislature) [a109, a126, e224, n20, p8]) := by
  and_intros <;> rfl

/-- The reform of article 127 on 18 July 2025 leaves the answer as it was the day before. -/
theorem same_after_the_reform_of_2025 :
    (cell.standard { year := 2025, month := 7, day := 18 }).1 = "assembly-election" ∧
    (cell.standard { year := 2025, month := 7, day := 18 }).2 =
      (cell.standard { year := 2025, month := 7, day := 17 }).2 := by
  and_intros <;> rfl

/-- The interim President holds the office as President of the National Assembly, so no one is
nominated: from the first day of the Constitution. -/
theorem interim_goes_with_the_assembly_constitution :
    (cell.fire firstDay
      { holding := .interim, exceptional := false }).1 = "interim-president" ∧
    ((cell.fire firstDay
      { holding := .interim, exceptional := false }).2.value?.map (·.method)) =
      some (.determined
        (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
        [a131interim]) ∧
    ((cell.fire firstDay
      { holding := .interim, exceptional := false }).2.value?.map (·.nominate)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) ∧
    ((cell.fire firstDay
      { holding := .interim, exceptional := false }).2.value?.map (·.vetting)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) := by
  and_intros <;> rfl

/-- The interim President holds the office as President of the National Assembly, so no one is
nominated: under the Ley Electoral. -/
theorem interim_goes_with_the_assembly_electoral_law :
    (cell.fire firstOf127
      { holding := .interim, exceptional := false }).1 = "interim-president" ∧
    ((cell.fire firstOf127
      { holding := .interim, exceptional := false }).2.value?.map (·.method)) =
      some (.determined
        (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
        [a131interim]) ∧
    ((cell.fire firstOf127
      { holding := .interim, exceptional := false }).2.value?.map (·.nominate)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) ∧
    ((cell.fire firstOf127
      { holding := .interim, exceptional := false }).2.value?.map (·.vetting)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) := by
  and_intros <;> rfl

/-- The interim President holds the office as President of the National Assembly, so no one is
nominated: on the last day before the Ley No. 136/2020. -/
theorem interim_goes_with_the_assembly_law_131 :
    (cell.fire lastBefore136
      { holding := .interim, exceptional := false }).1 = "interim-president" ∧
    ((cell.fire lastBefore136
      { holding := .interim, exceptional := false }).2.value?.map (·.method)) =
      some (.determined
        (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
        [a131interim]) ∧
    ((cell.fire lastBefore136
      { holding := .interim, exceptional := false }).2.value?.map (·.nominate)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) ∧
    ((cell.fire lastBefore136
      { holding := .interim, exceptional := false }).2.value?.map (·.vetting)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim]) := by
  and_intros <;> rfl

/-- The Ley No. 136/2020 repeats the interim rule from its first day. -/
theorem interim_goes_with_the_assembly_law_136 :
    (cell.fire firstOf136
      { holding := .interim, exceptional := false }).1 = "interim-president" ∧
    ((cell.fire firstOf136
      { holding := .interim, exceptional := false }).2.value?.map (·.method)) =
      some (.determined
        (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
        [a131interim, p14]) ∧
    ((cell.fire firstOf136
      { holding := .interim, exceptional := false }).2.value?.map (·.nominate)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim, p14]) ∧
    ((cell.fire firstOf136
      { holding := .interim, exceptional := false }).2.value?.map (·.vetting)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim, p14]) := by
  and_intros <;> rfl

/-- A person in both classes: the interim President of an exceptional situation is answered by the
interim rule. -/
theorem interim_during_an_exceptional_situation :
    (cell.fire day2026
      { holding := .interim, exceptional := true }).1 = "interim-president" ∧
    ((cell.fire day2026
      { holding := .interim, exceptional := true }).2.value?.map (·.method)) =
      some (.determined
        (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
        [a131interim, p14]) ∧
    ((cell.fire day2026
      { holding := .interim, exceptional := true }).2.value?.map (·.nominate)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim, p14]) ∧
    ((cell.fire day2026
      { holding := .interim, exceptional := true }).2.value?.map (·.vetting)) =
      some (.notApplicable
        "The interim office goes with that of President of the National Assembly."
        [a131interim, p14]) := by
  and_intros <;> rfl

/-- Before the Ley Electoral, who elects during an exceptional situation is left to a person, and
the candidates to the law to come. -/
theorem exceptional_situation_before_the_electoral_law :
    (cell.fire lastBefore127
      { holding := .elected, exceptional := true }).1 = "exceptional-situation" ∧
    ((cell.fire lastBefore127
      { holding := .elected, exceptional := true }).2.value?.map (·.method)) =
      some (.undetermined [elector, councilRules]) ∧
    ((cell.fire lastBefore127
      { holding := .elected, exceptional := true }).2.value?.map (·.nominate)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) ∧
    ((cell.fire lastBefore127
      { holding := .elected, exceptional := true }).2.value?.map (·.vetting)) =
      some (.delegated (.body .legislature) [a109law, transitional1]) := by
  and_intros <;> rfl

/-- Under the Ley Electoral, who elects, presents and approves during an exceptional situation is
left to a person. -/
theorem exceptional_situation_under_the_electoral_law :
    (cell.fire firstOf127
      { holding := .elected, exceptional := true }).1 = "exceptional-situation" ∧
    ((cell.fire firstOf127
      { holding := .elected, exceptional := true }).2.value?.map (·.method)) =
      some (.undetermined [elector, councilRules]) ∧
    ((cell.fire firstOf127
      { holding := .elected, exceptional := true }).2.value?.map (·.nominate)) =
      some (.undetermined [candidates, councilRules]) ∧
    ((cell.fire firstOf127
      { holding := .elected, exceptional := true }).2.value?.map (·.vetting)) =
      some (.undetermined [candidates, councilRules]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 131/2019 the question who elects during an exceptional situation
still rests on the Constitution. -/
theorem exceptional_situation_last_day_before_law_131 :
    (cell.fire lastBefore131
      { holding := .elected, exceptional := true }).1 = "exceptional-situation" ∧
    ((cell.fire lastBefore131
      { holding := .elected, exceptional := true }).2.value?.map (·.method)) =
      some (.undetermined [elector, councilRules]) ∧
    ((cell.fire lastBefore131
      { holding := .elected, exceptional := true }).2.value?.map (·.nominate)) =
      some (.undetermined [candidates, councilRules]) ∧
    ((cell.fire lastBefore131
      { holding := .elected, exceptional := true }).2.value?.map (·.vetting)) =
      some (.undetermined [candidates, councilRules]) := by
  and_intros <;> rfl

/-- From the Ley No. 131/2019 the Assembly ceases its functions, and who elects is still left to a
person. -/
theorem exceptional_situation_since_law_131 :
    (cell.fire firstOf131
      { holding := .elected, exceptional := true }).1 = "exceptional-situation" ∧
    ((cell.fire firstOf131
      { holding := .elected, exceptional := true }).2.value?.map (·.method)) =
      some (.undetermined [electorSince2020, councilRules]) ∧
    ((cell.fire firstOf131
      { holding := .elected, exceptional := true }).2.value?.map (·.nominate)) =
      some (.undetermined [candidates, councilRules]) ∧
    ((cell.fire firstOf131
      { holding := .elected, exceptional := true }).2.value?.map (·.vetting)) =
      some (.undetermined [candidates, councilRules]) := by
  and_intros <;> rfl

/-- Who elects during an exceptional situation is left to a person today too. -/
theorem exceptional_situation_today :
    (cell.fire day2026
      { holding := .elected, exceptional := true }).1 = "exceptional-situation" ∧
    ((cell.fire day2026
      { holding := .elected, exceptional := true }).2.value?.map (·.method)) =
      some (.undetermined [electorSince2020, councilRules]) ∧
    ((cell.fire day2026
      { holding := .elected, exceptional := true }).2.value?.map (·.nominate)) =
      some (.undetermined [candidates, councilRules]) ∧
    ((cell.fire day2026
      { holding := .elected, exceptional := true }).2.value?.map (·.vetting)) =
      some (.undetermined [candidates, councilRules]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateSelection
