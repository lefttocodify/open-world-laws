import OWL.Core.Gaps
import OWL.Core.Ident
import OWL.Core.Same

/-!
# Topics

A `Topic` fixes one legal question so that every jurisdiction answers it the same way: its id and
version, a title, the standard question in words, what silence in the law means for it, the type
of its standard facts with the standard value, and the type of its answer.

- The standard facts are the inputs of the standard question, such as the age of an adult worker.
  A topic whose standard question needs none uses `NoFacts`.
- Each field of an answer is its own `Outcome` where it can be settled on its own, so one unread
  clause leaves one field undetermined instead of sinking the answer.
- `silence` says what a cell answers where the law says nothing: a determined value, `noRule`,
  or something that depends on the field.
- A topic whose headline can be narrowed by other laws answers with `Narrowed`, and its checklist
  of kinds is a `Listed` type in the topic's module.

A topic brings instances of `HasBlockers` and `Same` for its answer type, so any answer can be
asked for its gaps and compared by meaning. It carries a proof, found by `decide +kernel`, that its
id is a topic id, its version is at least 1, and its title, question and statement of silence are
written. The kernel evaluates the check, so long strings do not exhaust the elaborator's
recursion limit.

Topics are declared with `abbrev`. A `def` hides the answer type behind the topic's name, and
then the instances a case needs for that type are not found.

What a later lint relies on: a topic is a literal structure instance in the module
`OWL.Topics.<Domain>.<Subject>[.<Aspect>].V<version>`, with string literals for its id, title,
question and statement of silence, and a numeral for its version.
-/

namespace OWL

/-- The standard facts of a topic whose standard question needs none. -/
structure NoFacts where
  deriving DecidableEq, Repr

/-- Whether a topic's declared fields are sound: an id, a version from 1, and a title, question
and statement of silence that are written. -/
def Topic.valid (id : String) (version : Nat) (title question silence : String) : Bool :=
  Ident.topicId id && 1 ≤ version && title != "" && question != "" && silence != ""

/-- A topic fixes the standard question and the shape of the answer. -/
structure Topic where
  /-- The topic id, such as `labor.minimum-wage`. -/
  id : String
  /-- The version of the topic's definition, from 1. -/
  version : Nat
  /-- A short title, such as "Minimum wage". -/
  title : String
  /-- The standard question in words. -/
  question : String
  /-- What a cell answers where the law says nothing. -/
  silence : String
  /-- The type of the standard question's inputs. -/
  Facts : Type
  /-- The standard question's inputs. -/
  standard : Facts
  /-- The type of the answer. -/
  Answer : Type
  /-- How to find the blockers in an answer. -/
  [blockers : HasBlockers Answer]
  /-- How to compare two answers by meaning. -/
  [same : Same Answer]
  /-- The proof that the declared fields are sound. -/
  ok : Topic.valid id version title question silence = true := by decide +kernel

/-- Any topic's answer can be asked for its blockers. -/
instance (t : Topic) : HasBlockers t.Answer := t.blockers
/-- Any topic's answers can be compared by meaning. -/
instance (t : Topic) : Same t.Answer := t.same

end OWL
