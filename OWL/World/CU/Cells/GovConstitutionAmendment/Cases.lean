import OWL.World.CU.Cells.GovConstitutionAmendment.Encoding

/-!
# Cuba's constitutional amendment: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- The Constitution's first day. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 127/2019. -/
def lastBeforeElectoral : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127/2019. -/
def electoralLaw : Date := { year := 2019, month := 7, day := 13 }

/-- The last day before Ley 131/2019. -/
def lastBeforeAssembly : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of Ley 131/2019. -/
def assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A reform of a matter that no special rule protects. -/
def ordinary : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform of a matter that article 228 names and article 80 of the rules of 1996 does not, such
as the President's period of office. -/
def onPresident : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform of the rights that the Constitution enshrines, which both articles name. -/
def onRights : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false, rejectedBefore := false
    rulesOf1996 := true }

/-- A total reform, given only as what article 80 of the rules of 1996 calls it. -/
def total : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false, rejectedBefore := false
    rulesOf1996 := true }

/-- A reform of rights during an exceptional situation. -/
def rightsInEmergency : Local :=
  { referendumMatter := true, unamendable := false, exceptional := true, rejectedBefore := false
    rulesOf1996 := true }

/-- A reform of rights and of a pronouncement of article 229. -/
def rightsAndSocialism : Local :=
  { referendumMatter := true, unamendable := true, exceptional := false, rejectedBefore := false
    rulesOf1996 := true }

/-- A reform of a pronouncement of article 229. -/
def onSocialism : Local :=
  { referendumMatter := false, unamendable := true, exceptional := false, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform during an exceptional or disaster situation. -/
def inEmergency : Local :=
  { referendumMatter := false, unamendable := false, exceptional := true, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform whose request the Assembly already rejected. -/
def triedAgain : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false, rejectedBefore := true
    rulesOf1996 := false }

/-- A reform of a matter that only article 228 names and of a pronouncement of article 229. -/
def presidentAndSocialism : Local :=
  { referendumMatter := true, unamendable := true, exceptional := false, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform of a matter that only article 228 names during an exceptional situation. -/
def presidentInEmergency : Local :=
  { referendumMatter := true, unamendable := false, exceptional := true, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform of a pronouncement of article 229 during an exceptional situation. -/
def socialismInEmergency : Local :=
  { referendumMatter := false, unamendable := true, exceptional := true, rejectedBefore := false
    rulesOf1996 := false }

/-- A reform of a matter that only article 228 names that was already rejected. -/
def presidentTriedAgain : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false, rejectedBefore := true
    rulesOf1996 := false }

/-- A reform already rejected, during an exceptional situation. -/
def againInEmergency : Local :=
  { referendumMatter := false, unamendable := false, exceptional := true, rejectedBefore := true
    rulesOf1996 := false }

/-- A reform to which every exception applies. -/
def everything : Local :=
  { referendumMatter := true, unamendable := true, exceptional := true, rejectedBefore := true
    rulesOf1996 := true }

/-- From the Constitution's first day the Assembly adopts a reform by at least two thirds of all its
members, and nothing else is needed. -/
theorem two_thirds_from_10_april_2019 :
    (cell.standard firstDay).1 = "assembly-vote" ∧
    (cell.standard firstDay).2.value? =
      some { steps := [.vote .legislature
        [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]] } := by
  and_intros <;> rfl

/-- The same holds from the first day of Ley 127/2019. -/
theorem two_thirds_from_13_july_2019 :
    (cell.standard electoralLaw).1 = "assembly-vote" ∧
    (cell.standard electoralLaw).2.value? =
      some { steps := [.vote .legislature
        [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]] } := by
  and_intros <;> rfl

/-- The same holds in 2026, under Ley 131/2019 as well. -/
theorem two_thirds_in_2026 :
    (cell.standard day2026).1 = "assembly-vote" ∧
    (cell.standard day2026).2.value? =
      some { steps := [.vote .legislature
        [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]] } := by
  and_intros <;> rfl

/-- From 16 January 2020 the answer cites article 248 of Ley 131/2019 too, and the day before it
does not. -/
theorem assembly_law_cited_from_16_january_2020 :
    (cell.standard lastBeforeAssembly).2 =
      .determined { steps := [assemblyVote] } [c226] ∧
    (cell.standard assemblyLaw).2 =
      .determined { steps := [assemblyVote] } [c226, l248] := by
  and_intros <;> rfl

/-- The standard question is about a reform in no exception. -/
theorem standard_question_is_ordinary :
    cell.standard day2026 = cell.fire day2026 ordinary := by
  and_intros <;> rfl

/-- The majority of the voters is left to a person in every version for a matter that only article
228 names, and waits for no missing text. -/
theorem voters_majority_is_left_to_a_person :
    cell.fire firstDay onPresident = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire lastBeforeElectoral onPresident =
      ("referendum-matter", .undetermined [voters]) ∧
    cell.fire electoralLaw onPresident = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire assemblyLaw onPresident = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire day2026 onPresident = ("referendum-matter", .undetermined [voters]) := by
  and_intros <;> rfl

/-- Until 15 January 2020 a reform of rights, or a total one, needs the Assembly's two thirds and
then more than half of all who have the right to vote. -/
theorem rules_of_1996_count_all_voters :
    (cell.fire firstDay onRights).1 = "rules-of-1996" ∧
    (cell.fire firstDay onRights).2.value? =
      some { steps :=
        [.vote .legislature
          [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
         .vote .electorate
          [{ share := { num := 1, den := 2 }, base := .registeredVoters, bound := .moreThan }]] } ∧
    cell.fire lastBeforeElectoral onRights = cell.fire firstDay onRights ∧
    cell.fire electoralLaw onRights = cell.fire firstDay onRights ∧
    cell.fire lastBeforeAssembly onRights = cell.fire firstDay onRights ∧
    cell.fire firstDay total = cell.fire firstDay onRights ∧
    cell.fire lastBeforeAssembly total = cell.fire firstDay onRights := by
  and_intros <;> rfl

/-- From 16 January 2020 the rules of 1996 are repealed, and the count for a reform of rights is
left to a person too. -/
theorem rules_of_1996_end_with_the_assembly_law :
    cell.fire assemblyLaw onRights = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire day2026 onRights = ("referendum-matter", .undetermined [voters]) := by
  and_intros <;> rfl

/-- Before Ley 131/2019 article 229 and an exceptional situation prevail over the rules of 1996. -/
theorem what_prevails_over_the_rules_of_1996 :
    cell.fire firstDay rightsAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw rightsAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire firstDay rightsInEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire electoralLaw rightsInEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) := by
  and_intros <;> rfl

/-- The pronouncements of article 229 can be reformed in no version. -/
theorem nothing_reforms_article_229_matters :
    cell.fire firstDay onSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw onSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 onSocialism = ("unamendable", .undetermined [never]) := by
  and_intros <;> rfl

/-- Ley 131/2019 bars a reform during an exceptional situation from its first day. Before it the
text leaves the point to a person, and the special legislation is missing. -/
theorem exceptional_situation_from_16_january_2020 :
    cell.fire firstDay inEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire lastBeforeElectoral inEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire electoralLaw inEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire lastBeforeAssembly inEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire assemblyLaw inEmergency =
      ("exceptional-situation", .undetermined [suspended]) := by
  and_intros <;> rfl

/-- Before Ley 131/2019 an exceptional situation prevails over the referendum of article 228. -/
theorem exceptional_situation_prevails_before_2020 :
    cell.fire firstDay presidentInEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) ∧
    cell.fire electoralLaw presidentInEmergency =
      ("exceptional-situation", .undetermined [meanwhile, situations]) := by
  and_intros <;> rfl

/-- Before Ley 131/2019 article 229 prevails over an exceptional situation. -/
theorem article_229_prevails_before_2020 :
    cell.fire firstDay socialismInEmergency = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw socialismInEmergency = ("unamendable", .undetermined [never]) ∧
    cell.fire firstDay everything = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw everything = ("unamendable", .undetermined [never]) := by
  and_intros <;> rfl

/-- Ley 131/2019 bars a request already rejected from its first day. Before it no text read does,
and the general branch answers. -/
theorem rejected_request_from_16_january_2020 :
    (cell.fire firstDay triedAgain).1 = "assembly-vote" ∧
    (cell.fire lastBeforeAssembly triedAgain).1 = "assembly-vote" ∧
    cell.fire assemblyLaw triedAgain = ("rejected-before", .undetermined [refused]) := by
  and_intros <;> rfl

/-- A reform that also touches a pronouncement of article 229 is barred, whatever else applies: that
article allows it in no case. -/
theorem article_229_prevails :
    cell.fire firstDay presidentAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw presidentAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 presidentAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 everything = ("unamendable", .undetermined [never]) := by
  and_intros <;> rfl

/-- During an exceptional situation no reform goes on, one that needs a referendum or one rejected
before included. -/
theorem exceptional_situation_prevails :
    cell.fire day2026 presidentInEmergency =
      ("exceptional-situation", .undetermined [suspended]) ∧
    cell.fire day2026 againInEmergency =
      ("exceptional-situation", .undetermined [suspended]) := by
  and_intros <;> rfl

/-- A rejected request is not taken up again, even on a matter of article 228. -/
theorem rejection_prevails_over_referendum :
    cell.fire day2026 presidentTriedAgain = ("rejected-before", .undetermined [refused]) := by
  and_intros <;> rfl

/-- The constitutional reform of 2025 changes nothing here: the answers are the same on each side of
its first day. -/
theorem reform_of_2025_changes_nothing :
    cell.fire { year := 2025, month := 7, day := 17 } ordinary =
      cell.fire { year := 2025, month := 7, day := 18 } ordinary ∧
    cell.fire { year := 2025, month := 7, day := 17 } onPresident =
      cell.fire { year := 2025, month := 7, day := 18 } onPresident := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovConstitutionAmendment
