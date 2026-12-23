import OWL.World.ES.Cells.CivicDirectDemocracy.Encoding

/-!
# Spain's direct democracy: the cases of review 308

Each case is a theorem that the kernel checks. The first eighteen were written from the text before
the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading "After
the amendment" were written once the encoding, amended by pull request 331, had been read.
-/

namespace OWL.World.ES.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r308_eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the first day of the Constitution. -/
def r308_first : Date := { year := 1978, month := 12, day := 29 }

/-- 15 April 1984, the day before the Organic Law 3/1984. -/
def r308_beforeAct : Date := { year := 1984, month := 4, day := 15 }

/-- 16 April 1984, the first day of the Organic Law 3/1984. -/
def r308_act : Date := { year := 1984, month := 4, day := 16 }

/-- 27 May 2006, the last day of that law as first worded. -/
def r308_beforeReform : Date := { year := 2006, month := 5, day := 27 }

/-- 28 May 2006, the first day of its rewording. -/
def r308_reform : Date := { year := 2006, month := 5, day := 28 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r308_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- A proposal that would raise the budget's credits or lower its revenue, whose time no one has
extended. -/
def r308_budget : Local := { budgetary := true, extended := false }

/-- Constitution, article 168.3: a revision that touches the parts it protects goes to a
referendum. -/
def r308_a168 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su \
      ratificación." }

/-- The day before the Constitution is outside the cell. -/
theorem r308_eve_is_outside :
    (cell.standard r308_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 87.3 leaves the forms and requirements to an organic law, so no time to gather
signatures is given before there is one. -/
theorem r308_no_time_before_the_act :
    (((cell.standard r308_beforeAct).2.bind (·.agenda)).bind (·.period)).value? = none := by
  and_intros <;> rfl

/-- No text sends a proposal of the voters to a vote of the voters: article 87.3 gives them
proposals of law, and article 92 a referendum the King calls. -/
theorem r308_no_vote_on_a_proposal_of_voters_in_1978 :
    Same.same ((cell.standard r308_first).2.bind (·.initiative))
      (.noRule ["iniciativa popular, referéndum"] []) = true := by
  and_intros <;> rfl

/-- No text lets voters force a vote on a law the Cortes have passed. -/
theorem r308_no_vote_on_a_law_passed_in_1978 :
    Same.same ((cell.standard r308_first).2.bind (·.referendum))
      (.noRule ["iniciativa popular, referéndum"] []) = true := by
  and_intros <;> rfl

/-- Article 3.1 of the Organic Law 3/1984: «al menos, 500.000 electores». -/
theorem r308_signatures_from_the_act :
    (((cell.standard r308_act).2.bind (·.agenda)).bind (·.signatures)).value? =
      some (.number 500000) := by
  and_intros <;> rfl

/-- Article 7.3 as first worded: «en el plazo de seis meses». -/
theorem r308_six_months_from_the_act :
    (((cell.standard r308_act).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 6, unit := .month } := by
  and_intros <;> rfl

/-- The last day of six months. -/
theorem r308_six_months_to_the_last_day :
    (((cell.standard r308_beforeReform).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 6, unit := .month } := by
  and_intros <;> rfl

/-- Article 7.3 as reworded: «en el plazo de nueve meses». -/
theorem r308_nine_months_from_the_reform :
    (((cell.standard r308_reform).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } := by
  and_intros <;> rfl

/-- In 2026 the signatures are still 500,000. -/
theorem r308_signatures_in_2026 :
    (((cell.standard r308_in2026).2.bind (·.agenda)).bind (·.signatures)).value? =
      some (.number 500000) := by
  and_intros <;> rfl

/-- In 2026 the time is nine months. -/
theorem r308_nine_months_in_2026 :
    (((cell.standard r308_in2026).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } := by
  and_intros <;> rfl

/-- In 2026 no text sends a proposal of the voters to a vote of the voters. -/
theorem r308_no_vote_on_a_proposal_of_voters_in_2026 :
    Same.same ((cell.standard r308_in2026).2.bind (·.initiative))
      (.noRule ["iniciativa popular, referéndum"] []) = true := by
  and_intros <;> rfl

/-- In 2026 no text lets voters force a vote on a law the Cortes have passed. -/
theorem r308_no_vote_on_a_law_passed_in_2026 :
    Same.same ((cell.standard r308_in2026).2.bind (·.referendum))
      (.noRule ["iniciativa popular, referéndum"] []) = true := by
  and_intros <;> rfl

/-- Article 13.1 as reworded in 2006 puts the proposal on the agenda «en el plazo máximo de seis
meses», and as first worded sets no time, so the steps differ. -/
theorem r308_the_reform_adds_a_deadline :
    Same.same (((cell.standard r308_beforeReform).2.bind (·.agenda)).bind (·.steps))
      (((cell.standard r308_reform).2.bind (·.agenda)).bind (·.steps)) = false := by
  and_intros <;> rfl

/-- Article 134.6 of the Constitution: a proposal that raises credits or lowers revenue
«requerirá la conformidad del Gobierno para su tramitación», so its steps differ. -/
theorem r308_budget_proposals_need_consent_from_the_act :
    Same.same (((cell.fire r308_act r308_budget).2.bind (·.agenda)).bind (·.steps))
      (((cell.standard r308_act).2.bind (·.agenda)).bind (·.steps)) = false := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r308_budget_proposals_need_consent_in_2026 :
    Same.same (((cell.fire r308_in2026 r308_budget).2.bind (·.agenda)).bind (·.steps))
      (((cell.standard r308_in2026).2.bind (·.agenda)).bind (·.steps)) = false := by
  and_intros <;> rfl

/-- Article 168.3 sends some amendments to a referendum, so the list is not empty. -/
theorem r308_some_amendments_go_to_the_voters :
    Same.outcomesBy Same.sets ((cell.standard r308_first).2.bind (·.mandatory))
      (.determined [] [r308_a168]) = false := by
  and_intros <;> rfl

/-- Article 168 has one wording, so the changes that go to the voters are the same in 2026. -/
theorem r308_the_same_amendments_in_2026 :
    Same.outcomesBy Same.sets ((cell.standard r308_first).2.bind (·.mandatory))
      ((cell.standard r308_in2026).2.bind (·.mandatory)) = true := by
  and_intros <;> rfl

/-- Article 2 of the Organic Law 3/1984 has one wording, so the reform of 2006 changes no matter. -/
theorem r308_the_reform_keeps_the_matters :
    Same.outcomesBy Same.sets
      (((cell.standard r308_beforeReform).2.bind (·.agenda)).bind (·.excluded))
      (((cell.standard r308_reform).2.bind (·.agenda)).bind (·.excluded)) = true := by
  and_intros <;> rfl

/-! ## After the amendment

These cases were written after the encoding, amended by pull request 331, had been read. -/

/-- A proposal whose time the Bureau of the Congress has extended, and which leaves the budget as it
is. -/
def r308_longer : Local := { budgetary := false, extended := true }

/-- A proposal that touches the budget and whose time the Bureau has extended. -/
def r308_longerBudget : Local := { budgetary := true, extended := true }

/-- Before there is an organic law no time is given, so none is extended. -/
theorem r308_no_extended_time_before_the_act :
    (((cell.fire r308_beforeAct r308_longer).2.bind (·.agenda)).bind (·.period)).value? = none ∧
    (((cell.fire r308_beforeAct r308_longerBudget).2.bind (·.agenda)).bind (·.period)).value? =
      none := by
  and_intros <;> rfl

/-- Article 7.3 as first worded: six months, which «podrá ser prorrogado por tres meses». On its
first day and its last the extended time is nine months. -/
theorem r308_nine_months_extended_under_the_act :
    (((cell.fire r308_act r308_longer).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } ∧
    (((cell.fire r308_beforeReform r308_longer).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } := by
  and_intros <;> rfl

/-- Article 7.3 as reworded: nine months and three more, on its first day and in 2026. -/
theorem r308_twelve_months_extended_from_the_reform :
    (((cell.fire r308_reform r308_longer).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 12, unit := .month } ∧
    (((cell.fire r308_in2026 r308_longer).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 12, unit := .month } := by
  and_intros <;> rfl

/-- Article 7.3 draws no line by what the proposal costs, so one that touches the budget has the
same extended time, on each side of 28 May 2006. -/
theorem r308_the_extension_reaches_budget_proposals :
    (((cell.fire r308_act r308_longerBudget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } ∧
    (((cell.fire r308_beforeReform r308_longerBudget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } ∧
    (((cell.fire r308_reform r308_longerBudget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 12, unit := .month } ∧
    (((cell.fire r308_in2026 r308_longerBudget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 12, unit := .month } := by
  and_intros <;> rfl

/-- Without an extension, a proposal that touches the budget has the time of any other. -/
theorem r308_budget_proposals_keep_the_time :
    (((cell.fire r308_beforeReform r308_budget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 6, unit := .month } ∧
    (((cell.fire r308_reform r308_budget).2.bind (·.agenda)).bind (·.period)).value? =
      some { count := 9, unit := .month } := by
  and_intros <;> rfl

/-- The extension changes the time and not the steps, with the budget touched or not. -/
theorem r308_the_extension_keeps_the_steps :
    Same.same (((cell.fire r308_beforeReform r308_longer).2.bind (·.agenda)).bind (·.steps))
      (((cell.standard r308_beforeReform).2.bind (·.agenda)).bind (·.steps)) = true ∧
    Same.same (((cell.fire r308_beforeReform r308_longerBudget).2.bind (·.agenda)).bind (·.steps))
      (((cell.fire r308_beforeReform r308_budget).2.bind (·.agenda)).bind (·.steps)) = true ∧
    Same.same (((cell.fire r308_reform r308_longer).2.bind (·.agenda)).bind (·.steps))
      (((cell.standard r308_reform).2.bind (·.agenda)).bind (·.steps)) = true ∧
    Same.same (((cell.fire r308_reform r308_longerBudget).2.bind (·.agenda)).bind (·.steps))
      (((cell.fire r308_reform r308_budget).2.bind (·.agenda)).bind (·.steps)) = true := by
  and_intros <;> rfl

/-- A proposal that touches the budget still needs the Government's consent when its time is
extended, so its steps are not those of a proposal that does not. -/
theorem r308_consent_is_kept_with_the_extension :
    Same.same (((cell.fire r308_act r308_longerBudget).2.bind (·.agenda)).bind (·.steps))
      (((cell.fire r308_act r308_longer).2.bind (·.agenda)).bind (·.steps)) = false ∧
    Same.same (((cell.fire r308_in2026 r308_longerBudget).2.bind (·.agenda)).bind (·.steps))
      (((cell.fire r308_in2026 r308_longer).2.bind (·.agenda)).bind (·.steps)) = false := by
  and_intros <;> rfl

/-- The extension leaves the signatures at 500,000. -/
theorem r308_the_extension_keeps_the_signatures :
    (((cell.fire r308_act r308_longer).2.bind (·.agenda)).bind (·.signatures)).value? =
      some (.number 500000) ∧
    (((cell.fire r308_in2026 r308_longer).2.bind (·.agenda)).bind (·.signatures)).value? =
      some (.number 500000) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicDirectDemocracy
