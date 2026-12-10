import OWL.Core.Topic

/-!
# Facts taken from other cells

Cells never import each other. When a rule points at the answer of another cell, as a city's
apprentice rate that is defined as the national minimum wage, the cell declares a `Need`: the
jurisdiction and topic of the cell whose answer it takes, and the facts it asks about. What it
receives is that cell's answer to its topic's question for those facts, as an `Outcome` of that
topic's answer type. The facts are the topic's standard facts unless the need names others, as a
rule that refers to the minimum wage of a worker younger than the standard one would.

A cell takes one answer from each other cell: the cell's needs name each cell once.

`Given needs` is the typed table of facts: one outcome per need, in the order declared, each with
the answer type of its own topic. A cell reads it in `fromStandard`. Until the needed cell exists
or is placed beside it, each entry is the fact blocker `cell:<id>`, so the answer shows exactly
what is missing.

A need is declared with `abbrev`, as a topic is, so that instance search sees through it to the
answer type it carries; with `def`, a statement about the answer a need receives cannot find the
instances of that type.

What a later lint relies on: a cell's `needs` is a literal list of needs, each a `Need` structure
instance with a string literal for its jurisdiction and a topic named by its full name, written
inline or declared with `abbrev`. A need that asks about facts of its own gives `facts` as a
literal instance of the needed topic's `Facts`. The `cell.toml` file lists the same needs, in the
same order, as `cell:<id>` strings, and CI fails when needs form a cycle.
-/

namespace OWL

/-- An answer that a cell takes from another cell: that cell's answer to its topic's question, for
the standard facts or for facts the need names. -/
structure Need where
  /-- The jurisdiction of the cell whose answer is taken, such as `"ZZ"`. -/
  jurisdiction : String
  /-- Its topic, at the version whose answer type the taking cell reads. -/
  topic : Topic
  /-- The facts the question is asked for: the topic's standard facts unless the need names
  others. -/
  facts : topic.Facts := topic.standard

namespace Need

/-- The id of the cell whose answer is taken, such as `ZZ:labor.minimum-wage`. -/
def cell (n : Need) : String :=
  n.jurisdiction ++ ":" ++ n.topic.id

/-- The name of the fact: `cell:` and the cell id. -/
def fact (n : Need) : String :=
  "cell:" ++ n.cell

/-- The answer while the needed cell is not supplied: the fact blocker naming it. -/
def missing (n : Need) : Outcome n.topic.Answer :=
  .undetermined [.fact n.fact]

end Need

/-- The typed table of facts: one outcome for each need, in order. -/
def Given : List Need → Type
  | [] => Unit
  | n :: ns => Outcome n.topic.Answer × Given ns

/-- The table with every entry missing. -/
def Given.missing : (ns : List Need) → Given ns
  | [] => ()
  | n :: ns => (n.missing, Given.missing ns)

end OWL
