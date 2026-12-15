import OWL.Audit.Export.Run

/-!
# owl-export

The data export: it runs the compiled cells and writes the files the site is built from, as
contract 3 in `tools/schemas/README.md` fixes them. Run it from the package root:

```sh
lake exe owl-export OUT --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA [--points FILE]] [--claims FILE] [--now YYYY-MM-DDTHH:MM:SSZ]
```

- `OUT` is the folder to write into: absent or empty.
- `--texts` is a folder that holds the text mirror at the commit `texts-pin.toml` pins, as
  `tools/ci/jobs.py data` makes it after checking the mirror against the pin.
- `--repo` and `--commit` name the main repository and the commit the checkout is at, which the
  files record in `built_from`.
- `--ledger` is a folder that holds the `ledger` branch, with `--ledger-commit` its commit;
  `--claims` is a `claims/1` file. Without them the files say the ledger and the claims are
  unknown, as the contract says.
- `--points` is a `points/1` file that `tools/owllib/points.py` computed from the same commit of
  the ledger. The board copies its accounts into `contributors`; without it, they are unknown.
- `--now` fixes the time the files are generated at, and so the date the cells are asked about;
  without it, the clock gives it.

`lake exe` builds Core, the topics and the jurisdictions before it runs. The export first reads
their compiled modules as the compiled-code audit does, with no extension loaded, and runs nothing
when one holds code other than its checked definition. Then it loads them, finds every topic and
every cell in them, as the axiom audit finds the modules, and runs each cell in Lean's interpreter.
A cell that cannot be run, or whose files cannot be written, is reported, and the export then exits
with status 1, so a cell in the folders is never missing from the files unseen. It exits with status
2 when it was not understood or could not run.

The run itself is in `OWL.Audit.Export.Run`, which `owl-export-cells` (`OWL.Audit.Export.CellsMain`)
runs too, on given cells, for a pull request's build job that built part of the package.
-/

/-- Run the export and return its exit status: 0 when every file was written, 1 when a cell or a
file failed, and 2 when the export was not understood or could not run. -/
unsafe def main (args : List String) : IO UInt32 := do
  match OWL.Audit.Export.readOptions {} args with
  | .error why =>
    IO.eprintln s!"owl-export: {why}\n{OWL.Audit.Export.usage}"
    return 2
  | .ok options =>
    try
      OWL.Audit.Export.runExport options
    catch error =>
      IO.eprintln s!"owl-export: could not run: {error}"
      return 2
