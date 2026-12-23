import OWL.World.ES.Cells.GovLegislatureStructure.Encoding

/-!
# Spain's structure of the legislature: the cases of review 154

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 66, 68 and 69 and its eighth transitional provision, and the Organic Law 5/1985 on the
general electoral regime, articles 162 and 165, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- Whether a statement holds for the answer on a day. -/
def r154on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether a statement holds for the answer on a day, or the cell gives no answer that day:
the form for a day on which a law in force is not in the mirror. -/
def r154unless : Date → (Answer → Bool) → Bool := fun d p =>
  !((cell.standard d).2.value?.map p == some false)

/-- Four years, the term of article 68.4 and of article 69.6 of the Constitution. -/
def r154four : Option Duration := some { count := 4, unit := .year }

/-- Whether a tenure, where the cell gives one, has a term of four years. -/
def r154term : Outcome Tenure → Bool := fun t =>
  !(t.value?.map (fun v => Same.same v.term r154four) == some false)

/-- Whether the lower chamber has exactly 350 seats. -/
def r154exact : Answer → Bool := fun a => a.lower.seats.value? == some (.exactly 350)

/-- Whether the lower chamber's seats, where the cell gives them, are from 300 to 400. -/
def r154range : Answer → Bool := fun a =>
  !(a.lower.seats.value?.map (fun s => s == .between 300 400) == some false)

/-- Whether the lower chamber's members serve four years. -/
def r154lower : Answer → Bool := fun a =>
  a.lower.term.value?.map (fun v => Same.same v.term r154four) == some true

/-- Whether there is an upper chamber: the cell describes one, or leaves it open with a
blocker. -/
def r154two : Answer → Bool := fun a =>
  a.upper.isDetermined || a.upper.stops.any (fun _ => true)

/-- Whether the upper chamber's members, where the cell gives their term, serve four years. -/
def r154upper : Answer → Bool := fun a =>
  !(a.upper.value?.map (fun c => r154term c.term) == some false)

/-- The ten digits, from which the numbers below a thousand are made. -/
def r154digits : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

/-- Whether a size allows two numbers of members that follow each other, below a thousand: a
size that is one exact number allows none. -/
def r154open : Size → Bool := fun s =>
  r154digits.any (fun a => r154digits.any (fun b => r154digits.any (fun c =>
    s.allows (100 * a + 10 * b + c) && s.allows (100 * a + 10 * b + c + 1))))

/-- Whether the upper chamber's seats, where the cell gives them as a size, are not one exact
number. -/
def r154loose : Answer → Bool := fun a =>
  !(a.upper.value?.map (fun c => !(c.seats.value?.map r154open == some false)) == some false)

/-- The day before the Constitution was published, 28 December 1978. -/
def r154eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r154first : Date := { year := 1978, month := 12, day := 29 }

/-- 1 January 1982, after the last day that the eighth transitional provision gives the chambers
that approved the Constitution. -/
def r154y1982 : Date := { year := 1982, month := 1, day := 1 }

/-- The day the Organic Law 5/1985 was published, 20 June 1985, the day before it came into
force. -/
def r154old : Date := { year := 1985, month := 6, day := 20 }

/-- The day the Organic Law 5/1985 came into force, 21 June 1985. -/
def r154law : Date := { year := 1985, month := 6, day := 21 }

/-- 1 January 2000. -/
def r154y2000 : Date := { year := 2000, month := 1, day := 1 }

/-- The day before the mirror dates the second wording of article 69 of the Constitution,
19 May 2026. -/
def r154before2026 : Date := { year := 2026, month := 5, day := 19 }

/-- The day the mirror dates the second wording of article 69 of the Constitution, 20 May 2026. -/
def r154y2026 : Date := { year := 2026, month := 5, day := 20 }

/-- The day the mirror dates the second wording of article 165 of the Organic Law 5/1985,
3 July 2026. -/
def r154islands : Date := { year := 2026, month := 7, day := 3 }

/-- A day at the end of 2026. -/
def r154late : Date := { year := 2026, month := 12, day := 1 }

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r154_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r154eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day the Constitution was published is inside the cell. -/
theorem r154_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r154first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 68.1 of the Constitution: «El Congreso se compone de un mínimo de 300 y un máximo de
400 Diputados». The electoral rules then in force, which fix the number, are not in the mirror.
Where the cell gives the seats of the lower chamber on the first day, they are from 300 to 400. -/
theorem r154_congress_is_from_300_to_400_on_29_december_1978_where_given :
    r154unless r154first r154range = true := by
  and_intros <;> rfl

/-- The Organic Law 5/1985 came into force the day after it was published. On 20 June 1985 the
seats of the lower chamber, where the cell gives them, are still from 300 to 400. -/
theorem r154_congress_is_from_300_to_400_on_20_june_1985_where_given :
    r154unless r154old r154range = true := by
  and_intros <;> rfl

/-- Article 68.4 of the Constitution: «El Congreso es elegido por cuatro años.» The eighth
transitional provision keeps the chambers that approved the Constitution. Where the cell gives
the term of the lower chamber on the first day, it is four years. -/
theorem r154_deputies_serve_four_years_on_29_december_1978_where_given :
    r154unless r154first (fun a => r154term a.lower.term) = true := by
  and_intros <;> rfl

/-- The eighth transitional provision ends the mandate of the chambers that approved the
Constitution by 15 June 1981. On 1 January 1982 the term of the lower chamber, where the cell
gives it, is four years. -/
theorem r154_deputies_serve_four_years_on_1_january_1982_where_given :
    r154unless r154y1982 (fun a => r154term a.lower.term) = true := by
  and_intros <;> rfl

/-- Article 66.1 of the Constitution: the Cortes Generales «están formadas por el Congreso de los
Diputados y el Senado». Where the cell answers on the first day, there is an upper chamber. -/
theorem r154_two_chambers_on_29_december_1978_where_answered :
    r154unless r154first r154two = true := by
  and_intros <;> rfl

/-- Article 162.1 of the Organic Law 5/1985: «El Congreso está formado por trescientos cincuenta
Diputados.» From 21 June 1985 the lower chamber has exactly 350 seats. -/
theorem r154_congress_has_350_seats_on_21_june_1985 :
    r154on r154law r154exact = true := by
  and_intros <;> rfl

/-- Article 162 has one wording: 350 seats on 1 January 2000. -/
theorem r154_congress_has_350_seats_on_1_january_2000 :
    r154on r154y2000 r154exact = true := by
  and_intros <;> rfl

/-- The second wording of article 69 of the Constitution is on the Senate: the lower chamber
still has 350 seats on 20 May 2026. -/
theorem r154_congress_has_350_seats_on_20_may_2026 :
    r154on r154y2026 r154exact = true := by
  and_intros <;> rfl

/-- The second wording of article 165 of the Organic Law 5/1985 is on the Senate: the lower
chamber still has 350 seats on 3 July 2026. -/
theorem r154_congress_has_350_seats_on_3_july_2026 :
    r154on r154islands r154exact = true := by
  and_intros <;> rfl

/-- At the end of 2026 the lower chamber has 350 seats. -/
theorem r154_congress_has_350_seats_at_the_end_of_2026 :
    r154on r154late r154exact = true := by
  and_intros <;> rfl

/-- Article 68.4 of the Constitution: «El mandato de los Diputados termina cuatro años después de
su elección o el día de la disolución de la Cámara.» On 21 June 1985 the term is four years. -/
theorem r154_deputies_serve_four_years_on_21_june_1985 :
    r154on r154law r154lower = true := by
  and_intros <;> rfl

/-- Article 68 has one wording: at the end of 2026 the term is four years. -/
theorem r154_deputies_serve_four_years_at_the_end_of_2026 :
    r154on r154late r154lower = true := by
  and_intros <;> rfl

/-- No text sets an age at which a Diputado must leave or a number of terms that one may serve. -/
theorem r154_deputies_have_no_age_and_no_limit_of_terms_at_the_end_of_2026 :
    r154on r154late (fun a =>
      a.lower.term.value?.map (fun v => v.retirement == none && v.limit == .unlimited) ==
        some true) = true := by
  and_intros <;> rfl

/-- Article 66.1 of the Constitution: on 21 June 1985 there is an upper chamber. -/
theorem r154_two_chambers_on_21_june_1985 :
    r154on r154law r154two = true := by
  and_intros <;> rfl

/-- Article 66 has one wording: at the end of 2026 there is an upper chamber. -/
theorem r154_two_chambers_at_the_end_of_2026 :
    r154on r154late r154two = true := by
  and_intros <;> rfl

/-- Article 69.6 of the Constitution: «El Senado es elegido por cuatro años.» Where the cell gives
the term of the upper chamber on 21 June 1985, it is four years. -/
theorem r154_senators_serve_four_years_on_21_june_1985_where_given :
    r154on r154law r154upper = true := by
  and_intros <;> rfl

/-- Article 69.6 is the same in the wording of 20 May 2026. Where the cell gives the term of the
upper chamber at the end of 2026, it is four years. -/
theorem r154_senators_serve_four_years_at_the_end_of_2026_where_given :
    r154on r154late r154upper = true := by
  and_intros <;> rfl

/-- Article 69.5 of the Constitution has each Comunidad Autónoma designate «un Senador y otro más
por cada millón de habitantes de su respectivo territorio», so the number of Senators moves
with the population. Where the cell gives the seats of the upper chamber as a size on 21 June
1985, the size is not one exact number. -/
theorem r154_senate_has_no_exact_number_on_21_june_1985 :
    r154on r154law r154loose = true := by
  and_intros <;> rfl

/-- The day before the second wording of article 69, the seats of the upper chamber are still
not one exact number. -/
theorem r154_senate_has_no_exact_number_on_19_may_2026 :
    r154on r154before2026 r154loose = true := by
  and_intros <;> rfl

/-- The wordings of 2026 give Formentera a Senator of its own and keep the Senators that the
Comunidades Autónomas designate: the seats of the upper chamber are still not one exact number. -/
theorem r154_senate_has_no_exact_number_on_3_july_2026 :
    r154on r154islands r154loose = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureStructure
