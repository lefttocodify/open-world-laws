import OWL.World.ES.Cells.GovOversightOmbudsman.Encoding

/-!
# Spain's ombudsman: the cases of review 124

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
article 54, and the Organic Law 3/1981 on the Defensor del Pueblo, articles 2 and 5, as the text
mirror holds them.
-/

namespace OWL.World.ES.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r124eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r124first : Date := { year := 1978, month := 12, day := 29 }

/-- The day before the mirror holds the Organic Law from, 26 May 1981. -/
def r124before : Date := { year := 1981, month := 5, day := 26 }

/-- The day from which the mirror holds the Organic Law, 27 May 1981. -/
def r124law : Date := { year := 1981, month := 5, day := 27 }

/-- The last day of the first wording of article 2 of the Organic Law, 25 March 1992. -/
def r124apart : Date := { year := 1992, month := 3, day := 25 }

/-- The first day of the second wording of article 2 of the Organic Law, 26 March 1992. -/
def r124joint : Date := { year := 1992, month := 3, day := 26 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r124late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 54 of the Constitution, which leaves the institution to an organic law. -/
def r124fiftyfour : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-54", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará la institución del Defensor del Pueblo, como alto \
      comisionado de las Cortes Generales, designado por éstas" }

/-- Three fifths of all the members of a chamber, article 2.4 of the Organic Law, «las tres
quintas partes de los miembros del Congreso», and article 5.2, «las tres quintas partes de los
componentes de cada Cámara». -/
def r124fifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- More than half of all the members of a chamber: the quorum of article 79.1 of the
Constitution, and the «mayoría absoluta» that article 2.5 of the Organic Law asks of the Senate
in the later rounds. -/
def r124half : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- A chamber's vote by three fifths of all its members. -/
def r124vote : Actor → Step := fun a => .vote a [r124fifths]

/-- The same vote with the quorum written beside it. -/
def r124quorate : Actor → Step := fun a => .vote a [r124fifths] [r124half]

/-- Whether a step is a chamber's vote by three fifths of all its members, with or without the
quorum written beside it. -/
def r124votes : Actor → Step → Bool := fun a s =>
  Same.same s (r124vote a) || Same.same s (r124quorate a)

/-- Article 2.4 of the Organic Law: «se convocará en término no inferior a diez días al Pleno
del Congreso». -/
def r124ten : Step := .wait { count := 10, unit := .unqualifiedDay }

/-- Article 2.4 of the Organic Law: «en un plazo máximo de veinte días». -/
def r124twenty : Step := .deadline { count := 20, unit := .unqualifiedDay } .fails

/-- Whether a nomination is open: any eligible person may apply, or anyone may put a name
forward. -/
def r124open : Nomination → Bool := fun n => Same.same n .application || Same.same n .anyone

/-- The joint committee of the second wording of article 2 of the Organic Law, in the words of
its article 2.2, «una Comisión Mixta Congreso-Senado encargada de relacionarse con el Defensor
del Pueblo», of its article 10.2, «la Comisión Mixta Congreso-Senado de relaciones con el
Defensor del Pueblo», in the first words of either alone, or in those of article 189 quater of
the Standing Orders of the Senate, «la Comisión Mixta de Relaciones con el Defensor del
Pueblo». -/
def r124mixed : List Nomination :=
  [ .only [.actor (.other "Comisión Mixta Congreso-Senado")],
    .only [.actor (.other "Comisión Mixta")],
    .only [.actor (.other "Comisión Mixta Congreso-Senado encargada de relacionarse con el \
      Defensor del Pueblo")],
    .only [.actor (.other "Comisión Mixta Congreso-Senado de relaciones con el Defensor del \
      Pueblo")],
    .only [.actor (.other "Comisión Mixta de Relaciones con el Defensor del Pueblo")] ]

/-- Whether a nomination is the joint committee's alone, under one of those names. -/
def r124committee : Nomination → Bool := fun n => r124mixed.any (fun k => Same.same n k)

