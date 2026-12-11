import OWL.Audit.Kernel

/-!
# Tests of what a replayed module may import, and of how the parts share the modules

Each test of an import lays out a folder as a build that ran code could leave it: a folder
`toolchain` for Lean's own compiled files and a folder `build` for the build's, in that order on the
search path, as the replay sets it. Where an import comes from depends only on which files and
folders exist, so empty files stand for compiled ones. `#guard_msgs` checks what the replay makes of
each import of a replayed module (`sourceOf`) and what it says of one it may not take
(`Source.problem?`).

The last tests check the order in which the parts take the modules (`replayOrder`), and how a part
takes one (`claim`).
-/

namespace OWL.Audit.Kernel.Tests

open Lean System

/-- Write an empty file at `path` under `folder`, and the folders above it. -/
def touch (folder : FilePath) (path : String) : IO Unit := do
  let file := folder / path
  if let some parent := file.parent then IO.FS.createDirAll parent
  IO.FS.writeFile file ""

/-- Where an import comes from, in a word. -/
def describe : Source → String
  | .replayed => "replayed"
  | .toolchain => "toolchain"
  | .audit => "audit"
  | .elsewhere _ => "elsewhere"
  | .missing => "missing"

/-- `text` in lines of at most `width` characters, broken between words. -/
def wrap (width : Nat) (text : String) : List String :=
  let (lines, last) := (text.splitOn " ").foldl (init := ([], "")) fun (lines, line) word =>
    if line.isEmpty then (lines, word)
    else if line.length + 1 + word.length ≤ width then (lines, line ++ " " ++ word)
    else (lines ++ [line], word)
  if last.isEmpty then lines else lines ++ [last]

/-- Lay out `files` under a new folder, and say where each of `imports` comes from when the replay
checks the modules `replayed`, and what it says of an import it may not take, with folders named
from the new folder and in lines short enough to read. -/
def sources (files : List String) (replayed : List Name) (imports : List Name) : IO Unit :=
  IO.FS.withTempDir fun folder => do
    for file in files do touch folder file
    let toolchain := folder / "toolchain"
    let searchPath : Lean.SearchPath := [toolchain, folder / "build"]
    let checked := replayed.foldl NameSet.insert {}
    for imported in imports do
      let source ← sourceOf searchPath toolchain checked imported
      IO.println s!"{imported}: {describe source}"
      if let some problem := source.problem? imported then
        for line in wrap 96 (problem.replace (folder.toString ++ "/") "") do
          IO.println s!"  {line}"

-- The replay and the axiom audit look modules up in the toolchain's folder of Lean's own compiled
-- files first, then in the build's, and in no folder that `LEAN_PATH` names.
/-- info: the toolchain's folder, then the build's, and nothing else -/
#guard_msgs in
#eval show IO Unit from do
  let saved ← searchPathRef.get
  let toolchain ← useSearchPath
  let searchPath ← searchPathRef.get
  searchPathRef.set saved
  let expected := [← getLibDir (← findSysroot), (← IO.currentDir) / buildFolder]
  if toolchain == (← getLibDir (← findSysroot)) && searchPath == expected then
    IO.println "the toolchain's folder, then the build's, and nothing else"
  else
    IO.println s!"{searchPath}"

/-- A toolchain with `Init` and `Lean`, and a build with two cells. -/
def layout : List String :=
  ["toolchain/Init.olean", "toolchain/Init/Prelude.olean", "toolchain/Lean/Elab.olean",
    "build/OWL/World/ZZ/Cells/A/Encoding.olean", "build/OWL/World/ZZ/Cells/B/Encoding.olean"]

-- A cell may import Lean's own modules and the modules the replay checks.
/--
info: Init.Prelude: toolchain
Lean.Elab: toolchain
OWL.World.ZZ.Cells.B.Encoding: replayed
-/
#guard_msgs in
#eval sources layout [`OWL.World.ZZ.Cells.A.Encoding, `OWL.World.ZZ.Cells.B.Encoding]
  [`Init.Prelude, `Lean.Elab, `OWL.World.ZZ.Cells.B.Encoding]

-- A module of the audit is not replayed, and the pull request's build compiled it: a cell may not
-- import it.
/--
info: OWL.Audit.Modules: audit
  it imports OWL.Audit.Modules, a module of the audit, which the replay does not check
-/
#guard_msgs in
#eval sources (layout ++ ["build/OWL/Audit/Modules.olean"])
  [`OWL.World.ZZ.Cells.A.Encoding, `OWL.World.ZZ.Cells.B.Encoding] [`OWL.Audit.Modules]

-- A compiled file the build wrote outside what the replay checks may not be imported: one outside
-- `OWL/`, and one under `OWL/` that the replay does not check, as one behind a link it does not
-- follow would be. A module with no compiled file is refused too.
/--
info: Evil.Lemmas: elsewhere
  it imports Evil.Lemmas, which is neither one of Lean's own modules nor one the replay checks:
  its compiled file would be read from build
OWL.World.ZZ.Hidden: elsewhere
  it imports OWL.World.ZZ.Hidden, which is neither one of Lean's own modules nor one the replay
  checks: its compiled file would be read from build
OWL.World.ZZ.Absent: missing
  it imports OWL.World.ZZ.Absent, which has no compiled file
Nowhere.Module: missing
  it imports Nowhere.Module, which has no compiled file
-/
#guard_msgs in
#eval sources (layout ++ ["build/Evil/Lemmas.olean", "build/OWL/World/ZZ/Hidden.olean"])
  [`OWL.World.ZZ.Cells.A.Encoding, `OWL.World.ZZ.Cells.B.Encoding]
  [`Evil.Lemmas, `OWL.World.ZZ.Hidden, `OWL.World.ZZ.Absent, `Nowhere.Module]

-- Lean's own packages are looked up in the toolchain's folder first, so a folder `Init` or `Lean`
-- that the build wrote does not stand in for Lean's: an import of a module the build added there
-- is looked for in the toolchain's folder, where there is none, and the replay fails to load it.
/--
info: Init.Prelude: toolchain
Init.Fake: toolchain
Lean.Elab: toolchain
-/
#guard_msgs in
#eval sources (layout ++ ["build/Init.olean", "build/Init/Prelude.olean", "build/Init/Fake.olean",
    "build/Lean/Elab.olean"])
  [`OWL.World.ZZ.Cells.A.Encoding, `OWL.World.ZZ.Cells.B.Encoding]
  [`Init.Prelude, `Init.Fake, `Lean.Elab]

-- The parts take the modules of cases first, a cell's and a review's, then the others, each in the
-- order of their names, as `compiledModules` sorts them.
/--
info: OWL.World.ES.Cells.A.Cases
OWL.World.ZZ.Cells.B.Cases
OWL.World.ZZ.Cells.B.reviews.«7».Cases
OWL.Core.Date
OWL.World.ES.Cells.A.Encoding
OWL.World.ZZ.Cells.B.Encoding
-/
#guard_msgs in
#eval show IO Unit from do
  let modules := #[`OWL.Core.Date, `OWL.World.ES.Cells.A.Cases, `OWL.World.ES.Cells.A.Encoding,
    `OWL.World.ZZ.Cells.B.Cases, `OWL.World.ZZ.Cells.B.Encoding,
    `OWL.World.ZZ.Cells.B.reviews.«7».Cases]
  for module in replayOrder modules do IO.println module

-- A part takes a module by creating its file in the replay's folder of claims: the first part that
-- tries takes it, and a later one does not. A folder that does not exist is an error, not a module
-- another part took, so a part that cannot take modules fails rather than replays none.
/--
info: first: true
again: false
another: true
in a folder that does not exist: an error
-/
#guard_msgs in
#eval show IO Unit from IO.FS.withTempDir fun claims => do
  IO.println s!"first: {← claim claims `OWL.World.ZZ.Cells.A.Cases}"
  IO.println s!"again: {← claim claims `OWL.World.ZZ.Cells.A.Cases}"
  IO.println s!"another: {← claim claims `OWL.World.ZZ.Cells.B.Cases}"
  try
    let taken ← claim (claims / "absent") `OWL.World.ZZ.Cells.A.Cases
    IO.println s!"in a folder that does not exist: {taken}"
  catch _ =>
    IO.println "in a folder that does not exist: an error"

end OWL.Audit.Kernel.Tests
