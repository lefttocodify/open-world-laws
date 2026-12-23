import OWL.World.ES.Cells.GovPowersDecree.Encoding

/-!
# Spain's decree: the cases of review 109

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 78, 79 and 86, the Standing Orders of the Congress of 1982, articles 57, 58, 78, 79 and
151, and the Government Act of 1997, article 5, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r109eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r109first : Date := { year := 1978, month := 12, day := 29 }

/-- The day the Standing Orders of the Congress came into force, 24 February 1982. -/
def r109orders : Date := { year := 1982, month := 2, day := 24 }

/-- The day from which the mirror holds the Government Act, 18 December 1997. -/
def r109act : Date := { year := 1997, month := 12, day := 18 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r109late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 86.2 of the Constitution: «en el plazo de los treinta días siguientes a su
promulgación», days the text does not qualify. -/
def r109thirty : Duration := { count := 30, unit := .unqualifiedDay }

/-- Article 79.2 of the Constitution: «aprobados por la mayoría de los miembros presentes». -/
def r109present : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- Article 79.1 of the Constitution: «con asistencia de la mayoría de sus miembros». -/
def r109quorum : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The vote of the Congreso de los Diputados on a decree-law, by its ordinary majority. -/
def r109vote : Step := .vote .lowerChamber [r109present] [r109quorum]

/-- Whether a step is the deadline of thirty days, whatever the answer says follows when it
passes. -/
def r109limit : Step → Bool := fun s =>
  s == .deadline r109thirty .fails || s == .deadline r109thirty .proceeds ||
    s == .deadline r109thirty .unstated

/-- The four matters of article 86.1 of the Constitution that Core's list holds: «al ordenamiento
de las instituciones básicas del Estado, a los derechos, deberes y libertades de los ciudadanos
regulados en el Título I, al régimen de las Comunidades Autónomas ni al Derecho electoral
general». -/
def r109four : Among Matter := .allBut [.institutions, .rights, .regions, .elections]

/-- The same four, with the duties of the same words as a matter of their own, which Core's list
does not hold. -/
def r109five : Among Matter :=
  .allBut
    [.institutions, .rights, .other "deberes de los ciudadanos regulados en el Título I", .regions,
      .elections]

/-- Article 86.1 of the Constitution, «el Gobierno podrá dictar disposiciones legislativas
provisionales que tomarán la forma de Decretos-leyes»: in 2026 one decision of the Government
makes a decree-law. -/
theorem government_alone_makes_a_decree_law :
    (cell.standard r109late).2.value?.map (·.make.value?) = some (some [.decision .cabinet]) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem government_makes_decree_laws_from_the_first_day :
    (cell.standard r109first).2.value?.map (·.make.value?) = some (some [.decision .cabinet]) := by
  and_intros <;> rfl

/-- Article 5.1 c) of the Government Act gives the approval to the Consejo de Ministros, «Aprobar
los Reales Decretos-Leyes y los Reales Decretos Legislativos», which is the same actor: on the
Act's first day one decision of the Government still makes a decree-law. -/
theorem government_act_names_the_same_maker :
    (cell.standard r109act).2.value?.map (·.make.value?) = some (some [.decision .cabinet]) := by
  and_intros <;> rfl

/-- Article 86.1 was in force on the Constitution's first day: a decree-law may deal with every
matter but the basic institutions, the rights and freedoms of Title I, the regions and electoral
law, with or without the duties of Title I as a fifth matter in the text's words. No other matter
is kept from it, taxes and defence among them: the duties are not read through to either. -/
theorem all_matters_but_those_of_article_86_on_the_first_day :
    (cell.standard r109first).2.value?.map
      (·.matters.value?.map (fun a => Same.same a r109four || Same.same a r109five))
      = some (some true) := by
  and_intros <;> rfl

