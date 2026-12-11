import OWL.Audit.Export.Files

/-!
# Tests of the export

Each test prints what the export writes, and `#guard_msgs` compares it with what is written above
the test, so the build fails when the export writes otherwise. Nothing here is read from the
checkout.

The second test prints the cases of Core's `Period` as the shape of a time rate lists them, which
are also the `case` values the export writes for a period. The first writes the board of a small
made-up registry with `boardFile`, and prints the counts of merged and done cells. The third
reads made-up outcomes with `settlesOutcome`.

The registry has three countries, a place below the first and an invented jurisdiction, each with
two topics:

- `AA` has a cell merged at `L1`, so merged but not done, and an open one;
- `AA/town` has a cell merged with no level recorded, whose scope is known, and a cell done whose
  scope is not known;
- `BB` has nothing merged;
- `CC` has a cell done and an open one;
- `ZZ`, invented, has a cell merged with no level recorded and a cell done.
-/

namespace OWL.Audit.Export.Tests

open Lean Elab Command

/-- A topic of the made-up registry. -/
def topicDef (id : String) : TopicDef :=
  { const := .anonymous, id, version := 1, title := id, question := "", standardFacts := .null,
    answerShape := .null }

/-- The made-up registry's topics. -/
def topics : Array TopicDef :=
  #[topicDef "labor.annual-leave", topicDef "labor.minimum-wage"]

/-- A jurisdiction of the made-up registry, with law of its own. -/
def place (id : String) : Place :=
  { id, folder := "OWL/World/" ++ id, entry := Json.mkObj [("own_law", .bool true)],
    sourceGuide := false }

/-- A cell of `topic` merged in `p`, at `level` or with none recorded, done or not. -/
def merged (p : Place) (topic : String) (level : Option String) (done : Bool) : Merged :=
  let run : CellRun :=
    { folder := p.folder ++ "/Cells/Test", id := p.id ++ ":" ++ topic, jurisdiction := p.id,
      topic := topicDef topic, run := .null, localShape := .null, cases := #[], cites := #[] }
  { run, place := p, toml := .null, entry := none, sources := #[], notes := .null, level,
    isPartial := false, placeholder := false, settles := true, flags := #[], marks := #[], done,
    humanPoints := 0, sourceTier := none, since := none }

/-- The cell of `topic` in `p`: what is merged there, if anything, and whether its scope is
known. -/
def slot (p : Place) (topic : String) (m : Option Merged) (scopeKnown : Bool := true) : Slot :=
  { place := p, topic, merged := m, scopeKnown, blocked := none, claim := none }

/-- The made-up registry's cells. -/
def slots : Array Slot :=
  let (aa, town, bb, cc, zz) := (place "AA", place "AA/town", place "BB", place "CC", place "ZZ")
  #[slot aa "labor.annual-leave" none,
    slot aa "labor.minimum-wage" (merged aa "labor.minimum-wage" (some "L1") false),
    slot town "labor.annual-leave" (merged town "labor.annual-leave" (some "L2") true) false,
    slot town "labor.minimum-wage" (merged town "labor.minimum-wage" none false),
    slot bb "labor.annual-leave" none, slot bb "labor.minimum-wage" none,
    slot cc "labor.annual-leave" none,
    slot cc "labor.minimum-wage" (merged cc "labor.minimum-wage" (some "L2") true),
    slot zz "labor.annual-leave" (merged zz "labor.annual-leave" (some "L2") true),
    slot zz "labor.minimum-wage" (merged zz "labor.minimum-wage" none false)]

/-- The number at a path of keys in a JSON object, or what stands there instead. -/
def numberAt (value : Json) (path : List String) : String :=
  match path.foldl (fun found key => found.bind (·.getObjVal? key |>.toOption)) (some value) with
  | some (.num n) => toString n
  | some other => other.compress
  | none => "absent"

/-- Write the made-up registry's board, and log its counts of merged and done cells: in the
total, for the jurisdictions in the total, and for each jurisdiction. -/
def boardCounts : CommandElabM Unit := do
  let places := (slots.map (·.place)).foldl
    (fun found p => if found.any (·.id == p.id) then found else found.push p) #[]
  let now : Moment :=
    { day := 20437, year := 2025, month := 12, dayOfMonth := 15, date := "2025-12-15",
      time := "2025-12-15T00:00:00Z" }
  let mirror : Mirror := { root := ".", parts := ← IO.mkRef {} }
  let ctx : Context :=
    { now, repo := "example/repository", commit := "", pin := .null, ledger := none,
      ledgerCommit := none, claims := none, places, currencies := [], mirror }
  let board := boardFile ctx topics slots (slots.filterMap (·.merged))
  let total (path : List String) := numberAt (field board "totals") path
  let jurisdictions (key : String) := total ["jurisdictions", key]
  let lines :=
    [s!"totals: {total ["cells"]} cells, {total ["merged_cells"]} merged, \
        {total ["done"]} done",
      s!"jurisdictions in the total: {jurisdictions "in_total"}, \
        {jurisdictions "with_merged_cells"} with merged cells, \
        {jurisdictions "started"} started"] ++
    (items board "jurisdictions").toList.map fun j =>
      s!"{text j "jurisdiction"}: {numberAt j ["merged_cells"]} merged, \
        {numberAt j ["progress", "count"]} done of {numberAt j ["progress", "of"]}"
  logInfo ("\n".intercalate lines)

