import OWL.World.ZZ.Cells.MobilityDigitalNomadVisa.Local

/-!
# Zedland's remote work permit: the encoding

Until 30 June 2026 the Residence Act 2018 lets a foreign national live in Zedland under a work, a
study or a family permit, and under no permit for remote work. From 1 July 2026, as amended, it
adds a remote work permit: a foreign national who has worked for at least 6 months for employers or
clients outside Zedland may apply, must have a monthly income of at least 320 times the hourly
minimum wage of a worker aged 21, and gets the permit if the Minister considers their experience
sufficient for the work. The minimum wage comes from Zedland's minimum-wage cell, through a need.
The law is invented.
-/

namespace OWL.World.ZZ.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- The minimum wage of a worker aged 21, taken from Zedland's minimum-wage cell. Like a topic, a
need is declared with `abbrev`, so that Lean sees through it to the answer type it carries. -/
abbrev minimumWage : Need :=
  { jurisdiction := "ZZ", topic := OWL.Topics.Labor.MinimumWage.V1.topic, facts := { age := 21 } }

/-- Residence Act 2018, section 2, as enacted: the permits, with none for remote work. -/
def r2 : Cite :=
  { source := "ZZ", provision := "residence-act/2", version := "2018-07-01", language := "en"
    quote := "A foreign national may live in Zedland under a work permit, a study permit or a \
      family permit." }

/-- Residence Act 2018, section 2, as amended from 1 July 2026: the consolidated text. -/
def r2amended : Cite :=
  { source := "ZZ", provision := "residence-act/2", version := "2026-07-01", language := "en"
    quote := "A foreign national may live in Zedland under a work permit, a study permit, a \
      family permit or a remote work permit." }

/-- Residence Act 2018, section 9, first sentence, inserted from 1 July 2026: who may apply. -/
def r9apply : Cite :=
  { source := "ZZ", provision := "residence-act/9", version := "2026-07-01", language := "en"
    quote := "A foreign national who has worked for at least 6 months for employers or clients \
      outside Zedland may apply for a remote work permit." }

/-- Residence Act 2018, section 9, second sentence: the minimum income. -/
def r9income : Cite :=
  { source := "ZZ", provision := "residence-act/9", version := "2026-07-01", language := "en"
    quote := "The applicant must have a monthly income of at least 320 times the hourly minimum \
      wage of a worker aged 21." }

/-- Residence Act 2018, section 9, third sentence: the Minister's judgment. -/
def r9grant : Cite :=
  { source := "ZZ", provision := "residence-act/9", version := "2026-07-01", language := "en"
    quote := "The Minister grants the permit if the Minister considers the applicant's experience \
      sufficient for the work." }

/-- The minimum income: 320 times the hourly minimum wage the need receives, a month, citing
section 9 before the minimum wage's own text. A minimum wage the need does not receive stays a
missing fact. -/
def minimumIncome : Local → Outcome Rate :=
  fun l =>
    (l.minimumWage.map (fun w =>
      { amount := w.rate.amount.scale { num := 320, den := 1 } { step := 1, mode := .up }
        per := .month })).cite [r9income]

/-- The Minister's judgment of the applicant's experience, which the Act leaves to the Minister. -/
def ministersJudgment : Outcome Bool :=
  .undetermined
    [.human r9grant "considers the applicant's experience sufficient"
      "The Minister judges whether the applicant's experience is sufficient for the work; the Act \
        sets no test of it."]

/-- Before the remote work permit: Zedland has none. -/
def beforePermit : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 7, day := 1 }
        stop := some { year := 2026, month := 6, day := 30 } }
    general :=
      { name := "no-remote-permit"
        summary := "Any foreign national, before the remote work permit."
        basis := [r2]
        outcome := fun _ _ => .notApplicable "Zedland has no remote work permit." [r2] } }

/-- An applicant who has worked remotely for less than 6 months may not apply. -/
def shortRemoteWork : Exception Local Answer :=
  { name := "short-remote-work"
    summary := "The applicant has worked remotely for less than 6 months."
    basis := [r9apply]
    applies := fun _ l => l.monthsRemote < 6
    outcome := fun _ l =>
      .determined
        { mayApply := .determined false [r9apply]
          income := minimumIncome l
          granted := .notApplicable "The applicant may not apply." [r9apply] }
        [r9apply, r9income] }

/-- An applicant who may apply, but whose income is below the minimum, does not get the permit. -/
def incomeTooLow : Exception Local Answer :=
  { name := "income-too-low"
    summary := "The applicant may apply, and the income is below the minimum."
    basis := [r9apply, r9income]
    applies := fun _ l => !l.meetsIncome && 6 ≤ l.monthsRemote
    outcome := fun _ l =>
      .determined
        { mayApply := .determined true [r9apply]
          income := minimumIncome l
          granted := .determined false [r9income] }
        [r9apply, r9income] }

/-- The remote work permit, from 1 July 2026. -/
def sincePermit : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 7, day := 1 } }
    general :=
      { name := "remote-worker"
        summary := "An applicant with 6 months of remote work and the minimum income."
        basis := [r2amended, r9apply, r9income, r9grant]
        outcome := fun _ l =>
          .determined
            { mayApply := .determined true [r9apply]
              income := minimumIncome l
              granted := ministersJudgment }
            [r2amended, r9apply, r9income, r9grant] }
    exceptions := [shortRemoteWork, incomeTooLow] }

/-- Zedland's remote-work-visa cell. The standard applicant has 12 months of remote work and the
income. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2018, month := 7, day := 1 } }
    needs := [minimumWage]
    Local := Local
    fromStandard := fun f given =>
      { monthsRemote := f.monthsRemote, meetsIncome := f.meetsIncome, minimumWage := given.1 }
    versions := [beforePermit, sincePermit] }

end OWL.World.ZZ.Cells.MobilityDigitalNomadVisa
