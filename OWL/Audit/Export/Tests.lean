import OWL.Audit.Export.Files

/-!
# Tests of the export

Each test prints what the export writes, and `#guard_msgs` compares it with what is written above
the test, so the build fails when the export writes otherwise. Nothing here is read from the
checkout.

The second test prints the cases of Core's `Period` as the shape of a time rate lists them, which
are also the `case` values the export writes for a period. The first writes the board of a small
made-up registry with `boardFile`, and prints the counts of merged and done cells, of the
disputes the ledger records, and of the contributors a points file gives. The third reads made-up
outcomes with `settlesOutcome`, the fourth reads the day a made-up cell reached its level with
`sinceOf`, the fifth does so again where a dual-model reading raised it, with what its level rests
on (`restsOnOf`), and the sixth prints the keys of the revisions a cell file copies from a made-up
ledger file, which leave out `sources_commit`. The seventh prints the folder that each entry of a
cell file's contributors names (`review`), which the cell file gives only where the ledger's entry
does. The eighth writes the source record of section 1 of Zedland's Lighthouses Act, from the text
mirror's own invented example, with `sourceRecord`, and prints whether it gives `first_published`:
only a wording the mirror holds as its gazette first published it does. The next checks which
entries give a requester's account. The last ones print the reviews a cell file lists for made-up
records under a cell's `reviews/`, and why the export refuses a folder or a kind of reading it does
not know.

The registry has three countries, a place below the first and an invented jurisdiction, each with
two topics:

- `AA` has a cell merged at `L1`, so merged but not done, and an open one;
- `AA/town` has a cell merged with no level recorded, whose scope is known, and a cell done whose
  scope is not known;
- `BB` has nothing merged;
- `CC` has a cell done and an open one, and its done cell's ledger file holds two disputes: one
  open, and one rejected four days after it was checked;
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

/-- A cell of `topic` merged in `p`, at `level` or with none recorded, done or not, with the
ledger file `entry` if one is given. -/
def merged (p : Place) (topic : String) (level : Option String) (done : Bool)
    (entry : Option Json := none) : Merged :=
  let run : CellRun :=
    { folder := p.folder ++ "/Cells/Test", id := p.id ++ ":" ++ topic, jurisdiction := p.id,
      topic := topicDef topic, run := .null, localShape := .null, cases := #[], cites := #[] }
  { run, place := p, toml := .null, entry, sources := #[], notes := .null, level,
    isPartial := false, placeholder := false, settles := true, disputed := false, flags := #[],
    marks := #[], done, humanPoints := 0, sourceTier := none, since := none, restsOn := none }

/-- A dispute as the ledger records it: its issue, its outcome, and the days it was checked and
decided. -/
def dispute (issue : Nat) (outcome : String) (checked : String) (decided : Option String) :
    Json :=
  Json.mkObj [("issue", natJson issue), ("outcome", .str outcome), ("checked", .str checked),
    ("decided", optionText decided)]

/-- The ledger file of `CC`'s done cell, as far as the board reads it: its disputes. -/
def disputed : Json :=
  Json.mkObj [("disputes", .arr #[dispute 7 "open" "2025-12-01" none,
    dispute 8 "rejected" "2025-11-20" (some "2025-11-24")])]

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
    slot cc "labor.minimum-wage" (merged cc "labor.minimum-wage" (some "L2") true disputed),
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
  let merged := slots.filterMap (·.merged)
  let board := boardFile ctx topics slots merged
  let points := #[Json.mkObj [("rank", 1)], Json.mkObj [("rank", 2)]]
  let ranked := boardFile { ctx with points := some points } topics slots merged
  let contributors (file : Json) : String := match field file "contributors" with
    | .arr accounts => s!"{accounts.size} accounts"
    | other => other.compress
  let total (path : List String) := numberAt (field board "totals") path
  let jurisdictions (key : String) := total ["jurisdictions", key]
  let lines :=
    [s!"totals: {total ["cells"]} cells, {total ["merged_cells"]} merged, \
        {total ["done"]} done",
      s!"disputes: {total ["disputes", "open"]} open, resolved in \
        {total ["disputes", "median_days_to_resolve"]} days",
      s!"contributors: {contributors board} without the points, {contributors ranked} with them",
      s!"jurisdictions in the total: {jurisdictions "in_total"}, \
        {jurisdictions "with_merged_cells"} with merged cells, \
        {jurisdictions "started"} started"] ++
    (items board "jurisdictions").toList.map fun j =>
      s!"{text j "jurisdiction"}: {numberAt j ["merged_cells"]} merged, \
        {numberAt j ["progress", "count"]} done of {numberAt j ["progress", "of"]}"
  logInfo ("\n".intercalate lines)

/--
info: totals: 7 cells, 3 merged, 1 done
disputes: 1 open, resolved in 4 days
contributors: null without the points, 2 accounts with them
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

/-- A credit as the ledger records it. -/
def credit (role : String) (account : Nat) (date : String) (withdrawn : Bool := false) : Json :=
  Json.mkObj [("role", .str role), ("account", Json.mkObj [("account_id", natJson account)]),
    ("revision", natJson 1), ("date", .str date),
    ("withdrawn", if withdrawn then Json.mkObj [("reason", .str "other")] else .null)]

/-- Log the day a made-up cell reached `L2`: its author's own review and a withdrawn cross-read
come first, and neither counts. -/
def reachedOn : CommandElabM Unit := do
  let entry := Json.mkObj [("revision", natJson 1),
    ("revisions", .arr #[Json.mkObj [("revision", natJson 1),
      ("merged_at", .str "2027-01-06T10:31:05Z")]]),
    ("contributors", .arr #[credit "author" 1 "2027-01-06", credit "reviewer" 1 "2027-01-07",
      credit "reviewer" 2 "2027-01-08" true, credit "reviewer" 3 "2027-01-20"])]
  logInfo s!"L1 since {(sinceOf entry "L1").getD "never"}, L2 since \
    {(sinceOf entry "L2").getD "never"}"

/--
info: L1 since 2027-01-06, L2 since 2027-01-20
-/
#guard_msgs in
#eval reachedOn

/-- A dual-model reading of revision 1 by `account`, as the ledger records it: with `raises` as the
trusted stage decided it, or without it, as before it decides. -/
def reading (account : Nat) (date : String) (raises : Option Bool) (withdrawn : Bool := false) :
    Json :=
  Json.mkObj ([("role", .str "second-model"),
    ("account", Json.mkObj [("account_id", natJson account)]), ("revision", natJson 1),
    ("date", .str date),
    ("withdrawn", if withdrawn then Json.mkObj [("reason", .str "other")] else .null)] ++
    ((raises.map fun r => [("raises", Json.bool r)]).getD []))

/-- Log the day a made-up cell reached its level, and what the level rests on, where its author's
dual-model reading raised it to `L2`: the author's readings that do not say whether they raise it,
that do not raise it, or that were withdrawn come first, and none counts; a cross-read by another
account and an expert's review come after. -/
def raisedByReading : CommandElabM Unit := do
  let entry (more : Array Json) := Json.mkObj [("revision", natJson 1),
    ("revisions", .arr #[Json.mkObj [("revision", natJson 1),
      ("merged_at", .str "2027-01-06T10:31:05Z")]]),
    ("contributors", .arr (#[credit "author" 1 "2027-01-06", reading 1 "2027-01-07" none,
      reading 1 "2027-01-08" (some false), reading 1 "2027-01-09" (some true) true,
      reading 1 "2027-01-10" (some true)] ++ more))]
  let shown (name : String) (more : Array Json) (level : String) :=
    s!"{name}: {level} since {(sinceOf (entry more) level).getD "never"}, resting on \
      {(restsOnOf (entry more) level).getD "nothing"}"
  let crossRead := credit "reviewer" 3 "2027-01-20"
  logInfo ("\n".intercalate [shown "the reading alone" #[] "L2",
    shown "then a cross-read" #[crossRead] "L2",
    shown "then an expert" #[crossRead, credit "expert" 4 "2027-01-25"] "L3",
    shown "at one reading" #[] "L1"])

/--
info: the reading alone: L2 since 2027-01-10, resting on dual-model
then a cross-read: L2 since 2027-01-10, resting on cross-read
then an expert: L3 since 2027-01-25, resting on expert
at one reading: L1 since 2027-01-06, resting on nothing
-/
#guard_msgs in
#eval raisedByReading

/-- Log the keys of each revision a cell file lists, from a made-up ledger file whose second
revision's sources the trusted stage read at a later commit: that commit stays in the ledger. -/
def revisionKeys : CommandElabM Unit := do
  let revision (number : Nat) (later : Json) : Json :=
    Json.mkObj [("revision", natJson number), ("merged_at", .str "2027-01-06T10:31:05Z"),
      ("sources", .arr #[]), ("sources_commit", later), ("settles", .bool true)]
  let entry := Json.mkObj [("revision", natJson 2),
    ("revisions", .arr #[revision 1 .null, revision 2 (.str "ab")])]
  let keys : Json → String
    | .obj fields => " ".intercalate (fields.toArray.map (·.1)).toList
    | _ => "not an object"
  let m := merged (place "AA") "labor.annual-leave" (some "L1") false (some entry)
  logInfo ("; ".intercalate (m.revisions.map keys).toList)

/--
info: merged_at revision settles sources; merged_at revision settles sources
-/
#guard_msgs in
#eval revisionKeys

/-- Log, for each entry of `contributors` in a cell file written from a made-up ledger file, its
role and the folder it names (`review`), or `absent`: the export copies each entry as the ledger
holds it, so only the entry that names a folder gives one. -/
def reviewsNamed : CommandElabM Unit := do
  let now : Moment :=
    { day := 20437, year := 2025, month := 12, dayOfMonth := 15, date := "2025-12-15",
      time := "2025-12-15T00:00:00Z" }
  let mirror : Mirror := { root := ".", parts := ← IO.mkRef {} }
  let ctx : Context :=
    { now, repo := "example/repository", commit := "", pin := .null, ledger := none,
      ledgerCommit := none, claims := none, places := #[place "AA"], currencies := [], mirror }
  let named (role : String) (review : Option Nat) : Json :=
    Json.mkObj ([("role", .str role), ("revision", natJson 1)] ++
      ((review.map fun n => [("review", natJson n)]).getD []))
  let entry := Json.mkObj [("revision", natJson 1), ("contributors",
    .arr #[named "author" none, named "second-model" (some 74), named "reviewer" none])]
  let m := merged (place "AA") "labor.annual-leave" (some "L2") true (some entry)
  match cellFile ctx m true true with
  | .error why => logInfo why
  | .ok file =>
    let shown (c : Json) : String := match c.getObjVal? "review" with
      | .ok number => s!"{text c "role"} {number.compress}"
      | .error _ => s!"{text c "role"} absent"
    logInfo (", ".intercalate ((items file "contributors").toList.map shown))

/--
info: author absent, second-model 74, reviewer absent
-/
#guard_msgs in
#eval reviewsNamed

/-- The manifest entry of section 1 of Zedland's Lighthouses Act, in part, as the text mirror's own
invented example gives it: a wording that the mirror holds as the gazette first published it. -/
def keepers : List (String × Json) :=
  [("provision", .str "lighthouses-act/1"), ("version", .str "1976-03-01"),
    ("language", .str "en"), ("norm", .str "ZZ-A-1976-5"), ("title", .str "Lighthouse keepers"),
    ("status", .str "in-force"), ("first_published", .bool true)]

/-- Log whether the source record gives `first_published`: for the entry above, for the same entry
as a consolidated text's, which does not give it, and for one that gives it false, which the
mirror's contract never writes. -/
def firstPublished : CommandElabM Unit := do
  let given (fields : List (String × Json)) : String :=
    let record := sourceRecord "ZZ" "lighthouses-act/1" "1976-03-01" "en" (Json.mkObj fields)
      .null .null
    match record.getObjVal? "first_published" with
    | .ok value => s!"first_published {value.compress}"
    | .error _ => "no first_published"
  let consolidated := keepers.filter (·.1 != "first_published")
  logInfo (", ".intercalate
    [given keepers, given consolidated, given (consolidated ++ [("first_published", .bool false)])])

/--
info: first_published true, no first_published, no first_published
-/
#guard_msgs in
#eval firstPublished

/-- A source gives the account from the snapshot, including its login at the time of the request.
An older snapshot with a login alone gives none, as does a project import. -/
def requester : CommandElabM Unit := do
  let given (fields : List (String × Json)) : String :=
    let record := sourceRecord "ZZ" "lighthouses-act/1" "1976-03-01" "en" (Json.mkObj fields)
      .null .null
    match record.getObjVal? "requested_by" with
    | .ok account => account.compress
    | .error _ => "absent"
  let older := keepers ++ [("requested_by", .str "zz-asker")]
  let asked := older ++ [("requested_by_id", natJson 9000000004)]
  let project := keepers ++ [("requested_by", .null)]
  logInfo (", ".intercalate [given asked, given older, given project])

/--
info: {"account_id":9000000004,"login":"zz-asker"}, absent, absent
-/
#guard_msgs in
#eval requester

/-- Log the reviews a cell file lists for made-up records, each the name of a folder under the
cell's `reviews/` and its `review.toml`, or why the export refuses them. -/
def reviewsListed (records : Array (String × Json)) : CommandElabM Unit :=
  logInfo <| match reviewsJson records with
    | .ok found => (Json.arr found).compress
    | .error why => why

/-- A made-up `review.toml`, with the kind of reading it gives. -/
def reviewRecord (kind : String) : Json :=
  Json.mkObj [("schema", "review/1"), ("kind", .str kind)]

-- The reviews come in the order of the numbers their folders are named after, not of the names.
/--
info: [{"kind":"dual-model","number":9},{"kind":"cross-read","number":12}]
-/
#guard_msgs in
#eval reviewsListed #[("12", reviewRecord "cross-read"), ("9", reviewRecord "dual-model")]

/-- info: [] -/
#guard_msgs in
#eval reviewsListed #[]

/-- info: reviews/012 is not named by the number of the issue that assigned it -/
#guard_msgs in
#eval reviewsListed #[("012", reviewRecord "cross-read")]

/-- info: reviews/7/review.toml gives the kind "expert", not cross-read or dual-model -/
#guard_msgs in
#eval reviewsListed #[("7", reviewRecord "expert")]

end OWL.Audit.Export.Tests
