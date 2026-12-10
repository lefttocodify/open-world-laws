import OWL.Core

/-!
# Chief prosecutor, version 1

The topic `gov.prosecution.chief`.

- Question: who appoints the chief prosecutor, and can the executive instruct them?
- Standard facts: none, `NoFacts`. The chief prosecutor heads the public prosecution service of
  this tier, the service that brings criminal charges, under whatever title, such as prosecutor
  general or attorney general. Where several services share the work, it is the head of the
  service with general competence in criminal cases.
- Answer: three outcomes. `appointment` is Core's `Appointment` for the chief prosecutor. `inCase`
  lists the actors outside the service who may instruct the chief prosecutor in a particular
  case, and `general` those who may give general instructions, on policy and priorities. Each is
  empty where the text says that no one may, and each compares as a set.
- Silence: where the tier has no prosecution service of its own, the whole answer is
  `notApplicable`, citing the text that gives prosecution to another tier or body. Where the text
  says nothing on instructions, `inCase` and `general` are each `noRule`. Where instructions rest
  on convention, each is undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose attorney general is a member of
the cabinet, nominated by the president, confirmed by the senate and removable at will, answers
with a removal at will by the head of state. A parliamentary monarchy whose prosecutor general is
appointed by the monarch on the government's proposal, after consulting a judicial council, and
whose government may give general instructions but none in a case, answers with a consultation
step, `general` listing the government and an empty `inCase`. A one-party state whose
procurator-general is elected by the national congress, for its term, and removed by it, answers
with a tenure that ends with the congress. A federation answers per tier: the federal prosecutor,
whose minister may instruct, and each state's own service.

Left out of version 1: deputy prosecutors and councils of prosecutors; special prosecutors for
particular offences; whether the chief prosecutor may refuse an instruction, and whether
instructions must be written or published; and private prosecution.
-/

namespace OWL.Topics.Gov.Prosecution.Chief.V1

open OWL

/-- How the chief prosecutor is appointed, and who may instruct them. -/
structure Answer where
  /-- How the chief prosecutor is chosen, serves and leaves. -/
  appointment : Appointment
  /-- Who outside the prosecution service may instruct the chief prosecutor in a particular case;
  empty where the text says no one may. -/
  inCase : Outcome (List Actor)
  /-- Who outside the prosecution service may give the chief prosecutor general instructions, on
  policy and priorities; empty where the text says no one may. -/
  general : Outcome (List Actor)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three parts. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.appointment ++ blockersOf a.inCase ++ blockersOf a.general⟩

/-- Two answers mean the same when their appointments do and the same actors may instruct, in any
order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.appointment b.appointment && Same.outcomesBy Same.sets a.inCase b.inCase &&
      Same.outcomesBy Same.sets a.general b.general⟩

/-- The topic `gov.prosecution.chief`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.prosecution.chief"
    version := 1
    title := "Chief prosecutor"
    question := "Who appoints the chief prosecutor, and can the executive instruct them?"
    silence := "No prosecution service of the tier's own is notApplicable. Instructions the text \
      says nothing on are noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Prosecution.Chief.V1
