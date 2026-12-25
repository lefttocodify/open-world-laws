import OWL.World.CU.Cells.GovPowersIncompatibility.Encoding

/-!
# Cuba's incompatible offices: the cases of review 629

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read, except those named `r629_after_`, written
after. The text is the Constitution of 1976,
articles 74 and 96 as printed since 1992; the Reglamento of the National Assembly of 1996, articles
45 and 51; Ley 82/1997, articles 8, 62 and 66 and its second and fifth final provisions;
Decreto-Ley 272/2010, article 4; the Constitution of 2019, articles 121 and 143 and its second
transitional provision; Ley 127/2019, article 11; Ley 131/2019, article 88; Ley 134/2020, article
62; Ley 140/2021, articles 63, 90 and 146 and its second final provision; and Ley 189/2026, article
58 and its fifth final provision, as the text mirror holds them.
-/

namespace OWL.World.CU.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- A member of the government with no rule of their own, or a professional judge in a permanent
post. -/
def r629plain : Local := { person := .ordinary }

/-- A member of the Consejo de Ministros whose office is also one of the Consejo de Estado. -/
def r629both : Local := { person := .bothCouncils }

/-- The Prime Minister. -/
def r629prime : Local := { person := .primeMinister }

/-- A lay judge. -/
def r629lay : Local := { person := .layJudge }

/-- A professional judge elected as a substitute who is not permanent. -/
def r629sub : Local := { person := .substituteJudge }

/-- The president of the Tribunal Supremo Popular, under the Reglamento of 1996. -/
def r629head : Local := { person := .courtHead }

/-- One of the three outcomes on a day, on the facts given. Where the whole answer is not
determined, it is that outcome. -/
def r629field : Date → Local → (Answer → Outcome Combination) → Outcome Combination :=
  fun d f g => (cell.fire d f).2.bind g

/-- Whether the outcome is determined and is the one named. -/
def r629is : Date → Local → (Answer → Outcome Combination) → Combination → Bool :=
  fun d f g c => (r629field d f g).value? == some c

/-- Whether the outcome is left open, with a blocker. -/
def r629open : Date → Local → (Answer → Outcome Combination) → Bool :=
  fun d f g => (r629field d f g).stops.any (fun _ => true)

/-- Whether the outcome is not determined to be a bar. -/
def r629unbarred : Date → Local → (Answer → Outcome Combination) → Bool :=
  fun d f g => !(r629is d f g .barred)

/-- Whether the outcome is allowed, or is left open. -/
def r629may : Date → Local → (Answer → Outcome Combination) → Bool :=
  fun d f g => r629is d f g .allowed || r629open d f g

/-- Whether the outcome is not a determined leave to hold both, or duty to. -/
def r629noleave : Date → Local → (Answer → Outcome Combination) → Bool :=
  fun d f g => !(r629is d f g .allowed) && !(r629is d f g .required)

/-- Whether the outcome is determined or left open: a text speaks to the pair. -/
def r629spoken : Date → Local → (Answer → Outcome Combination) → Bool :=
  fun d f g => (r629field d f g).value?.any (fun _ => true) || r629open d f g

/-- The first day the cell covers. -/
def r629_day1996 : Date := { year := 1996, month := 12, day := 27 }

/-- A day under the Reglamento of 1996, before Ley 82. -/
def r629_day1997 : Date := { year := 1997, month := 6, day := 1 }

/-- The last day before Ley 82. -/
def r629_end1997 : Date := { year := 1997, month := 12, day := 31 }

/-- The first day of Ley 82. -/
def r629_day1998 : Date := { year := 1998, month := 1, day := 1 }

/-- A day under Ley 82. -/
def r629_mid1998 : Date := { year := 1998, month := 6, day := 1 }

/-- A day under Ley 82. -/
def r629_day2005 : Date := { year := 2005, month := 6, day := 1 }

/-- The first day of Decreto-Ley 272. -/
def r629_day2010 : Date := { year := 2010, month := 8, day := 13 }

/-- The last day of the Constitution of 1976. -/
def r629_eve2019 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def r629_day2019 : Date := { year := 2019, month := 4, day := 10 }

/-- A day before the new organs of the State were elected. -/
def r629_may2019 : Date := { year := 2019, month := 5, day := 1 }

/-- The last day of the Reglamento of 1996. -/
def r629_eve131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of Ley 131. -/
def r629_day131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day from which the mirror holds Ley 134. -/
def r629_day134 : Date := { year := 2021, month := 1, day := 22 }

/-- The last day of Ley 82. -/
def r629_eve140 : Date := { year := 2021, month := 12, day := 31 }

/-- The first day of Ley 140. -/
def r629_day140 : Date := { year := 2022, month := 1, day := 1 }

/-- A day under Ley 140. -/
def r629_day2023 : Date := { year := 2023, month := 6, day := 1 }

/-- The last day before the mirror holds Ley 189. -/
def r629_eve189 : Date := { year := 2026, month := 9, day := 24 }

/-- The day from which the mirror holds Ley 189, a day counted. -/
def r629_day189 : Date := { year := 2026, month := 9, day := 25 }

/-- A day after Ley 189; a later text can end what it says. -/
def r629_late2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The Reglamento of 1996 seats the ministers who are not deputies apart, so a minister may be
a deputy. -/
theorem r629_minister_first :
    r629is r629_day1996 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Ley 82 changes nothing for a minister. -/
theorem r629_minister_courts :
    r629is r629_mid1998 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- The Constitution of 2019 bars ministers from the Council of State, not from the Assembly. -/
theorem r629_minister_constitution :
    r629is r629_day2019 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- On the last day of the Reglamento of 1996 a minister may still be a deputy. -/
theorem r629_minister_reglamento_end :
    r629is r629_eve131 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Ley 131 seats the ministers who are not deputies apart, so a minister may be a deputy. -/
theorem r629_minister_law131 :
    r629is r629_day131 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- On 1 December 2026 a minister may be a deputy. -/
theorem r629_minister_late :
    r629is r629_late2026 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- In May 2019 no text bars a holder of both offices from the Assembly. -/
theorem r629_both_window :
    r629unbarred r629_may2019 r629both (fun a => a.ministerInLegislature) = true := by
  and_intros <;> rfl

/-- The Prime Minister of the Constitution of 2019 must be a deputy. -/
theorem r629_prime_first :
    r629is r629_day2019 r629prime (fun a => a.ministerInLegislature) .required = true := by
  and_intros <;> rfl

/-- Ley 134 says again that the Prime Minister must be a deputy. -/
theorem r629_prime_law :
    r629is r629_day134 r629prime (fun a => a.ministerInLegislature) .required = true := by
  and_intros <;> rfl

/-- On 1 December 2026 the Prime Minister must be a deputy. -/
theorem r629_prime_late :
    r629is r629_late2026 r629prime (fun a => a.ministerInLegislature) .required = true := by
  and_intros <;> rfl

/-- The Reglamento of 1996 seats the president of the Tribunal Supremo Popular apart if not a
deputy, so the president may be one. -/
theorem r629_head_seat :
    r629is r629_day1997 r629head (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Before 1998 the judges were under Ley 70/1990, which the mirror does not hold. -/
theorem r629_seat_before :
    r629open r629_end1997 r629plain (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- From 1 January 1998 a professional judge may be elected a deputy. -/
theorem r629_seat_first :
    r629is r629_day1998 r629plain (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- The Constitution of 2019 leaves Ley 82 in force, and a judge may be a deputy. -/
theorem r629_seat_constitution :
    r629is r629_day2019 r629plain (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- On the last day of Ley 82 a judge may be a deputy. -/
theorem r629_seat_last :
    r629is r629_eve140 r629plain (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Ley 140 excepts election as a deputy from the judge's bar. -/
theorem r629_seat_law140 :
    r629is r629_day140 r629plain (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- On 24 September 2026 a judge may be a deputy. -/
theorem r629_seat_before189 :
    r629is r629_eve189 r629plain (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Ley 189 repeals the bar; the second paragraph of article 63 is not held from then, so the
cell allows or leaves open. -/
theorem r629_seat_law189 :
    r629may r629_day189 r629plain (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- Ley 82 says that lay judges too may be elected deputies. -/
theorem r629_lay_seat_first :
    r629is r629_day1998 r629lay (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- On the last day of Ley 82 a lay judge may be a deputy. -/
theorem r629_lay_seat_last :
    r629is r629_eve140 r629lay (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Ley 140 has no bar for a lay judge who is a deputy. -/
theorem r629_lay_seat_law140 :
    r629unbarred r629_day140 r629lay (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- On 1 December 2026 no text bars a lay judge from the Assembly. -/
theorem r629_lay_seat_late :
    r629unbarred r629_late2026 r629lay (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- A substitute judge who is not permanent is a professional judge, who may be a deputy. -/
theorem r629_sub_seat :
    r629is r629_day2005 r629sub (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Before 1998 the judges' law is not held, so the president of the court in the Government is
left open. -/
theorem r629_head_government :
    r629open r629_day1997 r629head (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Before 1998 the judges' law is not held, so a judge in the Government is left open. -/
theorem r629_government_before :
    r629open r629_end1997 r629plain (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- From 1 January 1998 a professional judge may hold no other office with executive functions. -/
theorem r629_government_first :
    r629is r629_day1998 r629plain (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Ley 82's bar stands under the Constitution of 2019. -/
theorem r629_government_constitution :
    r629is r629_day2019 r629plain (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- On the last day of Ley 82 a judge may not be a minister. -/
theorem r629_government_last :
    r629is r629_eve140 r629plain (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Ley 140 keeps the bar on executive office outside the courts. -/
theorem r629_government_law140 :
    r629is r629_day140 r629plain (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- On 24 September 2026 a judge may not be a minister. -/
theorem r629_government_before189 :
    r629is r629_eve189 r629plain (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Ley 189 repeals the bar and lets a judge take another paid office with leave. -/
theorem r629_government_law189 :
    r629may r629_day189 r629plain (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Article 62 of Ley 82 bars professional judges only: a lay judge is not given leave in terms. -/
theorem r629_lay_government :
    r629noleave r629_day2005 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Article 63 of Ley 140 bars professional judges only: a lay judge is not given leave in
terms. -/
theorem r629_lay_government_140 :
    r629noleave r629_day2023 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Article 62 of Ley 82 speaks to the substitute who is not permanent. -/
theorem r629_sub_government :
    r629spoken r629_day2005 r629sub (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. Whether a holder of both offices has to keep the seat is
left open. -/
theorem r629_after_both_first :
    r629open r629_day1996 r629both (fun a => a.ministerInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same from 13 August 2010, when the First Vice
President joins the class. -/
theorem r629_after_both_vice :
    r629open r629_day2010 r629both (fun a => a.ministerInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same on the last day of the Constitution of 1976. -/
theorem r629_after_both_last :
    r629open r629_eve2019 r629both (fun a => a.ministerInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same for those who stayed in both offices under the
Constitution of 2019. -/
theorem r629_after_both_window :
    r629open r629_may2019 r629both (fun a => a.ministerInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. Before 1998 a judge's seat is left open for this person
as for any other. -/
theorem r629_after_both_seat_before :
    r629open r629_day1996 r629both (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The bar on a judge in the Government stands beside the
branch for both offices. -/
theorem r629_after_both_government_under82 :
    r629is r629_mid1998 r629both (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge's seat stands beside the branch for both
offices. -/
theorem r629_after_both_seat_under272 :
    r629is r629_day2010 r629both (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge's seat beside the branch for both offices, under
the Constitution of 2019. -/
theorem r629_after_both_seat_2019 :
    r629is r629_may2019 r629both (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The rules of 1996 let a minister be a deputy in the
president of the court's branch too. -/
theorem r629_after_head_minister :
    r629is r629_day1997 r629head (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A minister may be a deputy in the lay judge's branch. -/
theorem r629_after_lay_minister :
    r629is r629_day2005 r629lay (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under Ley 131. -/
theorem r629_after_lay_minister_2020 :
    r629is r629_day131 r629lay (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under Ley 140. -/
theorem r629_after_lay_minister_2023 :
    r629is r629_day2023 r629lay (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same after Ley 189. -/
theorem r629_after_lay_minister_late :
    r629is r629_late2026 r629lay (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A lay judge in the Government is left to a person under
Ley 82. -/
theorem r629_after_lay_government_open :
    r629open r629_day2005 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under the Constitution of 2019. -/
theorem r629_after_lay_government_2019 :
    r629open r629_may2019 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under Ley 131. -/
theorem r629_after_lay_government_2020 :
    r629open r629_day131 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same after Ley 189. -/
theorem r629_after_lay_government_late :
    r629open r629_late2026 r629lay (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A lay judge's seat is left to a person under Ley 140. -/
theorem r629_after_lay_seat_open :
    r629open r629_day140 r629lay (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. And after Ley 189. -/
theorem r629_after_lay_seat_189 :
    r629open r629_day189 r629lay (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A substitute in the Government is left to a person under
Ley 82. -/
theorem r629_after_sub_government_open :
    r629open r629_day2005 r629sub (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under Ley 131. -/
theorem r629_after_sub_government_2020 :
    r629open r629_day131 r629sub (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A minister may be a deputy in the substitute's branch. -/
theorem r629_after_sub_minister :
    r629is r629_day2005 r629sub (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The same under Ley 131. -/
theorem r629_after_sub_minister_2020 :
    r629is r629_day131 r629sub (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A substitute may be a deputy under Ley 131. -/
theorem r629_after_sub_seat_2020 :
    r629is r629_day131 r629sub (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge's seat beside the Prime Minister's branch. -/
theorem r629_after_prime_seat_2019 :
    r629is r629_day2019 r629prime (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The bar on a judge in the Government beside the Prime
Minister's branch. -/
theorem r629_after_prime_government_2019 :
    r629is r629_day2019 r629prime (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge's seat beside the Prime Minister's branch under
Ley 140. -/
theorem r629_after_prime_seat_140 :
    r629is r629_day140 r629prime (fun a => a.judgeInLegislature) .allowed = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. The bar beside the Prime Minister's branch under Ley
140. -/
theorem r629_after_prime_government_140 :
    r629is r629_day140 r629prime (fun a => a.judgeInGovernment) .barred = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge's seat after Ley 189 waits for the wording of
article 63. -/
theorem r629_after_seat_gap :
    r629open r629_day189 r629plain (fun a => a.judgeInLegislature) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A judge in the Government after Ley 189 is left to a
person. -/
theorem r629_after_government_human :
    r629open r629_day189 r629plain (fun a => a.judgeInGovernment) = true := by
  and_intros <;> rfl

/-- Written after reading the encoding. A minister may be a deputy on the day the mirror holds
Ley 189. -/
theorem r629_after_minister_189 :
    r629is r629_day189 r629plain (fun a => a.ministerInLegislature) .allowed = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersIncompatibility
