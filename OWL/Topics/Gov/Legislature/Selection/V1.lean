import OWL.Core

/-!
# Selection of the legislature, version 1

The topic `gov.legislature.selection`.

- Question: how are the members of each chamber of the legislature chosen?
- Standard facts: none, `NoFacts`. The chambers are those of `gov.legislature.structure`: the
  lower or only chamber, and the upper chamber where there is one.
- Answer: two outcomes, `lower` and `upper`, each a list of `Seats`: a number of seats, as an
  outcome of Core's `Size`, and how they are filled, as Core's `Selection`: by the voters, by a
  body, by appointment, by birth, or by holding another office. A chamber whose seats are all
  filled one way has one entry. The entries compare as a set.
- Silence: where this tier has no legislature, the whole answer is `notApplicable`, citing the
  text that sets up what holds the legislative power instead. Where the legislature has one
  chamber, `upper` is `notApplicable`, citing the text that says so. Where no text says how a
  chamber's members are chosen, that chamber is `noRule`, and where no text fixes how many seats
  are filled one way, those seats are `noRule`.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose two chambers are both elected
by the voters answers with one entry each, `direct`. A parliamentary monarchy whose upper
chamber has members appointed by the head of state in no fixed number, 92 hereditary members and
26 bishops who sit by right of their office answers with three entries, `appointed`,
`hereditary` and `exOfficio`. A one-party state whose national congress is elected by the
congresses of the provinces answers `indirect` for its single chamber. A federation whose upper
chamber is appointed by the regional governments answers `appointed .regions`.

Left out of version 1: the electoral system, which `gov.elections.electoral-system` asks about
for the lower chamber; seats reserved for a group, which a topic on the group asks about; and
how an appointed member is chosen in detail.
-/

namespace OWL.Topics.Gov.Legislature.Selection.V1

open OWL

/-- Seats in a chamber filled one way. -/
structure Seats where
  /-- How many seats are filled this way. -/
  seats : Outcome Size
  /-- How they are filled. -/
  selection : Selection
  deriving DecidableEq, Repr

/-- The blockers of seats are those of their number. -/
instance : HasBlockers Seats := ⟨fun s => blockersOf s.seats⟩

/-- Seats mean the same when their numbers do and they are filled the same way. -/
instance : Same Seats :=
  ⟨fun a b => Same.same a.seats b.seats && Same.same a.selection b.selection⟩

/-- How the members of each chamber are chosen. -/
structure Answer where
  /-- The seats of the lower or only chamber, by how they are filled. -/
  lower : Outcome (List Seats)
  /-- The seats of the upper chamber, where there is one. -/
  upper : Outcome (List Seats)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two chambers. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.lower ++ blockersOf a.upper⟩

/-- Two answers mean the same when each chamber's seats do, in any order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.outcomesBy Same.sets a.lower b.lower && Same.outcomesBy Same.sets a.upper b.upper⟩

/-- The topic `gov.legislature.selection`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.legislature.selection"
    version := 1
    title := "Selection of the legislature"
    question := "How are the members of each chamber of the legislature chosen?"
    silence := "No legislature is notApplicable, and a single chamber makes the upper chamber \
      notApplicable. No text on how a chamber's members are chosen is noRule for that chamber."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Legislature.Selection.V1