/-- Article 5.2 of the Organic Law: «En los demás casos se decidirá, por mayoría de las tres
quintas partes de los componentes de cada Cámara, mediante debate y previa audiencia del
interesado.» The ways this may be written: the Congress's vote and then the Senate's, for a
cause the law states, with or without the quorum, and with or without the hearing of the holder
as a first step. -/
def r124ousting : List Removal :=
  [ .forCause [r124vote .lowerChamber, r124vote .upperChamber],
    .forCause [r124quorate .lowerChamber, r124quorate .upperChamber],
    .forCause [.consultation .ombudsman, r124vote .lowerChamber, r124vote .upperChamber],
    .forCause [.consultation .ombudsman, r124quorate .lowerChamber, r124quorate .upperChamber],
    .forCause [.consultation .person, r124vote .lowerChamber, r124vote .upperChamber],
    .forCause [.consultation .person, r124quorate .lowerChamber, r124quorate .upperChamber] ]

/-- Whether a way to remove the holder is that of article 5.2 of the Organic Law. -/
def r124ousts : Removal → Bool := fun r => r124ousting.any (fun k => Same.same r k)

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem day_before_the_constitution_is_outside_coverage :
    (cell.standard r124eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 54 of the Constitution: «Una ley orgánica regulará la institución del Defensor del
Pueblo, como alto comisionado de las Cortes Generales, designado por éstas». On the
Constitution's first day no organic law is held, and who puts a name forward, who appoints and
who confirms are left to the legislature. -/
theorem choosing_is_left_to_the_organic_law_on_the_first_day :
    (cell.standard r124first).2.value?.map (fun a =>
      Same.same a.nominate (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.appoint (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.confirm (.delegated (.body .legislature) [r124fiftyfour]))
      = some true := by
  and_intros <;> rfl

/-- On the same day the term and the removal are left to the legislature too: article 54 says
nothing of either, and sends the institution to the organic law. -/
theorem term_and_removal_are_left_to_the_organic_law_on_the_first_day :
    (cell.standard r124first).2.value?.map (fun a =>
      Same.same a.term (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.remove (.delegated (.body .legislature) [r124fiftyfour]))
      = some true := by
  and_intros <;> rfl

/-- The day before the mirror holds the Organic Law from, 26 May 1981, no part of the answer is
determined yet. -/
theorem no_part_is_determined_the_day_before_the_organic_law :
    (cell.standard r124before).2.value?.map (fun a =>
      a.nominate.isDetermined || a.appoint.isDetermined || a.confirm.isDetermined ||
        a.term.isDetermined || a.remove.isDetermined)
      = some false := by
  and_intros <;> rfl

/-- That day the five parts are still left to the legislature. -/
theorem every_part_is_still_delegated_the_day_before_the_organic_law :
    (cell.standard r124before).2.value?.map (fun a =>
      Same.same a.nominate (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.appoint (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.confirm (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.term (.delegated (.body .legislature) [r124fiftyfour]) &&
      Same.same a.remove (.delegated (.body .legislature) [r124fiftyfour]))
      = some true := by
  and_intros <;> rfl

/-- From 27 May 1981 the Organic Law gives every part: its article 2 the proposal, the election
and the ratification, its article 2.1 the term, and its article 5 the removal. -/
theorem organic_law_determines_every_part_from_its_first_day :
    (cell.standard r124law).2.value?.map (fun a =>
      a.nominate.isDetermined && a.appoint.isDetermined && a.confirm.isDetermined &&
        a.term.isDetermined && a.remove.isDetermined)
      = some true := by
  and_intros <;> rfl

/-- Article 2.1 of the Organic Law: «El Defensor del Pueblo será elegido por las Cortes
Generales para un periodo de cinco años». In 2026 the term is five years, with no age to leave
at, no limit on serving again, which the law does not speak of, and no other actor's term that
ends it. -/
theorem holder_serves_five_years :
    (cell.standard r124late).2.value?.map (·.term.value?.map (fun t =>
      Same.same t { term := some { count := 5, unit := .year } }))
      = some (some true) := by
  and_intros <;> rfl

/-- The same term on the Organic Law's first day. -/
theorem holder_serves_five_years_from_the_organic_law :
    (cell.standard r124law).2.value?.map (·.term.value?.map (fun t =>
      Same.same t.term (some { count := 5, unit := .year })))
      = some (some true) := by
  and_intros <;> rfl

/-- No provision of the Organic Law speaks of a second term: the answer sets no limit. -/
theorem law_sets_no_limit_on_serving_again :
    (cell.standard r124late).2.value?.map (·.term.value?.map (fun t =>
      t.limit == .unlimited))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 2.4 of the Organic Law: «Será designado quien obtuviese una votación favorable de
las tres quintas partes de los miembros del Congreso». In 2026 the steps that appoint hold the
Congress's vote by three fifths of all its members. -/
theorem congress_elects_by_three_fifths_of_its_members :
    (cell.standard r124late).2.value?.map
      (·.appoint.value?.map (·.any (r124votes .lowerChamber)))
      = some (some true) := by
  and_intros <;> rfl

/-- The same vote on the Organic Law's first day. -/
theorem congress_elects_by_three_fifths_from_the_organic_law :
    (cell.standard r124law).2.value?.map
      (·.appoint.value?.map (·.any (r124votes .lowerChamber)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 2.4 of the Organic Law: «Propuesto el candidato o candidatos, se convocará en
término no inferior a diez días al Pleno del Congreso para que proceda a su elección.» The steps
that appoint hold a wait of ten days, in the law's own unit. -/
theorem ten_days_pass_before_the_congress_votes :
    (cell.standard r124late).2.value?.map
      (·.appoint.value?.map (·.any (fun s => Same.same s r124ten)))
      = some (some true) := by
  and_intros <;> rfl

/-- The Senate's part is the ratification, and article 4.1 of the Organic Law has the Presidents
of the two chambers attest the appointment: the steps that appoint hold no vote of the Senate
and no act of the King, of the Government or of its President. -/
theorem appointing_holds_no_senate_vote_and_no_act_of_king_or_government :
    (cell.standard r124late).2.value?.map (·.appoint.value?.map (·.any (fun s =>
      r124votes .upperChamber s || Same.same s (.decision .headOfState) ||
        Same.same s (.decision .cabinet) || Same.same s (.decision .headOfGovernment))))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 2.4 of the Organic Law: «y posteriormente, en un plazo máximo de veinte días, fuese
ratificado por esta misma mayoría del Senado». In 2026 the steps that confirm hold the Senate's
vote by three fifths of all its members. -/
theorem senate_ratifies_by_the_same_three_fifths :
    (cell.standard r124late).2.value?.map
      (·.confirm.value?.map (·.any (r124votes .upperChamber)))
      = some (some true) := by
  and_intros <;> rfl

/-- The same ratification on the Organic Law's first day. -/
theorem senate_ratifies_by_three_fifths_from_the_organic_law :
    (cell.standard r124law).2.value?.map
      (·.confirm.value?.map (·.any (r124votes .upperChamber)))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words: the Senate has twenty days, in the law's own unit, and whoever is not
ratified within them is not appointed. -/
theorem senate_has_twenty_days_to_ratify :
    (cell.standard r124late).2.value?.map
      (·.confirm.value?.map (·.any (fun s => Same.same s r124twenty)))
      = some (some true) := by
  and_intros <;> rfl

/-- The first round is the one the answer gives: the steps that confirm hold no vote of the
Congress, and not the Senate's «mayoría absoluta» of the later rounds of article 2.5. -/
theorem confirming_holds_no_congress_vote_and_no_absolute_majority :
    (cell.standard r124late).2.value?.map (·.confirm.value?.map (·.any (fun s =>
      r124votes .lowerChamber s || Same.same s (.vote .upperChamber [r124half]) ||
        Same.same s (.vote .upperChamber [r124half] [r124half]))))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 2.3 of the Organic Law, second wording: «Dicha Comisión se reunirá cuando así lo
acuerden conjuntamente el Presidente del Congreso y del Senado, y en todo caso, para proponer a
los Plenos de las Cámaras el candidato o candidatos a Defensor del Pueblo.» In 2026 only the
joint committee puts a name forward. -/
theorem joint_committee_alone_proposes_the_candidates :
    (cell.standard r124late).2.value?.map (·.nominate.value?.map r124committee)
      = some (some true) := by
  and_intros <;> rfl

/-- The same from the first day of that wording, 26 March 1992. -/
theorem one_joint_committee_proposes_from_the_second_wording :
    (cell.standard r124joint).2.value?.map (·.nominate.value?.map r124committee)
      = some (some true) := by
  and_intros <;> rfl

/-- Article 2.3 of the Organic Law, first wording: «Ambas Comisiones se reunirán conjuntamente
cuando así lo acuerde el Presidente del Congreso, y en todo caso y bajo su presidencia, para
proponer a los Plenos de las Cámaras el candidato o candidatos a Defensor del Pueblo.» Until
25 March 1992 the law names no joint committee: the proposal is the two Commissions', one of each
chamber, sitting together. -/
theorem no_joint_committee_under_the_first_wording :
    (cell.standard r124apart).2.value?.map (·.nominate.value?.map r124committee)
      = some (some false) ∧
    (cell.standard r124law).2.value?.map (·.nominate.value?.map r124committee)
      = some (some false) := by
  and_intros <;> rfl

/-- Under either wording the candidates come from the committees of the chambers: nobody applies
for the post, and not anyone may put a name forward. -/
theorem nobody_applies_and_not_anyone_proposes :
    (cell.standard r124law).2.value?.map (·.nominate.value?.map r124open)
      = some (some false) ∧
    (cell.standard r124late).2.value?.map (·.nominate.value?.map r124open)
      = some (some false) := by
  and_intros <;> rfl

/-- Article 5.2 of the Organic Law: «En los demás casos se decidirá, por mayoría de las tres
quintas partes de los componentes de cada Cámara, mediante debate y previa audiencia del
interesado.» In 2026 a holder is removed for a cause the law states, by the Congress's vote and
the Senate's, each by three fifths of all its members. -/
theorem each_chamber_removes_for_cause_by_three_fifths :
    (cell.standard r124late).2.value?.map (·.remove.value?.map (·.any r124ousts))
      = some (some true) := by
  and_intros <;> rfl

/-- The same removal on the Organic Law's first day. -/
theorem each_chamber_removes_for_cause_from_the_organic_law :
    (cell.standard r124law).2.value?.map (·.remove.value?.map (·.any r124ousts))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 5.1 of the Organic Law lists the causes, and its article 5.2 has the President of the
Congress declare the vacancy «en los casos de muerte, renuncia y expiración del plazo del
mandato», none of which removes a holder: the answer holds no other way, and none at will. -/
theorem no_way_to_remove_but_the_vote_of_both_chambers :
    (cell.standard r124late).2.value?.map (·.remove.value?.map (·.all r124ousts))
      = some (some true) := by
  and_intros <;> rfl

/-- The second wording of article 2 keeps its paragraphs 1 and 4, and article 5 has one wording:
the election, the ratification, the term and the removal on 26 March 1992 are those of the day
before. -/
theorem second_wording_changes_only_who_proposes :
    (cell.standard r124joint).2.value?.map (fun a =>
      (cell.standard r124apart).2.value?.map (fun b =>
        Same.same a.appoint b.appoint && Same.same a.confirm b.confirm &&
          Same.same a.term b.term && Same.same a.remove b.remove))
      = some (some true) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOversightOmbudsman
