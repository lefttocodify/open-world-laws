import OWL.World.ZZ.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Zedland's apex court: cases

Each case is a theorem the kernel checks. A case gives the judge-selection answer directly; the
composition with Zedland's own cell is a query. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Courts Act 2000, section 10, for the ordinary judges' answer in the cases. -/
def c10 : Cite :=
  { source := "ZZ", provision := "courts-act/10", version := "2001-01-01", language := "en"
    quote := "The President appoints the candidates the Judicial Council ranks highest." }

/-- Courts Act 2000, section 12, for the ordinary judges' answer in the cases. -/
def c12 : Cite :=
  { source := "ZZ", provision := "courts-act/12", version := "2001-01-01", language := "en"
    quote := "Judges of the district courts and of the courts of appeal retire at the age of 68." }

/-- An ordinary judge's appointment for the cases: retirement at 68, citing the Courts Act. -/
def ordinaryJudge : Outcome Appointment :=
  .determined
    { nominate := .determined .application [c10]
      appoint := .determined [.examination .judicialCouncil, .decision .headOfState] [c10]
      confirm := .determined [] [c10]
      term := .determined { retirement := some { years := 68 } } [c12]
      remove := .determined [.forCause [.vote .apexCourt [twoThirdsOfAllMembers]]] [a53] }
    [c10, c12, a53]

/-- The answer with the ordinary judges' answer given. -/
def withOrdinary : Outcome Answer :=
  (cell.standard day2026 (ordinaryJudge, ())).2

/-- Nine judges by two routes: five elected by the Assembly and four appointed by the President. -/
theorem nine_judges_by_two_routes :
    withOrdinary.value?.map (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 5), some (.exactly 4)]) := by
  and_intros <;> rfl

/-- The Assembly's five need three fifths of all its members, from the Judicial Council's
candidates. -/
theorem assembly_elects_by_three_fifths :
    withOrdinary.value?.map (fun a => a.routes.value?.map (·.map
      (fun r => (r.appointment.nominate.value?, r.appointment.appoint.value?)))) =
      some (some
        [ (some (.only [.actor .judicialCouncil]),
            some [.vote .legislature [threeFifthsOfAllMembers]]),
          (some (.only [.actor .judicialCouncil]), some [.decision .headOfState]) ]) := by
  and_intros <;> rfl

/-- With the ordinary judges' retirement age, a judge serves one term of twelve years, to 68 at
most, citing article 52 before the Courts Act. -/
theorem twelve_years_to_sixty_eight :
    withOrdinary.value?.map (fun a => a.routes.value?.map (·.map
      (fun r => r.appointment.term.value?))) =
      some (some
        [ some { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
                 limit := .total 1 },
          some { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
                 limit := .total 1 } ]) := by
  and_intros <;> rfl

/-- Without the judge-selection cell, each route's term shows the missing fact by name, and the
rest of the answer stands. -/
theorem alone_lacks_the_retirement_age :
    blockersOf (cell.standard day2026).2 =
      [.fact "cell:ZZ:gov.judiciary.judge-selection",
       .fact "cell:ZZ:gov.judiciary.judge-selection"] ∧
    isPartial (cell.standard day2026).2 = true := by
  and_intros <;> rfl

/-- The routes compare as a set: in the other order, the answer means the same. -/
theorem routes_in_any_order :
    withOrdinary.value?.map (fun a => Same.same a
      { routes := .determined
          [appointed { ordinary := ordinaryJudge }, elected { ordinary := ordinaryJudge }]
          [a50] }) = some true := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovJudiciaryApexCourt
