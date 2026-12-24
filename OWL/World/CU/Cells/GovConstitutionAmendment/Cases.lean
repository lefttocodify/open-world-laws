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
  { referendumMatter := false, unamendable := false, exceptional := false, rejectedBefore := false }

/-- A reform of a matter that article 228 names. -/
def onRights : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false, rejectedBefore := false }

/-- A reform of a pronouncement of article 229. -/
def onSocialism : Local :=
  { referendumMatter := false, unamendable := true, exceptional := false, rejectedBefore := false }

/-- A reform during an exceptional or disaster situation. -/
def inEmergency : Local :=
  { referendumMatter := false, unamendable := false, exceptional := true, rejectedBefore := false }

/-- A reform whose request the Assembly already rejected. -/
def triedAgain : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false, rejectedBefore := true }

/-- A reform of a matter of article 228 and of a pronouncement of article 229. -/
def rightsAndSocialism : Local :=
  { referendumMatter := true, unamendable := true, exceptional := false, rejectedBefore := false }

/-- A reform of a matter of article 228 during an exceptional situation. -/
def rightsInEmergency : Local :=
  { referendumMatter := true, unamendable := false, exceptional := true, rejectedBefore := false }

/-- A reform of a pronouncement of article 229 during an exceptional situation. -/
def socialismInEmergency : Local :=
  { referendumMatter := false, unamendable := true, exceptional := true, rejectedBefore := false }

/-- A reform of a matter of article 228 that was already rejected. -/
def rightsTriedAgain : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false, rejectedBefore := true }

/-- A reform already rejected, during an exceptional situation. -/
def againInEmergency : Local :=
  { referendumMatter := false, unamendable := false, exceptional := true, rejectedBefore := true }

/-- A reform to which every exception applies. -/
def everything : Local :=
  { referendumMatter := true, unamendable := true, exceptional := true, rejectedBefore := true }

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

/-- Before Ley 127/2019 the majority of the voters is left to a person, and waits for the electoral
law of 1992 too. From its first day only the question for a person is left. -/
theorem voters_majority_is_left_to_a_person :
    cell.fire firstDay onRights = ("referendum-matter", .undetermined [voters, law1992]) ∧
    cell.fire lastBeforeElectoral onRights =
      ("referendum-matter", .undetermined [voters, law1992]) ∧
    cell.fire electoralLaw onRights = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire assemblyLaw onRights = ("referendum-matter", .undetermined [voters]) ∧
    cell.fire day2026 onRights = ("referendum-matter", .undetermined [voters]) := by
  and_intros <;> rfl

/-- The pronouncements of article 229 can be reformed in no version. -/
theorem nothing_reforms_article_229_matters :
    cell.fire firstDay onSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw onSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 onSocialism = ("unamendable", .undetermined [never]) := by
  and_intros <;> rfl

/-- Ley 131/2019 bars a reform during an exceptional situation from its first day. Before it the
answer waits for the law to which articles 222 and 223 of the Constitution leave the effects. -/
theorem exceptional_situation_from_16_january_2020 :
    cell.fire firstDay inEmergency = ("exceptional-situation", .undetermined [situations]) ∧
    cell.fire lastBeforeElectoral inEmergency =
      ("exceptional-situation", .undetermined [situations]) ∧
    cell.fire electoralLaw inEmergency =
      ("exceptional-situation", .undetermined [situations]) ∧
    cell.fire lastBeforeAssembly inEmergency =
      ("exceptional-situation", .undetermined [situations]) ∧
    cell.fire assemblyLaw inEmergency =
      ("exceptional-situation", .undetermined [suspended]) := by
  and_intros <;> rfl

/-- Before Ley 131/2019 an exceptional situation prevails over the referendum of article 228. -/
theorem exceptional_situation_prevails_before_2020 :
    cell.fire firstDay rightsInEmergency =
      ("exceptional-situation", .undetermined [situations]) ∧
    cell.fire electoralLaw rightsInEmergency =
      ("exceptional-situation", .undetermined [situations]) := by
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
    cell.fire firstDay rightsAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire electoralLaw rightsAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 rightsAndSocialism = ("unamendable", .undetermined [never]) ∧
    cell.fire day2026 everything = ("unamendable", .undetermined [never]) := by
  and_intros <;> rfl

/-- During an exceptional situation no reform goes on, one that needs a referendum or one rejected
before included. -/
theorem exceptional_situation_prevails :
    cell.fire day2026 rightsInEmergency =
      ("exceptional-situation", .undetermined [suspended]) ∧
    cell.fire day2026 againInEmergency =
      ("exceptional-situation", .undetermined [suspended]) := by
  and_intros <;> rfl

/-- A rejected request is not taken up again, even on a matter of article 228. -/
theorem rejection_prevails_over_referendum :
    cell.fire day2026 rightsTriedAgain = ("rejected-before", .undetermined [refused]) := by
  and_intros <;> rfl

/-- The constitutional reform of 2025 changes nothing here: the answers are the same on each side of
its first day. -/
theorem reform_of_2025_changes_nothing :
    cell.fire { year := 2025, month := 7, day := 17 } ordinary =
      cell.fire { year := 2025, month := 7, day := 18 } ordinary ∧
    cell.fire { year := 2025, month := 7, day := 17 } onRights =
      cell.fire { year := 2025, month := 7, day := 18 } onRights := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovConstitutionAmendment
