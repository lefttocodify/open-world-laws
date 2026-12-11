import Lean

/-!
# What the lint finds, and where

The lint reads Lean files as syntax. This file holds what every part of it shares: the place of a
finding in a file, a problem the lint found there, and the role a file plays, which decides the
rules it is held to.

Places count lines and columns from 1, as an editor shows them. Paths are written from the root of
the tree the lint reads, with `/` between folders, so a report reads the same on every machine.
-/

namespace OWL.Audit.Lint

open Lean

/-- A place in a file: its path from the root of the tree, and a line and column from 1. A place
with line 0 is the whole file. -/
structure Place where
  /-- The file's path from the root, such as `OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean`. -/
  file : String
  /-- The line, from 1; 0 for the whole file. -/
  line : Nat := 0
  /-- The column, from 1; 0 for the whole file or line. -/
  column : Nat := 0
deriving Inhabited, BEq, Repr

/-- The place written as editors and compilers write it: `file:line:column`. -/
def Place.shown (p : Place) : String :=
  if p.line == 0 then p.file else s!"{p.file}:{p.line}:{p.column}"

/-- A rule the lint found broken. -/
structure Problem where
  /-- Where it is. -/
  place : Place
  /-- The rule broken, one word from the list in `docs/lint.md`, such as `command` or `import`. -/
  rule : String
  /-- What is wrong, in a sentence a contributor can act on. -/
  message : String
deriving Inhabited, Repr

/-- The problem as one line: place, rule and message. -/
def Problem.shown (p : Problem) : String :=
  s!"{p.place.shown}: [{p.rule}] {p.message}"

/-- What a file is, which decides the rules the lint holds it to. -/
inductive Role where
  /-- A cell's `Local.lean`: the facts its rule turns on. -/
  | dimensions
  /-- A cell's `Encoding.lean`: its rule and its `cell`. -/
  | encoding
  /-- A cell's `Cases.lean`: worked examples, each a theorem. -/
  | cases
  /-- `Cases.lean` in a folder under a cell's `reviews/`: a reviewer's blind cases. -/
  | review
  /-- A jurisdiction's `Interactions.lean`. -/
  | interactions
  /-- A file of Core or of a topic, which maintainers write and a person merges. -/
  | library
  /-- A file under `OWL/Queries/`, which a person merges. -/
  | query
deriving Inhabited, BEq, Repr

/-- The role as the report writes it. -/
def Role.label : Role → String
  | .dimensions => "local"
  | .encoding => "encoding"
  | .cases => "cases"
  | .review => "review-cases"
  | .interactions => "interactions"
  | .library => "library"
  | .query => "query"

/-- The role as a message names it. -/
def Role.described : Role → String
  | .dimensions => "a cell's Local.lean"
  | .encoding => "a cell's Encoding.lean"
  | .cases => "a cell's Cases.lean"
  | .review => "a review's Cases.lean"
  | .interactions => "Interactions.lean"
  | .library => "Core or a topic"
  | .query => "a query"

/-- Whether files of this role belong to a cell, and so are held to the cell rules. -/
def Role.inCell : Role → Bool
  | .dimensions | .encoding | .cases | .review => true
  | _ => false

/-- Whether files of this role are held to the strict rules: every command, term form, tactic and
name from an allowlist. Core, topics and queries are held only to the rules that keep their syntax
and their build safe. -/
def Role.strict : Role → Bool
  | .library | .query => false
  | _ => true

/-- The place of a piece of syntax in a file, from the file's text. -/
def placeOf (file : String) (text : FileMap) (stx : Syntax) : Place :=
  match stx.getPos? (canonicalOnly := false) with
  | some pos =>
    let p := text.toPosition pos
    { file, line := p.line, column := p.column + 1 }
  | none => { file }

/-- The place just after the last character of a piece of syntax, from the file's text: where a
span that ends with it stops. -/
def placeAfter (file : String) (text : FileMap) (stx : Syntax) : Place :=
  match stx.getTailPos? (canonicalOnly := false) with
  | some pos =>
    let p := text.toPosition pos
    { file, line := p.line, column := p.column + 1 }
  | none => { file }

/-- The first token of a piece of syntax, such as `#eval` or `set_option`, to name it in a
message. -/
partial def firstAtom : Syntax → Option String
  | .atom _ v => some v
  | .ident _ _ n _ => some n.toString
  | .node _ _ args => args.findSome? firstAtom
  | .missing => none

/-- The last component of a syntax kind, such as `structInst` for `Lean.Parser.Term.structInst`. -/
def kindWord (k : SyntaxNodeKind) : String :=
  match k with
  | .str _ s => s
  | _ => k.toString

end OWL.Audit.Lint
