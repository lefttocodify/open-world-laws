import OWL.Core

/-!
# Structure of the legislature, version 1

The topic `gov.legislature.structure`.

- Question: how many chambers does the legislature have, how many seats does each have, and how
  long do their members serve?
- Standard facts: none, `NoFacts`. The legislature is this tier's legislature as a whole. Where it
  has one chamber, that chamber is the lower; where it has two, the lower is the one whose seats
  are shared out by population, and the upper is the other, which often speaks for the regions or
  is appointed.
- Answer: two parts. `lower` is the lower or only chamber, and `upper` the second chamber, as an
  outcome. A `Chamber` has two outcomes: `seats`, how many members it has, as Core's `Size`, and
  `term`, how long a member serves, as Core's `Tenure`.
- Silence: where this tier has no legislature, the whole answer is `notApplicable`, citing the
  text that sets up what holds the legislative power instead. Where the legislature has one
  chamber, `upper` is `notApplicable`, citing the text that says so. Where no text fixes the
  number of seats, `seats` is `noRule`. A member who serves for life has a tenure with no term.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose lower chamber has 435 members
elected for two years and whose upper chamber has 100 elected for six answers with two chambers,
each with an exact size and a term. A parliamentary monarchy whose lower chamber has 650 members
elected for at most five years, and whose upper chamber's members are appointed for life with no
fixed number, answers `noRule` for the upper chamber's seats and a tenure with no term. A
one-party state whose single national congress has at most 3,000 deputies elected for five years
answers with `atMost` and a `notApplicable` upper chamber. A federation whose upper chamber is
made up of members of the regional governments, who sit as long as they belong to them, answers
with a tenure that ends with the regions.

Left out of version 1: the presiding officers; how seats are shared out among regions or
districts; the staggered renewal of an upper chamber; legislatures of three chambers or more; and
the members who sit by right of another office, which `gov.legislature.selection` asks about.
-/

namespace OWL.Topics.Gov.Legislature.Structure.V1

open OWL

/-- One chamber: its seats, and how long a member serves. -/
structure Chamber where
  /-- How many members the chamber has. -/
  seats : Outcome Size
  /-- How long a member serves. -/
  term : Outcome Tenure
  deriving DecidableEq, Repr

/-- The blockers of a chamber are those of its two outcomes. -/
instance : HasBlockers Chamber := ⟨fun c => blockersOf c.seats ++ blockersOf c.term⟩

/-- Two chambers mean the same when their seats and their terms do. -/
instance : Same Chamber := ⟨fun a b => Same.same a.seats b.seats && Same.same a.term b.term⟩

/-- The chambers of the legislature. -/
structure Answer where
  /-- The lower or only chamber. -/
  lower : Chamber
  /-- The upper chamber, where there is one. -/
  upper : Outcome Chamber
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two chambers. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.lower ++ blockersOf a.upper⟩

/-- Two answers mean the same when their chambers do. -/
instance : Same Answer := ⟨fun a b => Same.same a.lower b.lower && Same.same a.upper b.upper⟩

/-- The topic `gov.legislature.structure`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.legislature.structure"
    version := 1
    title := "Structure of the legislature"
    question := "How many chambers does the legislature have, how many seats does each have, and \
      how long do their members serve?"
    silence := "No legislature is notApplicable, and a single chamber makes the upper chamber \
      notApplicable. No number of seats fixed is noRule for the seats."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Legislature.Structure.V1
