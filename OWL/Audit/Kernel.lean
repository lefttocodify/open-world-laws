import Lean.Replay
import OWL.Audit.Modules

/-!
# The kernel replay

`lake exe owl-audit kernel` sends every declaration of the compiled package back through Lean's
kernel. It reads the compiled files as data: for each compiled module under `OWL/` but the audit's
own, it loads the environment of the module's imports, then replays the module's declarations into
it, so the kernel checks each one again. A declaration the kernel rejects is a finding, and so is a
module whose compiled file cannot be read.

The modules are the compiled files under `.lake/build/lib/lean/OWL/`, not the sources: a compiled
module the build wrote with no source beside it is replayed too. A source with no compiled file is a
finding, as in the axiom audit. With `--modules FILE`, the modules a build of part of the package
was to compile stand in for the sources: a listed module with no compiled file is a finding, and so
is a compiled module the list does not name (`modulesToRead`).

Each module is loaded and replayed as Lean's `leanchecker` does it, with one difference: the order.
`leanchecker` in Lean 4.36 replays every module in a task of its own, all at once in one process,
and each task frees the memory its imports were read into when it ends. Lean's `findOLean`, which
every import calls, keeps in a cache that all the tasks share the name of each package it has found,
such as `Init`, and the name it keeps can be one read from an import's compiled file, in memory that
a task frees. A later lookup then reads freed memory, and `leanchecker` dies of a segmentation
fault, with no message, on some runs and not others. Here the modules are shared among a few
processes, the replay's parts, `kernelParts` by default, and each process replays its modules one
after another, so no process frees one module's imports while it reads another's. Each process also
looks up every package on the search path, before it reads any module, by a name it made itself, so
the cache holds no name from a compiled file.

The parts share the modules as they go: when a part has replayed a module, it takes the next one
that no part has taken. A few modules take most of the kernel's time, and sharing the modules out in
advance, every fourth to each part, could leave one part with several of them, to run on long after
the others had ended. The modules of cases come first, since a proof by `decide` is the heaviest
work the kernel has, and a part that took one of them last would run on alone. The parent and every
part compute this order from the same compiled files. A part takes a module by creating a file named
for the module's place in the order, in a folder that the replay makes for that and deletes when it
ends; the file system refuses to create it again, so no other part can take the same module. A file
is named by the place and not by the module's name, since two modules' names can print alike
(`claimFile`). When the parts have ended, the replay checks that there is a file for each place in
the order.

With `--alone PATH`, given once for each module, the modules that those source paths name are
replayed first, one at a time, by one part, in a pass of their own, and the others after them, in
the parts. CI names so the modules over its memory budget, each of which takes too much memory to
be replayed beside another (`tools/owllib/memory.py`). Before the first pass, the replay creates
the file of every other module, so that its one part takes only the modules named; it removes those
files for the parts of the second pass, which starts only once the first part finished. A path
that is not the source path of a module under `OWL/` stops the replay before it reads anything, and
a path whose module was not compiled names none.

A module's imports are not replayed with it: the kernel takes the declarations they hold as they
are. So each import of a replayed module must be one of Lean's own modules, whose package is in the
toolchain's folder, which the replay looks in first, or a module the replay checks too. A module of
the audit, which the replay leaves out, a compiled file the build wrote anywhere else, and a module
with no compiled file are findings, and the replay reads none of them.

The command prints a line for each module it replayed and exits with status 1 when it did not
accept a module, and 2 when a part did not finish, which it then says how, or when no part took a
module.
-/

namespace OWL.Audit

open Lean System

/-- Look up a module of every package on the search path, by a name made here, so that the cache
`findOLean` keeps holds only names that live as long as the program. A package is a folder or a
compiled file at the top of a search path entry. -/
def fillPackageCache : IO Unit := do
  for entry in ← searchPathRef.get do
    unless ← entry.isDir do continue
    for item in ← entry.readDir do
      let package := item.fileName.dropSuffix ".olean" |>.toString
      if package.isEmpty || package.contains '.' then continue
      if (← item.path.isDir) || item.path.extension == some "olean" then
        discard <| (findOLean (Name.mkSimple package)).toBaseIO

/-- Where an import of a replayed module comes from. -/
inductive Source where
  /-- A module the replay checks too. -/
  | replayed
  /-- One of Lean's own modules, whose package is in the toolchain's folder. -/
  | toolchain
  /-- A module of the audit, which the replay does not check. -/
  | audit
  /-- A compiled file in `root`, another folder of the search path, which the replay does not
  check. -/
  | elsewhere (root : FilePath)
  /-- No compiled file. -/
  | missing
  deriving BEq, Repr

/-- Where `imported` comes from, when the replay checks the modules `replayed`, with the search path
`searchPath`, whose folder of Lean's own compiled files is `toolchain`. The package is found as Lean
finds it when it loads the module: in the first folder of the search path that holds it. -/
def sourceOf (searchPath : Lean.SearchPath) (toolchain : FilePath) (replayed : NameSet)
    (imported : Name) : IO Source := do
  if replayed.contains imported then return .replayed
  if isAudit imported then return .audit
  match ← searchPath.findRootWithExt "olean" imported with
  | some root =>
    if root == toolchain then return .toolchain
    if ← (modToFilePath root imported "olean").pathExists then return .elsewhere root
    return .missing
  | none => return .missing

/-- Why a replayed module may not import `imported`, from `source`, if it may not. -/
def Source.problem? (source : Source) (imported : Name) : Option String :=
  match source with
  | .replayed | .toolchain => none
  | .audit => some s!"it imports {imported}, a module of the audit, which the replay does not check"
  | .elsewhere root => some s!"it imports {imported}, which is neither one of Lean's own modules \
      nor one the replay checks: its compiled file would be read from {root}"
  | .missing => some s!"it imports {imported}, which has no compiled file"

/-- Replay one compiled module's declarations through Lean's kernel, against the environment of its
imports, as `leanchecker` does, and return how many it read. Each import must come from the
toolchain or be one of the modules `replayed` (`sourceOf`, with the search path `searchPath` and
the toolchain's folder `toolchain`); otherwise the module is rejected before any import is read.
The memory the imports were read into is freed after a replay the kernel accepts; after one it
rejects, it is left, unused. -/
unsafe def replayModuleUnsafe (searchPath : Lean.SearchPath) (toolchain : FilePath)
    (replayed : NameSet) (module : Name) : IO Nat := do
  let mFile ← findOLean module
  unless ← mFile.pathExists do
    throw <| IO.userError s!"its compiled file, {mFile}, does not exist"
  let mut fnames := #[mFile]
  let sFile := OLeanLevel.server.adjustFileName mFile
  if ← sFile.pathExists then
    fnames := fnames.push sFile
    let pFile := OLeanLevel.private.adjustFileName mFile
    if ← pFile.pathExists then
      fnames := fnames.push pFile
  let parts ← readModuleDataParts fnames
  if h : parts.size = 0 then throw <| IO.userError "its compiled file holds no module" else
  for (data, _) in parts do
    for i in data.imports do
      let source ← sourceOf searchPath toolchain replayed i.module
      if let some problem := source.problem? i.module then
        throw <| IO.userError problem
  let (mod, _) := parts[0]
  let (_, s) ← importModulesCore mod.imports |>.run
  let env ← finalizeImport s mod.imports {} 0 false false (isModule := true)
  let mut newConstants := {}
  for name in parts[parts.size-1].1.constNames, ci in parts[parts.size-1].1.constants do
    newConstants := newConstants.insert name ci
  let count := newConstants.size
  discard <| env.toKernelEnv.replay newConstants
  env.freeRegions
  return count

/-- Replay one compiled module's declarations through Lean's kernel. -/
@[implemented_by replayModuleUnsafe]
opaque replayModule (searchPath : Lean.SearchPath) (toolchain : FilePath) (replayed : NameSet)
  (module : Name) : IO Nat

/-- The processes the kernel replay runs in at once when `--parts` does not say: as many as a runner
has processors. CI says fewer, for memory (`tools/owllib/memory.py`). -/
def kernelParts : Nat := 4

/-- Whether a module is a module of cases, a cell's or a review's `Cases`. -/
def isCases : Name → Bool
  | .str _ "Cases" => true
  | _ => false

/-- The order in which the parts take the modules: the modules of cases, then the others, each by
name. -/
def replayOrder (modules : Array Name) : Array Name :=
  modules.filter isCases ++ modules.filter (!isCases ·)

/-- The file in the folder `claims` whose creation takes for a part the module at `index` in
`replayOrder`, named by the index in digits. A file named by the module's name could stand for two
modules, and leave the second never replayed with the last check passing: `Name.toString` cannot
escape a component that holds `»`, so the compiled files `OWL/A/B».olean` and `OWL/A.B».olean`,
whose names are not the same, both print as `OWL.A.B»`. -/
def claimFile (claims : FilePath) (index : Nat) : FilePath :=
  claims / toString index

/-- Take the module at `index` in `replayOrder` for this part, unless another part took it first:
create its file in the folder `claims`, which the file system refuses to create when it exists. Say
whether this part took it. Any other error, such as a folder that does not exist, is thrown, so that
a part that cannot take modules fails rather than replays none. -/
def claim (claims : FilePath) (index : Nat) : IO Bool := do
  try
    discard <| IO.FS.Handle.mk (claimFile claims index) .writeNew
    return true
  catch error =>
    match error with
    | .alreadyExists .. => return false
    | _ => throw error

/-- The modules of `order` that no part took, each with its index: those whose file is not in the
folder `claims`. -/
def untaken (claims : FilePath) (order : Array Name) : IO (Array (Name × Nat)) :=
  order.zipIdx.filterM fun (_, index) => return !(← (claimFile claims index).pathExists)

/-- Print a line and send it at once, so that the lines of parts that run together stay whole. -/
def say (line : String) (error := false) : IO Unit := do
  let stream ← if error then IO.getStderr else IO.getStdout
  stream.putStrLn line
  stream.flush

/-- Replay modules one after another, each the next in `replayOrder` that no part has taken, taken
with a file in the folder `claims`, until none is left, and return the exit status: 1 when the
replay did not accept one of them, for its imports or its declarations. -/
def replayPart (claims : FilePath) : IO UInt32 := do
  let toolchain ← useSearchPath
  fillPackageCache
  let searchPath ← searchPathRef.get
  let modules ← compiledModules
  let replayed := modules.foldl NameSet.insert {}
  let mut rejected := 0
  for (module, index) in (replayOrder modules).zipIdx do
    unless ← claim claims index do continue
    try
      let count ← replayModule searchPath toolchain replayed module
      say s!"{module}: {count} declarations replayed"
    catch error =>
      rejected := rejected + 1
      say s!"error: {module}: {error}" (error := true)
  return if rejected == 0 then 0 else 1

/-- How a part ended, from its exit status. Lean gives a program that a signal killed the status
128 plus the signal's number. -/
def ending : UInt32 → String
  | 134 => "status 134: it aborted (SIGABRT)"
  | 135 => "status 135: it died of a bus error (SIGBUS)"
  | 137 => "status 137: it was killed (SIGKILL), the signal the kernel's out-of-memory killer sends"
  | 139 => "status 139: it died of a segmentation fault (SIGSEGV)"
  | status => s!"status {status}"

/-- Run `count` copies of this program, `program`, at once, as parts of the replay that take the
modules no part has taken in the folder `claims`; wait for them all, and return the exit status: 1
when a part did not accept a module, and 2 when a part did not finish, which it then says, naming
the part as `named` gives it. -/
def runParts (program claims : FilePath) (count : Nat) (named : Nat → String) : IO UInt32 := do
  let mut children : Array (Nat × IO.Process.Child {}) := #[]
  for part in [0:count] do
    let args := #["kernel", "--claims", claims.toString]
    children := children.push (part, ← IO.Process.spawn { cmd := program.toString, args })
  let mut status : UInt32 := 0
  for (part, child) in children do
    let code ← child.wait
    if code == 1 then
      status := max status 1
    else if code != 0 then
      say s!"error: {named part} ended with {ending code}" (error := true)
      status := 2
  return status

/-- Run the kernel replay from the package root in `parts` copies of this program at once, at most
one for each module, which share the modules as they go, each replaying one after another; print
what they find and return the exit status: 1 when a module is missing or, with `list`, not listed,
or when the replay did not accept a module, and 2 when a part did not finish, no part took a
module, or a path of `alone` is not the source path of a module. The modules that the paths `alone`
name are replayed first, one at a time, by one part, and the others only once that part finished. -/
def runKernel (parts : Nat) (list : Option FilePath := none) (alone : Array FilePath := #[]) :
    IO UInt32 := do
  if let some path := alone.find? (!isListedPath ·.toString) then
    say s!"error: {path} is not the source path of a module under {sourceFolder}/" (error := true)
    return 2
  let some _ ← modulesToRead list (exceptAudit := true) | return 1
  let modules ← compiledModules
  let order := replayOrder modules
  let named : NameSet := alone.foldl (fun names path => names.insert (moduleOfPath path)) {}
  let others := order.zipIdx.filter fun (module, _) => !named.contains module
  let first := order.size - others.size
  let count := min parts others.size
  let program ← IO.appPath
  IO.FS.withTempDir fun claims => do
    let mut status : UInt32 := 0
    if first > 0 then
      for (_, index) in others do
        discard <| claim claims index
      status ← runParts program claims 1 fun _ => "the replay's part of the modules named alone"
      for (_, index) in others do
        IO.FS.removeFile (claimFile claims index)
    if count > 0 && status != 2 then
      let pass ← runParts program claims count fun part =>
        s!"part {part + 1} of {count} of the replay"
      status := max status pass
    if status != 2 then
      let left ← untaken claims order
      if let some (module, index) := left[0]? then
        say s!"error: no part of the replay took {left.size} of the {order.size} modules, such as \
          {module}, the module at {index} in the order" (error := true)
        status := 2
    if status == 0 && first > 0 then
      say s!"Lean's kernel accepted every declaration of {modules.size} modules: {first} replayed \
        alone, one at a time, then the others in {count} parts"
    else if status == 0 then
      say s!"Lean's kernel accepted every declaration of {modules.size} modules, replayed in \
        {count} parts"
    else if status == 1 then
      say "error: the replay did not accept every module; the errors above say why"
        (error := true)
    return status

end OWL.Audit
