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
