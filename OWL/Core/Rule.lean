import OWL.Core.Ident
import OWL.Core.InForce
import OWL.Core.Outcome

/-!
# Rules

A cell's rule is data rather than an arbitrary function: one dated version of it is a general
branch and named exceptions, each citing the text it rests on. Because the branches are data,
tools can enumerate them, cases can say which branch they expect, a mutation check can change one
branch and see which cases fail, and the site can show the rule without a separate description.

A `Branch` has a name, a short plain-language summary of when it applies, for display only, what
it rests on, and its outcome. A branch rests on the citations of the text that says what it says.
Where no text says anything, as for a "no rule" answer in a place whose law is silent on the point,
it rests instead on the searches that found nothing: where, and for what. An `Exception` is a
branch with the condition under which it applies. The general branch applies whenever no exception
does.

Where two exceptions can apply at once, a `Precedence` entry says which prevails and cites the
text that says so. `Rule.fire` picks the exception that the precedence entries say prevails over
every other exception that applies. Precedence is not chained: if `a` prevails over `b` and `b`
over `c`, `a` does not prevail over `c` unless an entry says so. When no single exception
prevails, the result is the `conflict` branch, undetermined, naming every exception that applies.
Core never picks one silently.

A rule carries a proof that its names are sound, found by `decide +kernel`, which leaves the
evaluation to Lean's kernel so that a long summary cannot exhaust the elaborator's recursion
limit. The names are sound when every branch name is
kebab-case, unique within the rule and not one of the names Core reserves (`conflict` and
`outside-coverage`); every summary is written; and every precedence entry names two different
exceptions of the rule and is not contradicted by an entry the other way round. Each branch carries
a proof that it cites a provision or lists a search, and each precedence entry a proof that it
cites something. Searches named once, to be used both by a branch and by its "no rule" outcome,
are declared with `abbrev`, so that these proofs see through the name to the list.

What a later lint relies on: a rule is a literal structure instance. Branch names and summaries
are string literals, citations are `Cite` values written out or named, searches are string
literals written out or named with `abbrev`, amounts in outcomes are numerals, and `applies` and
`outcome` are `fun` expressions over the date and the local facts, which read only those and the
cell's own definitions.
-/

namespace OWL

/-- One branch of a rule: its name, when it applies in words, what it rests on and what it says. -/
structure Branch (L A : Type) where
  /-- The branch's name, in kebab-case, which cases and answers refer to. -/
  name : String
  /-- A short plain-language summary of when the branch applies, for display only. -/
  summary : String
  /-- The citations the branch rests on. -/
  basis : List Cite
  /-- Where no text says anything, the searches the branch rests on: where, and for what. -/
  searched : List String := []
  /-- The proof that the branch rests on something: a citation or a search. -/
  grounded : basis ≠ [] ∨ searched ≠ [] := by simp
  /-- What the branch says on a date, for the local facts. -/
  outcome : Date → L → Outcome A

/-- A named exception: a branch and the condition under which it applies. -/
structure Exception (L A : Type) extends Branch L A where
  /-- Whether the exception applies on a date, for the local facts. -/
  applies : Date → L → Bool

/-- Which of two exceptions prevails where both apply, as the text says. -/
structure Precedence where
  /-- The exception that prevails. -/
  prevails : String
  /-- The exception it prevails over. -/
  over : String
  /-- The citations that say so. -/
  basis : List Cite
  /-- The proof that the entry cites something. -/
  cited : basis ≠ [] := by simp
  deriving DecidableEq, Repr

namespace Rule

/-- The branch names Core uses itself, which no rule may use. -/
def reserved : List String :=
  ["conflict", "outside-coverage"]

/-- Whether a rule's names are sound: given its general branch's name, its exceptions' names,
the summaries of all its branches and its precedence entries. -/
def wellFormed (general : String) (exceptions summaries : List String)
    (precedence : List Precedence) : Bool :=
  let names := general :: exceptions
  names.all (fun n => Ident.kebab n.toList && !reserved.contains n && names.count n == 1) &&
  summaries.all (· != "") &&
  precedence.all (fun p =>
    exceptions.contains p.prevails && exceptions.contains p.over && p.prevails != p.over &&
    !precedence.any (fun q => q.prevails == p.over && q.over == p.prevails))

/-- The names joined for a sentence: `a`, `a and b`, `a, b and c`. -/
def joinNames : List String → String
  | [] => ""
  | [a] => a
  | [a, b] => a ++ " and " ++ b
  | a :: rest => a ++ ", " ++ joinNames rest

end Rule

/-- One dated version of a rule: a general branch and named exceptions, with the precedence
between exceptions that the text gives. -/
structure Rule (L A : Type) where
  /-- When this version is in force. -/
  inForce : InForce
  /-- The general branch, which applies when no exception does. -/
  general : Branch L A
  /-- The named exceptions, in order. -/
  exceptions : List (Exception L A) := []
  /-- Which exception prevails where two apply, as the text says. -/
  precedence : List Precedence := []
  /-- The proof that the rule's names are sound. -/
  named : Rule.wellFormed general.name (exceptions.map (·.name))
    (general.summary :: exceptions.map (·.summary)) precedence = true := by decide +kernel

namespace Rule

variable {L A : Type}

/-- Whether the text says exception `a` prevails over exception `b`. -/
def prevails (r : Rule L A) (a b : String) : Bool :=
  r.precedence.any (fun p => p.prevails == a && p.over == b)

/-- Every branch of the rule, the general one first, for tools to list. -/
def branches (r : Rule L A) : List (Branch L A) :=
  r.general :: r.exceptions.map (·.toBranch)

/-- The branch that fires on a date, for the local facts, and its outcome. With no exception
applying, the general branch fires. With several, the one that prevails over every other fires;
when none does, the result is the `conflict` branch, undetermined. -/
def fire (r : Rule L A) (d : Date) (l : L) : String × Outcome A :=
  match r.exceptions.filter (fun e => e.applies d l) with
  | [] => (r.general.name, r.general.outcome d l)
  | [e] => (e.name, e.outcome d l)
  | applying =>
    match applying.filter (fun e =>
        applying.all (fun o => o.name == e.name || r.prevails e.name o.name)) with
    | [e] => (e.name, e.outcome d l)
    | _ => ("conflict", .undetermined
        [.gap ("the exceptions " ++ joinNames (applying.map (·.name)) ++
          " apply together and the text does not say which prevails")])

end Rule

end OWL
