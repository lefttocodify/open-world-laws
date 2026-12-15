import OWL.Audit.Export.Run

/-!
# owl-export-cells

The data export of given cells, for a pull request's build job that built part of the package, as
`tools/owllib/buildplan.py` plans it. Run it from the package root:

```sh
lake exe owl-export-cells OUT --cells FILE --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA] [--now YYYY-MM-DDTHH:MM:SSZ]
```

- `--cells` is a file that lists the folders of the cells to run, one a line, such as
  `OWL/World/ZZ/Cells/LaborMinimumWage`. Each must be the folder of a cell of the package.
- The other options are those of `owl-export` (`OWL.Audit.Export.Main`). `--claims` and `--points`
  feed only the board, which this program does not write, so it takes neither.

It is `owl-export` run on those cells alone. `lake exe` builds Core and the topics before it runs,
and nothing else, so each cell must have been built whole before: its `Local`, `Encoding`, `Cases`
and every review's `Cases`. It reads the compiled modules it loads, Core's, the topics' and the
cells', as the compiled-code audit does, with no extension loaded, and runs no cell when one holds
code other than its checked definition. Then it loads them, runs each cell in Lean's interpreter,
and writes each cell's file, contract cell/1. It writes no matrix and no board, which count every
cell: only the publish stage's export, which runs them all, writes those.

A cell's file can differ from the one the publish stage writes in two ways, both of them what the
contract says an unknown is, so the file still keeps its contract:

- a need on a cell that this export does not run reads as missing, as for a cell no one has
  written yet, and the answer shows the fact the need would have given as one it lacks;
- a scope that only another cell's delegation or an interaction record makes known reads as
  unknown, and the cell is then outside the total: the export loads no interaction record, and
  reads only the delegations of the cells it runs.

It exits with status 0 when it wrote the file of every cell listed, 1 when a cell or a file failed,
and 2 when it was not understood or could not run.
-/

namespace OWL.Audit.Export

/-- How to run the export of given cells. -/
def cellsUsage : String :=
  "usage: lake exe owl-export-cells OUT --cells FILE --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA] [--now YYYY-MM-DDTHH:MM:SSZ]"

/-- Read the command line of the export of given cells: the file that lists them, and the options
`owl-export` takes but those of the board. -/
def readCellsOptions (args : List String) : Except String (String × Options) := do
  let rec split : List String → Option String → List String → Except String (String × List String)
    | [], some file, rest => .ok (file, rest.reverse)
    | [], none, _ => .error "name the file that lists the cells with --cells"
    | "--cells" :: file :: more, none, rest => split more (some file) rest
    | "--cells" :: _ :: _, some _, _ => .error "--cells is given twice"
    | arg :: more, file, rest => split more file (arg :: rest)
  let (file, rest) ← split args none []
  let options ← readOptions {} rest
  if options.claims.isSome || options.points.isSome then
    .error "--claims and --points feed the board, which the export of given cells does not write"
  return (file, options)

end OWL.Audit.Export

/-- Run the export of given cells and return its exit status: 0 when the file of every cell listed
was written, 1 when a cell or a file failed, and 2 when the export was not understood or could not
run. -/
unsafe def main (args : List String) : IO UInt32 := do
  match OWL.Audit.Export.readCellsOptions args with
  | .error why =>
    IO.eprintln s!"owl-export-cells: {why}\n{OWL.Audit.Export.cellsUsage}"
    return 2
  | .ok (cells, options) =>
    try
      OWL.Audit.Export.runExport options (some cells)
    catch error =>
      IO.eprintln s!"owl-export-cells: could not run: {error}"
      return 2
