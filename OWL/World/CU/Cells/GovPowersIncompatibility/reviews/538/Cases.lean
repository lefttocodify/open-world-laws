import OWL.World.CU.Cells.GovPowersIncompatibility.Encoding

/-!
# Cuba's incompatible offices: the cases of review 538

Each case is a theorem that the kernel checks. The reader had read the cell's earlier revision,
so no case here is blind to it. They were written before the amended files were read.
-/

namespace OWL.World.CU.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- 1 June 1997, under the Reglamento of the Assembly of 1996. -/
def r538_mid1997 : Date := { year := 1997, month := 6, day := 1 }

/-- 31 December 1997, the last day of the courts law of 1990. -/
def r538_end1997 : Date := { year := 1997, month := 12, day := 31 }

/-- 1 January 1998, the first day of Law 82 of the courts. -/
def r538_courts1998 : Date := { year := 1998, month := 1, day := 1 }

/-- 1 June 2005. -/
def r538_mid2005 : Date := { year := 2005, month := 6, day := 1 }

/-- 10 April 2019, the first day of the Constitution of 2019. -/
def r538_charter : Date := { year := 2019, month := 4, day := 10 }

/-- 1 June 2019, under the new Constitution and the Reglamento of 1996. -/
def r538_mid2019 : Date := { year := 2019, month := 6, day := 1 }

/-- 1 June 2021. -/
def r538_mid2021 : Date := { year := 2021, month := 6, day := 1 }

/-- 31 December 2021, the last day of Law 82. -/
def r538_end2021 : Date := { year := 2021, month := 12, day := 31 }

/-- 1 January 2022, the first day of Law 140 of the courts. -/
def r538_courts2022 : Date := { year := 2022, month := 1, day := 1 }

/-- 1 June 2023. -/
def r538_mid2023 : Date := { year := 2023, month := 6, day := 1 }

/-- 1 December 2026, under the Labour Code of 2026. -/
def r538_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- A minister with no rule of their own, or a professional judge. -/
def r538_ordinary : Local := { person := .ordinary }

/-- The Prime Minister. -/
def r538_premier : Local := { person := .primeMinister }

/-- A lay judge. -/
def r538_lay : Local := { person := .layJudge }

/-- A substitute judge who is not permanent. -/
def r538_substitute : Local := { person := .substituteJudge }

/-- The president of the Supreme Court before 1998. -/
def r538_head : Local := { person := .courtHead }

/-- Whether the member of the government may sit in the Assembly. -/
def r538_minister : Date → Local → Option Combination :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.ministerInLegislature.value?

/-- Whether the judge may sit in the Assembly. -/
def r538_seat : Date → Local → Option Combination :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.judgeInLegislature.value?

/-- Whether the judge may be a member of the government. -/
def r538_cabinet : Date → Local → Option Combination :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.judgeInGovernment.value?

/-- Whether a missing text stops the answer on a judge in the Assembly. -/
def r538_seatOpen : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.stops.any Blocker.isOpen ||
    ((cell.fire d l).2.value?.map
      fun a => a.judgeInLegislature.stops.any Blocker.isOpen) == some true

/-- Whether a missing text stops the answer on a judge in the government. -/
def r538_cabinetOpen : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.stops.any Blocker.isOpen ||
    ((cell.fire d l).2.value?.map
      fun a => a.judgeInGovernment.stops.any Blocker.isOpen) == some true

/-- Whether the cell answers on the date and gives no determined answer on a judge's seat. -/
def r538_seatUnsettled : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map fun a => a.judgeInLegislature.value? == none

/-- Whether the cell answers on the date and does not bar the judge from the government. -/
def r538_cabinetUnbarred : Date → Local → Option Bool :=
  fun d l => (cell.fire d l).2.value?.map fun a => !(a.judgeInGovernment.value? == some .barred)

/-- 1 June 2015. -/
def r538_mid2015 : Date := { year := 2015, month := 6, day := 1 }

/-- 13 July 2019, the first day of the electoral law. -/
def r538_electoral : Date := { year := 2019, month := 7, day := 13 }

/-- 1 August 2019, before the new bodies can have been elected under that law for long. -/
def r538_aug2019 : Date := { year := 2019, month := 8, day := 1 }

/-- A holder of an office in both councils. -/
def r538_both : Local := { person := .bothCouncils }

/-- Whether a missing text stops the answer on such a holder's seat in the Assembly. -/
def r538_dualOpen : Date → Option Bool :=
  fun d => (cell.fire d r538_both).2.value?.map
    fun a => a.ministerInLegislature.stops.any Blocker.isOpen

/-- In 1997 ministers who are not deputies have a seat of their own, so a minister may be one. -/
theorem r538_minister_1997 :
    r538_minister r538_mid1997 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- A minister may sit in the Assembly in 2005. -/
theorem r538_minister_2005 :
    r538_minister r538_mid2005 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- A minister may still sit in the Assembly in June 2019. -/
theorem r538_minister_2019 :
    r538_minister r538_mid2019 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- A minister may sit in the Assembly, and need not, in 2023. -/
theorem r538_minister_2023 :
    r538_minister r538_mid2023 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- The Labour Code of 2026 does not change a minister's seat. -/
theorem r538_minister_2026 :
    r538_minister r538_dec2026 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- The Prime Minister must be a deputy from the first day of the Constitution. -/
theorem r538_premier_first :
    r538_minister r538_charter r538_premier = some .required := by
  and_intros <;> rfl

/-- The Prime Minister must be a deputy in 2023. -/
theorem r538_premier_2023 :
    r538_minister r538_mid2023 r538_premier = some .required := by
  and_intros <;> rfl

/-- In 1997 the president of the Supreme Court may be a deputy. -/
theorem r538_head_seat :
    r538_seat r538_mid1997 r538_head = some .allowed := by
  and_intros <;> rfl

/-- Before 1998 the law on judges is not in the mirror, so a judge's seat is open. -/
theorem r538_seat_before :
    r538_seatOpen r538_end1997 r538_ordinary = true := by
  and_intros <;> rfl

/-- Before 1998 the law on judges is not in the mirror, so a judge as minister is open. -/
theorem r538_cabinet_before :
    r538_cabinetOpen r538_end1997 r538_ordinary = true := by
  and_intros <;> rfl

/-- From 1998 a professional judge may be a deputy. -/
theorem r538_seat_1998 :
    r538_seat r538_courts1998 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- A professional judge may be a deputy on the last day of Law 82. -/
theorem r538_seat_2021 :
    r538_seat r538_end2021 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- Under Law 140 a professional judge may be a deputy. -/
theorem r538_seat_2022 :
    r538_seat r538_courts2022 r538_ordinary = some .allowed := by
  and_intros <;> rfl

/-- Law 82 lets a lay judge be a deputy. -/
theorem r538_seat_lay :
    r538_seat r538_mid2005 r538_lay = some .allowed := by
  and_intros <;> rfl

/-- A substitute judge is a professional judge, and may be a deputy. -/
theorem r538_seat_substitute :
    r538_seat r538_mid2005 r538_substitute = some .allowed := by
  and_intros <;> rfl

/-- Law 140 speaks of professional judges only, so nothing settles a lay judge's seat. -/
theorem r538_seat_lay_2023 :
    r538_seatUnsettled r538_mid2023 r538_lay = some true := by
  and_intros <;> rfl

/-- From 1998 a professional judge may hold no executive office. -/
theorem r538_cabinet_1998 :
    r538_cabinet r538_courts1998 r538_ordinary = some .barred := by
  and_intros <;> rfl

/-- The bar holds on the last day of Law 82. -/
theorem r538_cabinet_2021 :
    r538_cabinet r538_end2021 r538_ordinary = some .barred := by
  and_intros <;> rfl

/-- Law 140 keeps the bar. -/
theorem r538_cabinet_2022 :
    r538_cabinet r538_courts2022 r538_ordinary = some .barred := by
  and_intros <;> rfl

/-- Law 82 bars professional judges only, not a lay judge. -/
theorem r538_cabinet_lay_2005 :
    r538_cabinetUnbarred r538_mid2005 r538_lay = some true := by
  and_intros <;> rfl

/-- Law 140 bars professional judges only, not a lay judge. -/
theorem r538_cabinet_lay_2023 :
    r538_cabinetUnbarred r538_mid2023 r538_lay = some true := by
  and_intros <;> rfl

/-- Whether a holder of both offices must keep the seat may rest on the Constitution of 1976. -/
theorem r538_dual_2005 :
    r538_dualOpen r538_mid2005 = some true := by
  and_intros <;> rfl

/-- The same holds in 2015, with the First Vice President of both councils. -/
theorem r538_dual_2015 :
    r538_dualOpen r538_mid2015 = some true := by
  and_intros <;> rfl

/-- Both offices go on from the first day of the Constitution of 2019. -/
theorem r538_dual_charter :
    r538_dualOpen r538_charter = some true := by
  and_intros <;> rfl

/-- Both offices are still held in June 2019. -/
theorem r538_dual_mid2019 :
    r538_dualOpen r538_mid2019 = some true := by
  and_intros <;> rfl

/-- The electoral law has the President of both councils still propose, on its first day. -/
theorem r538_dual_electoral :
    r538_dualOpen r538_electoral = some true := by
  and_intros <;> rfl

/-- The new bodies are elected within three months of that law, so the offices can go on. -/
theorem r538_dual_aug2019 :
    r538_dualOpen r538_aug2019 = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersIncompatibility
