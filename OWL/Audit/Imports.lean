import Lean
import OWL.Audit.Modules

/-!
# The imports of the package's modules

`lake exe owl-audit imports [--root DIR] --out FILE` reads the header of every `.lean` file under
`OWL/` in the package at `--root`, `.` by default, the audit's own included, and writes, for each,
the modules of the package it imports, as the source paths they have from the package root.
`tools/owllib/buildplan.py` reads the file to find the modules a change can affect: those it
changed, and every module that imports one of them, directly or through other modules.

Each header is read twice. `Lean.parseImports'` is the reader Lake calls to find what a module
needs built, so the paths written are the ones Lake builds by. `Parser.parseHeader` is the parser
`lean` itself reads a header with, as the lint does. A header that either cannot read, or on whose
imports the two disagree, is a finding, and no file is written. The command loads no module and
runs nothing of the files it reads.

The file is JSON: `{"schema": "imports/1", "files": {PATH: [PATH, ...]}}`, with every source file
under `OWL/` and, for each, the paths of the package's modules it imports, sorted. A module of the
package is one whose name starts with `OWL`; an import of any other, such as `Lean`, is not
written. The path of an imported module is the one its source would have, whether or not a file is
there: a module that imports one a change removed still names it, so the plan can tell that the
change affects it.

It exits with status 1 when a header is a finding, and 2 when it was not understood or could not
run.
-/

namespace OWL.Audit.Imports

open Lean System

/-- The source path from the package root that a module's name gives, with `/` between its
parts: `OWL.World.ES.Cells.CivicAgeOfMajority.reviews.«97».Cases` is
`OWL/World/ES/Cells/CivicAgeOfMajority/reviews/97/Cases.lean`. -/
def pathOfModule (module : Name) : String :=
  "/".intercalate (module.components.map fun
    | .str _ part => part
    | .num _ n => toString n
    | .anonymous => "") ++ ".lean"

/-- Whether a module belongs to the package. -/
def ofPackage (module : Name) : Bool :=
  module.getRoot == Name.mkSimple sourceFolder.toString

/-- The modules a header imports, in its order, other than Lean's `Init`: `Parser.parseHeader`'s
reading adds `Init` unless the file says `prelude`, and `Lean.parseImports'` adds it when it does,
so neither reader's `Init` is compared. -/
def named (imports : Array Import) : Array Name :=
  (imports.map (·.module)).filter (· != `Init)

/-- The modules both readers read in a header, `quick` from `Lean.parseImports'` and `full` from
`Parser.parseHeader`, or why they cannot be trusted: the two lists differ. -/
def agreed (quick full : Array Name) : Except String (Array Name) :=
  if full == quick then .ok quick
  else .error s!"the two readers disagree: Lean.parseImports' reads {quick.toList}, and \
    Parser.parseHeader reads {full.toList}"

/-- The modules a file's header imports, read by both readers, or why they cannot be trusted. -/
def importsOf (input : String) (path : String) : IO (Except String (Array Name)) := do
  let fast ← match ← (parseImports' input path).toBaseIO with
    | .ok header => pure header
    | .error error => return .error s!"Lean.parseImports' cannot read the header: {error}"
  let (header, _, messages) ← Parser.parseHeader (Parser.mkInputContext input path)
  if messages.hasErrors then
    let said ← messages.toList.mapM fun m => m.data.toString
    return .error s!"Parser.parseHeader cannot read the header: {"; ".intercalate said}"
  return agreed (named fast.imports) (named (Elab.headerToImports header))

/-- The paths of the package's modules among some imports, sorted, each once. -/
def packagePaths (imports : Array Name) : Array String :=
  let paths := (imports.filter ofPackage).map pathOfModule
  (paths.qsort (· < ·)).foldl (init := #[]) fun kept p =>
    if kept.back? == some p then kept else kept.push p

/-- Read the header of every source file of the package at `root`, and write the file `out`:
return the exit status, 1 when a header is a finding. -/
def runImports (root out : FilePath) : IO UInt32 := do
  let top := root / sourceFolder
  let sources := (← sourcesIn top).qsort (·.toString < ·.toString)
  if sources.isEmpty then
    IO.eprintln s!"error: no module in {top}/"
    return 1
  let mut files : Array (String × Json) := #[]
  let mut bad := 0
  for source in sources do
    let below := source.components.drop top.components.length
    let path := "/".intercalate (sourceFolder.toString :: below)
    match ← importsOf (← IO.FS.readFile source) path with
    | .ok imports =>
      files := files.push (path, .arr ((packagePaths imports).map Json.str))
    | .error why =>
      bad := bad + 1
      IO.eprintln s!"error: {path}: {why}"
  unless bad == 0 do
    IO.eprintln s!"{bad} of {sources.size} headers cannot be read alike by both readers; no file \
      was written"
    return 1
  let value := Json.mkObj [("schema", .str "imports/1"), ("files", Json.mkObj files.toList)]
  IO.FS.writeFile out (value.compress ++ "\n")
  IO.println s!"the imports of {sources.size} modules written to {out}"
  return 0

/-- Read the command line: `[--root DIR] --out FILE`. -/
def runCommand : List String → IO UInt32
  | ["--out", out] => runImports "." out
  | ["--root", root, "--out", out] | ["--out", out, "--root", root] => runImports root out
  | _ => do
    IO.eprintln "usage: owl-audit imports [--root DIR] --out FILE"
    return 2

end OWL.Audit.Imports
