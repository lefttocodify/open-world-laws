import OWL.World.ES.Cells.GovLegislatureDissolution.Encoding

/-!
# Spain's dissolution of the legislature: the cases of review 116

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 62, 64, 68, 99, 115, 116 and 168, the Standing Orders of the Congress of 1982, articles
147 and 172, the Standing Orders of the Senate of 1994, article 158, and the Government Act of
1997, articles 2 and 21, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- The day before the Constitution was published, 28 December 1978. -/
def r116eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r116first : Date := { year := 1978, month := 12, day := 29 }

/-- The day the Standing Orders of the Congress came into force, 24 February 1982. -/
def r116orders : Date := { year := 1982, month := 2, day := 24 }

/-- The day from which the mirror holds the Standing Orders of the Senate, 10 May 1994. -/
def r116senate : Date := { year := 1994, month := 5, day := 10 }

/-- The day before the mirror holds the Government Act from, 17 December 1997. -/
def r116before : Date := { year := 1997, month := 12, day := 17 }

/-- The day from which the mirror holds the Government Act, 18 December 1997. -/
def r116act : Date := { year := 1997, month := 12, day := 18 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r116late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 115.1 of the Constitution: the President of the Government proposes. -/
def r116proposal : Step := .initiative [.actor .headOfGovernment]

/-- Article 115.1 of the Constitution: the dissolution «será decretada por el Rey». -/
def r116decree : Step := .decision .headOfState

/-- The way of article 115.1 of the Constitution: the proposal and the decree, for any reason. -/
def r116plain : Way := { ground := .discretion, steps := [r116proposal, r116decree] }

/-- The same way with the deliberation of the Consejo de Ministros, «previa deliberación del
Consejo de Ministros», written as a consultation before the proposal. -/
def r116deliberated : Way :=
  { ground := .discretion, steps := [.consultation .cabinet, r116proposal, r116decree] }

/-- Two thirds of all the members of a chamber, article 168.1 of the Constitution, «por mayoría
de dos tercios de cada Cámara». -/
def r116thirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- A quorum of more than half of all members, article 79.1 of the Constitution. -/
def r116quorum : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Whether a step is a chamber's vote by two thirds of all its members, with or without the
quorum written beside it. -/
def r116votes : Actor → Step → Bool := fun a s =>
  Same.same s (.vote a [r116thirds]) || Same.same s (.vote a [r116thirds] [r116quorum])

/-- Whether a way is the President's: for any reason, with his proposal and the King's decree
among its steps. -/
def r116discretionary : Way → Bool := fun w =>
  w.ground == .discretion && w.steps.any (fun s => Same.same s r116proposal) &&
    w.steps.any (fun s => Same.same s r116decree)

/-- Whether a way is that of article 168.1 of the Constitution: on a stated ground, with a vote of
each chamber by two thirds of all its members among its steps. -/
def r116revision : Way → Bool := fun w =>
  w.ground == .stated && w.steps.any (r116votes .lowerChamber) &&
    w.steps.any (r116votes .upperChamber)

/-- Whether a way is that of article 99.5 of the Constitution: on a stated ground, with the
King's act among its steps, and with neither the President's proposal nor a vote by two thirds. -/
def r116investiture : Way → Bool := fun w =>
  w.ground == .stated && w.steps.any (fun s => Same.same s r116decree) &&
    !(w.steps.any (fun s => Same.same s r116proposal)) &&
    !(w.steps.any (r116votes .lowerChamber))

/-- Article 115.3 of the Constitution: «antes de que transcurra un año desde la anterior». -/
def r116year : Bar := .afterDissolution { count := 1, unit := .year }

/-- Whether a bar is one of the three that the Constitution states: a motion of censure in
train, the year after the last dissolution, and a declared state of article 116. -/
def r116constitutional : Bar → Bool := fun b =>
  Same.same b .motionPending || Same.same b r116year || Same.same b .emergency

/-- Article 115.1 of the Constitution: «El Presidente del Gobierno, previa deliberación del
Consejo de Ministros, y bajo su exclusiva responsabilidad, podrá proponer la disolución del
Congreso, del Senado o de las Cortes Generales, que será decretada por el Rey.» In 2026 one way
is the President's proposal and the King's decree, for any reason, with or without the
deliberation as a step. -/
theorem president_proposes_and_the_king_decrees :
    (cell.standard r116late).2.value?.map
      (·.ways.value?.map (·.any (fun w => Same.same w r116plain || Same.same w r116deliberated)))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem president_proposes_from_the_first_day :
    (cell.standard r116first).2.value?.map
      (·.ways.value?.map (·.any (fun w => Same.same w r116plain || Same.same w r116deliberated)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 115.1 states no ground, «bajo su exclusiva responsabilidad»: no way that holds the
President's proposal is on a stated ground. -/
theorem president_needs_no_stated_ground :
    (cell.standard r116late).2.value?.map
      (·.ways.value?.map (·.any (fun w =>
        w.ground == .stated && w.steps.any (fun s => Same.same s r116proposal))))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 99.5 of the Constitution: «Si transcurrido el plazo de dos meses, a partir de la
primera votación de investidura, ningún candidato hubiere obtenido la confianza del Congreso, el
Rey disolverá ambas Cámaras». In 2026 one way is on that stated ground, with the King's act and
without the President's proposal. -/
theorem failed_investiture_dissolves_without_a_proposal :
    (cell.standard r116late).2.value?.map (·.ways.value?.map (·.any r116investiture))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day. -/
theorem failed_investiture_from_the_first_day :
    (cell.standard r116first).2.value?.map (·.ways.value?.map (·.any r116investiture))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 168.1 of the Constitution: «se procederá a la aprobación del principio por mayoría
de dos tercios de cada Cámara, y a la disolución inmediata de las Cortes». In 2026 one way is on
that stated ground, with a vote of each chamber by two thirds of all its members. -/
theorem revision_dissolves_after_two_thirds_of_each_chamber :
    (cell.standard r116late).2.value?.map (·.ways.value?.map (·.any r116revision))
      = some (some true) := by
  and_intros <;> rfl

/-- The same words were in force on the Constitution's first day, before either chamber's
Standing Orders said whose two thirds they are. -/
theorem revision_from_the_first_day :
    (cell.standard r116first).2.value?.map (·.ways.value?.map (·.any r116revision))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 147.2 of the Standing Orders of the Congress, «las dos terceras partes de los
miembros de la Cámara»: on the Standing Orders' first day the way of the revision is in the
answer. -/
theorem revision_on_the_first_day_of_the_standing_orders :
    (cell.standard r116orders).2.value?.map (·.ways.value?.map (·.any r116revision))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 158.3 of the Standing Orders of the Senate, «dos tercios del número de Senadores»:
on the day the mirror holds them from, the way of the revision is in the answer. -/
theorem revision_on_the_first_day_of_the_senates_standing_orders :
    (cell.standard r116senate).2.value?.map (·.ways.value?.map (·.any r116revision))
      = some (some true) := by
  and_intros <;> rfl

/-- No text in the mirror gives another way: in 2026 every way is the President's, the one of
the failed investiture or the one of the revision. The Congress has no vote to dissolve itself
for any reason, and the end of the four years of article 68.4 is not a dissolution. -/
theorem no_way_but_those_three :
    (cell.standard r116late).2.value?.map
      (·.ways.value?.map (·.all (fun w =>
        r116discretionary w || r116investiture w || r116revision w)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 115.2 of the Constitution: «La propuesta de disolución no podrá presentarse cuando
esté en trámite una moción de censura.» -/
theorem no_proposal_while_a_motion_of_censure_is_in_train :
    (cell.standard r116late).2.value?.map
      (·.bars.value?.map (·.any (fun b => Same.same b .motionPending)))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 115.3 of the Constitution: «No procederá nueva disolución antes de que transcurra un
año desde la anterior». -/
theorem no_dissolution_within_a_year_of_the_last :
    (cell.standard r116late).2.value?.map
      (·.bars.value?.map (·.any (fun b => Same.same b r116year)))
      = some (some true) := by
  and_intros <;> rfl

/-- The year of article 115.3 runs «desde la anterior», from the last dissolution, and not from
the last election. -/
theorem the_year_does_not_run_from_the_election :
    (cell.standard r116late).2.value?.map
      (·.bars.value?.map (·.any (fun b =>
        Same.same b (.afterElection { count := 1, unit := .year }))))
      = some (some false) := by
  and_intros <;> rfl

/-- Article 116.5 of the Constitution: «No podrá procederse a la disolución del Congreso
mientras estén declarados algunos de los estados comprendidos en el presente artículo». -/
theorem no_dissolution_while_a_state_is_declared :
    (cell.standard r116late).2.value?.map
      (·.bars.value?.map (·.any (fun b => Same.same b .emergency)))
      = some (some true) := by
  and_intros <;> rfl

/-- Articles 115.2, 115.3 and 116.5 were in force on the Constitution's first day: the three
bars are in the answer from then. -/
theorem three_bars_from_the_first_day :
    (cell.standard r116first).2.value?.map
      (·.bars.value?.map (fun l =>
        l.any (fun b => Same.same b .motionPending) && l.any (fun b => Same.same b r116year) &&
          l.any (fun b => Same.same b .emergency)))
      = some (some true) := by
  and_intros <;> rfl

/-- No text in the mirror in force on the Constitution's first day states another bar: every
bar is then one of those three. -/
theorem no_fourth_bar_on_the_first_day :
    (cell.standard r116first).2.value?.map (·.bars.value?.map (·.all r116constitutional))
      = some (some true) := by
  and_intros <;> rfl

/-- The day before the mirror holds the Government Act from, the bars are still those three. -/
theorem no_fourth_bar_before_the_government_act :
    (cell.standard r116before).2.value?.map (·.bars.value?.map (·.all r116constitutional))
      = some (some true) := by
  and_intros <;> rfl

/-- Article 21.4 a) of the Government Act: «El Presidente del Gobierno en funciones no podrá
ejercer las siguientes facultades», the first of them «Proponer al Rey la disolución de alguna
de las Cámaras, o de las Cortes Generales». From 18 December 1997 one bar is none of the
Constitution's three. -/
theorem acting_president_may_not_propose_from_the_government_act :
    (cell.standard r116act).2.value?.map (·.bars.value?.map (·.all r116constitutional))
      = some (some false) := by
  and_intros <;> rfl

/-- The same bar is in the answer in 2026: the mirror holds one wording of article 21. -/
theorem acting_president_may_not_propose_in_2026 :
    (cell.standard r116late).2.value?.map (·.bars.value?.map (·.all r116constitutional))
      = some (some false) := by
  and_intros <;> rfl

/-- The Government Act adds a bar and no way: its article 2.2 c) restates the President's
proposal, «Proponer al Rey, previa deliberación del Consejo de Ministros, la disolución del
Congreso, del Senado o de las Cortes Generales», so the ways on its first day are those of the
day before. -/
theorem government_act_changes_no_way :
    (cell.standard r116act).2.value?.map (fun a =>
      (cell.standard r116before).2.value?.map (fun b => Same.same a.ways b.ways))
      = some (some true) := by
  and_intros <;> rfl

/-- The day before the Constitution was published is outside the cell's coverage. -/
theorem eve_of_the_constitution_is_outside_coverage :
    (cell.standard r116eve).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureDissolution
