import OWL.World.ES.Cells.GovLegislatureSelection.Encoding

/-!
# Spain's selection of the legislature: the cases of review 157

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 66, 68 and 69 and its eighth transitional provision, and the Organic Law 5/1985 on the
general electoral regime, articles 162, 165 and 166, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- Whether a statement holds for the answer on a day. -/
def r157on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether a statement holds for the answer on a day, or the cell gives no answer that day:
the form for a day on which a law in force is not in the mirror. -/
def r157unless : Date → (Answer → Bool) → Bool := fun d p =>
  !((cell.standard d).2.value?.map p == some false)

/-- Organic Law 5/1985, article 162.1: 350 Diputados. -/
def r157seats : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientosesentaydos", version := "1985-06-21"
    language := "es"
    quote := "El Congreso está formado por trescientos cincuenta Diputados." }

/-- The lower chamber as the text gives it from 21 June 1985: 350 seats, all filled by the
voters. -/
def r157congress : List Seats :=
  [{ seats := .determined (.exactly 350) [r157seats], selection := .direct }]

/-- Whether the lower chamber is 350 seats filled by the voters, and nothing else. -/
def r157lower : Answer → Bool := fun a =>
  a.lower.value?.map (fun l => Same.sets l r157congress) == some true

/-- Whether the lower chamber's seats, where the cell lists them, are all filled by the voters
and, where it gives their number, are from 300 to 400. -/
def r157early : Answer → Bool := fun a =>
  !(a.lower.value?.map (fun l =>
    l.any (fun _ => true) && l.all (fun s => s.selection == .direct &&
      !(s.seats.value?.map (fun z => z == .between 300 400) == some false))) == some false)

/-- Whether seats are filled by the Comunidades Autónomas, whether the cell writes their
designation as an election by a body or as an appointment. -/
def r157regional : Seats → Bool := fun s =>
  s.selection == .indirect .regions || s.selection == .appointed .regions

/-- Whether a statement holds for the upper chamber's seats, where the cell lists them. -/
def r157senate : (List Seats → Bool) → Answer → Bool := fun p a =>
  !(a.upper.value?.map p == some false)

/-- Whether there is an upper chamber: the cell lists its seats, or leaves it open with a
blocker. -/
def r157two : Answer → Bool := fun a =>
  a.upper.isDetermined || a.upper.stops.any (fun _ => true)

/-- Whether some seats are filled by the voters. -/
def r157voted : List Seats → Bool := fun l => l.any (fun s => s.selection == .direct)

/-- Whether every seat is filled by the voters or by the Comunidades Autónomas. -/
def r157kinds : List Seats → Bool := fun l =>
  l.all (fun s => s.selection == .direct || r157regional s)

/-- The ten digits, from which the numbers below a thousand are made. -/
def r157digits : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

/-- Whether a size allows two numbers of members that follow each other, below a thousand: a
size that is one exact number allows none. -/
def r157open : Size → Bool := fun s =>
  r157digits.any (fun a => r157digits.any (fun b => r157digits.any (fun c =>
    s.allows (100 * a + 10 * b + c) && s.allows (100 * a + 10 * b + c + 1))))

/-- Whether the seats that the Comunidades Autónomas fill, where the cell gives their number as
a size, are not one exact number. -/
def r157loose : List Seats → Bool := fun l =>
  l.all (fun s => !(r157regional s) || !(s.seats.value?.map r157open == some false))

/-- The day before the Constitution was published, 28 December 1978. -/
def r157eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r157first : Date := { year := 1978, month := 12, day := 29 }

/-- 1 January 1982, after the last day that the eighth transitional provision gives the chambers
that approved the Constitution. -/
def r157y1982 : Date := { year := 1982, month := 1, day := 1 }

/-- The day the Organic Law 5/1985 was published, 20 June 1985, the day before it came into
force. -/
def r157old : Date := { year := 1985, month := 6, day := 20 }

/-- The day the Organic Law 5/1985 came into force, 21 June 1985. -/
def r157law : Date := { year := 1985, month := 6, day := 21 }

/-- 1 January 2000. -/
def r157y2000 : Date := { year := 2000, month := 1, day := 1 }

/-- The day the mirror dates the second wording of article 69 of the Constitution, 20 May 2026. -/
def r157y2026 : Date := { year := 2026, month := 5, day := 20 }

/-- The day the mirror dates the second wording of article 165 of the Organic Law 5/1985, 3 July
2026. -/
def r157islands : Date := { year := 2026, month := 7, day := 3 }

/-- A day at the end of 2026. -/
def r157late : Date := { year := 2026, month := 12, day := 1 }

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r157_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r157eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day the Constitution was published is inside the cell. -/
theorem r157_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r157first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 68.1 of the Constitution: «El Congreso se compone de un mínimo de 300 y un máximo de
400 Diputados, elegidos por sufragio universal, libre, igual, directo y secreto, en los
términos que establezca la ley.» The electoral rules then in force, which fix the number,
are not in the mirror. Where the cell lists the seats of the lower chamber on the first day,
the voters fill them all, and their number, where the cell gives it, is from 300 to 400. -/
theorem r157_deputies_are_elected_by_the_voters_on_29_december_1978_where_listed :
    r157unless r157first r157early = true := by
  and_intros <;> rfl

/-- The Organic Law 5/1985 came into force the day after it was published. On 20 June 1985 the
seats of the lower chamber, where the cell lists them, are filled by the voters, and their
number, where the cell gives it, is still from 300 to 400. -/
theorem r157_deputies_are_elected_by_the_voters_on_20_june_1985_where_listed :
    r157unless r157old r157early = true := by
  and_intros <;> rfl

/-- Article 162.1 of the Organic Law 5/1985: «El Congreso está formado por trescientos cincuenta
Diputados.» Article 68.1 of the Constitution has them «elegidos por sufragio universal,
libre, igual, directo y secreto». From 21 June 1985 the lower chamber is 350 seats filled by
the voters, and nothing else. -/
theorem r157_congress_is_350_seats_filled_by_the_voters_on_21_june_1985 :
    r157on r157law r157lower = true := by
  and_intros <;> rfl

/-- Article 162 has one wording: 350 seats filled by the voters on 1 January 2000. -/
theorem r157_congress_is_350_seats_filled_by_the_voters_on_1_january_2000 :
    r157on r157y2000 r157lower = true := by
  and_intros <;> rfl

/-- The second wording of article 69 of the Constitution is on the Senate: the lower chamber is
the same on 20 May 2026. -/
theorem r157_congress_is_350_seats_filled_by_the_voters_on_20_may_2026 :
    r157on r157y2026 r157lower = true := by
  and_intros <;> rfl

/-- The second wording of article 165 of the Organic Law 5/1985 is on the Senate: the lower
chamber is the same on 3 July 2026. -/
theorem r157_congress_is_350_seats_filled_by_the_voters_on_3_july_2026 :
    r157on r157islands r157lower = true := by
  and_intros <;> rfl

/-- At the end of 2026 the lower chamber is 350 seats filled by the voters. -/
theorem r157_congress_is_350_seats_filled_by_the_voters_at_the_end_of_2026 :
    r157on r157late r157lower = true := by
  and_intros <;> rfl

/-- Article 66.1 of the Constitution: the Cortes Generales «están formadas por el Congreso de
los Diputados y el Senado». Where the cell answers on the first day, there is an upper
chamber. -/
theorem r157_two_chambers_on_29_december_1978_where_answered :
    r157unless r157first r157two = true := by
  and_intros <;> rfl

/-- On 21 June 1985 there is an upper chamber. -/
theorem r157_two_chambers_on_21_june_1985 :
    r157on r157law r157two = true := by
  and_intros <;> rfl

/-- Article 66 has one wording: at the end of 2026 there is an upper chamber. -/
theorem r157_two_chambers_at_the_end_of_2026 :
    r157on r157late r157two = true := by
  and_intros <;> rfl

