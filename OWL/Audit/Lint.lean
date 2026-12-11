import OWL.Audit.Lint.Controls
import OWL.Audit.Lint.Report
import OWL.Audit.Modules
import OWL.Audit.Lint.Tree

/-!
# The lint

`owl-audit lint` reads every Lean file a pull request can change as syntax, checks it against the
rules of its role, and writes what it read as a report. It never elaborates or runs the files it
reads. The rules are in `OWL.Audit.Lint.Check`, the tables they draw on in
`OWL.Audit.Lint.Tables`, and `docs/lint.md` explains both. It also reads every file under
`OWL/World/` for bidirectional controls, as bytes (`OWL.Audit.Lint.Controls`).

```sh
owl-audit lint [--root DIR] [--report FILE] [--library DIR] [--names DIR]
```

- `--root` is the checkout to read, `.` by default.
- `--report` is where to write the report; without it, none is written.
- `--library` is the build to load syntax from, by default the build the program itself belongs to:
  the folder `lib/lean` beside the program's `bin`.
- `--names` is the build to take Core's and the topics' names from, by default the same.

Lean parses a file with the syntax of the modules it imports, so the lint loads that syntax before
it reads anything: Lean's library, which ships with the program's toolchain, and Core and the topics
from the build given by `--library`. Loading a module runs its start-up code, so that build is
always a build of `main`, made before any file of a pull request is present. A pull request's own
files are only ever read as text. A file of Core or a topic that a pull request changes is read too,
under rules that keep it from adding syntax or running code, so the syntax `main` loads is the
syntax the pull request's files are written in.

A pull request that changes Core or a topic may change its cells to match, and their names are then
the pull request's. Once its Core and topic files have passed the lint, the verdict builds them, and
reads the cells again with `--names` naming that build: names, topics and imports come from it, and
syntax still from `main`.

The program prints each problem as `file:line:column: [rule] message`, and exits with 1 when it
finds any, 0 when it finds none, and 2 when it could not run.
-/

namespace OWL.Audit.Lint

open Lean System

/-- The modules under `OWL/Topics/` of a build, from its compiled files. -/
partial def topicModules (library : FilePath) : IO (Array Name) := do
  let top := library / "OWL" / "Topics"
  unless ← top.isDir do return #[]
  let rec walk (folder : FilePath) (parts : List String) : IO (Array Name) := do
    let mut found := #[]
    for entry in ← folder.readDir do
      let path := folder / entry.fileName
      if ← path.isDir then found := found ++ (← walk path (parts ++ [entry.fileName]))
      else if path.extension == some "olean" then
        found := found.push (nameOfPath (parts ++ [entry.fileName.dropSuffix ".olean" |>.toString]))
    return found
  let found ← walk top ["OWL", "Topics"]
  return found.qsort (fun a b => a.toString < b.toString)

/-- Load Lean's library, and Core and the topics from a build: the build of `main` for syntax, and
for names either that build or one of a pull request's Core and topics that passed the lint.
Loading runs the modules' start-up code, which the library rules keep out of Core and the topics.
Lean's own modules are looked up in the toolchain's folder first, so nothing in the build's folder
stands in for one of them. -/
unsafe def loadSyntaxUnsafe (library : FilePath) : IO Environment := do
  searchPathRef.set [← toolchainFolder, library]
  enableInitializersExecution
  let modules := #[`OWL.Core] ++ (← topicModules library)
  importModules (modules.map ({ module := · })) {} (loadExts := true)

/-- Load Lean's library, Core and the topics from a build. -/
@[implemented_by loadSyntaxUnsafe]
opaque loadSyntax (library : FilePath) : IO Environment

/-- Parse a file into its header and commands, with the parser's errors as problems. -/
def parseFile (env : Environment) (input : String) (path : String) :
    IO (Syntax × Array Syntax × Array Problem × FileMap) := do
  let ictx := Parser.mkInputContext input path
  let (header, state, messages) ← Parser.parseHeader ictx
  let pmctx : Parser.ParserModuleContext := { env, options := {} }
  let mut state := state
  let mut messages := messages
  let mut commands := #[]
  repeat
    let (cmd, state', messages') := Parser.parseCommand ictx pmctx state messages
    state := state'
    messages := messages'
    commands := commands.push cmd
    if Parser.isTerminalCommand cmd then break
  let mut problems := #[]
  for m in messages.toList do
    if m.severity == .error then
      let text ← m.data.toString
      problems := problems.push { place := { file := path, line := m.pos.line,
                                             column := m.pos.column + 1 },
                                  rule := "parse", message := text.trimAscii.toString }
  return (header, commands, problems, ictx.fileMap)

/-- What reading one file found. -/
structure FileResult where
  /-- The problems. -/
  problems : Array Problem := #[]
  /-- The names it was read against, at its end. -/
  scope : Scope
  /-- Its definitions, for the report. -/
  definitions : Array Definition := #[]

/-- The text of a doc comment, without its marks. -/
partial def docText (doc : Syntax) : String :=
  let rec atoms : Syntax → List String
    | .atom _ v => [v]
    | .node _ _ args => args.toList.flatMap atoms
    | _ => []
  let text := String.join ((atoms doc).drop 1)
  ((text.dropSuffix "-/").toString.trimAscii).toString

/-- The definitions a strict file declares, with the names they are read against. -/
def definitionsOf (file : FileText) (scope : Scope) (commands : Array Syntax) :
    Array Definition := Id.run do
  let mut found := #[]
  for cmd in commands do
    unless cmd.getKind == ``Lean.Parser.Command.declaration do continue
    let decl := child cmd 1
    let k := decl.getKind
    unless k == ``Lean.Parser.Command.definition || k == ``Lean.Parser.Command.abbrev ||
        k == ``Lean.Parser.Command.theorem do continue
    let id := child (child decl 1) 0
    let sig := child decl 2
    let type := if k == ``Lean.Parser.Command.theorem then child (child sig 1) 1
      else child ((parts (child sig 1)).getD 0 .missing) 1
    let val := child decl 3
    let value := if val.getKind == ``Lean.Parser.Command.declValSimple then child val 1 else val
    let doc := (parts (child (child cmd 0) 0)).find? (·.getKind ==
      ``Lean.Parser.Command.docComment) |>.map docText
    let d : Definition :=
      { name := scope.ns ++ id.getId, type, value
        isTheorem := k == ``Lean.Parser.Command.theorem, doc, file, scope
        place := placeOf file.path file.text id }
    found := found.push d
  return found

/-- Check a file's imports: each one allowed, none with `public`, `meta` or `all`, and those it
must import present. -/
def checkImports (header : Syntax) (allowed : Name → Option String) (required : List Name) :
    CheckM Unit := do
  unless (child header 0).isNone do flag header "import" "`module` is not used in this package"
  unless (child header 1).isNone do flag header "import" "`prelude` is not allowed"
  let mut seen : List Name := []
  for imp in parts (child header 2) do
    if [0, 1, 3, 5].any (fun i => !(child imp i).isNone) then
      flag imp "import" "write a plain `import`, without `public`, `meta` or `all`"
    let id := (child imp 4).getId
    if let some why := allowed id then flag imp "import" s!"`import {id}`: {why}"
    seen := id :: seen
  for r in required do
    unless seen.contains r do flag header "import" s!"this file imports `{r}`"

/-- Whether a module is Core or a topic of the syntax library. -/
def isLibraryModule (env : Environment) (m : Name) : Bool :=
  ((`OWL.Core).isPrefixOf m || (`OWL.Topics).isPrefixOf m) && (env.getModuleIdx? m).isSome

/-- The two builds the lint reads with: one for syntax, one for names. -/
structure Libraries where
  /-- The build whose syntax every file is parsed with: always `main`'s. -/
  grammar : Environment
  /-- The build whose Core and topics names, topics and imports resolve against. -/
  names : Environment
  /-- The words a field access or a leading-dot name may end in, from the build of `names`. -/
  words : Std.HashSet String
  /-- The words Lean's library declares for its types, from the same build. -/
  libraryWords : Std.HashSet String

/-- Read one file's text: parse it, check its imports and commands, and collect its definitions.
-/
def lintText (libs : Libraries) (path : String) (input : String) (role : Role) (ns : Name)
    (own : NameSet) (allowed : Name → Option String) (required : List Name) (declares : List Name) :
    IO FileResult := do
  let scope : Scope :=
    { env := libs.names, ns, own, words := libs.words, libraryWords := libs.libraryWords }
  let (header, commands, parseProblems, text) ← parseFile libs.grammar input path
  let file : FileText := { path, text, role }
  let tactics := tacticKinds libs.grammar
  let run : CheckM Unit := do
    checkImports header allowed required
    for cmd in commands do
      if role.strict then checkStrictCommand cmd
      else unless cmd.getKind == ``Lean.Parser.Command.eoi do checkLibraryCommand tactics cmd
    if role.strict then
      let s ← get
      unless s.stage == .after do
        flag (commands.back?.getD .missing) "namespace" s!"the file ends with `end {ns}`"
      for d in declares do
        unless s.scope.own.contains (ns ++ d) do
          flag header "declaration" s!"{role.described} declares `{d}`"
  let ((), state) := (run.run file).run { scope }
  let problems := parseProblems ++ state.problems
  let definitions := if role.strict then definitionsOf file state.scope commands else #[]
  return { problems, scope := state.scope, definitions }

/-- Read one file: its text, as `lintText` reads it. -/
def lintFile (libs : Libraries) (root : FilePath) (path : String) (role : Role) (ns : Name)
    (own : NameSet) (allowed : Name → Option String) (required : List Name) (declares : List Name) :
    IO FileResult := do
  let input ← try IO.FS.readFile (root / path) catch _ =>
    let scope : Scope :=
      { env := libs.names, ns, own, words := libs.words, libraryWords := libs.libraryWords }
    return { scope, problems := #[{ place := { file := path }, rule := "file",
                                    message := "the file is not UTF-8 text" }] }
  lintText libs path input role ns own allowed required declares

/-- The folder under `reviews/` a review's file is in, from its path. -/
def reviewOf (path : String) : Option String :=
  match (path.splitOn "/reviews/")[1]? with
  | some rest => (rest.splitOn "/").head?
  | none => none

/-- Hold a cell's header to its `cell.toml`. -/
def compareDeclared (header : Header) (declared : Declared) (toml : String) : Array Problem :=
  Id.run do
    let mut problems := #[]
    let place := header.place
    let id := s!"{header.jurisdiction}:{header.topic}"
    if declared.id != id then
      problems := problems.push { place, rule := "toml", message :=
        s!"`cell` is {id}, from its `jurisdiction` and topic; {toml} says id = \
          \"{declared.id}\"" }
    if declared.topic != header.topic || declared.topicVersion != header.topicVersion then
      problems := problems.push { place, rule := "toml", message :=
        s!"`cell` is of {header.topic} version {header.topicVersion}; {toml} says \
          {declared.topic} version {declared.topicVersion}" }
    if some declared.coversFrom != header.start then
      problems := problems.push { place, rule := "toml", message :=
        s!"`covers` starts on {header.start.getD "a date the lint cannot read"}; \
          {toml} says covers_from = \"{declared.coversFrom}\"" }
    let needs := header.needs.map (·.1)
    if declared.needs != needs then
      problems := problems.push { place, rule := "toml", message :=
        s!"`needs` names {needs.toList}, in that order; {toml} says {declared.needs.toList}" }
    return problems

/-- Read one cell's folder: its files in order, then its facts, then its header against its
`cell.toml`. -/
def lintCell (libs : Libraries) (root : FilePath) (cell : CellFolder) :
    IO (Array Problem × Json) := do
  let mut own : NameSet := {}
  let mut definitions := #[]
  let mut problems := #[]
  let topics (m : Name) : Option String :=
    if isLibraryModule libs.names m then none
    else some "a cell imports `OWL.Core`, the topics, and its own files"
  for (path, role) in cell.files do
    let (extra, required, declares) := match role with
      | .encoding => ([cell.ns ++ `Local], [cell.ns ++ `Local], [`cell])
      | .cases | .review =>
        ([cell.ns ++ `Local, cell.ns ++ `Encoding], [cell.ns ++ `Encoding], [])
      | _ => ([], [], if role == Role.dimensions then [`Local] else [])
    let allowed (m : Name) : Option String := if extra.contains m then none else topics m
    let result ← lintFile libs root path role cell.ns own allowed required declares
    own := result.scope.own
    definitions := definitions ++ result.definitions
    problems := problems ++ result.problems
  let facts := factsOf definitions (cell.ns ++ `cell) reviewOf
  problems := problems ++ facts.problems
  let toml := s!"{cell.folder}/cell.toml"
  if cell.present.contains "cell.toml" then
    match ← readDeclared (root / toml) toml with
    | .error why =>
      problems := problems.push { place := { file := toml }, rule := "toml", message := why }
    | .ok declared =>
      if let some header := facts.header then
        problems := problems ++ compareDeclared header declared toml
  return (problems, cellJson cell.folder cell.ns facts)

/-- The library folder of the build the running program belongs to. -/
def ownLibrary : IO FilePath := do
  let app ← IO.appPath
  return (app.parent.bind (·.parent)).getD "." / "lib" / "lean"

/-- The options of `owl-audit lint`. -/
structure Options where
  /-- The checkout to read. -/
  root : FilePath := "."
  /-- Where to write the report. -/
  report : Option FilePath := none
  /-- The build to load syntax from. -/
  library : Option FilePath := none
  /-- The build to take Core's and the topics' names from. -/
  names : Option FilePath := none

/-- Read the command line. -/
def parseOptions : List String → Options → Except String Options
  | [], o => .ok o
  | "--root" :: dir :: rest, o => parseOptions rest { o with root := dir }
  | "--report" :: file :: rest, o => parseOptions rest { o with report := some file }
  | "--library" :: dir :: rest, o => parseOptions rest { o with library := some dir }
  | "--names" :: dir :: rest, o => parseOptions rest { o with names := some dir }
  | arg :: _, _ => .error s!"unknown argument {arg}"

/-- Run the lint over a checkout and return the exit status. -/
def runLint (args : List String) : IO UInt32 := do
  let options ← match parseOptions args {} with
    | .ok o => pure o
    | .error why =>
      IO.eprintln s!"{why}\nusage: owl-audit lint [--root DIR] [--report FILE] [--library DIR] \
        [--names DIR]"
      return 2
  let library ← match options.library with
    | some l => pure l
    | none => ownLibrary
  for build in [some library, options.names] do
    if let some dir := build then
      unless ← (dir / "OWL" / "Core.olean").pathExists do
        IO.eprintln s!"error: {dir} holds no build of Core"
        return 2
  let syntaxEnv ← loadSyntax library
  let names ← match options.names with
    | some dir => loadSyntax dir
    | none => pure syntaxEnv
  let libs : Libraries :=
    { grammar := syntaxEnv, names, words := ← declaredWords names
      libraryWords := libraryWords names }
  let root := options.root
  let tree ← readTree root
  let mut problems := tree.problems
  for (path, role) in tree.files do
    if bidiRoles.contains role then
      problems := problems ++ bidiProblems path (← IO.FS.readBinFile (root / path))
  let mut cells := #[]
  for cell in tree.cells do
    let (found, json) ← lintCell libs root cell
    problems := problems ++ found
    cells := cells.push json
  let mut interactions := #[]
  for (path, role) in tree.others do
    let parts := path.splitOn "/"
    let ns := nameOfPath (parts.dropLast)
    let inTree (m : Name) := tree.modules.contains m
    let (allowed, declares) : (Name → Option String) × List Name := match role with
      | .interactions => (fun m => if isLibraryModule libs.names m then none
          else some "Interactions.lean imports `OWL.Core` and the topics", [`interactions])
      | .library => (fun m => if inTree m && ((`OWL.Core).isPrefixOf m ||
          (`OWL.Topics).isPrefixOf m) then none
          else some "Core and topics import only Core and topics in this checkout", [])
      | _ => (fun m => if inTree m && !(`OWL.Audit).isPrefixOf m then none
          else some "a query imports only Core, topics, cells and queries in this checkout", [])
    let result ← lintFile libs root path role (if role == .interactions then ns else .anonymous)
      {} allowed [] declares
    problems := problems ++ result.problems
    if role == .interactions then
      let facts := factsOf result.definitions .anonymous (fun _ => none)
      problems := problems ++ facts.problems
      interactions := interactions.push (interactionsJson path ns facts)
  let sorted := problems.qsort fun a b =>
    a.place.file < b.place.file || (a.place.file == b.place.file &&
      (a.place.line < b.place.line || (a.place.line == b.place.line &&
        a.place.column < b.place.column)))
  if let some report := options.report then
    if let some parent := report.parent then IO.FS.createDirAll parent
    IO.FS.writeFile report ((reportJson sorted tree.files cells interactions).pretty ++ "\n")
  for p in sorted do IO.eprintln p.shown
  let leanFiles := tree.files.filter (·.1.endsWith ".lean") |>.size
  IO.println s!"lint: {leanFiles} Lean files and {tree.cells.size} cells read; \
    {sorted.size} problems"
  return if sorted.isEmpty then 0 else 1

end OWL.Audit.Lint
