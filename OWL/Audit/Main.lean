import OWL.Audit.Axioms
import OWL.Audit.Code
import OWL.Audit.Imports
import OWL.Audit.Kernel
import OWL.Audit.Lint
import OWL.Audit.Score

/-!
# owl-audit

The checks that read the package as data, as one program. Run it from the package root:

```sh
lake exe owl-audit lint
lake build --wfail
lake exe owl-audit kernel
lake exe owl-audit axioms
lake exe owl-audit code
```

`lake exe` builds the program, Core and the topics before it runs, and nothing else: the lint reads
the other files as text, before anything builds them. Each command prints what it finds and exits
with status 1 when it finds a problem, and 2 when it could not run.

- `lint`: every Lean file a pull request can change is held, as syntax, to the rules of its role,
  and the report the other checks read is written. `docs/lint.md` explains it.
- `kernel`: Lean's kernel accepts every declaration of the compiled package again, each module
  against its imports, as Lean's `leanchecker` checks them, but one module after another in each of
  a few processes, `--parts N` of them, each of which takes the next module when it has replayed
  one. The modules that `--alone PATH` names, once for each, are replayed first, one at a time.
  `OWL.Audit.Kernel` says why.
- `axioms`: every declaration rests only on `propext`, `Classical.choice` and `Quot.sound`. It reads
  the compiled files, so the package is built first.
- `code`: every declaration is compiled from the definition the kernel checked, and from nothing
  else. It reads the compiled files too. `OWL.Audit.Code` lists the ways Lean gives a declaration
  other compiled code.
- `score FILE`: each case in a file of cases, such as a review's `Cases.lean`, is run against the
  cell, and each that fails is shown with the cell's answer. It loads the cell from the build, so
  the cell is built first. `OWL.Audit.Score` says how.
- `imports [--root DIR] --out FILE`: the modules of the package that each source file imports,
  read from the headers before anything is built, for the plan of a build of part of the package.
  `OWL.Audit.Imports` says how.

`kernel`, `axioms` and `code` read every module of the package. After a build of part of it, each
takes `--modules FILE`, the list of the modules that build was to compile, and reads those, and
then each listed module must have a compiled file and each compiled module but the audit's must be
listed (`OWL.Audit.modulesToRead`).

The data export is a program of its own, `owl-export`, in `OWL.Audit.Export.Main`, and so is the
export of given cells, `owl-export-cells`, in `OWL.Audit.Export.CellsMain`.
-/

namespace OWL.Audit

/-- Say how the kernel replay is run, and fail. -/
def kernelUsage : IO UInt32 := do
  IO.eprintln "usage: owl-audit kernel [--parts N] [--modules FILE] [--alone PATH]..."
  return 2

/-- The options of the kernel replay. -/
structure KernelOptions where
  /-- The parts it runs in, where given. -/
  parts : Option Nat := none
  /-- The list of the modules that a build of part of the package was to compile, where given. -/
  list : Option System.FilePath := none
  /-- The source paths of the modules it replays first, one at a time. -/
  alone : Array System.FilePath := #[]

/-- Read the kernel replay's options after `options`: `--parts N`, with `N` a numeral above 0, and
`--modules FILE`, each at most once, and `--alone PATH` as often as wanted, in any order. `none`
when the arguments are anything else. -/
def kernelOptions (options : KernelOptions) : List String → Option KernelOptions
  | [] => some options
  | "--parts" :: n :: rest =>
    match options.parts, n.toNat? with
    | none, some count@(_ + 1) => kernelOptions { options with parts := some count } rest
    | _, _ => none
  | "--modules" :: file :: rest =>
    if options.list.isSome then none else kernelOptions { options with list := some file } rest
  | "--alone" :: path :: rest =>
    kernelOptions { options with alone := options.alone.push path } rest
  | _ => none

/-- Run the kernel replay with its options, or say how it is run. -/
def kernel : List String → IO UInt32
  | ["--claims", folder] => replayPart folder
  | arguments =>
    match kernelOptions {} arguments with
    | some options => runKernel (options.parts.getD kernelParts) options.list options.alone
    | none => kernelUsage

/-- Run an audit over every module of the package or, with `--modules FILE`, the modules the file
names, or say how it is run. -/
def auditWith (name : String) (run : Option System.FilePath → IO UInt32) :
    List String → IO UInt32
  | [] => run none
  | ["--modules", file] => run (some file)
  | _ => do
    IO.eprintln s!"usage: owl-audit {name} [--modules FILE]"
    return 2

/-- The program's commands, by name, each given the arguments after its name. -/
def commands : List (String × (List String → IO UInt32)) :=
  [("lint", Lint.runLint),
   ("axioms", auditWith "axioms" (runAxioms ·)),
   ("code", auditWith "code" (runCode ·)),
   ("score", Score.runScore),
   ("imports", Imports.runCommand),
   ("kernel", kernel)]

end OWL.Audit

/-- Run the command named on the command line and return its exit status: 0 when it found
nothing, 1 when it found a problem, and 2 when it was not understood or could not run, so that a
check that could not run is never taken for one that ran. -/
def main (args : List String) : IO UInt32 := do
  match args with
  | name :: rest =>
    if let some command := OWL.Audit.commands.lookup name then
      try
        return ← command rest
      catch error =>
        IO.eprintln s!"owl-audit {name}: could not run: {error}"
        return 2
  | _ => pure ()
  IO.eprintln s!"usage: lake exe owl-audit <command>, where <command> is one of: \
    {", ".intercalate (OWL.Audit.commands.map (·.1))}"
  return 2
