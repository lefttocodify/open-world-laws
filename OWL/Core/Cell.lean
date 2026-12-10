import OWL.Core.Need
import OWL.Core.Rule

/-!
# Cells

A `Cell` is one jurisdiction's law on one topic, by date. It holds:

- the jurisdiction's id and the period its encoding `covers`;
- the answers it takes from other cells, `needs`;
- `Local`, the facts about the person or case that this jurisdiction's rule turns on, such as
  being an apprentice, and `fromStandard`, which puts the topic's standard question and the
  answers taken from other cells into those terms;
- the dated `versions` of its rule.

A cell carries two proofs, found by `decide +kernel`, which leaves the evaluation to Lean's kernel.
The versions follow one another day after day with no gap and no overlap, and together cover every
day the cell covers; a law amended every year for decades has dozens of versions, and the plain
`decide` exhausts the elaborator's recursion limit at a few hundred. The needs do not name the cell
itself and do not repeat, which compares strings.

`Cell.fire` answers in the cell's own terms and names the branch that fired; outside the dates
the cell covers it returns the `outside-coverage` branch with a gap blocker, and never
extrapolates. `Cell.answer` answers the comparable question for given standard facts.

A `Placed` cell has its needs filled on each date: this is how cells are composed. `Need.fill`
takes a placed cell's answer for the facts the need asks about, and only from a cell of the
jurisdiction the need names. Queries build placed cells from the registry of cells; a case can
give the answers it needs directly in the cell's `Local` facts.

What a later lint relies on: each cell's `Encoding.lean` defines `cell` as a literal structure
instance of `Cell` applied to its topic by full name, whose `jurisdiction` and `covers` match its
`cell.toml`, and whose `versions` is a literal list of rules.
-/

namespace OWL

/-- Whether the ids of a cell's needs are sound: none is the cell's own id, and none appears
twice. -/
def Cell.needsOk (self : String) : List String → Bool
  | [] => true
  | n :: rest => n != self && !rest.contains n && Cell.needsOk self rest

/-- What one cell provides: one jurisdiction's law on one topic, by date. -/
structure Cell (t : Topic) where
  /-- The jurisdiction's id, such as `"ZZ"` or `"ZZ/harbour"`. -/
  jurisdiction : String
  /-- The dates this encoding speaks for. -/
  covers : InForce
  /-- The answers this cell takes from other cells. -/
  needs : List Need := []
  /-- The facts this jurisdiction's rule turns on, beyond the standard question. -/
  Local : Type
  /-- The standard question and the answers taken from other cells, in local terms. -/
  fromStandard : t.Facts → Given needs → Local
  /-- The dated versions of the rule, in order. -/
  versions : List (Rule Local t.Answer)
  /-- The proof that the versions follow one another and cover every day the cell covers. -/
  timeline : InForce.chain covers (versions.map (·.inForce)) = true := by decide +kernel
  /-- The proof that the needs do not name this cell and do not repeat. -/
  distinct : Cell.needsOk (jurisdiction ++ ":" ++ t.id) (needs.map Need.cell) = true := by
    decide +kernel

namespace Cell

variable {t : Topic}

/-- The cell id, such as `ZZ:labor.minimum-wage`. -/
def id (c : Cell t) : String :=
  c.jurisdiction ++ ":" ++ t.id

/-- The version of the rule in force on a date, when the cell covers it. -/
def version? (c : Cell t) (d : Date) : Option (Rule c.Local t.Answer) :=
  if c.covers.contains d then c.versions.find? (·.inForce.contains d) else none

/-- The local rule on a date, with the branch that fired. Outside the dates the cell covers, it
is the `outside-coverage` branch with a gap blocker. -/
def fire (c : Cell t) (d : Date) (l : c.Local) : String × Outcome t.Answer :=
  match c.version? d with
  | some r => r.fire d l
  | none => ("outside-coverage", .undetermined [.gap "this encoding does not cover that date"])

/-- The comparable answer: the local rule applied to standard facts, with the answers taken from
other cells, which are missing unless given. -/
def answer (c : Cell t) (d : Date) (f : t.Facts)
    (g : Given c.needs := Given.missing c.needs) : Outcome t.Answer :=
  (c.fire d (c.fromStandard f g)).2

/-- The answer to the topic's standard question on a date, with the branch that fired. -/
def standard (c : Cell t) (d : Date)
    (g : Given c.needs := Given.missing c.needs) : String × Outcome t.Answer :=
  c.fire d (c.fromStandard t.standard g)

end Cell

/-- A cell with the answers it needs filled on each date. -/
structure Placed (t : Topic) where
  /-- The cell. -/
  cell : Cell t
  /-- The answers it takes from other cells, on each date. -/
  given : Date → Given cell.needs

namespace Placed

variable {t : Topic}

/-- A cell placed on its own: every answer it needs is missing. -/
def alone (c : Cell t) : Placed t :=
  { cell := c, given := fun _ => Given.missing c.needs }

/-- The answer to the topic's standard question on a date, with the branch that fired. -/
def standard (p : Placed t) (d : Date) : String × Outcome t.Answer :=
  p.cell.standard d (p.given d)

/-- The comparable answer for given standard facts on a date. -/
def answer (p : Placed t) (d : Date) (f : t.Facts) : Outcome t.Answer :=
  p.cell.answer d f (p.given d)

end Placed

/-- The answer a need takes from a placed cell on a date: its answer for the facts the need asks
about, when it is a cell of the jurisdiction the need names, and the missing fact otherwise. -/
def Need.fill (n : Need) (p : Placed n.topic) (d : Date) : Outcome n.topic.Answer :=
  if p.cell.jurisdiction == n.jurisdiction then p.answer d n.facts else n.missing

end OWL
