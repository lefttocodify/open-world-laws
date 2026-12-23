import OWL.World.ES.Cells.CivicDirectDemocracy.Encoding

/-!
# Spain's direct democracy: cases

Each case is a theorem the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- A day in 1990. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A proposal that would neither raise the budget's credits nor lower its revenue, whose period
no one has extended: the standard question's. -/
def plain : Local := { budgetary := false, extended := false }

/-- A proposal that would raise the budget's credits or lower its revenue, whose period no one has
extended. -/
def costly : Local := { budgetary := true, extended := false }

/-- A proposal whose period the Bureau of the Congress has extended, and which would neither raise
the budget's credits nor lower its revenue. -/
def longer : Local := { budgetary := false, extended := true }

/-- A proposal that would raise the budget's credits or lower its revenue, and whose period the
Bureau of the Congress has extended. -/
def both : Local := { budgetary := true, extended := true }

/-- The matters on which the popular initiative may not be used, in another order than the
encoding's. -/
def matters : List Matter :=
  [.constitution .anyPart, .tax, .amnesty, .budget, .rights, .elections, .regions, .defence,
    .institutions, .courts, .treaties, .other "de carácter internacional",
    .other "planificar la actividad económica general", .other "la iniciativa popular",
    .other "las distintas modalidades de referéndum", .other "las Fuerzas y Cuerpos de seguridad",
    .other "los estados de alarma, de excepción y de sitio"]

/-- The popular initiative under the Organic Law 3/1984 as first worded: 500,000 signatures in
six months, the Government's view, and the plenary's vote on taking the proposal into
consideration. -/
def device1984 : Device :=
  { signatures := .determined (.number 500000) [l3y1984]
    period := .determined { count := 6, unit := .month } [l7y1984]
    steps :=
      .determined
        [.consultation .cabinet,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
        [r126]
    excluded := .determined matters [l2] }

/-- The popular initiative from 28 May 2006: 500,000 signatures in nine months, the Government's
view, and the plenary must take the proposal up within six months. -/
def device2006 : Device :=
  { signatures := .determined (.number 500000) [l3y2006]
    period := .determined { count := 9, unit := .month } [l7y2006]
    steps :=
      .determined
        [.consultation .cabinet, .deadline { count := 6, unit := .month } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
        [l13y2006]
    excluded := .determined matters [l2] }

/-- A proposal that would raise the budget's credits or lower its revenue, under the Organic Law
3/1984 as first worded: the Government's view and its consent, then the plenary's vote. -/
def costly1984 : Device :=
  { signatures := .determined (.number 500000) [l3y1984]
    period := .determined { count := 6, unit := .month } [l7y1984]
    steps :=
      .determined
        [.consultation .cabinet, .decision .cabinet,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
        [c134consent]
    excluded := .determined matters [l2] }

/-- The same proposal from 28 May 2006: the Government's view and its consent, then the six
months to take it up, and the plenary's vote. -/
def costly2006 : Device :=
  { signatures := .determined (.number 500000) [l3y2006]
    period := .determined { count := 9, unit := .month } [l7y2006]
    steps :=
      .determined
        [.consultation .cabinet, .decision .cabinet,
          .deadline { count := 6, unit := .month } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
        [c134consent]
    excluded := .determined matters [l2] }

/-- Until the Organic Law 3/1984, article 87.3 leaves the popular initiative to the Cortes
Generales, from the Constitution's first day to the day before the law's. -/
theorem left_to_the_cortes_until_15_april_1984 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "voters" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.agenda)).value? =
      some (.delegated (.body .legislature) [c87law]) ∧
    ((cell.standard { year := 1984, month := 4, day := 15 }).2.map (·.agenda)).value? =
      some (.delegated (.body .legislature) [c87law]) := by
  and_intros <;> rfl

/-- No text lets voters call a vote of the voters, on any day the cell covers: each way is "no
rule", resting on the searches, with articles 92 and 166 as evidence. -/
theorem no_vote_of_the_voters :
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.initiative)).value? =
      some (.noRule searches [c92, c166]) ∧
    ((cell.standard day1990).2.map (·.initiative)).value? = some (.noRule searches [c92, c166]) ∧
    ((cell.standard day2026).2.map (·.initiative)).value? = some (.noRule searches [c92, c166]) ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.referendum)).value? =
      some (.noRule searches [c92, c166]) ∧
    ((cell.standard day1990).2.map (·.referendum)).value? = some (.noRule searches [c92, c166]) ∧
    ((cell.standard day2026).2.map (·.referendum)).value? =
      some (.noRule searches [c92, c166]) := by
  and_intros <;> rfl

/-- From 16 April 1984 voters may propose a law to the Congress with 500,000 signatures gathered
in six months, and the plenary votes on taking it into consideration. -/
theorem the_initiative_from_16_april_1984 :
    (cell.standard { year := 1984, month := 4, day := 16 }).1 = "voters" ∧
    Same.same ((cell.standard { year := 1984, month := 4, day := 16 }).2.map (·.agenda)).value?
      (some (.determined device1984 [l3y1984])) = true ∧
    Same.same ((cell.standard day1990).2.map (·.agenda)).value?
      (some (.determined device1984 [l3y1984])) = true := by
  and_intros <;> rfl

/-- Until 27 May 2006 the steps are the Government's view, then the plenary's vote, by more than
half of the members present with more than half of all the members there, with no period
between them, citing the words of article 13.1 that oblige nothing. -/
theorem no_period_before_the_vote_until_27_may_2006 :
    (cell.standard { year := 2006, month := 5, day := 27 }).1 = "voters" ∧
    ((cell.standard { year := 2006, month := 5, day := 27 }).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 500000) [c87signatures, l3y1984]
            period := .determined { count := 6, unit := .month } [l7y1984]
            steps :=
              .determined
                [.consultation .cabinet, .vote .lowerChamber
                  [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
                  [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
                [r126criterion, l13y1984, r126, r127, c79quorum, c79majority]
            excluded := excluded }
          [c87signatures, l3y1984, l7y1984, l13y1984, r126criterion, r126, r127, c87excluded,
            l2]) := by
  and_intros <;> rfl

/-- From 28 May 2006 the signatures may be gathered in nine months, and the Congress must put
the proposal on the plenary's agenda within six months, with no consequence stated. -/
theorem nine_months_and_six_to_take_it_up_from_28_may_2006 :
    (cell.standard { year := 2006, month := 5, day := 28 }).1 = "voters" ∧
    Same.same ((cell.standard { year := 2006, month := 5, day := 28 }).2.map (·.agenda)).value?
      (some (.determined device2006 [l3y2006])) = true ∧
    Same.same ((cell.standard day2026).2.map (·.agenda)).value?
      (some (.determined device2006 [l3y2006])) = true := by
  and_intros <;> rfl

/-- The standard question asks about a proposal that would neither raise the budget's credits
nor lower its revenue, so it takes the general branch where the exception stands. -/
theorem the_standard_question_costs_the_budget_nothing :
    cell.standard { year := 1984, month := 4, day := 16 } =
      cell.fire { year := 1984, month := 4, day := 16 } plain ∧
    (cell.fire { year := 1984, month := 4, day := 16 } plain).1 = "voters" ∧
    cell.standard { year := 2006, month := 5, day := 28 } =
      cell.fire { year := 2006, month := 5, day := 28 } plain ∧
    (cell.fire { year := 2006, month := 5, day := 28 } plain).1 = "voters" := by
  and_intros <;> rfl

/-- From 16 April 1984 a proposal that would raise the budget's credits or lower its revenue
needs the Government's consent, after its view, before the plenary's vote, under article 134.6.
Before the law, the whole device is left to the Cortes Generales for such a proposal too. -/
theorem the_government_consents_first_from_16_april_1984 :
    (cell.fire { year := 1984, month := 4, day := 15 } costly).1 = "voters" ∧
    (cell.fire { year := 1984, month := 4, day := 16 } costly).1 =
      "government-consent" ∧
    Same.same
      ((cell.fire { year := 1984, month := 4, day := 16 } costly).2.map
        (·.agenda)).value?
      (some (.determined costly1984 [c134consent])) = true ∧
    (cell.fire { year := 2006, month := 5, day := 27 } costly).1 =
      "government-consent" ∧
    Same.same
      ((cell.fire { year := 2006, month := 5, day := 27 } costly).2.map
        (·.agenda)).value?
      (some (.determined costly1984 [c134consent])) = true := by
  and_intros <;> rfl

/-- From 28 May 2006 such a proposal needs the Government's consent, after its view, before the
six months in which the Congress must take it up, and the plenary's vote. -/
theorem the_government_consents_first_from_28_may_2006 :
    (cell.fire { year := 2006, month := 5, day := 28 } costly).1 =
      "government-consent" ∧
    Same.same
      ((cell.fire { year := 2006, month := 5, day := 28 } costly).2.map
        (·.agenda)).value?
      (some (.determined costly2006 [c134consent])) = true ∧
    (cell.fire day2026 costly).1 = "government-consent" ∧
    Same.same ((cell.fire day2026 costly).2.map (·.agenda)).value?
      (some (.determined costly2006 [c134consent])) = true := by
  and_intros <;> rfl

/-- Article 126.2 of the Standing Orders sends every proposal to the Government «para que
manifieste su criterio respecto a la toma en consideración», and article 126.4 has that view read
before the debate «si lo hubiere»: no text makes it bind, so the Government is consulted first,
on the first day of the Organic Law 3/1984 and in 2026. Where the proposal would raise the
credits or lower the revenue, the consent that the same sentence asks for, and article 134.6
requires, is the Government's decision after it. -/
theorem the_government_is_consulted_before_the_vote :
    (cell.fire { year := 1984, month := 4, day := 16 } plain).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps.value?)) =
      some (some (some
        [.consultation .cabinet,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]])) ∧
    (cell.fire day2026 plain).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps.value?)) =
      some (some (some
        [.consultation .cabinet, .deadline { count := 6, unit := .month } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]])) ∧
    (cell.fire day2026 costly).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps.value?)) =
      some (some (some
        [.consultation .cabinet, .decision .cabinet,
          .deadline { count := 6, unit := .month } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]])) := by
  and_intros <;> rfl

/-- The matters a proposal may not touch rest on article 87.3, on every article of the
Constitution that leaves a matter to an organic law, on article 166 and on article 2 of the
Organic Law 3/1984. -/
theorem the_matters_excluded_rest_on_the_reservations :
    excluded =
      .determined
        [.rights, .regions, .elections, .defence, .institutions, .courts, .treaties,
          .other "la iniciativa popular", .other "las distintas modalidades de referéndum",
          .other "las Fuerzas y Cuerpos de seguridad",
          .other "los estados de alarma, de excepción y de sitio", .tax,
          .other "de carácter internacional", .amnesty, .budget,
          .other "planificar la actividad económica general", .constitution .anyPart]
        [c87excluded, c81, c8, c54, c55, c57, c69, c87law, c92kinds, c93, c104, c107, c116,
          c122, c136, c141, c144, c147, c148, c149, c150, c151, c152, c157, c161, c162, c165,
          cda4, cdt5, c166, l2, c131, c134] := by
  and_intros <;> rfl

/-- A total revision of the Constitution, and a partial one that touches the parts article
168.1 names, go to the voters, on every day the cell covers. -/
theorem a_revision_and_three_parts_go_to_the_voters :
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.mandatory)).value? =
      some
        (.determined
          [.constitution .whole, .constitution (.part "Título preliminar"),
            .constitution (.part "Capítulo segundo, Sección primera del Título I"),
            .constitution (.part "Título II")]
          [c168revision, c168referendum]) ∧
    ((cell.standard day1990).2.map (·.mandatory)).value? = some mandatory ∧
    ((cell.standard day2026).2.map (·.mandatory)).value? = some mandatory := by
  and_intros <;> rfl

/-- From 16 April 1984, a proposal whose period the Bureau of the Congress has extended has six
months and three more, nine months, to gather the signatures, under article 7.3 as first worded.
Before the law, the whole device is left to the Cortes Generales for it too. -/
theorem nine_months_extended_from_16_april_1984 :
    (cell.fire { year := 1984, month := 4, day := 15 } longer).1 = "voters" ∧
    (cell.fire { year := 1984, month := 4, day := 16 } longer).1 = "extended-period" ∧
    (cell.fire { year := 1984, month := 4, day := 16 } longer).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 9, unit := .month } [l7y1984, l7y1984extension])) ∧
    (cell.fire { year := 2006, month := 5, day := 27 } longer).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 9, unit := .month } [l7y1984, l7y1984extension])) := by
  and_intros <;> rfl

/-- From 28 May 2006, the extended period is nine months and three more, twelve months, under
article 7.3 as worded that day, and still in 2026. The steps are those of the standard
question. -/
theorem twelve_months_extended_from_28_may_2006 :
    (cell.fire { year := 2006, month := 5, day := 28 } longer).1 = "extended-period" ∧
    (cell.fire { year := 2006, month := 5, day := 28 } longer).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 12, unit := .month } [l7y2006, l7y2006extension])) ∧
    (cell.fire day2026 longer).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 12, unit := .month } [l7y2006, l7y2006extension])) ∧
    (cell.fire day2026 longer).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps)) =
      (cell.fire day2026 plain).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps)) := by
  and_intros <;> rfl

/-- A proposal that touches the budget and whose period is extended takes the Government's consent
and the extended period: nine months in 1990, twelve in 2026. -/
theorem consent_and_extension_together :
    (cell.fire day1990 both).1 = "government-consent" ∧
    (cell.fire day1990 both).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 9, unit := .month } [l7y1984, l7y1984extension])) ∧
    (cell.fire day1990 both).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps)) =
      (cell.fire day1990 costly).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.steps)) ∧
    (cell.fire day2026 both).1 = "government-consent" ∧
    (cell.fire day2026 both).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 12, unit := .month } [l7y2006, l7y2006extension])) := by
  and_intros <;> rfl

/-- A proposal that touches the budget and whose period no one has extended keeps the base
period: six months in 1990, nine in 2026. -/
theorem consent_without_extension_keeps_the_base_period :
    (cell.fire day1990 costly).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 6, unit := .month } [l7y1984])) ∧
    (cell.fire day2026 costly).2.value?.map
        (fun a => a.agenda.value?.map (fun v => v.period)) =
      some (some (.determined { count := 9, unit := .month } [l7y2006])) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicDirectDemocracy
