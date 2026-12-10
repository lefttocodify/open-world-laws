import OWL.Audit.Lint.Tables

/-!
# Which declaration a name means

A cell names its own declarations, Core's and its topic's. The lint finds which one each name
means the way Lean does, without elaborating anything: from the namespace the file is in, the
namespaces it opens, and the declarations that exist. Those are the declarations of the syntax
library, which holds Lean's library, Core and the topics as `main` builds them, and those the
cell's own files declare.

Lean tries the longest prefix of a dotted name first, so `cell.answer` is the declaration `cell`
followed by the field `answer`. At each prefix it looks in the current namespace and the
namespaces around it, then at the name as written, then in the opened namespaces. The lint does the
same, and goes further in one way: where a name could mean more than one declaration, Lean would
choose by type, and the lint cannot, so it rejects the name. That is also how a cell's own
declaration that would shadow one of Core's is caught.

The words after the first, in `cell.answer` or `(cell.fire d f).2.isDetermined`, and the word of a
leading-dot name such as `.hour`, are the one place where Lean chooses a declaration by the type of
a value, which the lint does not know. So each such word must be one that Core, a topic or the cell
itself declares (`declaredWords`), or a numeral such as the `1` of `.1`. A word that Lean's library
also uses, such as `map`, still reaches Lean's declaration when the value is one of Lean's types;
`docs/lint.md` says why that is left open.
-/

namespace OWL.Audit.Lint

open Lean

/-- What a file's names are read against. -/
structure Scope where
  /-- The declarations of the syntax library. -/
  env : Environment
  /-- The namespace the file's declarations are in. -/
  ns : Name := .anonymous
  /-- The namespaces the file opens, in order. -/
  opens : List OpenDecl := []
  /-- The full names the cell's own files declare, those of earlier files included. -/
  own : NameSet := {}
  /-- Variables bound by the functions around the term being read. -/
  bound : List Name := []
  /-- The words Core and the topics declare, which a field access or a leading-dot name may end
  in: `declaredWords` of the build the names come from. -/
  words : Std.HashSet String := {}
  /-- The words Lean's library declares for its own types, such as `length` of `List.length`,
  which a cell's own fields and constructors may not take: `libraryWords` of that build. -/
  libraryWords : Std.HashSet String := {}

/-- The namespace and every namespace around it, innermost first, ending with the root. -/
def Scope.namespaces (s : Scope) : List Name :=
  let rec around : Name → List Name
    | .anonymous => [.anonymous]
    | n@(.str p _) => n :: around p
    | n@(.num p _) => n :: around p
  around s.ns

/-- The cell's own declarations that a name written without its fields could mean. -/
def Scope.ownFor (s : Scope) (id : Name) : List Name :=
  let inNamespaces := s.namespaces.filterMap fun ns =>
    let full := ns ++ id
    if s.own.contains full then some full else none
  let opened := s.opens.filterMap fun
    | .simple ns _ => if s.own.contains (ns ++ id) then some (ns ++ id) else none
    | .explicit idOpen full => if idOpen == id && s.own.contains full then some full else none
  (inNamespaces ++ opened).eraseDups

/-- The declarations of the syntax library that a name written without its fields could mean,
as Lean resolves it. -/
def Scope.libraryFor (s : Scope) (id : Name) : List Name :=
  (ResolveName.resolveGlobalName s.env {} s.ns s.opens id).filterMap fun (n, fields) =>
    if fields.isEmpty then some n else none

/-- What a dotted name means: each declaration it could name, with the fields written after it.
The longest prefix that names anything wins, as in Lean. -/
def Scope.resolve (s : Scope) (id : Name) : List (Name × List String) :=
  let rec loop (prefix_ : Name) (fields : List String) (fuel : Nat) :
      List (Name × List String) :=
    match fuel, prefix_ with
    | 0, _ => []
    | fuel + 1, .str p last =>
      let found := s.ownFor prefix_ ++ s.libraryFor prefix_
      if found.isEmpty then loop p (last :: fields) fuel
      else found.eraseDups.map (·, fields)
    | _, _ => []
  loop id [] (id.components.length + 1)

/-- Whether the name is a variable bound by a function around it, or a field of one. -/
def Scope.isBound (s : Scope) (id : Name) : Bool :=
  match id.components with
  | first :: _ => s.bound.contains first
  | [] => false

/-- Why a cell may not use a declaration of the syntax library, or `none` when it may. A cell uses
Core's and its topic's declarations, which are under `OWL`, and the few of Lean's own in
`leanNames`. It writes a structure out field by field, so a structure's constructor is not for it.
-/
def libraryNameProblem (env : Environment) (n : Name) : Option String :=
  if leanNames.contains n then none
  else if (`OWL).isPrefixOf n then
    match notForCells.find? (fun (banned, _) => banned.isPrefixOf n) with
    | some (_, why) => some why
    | none =>
      match env.find? n with
      | some (.ctorInfo info) =>
        if isStructure env info.induct then
          some s!"`{n}` builds a structure without naming its fields; write \
            `\{ field := value, … }`"
        else none
      | _ => none
  else some s!"`{n}` is not a name a cell may use: a cell uses its own names, Core's, its \
    topic's and {leanNames.map (s!"`{·}`")}"

/-- Every namespace a module of the syntax library declares something in, below `OWL`, such as
`OWL.Topics.Labor.MinimumWage.V1`. These are the namespaces a cell may open. -/
def openable (env : Environment) (ns : Name) : Bool :=
  ns == `OWL || ((`OWL.Topics).isPrefixOf ns && env.isNamespace ns)

/-- Whether Lean made a declaration itself, for a type or a proof, rather than an author writing
it: recursors and the other eliminators, `noConfusion`, matchers, instances, theorems, and every
name Lean marks as an internal detail. -/
def generated (env : Environment) (n : Name) (info : ConstantInfo) : Bool :=
  n.isInternalDetail || info matches .thmInfo _ || info matches .recInfo _ ||
    isAuxRecursor env n || isNoConfusion env n || Meta.isMatcherCore env n ||
    Meta.isInstanceCore env n

/-- The words a field access or a leading-dot name may end in, from a build of Core and the topics:
the last word of every constructor, structure field and documented declaration under `OWL` that
Lean did not make itself (`generated`). Core and the topics give every declaration of theirs a doc
comment, and Lean gives the declarations it makes for each type, such as `ctorIdx` and `repr`,
none. -/
def declaredWords (env : Environment) : IO (Std.HashSet String) := do
  let mut words : Std.HashSet String := {}
  for (n, info) in env.constants.toList do
    unless (`OWL).isPrefixOf n do continue
    let .str _ word := n | continue
    if generated env n info then continue
    if info matches .ctorInfo _ || env.isProjectionFn n || (← findDocString? env n).isSome then
      words := words.insert word
  return words

/-- The words Lean's library declares for its own types, from a build: the last word of every
declaration outside `OWL` that sits in a namespace, such as `length` of `List.length`, and that
Lean did not make itself. A field access on a value of one of Lean's types reaches such a
declaration. -/
def libraryWords (env : Environment) : Std.HashSet String :=
  env.constants.fold (init := {}) fun words n info =>
    match n with
    | .str (.str _ _) word =>
      if (`OWL).isPrefixOf n || generated env n info then words else words.insert word
    | _ => words

/-- Whether a word may end a field access or a leading-dot name: Core or a topic declares it, or
the cell's own files declare it as a field or a constructor of one of its types. A cell's own
definition is never reached that way, so its name does not count. -/
def Scope.allows (s : Scope) (word : String) : Bool := Id.run do
  if s.words.contains word then return true
  for n in s.own do
    if let .str inside w := n then
      if w == word && inside != s.ns then return true
  return false

end OWL.Audit.Lint
