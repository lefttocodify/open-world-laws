import OWL.World.ES.Cells.GovProsecutionChief.Encoding

/-!
# Spain's chief prosecutor: the cases of review 129

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
article 124, and the Organic Statute of the Public Prosecution Service, Law 50/1981, articles 8,
28, 29, 31 and 55 and its second final provision, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r129eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r129first : Date := { year := 1978, month := 12, day := 29 }

/-- The day before the mirror holds the Organic Statute from, 1 February 1982. -/
def r129old : Date := { year := 1982, month := 2, day := 1 }

/-- The day from which the mirror holds the Organic Statute, 2 February 1982. -/
def r129statute : Date := { year := 1982, month := 2, day := 2 }

/-- A day under the first wording of articles 29 and 31 of the Organic Statute. -/
def r129middle : Date := { year := 1995, month := 6, day := 1 }

/-- The last day of the first wording of article 29 of the Organic Statute, 10 October 2007. -/
def r129before : Date := { year := 2007, month := 10, day := 10 }

/-- The first day of the wording of 2007 of articles 28, 29 and 31, 11 October 2007. -/
def r129reform : Date := { year := 2007, month := 10, day := 11 }

/-- The day before the wording of 2024 of articles 28 and 29, 5 August 2024. -/
def r129fifth : Date := { year := 2024, month := 8, day := 5 }

/-- The first day of the wording of 2024 of articles 28 and 29, 6 August 2024. -/
def r129sixth : Date := { year := 2024, month := 8, day := 6 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r129late : Date := { year := 2026, month := 12, day := 1 }

/-- A gap: the Statute of 1926 that the Organic Statute's second final provision repeals,
«Queda derogado el Estatuto del Ministerio Fiscal de veintiuno de junio de mil novecientos
veintiséis», which the mirror does not hold. Blockers compare by kind, so the words here need not
be the cell's. -/
def r129gap : Blocker := .gap "Estatuto del Ministerio Fiscal de 21 de junio de 1926"

/-- «oído el Consejo General del Poder Judicial», article 124.4 of the Constitution. -/
def r129heard : Step := .consultation .judicialCouncil

/-- «será nombrado por el Rey», article 124.4 of the Constitution. -/
def r129king : Step := .decision .headOfState

/-- «a propuesta del Gobierno», where the proposal is a step of a removal. -/
def r129proposal : Step := .initiative [.actor .cabinet]

/-- The appointment of article 124.4 of the Constitution: the Council is heard and the King
appoints. The Government's proposal is the nomination. -/
def r129appointing : List Step := [r129heard, r129king]

/-- Article 29.1 of the Organic Statute, first wording: «será nombrado y cesado por el Rey, a
propuesta del Gobierno, oído previamente el Consejo General del Poder Judicial». The ways this
removal may be written with the Council heard: for any reason, the King's act last. -/
def r129consulted : List Removal :=
  [ .atWill [r129heard, r129proposal, r129king],
    .atWill [r129proposal, r129heard, r129king],
    .atWill [r129heard, r129king] ]

/-- The same removal written without the hearing of the Council. -/
def r129unheard : List Removal :=
  [ .atWill [r129proposal, r129king],
    .atWill [r129king] ]

/-- Whether a way to remove is the King's, for any reason, in any of those five forms. -/
def r129dismisses : Removal → Bool := fun r =>
  r129consulted.any (fun k => Same.same r k) || r129unheard.any (fun k => Same.same r k)

/-- Article 31 of the Organic Statute, wording of 2007: before the term ends the holder leaves
only for a cause the law lists, and «La existencia de las causas de cese mencionadas en los
apartados a), b), c) y d) del número anterior será apreciada por el Consejo de Ministros.» The
ways this may be written: for cause, the Council of Ministers' decision, with or without the
King's act after it. -/
def r129causes : List Removal :=
  [ .forCause [.decision .cabinet],
    .forCause [.decision .cabinet, r129king],
    .forCause [r129proposal, r129king] ]

/-- Whether a way to remove is that of article 31 in the wording of 2007. -/
def r129ousts : Removal → Bool := fun r => r129causes.any (fun k => Same.same r k)

/-- Article 31 of the Organic Statute, wording of 2007: four years, one mandate, and the end of
the Government that proposed the holder ends it. -/
def r129tenure : Tenure :=
  { term := some { count := 4, unit := .year }, limit := .total 1, endsWith := some .cabinet }

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem eve_of_the_constitution_is_before_the_cell :
    (cell.standard r129eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 124.4 of the Constitution: «El Fiscal General del Estado será nombrado por el Rey, a
propuesta del Gobierno, oído el Consejo General del Poder Judicial.» On the Constitution's first
day only the Government puts a name forward. -/
theorem government_alone_proposes_from_the_constitution :
    (cell.standard r129first).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) := by
  and_intros <;> rfl

/-- The same words: the Council is heard and the King appoints, and no text sets how the
Government settles its proposal. -/
theorem council_is_heard_and_the_king_appoints_from_the_constitution :
    (cell.standard r129first).2.value?.map (·.appointment.appoint.value?) =
      some (some r129appointing) := by
  and_intros <;> rfl

/-- Article 124 of the Constitution says nothing of a term or of removal, and the Statute of 1926
was then in force, which the mirror does not hold: on the first day each is a gap. -/
theorem term_and_removal_wait_for_the_old_statute :
    (cell.standard r129first).2.value?.map (fun a =>
      Same.same a.appointment.term (.undetermined [r129gap]) &&
      Same.same a.appointment.remove (.undetermined [r129gap]))
      = some true := by
  and_intros <;> rfl

/-- Nor does article 124 say who may instruct the holder: on the first day each list of
instructions is a gap. -/
theorem instructions_wait_for_the_old_statute :
    (cell.standard r129first).2.value?.map (fun a =>
      Same.outcomesBy Same.sets a.inCase (.undetermined [r129gap]) &&
      Same.outcomesBy Same.sets a.general (.undetermined [r129gap]))
      = some true := by
  and_intros <;> rfl

/-- The day before the mirror holds the Organic Statute from, 1 February 1982, the term and the
removal are still gaps, and the appointment is still the Constitution's. -/
theorem nothing_changes_before_the_organic_statute :
    (cell.standard r129old).2.value?.map (fun a =>
      Same.same a.appointment.term (.undetermined [r129gap]) &&
      Same.same a.appointment.remove (.undetermined [r129gap]))
      = some true ∧
    (cell.standard r129old).2.value?.map (·.appointment.appoint.value?) =
      some (some r129appointing) := by
  and_intros <;> rfl

/-- From 2 February 1982 the Organic Statute is held, and it writes no term: neither its article
29 nor its article 31, in their first wordings, says how long the holder serves. -/
theorem first_wording_writes_no_term :
    (cell.standard r129statute).2.value?.map (fun a =>
      Same.same a.appointment.term (.noRule ["term"] []))
      = some true ∧
    (cell.standard r129middle).2.value?.map (fun a =>
      Same.same a.appointment.term (.noRule ["term"] []))
      = some true := by
  and_intros <;> rfl

/-- Article 29.1 of the Organic Statute, first wording: «El Fiscal General del Estado será
nombrado y cesado por el Rey, a propuesta del Gobierno, oído previamente el Consejo General del
Poder Judicial». From 2 February 1982 the King removes the holder, for any reason. -/
theorem king_removes_at_will_under_the_first_wording :
    (cell.standard r129statute).2.value?.map (·.appointment.remove.value?.map (·.any r129dismisses))
      = some (some true) ∧
    (cell.standard r129middle).2.value?.map (·.appointment.remove.value?.map (·.any r129dismisses))
      = some (some true) := by
  and_intros <;> rfl

/-- The first wording states no cause and no other way: every way to remove is the King's, for
any reason. -/
theorem no_removal_for_cause_under_the_first_wording :
    (cell.standard r129middle).2.value?.map (·.appointment.remove.value?.map (·.all r129dismisses))
      = some (some true) := by
  and_intros <;> rfl

/-- The same sentence, read by its words: «oído previamente el Consejo General del Poder
Judicial» stands after «nombrado y cesado», so the Council is heard before a removal as before an
appointment. -/
theorem council_is_heard_before_a_removal_under_the_first_wording :
    (cell.standard r129middle).2.value?.map (·.appointment.remove.value?.map
      (·.any (fun r => r129consulted.any (fun k => Same.same r k))))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 29.1 of the Organic Statute keeps the Constitution's appointment: the Government
proposes, the Council is heard and the King appoints, and no other body must approve. -/
theorem organic_statute_keeps_the_appointment :
    (cell.standard r129statute).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) ∧
    (cell.standard r129statute).2.value?.map (·.appointment.appoint.value?) =
      some (some r129appointing) ∧
    (cell.standard r129statute).2.value?.map (·.appointment.confirm.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- Article 55 of the Organic Statute: «Tampoco podrá recibir ningún miembro del Ministerio
Fiscal órdenes o indicaciones relativas al modo de cumplir sus funciones más que de sus
superiores jerárquicos.» The holder has no superior in the service, and under article 8 the
Government may only ask: «El Gobierno podrá interesar del Fiscal General del Estado que promueva
ante los Tribunales las actuaciones pertinentes en orden a la defensa del interés público», on
which the holder «resolverá sobre la viabilidad o procedencia de las actuaciones interesadas».
From 2 February 1982 no one outside the service may instruct the holder in a case. -/
theorem nobody_instructs_in_a_case_from_the_organic_statute :
    (cell.standard r129statute).2.value?.map (·.inCase.value?) = some (some []) ∧
    (cell.standard r129middle).2.value?.map (·.inCase.value?) = some (some []) := by
  and_intros <;> rfl

/-- Article 28 of the Organic Statute, first wording: «Cuando se trate del Fiscal General del
Estado resolverá el Ministro de Justicia.» A ruling on whether the holder must abstain is not an
instruction: until 2007 the Minister is in neither list. -/
theorem minister_who_rules_on_abstention_does_not_instruct :
    (cell.standard r129middle).2.value?.map (·.inCase.value?.map (·.any (fun a => a == .minister)))
      = some (some false) ∧
    (cell.standard r129middle).2.value?.map (·.general.value?.map (·.any (fun a => a == .minister)))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 55 by the same words: under the first wording no one outside the service may give
the holder general instructions either. -/
theorem nobody_instructs_in_general_under_the_first_wording :
    (cell.standard r129statute).2.value?.map (·.general.value?) = some (some []) ∧
    (cell.standard r129middle).2.value?.map (·.general.value?) = some (some []) := by
  and_intros <;> rfl

/-- On 10 October 2007, the last day of the first wording of articles 29 and 31, there is still
no term written and the King still removes for any reason. -/
theorem first_wording_lasts_until_10_october_2007 :
    (cell.standard r129before).2.value?.map (fun a =>
      Same.same a.appointment.term (.noRule ["term"] []))
      = some true ∧
    (cell.standard r129before).2.value?.map (·.appointment.remove.value?.map (·.all r129dismisses))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 31.1 of the Organic Statute, wording of 2007: «El mandato del Fiscal General del
Estado tendrá una duración de cuatro años.» From 11 October 2007 the term is four years. -/
theorem mandate_lasts_four_years_from_11_october_2007 :
    (cell.standard r129reform).2.value?.map (·.appointment.term.value?.map (fun t =>
      Same.same t.term (some { count := 4, unit := .year })))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 31.2, wording of 2007: «El mandato del Fiscal General del Estado no podrá ser
renovado, excepto en los supuestos en que el titular hubiera ostentado el cargo durante un
periodo inferior a dos años.» One mandate in all. -/
theorem mandate_is_not_renewed_from_11_october_2007 :
    (cell.standard r129reform).2.value?.map (·.appointment.term.value?.map (fun t =>
      t.limit == .total 1))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 31.1 e), wording of 2007: the holder leaves «cuando cese el Gobierno que lo hubiera
propuesto». The Government's end ends the mandate. -/
theorem mandate_ends_with_the_government_that_proposed :
    (cell.standard r129reform).2.value?.map (·.appointment.term.value?.map (fun t =>
      t.endsWith == some .cabinet))
      = some (some true) := by
  and_intros <;> rfl

/-- In 2026 the tenure is those three and nothing else: no age at which to leave. -/
theorem tenure_in_2026_is_four_years_once_ending_with_the_government :
    (cell.standard r129late).2.value?.map (·.appointment.term.value?.map (fun t =>
      Same.same t r129tenure))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 31.1 and 31.3, wording of 2007: «Antes de que concluya dicho mandato únicamente podrá
cesar por los siguientes motivos», and «La existencia de las causas de cese mencionadas en los
apartados a), b), c) y d) del número anterior será apreciada por el Consejo de Ministros.» From
11 October 2007 the holder is removed for a cause the law states, on the Council of Ministers'
finding. -/
theorem r129_cause_found_by_the_council_of_ministers_ends_the_mandate :
    (cell.standard r129reform).2.value?.map (·.appointment.remove.value?.map (·.any r129ousts))
      = some (some true) ∧
    (cell.standard r129late).2.value?.map (·.appointment.remove.value?.map (·.any r129ousts))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words, «únicamente»: from 11 October 2007 no way to remove is open to any reason,
and the wording of 2007 of article 29.1 no longer says «cesado». -/
theorem no_removal_at_will_from_11_october_2007 :
    (cell.standard r129reform).2.value?.map (·.appointment.remove.value?.map (·.all r129ousts))
      = some (some true) ∧
    (cell.standard r129late).2.value?.map (·.appointment.remove.value?.map (·.all r129ousts))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 29.2 of the Organic Statute, wording of 2007, has the Government tell the Congress
of its proposal «a fin de que pueda disponer la comparecencia de la persona elegida ante la
Comisión correspondiente de la Cámara». A hearing of the candidate is not a step and no chamber
votes: in 2026 the Government proposes, the Council is heard, the King appoints, and no other
body must approve. -/
theorem appointment_in_2026_is_still_the_constitutions :
    (cell.standard r129late).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) ∧
    (cell.standard r129late).2.value?.map (·.appointment.appoint.value?) =
      some (some r129appointing) ∧
    (cell.standard r129late).2.value?.map (·.appointment.confirm.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- Articles 8 and 55 of the Organic Statute have one wording each: in 2026 no one outside the
service may instruct the holder in a case. -/
theorem nobody_instructs_in_a_case_in_2026 :
    (cell.standard r129late).2.value?.map (·.inCase.value?) = some (some []) := by
  and_intros <;> rfl

/-- In 2026 no Minister and no President of the Government may give the holder general
instructions. The case does not say whether the Government is in the list: article 13.3, in its
wording of 2007, puts one unit's work on international cooperation «en el marco de las
directrices de política exterior emanadas del Gobierno». -/
theorem nobody_but_at_most_the_government_instructs_in_general_in_2026 :
    (cell.standard r129late).2.value?.map (·.general.value?.map (·.all (fun a => a == .cabinet)))
      = some (some true) := by
  and_intros <;> rfl

/-- The wording of 6 August 2024 of article 29.1 adds who may not be proposed, and that of
article 28 how the holder's abstention is decided. Neither changes a part of the answer: that
day's answer is the answer of the day before. -/
theorem wording_of_2024_changes_no_part_of_the_answer :
    (cell.standard r129sixth).2.value?.map (fun a =>
      (cell.standard r129fifth).2.value?.map (fun b => Same.same a b))
      = some (some true) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovProsecutionChief
