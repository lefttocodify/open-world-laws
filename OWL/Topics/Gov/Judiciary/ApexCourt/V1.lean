import OWL.Core

/-!
# Apex court, version 1

The topic `gov.judiciary.apex-court`.

- Question: how are the judges of the highest court appointed, and for how long?
- Standard facts: none, `NoFacts`. The court is the constitutional court where one sits apart
  from the highest ordinary court, since it is the court that reviews laws, and the highest court
  otherwise. Its judges are the members of its bench.
- Answer: `routes`, the ways the bench is filled. Each route gives how many seats it fills, as an
  outcome of a `Size`, and Core's `Appointment` for those seats: who may put a name forward, who
  appoints, who must confirm, the tenure, and the ways to remove a judge. A bench filled one way
  has one route, and the routes compare as a set. A seat filled directly as the court's
  president, as a chief justice nominated to that seat, is a route of its own; a president chosen
  from among the judges already on the bench is not.
- Silence: where the place has no courts of its own, as a city whose cases go to the national
  courts, the whole answer is `notApplicable`, citing the text that gives judicial power to the
  courts of another tier. Where the number of seats a route fills is not written, its `seats` is
  `noRule`. Where the text says nothing on removal, `remove` is `noRule`; an empty list says that
  the text rules removal out. Where the appointment rests on convention, the outcome is
  undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president nominates judges for
life and whose senate confirms them has one route, with a confirmation and a tenure that sets
nothing. A parliamentary monarchy whose monarch appoints on the proposal of an independent
commission, to a retirement age, has one route with that commission as the only mover. A one-party
state whose national congress elects the court's president and whose standing committee appoints
the other judges, for the congress's term and with no fixed number, has two routes, the second
with `seats` as `noRule` and a tenure that ends with the congress. A federation whose two chambers
each elect half the judges, by two thirds, has two routes of equal size.

Left out of version 1: how a president chosen from among the judges is chosen; substitute and
acting judges; the qualifications a candidate needs, beyond who may put a name forward; the
court's panels and chambers; and courts above the state, such as a regional court of human
rights.
-/

namespace OWL.Topics.Gov.Judiciary.ApexCourt.V1

open OWL

/-- How the bench of the highest court is filled. -/
structure Answer where
  /-- The ways the bench is filled, each with its seats and its appointment. -/
  routes : Outcome (List Route)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its routes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.routes⟩

/-- Two answers mean the same when their routes do, in any order. -/
instance : Same Answer := ⟨fun a b => Same.outcomesBy Same.sets a.routes b.routes⟩

/-- The tenure of a judge of the court, for a law that gives another office the same term, as a
chief prosecutor may serve the term of a judge of the apex court: the term of the first route,
when every route's term means the same. Where the routes give different terms, or none, the law
that refers to them does not say which it means, and the answer is a gap. The routes' own outcome
is kept whole when it is not determined. -/
def Answer.tenure (a : Answer) : Outcome Tenure :=
  a.routes.bind fun routes =>
    match routes with
    | [] => .undetermined [.gap "the court has no route to take a judge's term from"]
    | first :: rest =>
      if rest.all (fun r => Same.same r.appointment.term first.appointment.term) then
        first.appointment.term
      else .undetermined [.gap "the routes to the court give different terms"]

/-- The topic `gov.judiciary.apex-court`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.judiciary.apex-court"
    version := 1
    title := "Apex court"
    question := "How are the judges of the highest court appointed, and for how long?"
    silence := "No courts of the place's own is notApplicable. A number of seats not written is \
      noRule for that route, and so is removal the text says nothing on."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Judiciary.ApexCourt.V1
