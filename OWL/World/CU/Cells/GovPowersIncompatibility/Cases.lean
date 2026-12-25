import OWL.World.CU.Cells.GovPowersIncompatibility.Encoding

/-!
# Cuba's incompatible offices: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- The first day of the Reglamento of 1996. -/
def reglamentoFirst : Date := { year := 1996, month := 12, day := 27 }

/-- The day before the Ley No. 82. -/
def lastBefore82 : Date := { year := 1997, month := 12, day := 31 }

/-- The first day of the Ley No. 82. -/
def firstOf82 : Date := { year := 1998, month := 1, day := 1 }

/-- The day before the Decreto-Ley No. 272. -/
def lastBefore272 : Date := { year := 2010, month := 8, day := 12 }

/-- The first day of the Decreto-Ley No. 272. -/
def firstOf272 : Date := { year := 2010, month := 8, day := 13 }

/-- The day before the Constitution of 2019. -/
def lastBefore2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOf2019 : Date := { year := 2019, month := 4, day := 10 }

/-- A day in August 2019, after the Ley No. 127 and before its bodies are elected. -/
def august2019 : Date := { year := 2019, month := 8, day := 1 }

/-- The day before the Ley No. 131. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The last day of the Ley No. 82. -/
def lastOf82 : Date := { year := 2021, month := 12, day := 31 }

/-- The first day of Ley 140. -/
def firstOf140 : Date := { year := 2022, month := 1, day := 1 }

/-- The day before the Ley 189. -/
def lastOfBan : Date := { year := 2026, month := 9, day := 24 }

/-- The first day of the Ley 189. -/
def firstOf189 : Date := { year := 2026, month := 9, day := 25 }

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today a member of the Government may be a deputy; whether a judge may be one is a gap, and
whether a judge may join the Government is left to a person. -/
theorem today :
    (cell.standard december2026).1 = "ministers-and-judges" ∧
    (cell.standard december2026).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard december2026).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [article63]) ∧
    (cell.standard december2026).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [leave]) := by
  and_intros <;> rfl

/-- The ban on judges in the Government ends on 25 September 2026. -/
theorem first_day_of_189 :
    (cell.standard lastOfBan).1 = "ministers-and-judges" ∧
    (cell.standard lastOfBan).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard lastOfBan).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [t63two]) ∧
    (cell.standard lastOfBan).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [t63one, c133]) ∧
    (cell.standard firstOf189).1 = "ministers-and-judges" ∧
    (cell.standard firstOf189).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard firstOf189).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [article63]) ∧
    (cell.standard firstOf189).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [leave]) := by
  and_intros <;> rfl

/-- Ley 140 takes the place of the Ley No. 82 on 1 January 2022, with the same answers. -/
theorem first_day_of_140 :
    (cell.standard lastOf82).1 = "ministers-and-judges" ∧
    (cell.standard lastOf82).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard lastOf82).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard lastOf82).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) ∧
    (cell.standard firstOf140).1 = "ministers-and-judges" ∧
    (cell.standard firstOf140).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard firstOf140).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [t63two]) ∧
    (cell.standard firstOf140).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [t63one, c133]) := by
  and_intros <;> rfl

/-- The rules of the Assembly change on 16 January 2020, and the answers do not. -/
theorem first_day_of_131 :
    (cell.standard lastBefore131).1 = "ministers-and-judges" ∧
    (cell.standard lastBefore131).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard lastBefore131).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard lastBefore131).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) ∧
    (cell.standard firstOf131).1 = "ministers-and-judges" ∧
    (cell.standard firstOf131).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.standard firstOf131).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard firstOf131).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) := by
  and_intros <;> rfl

/-- The Constitution of 2019 leaves the standard answers as they were. -/
theorem first_day_of_the_constitution :
    (cell.standard lastBefore2019).1 = "ministers-and-judges" ∧
    (cell.standard lastBefore2019).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard lastBefore2019).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard lastBefore2019).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, m3]) ∧
    (cell.standard firstOf2019).1 = "ministers-and-judges" ∧
    (cell.standard firstOf2019).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard firstOf2019).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard firstOf2019).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) := by
  and_intros <;> rfl

/-- The Decreto-Ley No. 272 leaves the standard answers as they were. -/
theorem first_day_of_272 :
    (cell.standard lastBefore272).1 = "ministers-and-judges" ∧
    (cell.standard lastBefore272).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard lastBefore272).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard lastBefore272).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one]) ∧
    (cell.standard firstOf272).1 = "ministers-and-judges" ∧
    (cell.standard firstOf272).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard firstOf272).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard firstOf272).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, m3]) := by
  and_intros <;> rfl

/-- The judges' part is a gap until the Ley No. 82, on 1 January 1998. -/
theorem first_day_of_82 :
    (cell.standard lastBefore82).1 = "ministers-and-judges" ∧
    (cell.standard lastBefore82).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard lastBefore82).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [law70]) ∧
    (cell.standard lastBefore82).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [law70]) ∧
    (cell.standard firstOf82).1 = "ministers-and-judges" ∧
    (cell.standard firstOf82).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard firstOf82).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard firstOf82).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one]) := by
  and_intros <;> rfl

/-- The cell's first day, on which a member of the Government may already be a deputy. -/
theorem first_day_of_coverage :
    (cell.standard reglamentoFirst).1 = "ministers-and-judges" ∧
    (cell.standard reglamentoFirst).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard reglamentoFirst).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [law70]) ∧
    (cell.standard reglamentoFirst).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [law70]) := by
  and_intros <;> rfl

/-- The day before the Reglamento of 1996 is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1996, month := 12, day := 26 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1996, month := 12, day := 26 }).2 = true := by
  and_intros <;> rfl

/-- The Prime Minister has to be a deputy, in each version since the Constitution of 2019. -/
theorem prime_minister_has_to_be_a_deputy :
    (cell.fire firstOf2019 { person := .primeMinister }).1 = "prime-minister" ∧
    (cell.fire firstOf2019 { person := .primeMinister }).2.value?.map (·.ministerInLegislature) =
      some (.determined .required [c143]) ∧
    (cell.fire firstOf2019 { person := .primeMinister }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf2019 { person := .primeMinister }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) ∧
    (cell.fire firstOf131 { person := .primeMinister }).1 = "prime-minister" ∧
    (cell.fire firstOf131 { person := .primeMinister }).2.value?.map (·.ministerInLegislature) =
      some (.determined .required [c143]) ∧
    (cell.fire firstOf131 { person := .primeMinister }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf131 { person := .primeMinister }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) := by
  and_intros <;> rfl

/-- The same under Ley 140 and since the Ley 189, where the Ley No. 134 says it too. -/
theorem prime_minister_has_to_be_a_deputy_since_2022 :
    (cell.fire firstOf140 { person := .primeMinister }).1 = "prime-minister" ∧
    (cell.fire firstOf140 { person := .primeMinister }).2.value?.map (·.ministerInLegislature) =
      some (.determined .required [c143, p62]) ∧
    (cell.fire firstOf140 { person := .primeMinister }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [t63two]) ∧
    (cell.fire firstOf140 { person := .primeMinister }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [t63one, c133]) ∧
    (cell.fire december2026 { person := .primeMinister }).1 = "prime-minister" ∧
    (cell.fire december2026 { person := .primeMinister }).2.value?.map (·.ministerInLegislature) =
      some (.determined .required [c143, p62]) ∧
    (cell.fire december2026 { person := .primeMinister }).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [article63]) ∧
    (cell.fire december2026 { person := .primeMinister }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [leave]) := by
  and_intros <;> rfl

