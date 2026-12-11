import Lean
import OWL.Audit.Modules
import OWL.Audit.Export.Encode
import OWL.Audit.Export.Inputs

/-!
# Topics and cells, found and run

The export finds the topics and the cells at run time, as the axiom audit finds the package's
modules, so that nothing committed lists them:

- a topic is a constant of type `OWL.Topic` in a module under `OWL.Topics`;
- a cell is a folder `Cells/<Topic>/` under `OWL/World/` that holds an `Encoding.lean`, whose
  `cell`, in the namespace the folder gives, is the cell;
- a jurisdiction's interaction records are the `interactions` of its `Interactions.lean`.

Each cell is placed as `OWL.Placed` places it: each answer it needs is the answer of the cell the
need names, itself placed, and the fact blocker `cell:<id>` where no such cell is merged or it
implements another version of the topic. The cell is then run once, in Lean's interpreter, on the
export's date. Its cases are the theorems of its `Cases.lean` and of the `Cases.lean` in each
folder under its `reviews/`, read from their compiled modules; its citations are every `Cite`
written in its `Local.lean` and `Encoding.lean`, and every citation in what running it gave.
-/

namespace OWL.Audit.Export

open Lean Meta System

/-- One version of a topic, as defined on `main`. -/
structure TopicDef where
  /-- The constant that defines it, such as `OWL.Topics.Labor.MinimumWage.V1.topic`. -/
  const : Name
  /-- The topic id. -/
  id : String
  /-- The version. -/
  version : Nat
  /-- The title. -/
  title : String
  /-- The standard question. -/
  question : String
  /-- The standard facts, written as values are. -/
  standardFacts : Json
  /-- The shape of the answer. -/
  answerShape : Json

/-- What running a cell gave, what its compiled modules say about it, and its reviews. -/
structure CellRun where
  /-- The cell's folder, such as `OWL/World/ZZ/Cells/LaborMinimumWage`. -/
  folder : String
  /-- The cell id. -/
  id : String
  /-- The jurisdiction. -/
  jurisdiction : String
  /-- The topic version it implements. -/
  topic : TopicDef
  /-- What `cellJson` gave. -/
  run : Json
  /-- The shape of its `Local`. -/
  localShape : Json
  /-- Its cases, as cell/1 writes them. -/
  cases : Array Json
  /-- Every snapshot it cites: jurisdiction, provision, version and language. -/
  cites : Array (String × String × String × String)
  /-- Its reviews, as cell/1 writes them; none where it has no `reviews/` folder. -/
  reviews : Array Json := #[]

/-- Run an expression of type `String`. -/
def evalString (e : Expr) : GenM String := do
  match ← evalJson (mkApp (mkConst ``stringJson) e) with
  | .str s => return s
  | _ => throwError "a string was expected"

/-- Run an expression of type `Nat`. -/
def evalNat (e : Expr) : GenM Nat := do
  match (← evalJson (mkApp (mkConst ``natJson) e)).getNat? with
  | .ok n => return n
  | .error _ => throwError "a natural number was expected"

/-- The constants each module of the environment declares, for modules whose name `keep`
accepts. -/
def moduleConstants (keep : Name → Bool) : MetaM (Array (Name × Array Name)) := do
  let header := (← getEnv).header
  return (header.moduleNames.zip header.moduleData).filterMap fun (module, data) =>
    if keep module then some (module, data.constNames) else none

/-- Every topic version defined in a module under `OWL.Topics`, sorted by id and version. -/
def findTopics : GenM (Array TopicDef) := do
  let mut found := #[]
  for (_, names) in ← moduleConstants (`OWL.Topics).isPrefixOf do
    for name in names do
      let some info := (← getEnv).find? name | continue
      unless info.type == mkConst ``OWL.Topic do continue
      let t := mkConst name
      let field (f : Name) := mkApp (mkConst f) t
      found := found.push
        { const := name, id := ← evalString (field ``OWL.Topic.id)
          version := ← evalNat (field ``OWL.Topic.version)
          title := ← evalString (field ``OWL.Topic.title)
          question := ← evalString (field ``OWL.Topic.question)
          standardFacts := ← writeValue (field ``OWL.Topic.Facts) (field ``OWL.Topic.standard)
          answerShape := ← shapeOf (field ``OWL.Topic.Answer) }
  return found.qsort fun a b => a.id < b.id || (a.id == b.id && a.version < b.version)

/-- A date as a Lean expression. -/
def dateExpr (year month day : Nat) : Expr :=
  mkAppN (mkConst ``OWL.Date.mk) #[mkNatLit year, mkNatLit month, mkNatLit day,
    mkApp2 (mkConst ``Eq.refl [Level.one]) (mkConst ``Bool) (mkConst ``Bool.true)]

/-- A list of strings as a Lean expression. -/
def stringsExpr (items : Array String) : MetaM Expr :=
  mkListLit (mkConst ``String) (items.toList.map mkStrLit)

/-- The items of a list written out, such as a cell's needs. -/
partial def listItems (e : Expr) : MetaM (Array Expr) := do
  let e ← whnf e
  if e.isAppOfArity ``List.nil 1 then return #[]
  if e.isAppOfArity ``List.cons 3 then return #[e.appFn!.appArg!] ++ (← listItems e.appArg!)
  throwError "a list written out was expected: {← ppExpr e}"

/-- The topic a cell's constant implements, from its type `OWL.Cell t`. -/
def topicOf (cell : Name) : MetaM Expr := do
  let type ← whnf (← getConstInfo cell).type
  unless type.isAppOfArity ``OWL.Cell 1 do throwError "{cell} is not a cell"
  return type.appArg!

mutual

/-- A cell placed: its needs filled from the cells they name, on each date. `cells` maps each
cell id to its constant; `stack` holds the cells being placed, so that needs that form a cycle are
refused. -/
partial def placedOf (cells : Std.HashMap String Name) (stack : List Name) (cell : Name) :
    GenM Expr := do
  mkAppM ``OWL.Placed.mk #[mkConst cell, ← filledOf cells stack cell]

/-- The answers a cell needs, on each date: `fun d => (answer₁, (answer₂, ()))`. -/
partial def filledOf (cells : Std.HashMap String Name) (stack : List Name) (cell : Name) :
    GenM Expr := do
  if stack.contains cell then throwError "the needs of {cell} form a cycle"
  let needs ← listItems (← mkAppM ``OWL.Cell.needs #[mkConst cell])
  withLocalDeclD `d (mkConst ``OWL.Date) fun d => do
    let mut entries := #[]
    for need in needs do
      let id ← evalString (mkApp (mkConst ``OWL.Need.cell) need)
      let filled ← match cells[id]? with
        | some other =>
          if ← isDefEq (mkApp (mkConst ``OWL.Need.topic) need) (← topicOf other) then
            mkAppM ``OWL.Need.fill #[need, ← placedOf cells (cell :: stack) other, d]
          else mkAppM ``OWL.Need.missing #[need]
        | none => mkAppM ``OWL.Need.missing #[need]
      entries := entries.push filled
    let given ← entries.foldrM (fun entry rest => mkAppM ``Prod.mk #[entry, rest])
      (mkConst ``Unit.unit)
    mkLambdaFVars #[d] given

end

/-- How to write a cell's values, as a `Writers` expression. -/
def writersOf (topic cell : Expr) : GenM Expr := do
  let answer := mkApp (mkConst ``OWL.Topic.Answer) topic
  return mkAppN (mkConst ``Writers.mk) #[topic, cell,
    ← writerOf (mkApp (mkConst ``OWL.Topic.Facts) topic),
    ← writerOf (← mkAppM ``OWL.Cell.Local #[cell]),
    ← writerOf (mkApp (mkConst ``OWL.Outcome) answer),
    ← writerOf (mkConst ``OWL.InForce), ← writerOf (mkConst ``OWL.Precedence)]

/-- The string an expression is, when it is a string literal. -/
def stringLit? : Expr → Option String
  | .lit (.strVal s) => some s
  | .mdata _ e => stringLit? e
  | _ => none

/-- Every citation written in an expression: an application of `OWL.Cite.mk` to five strings. -/
partial def citesIn (e : Expr) (found : Array (String × String × String × String)) :
    Array (String × String × String × String) :=
  let found := if e.isAppOfArity ``OWL.Cite.mk 5 then
      match e.getAppArgs.map stringLit? with
      | #[some source, some provision, some version, some language, some _] =>
        if found.contains (source, provision, version, language) then found
        else found.push (source, provision, version, language)
      | _ => found
    else found
  match e with
  | .app f a => citesIn a (citesIn f found)
  | .lam _ t b _ | .forallE _ t b _ => citesIn b (citesIn t found)
  | .letE _ t v b _ => citesIn b (citesIn v (citesIn t found))
  | .mdata _ b | .proj _ _ b => citesIn b found
  | _ => found

/-- Whether one citation comes before another: by jurisdiction, provision, version and
language. -/
def citeBefore (a b : String × String × String × String) : Bool :=
  let key (c : String × String × String × String) := [c.1, c.2.1, c.2.2.1, c.2.2.2]
  decide (key a < key b)

/-- Every citation in a JSON value: an object with the five keys of a citation. -/
partial def citesInJson (value : Json) (found : Array (String × String × String × String)) :
    Array (String × String × String × String) :=
  match value with
  | .arr items => items.foldl (fun acc item => citesInJson item acc) found
  | .obj fields =>
    let inner := fields.foldl (fun acc _ item => citesInJson item acc) found
    let keys := fields.toArray.map (·.1)
    if keys.qsort (· < ·) == #["jurisdiction", "language", "provision", "quote", "version"] then
      let key := (text value "jurisdiction", text value "provision", text value "version",
        text value "language")
      if inner.contains key then inner else inner.push key
    else inner
  | _ => found

/-- The theorems among a module's constants that its source declares, in the order it declares
them. -/
def theoremsOf (names : Array Name) : MetaM (Array Name) := do
  let mut found := #[]
  for name in names do
    let some (.thmInfo _) := (← getEnv).find? name | continue
    if name.isInternal then continue
    let some ranges ← findDeclarationRanges? name | continue
    found := found.push (ranges.range.pos.line, name)
  return (found.qsort (·.1 < ·.1)).map (·.2)

/-- The folder under `reviews/` that a review's `Cases` module is in, such as `12`. -/
def reviewFolder (module : Name) : String :=
  match module.getPrefix with
  | .str _ folder => folder
  | other => other.toString (escape := false)

/-- Whether one review's folder comes before another's: by the number it is named after. -/
def reviewBefore (a b : Name) : Bool :=
  let (x, y) := (reviewFolder a, reviewFolder b)
  match x.toNat?, y.toNat? with
  | some m, some n => m < n || (m == n && decide (x < y))
  | some _, none => true
  | none, some _ => false
  | none, none => decide (x < y)

/-- The cases of a cell: the theorems of its `Cases.lean`, then those of each review's, each with
its doc comment and its statement as Lean prints it, read in the cell's namespace with `OWL` and
the topic's namespace open. -/
def casesOf (ns topicNs : Name) : MetaM (Array Json) := do
  let author := ns ++ `Cases
  let reviews := ns ++ `reviews
  let modules ← moduleConstants fun m =>
    m == author || (reviews.isPrefixOf m && m.getPrefix.getPrefix == reviews &&
      m.componentsRev.head? == some `Cases)
  let ordered := modules.qsort fun a b =>
    (a.1 == author && b.1 != author) || (a.1 != author && b.1 != author && reviewBefore a.1 b.1)
  let mut found := #[]
  for (module, names) in ordered do
    let review : Json := if module == author then .null else .str (reviewFolder module)
    for name in ← theoremsOf names do
      let statement ← withTheReader Core.Context (fun ctx => { ctx with
          currNamespace := ns, openDecls := [.simple `OWL [], .simple topicNs []] }) do
        return (← ppExpr (← getConstInfo name).type).pretty 1000
      found := found.push (Json.mkObj [("theorem", .str name.toString),
        ("doc", .str (← docOf name)), ("statement", .str statement),
        ("origin", .str (if module == author then "author" else "review")), ("review", review)])
  return found

/-- A cell's reviews, as cell/1 writes them, from what each folder under its `reviews/` holds: the
folder's name and its `review.toml`. Each is written with the number the folder is named after,
that of the issue that assigned the review, and the kind of reading the record gives, sorted by
number. -/
def reviewsJson (records : Array (String × Json)) : Except String (Array Json) := do
  let found ← records.mapM fun (folder, record) => do
    let number := folder.toNat?.getD 0
    unless number > 0 && toString number == folder do
      throw s!"reviews/{folder} is not named by the number of the issue that assigned it"
    let kind := text record "kind"
    unless kind == "cross-read" || kind == "dual-model" do
      throw s!"reviews/{folder}/review.toml gives the kind {kind.quote}, not cross-read or \
        dual-model"
    return (number, Json.mkObj [("number", natJson number), ("kind", .str kind)])
  return (found.qsort (·.1 < ·.1)).map (·.2)

/-- What each folder under a cell's `reviews/` holds: its name, and its `review.toml` as JSON.
A cell with no `reviews/` folder has none. -/
def reviewRecords (folder : FilePath) : IO (Array (String × Json)) := do
  let reviews := folder / "reviews"
  unless ← reviews.isDir do return #[]
  let mut found := #[]
  for entry in ← reviews.readDir do
    let path := reviews / entry.fileName
    if (← path.symlinkMetadata).type == .dir then
      found := found.push (entry.fileName, ← readToml (path / "review.toml"))
  return found

/-- The folders of every cell: each `Cells/<Topic>/` folder under `OWL/World/` that holds an
`Encoding.lean`, as paths from the root, sorted. -/
def cellFolders : IO (Array String) := do
  let sources ← sourcesIn (sourceFolder / "World")
  let folders := sources.filterMap fun path =>
    match path.components.reverse with
    | "Encoding.lean" :: _ :: "Cells" :: _ => path.parent.map (·.toString)
    | _ => none
  return folders.qsort (· < ·)

/-- Find and run one cell. `cells` maps each cell id to its constant, `topics` holds every topic
version, `asOf` is the export's date and `places` every jurisdiction id. -/
def runCell (cells : Std.HashMap String Name) (topics : Array TopicDef) (folder : String)
    (asOf : Expr) (places : Expr) : GenM CellRun := do
  let ns := moduleOfPath folder
  let cell := ns ++ `cell
  unless (← getEnv).contains cell do throwError "{folder}/Encoding.lean defines no `cell`"
  let topicExpr ← topicOf cell
  let some topic := topics.find? (topicExpr.isConstOf ·.const)
    | throwError "{cell} implements no topic defined under OWL.Topics"
  let cellExpr := mkConst cell
  let run ← evalJson (mkAppN (mkConst ``cellJson) #[topicExpr, cellExpr,
    ← writersOf topicExpr cellExpr, ← filledOf cells [] cell, asOf, places])
  let mut cites := #[]
  for (_, names) in ← moduleConstants fun m => m == ns ++ `Local || m == ns ++ `Encoding do
    for name in names do
      if let some (.defnInfo info) := (← getEnv).find? name then
        cites := citesIn info.value cites
  cites := citesInJson run cites
  let localShape ← shapeOf (← mkAppM ``OWL.Cell.Local #[cellExpr])
  let cases ← casesOf ns topic.const.getPrefix
  let reviews ← match reviewsJson (← reviewRecords (FilePath.mk folder)) with
    | .ok found => pure found
    | .error why => throwError "{folder}/{why}"
  return {
    folder, id := text run "jurisdiction" ++ ":" ++ topic.id,
    jurisdiction := text run "jurisdiction", topic, run, localShape, cases,
    cites := cites.qsort citeBefore, reviews }

/-- The topics whose scope the interaction records set at each jurisdiction on the export's date,
as pairs of topic id and jurisdiction id. -/
def recordsSetting (asOf places : Expr) : GenM (Array (String × String)) := do
  let mut found := #[]
  for (module, _) in ← moduleConstants fun m =>
      (`OWL.World).isPrefixOf m && m.componentsRev.head? == some `Interactions do
    let records := module.getPrefix ++ `interactions
    unless (← getEnv).contains records do continue
    let written ← evalJson (mkApp3 (mkConst ``recordsReach) (mkConst records) places asOf)
    if let .arr pairs := written then
      found := found ++ pairs.map fun p => (text p "topic", text p "place")
  return found

end OWL.Audit.Export
