import OWL.World.CU.Cells.CivicCandidacyIndependent.Encoding

/-!
# Cuba's independent candidacy: cases

Each case is a theorem that the kernel checks. They pin, in each version, who nominates a candidate
for the National Assembly, that no text sets a deposit, and which bodies check the nominations; what
stands in the way of the answer for the head of state and the upper chamber; and the seat that the
municipal delegates fill.
-/

namespace OWL.World.CU.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- The first day of the cell, when Ley 72/1992 came into force. -/
def first : Date := { year := 1992, month := 11, day := 2 }

/-- The last day before the Assembly's rules of 1996. -/
def before1996 : Date := { year := 1996, month := 12, day := 26 }

/-- The first day of the Assembly's rules of 1996. -/
def rules : Date := { year := 1996, month := 12, day := 27 }

/-- The last day before the Constitution of 2019. -/
def before2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def constitution : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 72/1992. -/
def eve : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127/2019. -/
def law : Date := { year := 2019, month := 7, day := 13 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- On the first day of Ley 72/1992 a citizen may stand for deputy without a party. A municipal
assembly nominates, no text sets a deposit, the candidature commission judges whom to propose, and
the electoral body checks the requirements. -/
theorem without_a_party_under_ley_72 :
    (cell.standard first).1 = "municipal-nomination" ∧
    (cell.standard first).2.value?.map (·.lowerChamber) =
      some (.determined
        (.independent
          (.determined [.actor (.other "Asamblea Municipal del Poder Popular")]
            [e10, e92, e92refuse])
          (.noRule depositSearches [e92])
          (.determined
            [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
            [e68, e86, e87, e91, e88, e22]))
        [e14, e8, e10, e92, e86]) := by
  and_intros <;> rfl

/-- The same standing holds, citing the Assembly's rules from 27 December 1996 and the Constitution
from 10 April 2019, until the last day of Ley 72/1992. -/
theorem the_same_standing_until_12_july_2019 :
    (cell.standard before1996).2 = (cell.standard first).2 ∧
    (cell.standard rules).1 = "municipal-nomination" ∧
    (cell.standard rules).2.value?.map (·.lowerChamber) =
      some (.determined
        (.independent
          (.determined [.actor (.other "Asamblea Municipal del Poder Popular")]
            [e10, e92, e92refuse])
          (.noRule depositSearches [e92])
          (.determined
            [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
            [e68, e86, e87, e91, e88, e22]))
        [e14, r2, e8, e10, e92, e86]) ∧
    (cell.standard before2019).2 = (cell.standard rules).2 ∧
    (cell.standard constitution).1 = "municipal-nomination" ∧
    (cell.standard constitution).2.value?.map (·.lowerChamber) =
      some (.determined
        (.independent
          (.determined [.actor (.other "Asamblea Municipal del Poder Popular")]
            [e10, e92, e92refuse])
          (.noRule depositSearches [e92])
          (.determined
            [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
            [e68, e86, e87, e91, e88, e22]))
        [c104, c207, e14, e8, e10, e92, e86]) ∧
    (cell.standard eve).2 = (cell.standard constitution).2 := by
  and_intros <;> rfl

/-- From 13 July 2019 Ley 127/2019 gives the same answer in its own articles, and still does in
2026. -/
theorem without_a_party_under_ley_127 :
    (cell.standard law).1 = "municipal-nomination" ∧
    (cell.standard law).2.value?.map (·.lowerChamber) =
      some (.determined
        (.independent
          (.determined [.actor (.other "Asamblea Municipal del Poder Popular")]
            [l11, l166, l191, l196])
          (.noRule depositSearches [l196])
          (.determined
            [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
            [l153, l177, l180, l183, l185, l35]))
        [c104, c207, l21, l11, l166, l180]) ∧
    (cell.standard day2026).2 = (cell.standard law).2 := by
  and_intros <;> rfl

/-- Until 9 April 2019 the head of state waits for the Constitution of 1976. From the Constitution
of 2019 the National Assembly elects the President, and the voters do not. -/
theorem the_head_of_state :
    (cell.standard first).2.value?.map (·.headOfState) = some (.undetermined [formerHead]) ∧
    (cell.standard before2019).2.value?.map (·.headOfState) =
      some (.undetermined [formerHead]) ∧
    (cell.standard constitution).2.value?.map (·.headOfState) =
      some (.notApplicable "The head of state is the President of the Republic, whom the Asamblea \
        Nacional del Poder Popular elects from among its deputies." [c125, c126]) ∧
    (cell.standard day2026).2.value?.map (·.headOfState) =
      (cell.standard constitution).2.value?.map (·.headOfState) := by
  and_intros <;> rfl

/-- Until 26 December 1996 whether there was an upper chamber waits for the Constitution of 1976.
From the Assembly's rules on there is none. -/
theorem the_upper_chamber :
    (cell.standard before1996).2.value?.map (·.upperChamber) =
      some (.undetermined [former]) ∧
    (cell.standard rules).2.value?.map (·.upperChamber) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [r2]) ∧
    (cell.standard constitution).2.value?.map (·.upperChamber) =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    (cell.standard day2026).2.value?.map (·.upperChamber) =
      (cell.standard constitution).2.value?.map (·.upperChamber) := by
  and_intros <;> rfl

/-- What stands in the way of the standard answer in each version: two gaps, then one, then none. No
point is left to a person. -/
theorem the_blockers_of_the_standard_answer :
    blockersOf (cell.standard first).2 = [formerHead, former] ∧
    blockersOf (cell.standard rules).2 = [formerHead] ∧
    blockersOf (cell.standard constitution).2 = [] ∧
    blockersOf (cell.standard law).2 = [] ∧
    humanPoints (cell.standard first).2 = [] := by
  and_intros <;> rfl

/-- Under Ley 72/1992 the voters do not vote for a vacant seat that the municipal assembly fills as
an electoral college, so no one stands before them for it. -/
theorem a_vacant_seat_under_ley_72 :
    (cell.fire first { college := true }).1 = "vacant-seat" ∧
    (cell.fire first { college := true }).2.value?.map (·.lowerChamber) =
      some (.notApplicable "The municipal assembly, constituted as an electoral college, elects \
        the deputy to this seat, and the voters do not." [e125, e153]) ∧
    (cell.fire before1996 { college := true }).2 = (cell.fire first { college := true }).2 ∧
    (cell.fire rules { college := true }).1 = "vacant-seat" ∧
    (cell.fire rules { college := true }).2.value?.map (·.lowerChamber) =
      (cell.fire first { college := true }).2.value?.map (·.lowerChamber) ∧
    (cell.fire before2019 { college := true }).2 = (cell.fire rules { college := true }).2 ∧
    (cell.fire constitution { college := true }).1 = "vacant-seat" ∧
    (cell.fire eve { college := true }).2.value?.map (·.lowerChamber) =
      some (.notApplicable "The municipal assembly, constituted as an electoral college, elects \
        the deputy to this seat, and the voters do not." [c210, e125, e153]) := by
  and_intros <;> rfl

/-- The same under Ley 127/2019. -/
theorem a_vacant_seat_under_ley_127 :
    (cell.fire law { college := true }).1 = "vacant-seat" ∧
    (cell.fire law { college := true }).2.value?.map (·.lowerChamber) =
      some (.notApplicable "The municipal delegates, constituted as an electoral college, elect \
        the deputy to this seat, and the voters do not." [c210, l211, l232]) ∧
    (cell.fire day2026 { college := true }).2 = (cell.fire law { college := true }).2 := by
  and_intros <;> rfl

/-- For a vacant seat the other two offices are answered as in the standard question. -/
theorem the_other_offices_for_a_vacant_seat :
    blockersOf (cell.fire first { college := true }).2 = [formerHead, former] ∧
    blockersOf (cell.fire rules { college := true }).2 = [formerHead] ∧
    (cell.fire law { college := true }).2.value?.map (·.headOfState) =
      (cell.standard law).2.value?.map (·.headOfState) ∧
    (cell.fire law { college := true }).2.value?.map (·.upperChamber) =
      (cell.standard law).2.value?.map (·.upperChamber) := by
  and_intros <;> rfl

/-- A commission free to choose whom it proposes is not one bound to accept whoever meets the
requirements. -/
theorem the_commission_judges_and_does_not_only_check :
    Same.same (Vetting.judgment (.other "Comisión de Candidaturas Nacional"))
      (Vetting.formal (.other "Comisión de Candidaturas Nacional")) = false := by
  and_intros <;> rfl

/-- The day before Ley 72/1992 came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 11, day := 1 }).2 = true := by
  and_intros <;> rfl

/-- Ley 131/2019, from 16 January 2020, and the constitutional reform of 18 July 2025 change
nothing: the answer is the same on each side of both days. -/
theorem two_later_laws_change_nothing :
    (cell.standard { year := 2020, month := 1, day := 15 }).2 =
      (cell.standard { year := 2020, month := 1, day := 16 }).2 ∧
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCandidacyIndependent
