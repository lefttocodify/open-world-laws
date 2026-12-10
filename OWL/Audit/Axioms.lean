import OWL.Audit.Modules

/-!
# The axiom audit

`lake exe owl-audit axioms` checks that every declaration of the package rests on Lean's three
standard axioms, `propext`, `Classical.choice` and `Quot.sound`, and on nothing else. A declaration
that rests on any other axiom is a finding: the axiom behind an unfinished proof, the one that
`native_decide` adds to trust compiled code, or one that a file declares itself.

The audit loads the compiled environment of every module under `OWL/` except its own (`OWL.Audit`),
and checks every declaration that one of those modules defines. A declaration belongs to the module
that defines it, whatever its name, so a declaration outside the `OWL` namespace, a private one and
one that Lean generates are all checked.

The axioms of a declaration are found as Lean's own collector finds them, through the declarations
its type and value mention and an inductive type's constructors, but from the declarations
themselves: the lists of axioms that Lean stores in compiled files are not read. Declarations that
mention each other, such as an inductive type and its constructors, are grouped first (Tarjan's
algorithm), so each gets the axioms of its whole group, and each group is walked once.

The audit prints the axioms of every theorem with a doc comment, which every case has, then the
totals. Its exit status is 1 when a module has no compiled file or a declaration rests on another
axiom, and 0 otherwise.
-/

namespace OWL.Audit

open Lean

/-- The axioms a declaration may rest on. -/
def allowedAxioms : List Name :=
  [``propext, ``Classical.choice, ``Quot.sound]

/-- The declarations whose axioms a declaration takes on, as Lean's own collector reads them: those
its type and value mention, and an inductive type's constructors. -/
def mentions : ConstantInfo → Array Name
  | .axiomInfo v => v.type.getUsedConstants
  | .defnInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .thmInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .opaqueInfo v => v.type.getUsedConstants ++ v.value.getUsedConstants
  | .quotInfo _ => #[]
  | .ctorInfo v => v.type.getUsedConstants
  | .recInfo v => v.type.getUsedConstants
  | .inductInfo v => v.type.getUsedConstants ++ v.ctors.toArray

/-- The state of the walk over declarations, in Tarjan's algorithm. -/
structure Walk where
  /-- The position at which each declaration was reached. -/
  order : Std.HashMap Name Nat := {}
  /-- The earliest position still on the stack that each declaration reaches. -/
  low : Std.HashMap Name Nat := {}
  /-- The declarations reached whose group is not finished, the latest last. -/
  stack : Array Name := #[]
  /-- The axioms each declaration of a finished group rests on, sorted. -/
  axioms : Std.HashMap Name (Array Name) := {}

/-- Reach a declaration and every declaration it mentions, finishing each group that closes. -/
partial def walk (env : Environment) (n : Name) : StateM Walk Unit := do
  if (← get).order.contains n then return
  let position := (← get).order.size
  modify fun s => { s with
    order := s.order.insert n position
    low := s.low.insert n position
    stack := s.stack.push n }
  for m in (env.find? n).map mentions |>.getD #[] do
    let reached := (← get).order.contains m
    unless reached do walk env m
    let s ← get
    -- A declaration still unfinished is on the stack, in the group that `n` belongs to.
    unless s.axioms.contains m do
      let reach := if reached then s.order.getD m position else s.low.getD m position
      set { s with low := s.low.insert n (min (s.low.getD n position) reach) }
  let s ← get
  if s.low.getD n position == position then
    -- `n` closes a group: itself and every declaration above it on the stack.
    let mut stack := s.stack
    let mut group : Array Name := #[]
    repeat
      match stack.back? with
      | none => break
      | some top =>
        stack := stack.pop
        group := group.push top
        if top == n then break
    let members : NameSet := group.foldl (·.insert ·) {}
    let mut found : NameSet := {}
    for member in group do
      if let some info := env.find? member then
        if info matches .axiomInfo _ then
          found := found.insert member
        for m in mentions info do
          unless members.contains m do
            found := (s.axioms.getD m #[]).foldl (·.insert ·) found
    let sorted := found.toArray.qsort Name.lt
    set { s with
      stack
      axioms := group.foldl (fun axioms member => axioms.insert member sorted) s.axioms }

/-- The axioms each of the given declarations rests on, in the order given. -/
def axiomsOf (env : Environment) (names : Array Name) : Array (Name × Array Name) :=
  let walked := Id.run ((names.forM (walk env)).run {}) |>.2
  names.map fun n => (n, walked.axioms.getD n #[])

/-- A declaration's name as a reader knows it: a private one by its own name, marked private. -/
def shown (n : Name) : String :=
  match privateToUserName? n with
  | some name => s!"{name} (private)"
  | none => toString n

/-- Run the axiom audit from the package root, print what it finds and return the exit status. -/
def runAxioms : IO UInt32 := do
  let modules ← packageModules
  if modules.isEmpty then
    IO.eprintln s!"error: no module in {sourceFolder}/; run owl-audit from the package root"
    return 1
  let missing ← uncompiled modules
  for m in missing do
    IO.eprintln s!"error: {m.name} ({m.source}) has no compiled file, {m.compiled}: \
      the build left it out"
  unless missing.isEmpty do
    IO.eprintln s!"{missing.size} of {modules.size} modules have no compiled file"
    return 1
  let checked := (modules.filter (!isAudit ·.name)).map (·.name)
  let env ← loadModules checked
  let names := env.header.moduleNames
  let own : Std.HashSet Nat := (Array.range names.size).foldl (init := {}) fun own i =>
    if checked.contains names[i]! then own.insert i else own
  let moduleOf (n : Name) : Name :=
    (env.getModuleIdxFor? n).bind (names[·.toNat]?) |>.getD .anonymous
  let declarations := env.constants.fold (init := #[]) fun found n _ =>
    if (env.getModuleIdxFor? n).any (own.contains ·.toNat) then found.push n else found
  let declarations := declarations.qsort (fun a b => a.toString < b.toString)
  let mut bad := 0
  let mut theorems := 0
  for (n, axioms) in axiomsOf env declarations do
    let others := axioms.filter (!allowedAxioms.contains ·)
    if !others.isEmpty then
      bad := bad + 1
      IO.eprintln s!"error: {shown n}, in {moduleOf n}, depends on {others.toList.map shown}, \
        which is not allowed"
    else if (env.find? n).any (· matches .thmInfo _) && (← findDocString? env n).isSome then
      theorems := theorems + 1
      IO.println s!"{shown n}: {axioms.toList}"
  if bad == 0 then
    IO.println s!"{declarations.size} declarations in {checked.size} modules checked, \
      {theorems} documented theorems among them; none depends on an axiom outside \
      {allowedAxioms}"
    return 0
  IO.eprintln s!"{bad} of {declarations.size} declarations depend on an axiom outside \
    {allowedAxioms}"
  return 1

end OWL.Audit
