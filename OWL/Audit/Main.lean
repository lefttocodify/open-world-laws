import OWL.Audit.Axioms

/-!
# owl-audit

The checks that read the compiled package as data, as one program. Run it from the package root:

```sh
lake exe owl-audit axioms
```

Before it runs, `lake exe` builds every library of the package, so the program reads compiled
files that match the sources. Each command prints what it finds and exits with a non-zero status
when it finds a problem.

- `axioms`: every declaration rests only on `propext`, `Classical.choice` and `Quot.sound`.

The lint and the data export will be commands beside it.
-/

namespace OWL.Audit

/-- The program's commands, by name. -/
def commands : List (String × IO UInt32) :=
  [("axioms", runAxioms)]

end OWL.Audit

/-- Run the command named on the command line and return its exit status. -/
def main (args : List String) : IO UInt32 := do
  match args with
  | [name] =>
    if let some command := OWL.Audit.commands.lookup name then
      return ← command
  | _ => pure ()
  IO.eprintln s!"usage: lake exe owl-audit <command>, where <command> is one of: \
    {", ".intercalate (OWL.Audit.commands.map (·.1))}"
  return 2
