import OWL.World.ES.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Spain's judge selection: the cases of review 140

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 117 and 122, and the Organic Law 6/1985 of the Judiciary, articles 301, 307, 316, 379,
386 and 388, its transitional provisions 28 and 36 and its repealing provision, as the text
mirror holds them.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- The first law that the repealing provision of the Organic Law 6/1985 names, «Ley Provisional
sobre Organización del Poder Judicial de 15 de septiembre de 1870», which the mirror does not
hold. Blockers are compared by kind, so the name is not part of what a case says. -/
def r140gap : Blocker :=
  .gap "Ley Provisional sobre Organización del Poder Judicial de 15 de septiembre de 1870"

/-- Articles 307 and 316 of the Organic Law 6/1985: the appointment of a Juez is made «por el
Consejo General del Poder Judicial». -/
def r140council : Step := .decision .judicialCouncil

/-- Article 137.1 of the Organic Law 6/1985, «por mayoría de los miembros presentes», the
general rule for the agreements of the council's bodies. -/
def r140present : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- Article 129 of the Organic Law 6/1985, «un mínimo de catorce de sus miembros», of the
twenty-one that article 122.3 of the Constitution gives the council: those who must be present
in its Plenary. -/
def r140fourteen : VoteThreshold :=
  { share := { num := 14, den := 21 }, base := .allMembers, bound := .atLeast }

/-- Article 600.4 of the Organic Law 6/1985, in force from 30 June 2013, «la presencia de diez
Vocales y el Presidente»: eleven of the twenty-one. -/
def r140eleven : VoteThreshold :=
  { share := { num := 11, den := 21 }, base := .allMembers, bound := .atLeast }

/-- Whether a way to remove a judge is one that articles 379 and 388 of the Organic Law 6/1985
give: for a stated cause, settled by the General Council of the Judiciary, by its decision or by
its vote under the general rule, with or without those who must be present, alone or after a
court's sentence. A court's sentence alone is allowed too, for the cause of article 379.1 d). -/
def r140way : Removal → Bool := fun r =>
  Same.same r (.forCause [r140council]) ||
    Same.same r (.forCause [.vote .judicialCouncil [r140present]]) ||
    Same.same r (.forCause [.vote .judicialCouncil [r140present] [r140fourteen]]) ||
    Same.same r (.forCause [.vote .judicialCouncil [r140present] [r140eleven]]) ||
    Same.same r (.forCause [.decision .courts, r140council]) ||
    Same.same r (.forCause [.decision .courts, .vote .judicialCouncil [r140present]]) ||
    Same.same r
      (.forCause [.decision .courts, .vote .judicialCouncil [r140present] [r140fourteen]]) ||
    Same.same r
      (.forCause [.decision .courts, .vote .judicialCouncil [r140present] [r140eleven]]) ||
    Same.same r (.forCause [.decision .courts])

/-- Whether a tenure has no length and no end but the age given: a post held to retirement. -/
def r140until : Nat → Tenure → Bool := fun n t =>
  t.term == none && t.limit == .unlimited && t.endsWith == none &&
    t.retirement.map (·.years) == some n && t.retirement.map (·.months) == some 0

/-- Whether a statement holds for the answer on a day. -/
def r140on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether the judge of the standard question must leave at the age given on a day. -/
def r140age : Date → Nat → Bool := fun d n =>
  r140on d (fun a => a.term.value?.map (r140until n) == some true)

/-- Whether on a day the steps that appoint are two, the second of them the decision of the
General Council of the Judiciary and the first of them not. -/
def r140two : Date → Bool := fun d =>
  r140on d (fun a =>
    a.appoint.value?.map (·.map (fun s => Same.same s r140council)) == some [false, true])

/-- The day before the Constitution was published, 28 December 1978. -/
def r140eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r140first : Date := { year := 1978, month := 12, day := 29 }

/-- The day the Organic Law 6/1985 was published, 2 July 1985, the day before it came into
force. -/
def r140old : Date := { year := 1985, month := 7, day := 2 }

/-- The day after the Organic Law 6/1985 was published, on which its final provision brings it
into force, 3 July 1985. -/
def r140law : Date := { year := 1985, month := 7, day := 3 }

/-- 1 January 1986. -/
def r140y1986 : Date := { year := 1986, month := 1, day := 1 }

/-- 1 January 1987. -/
def r140y1987 : Date := { year := 1987, month := 1, day := 1 }

/-- 1 January 1988. -/
def r140y1988 : Date := { year := 1988, month := 1, day := 1 }

/-- The day the mirror dates the second wording of article 386, 22 November 1992. -/
def r140y1992 : Date := { year := 1992, month := 11, day := 22 }

/-- The day the mirror dates the second wording of articles 301 and 307, 9 December 1994. -/
def r140y1994 : Date := { year := 1994, month := 12, day := 9 }

/-- The day before the mirror dates the transitional provision 36, 23 December 2000. -/
def r140before2000 : Date := { year := 2000, month := 12, day := 23 }

/-- The day the mirror dates the transitional provision 36, 24 December 2000. -/
def r140y2000 : Date := { year := 2000, month := 12, day := 24 }

/-- 31 December 2003. -/
def r140end2003 : Date := { year := 2003, month := 12, day := 31 }

/-- 1 January 2004. -/
def r140y2004 : Date := { year := 2004, month := 1, day := 1 }

/-- 31 December 2004. -/
def r140end2004 : Date := { year := 2004, month := 12, day := 31 }

/-- 1 January 2005. -/
def r140y2005 : Date := { year := 2005, month := 1, day := 1 }

/-- The day before the mirror dates the third wording of article 386, 30 September 2015. -/
def r140before2015 : Date := { year := 2015, month := 9, day := 30 }

/-- The day the mirror dates the third wording of article 386, 1 October 2015. -/
def r140y2015 : Date := { year := 2015, month := 10, day := 1 }

/-- A day in 2026. -/
def r140late : Date := { year := 2026, month := 12, day := 1 }

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r140_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r140eve).1 = "outside-coverage" := by
  decide

/-- The day the Constitution was published is inside the cell. -/
theorem r140_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r140first).1 == "outside-coverage") = false := by
  decide

/-- Article 122.1 of the Constitution leaves the statute of the judges to the organic law of the
judiciary, and the laws then in force, which the repealing provision of the Organic Law 6/1985
names, are not in the mirror. On the first day who may put a name forward is a gap. -/
theorem r140_who_applies_waits_for_the_older_laws :
    r140on r140first (fun a => Same.same a.nominate (.undetermined [r140gap])) = true := by
  decide +kernel

/-- Article 122.1 of the Constitution leaves the statute of the judges to the organic law of the
judiciary, and the laws then in force, which the repealing provision of the Organic Law 6/1985
names, are not in the mirror. On the first day the steps that appoint are a gap. -/
theorem r140_who_appoints_waits_for_the_older_laws :
    r140on r140first (fun a => Same.same a.appoint (.undetermined [r140gap])) = true := by
  decide +kernel

/-- Article 122.1 of the Constitution leaves the statute of the judges to the organic law of the
judiciary, and the laws then in force, which the repealing provision of the Organic Law 6/1985
names, are not in the mirror. On the first day the steps that confirm are a gap. -/
theorem r140_who_confirms_waits_for_the_older_laws :
    r140on r140first (fun a => Same.same a.confirm (.undetermined [r140gap])) = true := by
  decide +kernel

/-- Article 117 of the Constitution calls the judges «inamovibles» and has them retired only «por
alguna de las causas y con las garantías previstas en la ley». That law is not in the mirror:
on the first day the tenure is a gap. -/
theorem r140_tenure_waits_for_the_older_laws :
    r140on r140first (fun a => Same.same a.term (.undetermined [r140gap])) = true := by
  decide +kernel

/-- Article 117.2 of the Constitution has the judges removed only «por alguna de las causas y con
las garantías previstas en la ley». That law is not in the mirror: on the first day the ways
to remove are a gap. -/
theorem r140_removal_waits_for_the_older_laws :
    r140on r140first (fun a =>
      Same.outcomesBy Same.sets a.remove (.undetermined [r140gap])) = true := by
  decide +kernel

/-- The Organic Law 6/1985 came into force the day after it was published. On 2 July 1985 the
steps that appoint are still a gap. -/
theorem r140_appointing_is_still_a_gap_on_2_july_1985 :
    r140on r140old (fun a => Same.same a.appoint (.undetermined [r140gap])) = true := by
  decide +kernel

/-- On 2 July 1985 the tenure is still a gap. -/
theorem r140_tenure_is_still_a_gap_on_2_july_1985 :
    r140on r140old (fun a => Same.same a.term (.undetermined [r140gap])) = true := by
  decide +kernel

/-- Article 301.1 of the Organic Law 6/1985: entry as a Juez is «mediante la superación de
oposición libre». From 3 July 1985 any eligible person applies. -/
theorem r140_anyone_eligible_applies_from_3_july_1985 :
    r140on r140law (fun a =>
      a.nominate.value?.map (fun n => Same.same n .application) == some true) = true := by
  decide +kernel

/-- Articles 307.3 and 316.1: the appointment of a Juez is made by the General Council of the
Judiciary, «mediante orden», after the examination. From 3 July 1985 the steps that appoint
are two, and the council's decision is the second. -/
theorem r140_two_steps_and_the_council_appoints_from_3_july_1985 :
    r140two r140law = true := by
  decide +kernel

/-- Article 316: a Juez is appointed by the council's order, and 316.2 keeps the Royal Decree for
«Los Magistrados y los Presidentes». From 3 July 1985 no step that appoints a Juez is the
King's. -/
theorem r140_king_does_not_appoint_a_juez_from_3_july_1985 :
    r140on r140law (fun a =>
      a.appoint.value?.map (·.any (fun s => Same.same s (.decision .headOfState))) ==
        some false) = true := by
  decide +kernel

/-- No text has another body approve the appointment of a Juez. From 3 July 1985 no step
confirms. -/
theorem r140_nobody_confirms_from_3_july_1985 :
    r140on r140law (fun a =>
      a.confirm.value?.map (fun w => Same.same w []) == some true) = true := by
  decide +kernel

/-- Article 386 gives sixty-five years, and the transitional provision 28 has the judges retire
by its own scale, which reaches sixty-five only on 1 January 1991. On 3 July 1985
the answer is not a retirement at sixty-five. -/
theorem r140_retirement_is_not_yet_sixty_five_on_3_july_1985 :
    (r140age r140law 65) = false := by
  decide +kernel

/-- Article 379 lists the causes for which a judge loses the post, and article 388 has the
procedures of separation «se resolverán por el Consejo General del Poder Judicial». From
3 July 1985 the ways to remove are written and are not none. -/
theorem r140_removal_is_written_from_3_july_1985 :
    r140on r140law (fun a =>
      a.remove.value?.map (fun w => Same.same w []) == some false) = true := by
  decide +kernel

/-- Articles 379 and 388: every way to remove a judge is for a stated cause and is settled by
the General Council of the Judiciary. -/
theorem r140_only_the_council_removes_for_cause_from_3_july_1985 :
    r140on r140law (fun a => a.remove.value?.map (·.all r140way) == some true) = true := by
  decide +kernel

/-- The transitional provision 28 of the Organic Law 6/1985:
«Durante 1986, los que vayan cumpliendo setenta años.» -/
theorem r140_retirement_at_seventy_on_1_january_1986 :
    r140age r140y1986 70 = true := by
  decide +kernel

/-- The transitional provision 28 of the Organic Law 6/1985:
«Durante 1987, los que vayan cumpliendo sesenta y nueve años.» -/
theorem r140_retirement_at_sixty_nine_on_1_january_1987 :
    r140age r140y1987 69 = true := by
  decide +kernel

/-- The transitional provision 28 of the Organic Law 6/1985:
«Durante 1988, los que vayan cumpliendo sesenta y ocho años.» -/
theorem r140_retirement_at_sixty_eight_on_1_january_1988 :
    r140age r140y1988 68 = true := by
  decide +kernel

/-- Article 386.1 in the wording of 22 November 1992: «al cumplir la edad de setenta años». The
transitional provision 36, of 24 December 2000, then comes down from seventy-two years, which
these words do not explain. On 22 November 1992 the answer is seventy years, or a gap. -/
theorem r140_retirement_at_seventy_or_open_on_22_november_1992 :
    (r140age r140y1992 70 ||
      r140on r140y1992 (fun a => Same.same a.term (.undetermined [r140gap]))) = true := by
  decide +kernel

/-- The day before the transitional provision 36, the answer is seventy years, or a gap. -/
theorem r140_retirement_at_seventy_or_open_on_23_december_2000 :
    (r140age r140before2000 70 ||
      r140on r140before2000 (fun a => Same.same a.term (.undetermined [r140gap]))) = true := by
  decide +kernel

/-- The transitional provision 36: «Hasta el 31 de diciembre de 2003, la jubilación por edad de
los Jueces y Magistrados prevista en el artículo 386.1 se fija en los setenta y dos años.» -/
theorem r140_retirement_at_seventy_two_on_24_december_2000 :
    r140age r140y2000 72 = true := by
  decide +kernel

/-- The seventy-two years of the transitional provision 36 last to 31 December 2003. -/
theorem r140_retirement_at_seventy_two_on_31_december_2003 :
    r140age r140end2003 72 = true := by
  decide +kernel

/-- The transitional provision 36: «Hasta el 31 de diciembre de 2004, la jubilación por edad de
los Jueces y Magistrados se fija en los setenta y un años.» -/
theorem r140_retirement_at_seventy_one_on_1_january_2004 :
    r140age r140y2004 71 = true := by
  decide +kernel

/-- The seventy-one years of the transitional provision 36 last to 31 December 2004. -/
theorem r140_retirement_at_seventy_one_on_31_december_2004 :
    r140age r140end2004 71 = true := by
  decide +kernel

/-- Once the transitional provision 36 has run out, article 386.1 applies: «al cumplir la edad de
setenta años». -/
theorem r140_retirement_at_seventy_on_1_january_2005 :
    r140age r140y2005 70 = true := by
  decide +kernel

/-- The day before the third wording of article 386, the age is still seventy. -/
theorem r140_retirement_at_seventy_on_30_september_2015 :
    r140age r140before2015 70 = true := by
  decide +kernel

/-- Article 386.1 in the wording of 1 October 2015: a judge may ask to stay «hasta que cumplan
como máximo setenta y dos años de edad», and the request «vinculará al Consejo General del
Poder Judicial». The age at which the judge must leave is seventy-two. -/
theorem r140_retirement_at_seventy_two_on_1_october_2015 :
    r140age r140y2015 72 = true := by
  decide +kernel

/-- The mirror holds no later wording of article 386: in 2026 the age is seventy-two. -/
theorem r140_retirement_at_seventy_two_in_2026 :
    r140age r140late 72 = true := by
  decide +kernel

/-- Article 307.4 in the wording of 9 December 1994 keeps the appointment «por el Consejo
General del Poder Judicial, mediante orden», after the examination and the course. -/
theorem r140_two_steps_and_the_council_appoints_on_9_december_1994 :
    r140two r140y1994 = true := by
  decide +kernel

/-- Article 301.1 in the wording of 9 December 1994 keeps the «oposición libre». -/
theorem r140_anyone_eligible_applies_on_9_december_1994 :
    r140on r140y1994 (fun a =>
      a.nominate.value?.map (fun n => Same.same n .application) == some true) = true := by
  decide +kernel

/-- The wording of 24 December 2000 joins the examination with that of the prosecutors and
keeps the council's appointment of article 307. -/
theorem r140_two_steps_and_the_council_appoints_on_24_december_2000 :
    r140two r140y2000 = true := by
  decide +kernel

/-- Article 301.3 in the wording of 1 October 2015: «mediante la superación de oposición libre». -/
theorem r140_anyone_eligible_applies_in_2026 :
    r140on r140late (fun a =>
      a.nominate.value?.map (fun n => Same.same n .application) == some true) = true := by
  decide +kernel

/-- Article 307.7 in the wording of 25 June 2021: «El nombramiento se extenderá por el Consejo
General del Poder Judicial, mediante orden». -/
theorem r140_two_steps_and_the_council_appoints_in_2026 :
    r140two r140late = true := by
  decide +kernel

/-- In 2026 no step confirms. -/
theorem r140_nobody_confirms_in_2026 :
    r140on r140late (fun a =>
      a.confirm.value?.map (fun w => Same.same w []) == some true) = true := by
  decide +kernel

/-- Articles 379 and 388 stand in 2026: the ways to remove are written and are not none. -/
theorem r140_removal_is_written_in_2026 :
    r140on r140late (fun a =>
      a.remove.value?.map (fun w => Same.same w []) == some false) = true := by
  decide +kernel

/-- In 2026 every way to remove a judge is for a stated cause and is settled by the General
Council of the Judiciary. -/
theorem r140_only_the_council_removes_for_cause_in_2026 :
    r140on r140late (fun a => a.remove.value?.map (·.all r140way) == some true) = true := by
  decide +kernel

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
