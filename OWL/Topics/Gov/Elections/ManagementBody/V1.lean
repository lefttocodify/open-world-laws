import OWL.Core

/-!
# Election management body, version 1

The topic `gov.elections.management-body`.

- Question: who runs elections, and who appoints them?
- Standard facts: none, `NoFacts`. The elections are the general elections to the lower or only
  chamber of this tier's legislature. The body that runs them is the one that organises the vote
  and declares the result; where several share the work, as where one body organises and another
  supervises, it is the one that organises.
- Answer: two outcomes. `body` is the actor that runs the elections: `electionBody` for a body set
  up for it, a `minister` or the `cabinet` where the government runs them, the `courts` where a
  court or a judicial body does, or the `regions` where each tier below runs its own part. `routes`
  gives the ways the members of an election body are chosen, each with its seats, as an outcome
  of a `Size`, and Core's `Appointment` for those seats; the routes compare as a set.
- Silence: where no text says who runs the elections, `body` is `noRule`. Where no body is set up
  for elections, as where a ministry runs them, `routes` is `notApplicable`, citing the text that
  gives the elections to the government; a minister's own appointment belongs to no topic of
  these. Where the tier holds no elections of its own, the whole answer is `notApplicable`.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose election commission has members
nominated by the president and confirmed by the senate answers with one route and a
confirmation. A parliamentary monarchy whose central electoral board has judges of the supreme
court drawn by lot and professors proposed by the parties in the lower chamber answers with two
routes, the first with a `lot` step and a nomination that is not applicable. A one-party state
whose elections are directed by the standing committee of the people's congress answers with that
committee as the body. A federation whose states run the federal elections answers with the
`regions`.

Left out of version 1: the body's powers and budget; the bodies that run regional and local
elections; rules on the balance of parties among the members; the body's staff; and the courts
that hear electoral disputes.
-/

namespace OWL.Topics.Gov.Elections.ManagementBody.V1

open OWL

/-- Who runs the elections, and how its members are chosen. -/
structure Answer where
  /-- The actor that runs the general elections to the legislature. -/
  body : Outcome Actor
  /-- The ways the members of the election body are chosen, each with its seats and its
  appointment. -/
  routes : Outcome (List Route)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.body ++ blockersOf a.routes⟩

/-- Two answers mean the same when the bodies do and the routes do, in any order. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.body b.body && Same.outcomesBy Same.sets a.routes b.routes⟩

/-- The topic `gov.elections.management-body`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.elections.management-body"
    version := 1
    title := "Election management body"
    question := "Who runs elections, and who appoints them?"
    silence := "No text on who runs elections is noRule. No body set up for elections, as where a \
      ministry runs them, is notApplicable for its members."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Elections.ManagementBody.V1
