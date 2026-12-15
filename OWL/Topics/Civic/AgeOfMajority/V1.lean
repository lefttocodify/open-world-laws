import OWL.Core

/-!
# Age of majority, version 1

The topic `civic.age-of-majority`.

- Question: at what age does a person come of age, with full capacity to act in law on their own?
- Standard facts: none, `NoFacts`. The person asked about is unmarried, has not been declared of
  age by a court or by a parent, is under no guardianship, is a national of the jurisdiction
  domiciled in it, so that its own law of persons applies whether that law follows nationality or
  domicile, and is in no other class the law treats differently. Where the jurisdiction keeps a
  civil law of its own for a region or a group beside its general one, the person is under the
  general one. A cell encodes a foreigner, a person under such a regional or special law, and any
  other class the law treats differently, as exceptions on a local fact, and never leaves the
  standard answer waiting on a fact for them.
- Answer: `Answer.age`, an `Age`. Where a law gives full capacity in two stages, as one that lets
  a person of 16 make any contract but keeps other acts until 18, the answer is the age at which
  the last stage is reached.
- Silence: where no written rule of this tier sets the age, the answer is `noRule`. Where a text of
  this tier leaves the age to every tier below, as a federation that leaves it to its states, the
  answer is `delegated` to `.below`, citing that text, and each tier below answers for itself;
  where it leaves it to one other tier or a body, it is `delegated` to that tier or body. An age
  that rests on religious law or custom, such as majority at puberty, is undetermined with an
  `outside` blocker of that kind.
- Checklist: none.
- Left out of version 1: ages that differ by sex, where a cell answers with a `fact` blocker for
  the person's sex, since the standard facts do not give it; ages counted in another calendar, such
  as lunar years, which an `Age` cannot hold, where a cell answers with a `gap` blocker; coming of
  age early by marriage or by a court's or a parent's declaration, and the age of any other class
  the law treats differently, which cells encode as exceptions; and the separate ages a law sets
  for single acts, such as making a will, marrying or drinking.
-/

namespace OWL.Topics.Civic.AgeOfMajority.V1

open OWL

/-- The age at which a person comes of age. -/
structure Answer where
  /-- The age, in whole years and months. -/
  age : Age
  deriving DecidableEq, Repr

/-- An age holds no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their ages are equal. -/
instance : Same Answer := ⟨fun a b => Same.same a.age b.age⟩

/-- The topic `civic.age-of-majority`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.age-of-majority"
    version := 1
    title := "Age of majority"
    question := "At what age does a person come of age, with full capacity to act in law on \
      their own?"
    silence := "No written age at this tier is noRule. An age left to every tier below is \
      delegated to below, and one left to one tier or body is delegated to it."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.AgeOfMajority.V1
