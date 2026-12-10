import OWL.Audit.Axioms
import OWL.Audit.Lint

/-!
# owl-audit

The checks that read the package as data, as one program. Run it from the package root:

```sh
lake exe owl-audit lint
lake build --wfail
lake exe owl-audit axioms
```

`lake exe` builds the program, Core and the topics before it runs, and nothing else: the lint reads
the other files as text, before anything builds them. Each command prints what it finds and exits
with status 1 when it finds a problem, and 2 when it could not run.

- `lint`: every Lean file a pull request can change is held, as syntax, to the rules of its role,
  and the report the other checks read is written. `docs/lint.md` explains it.
- `axioms`: every declaration rests only on `propext`, `Classical.choice` and `Quot.sound`. It reads
  the compiled files, so the package is built first.

The data export will be a command beside them.
-/

namespace OWL.Audit

/-- The program's commands, by name, each given the arguments after its name. -/
def commands : List (String × (List String → IO UInt32)) :=
  [("lint", Lint.runLint),
   ("axioms", fun
      | [] => runAxioms
      | _ => do
        IO.eprintln "usage: owl-audit axioms"
        return 2)]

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
