import OWL.Core

/-!
# Judge selection, version 1

The topic `gov.judiciary.judge-selection`.

- Question: how do ordinary judges get and keep their posts?
- Standard facts: none, `NoFacts`. The judge is a judge of first instance in the ordinary courts
  of this tier, with general jurisdiction in civil and criminal cases, appointed to a permanent
  post: the post most judges hold first. A cell gives other judges, such as those of the courts of
  appeal, as exceptions on facts of its own.
- Answer: Core's `Appointment`. Who may put a name forward is only certain movers, such as a
  judicial council, any eligible person who applies, as for a competitive examination, or anyone.
  The steps that choose and appoint the judge include an examination, an election by the voters
  or a body, and an actor's decision. Then the steps by which another body must confirm the
  choice, the tenure, and the ways to remove a judge.
- Silence: where the tier has no courts of its own, the answer is `notApplicable`, citing the text
  that gives its cases to the courts of another tier. A tenure that sets nothing is for life, as
  Core's `Tenure` says, and is the answer only where the text gives the post without end; where
  the text is silent on how long a judge serves, `term` is `noRule`. Where the text says nothing
  on removal, `remove` is `noRule`.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president nominates judges for
life, with the senate's consent, answers with a confirmation and a tenure that sets nothing. A
parliamentary monarchy whose judges are chosen by an independent commission from those who apply
and appointed by the monarch, to a retirement age, answers with an application and two steps. A
one-party state whose judges are chosen by a competitive examination and appointed by the
standing committee of the people's congress at their level, and may be removed by it, answers
with those steps and a removal at will. A federation answers per tier: the federal cell for the
federal courts of first instance where they exist, and each state's cell for its own courts,
whose judges may be elected by the voters, with `elect` and the electorate.

Left out of version 1: probation and appointments for a trial period; promotion, transfer and
discipline short of removal; lay judges, substitute and temporary judges, justices of the peace
and specialised courts; and the qualifications a candidate needs, beyond who may put a name
forward.
-/

namespace OWL.Topics.Gov.Judiciary.JudgeSelection.V1

open OWL

/-- How an ordinary judge is chosen, serves and leaves: Core's appointment. -/
abbrev Answer := Appointment

/-- The topic `gov.judiciary.judge-selection`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.judiciary.judge-selection"
    version := 1
    title := "Judge selection"
    question := "How do ordinary judges get and keep their posts?"
    silence := "No courts of the tier's own is notApplicable. A term the text is silent on is \
      noRule, and so is removal the text says nothing on."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Judiciary.JudgeSelection.V1
