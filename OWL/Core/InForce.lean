import OWL.Core.Date

/-!
# Periods in force

An `InForce` is a period of days: from its start, and until its stop when one is set, both days
included. Each dated version of a rule has one, each interaction record has one, and a cell's
`covers` is one: the days its encoding speaks for. A start in the future is allowed, for law that
is enacted but not yet in force.

Its last field is a proof that the stop is not before the start, so a reversed period does not
type-check.

`InForce.chain` is the check a cell's dated versions must pass: in order, each starting the day
after the one before stops, together covering every day the cell covers. A cell whose versions
leave a day out, or overlap, does not compile.

What a later lint relies on: periods in a cell are literal structure instances whose dates are
literals, so a tool reads coverage and in-force periods without running the cell.
-/

namespace OWL

/-- Whether a period from `start`, until `stop` when one is set, has its stop on or after its
start. -/
def InForce.valid (start : Date) (stop : Option Date) : Bool :=
  match stop with
  | none => true
  | some last => start.le last

/-- A period of days, from `start` and until `stop` when one is set, both days included. -/
structure InForce where
  /-- The first day. -/
  start : Date
  /-- The last day, or `none` when no end is set. -/
  stop : Option Date := none
  /-- The proof that the stop is not before the start. -/
  ok : InForce.valid start stop = true := by decide
  deriving DecidableEq, Repr

namespace InForce

/-- Whether the period includes the day `d`. -/
def contains (i : InForce) (d : Date) : Bool :=
  i.start.le d && (match i.stop with | none => true | some last => d.le last)

/-- Whether the periods `rest` follow `last` day after day, with no gap and no overlap, and reach
the last day of `covers`. -/
def continues (covers last : InForce) : List InForce → Bool
  | [] =>
    match last.stop, covers.stop with
    | none, _ => true
    | some _, none => false
    | some reached, some needed => needed.le reached
  | next :: rest =>
    (match last.stop with
     | none => false
     | some reached => next.start.follows reached) &&
    continues covers next rest

/-- Whether `periods`, in order, follow one another with no gap and no overlap and together
include every day of `covers`. The dated versions of a cell's rule must pass this check. -/
def chain (covers : InForce) : List InForce → Bool
  | [] => false
  | first :: rest => first.start.le covers.start && continues covers first rest

end InForce

end OWL
