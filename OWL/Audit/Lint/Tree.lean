import OWL.Audit.Lint.Basic
import Lake.Toml.Load

/-!
# The files the lint reads

The lint reads the tree under `OWL/` of the folder it is given, and gives every file there a role
or rejects it. It reads every Lean file a pull request can change: each cell's `Local.lean`,
`Encoding.lean` and `Cases.lean`, the `Cases.lean` of each folder under a cell's `reviews/`, each
jurisdiction's `Interactions.lean`, the files of Core and the topics, and the queries. It does not
read `OWL/Audit/`, which is the lint itself and is always taken from `main`.

Under `OWL/World/` it knows these files, and rejects any other, and any link:

- in a jurisdiction's folder, `jurisdiction.toml`, `SOURCES.md` and `Interactions.lean`;
- in a cell's folder, `cell.toml`, `NOTES.md`, `Local.lean`, `Encoding.lean` and `Cases.lean`,
  all five required;
- in a folder under a cell's `reviews/`, `review.toml`, `Cases.lean` and `NOTES.md`.

Outside `OWL/World/`, it knows the Lean files of `OWL/Core.lean`, `OWL/Core/`, `OWL/Topics/` and
`OWL/Queries/`, and rejects any other file.

A cell's `cell.toml` is read here too, with the TOML reader that ships with Lean's build tool, so
the lint can hold the cell's header to it.
-/

namespace OWL.Audit.Lint

open Lean System

/-- The files a cell's folder must hold. -/
def cellFiles : List String :=
  ["cell.toml", "NOTES.md", "Local.lean", "Encoding.lean", "Cases.lean"]

/-- A cell's folder and the Lean files in it. -/
structure CellFolder where
  /-- The folder, from the root, such as `OWL/World/ZZ/Cells/LaborMinimumWage`. -/
  folder : String
  /-- The namespace and module prefix its folder gives, such as
  `OWL.World.ZZ.Cells.LaborMinimumWage`. -/
  ns : Name
  /-- Its Lean files, in the order they are read, with their roles. -/
  files : Array (String × Role) := #[]
  /-- Every file in it, from the folder. -/
  present : Array String := #[]
deriving Inhabited

/-- What the lint found under `OWL/`. -/
structure Tree where
  /-- Each cell's folder. -/
  cells : Array CellFolder := #[]
  /-- Every other Lean file, with its role. -/
  others : Array (String × Role) := #[]
  /-- Every file with a role in the report, Lean or not. -/
  files : Array (String × String) := #[]
  /-- The module of every Lean file. -/
  modules : NameSet := {}
  /-- Files and links the lint rejects. -/
  problems : Array Problem := #[]
deriving Inhabited

/-- The module or namespace a path gives, from its folders and file name. -/
def nameOfPath (parts : List String) : Name :=
  parts.foldl (fun n p => Name.mkStr n (p.dropSuffix ".lean").toString) .anonymous

/-- The role of each file a cell's folder may hold, as the report names it. -/
def cellFileRoles : List (String × String) :=
  [("cell.toml", "cell-toml"), ("NOTES.md", "notes"), ("Local.lean", "local"),
   ("Encoding.lean", "encoding"), ("Cases.lean", "cases")]

/-- The role of each file a folder under `reviews/` may hold. -/
def reviewFileRoles : List (String × String) :=
  [("review.toml", "review-toml"), ("Cases.lean", "review-cases"), ("NOTES.md", "review-notes")]

/-- The role of each file a jurisdiction's folder may hold. -/
def jurisdictionFileRoles : List (String × String) :=
  [("jurisdiction.toml", "registry"), ("SOURCES.md", "sources"),
   ("Interactions.lean", "interactions")]

/-- The role of a file, as the report names it, from its path's parts after `OWL`, and whether it
is in a cell's folder; `none` for a file the lint rejects. -/
def roleOf : List String → Option (String × Bool)
  | ["Core.lean"] => some ("library", false)
  | "Core" :: rest | "Topics" :: rest =>
    if rest.getLast?.any (·.endsWith ".lean") then some ("library", false) else none
  | "Queries" :: rest =>
    if rest.getLast?.any (·.endsWith ".lean") then some ("query", false) else none
  | "World" :: rest =>
    match rest.idxOf? "Cells" with
    | some i =>
      if i == 0 then none else
      match rest.drop (i + 1) with
      | [_, file] => (cellFileRoles.lookup file).map (·, true)
      | [_, "reviews", _, file] => (reviewFileRoles.lookup file).map (·, true)
      | _ => none
    | none =>
      if rest.length < 2 then none
      else (rest.getLast?.bind (fun f => jurisdictionFileRoles.lookup f)).map (·, false)
  | _ => none

/-- Every file and link under a folder, as paths from the root, without following links. -/
partial def entriesIn (root : FilePath) (rel : List String) :
    IO (Array (List String × Bool)) := do
  let folder := rel.foldl (· / ·) root
  let mut found := #[]
  let entries := (← folder.readDir).qsort (fun a b => a.fileName < b.fileName)
  for entry in entries do
    let path := folder / entry.fileName
    let info ← path.symlinkMetadata
    let parts := rel ++ [entry.fileName]
    if info.type == .symlink then found := found.push (parts, true)
    else if info.type == .dir then
      unless parts == ["OWL", "Audit"] do found := found ++ (← entriesIn root parts)
    else found := found.push (parts, false)
  return found

/-- Find and sort the files under `OWL/` of a root. -/
def readTree (root : FilePath) : IO Tree := do
  let mut tree : Tree := {}
  let top := root / "OWL"
  unless ← top.isDir do
    let message := s!"{top} is not a folder; give the root of a checkout"
    return { tree with problems := #[{ place := { file := "OWL" }, rule := "file", message }] }
  let mut cells : Std.HashMap String CellFolder := {}
  for (parts, isLink) in ← entriesIn root ["OWL"] do
    let path := "/".intercalate parts
    if isLink then
      let problem : Problem := { place := { file := path }, rule := "file",
                                 message := "a link is not allowed under OWL/; commit the file" }
      tree := { tree with problems := tree.problems.push problem }
      continue
    match roleOf (parts.drop 1) with
    | none =>
      let problem : Problem := { place := { file := path }, rule := "file",
                                 message := "the lint does not know this file; docs/lint.md \
                                   lists the files each folder may hold" }
      tree := { tree with problems := tree.problems.push problem }
    | some (role, inCell) =>
      tree := { tree with files := tree.files.push (path, role) }
      if path.endsWith ".lean" then
        tree := { tree with modules := tree.modules.insert (nameOfPath parts) }
      if inCell then
        let i := (parts.idxOf? "Cells").getD 0
        let folderParts := parts.take (i + 2)
        let folder := "/".intercalate folderParts
        let inside := "/".intercalate (parts.drop (i + 2))
        let cell := (cells.get? folder).getD { folder, ns := nameOfPath folderParts }
        cells := cells.insert folder { cell with present := cell.present.push inside }
      else if role == "library" then
        tree := { tree with others := tree.others.push (path, .library) }
      else if role == "query" then
        tree := { tree with others := tree.others.push (path, .query) }
      else if role == "interactions" then
        tree := { tree with others := tree.others.push (path, .interactions) }
  let folders := cells.toArray.qsort (fun a b => a.1 < b.1)
  for (folder, cell) in folders do
    let mut cell := cell
    for required in cellFiles do
      unless cell.present.contains required do
        let problem : Problem := { place := { file := folder }, rule := "file",
                                   message := s!"a cell's folder holds {cellFiles}; {required} \
                                     is missing" }
        tree := { tree with problems := tree.problems.push problem }
    let order := [("Local.lean", Role.dimensions), ("Encoding.lean", .encoding),
      ("Cases.lean", .cases)]
    for (file, role) in order do
      if cell.present.contains file then
        cell := { cell with files := cell.files.push (s!"{folder}/{file}", role) }
    let reviews := cell.present.filter (fun p => p.startsWith "reviews/" && p.endsWith ".lean")
    for review in reviews.qsort (· < ·) do
      cell := { cell with files := cell.files.push (s!"{folder}/{review}", .review) }
    tree := { tree with cells := tree.cells.push cell }
  tree := { tree with
    files := tree.files.qsort (fun a b => a.1 < b.1)
    others := tree.others.qsort (fun a b => a.1 < b.1) }
  return tree

/-- The facts a cell's `cell.toml` declares that the lint holds the header to. -/
structure Declared where
  /-- `id`, such as `ZZ:labor.minimum-wage`. -/
  id : String
  /-- `topic`. -/
  topic : String
  /-- `topic_version`. -/
  topicVersion : Nat
  /-- `covers_from`, as `YYYY-MM-DD`. -/
  coversFrom : String
  /-- `needs`. -/
  needs : Array String

/-- Read a cell's `cell.toml`, or say what is wrong with it. -/
def readDeclared (path : FilePath) (shown : String) : IO (Except String Declared) := do
  let input ← IO.FS.readFile path
  let ictx := Parser.mkInputContext input shown
  match ← (Lake.Toml.loadToml ictx).toBaseIO with
  | .error log =>
    let first ← match log.toList.head? with
      | some m => m.toString
      | none => pure "it is not valid TOML"
    return .error first
  | .ok table =>
    let text (key : String) : Option String :=
      match table.find? key.toName with
      | some (.string _ s) => some s
      | some (.dateTime _ d) => some (toString d)
      | _ => none
    let some id := text "id" | return .error "`id` is missing or not a string"
    let some topic := text "topic" | return .error "`topic` is missing or not a string"
    let some coversFrom := text "covers_from" | return .error "`covers_from` is missing"
    let topicVersion ← match table.find? `topic_version with
      | some (.integer _ n) => pure n.toNat
      | _ => return .error "`topic_version` is missing or not a number"
    let needs := match table.find? `needs with
      | some (.array _ items) => items.filterMap fun
        | .string _ s => some s
        | _ => none
      | _ => #[]
    return .ok { id, topic, topicVersion, coversFrom, needs }

end OWL.Audit.Lint
