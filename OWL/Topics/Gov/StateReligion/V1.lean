import OWL.Core

/-!
# State religion, version 1

The topic `gov.state-religion`.

- Question: does the state have an official religion, and must the holder of any public office
  profess a religion?
- Standard facts: none, `NoFacts`.
- Answer: two outcomes. `religion` is the official or established religion, as the text names it,
  or `none` where the text says the state has none or is secular. `tests` lists the public
  offices whose holder must profess a religion or belong to a church, each with the belief as the
  text names it; it is empty where a text forbids such a requirement, and compares as a set.
- Silence: where no text says whether the state has an official religion, `religion` is `noRule`.
  Where no text requires a belief for an office and none forbids it, `tests` is `noRule`. A
  requirement that rests on convention, as where an office goes to one confession by an unwritten
  pact, is undetermined with an `outside` blocker; one that rests on religious law is undetermined
  with an `outside` blocker of that kind.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose constitution forbids an
establishment of religion and any religious test for office answers `none` and an empty list. A
parliamentary monarchy with an established church whose monarch must be in communion with it
answers with that church and a test for the head of state. A one-party state whose constitution
separates religion from the state answers `none`, and `noRule` for tests where no text speaks to
them. A federation whose constitution names a religion of the federation and lets others be
practised in peace answers with that religion. A republic whose presidency goes to one confession
by an unwritten pact answers with an `outside` blocker of convention for tests.

Left out of version 1: the funding of religions and the state's agreements with them; religious
courts and personal law; a religion named as a source of law; and oaths of office sworn on a
religious text.
-/

namespace OWL.Topics.Gov.StateReligion.V1

open OWL

/-- A public office whose holder must profess a belief. -/
structure Test where
  /-- The office. -/
  office : Actor
  /-- The belief, as the text names it. -/
  belief : String
  deriving DecidableEq, Repr

/-- A test holds no blocker. -/
instance : HasBlockers Test := HasBlockers.plain Test

/-- Tests mean the same when they are equal. -/
instance : Same Test := Same.byEq Test

/-- The official religion, and the offices that require a belief. -/
structure Answer where
  /-- The official or established religion, as the text names it; `none` where there is none. -/
  religion : Outcome (Option String)
  /-- The offices whose holder must profess a belief. -/
  tests : Outcome (List Test)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.religion ++ blockersOf a.tests⟩

/-- Two answers mean the same when their religions do and the same offices require the same
beliefs, in any order. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.religion b.religion && Same.outcomesBy Same.sets a.tests b.tests⟩

/-- The topic `gov.state-religion`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.state-religion"
    version := 1
    title := "State religion"
    question := "Does the state have an official religion, and must the holder of any public \
      office profess a religion?"
    silence := "No text on an official religion is noRule for the religion. No text that requires \
      or forbids a belief for an office is noRule for the tests."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.StateReligion.V1
