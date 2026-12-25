import OWL.World.CU.Cells.GovLegislatureSelection.Encoding

/-!
# Cuba's selection of the legislature: the cases of review 642

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1976,
article 71 as printed since 1992; Ley 72/1992, articles 14, 125 and 153 and its second transitional
provision; the Constitution of 2019, articles 103 and 104 and its first special provision; and Ley
127/2019, articles 21, 211 and 232, as the text mirror holds them.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- Constitution of 2019, article 103: the Assembly alone holds the legislative power. -/
def r642single : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- The facts for an ordinary Assembly in which no vacant seat has been filled by a college. -/
def r642plain : Local := { assembly := .ordinary, college := false }

/-- An ordinary Assembly with a seat that a college has filled. -/
def r642filled : Local := { assembly := .ordinary, college := true }

/-- The IX Legislatura with no seat filled by a college. -/
def r642ninth : Local := { assembly := .ninth, college := false }

/-- The IX Legislatura with a seat that a college has filled. -/
def r642ninthfilled : Local := { assembly := .ninth, college := true }

/-- The Assembly in office on 2 November 1992. -/
def r642sitting : Local := { assembly := .sitting, college := false }

/-- That Assembly with a seat that a college has filled. -/
def r642sittingfilled : Local := { assembly := .sitting, college := true }

/-- Whether a statement holds for the answer on a day, on the facts given. -/
def r642on : Date → Local → (Answer → Bool) → Bool := fun d f p =>
  (cell.fire d f).2.value?.map p == some true

/-- Whether a statement holds for the answer, or the cell gives no answer as a whole: the form for
the Assembly whose election law is not in the mirror. -/
def r642unless : Date → Local → (Answer → Bool) → Bool := fun d f p =>
  !((cell.fire d f).2.value?.map p == some false)

/-- Whether the lower chamber's seats are listed and all are filled by the voters. -/
def r642direct : Answer → Bool := fun a =>
  a.lower.value?.map (fun l =>
    l.any (fun _ => true) && l.all (fun s => s.selection == .direct)) == some true

/-- Whether the lower chamber has seats filled by the voters and seats filled by an electoral
college, and no other kind. -/
def r642both : Answer → Bool := fun a =>
  a.lower.value?.map (fun l =>
    l.any (fun s => s.selection == .direct) &&
    l.any (fun s => s.selection == .indirect .electoralCollege) &&
    l.all (fun s => s.selection == .direct || s.selection == .indirect .electoralCollege))
    == some true

/-- Whether there is no upper chamber. -/
def r642one : Answer → Bool := fun a =>
  Same.outcomesBy Same.sets a.upper (.notApplicable "one chamber" [r642single])

/-- The ten digits, from which the numbers below a thousand are made. -/
def r642digits : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

/-- Whether a size allows two numbers of members that follow each other, below a thousand: a
size that is one exact number allows none. -/
def r642loose : Size → Bool := fun z =>
  r642digits.any (fun a => r642digits.any (fun b => r642digits.any (fun c =>
    z.allows (100 * a + 10 * b + c) && z.allows (100 * a + 10 * b + c + 1))))

/-- Whether the seats that the voters fill are not given as one exact number: the law fixes them
by population. -/
def r642unfixed : Answer → Bool := fun a =>
  !(a.lower.value?.map (fun l =>
    l.all (fun s => !(s.selection == .direct) || !(s.seats.value?.map r642loose == some false)))
    == some false)

/-- Whether the cell does not say that the voters elected any of the seats. -/
def r642nodirect : Answer → Bool := fun a =>
  !(a.lower.value?.map (fun l => l.any (fun s => s.selection == .direct)) == some true)

/-- The first day of Ley 72. -/
def r642_first : Date := { year := 1992, month := 11, day := 2 }

/-- A day under Ley 72. -/
def r642_then : Date := { year := 1995, month := 6, day := 1 }

/-- The last day of the Constitution of 1976. -/
def r642_eve : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def r642_new : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 72. -/
def r642_last : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127. -/
def r642_law : Date := { year := 2019, month := 7, day := 13 }

/-- A day under Ley 127. -/
def r642_later : Date := { year := 2021, month := 6, day := 1 }

/-- A day under Ley 127. -/
def r642_now : Date := { year := 2026, month := 12, day := 24 }

/-- Ley 72, article 14: the voters elect the deputies. -/
theorem r642_direct_first : r642on r642_first r642plain r642direct = true := by
  and_intros <;> rfl

/-- Ley 72, article 14: the voters elect the deputies. -/
theorem r642_direct_1995 : r642on r642_then r642plain r642direct = true := by
  and_intros <;> rfl

/-- Article 71 of the Constitution of 1976: direct vote. -/
theorem r642_direct_eve : r642on r642_eve r642plain r642direct = true := by
  and_intros <;> rfl

/-- Article 104 of the Constitution of 2019: direct vote. -/
theorem r642_direct_new : r642on r642_new r642plain r642direct = true := by
  and_intros <;> rfl

/-- Ley 72 is in force until Ley 127: direct vote. -/
theorem r642_direct_last : r642on r642_last r642plain r642direct = true := by
  and_intros <;> rfl

/-- Ley 127, article 21.3: direct vote. -/
theorem r642_direct_law : r642on r642_law r642plain r642direct = true := by
  and_intros <;> rfl

/-- Ley 127, article 21.3: direct vote. -/
theorem r642_direct_now : r642on r642_now r642plain r642direct = true := by
  and_intros <;> rfl

/-- One deputy for each 20 000 inhabitants: no total is fixed. -/
theorem r642_unfixed_1995 : r642on r642_then r642plain r642unfixed = true := by
  and_intros <;> rfl

/-- One deputy for each 30 000 inhabitants: no total is fixed. -/
theorem r642_unfixed_now : r642on r642_now r642plain r642unfixed = true := by
  and_intros <;> rfl

/-- The legislature has one chamber. -/
theorem r642_one_1995 : r642on r642_then r642plain r642one = true := by
  and_intros <;> rfl

/-- The legislature has one chamber. -/
theorem r642_one_new : r642on r642_new r642plain r642one = true := by
  and_intros <;> rfl

/-- The legislature has one chamber. -/
theorem r642_one_now : r642on r642_now r642plain r642one = true := by
  and_intros <;> rfl

/-- Ley 72, article 125 b): a college elects to a seat left vacant. -/
theorem r642_college_first : r642on r642_first r642filled r642both = true := by
  and_intros <;> rfl

/-- Ley 72, articles 125 b) and 153: a college fills a vacant seat. -/
theorem r642_college_eve : r642on r642_eve r642filled r642both = true := by
  and_intros <;> rfl

/-- Ley 72, articles 125 b) and 153: a college fills a vacant seat. -/
theorem r642_college_last : r642on r642_last r642filled r642both = true := by
  and_intros <;> rfl

/-- Ley 127, articles 211.1 b) and 232: a college fills a vacant seat. -/
theorem r642_college_law : r642on r642_law r642filled r642both = true := by
  and_intros <;> rfl

/-- Ley 127, articles 211.1 b) and 232: a college fills a vacant seat. -/
theorem r642_college_now : r642on r642_now r642filled r642both = true := by
  and_intros <;> rfl

/-- A seat filled by a college adds no chamber. -/
theorem r642_college_one : r642on r642_now r642filled r642one = true := by
  and_intros <;> rfl

/-- The IX Legislatura, elected by the voters under Ley 72, stays in office. -/
theorem r642_ninth_new : r642on r642_new r642ninth r642direct = true := by
  and_intros <;> rfl

/-- The IX Legislatura, elected by the voters under Ley 72, stays in office. -/
theorem r642_ninth_later : r642on r642_later r642ninth r642direct = true := by
  and_intros <;> rfl

/-- Ley 72, article 153: a college fills a seat of the IX Legislatura. -/
theorem r642_ninth_college_new : r642on r642_new r642ninthfilled r642both = true := by
  and_intros <;> rfl

/-- Ley 127, article 232: a college fills a seat of the IX Legislatura. -/
theorem r642_ninth_college_later : r642on r642_later r642ninthfilled r642both = true := by
  and_intros <;> rfl

/-- The legislature has one chamber. -/
theorem r642_ninth_one : r642on r642_later r642ninth r642one = true := by
  and_intros <;> rfl

/-- Ley 72, second transitional provision, keeps the deputies in office and does not say that
the voters elected them. -/
theorem r642_sitting_not_direct : r642unless r642_first r642sitting r642nodirect = true := by
  and_intros <;> rfl

/-- No text in the mirror says that the voters elected the deputies in office. -/
theorem r642_sitting_college : r642unless r642_first r642sittingfilled r642nodirect = true := by
  and_intros <;> rfl

/-- The legislature has one chamber. -/
theorem r642_sitting_one : r642unless r642_first r642sitting r642one = true := by
  and_intros <;> rfl

/-- The last day of the encoding's first version. -/
def r642_after_before : Date := { year := 2010, month := 9, day := 1 }

/-- The first day of Ley 110/2010, where the encoding starts its second version. -/
def r642_after_division : Date := { year := 2010, month := 9, day := 2 }

/-- Written after reading: the voters elect the deputies on the last day of the first version. -/
theorem r642_after_direct_before : r642on r642_after_before r642plain r642direct = true := by
  and_intros <;> rfl

/-- Written after reading: the voters elect the deputies on the first day of the second version. -/
theorem r642_after_direct_division : r642on r642_after_division r642plain r642direct = true := by
  and_intros <;> rfl

/-- Written after reading: a college's seat on the last day of the first version. -/
theorem r642_after_college_before : r642on r642_after_before r642filled r642both = true := by
  and_intros <;> rfl

/-- Written after reading: a college's seat on the first day of the second version. -/
theorem r642_after_college_division : r642on r642_after_division r642filled r642both = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureSelection
