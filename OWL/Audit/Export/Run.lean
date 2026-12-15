import Std.Time
import OWL.Audit.Code
import OWL.Audit.Export.Files

/-!
# The export's run

What `owl-export` (`OWL.Audit.Export.Main`) and `owl-export-cells` (`OWL.Audit.Export.CellsMain`)
both run: read the command line's options, check the compiled modules, run the cells, and write
their files. `owl-export` runs every cell of the package and writes the matrix and the board too.
`owl-export-cells` runs the cells a file lists, after a build of part of the package, and writes
their files alone (`runExport` with `cells`).
-/

namespace OWL.Audit.Export

open Lean Meta System

/-- What the command line gives. -/
structure Options where
  /-- The folder to write into. -/
  out : Option String := none
  /-- The text mirror's folder. -/
  texts : Option String := none
  /-- The main repository. -/
  repo : Option String := none
  /-- The main repository's commit. -/
  commit : Option String := none
  /-- The ledger's folder. -/
  ledger : Option String := none
  /-- The ledger's commit. -/
  ledgerCommit : Option String := none
  /-- The claims file. -/
  claims : Option String := none
  /-- The points file. -/
  points : Option String := none
  /-- The time the files are generated at. -/
  now : Option String := none

/-- How to run the export. -/
def usage : String :=
  "usage: lake exe owl-export OUT --texts DIR --repo OWNER/NAME --commit SHA \
  [--ledger DIR --ledger-commit SHA [--points FILE]] [--claims FILE] [--now YYYY-MM-DDTHH:MM:SSZ]"

/-- Read the command line. -/
def readOptions (o : Options) : List String → Except String Options
  | [] => .ok o
  | "--texts" :: v :: rest => readOptions { o with texts := some v } rest
  | "--repo" :: v :: rest => readOptions { o with repo := some v } rest
  | "--commit" :: v :: rest => readOptions { o with commit := some v } rest
  | "--ledger" :: v :: rest => readOptions { o with ledger := some v } rest
  | "--ledger-commit" :: v :: rest => readOptions { o with ledgerCommit := some v } rest
  | "--claims" :: v :: rest => readOptions { o with claims := some v } rest
  | "--points" :: v :: rest => readOptions { o with points := some v } rest
  | "--now" :: v :: rest => readOptions { o with now := some v } rest
  | arg :: rest =>
    if arg.startsWith "-" then .error s!"{arg} is not an option, or has no value"
    else if o.out.isSome then .error s!"{arg}: the folder to write into is named twice"
    else readOptions { o with out := some arg } rest

/-- Whether a string is a git commit: 40 lowercase hexadecimal characters. -/
def isCommit (s : String) : Bool :=
  s.length == 40 && s.all fun c => c.isDigit || ('a' ≤ c && c ≤ 'f')

/-- Whether a string names a repository on GitHub, as owner/name. -/
def isRepo (s : String) : Bool :=
  match s.splitOn "/" with
  | [owner, name] => !owner.isEmpty && !name.isEmpty &&
    (owner ++ name).all fun c => c.isAlphanum || c == '-' || c == '_' || c == '.'
  | _ => false

/-- Read a claims file, contract `claims/1`: each granted claim, by cell id, as the board writes
a claim. -/
def readClaims (path : FilePath) : IO (Std.HashMap String Json) := do
  let value ← readJson path
  unless text value "schema" == "claims/1" do
    throw (IO.userError s!"{path} is not a claims/1 file")
  return (items value "claims").foldl (init := {}) fun found claim =>
    found.insert (text claim "cell")
      (Json.mkObj [("account", field claim "account"), ("since", field claim "since")])

/-- Read a points file, contract `points/1`: its accounts, which the board copies into its
contributors. It must have been computed from the commit of the ledger the export reads. -/
def readPoints (path : FilePath) (ledgerCommit : String) : IO (Array Json) := do
  let value ← readJson path
  unless text value "schema" == "points/1" do
    throw (IO.userError s!"{path} is not a points/1 file")
  unless text value "ledger_commit" == ledgerCommit do
    throw (IO.userError s!"{path} was not computed from the ledger at {ledgerCommit}")
  let .arr accounts := field value "accounts"
    | throw (IO.userError s!"{path} lists no accounts")
  return accounts

/-- Every cell's folder, from the root, with the constant its `cell` is, its cell id, and the
error that stopped it if one did. -/
def findCells (folders : Array String) :
    GenM (Std.HashMap String Name × Array (String × String)) := do
  let mut cells : Std.HashMap String Name := {}
  let mut failed := #[]
  for folder in folders do
    let cell := moduleOfPath folder ++ `cell
    try
      unless (← getEnv).contains cell do throwError "Encoding.lean defines no `cell`"
      let topic ← topicOf cell
      let id := (← evalString (← mkAppM ``OWL.Cell.jurisdiction #[mkConst cell])) ++ ":" ++
        (← evalString (mkApp (mkConst ``OWL.Topic.id) topic))
      if let some other := cells[id]? then throwError "{other} is the cell {id} too"
      cells := cells.insert id cell
    catch error =>
      failed := failed.push (folder, ← error.toMessageData.toString)
  return (cells, failed)

/-- What the compiled package says: every topic version, every cell run on the export's date,
the cells that could not be, and the topics interaction records set at each jurisdiction. -/
def analyse (asOf places : Expr) (folders : Array String) :
    GenM (Array TopicDef × Array CellRun × Array (String × String) × Array (String × String)) := do
  let topics ← findTopics
  let (cells, failedFirst) ← findCells folders
  let mut runs := #[]
  let mut failed := failedFirst
  for folder in folders do
    if failed.any (·.1 == folder) then continue
    let saved ← get
    try
      runs := runs.push (← runCell cells topics folder asOf places)
    catch error =>
      set saved
      failed := failed.push (folder, ← error.toMessageData.toString)
  return (topics, runs, failed, ← recordsSetting asOf places)

/-- JSON written out after `out`, two spaces to a level after `indent`, with each object's keys
in sorted order, so that two exports of the same data are the same bytes. -/
partial def render (out indent : String) : Json → String
  | .arr values =>
    if values.isEmpty then out ++ "[]" else
    let inner := indent ++ "  "
    let (out, _) := values.foldl (init := (out ++ "[", true)) fun (acc, first) value =>
      (render (acc ++ (if first then "\n" else ",\n") ++ inner) inner value, false)
    out ++ "\n" ++ indent ++ "]"
  | .obj fields =>
    let pairs := fields.toArray.qsort fun a b => decide (a.1 < b.1)
    if pairs.isEmpty then out ++ "{}" else
    let inner := indent ++ "  "
    let (out, _) := pairs.foldl (init := (out ++ "{", true)) fun (acc, first) (key, value) =>
      let acc := acc ++ (if first then "\n" else ",\n") ++ inner ++ Json.renderString key ++ ": "
      (render acc inner value, false)
    out ++ "\n" ++ indent ++ "}"
  | other => out ++ other.compress

/-- Write a file of the export: JSON, indented, ending with a new line. -/
def writeJson (out : FilePath) (path : String) (value : Json) : IO Unit := do
  let target := out / path
  if let some parent := target.parent then IO.FS.createDirAll parent
  IO.FS.writeFile target (render "" "" value ++ "\n")

/-- The modules the export loads: Core, the topics and the jurisdictions. -/
def exportedModules (modules : Array PackageModule) : Array PackageModule :=
  modules.filter fun m =>
    [`OWL.Core, `OWL.Topics, `OWL.World].any (·.isPrefixOf m.name)

/-- The modules the export of given cells loads: Core, the topics, and every module of each cell's
folder, its reviews' included. -/
def givenModules (modules : Array PackageModule) (folders : Array String) :
    Array PackageModule :=
  modules.filter fun m =>
    [`OWL.Core, `OWL.Topics].any (·.isPrefixOf m.name) ||
      folders.any fun folder => m.source.toString.startsWith (folder ++ "/")

/-- The folders of the cells a file lists, one a line, as `tools/owllib/buildplan.py` writes them,
such as `OWL/World/ZZ/Cells/LaborMinimumWage`, sorted, each once. Each must be one of `folders`,
the folders of the package's cells. -/
def listedCells (file : FilePath) (folders : Array String) : IO (Array String) := do
  let mut found := #[]
  for line in (← IO.FS.readFile file).splitOn "\n" do
    if line.isEmpty || found.contains line then continue
    unless folders.contains line do
      throw (IO.userError s!"{file}: {line} is not the folder of a cell of the package")
    found := found.push line
  return found.qsort (· < ·)

/-- What the compiled-code audit finds in the modules the export loads, a line each. It reads them
with no extension loaded, so that nothing of theirs runs: Lean 4.36 switches initialisers on to
load a module with its extensions, as the export then must, to run the cells. `package` is every
module of the package. -/
def compiledCodeProblems (modules package : Array PackageModule) : IO (Array String) := do
  let env ← loadModules (modules.map (·.name))
  let names : Std.HashSet Name := package.foldl (·.insert ·.name) {}
  let loaded := env.header.moduleNames
  let mut found := #[]
  for i in [0:loaded.size] do
    let m := loaded[i]!
    if modules.any (·.name == m) then
      for problem in codeProblems env names i do
        found := found.push s!"{m}: {problem}"
  return found

/-- Run the export with the options read, and return its exit status. With `cells`, a file that
lists the folders of cells, it loads Core, the topics and those cells only, runs those cells, and
writes their files and no matrix or board, which count every cell. -/
unsafe def runExport (o : Options) (cells : Option FilePath := none) : IO UInt32 := do
  let some out := o.out | throw (IO.userError "name the folder to write into")
  let some texts := o.texts | throw (IO.userError "name the text mirror's folder with --texts")
  let some repo := o.repo | throw (IO.userError "name the repository with --repo")
  let some commit := o.commit | throw (IO.userError "name the commit with --commit")
  unless isRepo repo do throw (IO.userError s!"{repo} is not owner/name")
  unless isCommit commit do throw (IO.userError s!"{commit} is not a full commit")
  if o.ledger.isSome != o.ledgerCommit.isSome then
    throw (IO.userError "give --ledger and --ledger-commit together")
  if let some c := o.ledgerCommit then
    unless isCommit c do throw (IO.userError s!"{c} is not a full commit")
  if o.points.isSome && o.ledger.isNone then
    throw (IO.userError "give --points only with the ledger it was computed from")
  let seconds ← match o.now with
    | some t => match parseTime t with
      | some s => pure s
      | none => throw (IO.userError s!"{t} is not a time YYYY-MM-DDTHH:MM:SSZ")
    | none => pure (← Std.Time.Timestamp.now).toSecondsSinceUnixEpoch.val.toNat
  let now := momentOf seconds
  let out : FilePath := out
  let texts : FilePath := texts
  if ← out.pathExists then
    unless (← out.readDir).isEmpty do throw (IO.userError s!"{out} is not empty")
  unless ← (texts / "manifest.json").pathExists do
    throw (IO.userError s!"{texts} holds no manifest.json: it is not the text mirror")
  let started ← IO.monoMsNow
  let package ← packageModules
  let every ← cellFolders
  let folders ← match cells with
    | some file => listedCells file every
    | none => pure every
  let modules := match cells with
    | some _ => givenModules package folders
    | none => exportedModules package
  if modules.isEmpty then
    throw (IO.userError s!"no module in {sourceFolder}/; run owl-export from the package root")
  let missing ← uncompiled modules
  for m in missing do
    IO.eprintln s!"error: {m.name} ({m.source}) has no compiled file: the build left it out"
  unless missing.isEmpty do return 1
  let refused ← compiledCodeProblems modules package
  for line in refused do
    IO.eprintln s!"error: {line}"
  unless refused.isEmpty do
    IO.eprintln s!"{refused.size} problems in the compiled code; no cell was run"
    return 1
  enableInitializersExecution
  discard useSearchPath
  let wanted := (modules.map (·.name)).push `OWL.Audit.Export.Values
  let env ← importModules (wanted.map ({ module := · })) {} (loadExts := true)
  let places ← readRegistry "."
  let asOf := dateExpr now.year now.month now.dayOfMonth
  let core : Core.Context := { fileName := "<owl-export>", fileMap := default, maxHeartbeats := 0 }
  let ((topics, runs, failedRuns, settings), _) ← ((do
      let placesExpr ← stringsExpr (places.map (·.id))
      (analyse asOf placesExpr folders).run' {} : MetaM _).run' {} {}).toIO core { env }
  let ctx : Context := {
    now, repo, commit, pin := ← readPin ".", ledger := o.ledger.map FilePath.mk,
    ledgerCommit := o.ledgerCommit, claims := ← o.claims.mapM (readClaims ·),
    points := ← o.points.mapM fun path => readPoints path (o.ledgerCommit.getD ""),
    places, currencies := ← readCurrencies ".",
    mirror := { root := texts, parts := ← IO.mkRef {} } }
  let mut failed := failedRuns
  let mut merged := #[]
  for run in runs do
    try
      merged := merged.push (← mergedOf ctx topics run)
    catch error =>
      failed := failed.push (run.folder, toString error)
  let delegations := merged.flatMap fun m => m.delegatedTo.map (m.topic, ·)
  let known (place topic : String) : Bool :=
    kindOf place == "iso-3166-1" || delegations.contains (topic, place) ||
      settings.contains (topic, place)
  let newest := topics.foldl (fun acc t =>
    if acc.any fun n => n.id == t.id && n.version > t.version then acc
    else (acc.filter (·.id != t.id)).push t) #[]
  let slots := (places.filter ownLaw).flatMap fun p => newest.map fun t =>
    let id := p.id ++ ":" ++ t.id
    { place := p, topic := t.id, merged := merged.find? (·.id == id),
      scopeKnown := known p.id t.id, blocked := blockOf p t.id,
      claim := ctx.claims.bind (·[id]?) : Slot }
  let scope (m : Merged) : Bool × Bool :=
    let isKnown := known m.run.jurisdiction m.topic
    (isKnown, isKnown && ownLaw m.place && !inventedId m.run.jurisdiction)
  IO.FS.createDirAll out
  let mut written := 0
  for m in merged do
    let (isKnown, inTotal) := scope m
    match cellFile ctx m isKnown inTotal with
    | .ok file =>
      writeJson out s!"cells/{m.run.jurisdiction}/{m.topic}.json" file
      written := written + 1
    | .error why => failed := failed.push (m.run.folder, why)
  if cells.isNone then
    for t in topics do
      match matrixFile ctx t slots merged scope with
      | .ok file => writeJson out s!"matrix/{t.id}/{t.version}.json" file
      | .error why => failed := failed.push (s!"the matrix of {t.id} version {t.version}", why)
    writeJson out "board.json" (boardFile ctx newest slots merged)
  for (where_, why) in failed do
    IO.eprintln s!"error: {where_}: {why}"
  let took := (← IO.monoMsNow) - started
  if cells.isNone then
    IO.println s!"{written} of {folders.size} cells, {topics.size} topic versions and the board \
      written to {out} in {took} ms, as of {now.date}"
  else
    IO.println s!"{written} of the {folders.size} cells listed written to {out} in {took} ms, as \
      of {now.date}; no matrix and no board, which count every cell"
  return if failed.isEmpty && written == folders.size then 0 else 1

end OWL.Audit.Export
