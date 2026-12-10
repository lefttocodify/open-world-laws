import OWL.Core

/-!
# Citizenship by birth, version 1

The topic `civic.citizenship.by-birth`.

- Question: is citizenship acquired by birth on the territory, by descent, or both?
- Standard facts: none, `NoFacts`. The child is born to parents married to each other. For birth
  on the territory, neither parent is a citizen. For descent, the child is born abroad, one parent
  is a citizen who was born on the territory, and the other parent is not a citizen.
- Answer: three outcomes, so that each can be settled on its own.
  - `soil`: what birth on the territory gives a child whose parents are not citizens, as a `Soil`:
    citizenship whoever the parents are, citizenship on a condition, or nothing. A condition is
    one about the parents' place of birth, residence or status, such as a parent who was born on
    the territory or has lived there lawfully for some years, or about the child's own residence
    after birth.
  - `throughMother` and `throughFather`: whether the child born abroad is a citizen by birth when
    only the mother, or only the father, is a citizen. A registration that the law lets the parents
    make, and that makes the child a citizen from birth, counts.
- Silence: where the law lists how citizenship is acquired at birth and birth on the territory is
  not among the ways, `soil` is `none`, citing that list; where descent runs through one parent
  only, the other parent's field is `false`, citing the rule that gives descent. Where no written
  rule on nationality exists at this tier, each field is `noRule`, and where a federation leaves
  nationality to another tier, `delegated`.
- Checklist: none.
- Left out of version 1: rules that only prevent statelessness, such as those for foundlings or for
  a child who would otherwise have no nationality, which do not make `soil` conditional; limits on
  descent for children of citizens born abroad, and registration deadlines; children born out of
  wedlock, for whom descent through the father often needs recognition; and adopted children.
-/

namespace OWL.Topics.Civic.Citizenship.ByBirth.V1

open OWL

/-- What birth on the territory gives a child whose parents are not citizens. -/
inductive Soil where
  /-- Every child born on the territory is a citizen, whoever the parents are. -/
  | unconditional
  /-- A child born on the territory is a citizen on a condition about the parents' place of birth,
  residence or status, or about the child's own residence after birth. -/
  | conditional
  /-- Birth on the territory alone makes no child a citizen. -/
  | none
  deriving DecidableEq, Repr

/-- A kind of birthright holds no blocker. -/
instance : HasBlockers Soil := HasBlockers.plain Soil

/-- Kinds of birthright mean the same when they are equal. -/
instance : Same Soil := Same.byEq Soil

/-- Citizenship by birth on the territory and by descent. -/
structure Answer where
  /-- What birth on the territory gives a child whose parents are not citizens. -/
  soil : Outcome Soil
  /-- Whether a child born abroad to a mother who is a citizen and a father who is not is a
  citizen by birth. -/
  throughMother : Outcome Bool
  /-- Whether a child born abroad to a father who is a citizen and a mother who is not is a
  citizen by birth. -/
  throughFather : Outcome Bool
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.soil ++ blockersOf a.throughMother ++ blockersOf a.throughFather⟩

/-- Two answers mean the same when each of their three outcomes does. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.soil b.soil && Same.same a.throughMother b.throughMother &&
    Same.same a.throughFather b.throughFather⟩

/-- The topic `civic.citizenship.by-birth`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.citizenship.by-birth"
    version := 1
    title := "Citizenship by birth"
    question := "Is citizenship acquired by birth on the territory, by descent, or both?"
    silence := "Birth on the territory missing from the law's list of ways to be a citizen at \
      birth is none, citing the list. Descent through one parent only is false for the other, \
      citing the rule that gives it."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.Citizenship.ByBirth.V1