/--
info: totals: 7 cells, 3 merged, 1 done
jurisdictions in the total: 4, 3 with merged cells, 1 started
AA: 1 merged, 0 done of 2
AA/town: 1 merged, 0 done of 1
BB: 0 merged, 0 done of 2
CC: 1 merged, 1 done of 2
ZZ: 2 merged, 1 done of 2
-/
#guard_msgs in
#eval boardCounts

/-- Log the cases of a period, as the shape of a time rate lists them for its `per`, each with the
keys of its fields. -/
def periodCases : CommandElabM Unit := liftTermElabM do
  let shape ← (shapeOf (mkConst ``OWL.TimeRate)).run' {}
  let per := ((items shape "fields").find? (text · "key" == "per")).getD .null
  let cases := (items (field per "shape") "cases").toList.map fun c =>
    match (items c "fields").toList.map (text · "key") with
    | [] => text c "case"
    | keys => s!"{text c "case"} ({", ".intercalate keys})"
  logInfo (", ".intercalate cases)

-- A day as the text counts it is written by the one rule, as the other periods are: the
-- constructor's name in kebab case, `unqualified-day`, with no field.
/--
info: hour, day, working-day (per_week), unqualified-day, week, month, year
-/
#guard_msgs in
#eval periodCases

/-- A shape of one kind with one key beside its type. -/
def shapeWith (type key : String) (inner : Json) : Json :=
  Json.mkObj [("type", .str type), (key, inner)]

/-- An outcome as the export writes it, with a value when it is determined. -/
def outcomeJson (case : String) (value : Json := .null) : Json :=
  if case == "determined" then Json.mkObj [("case", .str case), ("value", value)]
  else Json.mkObj [("case", .str case)]

/-- A field of a structure's shape. -/
def fieldShape (key : String) (shape : Json) : Json :=
  Json.mkObj [("key", .str key), ("shape", shape)]

/-- Log whether made-up outcomes settle an answer, one line each. -/
def settled : CommandElabM Unit := do
  let plain := Json.mkObj [("type", .str "integer")]
  let pair := Json.mkObj [("type", .str "structure"), ("fields", .arr #[
    fieldShape "minimum" (shapeWith "outcome" "item" plain),
    fieldShape "compulsory" (shapeWith "outcome" "item" plain)])]
  let narrowed := Json.mkObj [("type", .str "narrowed"), ("headline", plain),
    ("effective", plain)]
  let open' := outcomeJson "undetermined"
  let cases : List (String × Json × Json) :=
    [("undetermined", plain, open'),
      ("determined number", plain, outcomeJson "determined" (natJson 18)),
      ("no rule", plain, outcomeJson "no-rule"),
      ("delegated", plain, outcomeJson "delegated"),
      ("determined, every part undetermined", pair, outcomeJson "determined"
        (Json.mkObj [("minimum", open'), ("compulsory", open')])),
      ("determined, one part determined", pair, outcomeJson "determined"
        (Json.mkObj [("minimum", outcomeJson "determined" (natJson 18)), ("compulsory", open')])),
      ("narrowed, headline open, effective determined", narrowed, outcomeJson "determined"
        (Json.mkObj [("headline", open'), ("effective", outcomeJson "determined" (natJson 1))])),
      ("narrowed, both open", narrowed, outcomeJson "determined"
        (Json.mkObj [("headline", open'), ("effective", open')])),
      ("empty list of outcomes", shapeWith "list" "item" (shapeWith "outcome" "item" plain),
        outcomeJson "determined" (.arr #[]))]
  logInfo ("\n".intercalate (cases.map fun (name, shape, outcome) =>
    s!"{name}: {settlesOutcome shape outcome}"))

/--
info: undetermined: false
determined number: true
no rule: true
delegated: true
determined, every part undetermined: false
determined, one part determined: true
narrowed, headline open, effective determined: true
narrowed, both open: false
empty list of outcomes: true
-/
#guard_msgs in
#eval settled

end OWL.Audit.Export.Tests
