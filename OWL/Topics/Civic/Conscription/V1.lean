import OWL.Core

/-!
# Conscription, version 1

The topic `civic.conscription`.

- Question: is military service compulsory, for whom and for how long?
- Standard facts: none, `NoFacts`. The question is about citizens who live in the jurisdiction,
  in the general basic service of its land forces where the law gives each branch its own length.
- Answer: one outcome for men and one for women, since many laws differ by sex, each a `Duty`:
  `compulsory`, with how long the basic service lasts, the age of call-up and the groups excused;
  `suspended`, where the law keeps a duty but says that no one is called up until a body restores
  call-up; or `voluntary`.
- Silence: where the law sets up armed forces or a service and puts no duty on a group, the answer
  for that group is `voluntary`, citing that text. Where the jurisdiction has no armed forces, the
  answer is `notApplicable`, citing the text that abolishes them or sets up what exists instead.
  Within a compulsory duty, a length or an age that no text gives is `noRule` for that part, and a
  duty that excuses no one has an empty list of groups, citing the duty.
- Checklist: none.
- Left out of version 1: the length of a civilian service done instead; reserve duties after the
  basic service, and the age at which liability ends; a duty only to register for call-up; citizens
  living abroad and those with another nationality; and people whose legal sex is neither male
  nor female, whom a later version should ask about.
-/

namespace OWL.Topics.Civic.Conscription.V1

open OWL

/-- Whether a group must serve, and what service asks of them where it must. -/
inductive Duty where
  /-- Service is compulsory as the law now applies it: how long the basic service lasts, the age
  at which a person is first called up or must first report, and the groups excused from it. -/
  | compulsory (length : Outcome Duration) (callUp : Outcome Age) (exempt : Outcome (List Group))
  /-- The law keeps a duty to serve, but says that no one is called up until a body restores
  call-up. -/
  | suspended
  /-- No duty to serve: service, if any, is voluntary. -/
  | voluntary
  deriving DecidableEq, Repr

/-- The blockers of a duty are those of its three outcomes, where it is compulsory. -/
instance : HasBlockers Duty :=
  ⟨fun
    | .compulsory length callUp exempt =>
      blockersOf length ++ blockersOf callUp ++ blockersOf exempt
    | .suspended => []
    | .voluntary => []⟩

/-- Whether two duties mean the same: both compulsory with lengths and ages that mean the same and
the same groups excused in any order, both suspended, or both voluntary. -/
def Duty.same : Duty → Duty → Bool
  | .compulsory l c e, .compulsory l' c' e' =>
    Same.same l l' && Same.same c c' && Same.outcomesBy Same.sets e e'
  | .suspended, .suspended => true
  | .voluntary, .voluntary => true
  | _, _ => false

/-- Duties mean the same as `Duty.same` says. -/
instance : Same Duty := ⟨Duty.same⟩

/-- The duty of men and the duty of women. -/
structure Answer where
  /-- The duty of men. -/
  men : Outcome Duty
  /-- The duty of women. -/
  women : Outcome Duty
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.men ++ blockersOf a.women⟩

/-- Two answers mean the same when the duties of men and of women do. -/
instance : Same Answer := ⟨fun a b => Same.same a.men b.men && Same.same a.women b.women⟩

/-- The topic `civic.conscription`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.conscription"
    version := 1
    title := "Conscription"
    question := "Is military service compulsory, for whom and for how long?"
    silence := "Armed forces with no duty on a group are voluntary for that group, citing the \
      text that sets them up. No armed forces is notApplicable."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.Conscription.V1