/-- No later text in the mirror keeps a further matter from a decree-law: the matters in 2026 are
those of the first day. -/
theorem matters_in_2026_are_those_of_the_first_day :
    (cell.standard r109late).2.value?.map (fun a =>
      (cell.standard r109first).2.value?.map (fun b => Same.same a.matters b.matters))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 86.2: the Congress must vote «en el plazo de los treinta días siguientes a su
promulgación», thirty days that the Constitution does not qualify. -/
theorem congress_has_thirty_unqualified_days :
    (cell.standard r109late).2.value?.map (·.approve.value?.map (·.any r109limit))
      = some (some true) := by
  and_intros <;> rfl

/-- Articles 86.2 and 79 of the Constitution: the Congress validates by more than half of the
members present, with more than half of all its members attending. -/
theorem congress_validates_by_its_ordinary_majority :
    (cell.standard r109late).2.value?.map (·.approve.value?.map (·.any (fun s => s == r109vote)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 86.2 names no other step: the approval in 2026 is the deadline and the vote of the
Congress, in that order, with no vote of the Senate. -/
theorem approval_is_a_deadline_and_one_vote :
    (cell.standard r109late).2.value?.map
      (·.approve.value?.map (fun s =>
        s == [.deadline r109thirty .fails, r109vote] ||
          s == [.deadline r109thirty .proceeds, r109vote] ||
          s == [.deadline r109thirty .unstated, r109vote]))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 86.2, «El Congreso habrá de pronunciarse expresamente dentro de dicho plazo sobre su
convalidación o derogación»: a duty to vote in time, with no words on what follows when the
thirty days pass without a vote. -/
theorem no_text_says_what_follows_thirty_days_of_silence :
    (cell.standard r109late).2.value?.map
      (·.approve.value?.map (·.any (fun s => s == .deadline r109thirty .unstated)))
      = some (some true) := by
  and_intros <;> rfl

/-- Articles 86.2 and 79 of the Constitution were in force on its first day: the Congress's vote
by its ordinary majority is in the answer from then. -/
theorem constitution_alone_gives_the_vote_on_its_first_day :
    (cell.standard r109first).2.value?.map (·.approve.value?.map (·.any (fun s => s == r109vote)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 79.1 of the Standing Orders of the Congress restates the rule as «la mayoría simple de
los miembros presentes del órgano correspondiente», which is read the same: on the Standing
Orders' first day the vote is the one the Constitution gives. -/
theorem simple_majority_of_the_standing_orders_is_the_same_vote :
    (cell.standard r109orders).2.value?.map
      (·.approve.value?.map (·.any (fun s => s == r109vote)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 78.2 of the Constitution passes to the Diputación Permanente «las facultades que
correspondan a las Cámaras, de acuerdo con los artículos 86 y 116», which are the Chambers' and
not the Government's: once the Congress is dissolved, who makes a decree-law and on what matters
stay as they were. -/
theorem dissolution_changes_neither_the_maker_nor_the_matters :
    (cell.fire r109late { dissolved := true }).2.value?.map (fun a =>
      (cell.standard r109late).2.value?.map (fun b =>
        Same.same a.make b.make && Same.same a.matters b.matters))
      = some (some true) := by
  and_intros <;> rfl

/-- The same article 78.2, and article 57 of the Standing Orders of the Congress: once the
Congress is dissolved its standing committee approves in its place, so the approval is not the
one of the standard question. -/
theorem dissolution_changes_who_approves :
    (cell.fire r109late { dissolved := true }).2.value?.map (fun a =>
      (cell.standard r109late).2.value?.map (fun b => Same.same a.approve b.approve))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 151.1 of the Standing Orders of the Congress, «en el Pleno de la Cámara o de la
Diputación Permanente, antes de transcurrir los treinta días siguientes a su promulgación»: the
thirty days bind the standing committee too. -/
theorem standing_committee_has_the_same_thirty_days :
    (cell.fire r109late { dissolved := true }).2.value?.map
      (·.approve.value?.map (·.any r109limit))
      = some (some true) := by
  and_intros <;> rfl

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem eve_of_the_constitution_is_outside_coverage :
    (cell.standard r109eve).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersDecree
