/-!
# Types whose values can be listed

`Listed` gives the full list of a type's values, with proofs that the list is complete and has no
repeats. A topic's narrowing checklist is such a type, so tools and the export can walk every kind
on it in order, and a cell's account of the checklist can be printed kind by kind.

For an enumeration, `decide` proves both: `complete := by intro k; cases k <;> decide` and
`distinct := by decide`.

What a later lint relies on: a `Listed` instance is in a topic module, never in a cell, and its
list names every constructor once, in the order the type declares them.
-/

namespace OWL

/-- A type whose values can all be listed, in order and without repeats. -/
class Listed (α : Type) where
  /-- Every value, in order. -/
  all : List α
  /-- The proof that every value is in the list. -/
  complete : ∀ a : α, a ∈ all
  /-- The proof that no value is listed twice. -/
  distinct : all.Nodup

end OWL
