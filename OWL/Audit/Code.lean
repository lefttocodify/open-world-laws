import OWL.Audit.Modules

/-!
# The compiled-code audit

`lake exe owl-audit code` checks that Lean compiled every declaration of the package from the
definition that the kernel checked, and from nothing else. The kernel reads definitions and never
compiled code; evaluation, as the data export does it, runs compiled code. A declaration compiled
from something else would show the kernel one value in its cases and give the export another. The
lint refuses every form that does this in a cell, and this audit refuses it again in the compiled
files, so that a file which gets past the lint is still stopped.

These are the ways Lean 4.36 gives a declaration other compiled code than its definition, read from
its sources (`Lean/Compiler/`, `Lean/Elab/PreDefinition/`), and the audit refuses each in every
module under `OWL/` but its own:

- `@[implemented_by f]`, which compiles `f` in its place. Computed fields of a structure and the
  `unsafe` term use it too.
- `@[extern]`, which runs code outside Lean in its place, and `@[export]`, which gives its code a
  name that code outside Lean calls.
- `@[csimp]`, a theorem `f = g` that compiles `g` wherever code calls `f`, in every module that
  imports the theorem's.
- `initialize`, `builtin_initialize` and `@[init]`, code that runs when a module is loaded.
- An `unsafe` declaration, which the kernel does not hold to its rules, and an opaque one, which
  the kernel never unfolds. `opaque` and `partial def` make opaque declarations, and Lean compiles
  a `partial def` from a definition the kernel only reads for its type. Lean derives `Repr` with a
  `partial def` for a type that holds itself inside another type, so that is refused too.
- A definition `f._unsafe_rec`. Lean compiles a recursive definition `f` from `f._unsafe_rec`, a
  partial definition that it makes from the same equations as `f`. One that Lean made so is
  allowed; any other declaration of that name is refused, since Lean would compile `f` from it.
- Compiled code that a module's file holds for a declaration of another module, or that calls code
  outside Lean, however it got there.
- A module of Lean's module system (`module`), whose compiled code is in a file of its own, and a
  module that imports anything but Lean's `Init` and the package's own modules outside the audit:
  with Lean's meta-programming library, a command could write compiled code of its own.

The audit reads every declaration and every entry that a module's compiled file holds, whatever its
name, so a private declaration and one that Lean generates are read too. It reads them as data and
runs none of them. It does not compile the definitions again to compare the code: a build that ran
code could write other code for a definition in its module's compiled file, with nothing there to
show it, and only the lint keeps a build from running code.

Lean makes one of these forms itself, for every inductive type of more than one constructor, a
cell's among them (`Lean/Meta/Constructions/CtorIdx.lean`): `T.ctorIdx`, which gives the index of a
value's constructor, is compiled as `T.ctorIdx._impl`, an unsafe definition that reads the index
from the tag the value carries in memory. The audit allows that pair, in every module, only when
both declarations are exactly what Lean makes. Core and the topics need no other form, so there is
no other allowance. Its exit status is 1 when a module has no compiled file or holds one of these
forms, and 0 otherwise.
-/

namespace OWL.Audit

open Lean

/-- A module's entries in one of Lean's extensions: those its compiled file holds, and those of the
file of compiled code that Lean's module system writes beside it. -/
def entriesOf {α β σ : Type} [Inhabited σ] (ext : PersistentEnvExtension α β σ) (env : Environment)
    (i : ModuleIdx) : Array α :=
  ext.getModuleEntries env i ++ ext.getModuleIREntries env i

/-- Whether a module of the package may import a module: Lean's `Init`, which every file imports
unless it says otherwise, or one of the package's own modules but the audit's. -/
def importable (package : Std.HashSet Name) (m : Name) : Bool :=
  m == `Init || (package.contains m && !isAudit m)

/-- The body of a value under its first `n` binders, or `none` when it has fewer. -/
def lambdaBody : Nat → Expr → Option Expr
  | 0, e => some e
  | n + 1, .lam _ _ body _ => lambdaBody n body
  | _ + 1, _ => none

/-- Whether `T.ctorIdx` and `T.ctorIdx._impl` are as Lean 4.36 makes them for `T`, an inductive type
of the module with more than one constructor (`Lean/Meta/Constructions/CtorIdx.lean`). `T.ctorIdx`
gives the index of a value's constructor, by cases on the value, each case the constructor's index;
it is compiled as `T.ctorIdx._impl`, an unsafe definition that reads the index from the tag that the
value carries in memory. -/
def leanCtorIdx (env : Environment) (i : ModuleIdx) (type : Name) : Bool := Id.run do
  let ctorIdx := Name.mkStr type "ctorIdx"
  let impl := Name.mkStr ctorIdx "_impl"
  unless [type, ctorIdx, impl].all (env.getModuleIdxFor? · == some i) do return false
  let some (.inductInfo ind) := env.find? type | return false
  let some (.defnInfo index) := env.find? ctorIdx | return false
  let some (.defnInfo tag) := env.find? impl | return false
  let arity := ind.numParams + ind.numIndices + 1
  let some cases := lambdaBody arity index.value | return false
  let some read := lambdaBody arity tag.value | return false
  let args := cases.getAppArgs
  let alternatives := args.extract (ind.numParams + ind.numIndices + 2) args.size
  -- Each case is the index of its constructor, under the constructor's fields.
  let indices := (ind.ctors.toArray.zip alternatives).all fun (c, alternative) =>
    match env.find? c with
    | some (.ctorInfo ctor) => lambdaBody ctor.numFields alternative == some (mkRawNatLit ctor.cidx)
    | _ => false
  -- The value is the last binder, `#0`: what the cases are on, and what the tag is read from.
  return ind.numCtors > 1 && index.safety == .safe && tag.safety == .unsafe &&
    cases.getAppFn.isConstOf (mkCasesOnName type) &&
    args.size == ind.numParams + ind.numIndices + 2 + ind.numCtors &&
    args[ind.numParams + 1 + ind.numIndices]? == some (.bvar 0) && indices &&
    read.isAppOfArity ``getObjTagNat 2 && read.appArg! == .bvar 0

/-- Whether a declaration is `T.ctorIdx` or `T.ctorIdx._impl` as Lean makes them (`leanCtorIdx`). -/
def leanMade (env : Environment) (i : ModuleIdx) : Name → Bool
  | .str (.str type "ctorIdx") "_impl" => leanCtorIdx env i type
  | .str type "ctorIdx" => leanCtorIdx env i type
  | _ => false

/-- Whether a declaration is one Lean makes to compile a recursive definition from: `f._unsafe_rec`,
a partial definition, beside a definition `f` of the same module that is safe, or opaque, as a
`partial def` is, which the audit refuses in its own right. -/
def compiledTwin (env : Environment) (i : ModuleIdx) (info : ConstantInfo) : Bool :=
  match Compiler.isUnsafeRecName? info.name, env.find? (info.name.getPrefix) with
  | some f, some original =>
    info.isPartial && env.getModuleIdxFor? f == some i && !original.isUnsafe &&
      (original matches .defnInfo { safety := .safe, .. } || original matches .opaqueInfo _)
  | _, _ => false

/-- What one declaration is, when that gives it other compiled code than its definition. -/
def declarationProblem (env : Environment) (i : ModuleIdx) (info : ConstantInfo) :
    Option String :=
  if leanMade env i info.name then
    none
  else if info.isUnsafe then
    some "is unsafe: the kernel does not hold it to its rules"
  else if info matches .opaqueInfo _ then
    some "is opaque: the kernel never unfolds it, so its compiled code is not a definition the \
      kernel checked (`opaque` and `partial def` make such declarations)"
  else if compiledTwin env i info then
    none
  else if (Compiler.isUnsafeRecName? info.name).isSome then
    some s!"is named as the code Lean compiles {info.name.getPrefix} from, which only Lean may \
      make"
  else if info.isPartial then
    some "is a partial definition, which the kernel reads only for its type"
  else
    none

/-- Everything in one compiled module that gives a declaration other compiled code than its
definition, a line each. `package` holds the names of the package's modules. -/
def codeProblems (env : Environment) (package : Std.HashSet Name) (i : ModuleIdx) :
    Array String := Id.run do
  let some data := env.header.moduleData[i]? | return #["has no compiled data"]
  let mut found := #[]
  if data.isModule then
    found := found.push "is a file of Lean's module system, which keeps its compiled code in a \
      file of its own"
  for imported in data.imports do
    unless importable package imported.module do
      found := found.push s!"imports {imported.module}, which is neither Lean's `Init` nor a \
        module of the package outside the audit"
  for info in data.constants do
    if let some problem := declarationProblem env i info then
      found := found.push s!"{shown info.name} {problem}"
  for (n, impl) in entriesOf Compiler.implementedByAttr.ext env i do
    if impl == Name.mkStr n "_impl" && leanMade env i n then continue
    found := found.push s!"{shown n} is compiled as {shown impl}, by `@[implemented_by]`"
  for (n, _) in entriesOf externAttr.ext env i do
    found := found.push s!"{shown n} runs code outside Lean, by `@[extern]`"
  for (n, symbol) in entriesOf exportAttr.ext env i do
    found := found.push s!"{shown n} is given the name {symbol} for code outside Lean to call, \
      by `@[export]`"
  for (n, _) in entriesOf regularInitAttr.ext env i ++ entriesOf builtinInitAttr.ext env i do
    found := found.push s!"{shown n} runs when the module is loaded, by `initialize` or `@[init]`"
  for entry in entriesOf Compiler.CSimp.ext.ext env i do
    let e := match entry with
      | .global e => e
      | .scoped _ e => e
    found := found.push s!"{shown e.thmName} compiles {shown e.toDeclName} wherever code calls \
      {shown e.fromDeclName}, by `@[csimp]`"
  for decl in entriesOf IR.declMapExt env i do
    match decl with
    | .extern f .. =>
      found := found.push s!"the compiled code of {shown f} calls code outside Lean"
    | .fdecl f .. =>
      unless env.getModuleIdxFor? f == some i do
        found := found.push s!"holds compiled code for {shown f}, which it does not declare"
  -- A module that is not of Lean's module system gives the same entries twice.
  return found.foldl (init := #[]) fun kept line =>
    if kept.contains line then kept else kept.push line

/-- Run the compiled-code audit from the package root, print what it finds and return the exit
status. -/
def runCode : IO UInt32 := do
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
  let package : Std.HashSet Name := modules.foldl (·.insert ·.name) {}
  let names := env.header.moduleNames
  let mut bad := 0
  let mut declarations := 0
  for i in [0:names.size] do
    let m := names[i]!
    unless checked.contains m do continue
    declarations := declarations + (env.header.moduleData[i]?.map (·.constants.size) |>.getD 0)
    for problem in codeProblems env package i do
      bad := bad + 1
      IO.eprintln s!"error: {m}: {problem}"
  if bad == 0 then
    IO.println s!"{declarations} declarations in {checked.size} modules read; every one is \
      compiled from the definition the kernel checked"
    return 0
  IO.eprintln s!"{bad} problems in the compiled code of {checked.size} modules"
  return 1

end OWL.Audit
