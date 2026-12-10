import OWL.Core.Cite

/-!
# What stands in the way of an answer

A `Blocker` names one specific thing that keeps an answer from being determined. An undetermined
outcome lists every one of them, so a reader sees all of them and never a bare "unknown".

- `human`: the text leaves the point to a person's judgment, in an open standard such as
  "reasonable". It cites the clause and names the standard in the text's own words.
- `fact`: the answer depends on a fact the question does not supply. A fact taken from another
  cell is named `cell:` followed by that cell's id, such as `cell:ZZ:labor.minimum-wage`.
- `gap`: written law exists but this encoding does not cover it.
- `outside`: the answer rests on law that is not written, which the project does not encode, and
  `Unwritten` says which kind. A cell that answers this way counts as finished.

What a later lint relies on: blockers in a cell are written as literal constructor applications,
with string literals for the standard, the note, the fact's name and the description of a gap.
-/

namespace OWL

/-- Law this project does not encode. -/
inductive Unwritten where
  /-- Rules made by courts in deciding cases. -/
  | caseLaw
  /-- Constitutional convention: a practice that binds without a written rule. -/
  | convention
  /-- Custom, including customary law. -/
  | custom
  /-- Religious law. -/
  | religious
  deriving DecidableEq, Repr

/-- What stands between a question and its answer. -/
inductive Blocker where
  /-- The text leaves the point to a person's judgment: `cite` is the clause, `standard` the open
  standard in the text's own words, such as "reasonable", and `note` what a person would have to
  decide. -/
  | human (cite : Cite) (standard : String) (note : String)
  /-- The answer depends on a fact the question does not supply. -/
  | fact (name : String)
  /-- Written law exists, but this encoding does not cover it. -/
  | gap (what : String)
  /-- The answer rests on law that is not written, of the kind given. -/
  | outside (kind : Unwritten) (what : String)
  deriving DecidableEq, Repr

namespace Blocker

/-- Whether the blocker leaves the answer unfinished: written law that is not encoded yet, or a
fact the question does not supply. A human or outside blocker is a finished answer. -/
def isOpen : Blocker → Bool
  | .gap _ => true
  | .fact _ => true
  | .human .. => false
  | .outside .. => false

/-- Whether the blocker leaves a point to a person's judgment. -/
def isHuman : Blocker → Bool
  | .human .. => true
  | _ => false

/-- Whether two blockers say the same kind of thing: both human, both gaps, facts with the same
name, or unwritten law of the same kind. Wording and citations are not compared. -/
def sameKind : Blocker → Blocker → Bool
  | .human .., .human .. => true
  | .fact a, .fact b => a == b
  | .gap _, .gap _ => true
  | .outside k _, .outside k' _ => k == k'
  | _, _ => false

end Blocker

end OWL