/-- Article 69.2 of the Constitution: «En cada provincia se elegirán cuatro Senadores por
sufragio universal, libre, igual, directo y secreto por los votantes de cada una de ellas».
Article 166.1 of the Organic Law 5/1985 calls it «La elección directa de los Senadores en
las circunscripciones provinciales, insulares y en Ceuta y Melilla». Where the cell lists
the seats of the upper chamber on 21 June 1985, some are filled by the voters. -/
theorem r157_senators_of_the_provinces_are_elected_by_the_voters_on_21_june_1985_where_listed :
    r157on r157law (r157senate r157voted) = true := by
  and_intros <;> rfl

/-- Article 69.2 is the same in the wording of 20 May 2026. Where the cell lists the seats of
the upper chamber at the end of 2026, some are filled by the voters. -/
theorem r157_senators_of_the_provinces_are_elected_by_the_voters_at_the_end_of_2026_where_listed :
    r157on r157late (r157senate r157voted) = true := by
  and_intros <;> rfl

/-- Article 69.5 of the Constitution: «Las Comunidades Autónomas designarán además un Senador y
otro más por cada millón de habitantes de su respectivo territorio. La designación
corresponderá a la Asamblea legislativa o, en su defecto, al órgano colegiado superior de la
Comunidad Autónoma». Where the cell lists the seats of the upper chamber on 21 June 1985,
some are filled by the Comunidades Autónomas, whether it writes the designation as an
election by a body or as an appointment. -/
theorem r157_communities_fill_seats_of_the_senate_on_21_june_1985_where_listed :
    r157on r157law (r157senate (fun l => l.any r157regional)) = true := by
  and_intros <;> rfl

/-- Article 69.5 is the same in the wording of 20 May 2026. -/
theorem r157_communities_fill_seats_of_the_senate_on_20_may_2026_where_listed :
    r157on r157y2026 (r157senate (fun l => l.any r157regional)) = true := by
  and_intros <;> rfl

/-- Article 165.4 of the Organic Law 5/1985, in both its wordings: «Las Comunidades Autónomas
designan además un Senador y otro más para cada millón de habitantes de su respectivo
territorio.» -/
theorem r157_communities_fill_seats_of_the_senate_at_the_end_of_2026_where_listed :
    r157on r157late (r157senate (fun l => l.any r157regional)) = true := by
  and_intros <;> rfl

/-- Article 69 of the Constitution knows two kinds of Senator: those elected by the voters of
the provinces, the islands, Ceuta and Melilla, and those that the Comunidades Autónomas
designate. The eighth transitional provision ends the mandate of the chambers that approved
the Constitution by 15 June 1981. Where the cell lists the seats of the upper chamber on 1
January 1982, each is of one of the two kinds. -/
theorem r157_no_other_kind_of_senator_on_1_january_1982_where_listed :
    r157unless r157y1982 (r157senate r157kinds) = true := by
  and_intros <;> rfl

/-- Where the cell lists the seats of the upper chamber on 21 June 1985, each is filled by the
voters or by the Comunidades Autónomas. -/
theorem r157_no_other_kind_of_senator_on_21_june_1985_where_listed :
    r157on r157law (r157senate r157kinds) = true := by
  and_intros <;> rfl

/-- Where the cell lists the seats of the upper chamber at the end of 2026, each is filled by
the voters or by the Comunidades Autónomas. -/
theorem r157_no_other_kind_of_senator_at_the_end_of_2026_where_listed :
    r157on r157late (r157senate r157kinds) = true := by
  and_intros <;> rfl

/-- Article 69.5 of the Constitution gives each Comunidad Autónoma «un Senador y otro más por
cada millón de habitantes de su respectivo territorio», so the number of designated Senators
moves with the population. Where the cell gives the seats that the Comunidades Autónomas
fill as a size on 21 June 1985, the size is not one exact number. -/
theorem r157_designated_senators_are_no_exact_number_on_21_june_1985 :
    r157on r157law (r157senate r157loose) = true := by
  and_intros <;> rfl

/-- The wordings of 2026 keep the Senators that the Comunidades Autónomas designate: their seats
are still not one exact number. -/
theorem r157_designated_senators_are_no_exact_number_on_3_july_2026 :
    r157on r157islands (r157senate r157loose) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureSelection
