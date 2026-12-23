import OWL.Audit.Lint.Basic

/-!
# The lint's tables

Everything the lint allows is listed here, and nothing else is allowed. A form that is not in a
table is rejected wherever it appears, with the file, line and rule. To allow a new form, add it to
its table; no other part of the lint lists forms.

The tables:

- **Declarations** a file of each role may make.
- **Term forms**: the syntax kinds a cell's terms may be built from, and the tokens they may use.
- **Names**: the few names from Lean's own library that a cell may use, beside its own and Core's.
- **Classes** a cell's `Local` types may derive.
- **Library rules**: the commands, modifiers, attributes and tactics Core, topics and queries may
  use, and the terms they may not, which keep their syntax and their build safe.
- **Literal forms**: the structures a cell writes out field by field, such as a citation or a date,
  with the fields each needs and those that must be literals. The report reads cells through this
  table, so a new Core structure that the report should see is one line here.
- **Outcomes**: the constructors of `Outcome`, `Accounted` and `Blocker` that carry citations, and
  where their arguments are.
-/

namespace OWL.Audit.Lint

open Lean

/-! ## Declarations -/

/-- The declarations a file of each strict role may make, by syntax kind, with the keyword a
message names. -/
def declarationsFor : Role → List (SyntaxNodeKind × String)
  | .dimensions =>
    [(``Lean.Parser.Command.structure, "structure"), (``Lean.Parser.Command.inductive, "inductive")]
  | .encoding | .interactions =>
    [(``Lean.Parser.Command.definition, "def"), (``Lean.Parser.Command.abbrev, "abbrev")]
  | .cases | .review =>
    [(``Lean.Parser.Command.definition, "def"), (``Lean.Parser.Command.abbrev, "abbrev"),
     (``Lean.Parser.Command.theorem, "theorem")]
  | .library | .query =>
    [(``Lean.Parser.Command.definition, "def"), (``Lean.Parser.Command.abbrev, "abbrev"),
     (``Lean.Parser.Command.theorem, "theorem"), (``Lean.Parser.Command.structure, "structure"),
     (``Lean.Parser.Command.inductive, "inductive"), (``Lean.Parser.Command.instance, "instance")]

/-- The keyword of each kind of declaration, to name one that is not allowed. -/
def declarationWords : List (SyntaxNodeKind × String) :=
  [(``Lean.Parser.Command.definition, "def"), (``Lean.Parser.Command.abbrev, "abbrev"),
   (``Lean.Parser.Command.theorem, "theorem"), (``Lean.Parser.Command.structure, "structure"),
   (``Lean.Parser.Command.inductive, "inductive"), (``Lean.Parser.Command.instance, "instance"),
   (``Lean.Parser.Command.axiom, "axiom"), (``Lean.Parser.Command.opaque, "opaque"),
   (``Lean.Parser.Command.example, "example"), (``Lean.Parser.Command.classInductive,
   "class inductive"), (``Lean.Parser.Command.coinductive, "coinductive")]

/-! ## Term forms -/

/-- The syntax kinds a cell's terms may be built from. Kinds with parts the lint reads itself, such
as identifiers, structure instances, functions and proofs, are handled before this table is
consulted; this table holds the rest. -/
def termKinds : List SyntaxNodeKind :=
  [`null, ``Lean.Parser.Term.app, ``Lean.Parser.Term.paren, ``Lean.Parser.Term.hygienicLParen,
   `hygieneInfo, ``Lean.Parser.Term.tuple, ``Lean.Parser.Term.typeAscription,
   ``Lean.Parser.Term.structInstFields, ``Lean.Parser.Term.structInstFieldDef,
   ``Lean.Parser.Term.optEllipsis, `«term{}», `choice, `«term[_]», ``Lean.Parser.Term.hole,
   ``Lean.Parser.Term.cdot, ``Lean.Parser.Term.arrow, ``Lean.Parser.Term.typeSpec,
   `«term_==_», `«term_!=_», `«term_=_», `«term_≠_», `«term_∧_», `«term_∨_», `«term_&&_»,
   `«term_||_», `«term!_», `«term¬_», `«term_<_», `«term_≤_», `«term_>_», `«term_≥_»,
   `«term_+_», `«term_-_», `«term_*_», `termIfThenElse]

/-- The forms of a statement that `and_intros <;> rfl` cannot prove, so that a case may be proved by
`decide`: a negation, `≠`, a disjunction, an implication, and an order between two values. -/
def notByRfl : List SyntaxNodeKind :=
  [`«term¬_», `«term_≠_», `«term_∨_», ``Lean.Parser.Term.arrow, `«term_<_», `«term_≤_»,
   `«term_>_», `«term_≥_»]

/-- The tokens a cell's syntax may contain, outside string and number literals and comments. -/
def cellTokens : List String :=
  ["import", "namespace", "end", "open", "def", "abbrev", "theorem", "structure", "inductive",
   "where", "deriving", ":=", ":", ",", "(", ")", "[", "]", "{", "}", "|", "=>", "_", "·", ".",
   "fun", "λ", "by", "and_intros", "<;>", "rfl", "decide", "+", "→", "->", "=", "==", "!=", "≠",
   "∧", "∨", "&&", "||", "!", "¬", "<", "≤", "<=", ">", "≥", ">=", "-", "*", "if", "then", "else",
   "/--", "-/", "/-!"]

/-- The syntax kinds whose tokens are literal text, not syntax: their insides are not checked
against `cellTokens`. -/
def literalKinds : List SyntaxNodeKind :=
  [`str, `num, `fieldIdx, ``Lean.Parser.Command.docComment, ``Lean.Parser.Command.moduleDoc,
   ``Lean.Parser.Command.commentBody, `hygieneInfo]

/-- How a message names a syntax kind that is not allowed, for the kinds a contributor is most
likely to meet. Others are named by their first token. -/
def kindNames : List (SyntaxNodeKind × String) :=
  [(``Lean.Parser.Term.anonymousCtor, "an anonymous constructor `⟨…⟩`"),
   (``Lean.Parser.Term.match, "`match`"), (``Lean.Parser.Term.let, "`let`"),
   (``Lean.Parser.Term.have, "`have`"), (``Lean.Parser.Term.show, "`show`"),
   (``Lean.Parser.Term.do, "`do`"), (``Lean.Parser.Term.explicit, "`@`"),
   (``Lean.Parser.Term.namedArgument, "a named argument `(x := …)`"),
   (``Lean.Parser.Term.sorry, "`sorry`"), (``Lean.Parser.Term.whereDecls, "`where`"),
   (``Lean.Parser.Termination.terminationBy, "`termination_by`"),
   (``Lean.Parser.Termination.decreasingBy, "`decreasing_by`"),
   (``Lean.Parser.Term.attributes, "an attribute `@[…]`"),
   (``Lean.Parser.Command.private, "`private`"), (``Lean.Parser.Command.protected, "`protected`"),
   (``Lean.Parser.Command.noncomputable, "`noncomputable`"),
   (``Lean.Parser.Command.unsafe, "`unsafe`"), (``Lean.Parser.Command.partial, "`partial`"),
   (``Lean.Parser.Command.nonrec, "`nonrec`"), (``Lean.Parser.Command.meta, "`meta`"),
   (``Lean.Parser.Command.public, "`public`")]

/-! ## Names -/

/-- The names from Lean's own library that a cell may use. Every other name a cell uses is its
own or Core's or its topic's. -/
def leanNames : List Name :=
  [``Bool, ``Bool.true, ``Bool.false, ``Nat, ``Int, ``String, ``List, ``Option, ``Option.some,
   ``Option.none]

/-- The classes a cell's `Local` types may derive. -/
def derivable : List Name :=
  [`DecidableEq, `Repr]

/-- The names under `OWL` that a cell may not use, with the reason. -/
def notForCells : List (Name × String) :=
  [(`OWL.Listed, "a cell does not use `Listed`: the topic lists its kinds")]

/-! ## Library rules -/

/-- The commands Core, topics and queries may use, besides declarations. -/
def libraryCommands : List SyntaxNodeKind :=
  [``Lean.Parser.Command.moduleDoc, ``Lean.Parser.Command.namespace,
   ``Lean.Parser.Command.section, ``Lean.Parser.Command.end, ``Lean.Parser.Command.open,
   ``Lean.Parser.Command.variable, ``Lean.Parser.Command.universe,
   ``Lean.Parser.Command.deriving, ``Lean.Parser.Command.eoi]

/-- The attributes Core, topics and queries may give a declaration. None of them runs code or adds
syntax. -/
def libraryAttributes : List Name :=
  [`simp, `reducible, `irreducible, `inline, `instance, `match_pattern]

/-- The terms Core, topics and queries may not use, with the reason. Their terms, unlike a cell's,
are not limited to a list: any other term is theirs to use. -/
def notForLibrary : List (SyntaxNodeKind × String) :=
  [(``Lean.Parser.Term.sorry, "`sorry` leaves a proof or a value out"),
   (``Lean.includeStr, "`include_str` reads a file while the package builds"),
   (``Lean.byElab, "`by_elab` runs compiled code while the package builds"),
   (``Lean.Parser.Term.set_option, "`set_option … in` changes how Lean reads and builds the term: \
     with `doc.verso`, a doc comment in it runs code")]

/-- The tactics Core, topics and queries may use: proof steps that the kernel checks, none of which
runs compiled code. -/
def libraryTactics : List SyntaxNodeKind :=
  [``Lean.Parser.Tactic.decide, ``Lean.Parser.Tactic.cases, ``Lean.Parser.Tactic.intro,
   ``Lean.Parser.Tactic.simp, ``Lean.Parser.Tactic.simpAll, ``Lean.Parser.Tactic.tacticRfl,
   `Lean.Parser.Tactic.«tactic_<;>_», ``Lean.Parser.Tactic.exact, ``Lean.Parser.Tactic.apply,
   ``Lean.Parser.Tactic.refine, ``Lean.Parser.Tactic.constructor, ``Lean.Parser.Tactic.omega,
   ``Lean.Parser.Tactic.induction, ``Lean.Parser.Tactic.rcases, ``Lean.Parser.Tactic.obtain,
   ``Lean.Parser.Tactic.rintro, ``Lean.Parser.Tactic.unfold, ``Lean.Parser.Tactic.rwSeq,
   ``Lean.Parser.Tactic.assumption, ``Lean.Parser.Tactic.contradiction,
   ``Lean.Parser.Tactic.tacticTrivial, ``Lean.Parser.Tactic.first, ``Lean.Parser.Tactic.allGoals,
   ``Lean.Parser.Tactic.anyGoals, ``Lean.Parser.Tactic.case, ``Lean.Parser.Tactic.injection,
   ``Lean.Parser.Tactic.subst, ``Lean.Parser.Tactic.split, ``Lean.Parser.Tactic.dsimp,
   ``Lean.Parser.Tactic.left, ``Lean.Parser.Tactic.right,
   ``Lean.Parser.Tactic.intros, ``Lean.cdot, ``Lean.Parser.Tactic.tacticSeq,
   ``Lean.Parser.Tactic.tacticSeq1Indented, ``Lean.Parser.Tactic.tacticSeqBracketed,
   ``Lean.Parser.Tactic.paren, ``Lean.Parser.Tactic.show, ``Lean.Parser.Tactic.tacticRepeat_]

/-! ## Literal forms -/

/-- How a field of a literal form must be written. -/
inductive Written where
  /-- A string literal, such as `"ZZ"`. -/
  | text
  /-- A natural-number literal, such as `2016`. -/
  | number
  /-- A constructor of Core's `Period` written out, with a numeral for the working days in a
  week where it takes one, such as `.year` or `.workingDay 6`. -/
  | period
  /-- The period that a rate or a time rate is per: written out as a `period` is, and never a day
  as the text counts it, which a duration alone counts in, since a rate per day counts no days. -/
  | per
  /-- Any term the cell rules allow. -/
  | term
deriving BEq, Inhabited

/-- A day as the text counts it, `.unqualifiedDay`, as the report writes it: the period that a
duration alone counts in, and that no rate or time rate is per. -/
def durationOnly : String := "unqualified-day"

/-- A structure that cells write out field by field, `{ field := value, … }`. A structure instance
with every required field of a form is that form, and may have no field outside the form's. -/
structure Form where
  /-- The form's name in the report, such as `cite`. -/
  name : String
  /-- The fields every instance has, and how each is written. -/
  required : List (String × Written)
  /-- The fields an instance may leave out. -/
  optional : List (String × Written) := []
deriving Inhabited

/-- The literal forms. The proofs a structure carries, such as a date's `ok`, are never written:
they keep their defaults. `rate` is both `Rate` and `TimeRate`, which have the same fields; its
`amount` is a money or a duration form. Structures with no literal field, such as `Tenure`,
`Appointment`, `Cohorts` and `Cohort`, need no entry: the cell rules already hold every term inside
them, and the dates and ages in them are forms of their own. -/
def forms : List Form :=
  [{ name := "cite", required := [("source", .text), ("provision", .text), ("version", .text),
      ("language", .text), ("quote", .text)] },
   { name := "date", required := [("year", .number), ("month", .number), ("day", .number)] },
   { name := "in-force", required := [("start", .term)], optional := [("stop", .term)] },
   { name := "money", required := [("minor", .number), ("currency", .text)] },
   { name := "rate", required := [("amount", .term), ("per", .per)] },
   { name := "ratio", required := [("num", .number), ("den", .number)] },
   { name := "duration", required := [("count", .number), ("unit", .period)] },
   { name := "age", required := [("years", .number)], optional := [("months", .number)] },
   { name := "rounding", required := [("step", .number), ("mode", .term)] },
   { name := "band", required := [("above", .term), ("rate", .term)] },
   { name := "schedule", required := [("bands", .term), ("marginal", .term)] },
   { name := "route", required := [("seats", .term), ("appointment", .term)] },
   { name := "vote-threshold", required := [("share", .term), ("base", .term), ("bound", .term)] },
   { name := "branch", required := [("name", .text), ("summary", .text), ("basis", .term),
      ("outcome", .term)], optional := [("searched", .term)] },
   { name := "exception", required := [("name", .text), ("summary", .text), ("basis", .term),
      ("outcome", .term), ("applies", .term)], optional := [("searched", .term)] },
   { name := "precedence", required := [("prevails", .text), ("over", .text), ("basis", .term)] },
   { name := "rule", required := [("inForce", .term), ("general", .term)],
     optional := [("exceptions", .term), ("precedence", .term)] },
   { name := "cell", required := [("jurisdiction", .text), ("covers", .term), ("Local", .term),
      ("fromStandard", .term), ("versions", .term)], optional := [("needs", .term)] },
   { name := "need", required := [("jurisdiction", .text), ("topic", .term)],
     optional := [("facts", .term)] },
   { name := "interaction", required := [("topic", .text), ("upper", .text), ("lower", .text),
      ("mode", .term), ("basis", .term), ("inForce", .term)] },
   { name := "narrowed", required := [("headline", .term), ("conditions", .term),
      ("effective", .term)] }]

/-- The forms whose fields are figures, and so count as amounts in the report. A number written
on its own in a determined answer, such as the `500000` of `.number 500000` or the seats of a
route, counts as an amount too. -/
def amountForms : List String :=
  ["money", "ratio", "duration", "age"]

/-- The bounds a vote threshold puts on its share: each constructor of Core's `Bound`, and how the
report writes it, which is how `numbers/1` names a bound. -/
def bounds : List (String × String) :=
  [("atLeast", "at-least"), ("moreThan", "more-than")]

/-! ## Outcomes -/

/-- A constructor that carries citations or searches, and where its arguments are, counted from 0.
-/
structure Constructor where
  /-- The constructor's name, as a cell writes it after a dot, such as `determined`. -/
  name : String
  /-- The full name it has in Core. -/
  full : Name
  /-- What the report calls it. -/
  case : String
  /-- The argument that holds its value, for `determined`. -/
  value : Option Nat := none
  /-- The argument that holds its citations. -/
  basis : Option Nat := none
  /-- The argument that holds the searches made. -/
  searched : Option Nat := none
  /-- The argument that holds a single citation, for a human blocker. -/
  cite : Option Nat := none
  /-- The argument that holds the target, for `delegated`: a constructor of Core's `Target`
  written out, such as `.tier "ZZ"`, `.body .legislature` or `.below` (`targetWritten`). -/
  target : Option Nat := none
deriving Inhabited

/-- The constructors the report reads. Outcomes are recorded with their citations and, when
determined, the amounts in their value; the others are read for their citations and searches. -/
def constructors : List Constructor :=
  [{ name := "determined", full := `OWL.Outcome.determined, case := "determined", value := some 0,
     basis := some 1 },
   { name := "undetermined", full := `OWL.Outcome.undetermined, case := "undetermined" },
   { name := "notApplicable", full := `OWL.Outcome.notApplicable, case := "not-applicable",
     basis := some 1 },
   { name := "noRule", full := `OWL.Outcome.noRule, case := "no-rule", searched := some 0,
     basis := some 1 },
   { name := "delegated", full := `OWL.Outcome.delegated, case := "delegated", basis := some 1,
     target := some 0 },
   { name := "found", full := `OWL.Accounted.found, case := "found", basis := some 1 },
   { name := "searched", full := `OWL.Accounted.searched, case := "searched",
     searched := some 0 },
   { name := "human", full := `OWL.Blocker.human, case := "human", cite := some 0 }]

/-- The outcome constructors: those of `constructors` that the report lists as outcomes. -/
def outcomeCases : List String :=
  ["determined", "undetermined", "not-applicable", "no-rule", "delegated"]

end OWL.Audit.Lint
