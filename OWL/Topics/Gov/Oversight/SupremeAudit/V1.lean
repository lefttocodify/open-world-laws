import OWL.Core

/-!
# Supreme audit body, version 1

The topic `gov.oversight.supreme-audit`.

- Question: who appoints the head of the public audit body, and to whom does it report?
- Standard facts: none, `NoFacts`. The body is the one that audits the public accounts of this
  tier as a whole, under whatever name, such as auditor general or court of audit. Its head is the
  single holder of the office where it is one person, and the president of the body where it is a
  board or a court.
- Answer: two outcomes. `appointment` is Core's `Appointment` for the head of the body.
  `reports` lists the actors to whom the body must report its findings, such as the legislature or
  the head of state; it compares as a set.
- Silence: where no text sets up a public audit body, the whole answer is `noRule`, resting on the
  searches made. Where the audit is a task of a ministry, with no head appointed for it, the whole
  answer is `notApplicable`, citing the text that gives the task to the ministry. Where the text
  says nothing on reports, `reports` is `noRule`.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose comptroller general is
nominated by the president, confirmed by the senate and serves one long term answers with a
confirmation and a limit of one term, reporting to the legislature. A parliamentary monarchy
whose auditor general is appointed by the monarch on an address of the lower chamber answers with
those two steps. A one-party state whose auditor general sits in the government, appointed by the
national congress on the premier's nomination, answers with a tenure that ends with the congress
and a report to the premier and to the congress. A federation whose court of audit has a president
elected by one chamber and confirmed by the other answers with a vote and a confirmation.

Left out of version 1: the body's other members; its powers, including any to impose sanctions;
the audit bodies of regions and cities, which answer in their own cells; and whether the reports
are published.
-/

namespace OWL.Topics.Gov.Oversight.SupremeAudit.V1

open OWL

/-- How the head of the public audit body is appointed, and to whom the body reports. -/
structure Answer where
  /-- How the head of the body is chosen, serves and leaves. -/
  appointment : Appointment
  /-- The actors to whom the body must report its findings. -/
  reports : Outcome (List Actor)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two parts. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.appointment ++ blockersOf a.reports⟩

/-- Two answers mean the same when their appointments do and the body reports to the same actors,
in any order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.appointment b.appointment && Same.outcomesBy Same.sets a.reports b.reports⟩

/-- The topic `gov.oversight.supreme-audit`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.oversight.supreme-audit"
    version := 1
    title := "Supreme audit body"
    question := "Who appoints the head of the public audit body, and to whom does it report?"
    silence := "No public audit body set up by law is noRule. Audit as a task of a ministry is \
      notApplicable. Reports the text says nothing on are noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Oversight.SupremeAudit.V1
