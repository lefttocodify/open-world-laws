import OWL.World.ZZ.Cells.GovProsecutionChief.Encoding

/-!
# Zedland's chief prosecutor: cases

Each case is a theorem the kernel checks. A case gives the apex-court answer directly; the
composition with Zedland's own cells is a query. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Constitution, article 51, for the apex-court answer in the cases. -/
def a51 : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The President appoints the other four, on the proposal of the Judicial Council." }

/-- Constitution, article 52, for the apex-court answer in the cases. -/
def a52 : Cite :=
  { source := "ZZ", provision := "constitution/52", version := "2001-01-01", language := "en"
    quote := "A judge of the Supreme Court serves a single term of twelve years" }

/-- Courts Act 2000, section 12, for the retirement age in the apex-court answer in the cases. -/
def c12 : Cite :=
  { source := "ZZ", provision := "courts-act/12", version := "2001-01-01", language := "en"
    quote := "Judges of the district courts and of the courts of appeal retire at the age of 68." }

/-- A route to the Supreme Court for the cases, with the given term. -/
def judgeRoute : Outcome Tenure → Route := fun t =>
  { seats := .determined (.exactly 4) [a51]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [a51]
        appoint := .determined [.decision .headOfState] [a51]
        confirm := .determined [] [a51]
        term := t
        remove := .undetermined
          [.gap "removal from the Supreme Court, which these cases do not need"] } }

/-- A judge of the Supreme Court's term: twelve years, to 68 at most, once. -/
def judgeTenure : Tenure :=
  { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
    limit := .total 1 }

/-- An apex-court answer whose judges' term is known. -/
def apexWithTerm : Outcome OWL.Topics.Gov.Judiciary.ApexCourt.V1.Answer :=
  .determined
    { routes := .determined [judgeRoute (.determined judgeTenure [a52, c12])] [a51, a52, c12] }
    [a51, a52, c12]

/-- An apex-court answer placed without the judge-selection cell: its term lacks that fact. -/
def apexWithoutOrdinary : Outcome OWL.Topics.Gov.Judiciary.ApexCourt.V1.Answer :=
  .determined
    { routes := .determined
        [judgeRoute (.undetermined [.fact "cell:ZZ:gov.judiciary.judge-selection"])] [a51] }
    [a51]

/-- The Government proposes and the President appoints, after consulting the Judicial Council. -/
theorem government_proposes_president_appoints :
    (cell.standard day2026).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .cabinet])) ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some [.consultation .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- The Minister of Justice may give general instructions, and no one may instruct in a case. -/
theorem minister_instructs_only_in_general :
    (cell.standard day2026).2.value?.map (·.general.value?) = some (some [.minister]) ∧
    (cell.standard day2026).2.value?.map (·.inCase.value?) = some (some []) := by
  and_intros <;> rfl

/-- With the Supreme Court's term, the Prosecutor General serves it, and leaves with the
Government. -/
theorem a_judges_term_ending_with_the_government :
    (cell.standard day2026 (apexWithTerm, ())).2.value?.map (·.appointment.term.value?) =
      some (some
        { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
          limit := .total 1, endsWith := some .cabinet }) := by
  and_intros <;> rfl

/-- Without the apex-court cell, the term shows that fact by name. -/
theorem alone_lacks_the_apex_court :
    blockersOf (cell.standard day2026).2 = [.fact "cell:ZZ:gov.judiciary.apex-court"] := by
  and_intros <;> rfl

/-- An apex-court answer that itself lacks the judge-selection cell passes that blocker through:
the term shows what is missing two cells away. -/
theorem missing_retirement_age_comes_through :
    blockersOf (cell.standard day2026 (apexWithoutOrdinary, ())).2 =
      [.fact "cell:ZZ:gov.judiciary.judge-selection"] := by
  and_intros <;> rfl

/-- Dismissal only for serious misconduct, on the Government's proposal. -/
theorem dismissal_for_cause_on_proposal :
    (cell.standard day2026).2.value?.map (·.appointment.remove.value?) =
      some (some [.forCause [.initiative [.actor .cabinet], .decision .headOfState]]) := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovProsecutionChief
