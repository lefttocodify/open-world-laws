import OWL.World.ES.Cells.GovPowersConfidence.Encoding

/-!
# Spain's confidence: the cases of review 103

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 79, 99, 101, 108 and 113 to 115, and the Standing Orders of the Congress of 1982,
articles 79, 85, 90 and 175 to 179, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r103first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in 1980, before the Standing Orders of the Congress of 1982. -/
def r103early : Date := { year := 1980, month := 6, day := 1 }

/-- The day from which the mirror holds the Standing Orders of the Congress, 24 February 1982. -/
def r103orders : Date := { year := 1982, month := 2, day := 24 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r103late : Date := { year := 2026, month := 12, day := 1 }

/-- Constitution, article 113.1: the Congress adopts the motion by absolute majority. -/
def r103vote : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-113", version := "1978-12-29"
    language := "es"
    quote := "El Congreso de los Diputados puede exigir la responsabilidad política del \
      Gobierno mediante la adopción por mayoría absoluta de la moción de censura." }

/-- Constitution, article 114.2: the Government resigns and the motion's candidate is taken to
have the confidence of the chamber. -/
def r103successor : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-114", version := "1978-12-29"
    language := "es"
    quote := "Si el Congreso adopta una moción de censura, el Gobierno presentará su dimisión \
      al Rey y el candidato incluido en aquélla se entenderá investido de la confianza de la \
      Cámara a los efectos previstos en el artículo 99." }

/-- Article 113.2: «al menos por la décima parte de los Diputados». -/
def r103tenth : VoteThreshold :=
  { share := { num := 1, den := 10 }, base := .allMembers, bound := .atLeast }

/-- Standing Orders of the Congress, article 177.5, in its first wording: «la mayoría absoluta de
los miembros del Congreso de los Diputados». The wording of 2025 says «de los miembros del
Congreso». -/
def r103majority : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- In 2026 the motion is three steps: a tenth of the deputies move it (article 113.2), five days
pass from its presentation (article 113.3), and the Congress adopts it by a majority of all its
members (article 113.1, and article 177.5 of the Standing Orders). The bureau's admission of a
motion that meets the requirements (Standing Orders, article 176.1) is an act the text obliges
and not a step, and the alternative motions of article 113.3 are other motions, not a step of
this one. -/
theorem a_tenth_moves_five_days_pass_and_a_majority_of_all_deputies_adopts :
    (cell.standard r103late).2.value?.map (fun a => Same.same a.motion
      (.determined
        [ .initiative [.members .lowerChamber (.share r103tenth)],
          .wait { count := 5, unit := .unqualifiedDay },
          .vote .lowerChamber [r103majority] ]
        [r103vote])) = some true := by
  and_intros <;> rfl

/-- Article 113.3 says «cinco días» and no more. The Constitution gives no rule for counting its
periods of days, and the rule of the Standing Orders (article 90.1, «días hábiles») is for the
periods the Standing Orders set, not for one they restate from the Constitution. So the five days
are neither calendar days nor working days. -/
theorem five_days_are_neither_calendar_nor_working_days :
    (cell.standard r103late).2.value?.map (fun a => Same.same a.motion
      (.determined
        [ .initiative [.members .lowerChamber (.share r103tenth)],
          .wait { count := 5, unit := .day },
          .vote .lowerChamber [r103majority] ]
        [r103vote])) = some false ∧
    (cell.standard r103late).2.value?.map (fun a => Same.same a.motion
      (.determined
        [ .initiative [.members .lowerChamber (.share r103tenth)],
          .wait { count := 5, unit := .workingDay 5 },
          .vote .lowerChamber [r103majority] ]
        [r103vote])) = some false ∧
    (cell.standard r103late).2.value?.map (fun a => Same.same a.motion
      (.determined
        [ .initiative [.members .lowerChamber (.share r103tenth)],
          .wait { count := 5, unit := .workingDay 6 },
          .vote .lowerChamber [r103majority] ]
        [r103vote])) = some false := by
  and_intros <;> rfl

/-- Article 114.2: the candidate the motion names «se entenderá investido de la confianza de la
Cámara» and the King appoints that candidate. The motion names the successor, on the first day,
in 1980 and in 2026. -/
theorem adopted_motion_puts_its_candidate_in_office :
    (cell.standard r103first).2.value?.map (·.follows.value?) = some (some .successor) ∧
    (cell.standard r103early).2.value?.map (·.follows.value?) = some (some .successor) ∧
    (cell.standard r103late).2.value?.map (·.follows.value?) = some (some .successor) := by
  and_intros <;> rfl

/-- A bare resignation is what article 114.1 gives for a question of confidence that is lost,
which the topic leaves out, and article 115.2 bars a proposal to dissolve while a motion of
censure is pending. So what follows an adopted motion is neither `resign` nor
`resignOrDissolve`. -/
theorem adopted_motion_is_neither_bare_resignation_nor_dissolution :
    (cell.standard r103late).2.value?.map (fun a => Same.same a.follows
      (.determined .resign [r103successor])) = some false ∧
    (cell.standard r103late).2.value?.map (fun a => Same.same a.follows
      (.determined .resignOrDissolve [r103successor])) = some false ∧
    (cell.standard r103early).2.value?.map (fun a => Same.same a.follows
      (.determined .resign [r103successor])) = some false ∧
    (cell.standard r103early).2.value?.map (fun a => Same.same a.follows
      (.determined .resignOrDissolve [r103successor])) = some false := by
  and_intros <;> rfl

/-- Articles 113.2 and 113.3 are in the Constitution's first wording: before the Standing Orders
of 1982, on the first day and in 1980, the motion already has the tenth of the deputies as its
movers and the five days as its wait. This case does not say of what the absolute majority of
article 113.1 was a majority before the Standing Orders said it. -/
theorem tenth_and_five_days_come_from_the_constitution_alone :
    (cell.standard r103first).2.value?.map (·.motion.value?.map fun s =>
      s.any (fun x => Same.same x (.initiative [.members .lowerChamber (.share r103tenth)])) &&
      s.any (fun x => Same.same x (.wait { count := 5, unit := .unqualifiedDay }))) =
        some (some true) ∧
    (cell.standard r103early).2.value?.map (·.motion.value?.map fun s =>
      s.any (fun x => Same.same x (.initiative [.members .lowerChamber (.share r103tenth)])) &&
      s.any (fun x => Same.same x (.wait { count := 5, unit := .unqualifiedDay }))) =
        some (some true) := by
  and_intros <;> rfl

/-- The Constitution was published and came into force on 29 December 1978. The day before is
outside the cell, and the first day is not. -/
theorem censure_starts_with_the_constitution :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r103first).1 = "outside-coverage") ∧
    (cell.standard r103first).2.isDetermined = true := by
  decide +kernel

/-- Article 113.1 gives the motion to the Congress of the Deputies alone: no step is a vote of
the Senate or of the Cortes Generales as one body. The King's appointment of the candidate
(article 114.2) follows the adopted motion and is not a step of it. -/
theorem senate_and_king_take_no_step_in_the_motion :
    (cell.standard r103late).2.value?.map (·.motion.value?.map fun s =>
      s.any (fun x => Same.same x (.vote .upperChamber [r103majority])) ||
      s.any (fun x => Same.same x (.vote .legislature [r103majority])) ||
      s.any (fun x => Same.same x (.decision .headOfState))) = some (some false) := by
  and_intros <;> rfl

/-- Article 177.5 of the Standing Orders of the Congress, which the mirror holds from 24 February
1982: «el voto favorable de la mayoría absoluta de los miembros del Congreso de los Diputados».
From that day the vote is the Congress's, by more than half of all its members. -/
theorem standing_orders_count_the_majority_over_all_deputies :
    (cell.standard r103orders).2.value?.map (·.motion.value?.map fun s =>
      s.any (fun x => Same.same x (.vote .lowerChamber [r103majority]))) = some (some true) ∧
    (cell.standard { year := 1983, month := 1, day := 1 }).2.value?.map
      (·.motion.value?.map fun s =>
        s.any (fun x => Same.same x (.vote .lowerChamber [r103majority]))) =
          some (some true) := by
  and_intros <;> rfl

/-- A majority of the deputies present is the rule for other decisions (Constitution,
article 79.2), and not the majority that adopts the motion in 2026. -/
theorem majority_of_those_present_does_not_adopt :
    (cell.standard r103late).2.value?.map (·.motion.value?.map fun s =>
      s.any (fun x => Same.same x
        (.vote .lowerChamber
          [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }])))
      = some (some false) := by
  and_intros <;> rfl

/-- In 2026 the text settles the whole answer: nothing in it is left open or to a person. -/
theorem censure_answer_in_2026_leaves_nothing_open :
    isPartial (cell.standard r103late).2 = false ∧
    humanPoints (cell.standard r103late).2 = [] := by
  and_intros <;> rfl

/-- The whole answer in 2026, both parts at once. -/
theorem whole_answer_in_2026_is_a_constructive_motion :
    (cell.standard r103late).2.value?.map (fun a => Same.same a
      { motion := .determined
          [ .initiative [.members .lowerChamber (.share r103tenth)],
            .wait { count := 5, unit := .unqualifiedDay },
            .vote .lowerChamber [r103majority] ]
          [r103vote]
        follows := .determined .successor [r103successor] }) = some true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersConfidence
