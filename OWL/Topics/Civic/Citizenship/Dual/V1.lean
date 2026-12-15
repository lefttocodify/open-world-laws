import OWL.Core

/-!
# Dual citizenship, version 1

The topic `civic.citizenship.dual`.

- Question: may a citizen hold another nationality?
- Standard facts: none, `NoFacts`. The citizen is an adult who has been a citizen since birth and
  lives abroad. The other country is one the law names in no agreement or list of its own, and its
  law lets a person give up its nationality.
- Answer: three outcomes, so that each can be settled on its own.
  - `acquiring`: what happens to the citizen on becoming a citizen of another country of their own
    will, as a `Keeping`: they keep their citizenship, lose it unless they take a step the law
    offers, lose it with nothing they can do, or may be deprived of it at the state's discretion.
  - `naturalising`: whether a foreign national who becomes a citizen by naturalisation must give up
    their other nationality.
  - `fromBirth`: whether a person who has had another nationality since birth may keep both as an
    adult, without having to choose one.
- Silence: where the law lists how citizenship is lost and acquiring another nationality is not
  among the ways, `acquiring` is `keeps`, citing that list; where it lists the conditions of
  naturalisation and giving up another nationality is not among them, `naturalising` is `false`,
  citing that list; and where neither list makes a person with two nationalities from birth choose,
  `fromBirth` is `true`, citing the list of ways to lose citizenship. A field on which the law has
  no list at all is `noRule`.
- Checklist: none.
- Left out of version 1: rules for nationals of the countries a law names, such as those of former
  colonies or of a union of states, and for any other class the law treats differently, which cells
  encode as exceptions; loss for other reasons, such as service in a foreign army; how long a
  person has to make a declaration or a choice; and deprivation of citizenship as a penalty.
-/

namespace OWL.Topics.Civic.Citizenship.Dual.V1

open OWL

/-- What happens to a citizen who becomes a citizen of another country of their own will. -/
inductive Keeping where
  /-- They stay citizens. -/
  | keeps
  /-- They lose citizenship unless they take a step the law offers to keep it, such as a
  declaration or a permission asked for in time. -/
  | losesUnless
  /-- They lose citizenship, with nothing they can do to keep it. -/
  | loses
  /-- The state may take their citizenship away, at its discretion. -/
  | mayBeDeprived
  deriving DecidableEq, Repr

/-- A consequence holds no blocker. -/
instance : HasBlockers Keeping := HasBlockers.plain Keeping

/-- Consequences mean the same when they are equal. -/
instance : Same Keeping := Same.byEq Keeping

/-- Whether a citizen may hold another nationality, in three cases. -/
structure Answer where
  /-- What happens to a citizen who becomes a citizen of another country of their own will. -/
  acquiring : Outcome Keeping
  /-- Whether a foreign national who is naturalised must give up their other nationality. -/
  naturalising : Outcome Bool
  /-- Whether a person with another nationality since birth may keep both as an adult. -/
  fromBirth : Outcome Bool
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.acquiring ++ blockersOf a.naturalising ++ blockersOf a.fromBirth⟩

/-- Two answers mean the same when each of their three outcomes does. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.acquiring b.acquiring && Same.same a.naturalising b.naturalising &&
    Same.same a.fromBirth b.fromBirth⟩

/-- The topic `civic.citizenship.dual`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.citizenship.dual"
    version := 1
    title := "Dual citizenship"
    question := "May a citizen hold another nationality?"
    silence := "Another nationality missing from the law's list of ways to lose citizenship is \
      keeps, citing the list; giving one up missing from the conditions of naturalisation is \
      false, citing them. No list at all is noRule for that part."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.Citizenship.Dual.V1