/-- Whether the holder of an office in both councils had to stay a deputy is left to a person until
9 April 2019. -/
theorem both_councils_under_the_constitution_of_1976 :
    (cell.fire reglamentoFirst { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire reglamentoFirst { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [kept]) ∧
    (cell.fire reglamentoFirst { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [law70]) ∧
    (cell.fire reglamentoFirst { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [law70]) ∧
    (cell.fire firstOf82 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire firstOf82 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [kept]) ∧
    (cell.fire firstOf82 { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf82 { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one]) ∧
    (cell.fire firstOf272 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire firstOf272 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [kept]) ∧
    (cell.fire firstOf272 { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf272 { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, m3]) ∧
    (cell.fire lastBefore2019 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire lastBefore2019 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [kept]) := by
  and_intros <;> rfl

/-- Whether those who stayed in both offices after the Constitution of 2019 had to be deputies is
left to a person. -/
theorem both_councils_go_on_after_the_constitution :
    (cell.fire firstOf2019 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire firstOf2019 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [held]) ∧
    (cell.fire firstOf2019 { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf2019 { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) ∧
    (cell.fire august2019 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire august2019 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [held]) ∧
    (cell.fire august2019 { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire august2019 { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) ∧
    (cell.fire lastBefore131 { person := .bothCouncils }).1 = "both-councils" ∧
    (cell.fire lastBefore131 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.undetermined [held]) := by
  and_intros <;> rfl

/-- From 16 January 2020, when the terms for the new bodies had run out, no branch is left for both
councils. -/
theorem both_councils_end_with_131 :
    (cell.fire firstOf131 { person := .bothCouncils }).1 = "ministers-and-judges" ∧
    (cell.fire firstOf131 { person := .bothCouncils }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire firstOf131 { person := .bothCouncils }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf131 { person := .bothCouncils }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) := by
  and_intros <;> rfl

/-- Any other member of the Government may be a deputy while the old bodies stay. -/
theorem ordinary_minister_in_august_2019 :
    (cell.standard august2019).1 = "ministers-and-judges" ∧
    (cell.standard august2019).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.standard august2019).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.standard august2019).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one, c133]) := by
  and_intros <;> rfl

/-- The president of the Tribunal Supremo Popular might already be a deputy before the Ley No. 82.
-/
theorem top_court_president_before_82 :
    (cell.fire reglamentoFirst { person := .courtHead }).1 = "top-court-president" ∧
    (cell.fire reglamentoFirst { person := .courtHead }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire reglamentoFirst { person := .courtHead }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [r45]) ∧
    (cell.fire reglamentoFirst { person := .courtHead }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [law70]) ∧
    (cell.fire lastBefore82 { person := .courtHead }).1 = "top-court-president" ∧
    (cell.fire lastBefore82 { person := .courtHead }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire lastBefore82 { person := .courtHead }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [r45]) ∧
    (cell.fire lastBefore82 { person := .courtHead }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [law70]) := by
  and_intros <;> rfl

/-- From the Ley No. 82 that president is answered as any professional judge. -/
theorem top_court_president_under_82 :
    (cell.fire firstOf82 { person := .courtHead }).1 = "ministers-and-judges" ∧
    (cell.fire firstOf82 { person := .courtHead }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf82 { person := .courtHead }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf82 { person := .courtHead }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [j62one]) := by
  and_intros <;> rfl

/-- A lay judge may be a deputy under the Ley No. 82; the place in the Government is left to a
person. -/
theorem lay_judge_under_82 :
    (cell.fire firstOf82 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire firstOf82 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf82 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf82 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay82]) ∧
    (cell.fire firstOf272 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire firstOf272 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf272 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf272 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay82]) ∧
    (cell.fire firstOf2019 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire firstOf2019 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf2019 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf2019 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay82]) ∧
    (cell.fire lastOf82 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire lastOf82 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire lastOf82 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire lastOf82 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay82]) := by
  and_intros <;> rfl

/-- Since Ley 140 both the seat and the place in the Government are left to a person. From 25
September 2026 the missing wording of article 63 stands beside the first. -/
theorem lay_judge_since_140 :
    (cell.fire firstOf140 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire firstOf140 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire firstOf140 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [laySeat]) ∧
    (cell.fire firstOf140 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay140]) ∧
    (cell.fire lastOfBan { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire lastOfBan { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire lastOfBan { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [laySeat]) ∧
    (cell.fire lastOfBan { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay140]) ∧
    (cell.fire firstOf189 { person := .layJudge }).1 = "lay-judge" ∧
    (cell.fire firstOf189 { person := .layJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire firstOf189 { person := .layJudge }).2.value?.map (·.judgeInLegislature) =
      some (.undetermined [laySeat, article63]) ∧
    (cell.fire firstOf189 { person := .layJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [lay140]) := by
  and_intros <;> rfl

/-- A non-permanent substitute may be a deputy; the place in the Government is left to a person. -/
theorem substitute_judge_under_82 :
    (cell.fire firstOf82 { person := .substituteJudge }).1 = "substitute-judge" ∧
    (cell.fire firstOf82 { person := .substituteJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf82 { person := .substituteJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf82 { person := .substituteJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [sittings]) ∧
    (cell.fire firstOf272 { person := .substituteJudge }).1 = "substitute-judge" ∧
    (cell.fire firstOf272 { person := .substituteJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf272 { person := .substituteJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf272 { person := .substituteJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [sittings]) ∧
    (cell.fire firstOf2019 { person := .substituteJudge }).1 = "substitute-judge" ∧
    (cell.fire firstOf2019 { person := .substituteJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [r51, r45]) ∧
    (cell.fire firstOf2019 { person := .substituteJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire firstOf2019 { person := .substituteJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [sittings]) ∧
    (cell.fire lastOf82 { person := .substituteJudge }).1 = "substitute-judge" ∧
    (cell.fire lastOf82 { person := .substituteJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire lastOf82 { person := .substituteJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [j62two]) ∧
    (cell.fire lastOf82 { person := .substituteJudge }).2.value?.map (·.judgeInGovernment) =
      some (.undetermined [sittings]) := by
  and_intros <;> rfl

/-- Ley 140 bars every professional judge alike, so a substitute has no branch from 2022. -/
theorem substitute_judge_since_140 :
    (cell.fire firstOf140 { person := .substituteJudge }).1 = "ministers-and-judges" ∧
    (cell.fire firstOf140 { person := .substituteJudge }).2.value?.map (·.ministerInLegislature) =
      some (.determined .allowed [n88]) ∧
    (cell.fire firstOf140 { person := .substituteJudge }).2.value?.map (·.judgeInLegislature) =
      some (.determined .allowed [t63two]) ∧
    (cell.fire firstOf140 { person := .substituteJudge }).2.value?.map (·.judgeInGovernment) =
      some (.determined .barred [t63one, c133]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersIncompatibility
