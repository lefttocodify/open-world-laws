import OWL.Audit.Imports

/-!
# Tests of the imports the build plan reads, and of the list of modules it gives the audits

The first tests read headers as `owl-audit imports` does (`OWL.Audit.Imports`): what each reader
makes of a header, the paths written for the package's modules, and the file it writes for a small
package laid out in a new folder.

The last tests check what the audits do with the list of modules a build of part of the package
was to compile (`modulesToRead`), in a new folder laid out as a package root after such a build:
sources under `OWL/` and compiled files under `.lake/build/lib/lean/OWL/`. Whether a module is
compiled depends only on which files exist, so empty files stand for compiled ones.
-/

namespace OWL.Audit.Imports.Tests

open Lean System

/-- Write a file at `path` under `folder`, and the folders above it. -/
def put (folder : FilePath) (path : String) (text : String := "") : IO Unit := do
  let file := folder / path
  if let some parent := file.parent then IO.FS.createDirAll parent
  IO.FS.writeFile file text

/-- Run `action` with the current folder set to `folder`, as a command runs from the package root,
and set it back after. -/
def inFolder {α : Type} (folder : FilePath) (action : IO α) : IO α := do
  let saved ← IO.currentDir
  IO.Process.setCurrentDir folder
  try action finally IO.Process.setCurrentDir saved

/-- `text` in lines of at most 96 characters, each line broken between words, and the lines
after the first of each indented by two spaces, so that the tests' lines stay short enough to
read. -/
def wrapped (text : String) : String :=
  "\n".intercalate ((text.trimAscii.toString.splitOn "\n").flatMap fun line =>
    let (lines, last) := (line.splitOn " ").foldl (init := ([], "")) fun (lines, line) word =>
      if line.isEmpty then (lines, word)
      else if line.length + 1 + word.length ≤ 94 then (lines, line ++ " " ++ word)
      else (lines ++ [line], word)
    match lines ++ [last] with
    | first :: rest => first :: rest.map ("  " ++ ·)
    | [] => [])

/-- Run `action` with the current folder set to `root`, print what it wrote, wrapped, and return
its result. -/
def quoted {α : Type} (root : FilePath) (action : IO α) : IO α := do
  let (said, result) ← IO.FS.withIsolatedStreams (inFolder root action)
  unless said.isEmpty do IO.println (wrapped said)
  return result

/-- Say what both readers make of a header: the modules it imports, or why it is a finding. -/
def read (header : String) : IO Unit := do
  match ← importsOf header "OWL/World/ZZ/Cells/A/Cases.lean" with
  | .ok modules => IO.println s!"imports {modules.toList}"
  | .error why => IO.println (wrapped s!"finding: {why}")

-- A plain header: the modules it imports, in its order.
/--
info: imports [OWL.Core, OWL.World.ZZ.Cells.A.Local, OWL.World.ZZ.Cells.A.Encoding]
-/
#guard_msgs in
#eval read "import OWL.Core\nimport OWL.World.ZZ.Cells.A.Local\n\
  import OWL.World.ZZ.Cells.A.Encoding\n\nnamespace OWL.World.ZZ.Cells.A\n"

-- Comments between the imports, and a header of no imports.
/-- info: imports [OWL.Core, OWL.Topics.Labor.MinimumWage.V1] -/
#guard_msgs in
#eval read "/- A file. -/\nimport OWL.Core -- the core\n/- the topic -/ import \
  OWL.Topics.Labor.MinimumWage.V1\n"

/-- info: imports [] -/
#guard_msgs in
#eval read "namespace OWL.World.ZZ.Cells.A\n"

-- `prelude`: `Lean.parseImports'` adds `Init` for it and `Parser.parseHeader` adds it for every
-- other header, so `Init` is compared in neither case.
/-- info: imports [OWL.Core] -/
#guard_msgs in
#eval read "prelude\nimport OWL.Core\n"

-- A header that does not parse is a finding.
/--
info: finding: Lean.parseImports' cannot read the header: OWL/World/ZZ/Cells/A/Cases.lean:3:0:
  unexpected end of input
-/
#guard_msgs in
#eval read "import OWL.Core\nimport\n"

-- A header that only Lake's reader reads, which takes `def` for a module: `lean` would refuse it.
/--
info: finding: Parser.parseHeader cannot read the header: unexpected token 'def'; expected
  identifier
-/
#guard_msgs in
#eval read "import OWL.Core\nimport def\n"

-- Two readers that read different modules: the header is a finding, whichever is right.
/--
info: finding: the two readers disagree: Lean.parseImports' reads [OWL.Core], and Parser.parseHeader
  reads [OWL.Core, OWL.Topics.Labor.MinimumWage.V1]
-/
#guard_msgs in
#eval match agreed #[`OWL.Core] #[`OWL.Core, `OWL.Topics.Labor.MinimumWage.V1] with
  | .ok modules => IO.println s!"imports {modules.toList}"
  | .error why => IO.println (wrapped s!"finding: {why}")

-- The paths written: the package's modules only, each once, sorted, with a review's number as a
-- folder of its own.
/-- info: #["OWL/Core.lean", "OWL/World/ES/Cells/CivicAgeOfMajority/reviews/97/Cases.lean"] -/
#guard_msgs in
#eval packagePaths #[`Lean, `OWL.World.ES.Cells.CivicAgeOfMajority.reviews.«97».Cases, `OWL.Core,
  `Std.Time, `OWL.Core]

/-- The file `owl-audit imports` writes for a small package: a cell whose `Cases.lean` imports a
module that is not there, and an audit module, which is read too. -/
def package : List (String × String) :=
  [("OWL/Core.lean", "import OWL.Core.Date\n"), ("OWL/Core/Date.lean", ""),
   ("OWL/World/ZZ/Cells/A/Local.lean", "import OWL.Core\n"),
   ("OWL/World/ZZ/Cells/A/Encoding.lean", "import OWL.Core\nimport OWL.World.ZZ.Cells.A.Local\n"),
   ("OWL/World/ZZ/Cells/A/Cases.lean", "import OWL.World.ZZ.Cells.A.Gone\n"),
   ("OWL/Audit/Tool.lean", "import Lean\nimport OWL.Core\n")]

/--
info: the imports of 6 modules written to imports.json
status 0, schema "imports/1"
OWL/Audit/Tool.lean: ["OWL/Core.lean"]
OWL/Core.lean: ["OWL/Core/Date.lean"]
OWL/Core/Date.lean: []
OWL/World/ZZ/Cells/A/Cases.lean: ["OWL/World/ZZ/Cells/A/Gone.lean"]
OWL/World/ZZ/Cells/A/Encoding.lean: ["OWL/Core.lean","OWL/World/ZZ/Cells/A/Local.lean"]
OWL/World/ZZ/Cells/A/Local.lean: ["OWL/Core.lean"]
-/
#guard_msgs in
#eval show IO Unit from IO.FS.withTempDir fun root => do
  for (path, text) in package do put root path text
  let status ← quoted root (runImports "." "imports.json")
  let written := (Json.parse (← IO.FS.readFile (root / "imports.json"))).toOption.getD .null
  IO.println s!"status {status}, schema {(written.getObjValD "schema").compress}"
  if let .obj files := written.getObjValD "files" then
    for (path, imports) in files.toArray do
      IO.println s!"{path}: {imports.compress}"

-- Read from another folder with `--root`, the paths are the same, from the package root.
/--
info: status 0, OWL/World/ZZ/Cells/A/Cases.lean: ["OWL/World/ZZ/Cells/A/Gone.lean"]
-/
#guard_msgs in
#eval show IO Unit from IO.FS.withTempDir fun folder => do
  for (path, text) in package do put (folder / "package") path text
  let out := folder / "imports.json"
  let (_, status) ← IO.FS.withIsolatedStreams
    (runCommand ["--root", (folder / "package").toString, "--out", out.toString])
  let written := (Json.parse (← IO.FS.readFile out)).toOption.getD .null
  let cases := (written.getObjValD "files").getObjValD "OWL/World/ZZ/Cells/A/Cases.lean"
  IO.println s!"status {status}, OWL/World/ZZ/Cells/A/Cases.lean: {cases.compress}"

-- A header that cannot be read stops the command, and it writes no file.
/--
info: error: OWL/Core.lean: Lean.parseImports' cannot read the header: OWL/Core.lean:1:6: unexpected
  end of input
1 of 1 headers cannot be read alike by both readers; no file was written
status 1, file written: false
-/
#guard_msgs in
#eval show IO Unit from IO.FS.withTempDir fun root => do
  put root "OWL/Core.lean" "import"
  let status ← quoted root (runImports "." "imports.json")
  IO.println s!"status {status}, file written: {← (root / "imports.json").pathExists}"

/-! ## The list of modules a build was to compile -/

/-- Lay out a package root with `files`, read the list `list` as the audits read it, and say what
they make of it: the modules they read, or that they stop. -/
def readList (files : List String) (list : String) (exceptAudit : Bool := false) : IO Unit :=
  IO.FS.withTempDir fun root => do
    for file in files do put root file
    put root "modules.txt" list
    match ← quoted root (modulesToRead (some "modules.txt") exceptAudit) with
    | some modules => IO.println s!"reads {(modules.map (·.name)).toList}"
    | none => IO.println "stops"

/-- A cell built after a change: its two modules, Core's, and an audit module the lint compiled. -/
def built : List String :=
  ["OWL/Core.lean", "OWL/World/ZZ/Cells/A/Local.lean", "OWL/World/ZZ/Cells/A/Encoding.lean",
   ".lake/build/lib/lean/OWL/Core.olean", ".lake/build/lib/lean/OWL/World/ZZ/Cells/A/Local.olean",
   ".lake/build/lib/lean/OWL/World/ZZ/Cells/A/Encoding.olean",
   ".lake/build/lib/lean/OWL/Audit/Tool.olean"]

-- Every listed module is compiled and nothing else is: the audits read the list. The audit's own
-- compiled module is outside the rule.
/-- info: reads [OWL.Core, OWL.World.ZZ.Cells.A.Encoding, OWL.World.ZZ.Cells.A.Local] -/
#guard_msgs in
#eval readList built "OWL/World/ZZ/Cells/A/Local.lean\nOWL/Core.lean\n\
  OWL/World/ZZ/Cells/A/Encoding.lean\n"

-- A listed module with no compiled file stops them.
/--
info: error: OWL.World.ZZ.Cells.B.Cases (OWL/World/ZZ/Cells/B/Cases.lean) has no compiled file,
  .lake/build/lib/lean/OWL/World/ZZ/Cells/B/Cases.olean: the build left it out
1 of 4 modules have no compiled file
stops
-/
#guard_msgs in
#eval readList built "OWL/Core.lean\nOWL/World/ZZ/Cells/A/Local.lean\n\
  OWL/World/ZZ/Cells/A/Encoding.lean\nOWL/World/ZZ/Cells/B/Cases.lean\n"

-- So does a listed module of the audit's, which the build was to compile too, even for the kernel
-- replay, which only without a list excuses the audit's modules.
/--
info: error: OWL.Audit.Lint (OWL/Audit/Lint.lean) has no compiled file,
  .lake/build/lib/lean/OWL/Audit/Lint.olean: the build left it out
1 of 4 modules have no compiled file
stops
-/
#guard_msgs in
#eval readList built "OWL/Core.lean\nOWL/World/ZZ/Cells/A/Local.lean\n\
  OWL/World/ZZ/Cells/A/Encoding.lean\nOWL/Audit/Lint.lean\n" (exceptAudit := true)

-- A compiled module the list does not name stops them.
/--
info: error: OWL.World.ZZ.Cells.A.Encoding has a compiled file, and the list of modules the build
  was to compile does not name it
1 compiled modules outside the list
stops
-/
#guard_msgs in
#eval readList built "OWL/Core.lean\nOWL/World/ZZ/Cells/A/Local.lean\n"

-- A list that names nothing, or a line that is not a module's source path, stops them too.
/--
info: error: modules.txt names no module
stops
-/
#guard_msgs in
#eval readList built "\n"

/--
info: error: modules.txt: OWL/../Core.lean is not the source path of a module under OWL/
-/
#guard_msgs in
#eval show IO Unit from do
  try readList built "OWL/../Core.lean\n"
  catch error => IO.println s!"error: {error}"

end OWL.Audit.Imports.Tests
