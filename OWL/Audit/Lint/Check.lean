import OWL.Audit.Lint.Names

/-!
# The rules

The lint reads one file at a time, command by command, and checks each against the rules of the
file's role. Nothing here elaborates or runs anything: every rule is about syntax and names.

A cell's files and `Interactions.lean` are held to the strict rules:

- one `namespace`, the one their folder gives, around everything, and `open` only of `OWL` and the
  topics' namespaces;
- only the declarations their role allows, with no modifier but a doc comment;
- declarations with plain names that shadow nothing, and no parameters;
- terms built only from the forms in `termKinds`, and names that are the cell's own, Core's, its
  topic's or in `leanNames`;
- structures written out field by field, with the literal fields of `forms` written as literals;
- match arms that each name a constructor, so no wildcard answers for cases the cell never names;
- proofs that are `by and_intros <;> rfl`, `by decide` or `by decide +kernel`, and nothing else,
  and a case proved by `decide` only where its statement holds a part `rfl` cannot prove.

Core, topics and queries are held to the rules that keep their syntax and their build safe: the
commands, modifiers and attributes of the library tables, tactics from `libraryTactics`, and no
term of `notForLibrary`. None of those adds syntax, reads a file or runs code while the package
builds.
-/

namespace OWL.Audit.Lint

open Lean

/-- A file being read. -/
structure FileText where
  /-- Its path from the root. -/
  path : String
  /-- Its text, to turn positions into lines and columns. -/
  text : FileMap
  /-- Its role. -/
  role : Role

/-- Where a strict file is in its one namespace. -/
inductive Stage where
  /-- Before `namespace`. -/
  | before
  /-- Inside it. -/
  | inside
  /-- After `end`. -/
  | after
deriving BEq, Inhabited

/-- What reading a file builds up. -/
structure CheckState where
  /-- The names it reads against. -/
  scope : Scope
  /-- What it found wrong. -/
  problems : Array Problem := #[]
  /-- Where it is in its namespace. -/
  stage : Stage := .before

/-- Reading a file. -/
abbrev CheckM := ReaderT FileText (StateM CheckState)

/-- Record a problem at a piece of syntax. -/
def flag (stx : Syntax) (rule message : String) : CheckM Unit := do
  let f ← read
  let problem := { place := placeOf f.path f.text stx, rule, message }
  modify fun s => { s with problems := s.problems.push problem }

/-- How a message names a piece of syntax that is not allowed. -/
def described (stx : Syntax) : String :=
  match kindNames.lookup stx.getKind with
  | some name => name
  | none =>
    match firstAtom stx with
    | some token => s!"`{token}` ({kindWord stx.getKind})"
    | none => s!"the form {kindWord stx.getKind}"

/-- The child of a node, or `missing` when there is none. -/
def child (stx : Syntax) (i : Nat) : Syntax :=
  stx.getArgs[i]?.getD .missing

/-- The parts of an optional or repeated node: its children, or none when it was not written. -/
def parts (stx : Syntax) : Array Syntax :=
  if stx.getKind == `null then stx.getArgs else #[stx]

/-- A term without the parentheses around it: `((.year))` is `.year`. -/
partial def unparen (stx : Syntax) : Syntax :=
  if stx.getKind == ``Lean.Parser.Term.paren then unparen (child stx 1) else stx

/-! ## Proofs -/

/-- The proofs a case may take, as the lint's messages name them. -/
def proofForms : String := "`by and_intros <;> rfl`, `by decide` or `by decide +kernel`"

/-- The steps of a proof `by …`, when they are one sequence of tactics, as a line or an indented
block writes them. -/
def proofSteps (stx : Syntax) : Option (Array Syntax) := do
  let seq := child stx 1
  guard (seq.getKind == ``Lean.Parser.Tactic.tacticSeq &&
    (child seq 0).getKind == ``Lean.Parser.Tactic.tacticSeq1Indented)
  return parts (child (child seq 0) 0) |>.filter (fun s => !s.isAtom && s.getKind != `null)

/-- The form of a proof, as the report names it: `and_intros <;> rfl`, `decide` or
`decide +kernel`, each a single step written as it is, with nothing before it, inside it or after
it. None for any other proof, which the lint refuses. -/
def proofForm? (stx : Syntax) : Option String := do
  guard (stx.getKind == ``Lean.Parser.Term.byTactic)
  let steps ← proofSteps stx
  guard (steps.size == 1)
  let step := steps[0]!
  if step.getKind == ``Lean.Parser.Tactic.«tactic_<;>_» then
    guard ((child step 0).getKind == ``Lean.Parser.Tactic.tacticAnd_intros &&
      (child step 2).getKind == ``Lean.Parser.Tactic.tacticRfl)
    return "and_intros <;> rfl"
  guard (step.getKind == ``Lean.Parser.Tactic.decide)
  match (parts (child (child step 1) 0)).toList with
  | [] => return "decide"
  | [item] =>
    let positive := child item 0
    guard (item.getKind == ``Lean.Parser.Tactic.configItem &&
      positive.getKind == ``Lean.Parser.Tactic.posConfigItem &&
      (child positive 1).getId == `kernel)
    return "decide +kernel"
  | _ => none

/-- Whether `rfl` cannot prove a statement, by its shape: it is one of the forms in `notByRfl`, or
a conjunction, at any depth, with a part that is. An equality is not, whatever its two sides hold,
nor is a value that Lean reads as "it is true", such as `isPartial x`, which is an equality too. -/
partial def beyondRfl (stx : Syntax) : Bool :=
  let stx := unparen stx
  if stx.getKind == `«term_∧_» then beyondRfl (child stx 0) || beyondRfl (child stx 2)
  else notByRfl.contains stx.getKind

/-- What the lint says of a case proved by `decide` that `and_intros <;> rfl` proves. -/
def needlessDecide : String :=
  "a case that is an equality, or equalities joined by `∧`, is proved by \
    `by and_intros <;> rfl`, not by `decide`, which makes Lean compare the long texts in the \
    answer letter by letter, again in every case. Change the proof alone: no quote, note or gap \
    text needs shortening. If Lean then stops with \"maximum recursion depth\", compare the parts \
    of the answer in separate conjuncts or cases, and tell a maintainer if that does not help. \
    `decide` is for a case with a part `rfl` cannot prove, such as \
    `¬`, `≠` or `∨`: docs/cells.md#how-a-case-is-proved"

/-! ## Constructors written out -/

/-- The fields of a constructor that a cell writes as arguments, in order: the explicit ones that
Core does not fill by itself, such as a working day's `perWeek` but not its proof `ok`. Read from
the constructor's type in the syntax library, so a new constructor of Core needs no table here. -/
def givenFields (info : ConstructorVal) : List Name :=
  let rec go (i : Nat) : Expr → List Name
    | .forallE name type body bi =>
      let rest := go (i + 1) body
      if i < info.numParams || !bi.isExplicit || type.isAppOf ``autoParam ||
          type.isAppOf ``optParam then rest
      else name :: rest
    | _ => []
  go 0 info.type

/-- A constructor of the inductive type `type` applied, such as `.below`, `.workingDay 6` or
`Target.tier "ZZ"`, in parentheses or not: the constructor's full name and what it is given, in
order. `none` for any other term, among them a constructor named through a definition of the
cell's own. -/
def appliedConstructor (scope : Scope) (type : Name) (stx : Syntax) :
    Option (ConstructorVal × Array Syntax) := do
  let stx := unparen stx
  let (head, args) :=
    if stx.getKind == ``Lean.Parser.Term.app then (child stx 0, parts (child stx 1))
    else (stx, #[])
  let ctor ←
    if head.getKind == ``Lean.Parser.Term.dotIdent then some (type ++ (child head 1).getId)
    else if head.isIdent && !scope.isBound head.getId then
      match scope.resolve head.getId with
      | [(n, [])] => some n
      | _ => none
    else none
  let .ctorInfo info ← scope.env.find? ctor | none
  guard (info.induct == type)
  return (info, args)

/-- A constructor of the inductive type `type` written out, such as `.below`, `.workingDay 6` or
`Target.tier "ZZ"`, in parentheses or not: the constructor's last name, and the literal written
for each of its `givenFields`, in order. `none` for any other term, among them a constructor
named through a definition of the cell's own, or given a variable. -/
def writtenOut (scope : Scope) (type : Name) (stx : Syntax) :
    Option (String × List (Name × Syntax)) := do
  let (info, args) ← appliedConstructor scope type stx
  let fields := givenFields info
  guard (fields.length == args.size)
  guard (args.all fun a => a.isNatLit?.isSome || a.isStrLit?.isSome)
  return (info.name.getString!, fields.zip args.toList)

/-- A constructor's name as the report writes it, in kebab case: `workingDay` is `working-day`. -/
def kebab (word : String) : String :=
  word.foldl (fun out c => if c.isUpper then out ++ "-" ++ (toString c.toLower) else out.push c) ""

/-- A period a duration is counted in or a rate is paid per, as the report writes it. -/
structure PeriodUnit where
  /-- The constructor of Core's `Period`, in kebab case, such as `working-day`. -/
  case : String
  /-- The working days in the law's week, for a working day. -/
  perWeek : Option Nat := none
deriving BEq, Inhabited

/-- The period a term writes out, such as `.year` or `.workingDay 6`: a constructor of Core's
`Period` with a numeral for each field it takes. The report knows one such field, a working day's
`perWeek`; a constructor with another is not one it can write, so it is `none` too. -/
def periodUnit? (scope : Scope) (stx : Syntax) : Option PeriodUnit := do
  let (ctor, given) ← writtenOut scope `OWL.Period stx
  let numerals ← given.mapM fun (field, value) => return (field, ← value.isNatLit?)
  match numerals with
  | [] => return { case := kebab ctor }
  | [(`perWeek, n)] => return { case := kebab ctor, perWeek := some n }
  | _ => none

/-- Whether a term writes out a delegated answer's target: a constructor of Core's `Target` with a
string literal for each field, such as `.tier "ZZ"` or `.below`, or `.body` with an actor written
out, a constructor of Core's `Actor` with a string literal for each field, such as
`.body .legislature` or `.body (.other "wage board")`. A body by its name alone, as Core 0.9
took it, such as `.body "wage board"`, is not. -/
def targetWritten (scope : Scope) (stx : Syntax) : Bool :=
  match appliedConstructor scope `OWL.Target stx with
  | some (info, #[actor]) =>
    if info.name == `OWL.Target.body then
      match writtenOut scope `OWL.Actor actor with
      | some (_, given) => given.all fun (_, value) => value.isStrLit?.isSome
      | none => false
    else literals
  | some _ => literals
  | none => false
where
  /-- Whether the target is a constructor of `Target` with a string literal for each field. -/
  literals : Bool :=
    match writtenOut scope `OWL.Target stx with
    | some (_, given) => given.all fun (_, value) => value.isStrLit?.isSome
    | none => false

/-! ## Names -/

/-- Check the words of a field access, such as `answer` in `cell.answer`, or of a leading-dot name,
such as `hour` in `.hour`. Lean chooses the declaration each word means by the type of the value
before it, which the lint does not know, so each must be a word that Core, a topic or the cell
declares (`Scope.allows`). -/
def checkWords (stx : Syntax) (words : List String) : CheckM Unit := do
  let s := (← get).scope
  for word in words do
    unless s.allows word do
      flag stx "name" s!"`.{word}` is not a name that Core, the topics or the cell declares; a \
        field access or a leading-dot name ends in one of theirs, or in a numeral such as `.1`"

/-- Check a name used in a term. -/
def checkName (stx : Syntax) (id : Name) : CheckM Unit := do
  let s := (← get).scope
  if s.isBound id then
    checkWords stx (id.components.drop 1 |>.map (·.toString))
    return
  if id.components.contains `_root_ then
    flag stx "name" s!"`{id}` reaches outside the namespaces a cell reads; drop `_root_`"
    return
  match s.resolve id with
  | [] => flag stx "name" s!"`{id}` names nothing in Lean's library, Core, the topics or the \
      cell's own files"
  | [(n, fields)] =>
    unless s.own.contains n do
      if let some why := libraryNameProblem s.env n then flag stx "name" why
    checkWords stx fields
  | several =>
    flag stx "name" s!"`{id}` could mean any of {several.map (s!"`{·.1}`")}; Lean would choose \
      by type and the lint cannot, so rename the cell's own"

/-- Check a leading-dot name, such as `.hour` or `.determined`: not a structure's constructor, and
words the cell may end a name in. -/
def checkDotIdent (stx : Syntax) : CheckM Unit := do
  let id := (child stx 1).getId
  if id.components.contains `mk then
    flag stx "name" "`.mk` builds a structure without naming its fields; write \
      `{ field := value, … }`"
  else checkWords stx (id.components.map (·.toString))

/-- Check a name a declaration introduces, and add it to the cell's names. A cell's names are plain
words, and none may shadow a name it could otherwise mean. -/
def declare (stx : Syntax) (id : Name) (inside : Name := .anonymous) : CheckM Unit := do
  let s := (← get).scope
  let plain : Bool := match id with
    | .str .anonymous word => !word.isEmpty && word.front.isAlpha &&
        word.all (fun c => c.isAlphanum || c == '_' || c == '\'')
    | _ => false
  unless plain do
    flag stx "name" s!"`{id}` is not a plain name: a cell's names are one word of letters, digits \
      and `_`, declared inside the cell's namespace"
    return
  let full := s.ns ++ inside ++ id
  if inside.isAnonymous then
    match s.libraryFor id with
    | [] => pure ()
    | found =>
      flag stx "shadow" s!"`{id}` would shadow {found.map (s!"`{·}`")}; choose another name"
  else if s.libraryWords.contains id.toString && !s.words.contains id.toString then
    flag stx "shadow" s!"`{id}` is a word Lean's library uses for its own types, which a field \
      access through it could reach; choose another name"
  if s.own.contains full then
    flag stx "name" s!"`{id}` is declared twice"
  modify fun st => { st with scope := { st.scope with own := st.scope.own.insert full } }

/-! ## Terms -/

/-- The form a structure instance with these fields is: the one whose required fields are all
among them and whose fields hold all of them. An instance with other fields is some other
structure, which the build checks; Core's structures have no field a cell may leave out unless the
form lists it as optional. -/
def formOf (fields : List String) : Option Form :=
  forms.find? fun f =>
    f.required.all (fields.contains ·.1) &&
      fields.all (fun x => (f.required ++ f.optional).any (·.1 == x))

/-- The field name and value of a `field := value` in a structure instance, when written so. -/
def fieldParts (field : Syntax) : Option (Name × Syntax) := do
  let lval := child field 0
  guard (lval.getKind == ``Lean.Parser.Term.structInstLVal)
  let name := child lval 0
  guard name.isIdent
  guard (child lval 1).isNone
  let rest := child field 1
  guard (rest.getKind == `null && rest.getNumArgs == 3)
  guard ((child rest 0).isNone && (child rest 1).isNone)
  let definition := child rest 2
  guard (definition.getKind == ``Lean.Parser.Term.structInstFieldDef)
  guard (child definition 1).isNone
  return (name.getId, child definition 2)

/-- The fields of a structure instance, in order. -/
def instanceFields (stx : Syntax) : Array Syntax :=
  (parts (child (child stx 2) 0)).filter (·.getKind == ``Lean.Parser.Term.structInstField)

/-- Whether a term is a string literal. -/
def isText (stx : Syntax) : Bool := stx.getKind == `str

/-- Whether a term is a natural-number literal. -/
def isNumber (stx : Syntax) : Bool := stx.getKind == `num

/-- What the lint says of a period that is not a constructor of `Period` written out. -/
def notWrittenOut (field : Name) (form : String) : String :=
  s!"`{field}` of a {form} is a constructor of `Period` written out, with a numeral for the \
    working days in a week, such as `.year` or `.workingDay 6`"

mutual

/-- Check a term of a strict file. -/
partial def checkTerm (stx : Syntax) : CheckM Unit := do
  match stx with
  | .missing => flag stx "parse" "the file does not parse here"
  | .atom _ v =>
    unless cellTokens.contains v do
      flag stx "term" s!"`{v}` is not allowed in {(← read).role.described}"
  | .ident _ _ id _ => checkName stx id
  | .node _ k args =>
    if literalKinds.contains k then return
    if k == ``Lean.Parser.Term.dotIdent then checkDotIdent stx
    else if k == ``Lean.Parser.Term.structInst then checkInstance stx
    else if k == ``Lean.Parser.Term.fun then checkFun stx
    else if k == ``Lean.Parser.Term.byTactic then checkProof stx
    else if k == ``Lean.Parser.Term.proj then
      checkTerm (child stx 0)
      let field := child stx 2
      unless field.getKind == `fieldIdx do
        checkWords field (field.getId.components.map (·.toString))
    else if k == ``Lean.Parser.Term.optEllipsis then
      unless args.all (·.isNone) do
        flag stx "term" "`..` leaves fields to their defaults; write every field"
    else if termKinds.contains k then
      for a in args do checkTerm a
    else flag stx "term" s!"{described stx} is not allowed in {(← read).role.described}"

/-- Check a structure instance: no `with`, every field written `field := value`, and the literal
fields of its form written as literals. -/
partial def checkInstance (stx : Syntax) : CheckM Unit := do
  unless (child stx 1).isNone do
    flag stx "term" "`with` copies another value's fields; write every field"
  checkTerm (child stx 3)
  checkTerm (child stx 4)
  let mut named : Array (Name × Syntax × Syntax) := #[]
  for field in instanceFields stx do
    match fieldParts field with
    | some (name, value) =>
      checkTerm value
      named := named.push (name, value, field)
    | none => flag field "term" "write each field as `field := value`"
  let names := named.toList.map (·.1.toString)
  if let some form := formOf names then
    let allowed := form.required ++ form.optional
    for (name, value, _) in named do
      match allowed.lookup name.toString with
      | none => pure ()
      | some .text =>
        unless isText value do
          flag value "literal" s!"`{name}` of a {form.name} is written as a string literal"
      | some .number =>
        unless isNumber value do
          flag value "literal" s!"`{name}` of a {form.name} is written as a number"
      | some .period =>
        unless (periodUnit? (← get).scope value).isSome do
          flag value "literal" (notWrittenOut name form.name)
      | some .per =>
        match periodUnit? (← get).scope value with
        | none => flag value "literal" (notWrittenOut name form.name)
        | some unit =>
          if unit.case == durationOnly then
            flag value "literal" s!"`{name}` of a {form.name} is never `.unqualifiedDay`: a rate \
              per day counts no days, so it is per `.day`, whichever day it is"
      | some .term => pure ()

/-- Check a function: `fun x _ => body`, with plain names or `_` for its parameters. -/
partial def checkFun (stx : Syntax) : CheckM Unit := do
  let body := child stx 1
  unless body.getKind == ``Lean.Parser.Term.basicFun do
    flag stx "term" "a function is written `fun x _ => …`, without matching on its arguments"
    return
  unless (child body 1).isNone do
    flag body "term" "a function's parameters take no type here"
  let mut bound : List Name := []
  for b in parts (child body 0) do
    if b.isIdent then bound := b.getId :: bound
    else unless b.getKind == ``Lean.Parser.Term.hole do
      flag b "term" "a function's parameters are plain names or `_`"
  let saved := (← get).scope.bound
  modify fun s => { s with scope := { s.scope with bound := bound ++ saved } }
  checkTerm (child body 3)
  modify fun s => { s with scope := { s.scope with bound := saved } }

/-- Check a proof: `by and_intros <;> rfl`, `by decide` or `by decide +kernel`, and nothing else.
`proofForm?` says which proofs pass; this says why any other does not. -/
partial def checkProof (stx : Syntax) : CheckM Unit := do
  if (proofForm? stx).isSome then return
  let wrong := s!"a proof is {proofForms}, and nothing else"
  let some steps := proofSteps stx | flag stx "tactic" wrong
  unless steps.size == 1 do
    flag stx "tactic" wrong
    return
  let step := steps[0]!
  unless step.getKind == ``Lean.Parser.Tactic.decide do
    flag step "tactic" s!"{described step} is not allowed: {wrong}"
    return
  match (parts (child (child step 1) 0)).toList with
  | [item] => flag item "tactic" s!"`decide` takes no option but `+kernel`: {wrong}"
  | _ => flag step "tactic" s!"`decide` takes no option but `+kernel`: {wrong}"

end

/-! ## Declarations -/

/-- Check a declaration's modifiers: a doc comment, and nothing else. -/
def checkModifiers (mods : Syntax) : CheckM Unit := do
  for i in [1:mods.getNumArgs] do
    let m := child mods i
    unless m.isNone do
      let shown := described (parts m |>.getD 0 m)
      flag m "modifier" s!"{shown} is not allowed in {(← read).role.described}: a declaration \
        takes no modifier but a doc comment"

/-- Check a signature: no parameters, and a type if one is written. -/
def checkSignature (sig : Syntax) (what : String) : CheckM Unit := do
  unless (child sig 0).isNone do
    flag sig "declaration" s!"{what} takes no parameters; write a function as `fun x => …`"
  let type := child sig 1
  if type.getKind == ``Lean.Parser.Term.typeSpec then checkTerm (child type 1)
  else for spec in parts type do checkTerm (child spec 1)

/-- Check the arms of a definition by cases: each names a constructor, so none answers for cases the
cell never names. -/
def checkArms (alts : Syntax) : CheckM Unit := do
  for alt in parts (child alts 0) do
    for patterns in parts (child alt 1) do
      for pattern in parts patterns do
        if pattern.getKind == ``Lean.Parser.Term.dotIdent then checkDotIdent pattern
        else if pattern.isAtom then pure ()
        else if pattern.getKind == ``Lean.Parser.Term.hole || pattern.isIdent then
          flag pattern "wildcard" "an arm answers for every case it does not name; name each \
            constructor in its own arm"
        else flag pattern "term" "an arm names one constructor, as `| .name => …`"
    checkTerm (child alt 3)

/-- Check the value of a `def` or `abbrev`. -/
def checkValue (value : Syntax) : CheckM Unit := do
  let k := value.getKind
  if k == ``Lean.Parser.Command.declValSimple then
    checkTerm (child value 1)
    unless (child (child value 2) 0).isNone && (child (child value 2) 1).isNone do
      flag (child value 2) "term" "`termination_by` and `decreasing_by` are not allowed"
    unless (child value 3).isNone do
      flag (child value 3) "term" "`where` is not allowed; declare each value on its own"
  else if k == ``Lean.Parser.Command.declValEqns then
    let alts := child value 0
    checkArms (child alts 0)
    for i in [1:alts.getNumArgs] do
      let extra := child alts i
      unless extra.isNone || (extra.getKind == ``Lean.Parser.Termination.suffix &&
          extra.getArgs.all (·.isNone)) do
        flag extra "term" "`where`, `termination_by` and `decreasing_by` are not allowed"
  else flag value "declaration" "write the value as `:= …`"

/-- The types a signature writes, such as a field's: the term after `:`. -/
def signatureTypes (sig : Syntax) : Array Syntax :=
  let type := child sig 1
  if type.getKind == ``Lean.Parser.Term.typeSpec then #[child type 1]
  else (parts type).map (child · 1)

/-- Whether a term is a name that resolves to the cell's own type `full`. -/
def namesOwn (full : Name) (stx : Syntax) : CheckM Bool := do
  unless stx.isIdent do return false
  return ((← get).scope.resolve stx.getId).any (· == (full, []))

/-- Whether a term names the cell's own type `full` anywhere in it. -/
partial def mentions (full : Name) (stx : Syntax) : CheckM Bool := do
  if ← namesOwn full stx then return true
  stx.getArgs.anyM (mentions full)

/-- Whether the type of a constructor's argument or of a field holds the type `full` inside
another type, as `List T` or `Option (List T)` does: it names `full` other than as the whole
type, which is plain recursion. -/
def holdsInside (full : Name) (type : Syntax) : CheckM Bool := do
  let type := unparen type
  return !(← namesOwn full type) && (← mentions full type)

/-- Check the classes a `Local` type derives. `holder` is the type's name when it holds itself
inside another type: Lean 4.36 cannot derive `DecidableEq` for such a type and derives `Repr` for
it with a `partial def` (`Lean.Elab.Deriving.mkContext` sets `usePartial` for a nested type), which
the compiled-code audit rejects after the build, so the type derives nothing. -/
def checkDeriving (stx : Syntax) (holder : Option Name := none) : CheckM Unit := do
  let clause := child stx 0
  if clause.isNone then return
  if let some name := holder then
    flag clause "deriving" s!"`{name}` holds itself inside another type, so it derives nothing: \
      Lean cannot derive `DecidableEq` for it, and derives `Repr` with a `partial def`, which the \
      compiled-code audit rejects after the build"
    return
  for c in parts (child clause 1) do
    if c.getKind != ``Lean.Parser.Command.derivingClass then continue
    let cls := child c 1
    unless (child c 0).isNone && cls.isIdent && derivable.contains cls.getId do
      flag c "deriving" s!"a cell's types derive only {derivable.map (s!"`{·}`")}"

/-- Check a `structure`: fields written `name : Type`, no parameters, parents or defaults. -/
def checkStructure (stx : Syntax) : CheckM Unit := do
  unless (child stx 0).getKind == ``Lean.Parser.Command.structureTk do
    flag stx "command" "a cell declares no `class`"
  let id := child (child stx 1) 0
  checkSignature (child stx 2) "a structure"
  unless (child stx 3).isNone do
    flag (child stx 3) "declaration" "a cell's structure extends nothing"
  declare id id.getId
  let full := (← get).scope.ns ++ id.getId
  let mut holds := false
  let body := child stx 4
  unless body.isNone do
    unless (child body 1).isNone do
      flag (child body 1) "declaration" "a cell's structure keeps Lean's constructor"
    for field in parts (child (child body 2) 0) do
      if field.getKind != ``Lean.Parser.Command.structSimpleBinder then
        flag field "declaration" "write each field as `name : Type`, with a doc comment"
        continue
      checkModifiers (child field 0)
      checkSignature (child field 2) "a field"
      for type in signatureTypes (child field 2) do
        if ← holdsInside full type then holds := true
      unless (child field 3).isNone do
        flag (child field 3) "declaration" "a field has no default; the facts are written in full"
      declare (child field 1) (child field 1).getId id.getId
  checkDeriving (child stx 5) (if holds then some id.getId else none)

/-- Check an `inductive`: constructors with no modifiers, and plain arguments. -/
def checkInductive (stx : Syntax) : CheckM Unit := do
  let id := child (child stx 1) 0
  checkSignature (child stx 2) "an inductive type"
  declare id id.getId
  let full := (← get).scope.ns ++ id.getId
  let mut holds := false
  for ctor in parts (child stx 4) do
    checkModifiers (child ctor 2)
    let sig := child ctor 4
    for binder in parts (child sig 0) do
      let type := child binder 2
      if binder.getKind != ``Lean.Parser.Term.explicitBinder || !(child binder 3).isNone ||
          type.isNone then
        flag binder "declaration" "a constructor's arguments are written `(name : Type)`"
      else
        checkTerm (child type 1)
        if ← holdsInside full (child type 1) then holds := true
    unless (child sig 1).isNone do
      flag sig "declaration" "a constructor's type is not written"
    declare (child ctor 3) (child ctor 3).getId id.getId
  for i in [5, 7] do
    unless (child stx i).isNone do
      flag (child stx i) "declaration" "computed fields and `monotonicity_by` are not allowed"
  checkDeriving (child stx 6) (if holds then some id.getId else none)

/-- Check a declaration of a strict file. -/
def checkDeclaration (cmd : Syntax) : CheckM Unit := do
  let f ← read
  checkModifiers (child cmd 0)
  let decl := child cmd 1
  let k := decl.getKind
  unless (← get).stage == .inside do
    flag cmd "namespace" "declarations go between the file's `namespace` and its `end`"
  unless (declarationsFor f.role).any (·.1 == k) do
    let word := (declarationWords.lookup k).getD (kindWord k)
    flag decl "command" s!"`{word}` is not allowed in {f.role.described}"
    return
  if k == ``Lean.Parser.Command.structure then checkStructure decl
  else if k == ``Lean.Parser.Command.inductive then checkInductive decl
  else
    let id := child (child decl 1) 0
    unless (child (child decl 1) 1).isNone do
      flag (child decl 1) "declaration" "a cell's declarations take no universe parameters"
    if k == ``Lean.Parser.Command.theorem then
      checkSignature (child decl 2) "a case"
      let value := child decl 3
      let proof := child value 1
      if value.getKind == ``Lean.Parser.Command.declValSimple &&
          proof.getKind == ``Lean.Parser.Term.byTactic then
        checkValue value
        let decided := (proofForm? proof).any (· != "and_intros <;> rfl")
        if decided && !(signatureTypes (child decl 2)).any beyondRfl then
          flag proof "proof" needlessDecide
      else flag value "proof" s!"a case is proved by {proofForms}"
    else
      checkSignature (child decl 2) "a definition"
      checkValue (child decl 3)
      if k == ``Lean.Parser.Command.definition then
        unless (child decl 4).isNone do
          flag (child decl 4) "deriving" "a definition derives nothing"
    declare id id.getId

/-! ## Commands -/

/-- Check a command of a strict file. -/
def checkStrictCommand (cmd : Syntax) : CheckM Unit := do
  let f ← read
  let k := cmd.getKind
  let s ← get
  if k == ``Lean.Parser.Command.moduleDoc || k == ``Lean.Parser.Command.eoi then return
  if s.stage == .after then
    flag cmd "namespace" "nothing follows the file's `end`"
  if k == ``Lean.Parser.Command.namespace then
    let id := (child cmd 1).getId
    if s.stage != .before then flag cmd "namespace" "a file opens one namespace"
    else if id != s.scope.ns then
      flag cmd "namespace" s!"this file's namespace is `{s.scope.ns}`, from its folder"
    modify fun st => { st with stage := .inside }
  else if k == ``Lean.Parser.Command.end then
    let id := (parts (child cmd 1)).getD 0 .missing
    unless s.stage == .inside && id.isIdent && id.getId == s.scope.ns do
      flag cmd "namespace" s!"the file ends with `end {s.scope.ns}`"
    modify fun st => { st with stage := .after }
  else if k == ``Lean.Parser.Command.open then
    let what := child cmd 1
    unless what.getKind == ``Lean.Parser.Command.openSimple do
      flag cmd "command" "write `open A B`, without `hiding`, `renaming`, `scoped` or `( )`"
      return
    for ns in parts (child what 0) do
      if openable s.scope.env ns.getId then
        modify fun st => { st with scope := { st.scope with
          opens := st.scope.opens ++ [.simple ns.getId []] } }
      else
        flag ns "command" s!"`open {ns.getId}`: {f.role.described} opens only `OWL` and the \
          topics' namespaces"
  else if k == ``Lean.Parser.Command.declaration then checkDeclaration cmd
  else
    flag cmd "command" s!"{described cmd} is not allowed in {f.role.described}"

/-- The kinds of the syntax category `tactic` in the syntax library: every tactic it can parse. -/
def tacticKinds (env : Environment) : NameSet :=
  match (Parser.parserExtension.getState env).categories.find? `tactic with
  | some category => category.kinds.foldl (fun found k _ => found.insert k) {}
  | none => {}

/-- Check the tactics and options inside a command of Core, a topic or a query. -/
partial def checkLibraryParts (tactics : NameSet) (stx : Syntax) : CheckM Unit := do
  match stx with
  | .node _ k args =>
    if tactics.contains k && !libraryTactics.contains k then
      flag stx "tactic" s!"{described stx} is not among the tactics Core, topics and queries use"
    if k == ``Lean.Parser.Tactic.posConfigItem || k == ``Lean.Parser.Tactic.valConfigItem then
      if args.any (fun a => a.isIdent && a.getId == `native) then
        flag stx "tactic" "`native` runs compiled code while the package builds"
    if k == ``Lean.Parser.Command.declaration || k == ``Lean.Parser.Command.in then
      flag stx "command" "a declaration or `in` inside another command is not allowed"
    if let some why := notForLibrary.lookup k then flag stx "term" why
    for a in args do checkLibraryParts tactics a
  | _ => pure ()

/-- Check an `open` of Core, a topic or a query: `open A B` of namespaces under `OWL` only, so that
no scoped syntax of Lean's library is switched on, which the lint would not see. -/
def checkLibraryOpen (cmd : Syntax) : CheckM Unit := do
  let what := child cmd 1
  unless what.getKind == ``Lean.Parser.Command.openSimple do
    flag cmd "command" "write `open A B`, without `hiding`, `renaming`, `scoped` or `( )`"
    return
  for ns in parts (child what 0) do
    unless (`OWL).isPrefixOf ns.getId do
      flag ns "command" s!"`open {ns.getId}`: {(← read).role.described} opens only namespaces \
        under `OWL`"


/-- Check the modifiers of a declaration of Core, a topic or a query: a doc comment, attributes from
`libraryAttributes`, `private` and `protected`. -/
def checkLibraryModifiers (mods : Syntax) : CheckM Unit := do
  for attrs in parts (child mods 1) do
    for instance_ in parts (child attrs 1) do
      if instance_.getKind != ``Lean.Parser.Term.attrInstance then continue
      let attr := child instance_ 1
      let name := match firstAtom attr with
        | some word => word.toName
        | none => .anonymous
      unless libraryAttributes.contains name do
        flag attr "attribute" s!"`@[{name}]` is not among the attributes Core, topics and queries \
          use: {libraryAttributes.map (s!"`{·}`")}"
  for i in [4:mods.getNumArgs] do
    let m := child mods i
    unless m.isNone do
      flag m "modifier" s!"{described (parts m |>.getD 0 m)} is not allowed: it runs code or \
        leaves it unchecked"

/-- Check a command of Core, a topic or a query. -/
partial def checkLibraryCommand (tactics : NameSet) (cmd : Syntax) : CheckM Unit := do
  let f ← read
  let k := cmd.getKind
  if k == ``Lean.Parser.Command.declaration then
    checkLibraryModifiers (child cmd 0)
    let decl := child cmd 1
    if (child decl 0).getKind == ``Lean.Parser.Command.classTk then pure ()
    else unless (declarationsFor f.role).any (·.1 == decl.getKind) do
      let word := (declarationWords.lookup decl.getKind).getD (kindWord decl.getKind)
      flag decl "command" s!"`{word}` is not allowed in {f.role.described}"
    for a in decl.getArgs do checkLibraryParts tactics a
  else if k == ``Lean.Parser.Command.in then
    let first := child cmd 0
    if first.getKind == ``Lean.Parser.Command.open then checkLibraryOpen first
    else flag cmd "command" s!"{described first} … in is not allowed"
    checkLibraryCommand tactics (child cmd 2)
  else if k == ``Lean.Parser.Command.open then checkLibraryOpen cmd
  else if k == ``Lean.Parser.Command.attribute then
    let mut attrs : Array Syntax := #[]
    for a in parts (child cmd 2) do
      if a.getKind == ``Lean.Parser.Term.attrInstance then attrs := attrs.push a
    for a in attrs do
      let name := (firstAtom (child a 1)).getD ""
      unless libraryAttributes.contains name.toName do
        flag a "attribute" s!"`{name}` is not among the attributes Core, topics and queries use"
  else if libraryCommands.contains k then
    for a in cmd.getArgs do checkLibraryParts tactics a
  else
    flag cmd "command" s!"{described cmd} is not allowed in {f.role.described}: it adds syntax, \
      runs code or changes how Lean checks"

end OWL.Audit.Lint
