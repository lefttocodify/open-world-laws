import OWL.World.CU.Cells.CivicCitizenshipDual.Encoding

/-!
# Cuba's dual citizenship: the cases of review 665

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
The cases named `r665_after_` were written after them, and test more of what was read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- A citizen in none of the cases that the texts treat apart. -/
def r665ordinary : Local :=
  { standing := .ordinary }

/-- A foreigner married to a Cuban who asks for naturalisation. -/
def r665spouse : Local :=
  { standing := .spouse }

/-- A person born abroad whose parent became Cuban while they were under age. -/
def r665child : Local :=
  { standing := .child }

/-- A Cuban by naturalisation who still holds the citizenship they had from birth. -/
def r665naturalised : Local :=
  { standing := .naturalised }

/-- What happens on acquiring another citizenship. -/
def r665acquiring : Date → Local → Option (Option Keeping) :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.acquiring.value?)

/-- Whether the person naturalised must give up the other nationality. -/
def r665naturalising : Date → Local → Option (Option Bool) :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.naturalising.value?)

/-- Whether both nationalities held from birth may be kept. -/
def r665birth : Date → Local → Option (Option Bool) :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.fromBirth.value?)

/-- Whether the cell settles that both may be kept from birth. -/
def r665bothyes : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.fromBirth.value?.any (fun b => b))

/-- Whether the cell settles that they may not. -/
def r665bothno : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.fromBirth.value?.any (fun b => !b))

/-- Whether the cell settles that nothing need be given up on naturalisation. -/
def r665keepsboth : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.naturalising.value?.any (fun b => !b))

/-- Whether the cell settles that the other nationality must be given up. -/
def r665mustgive : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.naturalising.value?.any (fun b => b))

/-- The cell covers from 13 July 1992. -/
theorem r665_day_before :
    (cell.fire { year := 1992, month := 7, day := 12 } r665ordinary).1 =
      "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution of 1976, article 32: the Cuban citizenship is lost on acquiring a foreign one. -/
theorem r665_acquiring_1992 :
    r665acquiring { year := 1992, month := 7, day := 13 }
        r665ordinary =
      some (some .loses) := by
  and_intros <;> rfl

/-- The same on the last day of that text. -/
theorem r665_acquiring_2019_old :
    r665acquiring { year := 2019, month := 4, day := 9 }
        r665ordinary =
      some (some .loses) := by
  and_intros <;> rfl

/-- Constitution of 2019, article 36: acquiring another citizenship does not lose the Cuban. -/
theorem r665_acquiring_2019_new :
    r665acquiring { year := 2019, month := 4, day := 10 }
        r665ordinary =
      some (some .keeps) := by
  and_intros <;> rfl

/-- Ley 172, article 14: the same. -/
theorem r665_acquiring_2026 :
    r665acquiring { year := 2026, month := 11, day := 1 }
        r665ordinary =
      some (some .keeps) := by
  and_intros <;> rfl

/-- Resolución 249, article 138 d): whoever acquires the Cuban citizenship renounces theirs. -/
theorem r665_naturalising_2017 :
    r665naturalising { year := 2017, month := 1, day := 1 }
        r665ordinary =
      some (some true) := by
  and_intros <;> rfl

/-- The registry regulation still asks for the renunciation under the Constitution of 2019. -/
theorem r665_naturalising_2019 :
    r665naturalising { year := 2019, month := 4, day := 10 }
        r665ordinary =
      some (some true) := by
  and_intros <;> rfl

/-- The last day of that regulation. -/
theorem r665_naturalising_2026_registry :
    r665naturalising { year := 2026, month := 9, day := 15 }
        r665ordinary =
      some (some true) := by
  and_intros <;> rfl

/-- With the regulation repealed, no list read asks an ordinary applicant to renounce. -/
theorem r665_naturalising_no_registry :
    r665mustgive { year := 2026, month := 9, day := 16 }
        r665ordinary =
      some false := by
  and_intros <;> rfl

/-- Ley 172, articles 36 and 38: no renunciation among them. -/
theorem r665_naturalising_ley172 :
    r665naturalising { year := 2026, month := 11, day := 1 }
        r665ordinary =
      some (some false) := by
  and_intros <;> rfl

/-- Constitution of 1976, article 32: dual citizenship is not admitted. -/
theorem r665_birth_1992 :
    r665bothyes { year := 1992, month := 7, day := 13 }
        r665ordinary =
      some false := by
  and_intros <;> rfl

/-- Ley 172, articles 14, 17 and 52: the same. -/
theorem r665_birth_2026 :
    r665birth { year := 2026, month := 11, day := 1 }
        r665ordinary =
      some (some true) := by
  and_intros <;> rfl

/-- Decreto 358, article 8 b): after renouncing. -/
theorem r665_spouse_1992 :
    r665naturalising { year := 1992, month := 7, day := 13 }
        r665spouse =
      some (some true) := by
  and_intros <;> rfl

/-- The same under the Constitution of 2019. -/
theorem r665_spouse_2019 :
    r665naturalising { year := 2019, month := 4, day := 10 }
        r665spouse =
      some (some true) := by
  and_intros <;> rfl

/-- The last day of the Decreto 358. -/
theorem r665_spouse_2026_old :
    r665naturalising { year := 2026, month := 10, day := 31 }
        r665spouse =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 172, articles 36 and 38. -/
theorem r665_spouse_2026_new :
    r665naturalising { year := 2026, month := 11, day := 1 }
        r665spouse =
      some (some false) := by
  and_intros <;> rfl

/-- Under the Constitution of 2019 no text read frees the child of it. -/
theorem r665_child_2019 :
    r665keepsboth { year := 2019, month := 4, day := 10 }
        r665child =
      some false := by
  and_intros <;> rfl

/-- Ley 172 asks no renunciation of anyone. -/
theorem r665_child_2026 :
    r665naturalising { year := 2026, month := 11, day := 1 }
        r665child =
      some (some false) := by
  and_intros <;> rfl

/-- Decreto 358, article 33: the naturalised lose it too. -/
theorem r665_naturalised_acquiring_1992 :
    r665acquiring { year := 1992, month := 7, day := 13 }
        r665naturalised =
      some (some .loses) := by
  and_intros <;> rfl

/-- Constitution of 2019, article 36. -/
theorem r665_naturalised_acquiring_2019 :
    r665acquiring { year := 2019, month := 4, day := 10 }
        r665naturalised =
      some (some .keeps) := by
  and_intros <;> rfl

/-- The ban that article 33 applied ended with the Constitution of 1976. -/
theorem r665_naturalised_birth_2019 :
    r665bothno { year := 2019, month := 4, day := 10 }
        r665naturalised =
      some false := by
  and_intros <;> rfl

/-- Ley 172, article 14: the naturalised keep both. -/
theorem r665_naturalised_2026 :
    r665birth { year := 2026, month := 11, day := 1 }
        r665naturalised =
      some (some true) := by
  and_intros <;> rfl

/-- What was asked of a resident before 2016 is left open. -/
theorem r665_after_open_1992 :
    r665naturalising { year := 1992, month := 7, day := 13 }
        r665ordinary =
      some none := by
  and_intros <;> rfl

/-- The same on the last day before the Resolución 249. -/
theorem r665_after_open_2016_eve :
    r665naturalising { year := 2016, month := 1, day := 3 }
        r665ordinary =
      some none := by
  and_intros <;> rfl

/-- Resolución 249, article 138, from its first day. -/
theorem r665_after_asked_2016 :
    r665naturalising { year := 2016, month := 1, day := 4 }
        r665ordinary =
      some (some true) := by
  and_intros <;> rfl

/-- The spouse renounces before that day too. -/
theorem r665_after_spouse_eve :
    r665naturalising { year := 2016, month := 1, day := 3 }
        r665spouse =
      some (some true) := by
  and_intros <;> rfl

/-- And again once the regulation is repealed. -/
theorem r665_after_spouse_2026 :
    r665naturalising { year := 2026, month := 9, day := 16 }
        r665spouse =
      some (some true) := by
  and_intros <;> rfl

/-- What the child had to show is not held. -/
theorem r665_after_child_open :
    r665naturalising { year := 1992, month := 7, day := 13 }
        r665child =
      some none := by
  and_intros <;> rfl

/-- The same once the regulation is repealed. -/
theorem r665_after_child_2026 :
    r665naturalising { year := 2026, month := 9, day := 16 }
        r665child =
      some none := by
  and_intros <;> rfl

/-- What the declaration of intent then held is not held. -/
theorem r665_after_open_2026 :
    r665naturalising { year := 2026, month := 9, day := 16 }
        r665ordinary =
      some none := by
  and_intros <;> rfl

/-- Whether the law lists causes of loss then is left to a person. -/
theorem r665_after_birth_2019 :
    r665birth { year := 2019, month := 4, day := 10 }
        r665ordinary =
      some none := by
  and_intros <;> rfl

/-- The same on the last day before Ley 172. -/
theorem r665_after_birth_eve :
    r665birth { year := 2026, month := 10, day := 31 }
        r665ordinary =
      some none := by
  and_intros <;> rfl

/-- The force of article 33 of the Decreto 358 is left to a person. -/
theorem r665_after_kept_1992 :
    r665birth { year := 1992, month := 7, day := 13 }
        r665naturalised =
      some none := by
  and_intros <;> rfl

/-- The same until the decree is repealed. -/
theorem r665_after_kept_eve :
    r665birth { year := 2026, month := 10, day := 31 }
        r665naturalised =
      some none := by
  and_intros <;> rfl

/-- From 2016 the naturalised renounced on applying. -/
theorem r665_after_naturalised_asked :
    r665naturalising { year := 2016, month := 1, day := 4 }
        r665naturalised =
      some (some true) := by
  and_intros <;> rfl

/-- They keep the Cuban one on acquiring another. -/
theorem r665_after_naturalised_2026 :
    r665acquiring { year := 2026, month := 9, day := 16 }
        r665naturalised =
      some (some .keeps) := by
  and_intros <;> rfl

/-- The general branch of the Constitution of 1976. -/
theorem r665_after_branch_general_1976 :
    (cell.fire { year := 1992, month := 7, day := 13 } r665ordinary).1 =
      "lost-under-the-constitution-of-1976" := by
  and_intros <;> rfl

/-- The same branch from 2016. -/
theorem r665_after_branch_general_2016 :
    (cell.fire { year := 2016, month := 1, day := 4 } r665child).1 =
      "lost-under-the-constitution-of-1976" := by
  and_intros <;> rfl

/-- The spouse before 2016. -/
theorem r665_after_branch_spouse :
    (cell.fire { year := 1992, month := 7, day := 13 } r665spouse).1 =
      "spouse-of-a-cuban" := by
  and_intros <;> rfl

/-- The child before 2016. -/
theorem r665_after_branch_child :
    (cell.fire { year := 1992, month := 7, day := 13 } r665child).1 =
      "child-of-a-naturalised-parent" := by
  and_intros <;> rfl

/-- The naturalised from 2016. -/
theorem r665_after_branch_naturalised :
    (cell.fire { year := 2016, month := 1, day := 4 } r665naturalised).1 =
      "naturalised-citizen" := by
  and_intros <;> rfl

/-- The general branch of the Constitution of 2019. -/
theorem r665_after_branch_kept :
    (cell.fire { year := 2019, month := 4, day := 10 } r665spouse).1 =
      "kept-by-the-constitution" := by
  and_intros <;> rfl

/-- The naturalised under it. -/
theorem r665_after_branch_naturalised_2019 :
    (cell.fire { year := 2019, month := 4, day := 10 } r665naturalised).1 =
      "naturalised-citizen" := by
  and_intros <;> rfl

/-- One branch for all from Ley 172. -/
theorem r665_after_branch_ley172 :
    (cell.fire { year := 2026, month := 11, day := 1 } r665naturalised).1 =
      "kept-by-the-citizenship-law" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipDual
