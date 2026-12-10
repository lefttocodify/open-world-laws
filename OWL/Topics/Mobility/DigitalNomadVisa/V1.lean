import OWL.Core

/-!
# Remote work visa, version 1

The topic `mobility.digital-nomad-visa`.

- Question: may a person who works remotely for employers or clients abroad apply for a visa or
  permit to live here while doing so, and on what terms?
- Standard facts: `standardApplicant`, a foreign national aged 35 from a country whose nationals
  need a permit to live here, with no union or agreement that frees them from it. They have worked
  remotely for 12 months for one employer outside the jurisdiction, have a university degree and 5
  years of experience in the work, and have an income that meets any minimum the law sets, health
  insurance and a clean criminal record. The facts the laws most often test are in `Facts`, so a
  cell can answer for an applicant who differs.
- Answer: three outcomes.
  - `mayApply`: whether the applicant may apply for the permit.
  - `income`: the minimum income the law requires, as a `Rate` in the law's own unit. Where the
    law sets it as a multiple of another amount, such as the minimum wage, the cell takes that
    amount from the cell that answers for it, through a `Need`, so that an answer the need does not
    receive shows as a missing fact.
  - `granted`: whether the permit is granted to the applicant: `true` where the law binds the
    authority to grant it once the conditions are met, `false` where a condition of the grant fails
    for them, and undetermined with a `human` blocker where the law leaves a judgment to the
    authority, such as whether their experience is enough.
- Silence: where the law of this tier sets up no permit for people who work remotely for employers
  or clients abroad, the answer is `notApplicable`, citing the text that lists the permits it does
  set up; where no text lists them, the answer is `noRule`. Where the law sets no minimum income,
  `income` is `noRule`.
- Checklist: none. A condition the standard applicant meets and another may not, such as a shorter
  time working remotely, is an exception in the cell's rule.
- Left out of version 1: family members who come with the applicant; how long the permit lasts,
  its renewal and any path to settling; taxes on the income; fees and the documents an
  application needs; permits for remote workers that a tier below issues; and visas for any other
  purpose.
-/

namespace OWL.Topics.Mobility.DigitalNomadVisa.V1

open OWL

/-- The inputs of the standard question. -/
structure Facts where
  /-- The applicant's age in years. -/
  age : Nat
  /-- The months the applicant has worked remotely for employers or clients outside the
  jurisdiction. -/
  monthsRemote : Nat
  /-- The years of experience the applicant has in the work. -/
  yearsExperience : Nat
  /-- Whether the applicant has a university degree. -/
  hasDegree : Bool
  /-- Whether the applicant's income meets any minimum the law sets. -/
  meetsIncome : Bool
  deriving DecidableEq, Repr

/-- The standard applicant: aged 35, 12 months of remote work, a degree, 5 years of experience,
and an income that meets any minimum. -/
def standardApplicant : Facts :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true }

/-- Whether the applicant may apply, the minimum income, and whether the permit is granted. -/
structure Answer where
  /-- Whether the applicant may apply for the permit. -/
  mayApply : Outcome Bool
  /-- The minimum income the law requires, in the law's own unit. -/
  income : Outcome Rate
  /-- Whether the permit is granted to the applicant. -/
  granted : Outcome Bool
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.mayApply ++ blockersOf a.income ++ blockersOf a.granted⟩

/-- Two answers mean the same when their three outcomes do. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.mayApply b.mayApply && Same.same a.income b.income &&
      Same.same a.granted b.granted⟩

/-- The topic `mobility.digital-nomad-visa`, version 1. -/
abbrev topic : Topic :=
  { id := "mobility.digital-nomad-visa"
    version := 1
    title := "Remote work visa"
    question := "May a person who works remotely for employers or clients abroad apply for a visa \
      or permit to live here while doing so, and on what terms?"
    silence := "With no permit for remote workers in the law of this tier, the answer is \
      notApplicable, citing the permits it does set up, or noRule where no text lists them. No \
      written minimum income is noRule for the income."
    Facts := Facts
    standard := standardApplicant
    Answer := Answer }

end OWL.Topics.Mobility.DigitalNomadVisa.V1
