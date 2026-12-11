import OWL.Core

/-!
# Judicial review, version 1

The topic `gov.powers.judicial-review`.

- Question: can a court strike down a law as unconstitutional, and who may ask it to?
- Standard facts: none, `NoFacts`. The law is a statute of this tier's legislature, reviewed for
  its conformity with this tier's constitution.
- Answer: three outcomes. `courts` lists each court that may review a law, with what its ruling
  does: `annul` strikes the law down for everyone, `disapply` sets it aside in the case before the
  court, and `declare` declares it contrary to the constitution without touching its force. The
  courts compare as a set. `before` lists who may bring a law before a court before it comes into
  force, as Core's `Mover`s: an actor, such as the `courts` that refer a question from a case or a
  `person` who brings a complaint, or a count of a body's members. They compare as a set. `after`
  lists who may challenge a law in force as Core's `OpenList` of `Mover`s, since a text may name
  some and leave the others to a law on the court: the movers the text names, and the rest as an
  outcome of its own, the empty list where the text names every mover.
- Silence: where the text forbids the courts to review laws, `courts` is the empty list, citing
  it, and `before` and `after` are `notApplicable`. Where review rests on the courts' own case law
  and not on a text, `courts` is undetermined with an `outside` blocker of case law. Where the text
  gives the review of laws to a body that is not a court, such as a committee of the legislature,
  the whole answer is `notApplicable`, citing that text. Where the text says nothing on who may
  bring a law before a court in one of the two times, that part is `noRule`. Where it leaves the
  others who may challenge a law in force to a text the mirror lacks, the rest of `after` is a
  gap, and the movers it names stand.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose courts review laws by their own
case law, in the cases before them, answers with an `outside` blocker for `courts`. A
parliamentary monarchy whose constitutional court annuls laws, on a challenge by the head of
government, fifty members of either chamber or a regional government, and on a question from a
court, answers with one court and counts of members among the movers. A one-party state whose
standing committee of the national congress supervises the constitution answers `notApplicable`.
A federation whose constitutional court annuls laws, on the challenge of the federal or a state
government or a quarter of the lower chamber's members, and on a person's complaint, answers with
`person` among the movers after a law is in force.

Left out of version 1: the review of regulations, treaties and amendments to the constitution;
review against international law; time limits for bringing a challenge; when a ruling takes
effect; and the condition a text puts on a mover's standing, such as that the law may affect a
region's own powers, or that a court must apply the law in the case before it. A mover whose
standing has such a condition is named like any other, and the cell's notes give the condition:
it is a judgment in each case, not a point that the answer leaves open.
-/

namespace OWL.Topics.Gov.Powers.JudicialReview.V1

open OWL

/-- What a court's ruling does to a law it finds contrary to the constitution. -/
inductive Remedy where
  /-- It strikes the law down for everyone. -/
  | annul
  /-- It sets the law aside in the case before the court. -/
  | disapply
  /-- It declares the law contrary to the constitution, without touching its force. -/
  | declare
  deriving DecidableEq, Repr

/-- A court that may review laws, and what its ruling does. -/
structure Review where
  /-- The court. -/
  court : Actor
  /-- What its ruling does. -/
  remedy : Remedy
  deriving DecidableEq, Repr

/-- A review holds no blocker. -/
instance : HasBlockers Review := HasBlockers.plain Review
/-- Reviews mean the same when they are equal. -/
instance : Same Review := Same.byEq Review

/-- Which courts may strike down a law, and who may bring one before them. -/
structure Answer where
  /-- The courts that may review a law, each with what its ruling does. -/
  courts : Outcome (List Review)
  /-- Who may bring a law before a court before it comes into force. -/
  before : Outcome (List Mover)
  /-- Who may challenge a law in force: the movers the text names, and the rest. -/
  after : Outcome (OpenList Mover)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.courts ++ blockersOf a.before ++ blockersOf a.after⟩

/-- Two answers mean the same when their three outcomes do: the courts and the movers before a
law is in force in any order, and the movers after it as open lists. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.outcomesBy Same.sets a.courts b.courts && Same.outcomesBy Same.sets a.before b.before &&
      Same.same a.after b.after⟩

/-- The topic `gov.powers.judicial-review`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.powers.judicial-review"
    version := 1
    title := "Judicial review"
    question := "Can a court strike down a law as unconstitutional, and who may ask it to?"
    silence := "A text that forbids review is an empty list of courts. Review that rests on case \
      law is an outside blocker. Nothing on who may ask, before or after a law is in force, is \
      noRule for that part."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Powers.JudicialReview.V1
