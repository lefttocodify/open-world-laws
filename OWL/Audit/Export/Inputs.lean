import Lean.Data.Json
import Lake.Toml
import OWL.Audit.Export.Values

/-!
# What the export reads besides Lean

The export reads the registry, the table of currencies and the text-mirror pin from the checkout
of `main`, the text mirror from a folder that holds it at the pinned commit, and, where they are
given, the ledger and the claims. Each is read here into JSON, which the files are built from:

- the registry: every `jurisdiction.toml` under `OWL/World/` (contract `jurisdiction/1`);
- `tools/currencies.toml` (contract `currencies/1`) and `texts-pin.toml` (contract `texts-pin/1`);
- the mirror: `manifest.json`, each jurisdiction's part, its files of snapshot and capture
  entries, and each snapshot file the cells cite (the mirror's contract 1);
- the ledger: a folder that holds the `ledger` branch, with one file for each merged cell at
  `cells/<jurisdiction id>/<topic id>.json` (contract `ledger/1`);
- the claims: one JSON object that maps a cell id to its claim, as `board/1` writes a claim.

The mirror folder is made by `tools/ci/jobs.py` from the commit the pin names, after it has
checked `manifest.json` against the pin's hash, so the export trusts its bytes.
-/

namespace OWL.Audit.Export

open Lean System

/-- A TOML value as JSON. Dates and times are written as TOML writes them. -/
partial def tomlJson : Lake.Toml.Value → Json
  | .string _ s => .str s
  | .integer _ n => intJson n
  | .float _ f => .str (toString f)
  | .boolean _ b => .bool b
  | .dateTime _ d => .str (toString d)
  | .array _ items => .arr (items.map tomlJson)
  | .table' _ table => Json.mkObj (table.fold (fun fields key value =>
      fields ++ [(key.toString (escape := false), tomlJson value)]) [])

/-- Read a TOML file as JSON. -/
def readToml (path : FilePath) : IO Json := do
  let text ← IO.FS.readFile path
  match ← (Lake.Toml.loadToml (Parser.mkInputContext text path.toString)).toBaseIO with
  | .ok table => return tomlJson (.table .missing table)
  | .error _ => throw (IO.userError s!"{path} is not TOML that can be read")

/-- Read a JSON file. -/
def readJson (path : FilePath) : IO Json := do
  match Json.parse (← IO.FS.readFile path) with
  | .ok value => return value
  | .error why => throw (IO.userError s!"{path} is not JSON: {why}")

/-- A field of a JSON object, or null. -/
def field (value : Json) (key : String) : Json :=
  (value.getObjVal? key).toOption.getD .null

/-- A string field of a JSON object, or the empty string. -/
def text (value : Json) (key : String) : String :=
  (value.getObjValAs? String key).toOption.getD ""

/-- An array field of a JSON object, or the empty array. -/
def items (value : Json) (key : String) : Array Json :=
  (value.getObjValAs? (Array Json) key).toOption.getD #[]

/-- One jurisdiction of the registry: its entry, and the folder that holds it. -/
structure Place where
  /-- The jurisdiction id. -/
  id : String
  /-- The folder of its entry, from the root of the checkout, such as `OWL/World/ZZ`. -/
  folder : String
  /-- Its entry, `jurisdiction.toml`, as JSON. -/
  entry : Json
  /-- Whether the folder holds a source guide, `SOURCES.md`. -/
  sourceGuide : Bool

/-- Every folder under `folder`, this one included, as paths from the root. Links to folders
are not followed, and `Cells` folders are not entered. -/
partial def foldersIn (folder : FilePath) : IO (Array FilePath) := do
  let mut found := #[folder]
  for entry in ← folder.readDir do
    let path := folder / entry.fileName
    if entry.fileName != "Cells" && (← path.symlinkMetadata).type == .dir then
      found := found ++ (← foldersIn path)
  return found

/-- The registry: every `jurisdiction.toml` under `OWL/World/`, sorted by id. -/
def readRegistry (root : FilePath) : IO (Array Place) := do
  let mut places := #[]
  for folder in ← foldersIn (root / "OWL" / "World") do
    let file := folder / "jurisdiction.toml"
    if ← file.pathExists then
      let entry ← readToml file
      let relative := (folder.toString.drop (root.toString.length + 1)).copy
      let guide ← (folder / "SOURCES.md").pathExists
      places := places.push
        { id := text entry "id", folder := relative, entry := entry, sourceGuide := guide }
  return places.qsort (·.id < ·.id)

/-- The minor digits of each currency, from `tools/currencies.toml`. -/
def readCurrencies (root : FilePath) : IO (List (String × Nat)) := do
  let table := field (← readToml (root / "tools" / "currencies.toml")) "minor_digits"
  match table with
  | .obj fields => return fields.toArray.toList.filterMap fun (code, digits) =>
      (digits.getNat?.toOption).map (code, ·)
  | _ => throw (IO.userError "tools/currencies.toml has no table minor_digits")

/-- The text-mirror pin, from `texts-pin.toml`, as the files give it: its repository, commit and
the hash of its manifest. -/
def readPin (root : FilePath) : IO Json := do
  let pin ← readToml (root / "texts-pin.toml")
  return Json.mkObj [("repo", field pin "repo"), ("commit", field pin "commit"),
    ("manifest_sha256", field pin "manifest_sha256")]

/-- The folder that holds a jurisdiction in the mirror: its id with two hyphens in place of its
slash. -/
def mirrorFolder (jurisdiction : String) : String :=
  "--".intercalate (jurisdiction.splitOn "/")

/-- The snapshot entries and capture entries of one jurisdiction in the mirror. -/
structure MirrorPart where
  /-- Each snapshot entry, by provision, version and language. -/
  snapshots : Std.HashMap (String × String × String) Json := {}
  /-- The newest capture of each page, by the hash of the page as fetched. -/
  captures : Std.HashMap String (String × String) := {}

/-- The mirror at the pinned commit, read from a folder that holds it. -/
structure Mirror where
  /-- The folder. -/
  root : FilePath
  /-- Each jurisdiction's part, once read. -/
  parts : IO.Ref (Std.HashMap String MirrorPart)

/-- The lines of a file of entries, each a JSON object. -/
def readEntries (path : FilePath) : IO (Array Json) := do
  let lines := (← IO.FS.readFile path).splitOn "\n" |>.filter (· != "")
  lines.toArray.mapM fun line => match Json.parse line with
    | .ok value => pure value
    | .error why => throw (IO.userError s!"{path} holds a line that is not JSON: {why}")

/-- Read one jurisdiction's part of the mirror, or nothing when the mirror holds nothing for it. -/
def readPart (root : FilePath) (jurisdiction : String) : IO MirrorPart := do
  let manifest ← readJson (root / "manifest.json")
  let some listed := (items manifest "jurisdictions").find? (text · "jurisdiction" == jurisdiction)
    | return {}
  let part ← readJson (root / text listed "path")
  let mut found : MirrorPart := {}
  for file in items part "snapshot_files" do
    for entry in ← readEntries (root / text file "path") do
      let key := (text entry "provision", text entry "version", text entry "language")
      found := { found with snapshots := found.snapshots.insert key entry }
  for file in items part "capture_files" do
    for entry in ← readEntries (root / text file "path") do
      let raw := text entry "raw_sha256"
      let newer : Bool := match found.captures[raw]? with
        | some (_, seen) => decide (seen < text entry "captured_at")
        | none => true
      if newer then
        let capture := (text entry "capture_url", text entry "captured_at")
        found := { found with captures := found.captures.insert raw capture }
  return found

/-- The text of a snapshot file: every byte after the line `---` that closes its front matter. -/
def snapshotText (contents : String) : Option String := do
  guard (contents.startsWith "---\n")
  let rest := (contents.drop 3).copy
  match rest.splitOn "\n---\n" with
  | _ :: after@(_ :: _) => some ("\n---\n".intercalate after)
  | _ => none

/-- A source as cell/1 writes it, from the snapshot's manifest entry, the capture of its page and
its text. Only a wording held as first published gives `first_published`. Only an entry with a
requester's numeric id gives `requested_by`, since a login alone can change hands. -/
def sourceRecord (jurisdiction provision version language : String) (entry capture body : Json) :
    Json :=
  let firstPublished : List (String × Json) :=
    if field entry "first_published" == .bool true then [("first_published", .bool true)] else []
  let requester : List (String × Json) :=
    match entry.getObjVal? "requested_by_id" with
    | .ok id => [("requested_by", Json.mkObj [("account_id", id),
        ("login", field entry "requested_by")])]
    | .error _ => []
  Json.mkObj ([("jurisdiction", .str jurisdiction), ("provision", .str provision),
    ("version", .str version), ("language", .str language), ("norm", field entry "norm"),
    ("title", field entry "title"), ("publisher", field entry "publisher"),
    ("url", field entry "url"), ("retrieved", field entry "retrieved"),
    ("tier", field entry "tier"), ("licence", field entry "licence"),
    ("licence_class", field entry "licence_class"), ("verification", field entry "verification"),
    ("authentic", field entry "authentic"), ("gazette", field entry "gazette"),
    ("rank", field entry "rank"), ("status", field entry "status"),
    ("text_sha256", field entry "text_sha256"), ("raw_sha256", field entry "raw_sha256"),
    ("capture_url", capture), ("text", body)] ++ firstPublished ++ requester)

/-- One snapshot a cell cites, as cell/1 writes a source: its manifest entry, the newest capture of
its page, and its text, which is null for a restricted source and for one taken down. -/
def Mirror.source (mirror : Mirror) (jurisdiction provision version language : String) :
    IO Json := do
  let parts ← mirror.parts.get
  let part ← match parts[jurisdiction]? with
    | some part => pure part
    | none => do
      let part ← readPart mirror.root jurisdiction
      mirror.parts.modify (·.insert jurisdiction part)
      pure part
  let some entry := part.snapshots[(provision, version, language)]?
    | throw (IO.userError s!"the mirror holds no snapshot {jurisdiction} {provision} \
        {version} {language}")
  let capture := match field entry "capture_url" with
    | .null => (part.captures[text entry "raw_sha256"]?).map (Json.str ·.1) |>.getD .null
    | url => url
  let readable := text entry "licence_class" == "open" && field entry "taken_down" == .null
  let body ← if readable then
      match snapshotText (← IO.FS.readFile (mirror.root / text entry "path")) with
      | some body => pure (Json.str body)
      | none => throw (IO.userError s!"{text entry "path"} has no front matter that closes")
    else pure .null
  return sourceRecord jurisdiction provision version language entry capture body

/-- The ledger's file for a cell, if the ledger was given and holds one. -/
def readLedgerEntry (ledger : Option FilePath) (cell : String) : IO (Option Json) := do
  let some folder := ledger | return none
  match cell.splitOn ":" with
  | [jurisdiction, topic] =>
    let path := folder / "cells" / jurisdiction / s!"{topic}.json"
    if ← path.pathExists then return some (← readJson path) else return none
  | _ => return none

end OWL.Audit.Export
