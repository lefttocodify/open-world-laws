import OWL.World.ES.Cells.CivicDirectDemocracy.Encoding

/-!
# Spain's direct democracy: the cases of review 155

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 79, 81, 87, 92, 134 and 166 to 168, the Organic Law 3/1984 on the popular legislative
initiative, articles 2, 3, 7 and 13, and the Standing Orders of the Congress, articles 126 and
127, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- Whether a statement holds for the answer on a day. -/
def r155on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether a statement holds for the answer on a day, or the cell gives no answer that day. -/
def r155unless : Date → (Answer → Bool) → Bool := fun d p =>
  !((cell.standard d).2.value?.map p == some false)

/-- Whether no written rule sets a device up. -/
def r155silent : Outcome Device → Bool := fun o =>
  Same.same o
    (.noRule ["text mirror, ES at 9d06deb7375a, every snapshot: referéndum, iniciativa popular, \
      consultas populares, plebiscito, revocación del mandato"] [])

/-- Whether the proposal that the legislature must take up needs 500,000 signatures. -/
def r155signed : Answer → Bool := fun a =>
  a.agenda.value?.map (fun v =>
    v.signatures.value?.map (fun c => Same.same c (.number 500000)) == some true) == some true

/-- Whether the signatures of such a proposal, where the cell gives them, are 500,000. -/
def r155floor : Answer → Bool := fun a =>
  !(a.agenda.value?.map (fun v =>
    !(v.signatures.value?.map (fun c => Same.same c (.number 500000)) == some false)) ==
      some false)

/-- Whether the time to gather the signatures is six months. -/
def r155six : Answer → Bool := fun a =>
  a.agenda.value?.map (fun v =>
    v.period.value?.map (fun p => Same.same p { count := 6, unit := .month }) == some true) ==
      some true

/-- Whether the time to gather the signatures is nine months. -/
def r155nine : Answer → Bool := fun a =>
  a.agenda.value?.map (fun v =>
    v.period.value?.map (fun p => Same.same p { count := 9, unit := .month }) == some true) ==
      some true

/-- Whether the matters on which such a proposal may not be made, where the cell lists them,
include a matter. -/
def r155bars : Matter → Answer → Bool := fun m a =>
  !(a.agenda.value?.map (fun v =>
    !(v.excluded.value?.map (fun ms => ms.any (fun x => x == m)) == some false)) == some false)

/-- Whether a step is six months within which the next step must come, whatever the text makes
follow when they pass. -/
def r155within : Step → Bool := fun s =>
  Same.same s (.deadline { count := 6, unit := .month } .unstated) ||
    Same.same s (.deadline { count := 6, unit := .month } .fails) ||
    Same.same s (.deadline { count := 6, unit := .month } .proceeds)

/-- Whether the steps of such a proposal, where the cell gives them, hold six months within
which the next step must come. -/
def r155timed : Answer → Bool := fun a =>
  !(a.agenda.value?.map (fun v =>
    !(v.steps.value?.map (fun ss => ss.any r155within) == some false)) == some false)

/-- Whether the steps of such a proposal, where the cell gives them, hold no such six months. -/
def r155untimed : Answer → Bool := fun a =>
  !(a.agenda.value?.map (fun v =>
    !(v.steps.value?.map (fun ss => !ss.any r155within) == some false)) == some false)

/-- Whether a step is a vote of the Congress that more than half carry, of the members present
or of the votes cast, with the attendance of most of its members as a quorum or with none. -/
def r155taken : Step → Bool := fun s =>
  Same.same s
      (.vote .lowerChamber
        [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]) ||
    Same.same s
      (.vote .lowerChamber
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]) ||
    Same.same s
      (.vote .lowerChamber
        [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]) ||
    Same.same s
      (.vote .lowerChamber
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }])

/-- Whether the steps of such a proposal, where the cell gives them, hold such a vote. -/
def r155voted : Answer → Bool := fun a =>
  !(a.agenda.value?.map (fun v =>
    !(v.steps.value?.map (fun ss => ss.any r155taken) == some false)) == some false)

/-- Whether a change is among those that must go to the voters. -/
def r155sent : Matter → Answer → Bool := fun m a =>
  a.mandatory.value?.map (fun ms => ms.any (fun x => x == m)) == some true

/-- Whether the cell lists the changes that must go to the voters and a change is not among
them. -/
def r155spared : Matter → Answer → Bool := fun m a =>
  a.mandatory.value?.map (fun ms => ms.any (fun x => x == m)) == some false

/-- The day before the Constitution was published, 28 December 1978. -/
def r155eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r155first : Date := { year := 1978, month := 12, day := 29 }

/-- The day before the Organic Law 3/1984 came into force, 15 April 1984. -/
def r155old : Date := { year := 1984, month := 4, day := 15 }

/-- The day the Organic Law 3/1984 came into force, 16 April 1984. -/
def r155law : Date := { year := 1984, month := 4, day := 16 }

/-- 1 January 2000. -/
def r155y2000 : Date := { year := 2000, month := 1, day := 1 }

/-- The day before the mirror dates the second wordings of the Organic Law 3/1984, 27 May 2006. -/
def r155before2006 : Date := { year := 2006, month := 5, day := 27 }

/-- The day the mirror dates the second wordings of the Organic Law 3/1984, 28 May 2006. -/
def r155y2006 : Date := { year := 2006, month := 5, day := 28 }

/-- The day before the mirror dates the third wording of article 13 of the Organic Law 3/1984, 31
March 2015. -/
def r155before2015 : Date := { year := 2015, month := 3, day := 31 }

/-- The day the mirror dates the third wording of article 13 of the Organic Law 3/1984, 1 April
2015. -/
def r155y2015 : Date := { year := 2015, month := 4, day := 1 }

/-- A day at the end of 2026. -/
def r155late : Date := { year := 2026, month := 12, day := 1 }

/-- The steps of the proposal that the legislature must take up, at the end of 2026, for a
proposal that would raise the budget's credits or lower its revenue, and for one that would
not: empty where the cell gives no answer, no such device or no steps. -/
def r155path : Bool → Option (Option (Option (List Step))) := fun b =>
  (cell.fire r155late { budgetary := b, extended := false }).2.value?.map (fun a =>
    a.agenda.value?.map (fun v => v.steps.value?))

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r155_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r155eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day the Constitution was published is inside the cell. -/
theorem r155_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r155first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- No text in the mirror lets voters propose a law or an amendment that then goes to a vote of the
voters. Article 87.3 of the Constitution gives the popular initiative «para la presentación de
proposiciones de ley», which the chambers deal with, and article 166 keeps it out of the reform
of the Constitution. On the first day the answer for it is "no rule". -/
theorem r155_no_initiative_that_goes_to_the_voters_on_29_december_1978 :
    r155on r155first (fun a => r155silent a.initiative) = true := by
  and_intros <;> rfl

/-- The Organic Law 3/1984 sends the proposal of the voters to the Congress and to no vote of the
voters: the answer for an initiative that goes to the voters is still "no rule". -/
theorem r155_no_initiative_that_goes_to_the_voters_on_16_april_1984 :
    r155on r155law (fun a => r155silent a.initiative) = true := by
  and_intros <;> rfl

/-- The wordings of 2006 change the time to gather the signatures and what the Congress does with
the proposal, and send it to no vote of the voters. -/
theorem r155_no_initiative_that_goes_to_the_voters_on_28_may_2006 :
    r155on r155y2006 (fun a => r155silent a.initiative) = true := by
  and_intros <;> rfl

/-- At the end of 2026 no text sets up an initiative that goes to the voters. -/
theorem r155_no_initiative_that_goes_to_the_voters_at_the_end_of_2026 :
    r155on r155late (fun a => r155silent a.initiative) = true := by
  and_intros <;> rfl

/-- No text in the mirror lets voters force a vote on a law that the Cortes Generales have passed.
The referendum of article 92 of the Constitution is called by the King: «El referéndum será
convocado por el Rey, mediante propuesta del Presidente del Gobierno, previamente autorizada por
el Congreso de los Diputados.» The one of article 167.3 is asked for by members of the chambers.
On the first day the answer is "no rule". -/
theorem r155_no_referendum_that_voters_force_on_29_december_1978 :
    r155on r155first (fun a => r155silent a.referendum) = true := by
  and_intros <;> rfl

/-- The Organic Law 2/1980 on the kinds of referendum and the Organic Law 3/1984 give the voters no
way to force a vote on a law. -/
theorem r155_no_referendum_that_voters_force_on_16_april_1984 :
    r155on r155law (fun a => r155silent a.referendum) = true := by
  and_intros <;> rfl

/-- At the end of 2026 no text lets voters force a vote on a law. -/
theorem r155_no_referendum_that_voters_force_at_the_end_of_2026 :
    r155on r155late (fun a => r155silent a.referendum) = true := by
  and_intros <;> rfl

/-- Article 168 of the Constitution, on «la revisión total de la Constitución o una parcial que
afecte al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al Título II»:
«Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su ratificación.»
A revision of the whole Constitution is among the changes that must go to the voters. -/
theorem r155_total_revision_goes_to_the_voters_on_29_december_1978 :
    r155on r155first (r155sent (.constitution .whole)) = true := by
  and_intros <;> rfl

/-- Article 168 has one wording: at the end of 2026 a revision of the whole Constitution must go to
the voters. -/
theorem r155_total_revision_goes_to_the_voters_at_the_end_of_2026 :
    r155on r155late (r155sent (.constitution .whole)) = true := by
  and_intros <;> rfl

/-- A change that touches the part that article 168.1 names «Título II» must go to the voters. -/
theorem r155_title_ii_goes_to_the_voters_at_the_end_of_2026 :
    r155on r155late (r155sent (.constitution (.part "Título II"))) = true := by
  and_intros <;> rfl

/-- A change that touches the part that article 168.1 names «Título preliminar» must go to the
voters. -/
theorem r155_preliminary_title_goes_to_the_voters_at_the_end_of_2026 :
    r155on r155late (r155sent (.constitution (.part "Título preliminar"))) = true := by
  and_intros <;> rfl

/-- Under article 167.3 of the Constitution a reform that article 168 does not cover goes to a
referendum only «cuando así lo soliciten, dentro de los quince días siguientes a su aprobación,
una décima parte de los miembros de cualquiera de las Cámaras». So a change to any part of the
Constitution is not among the changes that must go to the voters. -/
theorem r155_not_every_amendment_goes_to_the_voters_on_29_december_1978 :
    r155on r155first (r155spared (.constitution .anyPart)) = true := by
  and_intros <;> rfl

/-- Article 167 has one wording: at the end of 2026 a change to any part of the Constitution is not
among the changes that must go to the voters. -/
theorem r155_not_every_amendment_goes_to_the_voters_at_the_end_of_2026 :
    r155on r155late (r155spared (.constitution .anyPart)) = true := by
  and_intros <;> rfl

/-- Article 87.3 of the Constitution leaves the popular initiative to an organic law: «En todo caso
se exigirán no menos de 500.000 firmas acreditadas.» The mirror holds no such law before the
Organic Law 3/1984. Where the cell gives the signatures the day before that law, they are
500,000. -/
theorem r155_signatures_are_500000_on_15_april_1984_where_given :
    r155unless r155old r155floor = true := by
  and_intros <;> rfl

/-- Article 3.1 of the Organic Law 3/1984: the initiative is used by proposals of law «suscritas por
las firmas de, al menos, 500.000 electores». Article 13 has the proposal put before the Pleno of
the Congress «para su toma en consideración». From 16 April 1984 the proposal that the
legislature must take up needs 500,000 signatures. -/
theorem r155_signatures_are_500000_on_16_april_1984 :
    r155on r155law r155signed = true := by
  and_intros <;> rfl

/-- Article 3.1 is the same in its two wordings: 500,000 signatures on 27 May 2006. -/
theorem r155_signatures_are_500000_on_27_may_2006 :
    r155on r155before2006 r155signed = true := by
  and_intros <;> rfl

/-- 500,000 signatures on 28 May 2006. -/
theorem r155_signatures_are_500000_on_28_may_2006 :
    r155on r155y2006 r155signed = true := by
  and_intros <;> rfl

/-- The third wording of article 13 does not touch the signatures: 500,000 on 1 April 2015. -/
theorem r155_signatures_are_500000_on_1_april_2015 :
    r155on r155y2015 r155signed = true := by
  and_intros <;> rfl

/-- 500,000 signatures at the end of 2026. -/
theorem r155_signatures_are_500000_at_the_end_of_2026 :
    r155on r155late r155signed = true := by
  and_intros <;> rfl

/-- The six months to gather the signatures are of article 7.3 of the Organic Law 3/1984, which the
mirror dates from 16 April 1984. The day before, the cell does not give six months. -/
theorem r155_no_six_months_to_gather_before_the_law :
    r155on r155old r155six = false := by
  and_intros <;> rfl

/-- Article 7.3 of the Organic Law 3/1984, first wording: the gathering ends with the handing in of
the signatures «en el plazo de seis meses a contar desde la notificación». The case says six
months, without the three months more that the Mesa of the Congress may give for a major cause. -/
theorem r155_six_months_to_gather_on_16_april_1984 :
    r155on r155law r155six = true := by
  and_intros <;> rfl

/-- Six months on 1 January 2000. -/
theorem r155_six_months_to_gather_on_1_january_2000 :
    r155on r155y2000 r155six = true := by
  and_intros <;> rfl

/-- The last day of the first wording of article 7: six months. -/
theorem r155_six_months_to_gather_on_27_may_2006 :
    r155on r155before2006 r155six = true := by
  and_intros <;> rfl

/-- Article 7.3 in the wording of 28 May 2006: «en el plazo de nueve meses a contar desde la
notificación». -/
theorem r155_nine_months_to_gather_on_28_may_2006 :
    r155on r155y2006 r155nine = true := by
  and_intros <;> rfl

/-- Nine months on 31 March 2015. -/
theorem r155_nine_months_to_gather_on_31_march_2015 :
    r155on r155before2015 r155nine = true := by
  and_intros <;> rfl

/-- The third wording of article 13 does not touch article 7: nine months on 1 April 2015. -/
theorem r155_nine_months_to_gather_on_1_april_2015 :
    r155on r155y2015 r155nine = true := by
  and_intros <;> rfl

/-- Nine months at the end of 2026. -/
theorem r155_nine_months_to_gather_at_the_end_of_2026 :
    r155on r155late r155nine = true := by
  and_intros <;> rfl

/-- Article 87.3 of the Constitution: «No procederá dicha iniciativa en materias propias de ley
orgánica, tributarias o de carácter internacional, ni en lo relativo a la prerrogativa de
gracia.» Article 2 of the Organic Law 3/1984 excludes «Las de naturaleza tributaria.» Where the
cell lists the excluded matters on 16 April 1984, taxation is one. -/
theorem r155_tax_is_excluded_on_16_april_1984_where_listed :
    r155on r155law (r155bars .tax) = true := by
  and_intros <;> rfl

/-- Article 2 has one wording: taxation is excluded at the end of 2026, where the cell lists the
excluded matters. -/
theorem r155_tax_is_excluded_at_the_end_of_2026_where_listed :
    r155on r155late (r155bars .tax) = true := by
  and_intros <;> rfl

/-- Article 2 of the Organic Law 3/1984 excludes «Las mencionadas en los artículos 131 y 134.1 de la
Constitución.» Article 134.1 is on the budget: «Corresponde al Gobierno la elaboración de los
Presupuestos Generales del Estado y a las Cortes Generales, su examen, enmienda y aprobación.»
Where the cell lists the excluded matters, the budget is one. -/
theorem r155_budget_is_excluded_at_the_end_of_2026_where_listed :
    r155on r155late (r155bars .budget) = true := by
  and_intros <;> rfl

/-- The matters of an organic law are excluded, and article 81.1 of the Constitution says which laws
are organic: «Son leyes orgánicas las relativas al desarrollo de los derechos fundamentales y de
las libertades públicas, las que aprueben los Estatutos de Autonomía y el régimen electoral
general y las demás previstas en la Constitución.» Where the cell lists the excluded matters,
fundamental rights are one. -/
theorem r155_rights_are_excluded_at_the_end_of_2026_where_listed :
    r155on r155late (r155bars .rights) = true := by
  and_intros <;> rfl

/-- Article 81.1 of the Constitution names «el régimen electoral general» among the organic laws.
Where the cell lists the excluded matters, elections are one. -/
theorem r155_elections_are_excluded_at_the_end_of_2026_where_listed :
    r155on r155late (r155bars .elections) = true := by
  and_intros <;> rfl

/-- Article 13.1 of the Organic Law 3/1984, first wording: once the signatures are counted the
proposal «quedará en condiciones de ser incluida en el orden del día del Pleno para su toma en
consideración», with no time set. Where the cell gives the steps on 27 May 2006, they hold no
six months within which the next step must come. -/
theorem r155_no_six_months_for_the_congress_on_27_may_2006_where_given :
    r155on r155before2006 r155untimed = true := by
  and_intros <;> rfl

/-- Article 13.1 in the wording of 28 May 2006: the proposal «deberá ser incluida en el orden del
día del Pleno en el plazo máximo de seis meses para su toma en consideración». Where the cell
gives the steps, they hold six months within which the next step must come. -/
theorem r155_six_months_for_the_congress_on_28_may_2006_where_given :
    r155on r155y2006 r155timed = true := by
  and_intros <;> rfl

/-- The third wording of article 13 keeps paragraph 1: six months at the end of 2026, where the cell
gives the steps. -/
theorem r155_six_months_for_the_congress_at_the_end_of_2026_where_given :
    r155on r155late r155timed = true := by
  and_intros <;> rfl

/-- Article 127 of the Standing Orders of the Congress sends a proposal of popular initiative to the
procedure of article 126, under which the President «preguntará si la Cámara toma o no en
consideración la proposición de ley de que se trate». Article 79.2 of the Constitution: the
decisions of the chambers «deberán ser aprobados por la mayoría de los miembros presentes».
Where the cell gives the steps, one is a vote of the Congress that more than half carry. -/
theorem r155_congress_votes_on_taking_the_proposal_up_at_the_end_of_2026_where_given :
    r155on r155late r155voted = true := by
  and_intros <;> rfl

/-- Article 134.6 of the Constitution: «Toda proposición o enmienda que suponga aumento de los
créditos o disminución de los ingresos presupuestarios requerirá la conformidad del Gobierno
para su tramitación.» Where the cell gives the steps both for a proposal that would raise the
credits or lower the revenue and for one that would not, the steps are not the same. -/
theorem r155_a_proposal_that_touches_the_budget_takes_another_path_where_given :
    (r155path true == r155path false &&
      (r155path true).map (fun o => o.map (fun p => p.map (fun _ => true))) ==
        some (some (some true))) = false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicDirectDemocracy
