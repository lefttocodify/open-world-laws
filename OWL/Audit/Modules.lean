import Lean

/-!
# The package's modules

`owl-audit` reads the compiled package as data, so it first finds the package's modules. It finds
them at run time, in the source tree: every `.lean` file under `OWL/` is a module, named by its
path, so `OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean` is
`OWL.World.ZZ.Cells.LaborMinimumWage.Cases`. Nothing committed lists the modules, so a pull request
that adds a cell changes only the cell's folder.

A module's compiled file is its path under `.lake/build/lib/lean/`, ending in `.olean`. A source
module with no compiled file was left out of the build. The audit's commands report every such
module and stop, so a module the build skipped cannot pass unseen.

A build of a pull request can compile part of the package: the modules its change can affect, as
`tools/owllib/buildplan.py` finds them. Its plan lists the modules the build must compile, and the
commands that read the build take that list with `--modules FILE` in place of the sources. Each
listed module must then have a compiled file, and each compiled module, the audit's aside, must be
listed, so that the commands read exactly what the build was meant to write (`modulesToRead`).

The commands run from the package root. Links to folders are not followed.

They look modules up in two folders only, Lean's own compiled files in the toolchain first and then
the package's, and not in any folder `LEAN_PATH` names. With the toolchain first, nothing the build
wrote can stand in for one of Lean's own modules: a folder `Init` in the build's folder is never
read for `Init`.
-/

namespace OWL.Audit

open Lean System

/-- The folder of the package's sources, from the package root. -/
def sourceFolder : FilePath := "OWL"

/-- The folder of the package's compiled files, from the package root. -/
def buildFolder : FilePath := ".lake" / "build" / "lib" / "lean"

/-- One module of the package. -/
structure PackageModule where
  /-- The module's name, such as `OWL.Core.Date`. -/
  name : Name
  /-- Its source file, from the package root. -/
  source : FilePath
  /-- Its compiled file, from the package root. -/
  compiled : FilePath

/-- The module a source file defines, from the file's path below the package root. -/
def moduleOfPath (path : FilePath) : Name :=
  (path.withExtension "").components.foldl Name.mkStr .anonymous

/-- Every `.lean` file in a folder and in the folders below it, as paths from the package root.
A link to a folder is not followed. -/
partial def sourcesIn (folder : FilePath) : IO (Array FilePath) := do
  let mut found := #[]
  for entry in ← folder.readDir do
    let path := folder / entry.fileName
    if (← path.symlinkMetadata).type == .dir then
      found := found ++ (← sourcesIn path)
    else if path.extension == some "lean" then
      found := found.push path
  return found

/-- Every module of the package, sorted by name. -/
def packageModules : IO (Array PackageModule) := do
  let sources ← sourcesIn sourceFolder
  let modules := sources.map fun source =>
    let name := moduleOfPath source
    { name, source, compiled := modToFilePath buildFolder name "olean" }
  return modules.qsort (fun a b => a.name.toString < b.name.toString)

/-- The modules that have no compiled file. -/
def uncompiled (modules : Array PackageModule) : IO (Array PackageModule) :=
  modules.filterM fun m => return !(← m.compiled.pathExists)

/-- Whether a module belongs to the audit itself, which checks the others. -/
def isAudit (module : Name) : Bool :=
  (`OWL.Audit).isPrefixOf module

/-- Every compiled module in the build folder under `OWL/`, other than the audit's, sorted by name.
A link to a folder is not followed. -/
partial def compiledModules : IO (Array Name) := do
  let rec walk (folder : FilePath) (above : Name) : IO (Array Name) := do
    let mut found := #[]
    for entry in ← folder.readDir do
      let path := folder / entry.fileName
      if (← path.symlinkMetadata).type == .dir then
        found := found ++ (← walk path (above.str entry.fileName))
      else if path.extension == some "olean" then
        found := found.push (above.str (entry.fileName.dropSuffix ".olean").toString)
    return found
  let top := buildFolder / sourceFolder
  unless ← top.isDir do return #[]
  let found ← walk top (Name.mkSimple sourceFolder.toString)
  return (found.filter (!isAudit ·)).qsort (fun a b => a.toString < b.toString)

/-- Whether a line of a list of modules is a source path the list may name: a `.lean` file under
`OWL/`, written from the package root with `/` between its parts, none of them empty, `.` or
`..`. -/
def isListedPath (line : String) : Bool :=
  let parts := line.splitOn "/"
  parts.head? == some sourceFolder.toString && parts.length > 1 && line.endsWith ".lean" &&
    parts.all fun part => !part.isEmpty && part != "." && part != ".."

/-- The modules a list names, sorted by name. The list is a file with one source path on each
line, from the package root, such as `OWL/Core/Date.lean`: the modules a build must compile, as
`tools/owllib/buildplan.py` writes them. Empty lines are skipped, and a line that is no such path
is an error. -/
def listedModules (file : FilePath) : IO (Array PackageModule) := do
  let mut found := #[]
  for line in (← IO.FS.readFile file).splitOn "\n" do
    if line.isEmpty then continue
    unless isListedPath line do
      throw (IO.userError s!"{file}: {line} is not the source path of a module under OWL/")
    let source : FilePath := line
    let name := moduleOfPath source
    found := found.push { name, source, compiled := modToFilePath buildFolder name "olean" }
  return found.qsort (fun a b => a.name.toString < b.name.toString)

/-- The compiled modules under `OWL/`, other than the audit's, that are not among `listed`. -/
def unlisted (listed : Array PackageModule) : IO (Array Name) := do
  let names : Std.HashSet Name := listed.foldl (·.insert ·.name) {}
  return (← compiledModules).filter (!names.contains ·)

/-- The modules a command reads, or `none` when they are not all there, which it has then said.
Without a list, they are every module of the package, from its sources. With one, they are the
modules the list names, and every compiled module under `OWL/` but the audit's must be one of them:
a compiled file the list does not name is one the build was not meant to write. Each module must
have a compiled file, except, without a list and when `exceptAudit` is set, the audit's own. -/
def modulesToRead (list : Option FilePath) (exceptAudit : Bool := false) :
    IO (Option (Array PackageModule)) := do
  let modules ← match list with
    | some file => listedModules file
    | none => packageModules
  if modules.isEmpty then
    match list with
    | some file => IO.eprintln s!"error: {file} names no module"
    | none =>
      IO.eprintln s!"error: no module in {sourceFolder}/; run owl-audit from the package root"
    return none
  let excused := list.isNone && exceptAudit
  let missing ← uncompiled (modules.filter fun m => !(excused && isAudit m.name))
  for m in missing do
    IO.eprintln s!"error: {m.name} ({m.source}) has no compiled file, {m.compiled}: \
      the build left it out"
  unless missing.isEmpty do
    IO.eprintln s!"{missing.size} of {modules.size} modules have no compiled file"
  let unexpected ← match list with
    | some _ => unlisted modules
    | none => pure #[]
  for name in unexpected do
    IO.eprintln s!"error: {name} has a compiled file, and the list of modules the build was to \
      compile does not name it"
  unless unexpected.isEmpty do
    IO.eprintln s!"{unexpected.size} compiled modules outside the list"
  return if missing.isEmpty && unexpected.isEmpty then some modules else none

/-- The folder of Lean's own compiled files, in the toolchain that runs the audit. -/
def toolchainFolder : IO FilePath := do
  getLibDir (← findSysroot)

/-- Look modules up in Lean's own compiled files first, then in the package's, and nowhere else,
and return the folder of Lean's own. -/
def useSearchPath : IO FilePath := do
  let toolchain ← toolchainFolder
  searchPathRef.set [toolchain, (← IO.currentDir) / buildFolder]
  return toolchain

/-- A declaration's name as a reader knows it: a private one by its own name, marked private. -/
def shown (n : Name) : String :=
  match privateToUserName? n with
  | some name => s!"{name} (private)"
  | none => toString n

/-- Load the compiled environment of the given modules, from Lean's own compiled files and the
package's. -/
def loadModules (modules : Array Name) : IO Environment := do
  discard useSearchPath
  importModules (modules.map ({ module := · })) {}

end OWL.Audit
