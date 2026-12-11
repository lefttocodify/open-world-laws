import OWL.Audit.Lint.Check
import OWL.Core.Date

/-!
# What a cell says

After checking a cell's files, the lint reads what they say, for the report: the cell's header,
every citation with its five strings, every literal amount and date, every branch, exception and
precedence entry with its name, basis and searches, where each exception's condition is written,
every outcome with the citations it rests on and, when it is determined, the amounts in its value,
and every case.

It reads them through the table of literal forms in `OWL.Audit.Lint.Tables`, without elaborating
anything, so it reads only what the cell rules make a cell write out: a citation is always a
structure instance with five string literals, a branch always names itself with a string literal,
and so on. A value a cell builds from its facts at run time, such as a rate it takes from another
cell, has no literal to read, and the report says nothing about it.

A name that refers to one of the cell's own definitions is followed, so the amounts of a determined
answer that names a threshold defined above it are that threshold's. Each name is followed once, so
a definition that names itself, which Lean rejects but the lint reads first, ends the reading. The
name of a field in a structure instance, such as `term` in `{ term := t }`, is never followed, even
when the cell has a definition of that name.
-/

namespace OWL.Audit.Lint

open Lean

/-- One of a cell's definitions, as written. -/
structure Definition where
  /-- Its full name. -/
  name : Name
  /-- Its type, when written. -/
  type : Syntax
  /-- Its value: the term after `:=`, or the arms of a definition by cases. -/
  value : Syntax
  /-- Whether it is a theorem. -/
  isTheorem : Bool
  /-- Its doc comment, without the comment marks. -/
  doc : Option String
  /-- The file it is in. -/
  file : FileText
  /-- The names it is read against. -/
  scope : Scope
  /-- Where its name is. -/
  place : Place

/-- A citation, as written. -/
structure Citation where
  /-- The definition it is the whole value of, when it is one. -/
  name : Option String
  /-- `source`: the jurisdiction whose mirror folder holds the snapshot. -/
  source : String
  /-- `provision`. -/
  provision : String
  /-- `version`. -/
  version : String
  /-- `language`. -/
  language : String
  /-- `quote`. -/
  quote : String
  /-- Where it is written. -/
  place : Place

/-- A literal amount. -/
inductive Amount where
  /-- Money, in minor units of a currency. -/
  | money (minor : Nat) (currency : String)
  /-- A ratio, such as a share of votes. -/
  | ratio (num den : Nat)
  /-- A duration, in a period's units; `none` for a unit the lint could not read. -/
  | duration (count : Nat) (unit : Option PeriodUnit)
  /-- An age, in years and months. -/
  | age (years months : Nat)
  /-- A number written on its own in a determined answer, such as an age. -/
  | number (value : Nat)
deriving Inhabited

/-- A literal amount and where it is. -/
structure AmountAt where
  /-- The amount. -/
  amount : Amount
  /-- For a ratio that is a vote threshold's share, the threshold's bound, as `bounds` writes it.
  -/
  bound : Option String := none
  /-- Where it is written. -/
  place : Place
deriving Inhabited

/-- A literal date and where it is. -/
structure DateAt where
  /-- The date, as `YYYY-MM-DD`. -/
  date : String
  /-- Where it is written. -/
  place : Place

/-- A branch or exception. -/
structure BranchAt where
  /-- Its name. -/
  name : String
  /-- `general` for a branch, `exception` for an exception. -/
  kind : String
  /-- Its summary. -/
  summary : String
  /-- The citations of its `basis`, by index. -/
  basis : Array Nat
  /-- Its searches. -/
  searched : Array String
  /-- Where it is written. -/
  place : Place
  /-- For an exception, where its condition is written: the body of the `fun` its `applies` is,
  from the place of its first character to the place just after its last. `none` for a branch,
  and for an exception whose `applies` is not written `fun … => …`. -/
  condition : Option (Place × Place) := none

/-- A precedence entry. -/
structure PrecedenceAt where
  /-- The exception that prevails. -/
  prevails : String
  /-- The one it prevails over. -/
  over : String
  /-- The citations of its basis, by index. -/
  basis : Array Nat
  /-- Where it is written. -/
  place : Place

/-- An outcome, or another constructor that carries citations or searches. -/
structure OutcomeAt where
  /-- Which: `determined`, `undetermined`, `not-applicable`, `no-rule`, `delegated`, `found`,
  `searched` or `human`. -/
  case : String
  /-- The branch whose `outcome` it is in, by index. -/
  branch : Option Nat
  /-- The citations it rests on, by index. -/
  basis : Array Nat
  /-- For a determined outcome, the amounts in its value, by index. -/
  amounts : Array Nat
  /-- The searches it reports. -/
  searched : Array String
  /-- Where it is written. -/
  place : Place

/-- A dated version of the cell's rule. -/
structure VersionAt where
  /-- The definition it is the whole value of, when it is one. -/
  name : Option String
  /-- Its first day. -/
  start : Option String
  /-- Its last day, when it has one. -/
  stop : Option String
  /-- Its general branch, by index. -/
  general : Option Nat
  /-- Its exceptions, by index. -/
  exceptions : Array Nat
  /-- Its precedence entries, by index. -/
  precedence : Array Nat
  /-- Where it is written. -/
  place : Place

/-- A case. -/
structure CaseAt where
  /-- The theorem's name. -/
  name : String
  /-- Its doc comment. -/
  doc : Option String
  /-- `decide` or `decide +kernel`. -/
  proof : String
  /-- `author` or `review`. -/
  origin : String
  /-- The folder under `reviews/`, for a review's case. -/
  review : Option String
  /-- The string literals in its statement, among them any branch it names. -/
  strings : Array String
  /-- Whether its statement applies the cell: `cell.answer`, `cell.standard` or `cell.fire`. -/
  evaluates : Bool
  /-- The dates in its statement, written out or named. -/
  dates : Array String
  /-- The amounts in the answer it states, by index: the side of its equation that does not apply
  the cell, or the whole statement when that is not clear. -/
  amounts : Array Nat
  /-- Where its name is. -/
  place : Place

/-- The cell's header: what `cell` says it is. -/
structure Header where
  /-- `jurisdiction`. -/
  jurisdiction : String
  /-- The topic's id, from the topic `cell`'s type names. -/
  topic : String
  /-- The topic's version. -/
  topicVersion : Nat
  /-- The topic's module. -/
  topicModule : Name
  /-- The first day of `covers`. -/
  start : Option String
  /-- The last day of `covers`, when it has one. -/
  stop : Option String
  /-- The ids of the cells its needs name, as `cell:<jurisdiction>:<topic>`, each with whether
  the need asks about facts of its own instead of the needed topic's standard facts. -/
  needs : Array (String × Bool)
  /-- Where `cell` is declared. -/
  place : Place

/-- A record of how a jurisdiction's rules bind the tiers below it, in `Interactions.lean`. -/
structure InteractionAt where
  /-- The topic. -/
  topic : String
  /-- The jurisdiction above. -/
  upper : String
  /-- The tier below, or `*` for every tier. -/
  lower : String
  /-- How they interact, such as `floor`. -/
  mode : String
  /-- The citations it rests on, by index. -/
  basis : Array Nat
  /-- Its first day. -/
  start : Option String
  /-- Its last day, when it has one. -/
  stop : Option String
  /-- Where it is written. -/
  place : Place

/-- Everything the report says about a cell's syntax. -/
structure Facts where
  /-- The header, when `cell` was found and read. -/
  header : Option Header := none
  /-- Citations, in the order written. -/
  citations : Array Citation := #[]
  /-- Amounts. -/
  amounts : Array AmountAt := #[]
  /-- Dates. -/
  dates : Array DateAt := #[]
  /-- Branches and exceptions. -/
  branches : Array BranchAt := #[]
  /-- Precedence entries. -/
  precedence : Array PrecedenceAt := #[]
  /-- Outcomes and the other constructors with citations. -/
  outcomes : Array OutcomeAt := #[]
  /-- Versions of the rule. -/
  versions : Array VersionAt := #[]
  /-- Cases. -/
  cases : Array CaseAt := #[]
  /-- Interaction records, in `Interactions.lean`. -/
  interactions : Array InteractionAt := #[]
  /-- What could not be read, as problems. -/
  problems : Array Problem := #[]

/-- What reading a cell builds up, with indexes from a place to what is written there. -/
structure FactState where
  /-- The facts so far. -/
  facts : Facts := {}
  /-- Citations by the place they are written. -/
  citationAt : Std.HashMap String Nat := {}
  /-- Citations by the definition they are the value of. -/
  citationNamed : Std.HashMap Name Nat := {}
  /-- Amounts by place. -/
  amountAt : Std.HashMap String Nat := {}
  /-- Branches by place. -/
  branchAt : Std.HashMap String Nat := {}
  /-- Branches by definition. -/
  branchNamed : Std.HashMap Name Nat := {}
  /-- Precedence entries by place. -/
  precedenceAt : Std.HashMap String Nat := {}
  /-- Precedence entries by definition. -/
  precedenceNamed : Std.HashMap Name Nat := {}

/-- Reading a cell's definitions. -/
abbrev FactM := ReaderT (Std.HashMap Name Definition) (StateM FactState)

/-- A key for a piece of syntax in a file: the file and the byte it starts at. -/
def keyOf (d : Definition) (stx : Syntax) : String :=
  s!"{d.file.path}:{(stx.getPos? (canonicalOnly := false)).map (·.byteIdx) |>.getD 0}"

/-- The place of a piece of syntax in a definition's file. -/
def Definition.spot (d : Definition) (stx : Syntax) : Place :=
  placeOf d.file.path d.file.text stx

/-- The place just after a piece of syntax in a definition's file. -/
def Definition.spotAfter (d : Definition) (stx : Syntax) : Place :=
  placeAfter d.file.path d.file.text stx

/-- Where an exception's condition is written, given its `applies`: the body of the `fun` it is,
in parentheses or not, from its first character to the place just after its last, so that a copy
of the cell can negate it there. A condition written otherwise, such as the name of a definition,
has no body the report can point to. -/
def conditionOf (d : Definition) (applies : Syntax) : Option (Place × Place) := do
  let f := unparen applies
  guard (f.getKind == ``Lean.Parser.Term.fun)
  let basic := child f 1
  guard (basic.getKind == ``Lean.Parser.Term.basicFun)
  let body := child basic 3
  return (d.spot body, d.spotAfter body)

/-- The structure instance's fields, by name, and the form it is, if any. -/
def instanceOf (stx : Syntax) : Option (Form × List (String × Syntax)) := do
  guard (stx.getKind == ``Lean.Parser.Term.structInst)
  let fields := (instanceFields stx).toList.filterMap fieldParts
  let named := fields.map fun (n, v) => (n.toString, v)
  let form ← formOf (named.map (·.1))
  return (form, named)

/-- A string literal's text. -/
def textOf (stx : Syntax) : Option String := stx.isStrLit?

/-- A number literal's value. -/
def numberOf (stx : Syntax) : Option Nat := stx.isNatLit?

/-- A date form as `YYYY-MM-DD`, when it is a day of the calendar in a year from 1 to 9999. -/
def dateText (fields : List (String × Syntax)) : Option String := do
  let y ← numberOf (← fields.lookup "year")
  let m ← numberOf (← fields.lookup "month")
  let d ← numberOf (← fields.lookup "day")
  guard (1 ≤ y && y ≤ 9999 && OWL.Date.valid y m d)
  let pad (n : Nat) (w : Nat) : String :=
    let s := toString n
    String.ofList (List.replicate (w - s.length) '0') ++ s
  return s!"{pad y 4}-{pad m 2}-{pad d 2}"

/-- Whether a piece of syntax is the name of a field in a structure instance, such as `term` in
`{ term := t }`. It names a field of the structure, never one of the cell's definitions, so it is
never followed. -/
def isFieldName (stx : Syntax) : Bool :=
  stx.getKind == ``Lean.Parser.Term.structInstLVal

/-- The cell's own definition a name refers to, from where it is written. -/
def definitionOf (d : Definition) (id : Name) : FactM (Option Definition) := do
  if d.scope.isBound id then return none
  match d.scope.resolve id with
  | [(n, [])] => return (← read).get? n
  | _ => return none

/-- What a term is written as, with the definition it is written in: the term itself, out of its
parentheses, or, when it names one of the cell's definitions, what that definition's value is
written as. Each name is followed once: Lean rejects a definition that names itself, but the lint
reads it first, and ends with `none`. -/
partial def writtenOf (d : Definition) (stx : Syntax) (seen : NameSet := {}) :
    FactM (Option (Definition × Syntax)) := do
  if stx.getKind == ``Lean.Parser.Term.paren then return ← writtenOf d (unparen stx) seen
  if stx.isIdent then
    if let some target ← definitionOf d stx.getId then
      if seen.contains target.name then return none
      return ← writtenOf target target.value (seen.insert target.name)
  return some (d, stx)

/-- The constructor a constant names, such as `year` for `.year`, `Period.year` or a definition of
the cell's own whose value is one of those; `none` for anything else. -/
def constantOf (d : Definition) (stx : Syntax) : FactM (Option String) := do
  let some (d, stx) ← writtenOf d stx | return none
  if stx.getKind == ``Lean.Parser.Term.dotIdent then return some (child stx 1).getId.toString
  unless stx.isIdent do return none
  match d.scope.resolve stx.getId with
  | [(.str _ last, [])] => return some last
  | _ => return none

/-- The elements of a list literal, or of the list literal a name refers to, with the definition
each is written in. -/
def listOf (d : Definition) (stx : Syntax) : FactM (Array (Definition × Syntax)) := do
  let some (d, stx) ← writtenOf d stx | return #[]
  unless stx.getKind == `«term[_]» do return #[]
  return (parts (child stx 1)).filter (!·.isAtom) |>.map (d, ·)

/-- A problem in reading the facts. -/
def factProblem (d : Definition) (stx : Syntax) (rule message : String) : FactM Unit := do
  let problem : Problem := { place := d.spot stx, rule, message }
  modify fun s => { s with facts := { s.facts with problems := s.facts.problems.push problem } }

/-- The citations a basis lists, by index: by name, or written out. -/
def citationsIn (d : Definition) (stx : Syntax) : FactM (Array Nat) := do
  let mut found := #[]
  for (owner, element) in ← listOf d stx do
    let s ← get
    if element.isIdent then
      match ← definitionOf owner element.getId with
      | some target =>
        match s.citationNamed.get? target.name with
        | some i => found := found.push i
        | none => factProblem owner element "basis" s!"`{element.getId}` is not a citation"
      | none => factProblem owner element "basis" s!"`{element.getId}` is not a citation of the \
          cell's own"
    else match s.citationAt.get? (keyOf owner element) with
      | some i => found := found.push i
      | none => factProblem owner element "basis" "a basis lists citations, by name or written out"
  return found

/-- The strings a list of searches holds. -/
def stringsIn (d : Definition) (stx : Syntax) : FactM (Array String) := do
  let mut found := #[]
  for (owner, element) in ← listOf d stx do
    match textOf element with
    | some text => found := found.push text
    | none => factProblem owner element "literal" "a search is written as a string literal"
  return found

/-- Record a citation, amount or date form found while walking a definition. -/
def recordLiteral (d : Definition) (whole : Bool) (stx : Syntax) : FactM Unit := do
  let some (form, fields) := instanceOf stx | return
  let at_ := d.spot stx
  let key := keyOf d stx
  let text (f : String) : String := (fields.lookup f >>= textOf).getD ""
  let number (f : String) : Nat := (fields.lookup f >>= numberOf).getD 0
  match form.name with
  | "cite" =>
    let c : Citation :=
      { name := if whole then some d.name.getString! else none, source := text "source",
        provision := text "provision", version := text "version",
        language := text "language", quote := text "quote", place := at_ }
    modify fun s =>
      let i := s.facts.citations.size
      { s with
        facts := { s.facts with citations := s.facts.citations.push c }
        citationAt := s.citationAt.insert key i
        citationNamed := if whole then s.citationNamed.insert d.name i else s.citationNamed }
  | "date" =>
    match dateText fields with
    | some date =>
      let found : DateAt := { date, place := at_ }
      modify fun s => { s with facts := { s.facts with dates := s.facts.dates.push found } }
    | none => factProblem d stx "literal" "a date is written with numerals and is a day of the \
        calendar, in a year from 1 to 9999"
  | "money" | "ratio" | "duration" | "age" =>
    let unit := (fields.lookup "unit").bind (periodUnit? d.scope)
    let amount := match form.name with
      | "money" => Amount.money (number "minor") (text "currency")
      | "ratio" => .ratio (number "num") (number "den")
      | "age" => .age (number "years") (number "months")
      | _ => .duration (number "count") unit
    let found : AmountAt := { amount, place := at_ }
    modify fun s =>
      let i := s.facts.amounts.size
      { s with
        facts := { s.facts with amounts := s.facts.amounts.push found }
        amountAt := s.amountAt.insert key i }
  | _ => pure ()

/-- Walk a term, calling a function on every node, the term itself included. -/
partial def everyNode (stx : Syntax) (f : Syntax → FactM Unit) : FactM Unit := do
  f stx
  for a in stx.getArgs do everyNode a f

/-- Every literal citation, amount and date in a definition. -/
def literalsOf (d : Definition) : FactM Unit := do
  everyNode d.type (recordLiteral d false)
  everyNode d.value fun stx => recordLiteral d (stx == d.value) stx

/-- Give each ratio that is a vote threshold's share the threshold's bound. -/
def boundsOf (d : Definition) : FactM Unit := do
  let mark (stx : Syntax) : FactM Unit := do
    let some (form, fields) := instanceOf stx | return
    unless form.name == "vote-threshold" do return
    let some share := fields.lookup "share" | return
    let some (owner, ratio) ← writtenOf d share | return
    let some i := (← get).amountAt.get? (keyOf owner ratio) | return
    let bound ← match fields.lookup "bound" with
      | some b => pure ((← constantOf d b) >>= fun c => bounds.lookup c)
      | none => pure none
    modify fun s => { s with facts := { s.facts with
      amounts := s.facts.amounts.modify i fun a => { a with bound } } }
  everyNode d.type mark
  everyNode d.value mark

/-- The amount a schedule's first band starts at, by index, when it is zero, written out or named.
Core requires the first band of a schedule to start at zero, so no text states that zero. -/
def firstStart (d : Definition) (fields : List (String × Syntax)) : FactM (Option Nat) := do
  let some bands := fields.lookup "bands" | return none
  let some (d, band) := (← listOf d bands)[0]? | return none
  let some (d, band) ← writtenOf d band | return none
  let some (bandForm, bandFields) := instanceOf band | return none
  unless bandForm.name == "band" do return none
  let some above := bandFields.lookup "above" | return none
  let some (d, start) ← writtenOf d above | return none
  let some (startForm, startFields) := instanceOf start | return none
  unless startForm.name == "money" && (startFields.lookup "minor" >>= numberOf) == some 0 do
    return none
  return (← get).amountAt.get? (keyOf d start)

/-- The amounts in a determined answer's value, by index: amount forms and numbers written on
their own, in the value and in the cell's definitions it names. Dates and citations are not
amounts. Nor are two figures that no text states: a rounding's step, since a rounding is the cell's
own statement of how it computes, and the zero a schedule's first band starts at, which Core
requires. A zero anywhere else is an amount. -/
partial def amountsIn (d : Definition) (stx : Syntax) (seen : NameSet := {}) :
    FactM (Array Nat × NameSet) := do
  if isFieldName stx then return (#[], seen)
  let mut first := none
  if let some (form, fields) := instanceOf stx then
    if amountForms.contains form.name then
      return (((← get).amountAt.get? (keyOf d stx)).toArray, seen)
    if ["cite", "date", "rounding"].contains form.name then return (#[], seen)
    if form.name == "schedule" then first ← firstStart d fields
  if let some n := numberOf stx then
    let key := keyOf d stx
    match (← get).amountAt.get? key with
    | some i => return (#[i], seen)
    | none =>
      let i := (← get).facts.amounts.size
      let found : AmountAt := { amount := .number n, place := d.spot stx }
      modify fun s => { s with
        facts := { s.facts with amounts := s.facts.amounts.push found }
        amountAt := s.amountAt.insert key i }
      return (#[i], seen)
  if stx.isIdent then
    if let some target ← definitionOf d stx.getId then
      if seen.contains target.name then return (#[], seen)
      return ← amountsIn target target.value (seen.insert target.name)
    return (#[], seen)
  let mut found := #[]
  let mut seen := seen
  for a in stx.getArgs do
    let (more, now) ← amountsIn d a seen
    found := found ++ more
    seen := now
  return (found.filter (some · != first), seen)

/-- The constructor an application applies, and its arguments, when it is one of `constructors`.
-/
def constructorOf (d : Definition) (stx : Syntax) :
    FactM (Option (Constructor × Array Syntax)) := do
  unless stx.getKind == ``Lean.Parser.Term.app do return none
  let fn := child stx 0
  let args := parts (child stx 1)
  if fn.getKind == ``Lean.Parser.Term.dotIdent then
    let word := (child fn 1).getId.toString
    return (constructors.find? (·.name == word)).map (·, args)
  if fn.isIdent && !d.scope.isBound fn.getId then
    match d.scope.resolve fn.getId with
    | [(n, [])] => return (constructors.find? (·.full == n)).map (·, args)
    | _ => return none
  return none

/-- Record every branch, precedence entry and outcome in a definition. -/
partial def structureOf (d : Definition) (branch : Option Nat) (stx : Syntax) : FactM Unit := do
  let mut branch := branch
  if let some (form, fields) := instanceOf stx then
    let whole := stx == d.value
    let key := keyOf d stx
    match form.name with
    | "branch" | "exception" =>
      let basis ← citationsIn d ((fields.lookup "basis").getD .missing)
      let searched ← match fields.lookup "searched" with
        | some s => stringsIn d s
        | none => pure #[]
      let b : BranchAt :=
        { name := ((fields.lookup "name") >>= textOf).getD ""
          kind := if form.name == "branch" then "general" else "exception"
          summary := ((fields.lookup "summary") >>= textOf).getD ""
          basis, searched, place := d.spot stx
          condition := if form.name == "exception" then (fields.lookup "applies") >>= conditionOf d
            else none }
      let i := (← get).facts.branches.size
      modify fun s => { s with
        facts := { s.facts with branches := s.facts.branches.push b }
        branchAt := s.branchAt.insert key i
        branchNamed := if whole then s.branchNamed.insert d.name i else s.branchNamed }
      branch := some i
    | "precedence" =>
      let basis ← citationsIn d ((fields.lookup "basis").getD .missing)
      let p : PrecedenceAt :=
        { prevails := ((fields.lookup "prevails") >>= textOf).getD ""
          over := ((fields.lookup "over") >>= textOf).getD ""
          basis, place := d.spot stx }
      let i := (← get).facts.precedence.size
      modify fun s => { s with
        facts := { s.facts with precedence := s.facts.precedence.push p }
        precedenceAt := s.precedenceAt.insert key i
        precedenceNamed :=
          if whole then s.precedenceNamed.insert d.name i else s.precedenceNamed }
    | _ => pure ()
  if let some (ctor, args) ← constructorOf d stx then
    let arg (i : Option Nat) : Syntax := (i.bind (args[·]?)).getD .missing
    let basis ← match ctor.basis, ctor.cite with
      | some _, _ => citationsIn d (arg ctor.basis)
      | none, some _ =>
        let c := arg ctor.cite
        let wrapped := Syntax.node .none `«term[_]» #[.atom .none "[", .node .none `null #[c],
          .atom .none "]"]
        citationsIn d wrapped
      | none, none => pure #[]
    let searched ← match ctor.searched with
      | some _ => stringsIn d (arg ctor.searched)
      | none => pure #[]
    let amounts ← match ctor.value with
      | some _ => pure (← amountsIn d (arg ctor.value)).1
      | none => pure #[]
    if ctor.target.isSome && !targetWritten d.scope (arg ctor.target) then
      factProblem d (arg ctor.target) "literal" "a delegated answer's target is written out: \
        `.tier` with a string literal, `.body` with an actor written out, such as `.legislature` \
        or `(.other \"wage board\")`, or `.below`"
    let o : OutcomeAt :=
      { case := ctor.case, branch, basis, amounts, searched, place := d.spot stx }
    modify fun s => { s with facts := { s.facts with outcomes := s.facts.outcomes.push o } }
  for a in stx.getArgs do structureOf d branch a

/-- A reference to a branch or precedence entry: by name, or written out. -/
def refersTo (d : Definition) (stx : Syntax) (named : FactState → Std.HashMap Name Nat)
    (at_ : FactState → Std.HashMap String Nat) : FactM (Option Nat) := do
  let s ← get
  if stx.isIdent then
    match ← definitionOf d stx.getId with
    | some target => return (named s).get? target.name
    | none => return none
  return (at_ s).get? (keyOf d stx)

/-- The first and last day of an in-force form, written out or named. -/
def periodOf (d : Definition) (stx : Syntax) : FactM (Option String × Option String) := do
  let (d, stx) := (← writtenOf d stx).getD (d, stx)
  let some (form, fields) := instanceOf stx | do
    factProblem d stx "literal" "a period is written out, `{ start := …, stop := some … }`, or \
      names one of the cell's own"
    return (none, none)
  unless form.name == "in-force" do
    factProblem d stx "literal" "a period is written out, `{ start := …, stop := some … }`, or \
      names one of the cell's own"
    return (none, none)
  let start ← dayOf d ((fields.lookup "start").getD .missing)
  let stop ← match fields.lookup "stop" with
    | none => pure none
    | some s =>
      if s.getKind == ``Lean.Parser.Term.app then dayOf d (parts (child s 1) |>.getD 0 .missing)
      else if (← constantOf d s) == some "none" then pure none
      else do
        factProblem d s "literal" "a period's `stop` is `some` and a date, or `none`"
        pure none
  return (start, stop)
where
  /-- A date, written out or named; a problem when it is neither. A date form that is not a day of
  the calendar is reported where it is written. -/
  dayOf (d : Definition) (stx : Syntax) : FactM (Option String) := do
    let (d, stx) := (← writtenOf d stx).getD (d, stx)
    match instanceOf stx with
    | some (form, fields) =>
      if form.name == "date" then return dateText fields
    | none => pure ()
    factProblem d stx "literal" "a date in a period is written out, \
      `{ year := …, month := …, day := … }`, or names one of the cell's own"
    return none

/-- Record every version of the rule, and every interaction record, in a definition. -/
partial def versionsOf (d : Definition) (stx : Syntax) : FactM Unit := do
  if let some (form, fields) := instanceOf stx then
    if form.name == "interaction" then
      let (start, stop) ← periodOf d ((fields.lookup "inForce").getD .missing)
      let basis ← citationsIn d ((fields.lookup "basis").getD .missing)
      let text (f : String) : String := ((fields.lookup f) >>= textOf).getD ""
      let mode ← match fields.lookup "mode" with
        | some m => pure ((← constantOf d m).getD "")
        | none => pure ""
      let r : InteractionAt :=
        { topic := text "topic", upper := text "upper", lower := text "lower", mode, basis,
          start, stop, place := d.spot stx }
      modify fun s =>
        { s with facts := { s.facts with interactions := s.facts.interactions.push r } }
    if form.name == "rule" then
      let (start, stop) ← periodOf d ((fields.lookup "inForce").getD .missing)
      let general ← refersTo d ((fields.lookup "general").getD .missing) (·.branchNamed)
        (·.branchAt)
      let mut exceptions := #[]
      if let some list := fields.lookup "exceptions" then
        for (owner, e) in ← listOf d list do
          if let some i ← refersTo owner e (·.branchNamed) (·.branchAt) then
            exceptions := exceptions.push i
      let mut precedence := #[]
      if let some list := fields.lookup "precedence" then
        for (owner, e) in ← listOf d list do
          if let some i ← refersTo owner e (·.precedenceNamed) (·.precedenceAt) then
            precedence := precedence.push i
      let v : VersionAt :=
        { name := if stx == d.value then some d.name.getString! else none
          start, stop, general, exceptions, precedence, place := d.spot stx }
      modify fun s => { s with facts := { s.facts with versions := s.facts.versions.push v } }
  for a in stx.getArgs do versionsOf d a

/-- The dates a case's statement names, written out or through the cell's definitions. -/
partial def datesIn (d : Definition) (stx : Syntax) : FactM (Array String) := do
  if isFieldName stx then return #[]
  if let some (form, fields) := instanceOf stx then
    if form.name == "date" then return (dateText fields).toArray
  if stx.isIdent then
    if let some target ← definitionOf d stx.getId then
      if !target.isTheorem then
        if let some (form, fields) := instanceOf target.value then
          if form.name == "date" then return (dateText fields).toArray
    return #[]
  let mut found := #[]
  for a in stx.getArgs do found := found ++ (← datesIn d a)
  return found

/-- The string literals in a piece of syntax. -/
partial def stringsOf (stx : Syntax) : Array String :=
  match textOf stx with
  | some s => #[s]
  | none => stx.getArgs.foldl (fun found a => found ++ stringsOf a) #[]

/-- Whether a statement applies the cell: names `cell.answer`, `cell.standard` or `cell.fire`, or
`Cell.answer`, `Cell.standard` or `Cell.fire` of the cell. -/
partial def appliesCell (d : Definition) (cell : Name) (stx : Syntax) : Bool :=
  let uses := [`answer, `standard, `fire]
  match stx with
  | .ident _ _ id _ =>
    match d.scope.resolve id with
    | [(n, [field])] => n == cell && uses.contains field.toName
    | [(n, [])] => n == `OWL.Cell.answer || n == `OWL.Cell.standard || n == `OWL.Cell.fire
    | _ => false
  | .node _ kind args => kind != ``Lean.Parser.Term.structInstLVal && args.any (appliesCell d cell)
  | _ => false

/-- The proof a case is given: `decide` or `decide +kernel`. -/
partial def proofOf (value : Syntax) : String :=
  let rec names : Syntax → Bool
    | .ident _ _ id _ => id == `kernel
    | .node _ _ args => args.any names
    | _ => false
  if names value then "decide +kernel" else "decide"

/-- The part of a case's statement that states the answer: the side of `lhs = rhs` that does not
apply the cell, when exactly one side does, and otherwise the whole statement. -/
def statedAnswer (d : Definition) (cell : Name) (statement : Syntax) : Syntax :=
  if statement.getKind != `«term_=_» then statement else
  let lhs := child statement 0
  let rhs := child statement 2
  match appliesCell d cell lhs, appliesCell d cell rhs with
  | true, false => rhs
  | false, true => lhs
  | _, _ => statement

/-- Record a case. -/
def caseOf (d : Definition) (cell : Name) (review : Option String) : FactM Unit := do
  let dates ← datesIn d d.type
  let (amounts, _) ← amountsIn d (statedAnswer d cell d.type)
  let c : CaseAt :=
    { name := d.name.getString!, doc := d.doc, proof := proofOf d.value
      origin := if review.isSome then "review" else "author", review
      strings := stringsOf d.type, evaluates := appliesCell d cell d.type
      dates, amounts, place := d.place }
  modify fun s => { s with facts := { s.facts with cases := s.facts.cases.push c } }

/-- The topic a topic module declares: its id and version, read from the compiled `topic` of the
syntax library, the build of `main`. -/
def topicOf (env : Environment) (module : Name) : Option (String × Nat) := do
  let info ← env.find? (module ++ `topic)
  let value ← info.value?
  let fn := value.getAppFn
  guard (fn.constName? == some `OWL.Topic.mk)
  let args := value.getAppArgs
  let first : Option Expr := args[0]?
  let id ← match first with
    | some (.lit (.strVal s)) => some s
    | _ => none
  let second : Option Expr := args[1]?
  let version ← match second with
    | some e => e.nat? <|> e.rawNatLit?
    | none => none
  return (id, version)

/-- The topic module a name refers to, when it names a topic's `topic`. -/
def topicModuleOf (d : Definition) (stx : Syntax) : Option Name :=
  if !stx.isIdent then none else
  match d.scope.resolve stx.getId with
  | [(n, [])] =>
    if n.getString! == "topic" && (`OWL.Topics).isPrefixOf n.getPrefix then some n.getPrefix
    else none
  | _ => none

/-- Read the header from `cell`'s definition. -/
def headerOf (d : Definition) : FactM Unit := do
  let env := d.scope.env
  let type := d.type
  let topicArg := parts (child type 1) |>.getD 0 .missing
  let isCell := type.getKind == ``Lean.Parser.Term.app && (child type 0).isIdent &&
    d.scope.resolve (child type 0).getId == [(`OWL.Cell, [])]
  let some module := (if isCell then topicModuleOf d topicArg else none) | do
    factProblem d d.value "header" "`cell` is declared `def cell : Cell topic`, where `topic` is \
      the topic's, from its module"
  let some (topic, version) := topicOf env module | do
    factProblem d topicArg "header" s!"{module} declares no topic the lint can read"
  let fieldByField := "`cell` is written out field by field, `{ jurisdiction := …, … }`"
  let some (form, fields) := instanceOf d.value | do
    factProblem d d.value "header" fieldByField
  unless form.name == "cell" do
    factProblem d d.value "header" fieldByField
    return
  let (start, stop) ← periodOf d ((fields.lookup "covers").getD .missing)
  let needWritten := "a need is written `{ jurisdiction := …, topic := … }`"
  let mut needs := #[]
  if let some list := fields.lookup "needs" then
    for (owner, element) in ← listOf d list do
      let target ← if element.isIdent then definitionOf owner element.getId else pure none
      let (where_, need) := match target with
        | some t => (t, t.value)
        | none => (owner, element)
      match instanceOf need with
      | some (f, needFields) =>
        if f.name == "need" then
          let j := ((needFields.lookup "jurisdiction") >>= textOf).getD ""
          match (needFields.lookup "topic").bind (topicModuleOf where_) >>= topicOf env with
          | some (id, _) =>
            let cell := s!"cell:{j}:{id}"
            if needs.any (·.1 == cell) then
              factProblem where_ need "header" s!"a cell takes one answer from each other cell, \
                and `needs` names {cell} twice"
            else needs := needs.push (cell, (needFields.lookup "facts").isSome)
          | none => factProblem where_ need "header" "a need's `topic` is a topic's `topic`"
        else factProblem owner element "header" needWritten
      | none => factProblem owner element "header" needWritten
  let header : Header :=
    { jurisdiction := ((fields.lookup "jurisdiction") >>= textOf).getD "", topic,
      topicVersion := version, topicModule := module, start, stop, needs, place := d.place }
  modify fun s => { s with facts := { s.facts with header := some header } }

/-- Read a cell's facts from its definitions, in the order written. `reviewOf` names the folder
under `reviews/` of a review's file. -/
def factsOf (definitions : Array Definition) (cell : Name) (reviewOf : String → Option String) :
    Facts :=
  let byName := definitions.foldl (init := {}) fun m d => m.insert d.name d
  let run : FactM Unit := do
    for d in definitions do literalsOf d
    for d in definitions do boundsOf d
    for d in definitions do
      unless d.isTheorem do structureOf d none d.value
    for d in definitions do
      unless d.isTheorem do versionsOf d d.value
    for d in definitions do
      if d.isTheorem then caseOf d cell (reviewOf d.file.path)
    match definitions.find? (·.name == cell) with
    | some d => headerOf d
    | none => pure ()
  ((run.run byName).run {}).2.facts

end OWL.Audit.Lint
