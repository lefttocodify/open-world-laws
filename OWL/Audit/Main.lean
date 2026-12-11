import OWL.Audit.Axioms
import OWL.Audit.Code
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
  a few processes. `OWL.Audit.Kernel` says why.
- `axioms`: every declaration rests only on `propext`, `Classical.choice` and `Quot.sound`. It reads
  the compiled files, so the package is built first.
- `code`: every declaration is compiled from the definition the kernel checked, and from nothing
  else. It reads the compiled files too. `OWL.Audit.Code` lists the ways Lean gives a declaration
  other compiled code.
- `score FILE`: each case in a file of cases, such as a review's `Cases.lean`, is run against the
  cell, and each that fails is shown with the cell's answer. It loads the cell from the build, so
  the cell is built first. `OWL.Audit.Score` says how.

The data export is a program of its own, `owl-export`, in `OWL.Audit.Export.Main`.
-/

namespace OWL.Audit

/-- Say how the kernel replay is run, and fail. -/
def kernelUsage : IO UInt32 := do
  IO.eprintln "usage: owl-audit kernel [--parts N]"
  return 2

/-- The program's commands, by name, each given the arguments after its name. -/
def commands : List (String × (List String → IO UInt32)) :=
  [("lint", Lint.runLint),
   ("axioms", fun
      | [] => runAxioms
      | _ => do
        IO.eprintln "usage: owl-audit axioms"
        return 2),
   ("code", fun
      | [] => runCode
      | _ => do
        IO.eprintln "usage: owl-audit code"
        return 2),
   ("score", Score.runScore),
   ("kernel", fun
      | [] => runKernel kernelParts
      | ["--parts", n] => match n.toNat? with
        | some parts@(_ + 1) => runKernel parts
        | _ => kernelUsage
      | ["--part", part, "--of", n] => match part.toNat?, n.toNat? with
        | some part, some parts => if part < parts then replayPart part parts else kernelUsage
        | _, _ => kernelUsage
      | _ => kernelUsage)]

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
