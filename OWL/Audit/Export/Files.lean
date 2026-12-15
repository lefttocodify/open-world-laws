import OWL.Audit.Export.Cells

/-!
# The files

What the export writes, as contract 3 in `tools/schemas/README.md` fixes it: `board.json`, a
`cells/<jurisdiction id>/<topic id>.json` for each merged cell, and a
`matrix/<topic id>/<version>.json` for each version of each topic. Everything here works on what
running the cells gave and on what the inputs hold, and nothing here is about one topic.

Where an input is absent, the files say what the contract says an unknown is:

- without the ledger, `built_from.ledger_commit` is null and every merged cell is one the ledger
  does not hold yet: its state on the board is `merged`, its level and the other fields the
  ledger gives are null, and it has no revisions and no contributors;
- without the claims, `totals.claimed` is null, and so is every cell's `claim`.

No record says yet which topics are stable, or who the stewards are, so every topic is
provisional and every jurisdiction's list of stewards is empty. Disputes come from the ledger. No
record of re-reviews, data releases or audit samples exists yet, so no cell is under re-review,
and the last release and the audit are what the contract says before the first.
-/

namespace OWL.Audit.Export

open Lean System

/-! ## Dates and times -/

/-- A moment, as the files write it. -/
structure Moment where
  /-- The day, counted from 1970-01-01. -/
  day : Nat
  /-- The year. -/
  year : Nat
  /-- The month. -/
  month : Nat
  /-- The day of the month. -/
  dayOfMonth : Nat
  /-- The date, `YYYY-MM-DD`. -/
  date : String
  /-- The time, `YYYY-MM-DDTHH:MM:SSZ`. -/
  time : String

/-- The year, month and day of a day counted from 1970-01-01, in the Gregorian calendar. -/
def civilOfDay (days : Nat) : Nat × Nat × Nat :=
  let z := days + 719468
  let era := z / 146097
  let doe := z - era * 146097
  let yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp := (5 * doy + 2) / 153
  let d := doy - (153 * mp + 2) / 5 + 1
  let m := if mp < 10 then mp + 3 else mp - 9
  (yoe + era * 400 + (if m ≤ 2 then 1 else 0), m, d)

/-- The day, counted from 1970-01-01, of a date from 1970 on, in the Gregorian calendar. -/
def dayOfCivil (year month day : Nat) : Nat :=
  let y := if month ≤ 2 then year - 1 else year
  let era := y / 400
  let yoe := y - era * 400
  let doy := (153 * (if month > 2 then month - 3 else month + 9) + 2) / 5 + day - 1
  era * 146097 + (yoe * 365 + yoe / 4 - yoe / 100 + doy) - 719468

/-- The moment a number of seconds after 1970-01-01T00:00:00Z. -/
def momentOf (seconds : Nat) : Moment :=
  let day := seconds / 86400
  let rest := seconds % 86400
  let (year, month, dayOfMonth) := civilOfDay day
  let date := s!"{padded 4 year}-{padded 2 month}-{padded 2 dayOfMonth}"
  let clock := s!"{padded 2 (rest / 3600)}:{padded 2 (rest % 3600 / 60)}:{padded 2 (rest % 60)}"
  { day, year, month, dayOfMonth, date, time := s!"{date}T{clock}Z" }

/-- The year, month and day of a date written `YYYY-MM-DD`, if it is a real date. -/
def parseDate (s : String) : Option (Nat × Nat × Nat) := do
  let [y, m, d] := s.splitOn "-" | none
  guard (y.length == 4 && m.length == 2 && d.length == 2)
  let year ← y.toNat?
  let month ← m.toNat?
  let day ← d.toNat?
  guard (1 ≤ month && month ≤ 12 && 1 ≤ day && day ≤ 31 && year ≥ 1970)
  let (y', m', d') := civilOfDay (dayOfCivil year month day)
  guard (y' == year && m' == month && d' == day)
  return (year, month, day)

/-- The seconds after 1970-01-01T00:00:00Z of a time written `YYYY-MM-DDTHH:MM:SSZ`. -/
def parseTime (s : String) : Option Nat := do
  let [date, clock] := s.splitOn "T" | none
  let (year, month, day) ← parseDate date
  let [h, m, rest] := clock.splitOn ":" | none
  let [sec, ""] := rest.splitOn "Z" | none
  guard (h.length == 2 && m.length == 2 && sec.length == 2)
  let hours ← h.toNat?
  let minutes ← m.toNat?
  let seconds ← sec.toNat?
  guard (hours < 24 && minutes < 60 && seconds < 60)
  return dayOfCivil year month day * 86400 + hours * 3600 + minutes * 60 + seconds

/-- The day, counted from 1970-01-01, of the date a date or a time starts with. -/
def dayOfText (s : String) : Option Nat := do
  let (year, month, day) ← parseDate ((s.splitOn "T").headD "")
  return dayOfCivil year month day

/-! ## What every file holds -/

/-- The notice every data file carries. -/
def noticeText : String :=
  "Not legal advice and not an official statement of any law. This project encodes what written \
  texts say. It says nothing about how courts or officials apply them."

/-- The terms of every data file. -/
def licenceJson : Json :=
  Json.mkObj [("data", .str "CC-BY-4.0"),
    ("attribution", .str "Open World Laws contributors, lefttocodify.com"),
    ("law_text", .str "Law text quoted in this file is excluded from this licence and stays \
      under its publisher's terms.")]

/-- What the export reads besides the compiled package, and when it runs. -/
structure Context where
  /-- When the export runs. -/
  now : Moment
  /-- The main repository, as owner/name. -/
  repo : String
  /-- The commit of the main repository it runs on. -/
  commit : String
  /-- The text-mirror pin at that commit. -/
  pin : Json
  /-- The ledger's folder, if one was given. -/
  ledger : Option FilePath
  /-- The commit of the ledger branch that the folder holds, if one was given. -/
  ledgerCommit : Option String
  /-- Each granted claim, by cell id, if the claims were given. -/
  claims : Option (Std.HashMap String Json)
  /-- Each account's points, as the points file computed from the ledger lists them, if one was
  given. -/
  points : Option (Array Json) := none
  /-- The registry. -/
  places : Array Place
  /-- The minor digits of each currency. -/
  currencies : List (String × Nat)
  /-- The text mirror at the pinned commit. -/
  mirror : Mirror

/-- A string, or null. -/
def optionText (s : Option String) : Json :=
  s.map Json.str |>.getD .null

/-- An array of strings. -/
def texts (items : Array String) : Json :=
  .arr (items.map Json.str)

/-- The fields every export file starts with. -/
def header (ctx : Context) (schema : String) : List (String × Json) :=
  [("schema", .str schema), ("generated_at", .str ctx.now.time),
    ("built_from", Json.mkObj [("repo", .str ctx.repo), ("commit", .str ctx.commit),
      ("ledger_commit", optionText ctx.ledgerCommit), ("texts_pin", ctx.pin)]),
    ("notice", .str noticeText), ("licence", licenceJson)]

/-! ## Jurisdictions and topics -/

/-- The topics of the launch: the 43 that `OWL/Topics/` defined on Core 0.9. While provisional,
a launch topic accepts at most 30 cells and a later topic at most 12. -/
def launchTopics : List String :=
  ["civic.age-of-criminal-responsibility", "civic.age-of-majority", "civic.candidacy.independent",
    "civic.citizenship.by-birth", "civic.citizenship.dual", "civic.citizenship.naturalisation",
    "civic.compulsory-voting", "civic.conscription", "civic.direct-democracy",
    "civic.voting-age", "civic.voting-exclusions", "gov.constitution.amendment",
    "gov.elections.electoral-system", "gov.elections.management-body", "gov.emergency-powers",
    "gov.head-of-state.removal", "gov.head-of-state.selection", "gov.head-of-state.term-limit",
    "gov.judiciary.apex-court", "gov.judiciary.judge-selection", "gov.legislature.dissolution",
    "gov.legislature.gender-quota", "gov.legislature.selection", "gov.legislature.structure",
    "gov.office.eligibility-age", "gov.oversight.ombudsman", "gov.oversight.supreme-audit",
    "gov.parties.pluralism", "gov.powers.confidence", "gov.powers.decree",
    "gov.powers.incompatibility", "gov.powers.judicial-review", "gov.powers.veto",
    "gov.prosecution.chief", "gov.state-religion", "labor.annual-leave", "labor.minimum-wage",
    "labor.parental-leave", "labor.pension-age", "labor.working-hours",
    "mobility.digital-nomad-visa", "tax.corporate-income-rate", "tax.vat-standard-rate"]

/-- The most cells a provisional topic accepts. -/
def provisionalCap (topic : String) : Nat :=
  if launchTopics.contains topic then 30 else 12

/-- Which kind of id a jurisdiction id is. -/
def kindOf (id : String) : String :=
  if id == "EU" || id.startsWith "INT-" then "supranational"
  else if id.contains '/' then "local"
  else if id.contains '-' then "iso-3166-2"
  else "iso-3166-1"

/-- Whether a jurisdiction is invented: `ZZ`, which the project reserves for invented law, and
every jurisdiction below it. -/
def inventedId (id : String) : Bool :=
  id == "ZZ" || id.startsWith "ZZ/" || id.startsWith "ZZ-"

/-- Whether a jurisdiction has law of its own, as its entry says. -/
def ownLaw (place : Place) : Bool :=
  field place.entry "own_law" == .bool true

/-- A jurisdiction's latest population figure, if the registry records one. -/
def populationOf (place : Place) : Option Json :=
  (items place.entry "population").foldl (fun best figure => match best with
    | some b => if decide (text b "as_of" < text figure "as_of") then some figure else best
    | none => some figure) none

/-- The number of people a population figure gives, or none. -/
def peopleOf (place : Place) : Option Nat :=
  (populationOf place).bind fun figure => (figure.getObjValAs? Nat "count").toOption

/-- Why a cell, or with `*` the whole jurisdiction, is blocked, as the registry says. -/
def blockOf (place : Place) (topic : String) : Option String :=
  let blocks := items place.entry "blocked"
  let reason (t : String) := (blocks.find? (text · "topic" == t)).map (text · "reason")
  (reason topic).orElse fun _ => reason "*"

/-! ## Merged cells -/

/-- How each source tier ranks, from the highest. -/
def tierRank (tier : String) : Nat :=
  if tier == "official" then 0 else if tier == "official-transcribed" then 1 else 2

/-- A revision of the ledger as cell/1 writes it: every key but `sources_commit`, the later commit
of `main` at which the trusted stage read the revision's sources, which only the ledger keeps. -/
def cellRevision : Json → Json
  | .obj fields => Json.mkObj (fields.toArray.filter (·.1 != "sources_commit")).toList
  | other => other

/-- A merged cell, with what the inputs say about it. -/
structure Merged where
  /-- What running it gave. -/
  run : CellRun
  /-- Its jurisdiction. -/
  place : Place
  /-- Its `cell.toml`. -/
  toml : Json
  /-- Its ledger file, if the ledger holds one. -/
  entry : Option Json
  /-- Every snapshot it cites, as cell/1 writes a source. -/
  sources : Array Json
  /-- Its notes, or null. -/
  notes : Json
  /-- Its level, if the ledger holds one. -/
  level : Option String
  /-- Whether it is partial. -/
  isPartial : Bool
  /-- Whether it is a placeholder. -/
  placeholder : Bool
  /-- Whether it settles some answer, as `settlesOutcome` reads what its branches say. -/
  settles : Bool
  /-- Whether a dispute of it is open, as the ledger records it. -/
  disputed : Bool
  /-- Its flags, in the order of the flag list. -/
  flags : Array String
  /-- Its marks. -/
  marks : Array String
  /-- Whether it is done. -/
  done : Bool
  /-- How many points it leaves to a person. -/
  humanPoints : Nat
  /-- The lowest tier among the snapshots it cites, if it cites any. -/
  sourceTier : Option String
  /-- The date it reached its level, if the ledger holds it. -/
  since : Option String
  /-- What its level rests on, if the ledger holds it and it is above `L1`: `cross-read`,
  `dual-model` or `expert`. -/
  restsOn : Option String

namespace Merged

/-- The cell id. -/
def id (m : Merged) : String :=
  m.run.id

/-- The topic id. -/
def topic (m : Merged) : String :=
  m.run.topic.id

/-- Its answer's outcome. -/
def outcome (m : Merged) : Json :=
  field m.run.run "outcome"

/-- The jurisdictions its answer delegates to. -/
def delegatedTo (m : Merged) : Array String :=
  (items m.run.run "delegated_to").filterMap fun | .str s => some s | _ => none

/-- A field of its ledger file, or null. -/
def ledgerField (m : Merged) (key : String) : Json :=
  (m.entry.map (field · key)).getD .null

/-- Its revisions, as the ledger records them and cell/1 writes them. -/
def revisions (m : Merged) : Array Json :=
  ((m.entry.map (items · "revisions")).getD #[]).map cellRevision

/-- Its newest revision, as the ledger records it. -/
def newest (m : Merged) : Option Json :=
  let number := m.ledgerField "revision"
  m.revisions.find? (field · "revision" == number)

/-- Where the cell stands, as `trust` writes it. -/
def trust (m : Merged) : Json :=
  Json.mkObj [("level", optionText m.level), ("rests_on", optionText m.restsOn),
    ("done", .bool m.done), ("flags", texts m.flags),
    ("marks", texts m.marks), ("placeholder", .bool m.placeholder), ("settles", .bool m.settles),
    ("revision", m.ledgerField "revision"), ("texts_commit", m.ledgerField "texts_commit"),
    ("last_checked", m.ledgerField "last_checked"), ("review_due", m.ledgerField "review_due"),
    ("source_tier", optionText m.sourceTier)]

/-- Whether the trusted stage re-checked the cell within its topic's review period. -/
def fresh (m : Merged) (today : String) : Bool :=
  m.entry.isSome && match m.ledgerField "review_due" with
    | .str due => !decide (due < today)
    | _ => true

end Merged

/-- The reviews of the revision a ledger file's cell stands at that stand and raise its level, as
the ledger counts them: a cross-read or an expert's review by an account that did not write the
revision, and a dual-model reading whose entry says that it raises the revision (`raises`), which
the trusted stage decided when it recorded it. -/
def raisingReviews (entry : Json) : Array Json :=
  let number := field entry "revision"
  let credits := (items entry "contributors").filter (field · "revision" == number)
  let accountOf (c : Json) := field (field c "account") "account_id"
  let writers := (credits.filter fun c =>
    ["author", "refresher", "fixer"].contains (text c "role")).map accountOf
  credits.filter fun c => field c "withdrawn" == .null &&
    (if text c "role" == "second-model" then field c "raises" == .bool true
     else ["reviewer", "expert"].contains (text c "role") && !writers.contains (accountOf c))

/-- The date a merged cell reached its level: the day the revision it stands at merged for `L1`,
and the day of the first review of that revision that raised it, for the levels above: a
cross-read or a dual-model reading that raises it for `L2`, and an expert's review for `L3`,
among `raisingReviews`. It is the day the revision merged when no such review is recorded. -/
def sinceOf (entry : Json) (level : String) : Option String := do
  let number := field entry "revision"
  let revision ← (items entry "revisions").find? (field · "revision" == number)
  let merged := ((text revision "merged_at").splitOn "T").headD ""
  if level == "L1" then return merged
  let roles := if level == "L3" then ["expert"] else ["reviewer", "second-model"]
  let reviews := (raisingReviews entry).filter (roles.contains <| text · "role")
  let dates := reviews.map (text · "date") |>.qsort (fun a b => decide (a < b))
  return dates[0]?.getD merged

/-- What the level of a merged cell rests on, as `rests_on` writes it: at `L3`, an expert's review;
at `L2`, a cross-read where one raised the revision, and otherwise a dual-model reading that
raised it, among `raisingReviews`; nothing at `L1`. -/
def restsOnOf (entry : Json) (level : String) : Option String :=
  let roles := (raisingReviews entry).map (text · "role")
  if level == "L3" then some "expert"
  else if level != "L2" then none
  else if roles.contains "reviewer" then some "cross-read"
  else if roles.contains "second-model" then some "dual-model"
  else none

mutual

/-- Whether an outcome settles an answer, with `item` the shape of its value: undetermined never
does, determined does when its value settles some part, and the other three always do. -/
partial def settlesOutcome (item : Json) (outcome : Json) : Bool :=
  match text outcome "case" with
  | "undetermined" => false
  | "determined" => settlesValue item (field outcome "value")
  | _ => true

/-- Whether a value of a shape settles some part. A value that holds no outcome settles, and so
do an empty list and a missing option; one that holds outcomes settles when some part of it does,
as the headline or the effective answer of a narrowed answer. -/
partial def settlesValue (shape : Json) (value : Json) : Bool :=
  let anyField (fields : Array Json) := fields.isEmpty || fields.any fun f =>
    settlesValue (field f "shape") (field value (text f "key"))
  match text shape "type" with
  | "outcome" => settlesOutcome (field shape "item") value
  | "option" => value == .null || settlesValue (field shape "item") value
  | "list" => match value with
    | .arr values => values.isEmpty || values.any (settlesValue (field shape "item"))
    | _ => true
  | "narrowed" => settlesOutcome (field shape "headline") (field value "headline") ||
    settlesOutcome (field shape "effective") (field value "effective")
  | "structure" => anyField (items shape "fields")
  | "variant" => match (items shape "cases").find? (text · "case" == text value "case") with
    | some c => anyField (items c "fields")
    | none => true
  | _ => true

end

/-- The currency codes of every amount of money in a value: each object with exactly the keys
`minor` and `currency`, as Core's `Money` is written. -/
partial def currencyCodes (value : Json) (found : Array String) : Array String :=
  match value with
  | .arr values => values.foldl (fun acc item => currencyCodes item acc) found
  | .obj fields =>
    let inner := fields.foldl (fun acc _ item => currencyCodes item acc) found
    let keys := fields.toArray.map (·.1)
    match field value "currency" with
    | .str code =>
      if keys.qsort (fun a b => decide (a < b)) == #["currency", "minor"] && !inner.contains code
      then inner.push code else inner
    | _ => inner
  | _ => found

/-- How to show each currency the values use, sorted by code. -/
def currenciesJson (ctx : Context) (values : List Json) : Except String Json := do
  let codes := values.foldl (fun acc v => currencyCodes v acc) #[]
  let shown ← (codes.qsort (fun a b => decide (a < b))).mapM fun code =>
    match ctx.currencies.lookup code with
    | some digits => pure (Json.mkObj [("code", .str code), ("minor_digits", natJson digits)])
    | none => throw s!"tools/currencies.toml has no currency {code}"
  return .arr shown

/-- What the inputs say about a cell that ran. -/
def mergedOf (ctx : Context) (topics : Array TopicDef) (run : CellRun) : IO Merged := do
  let some place := ctx.places.find? (·.id == run.jurisdiction)
    | throw (IO.userError s!"the registry has no jurisdiction {run.jurisdiction}")
  let toml ← readToml (FilePath.mk run.folder / "cell.toml")
  unless text toml "id" == run.id do
    throw (IO.userError s!"cell.toml says {text toml "id"}, and the cell is {run.id}")
  let entry ← readLedgerEntry ctx.ledger run.id
  if let some e := entry then
    unless text e "schema" == "ledger/1" && text e "cell" == run.id do
      throw (IO.userError s!"the ledger's file for {run.id} is not a ledger/1 file about it")
  let sources ← run.cites.mapM fun (j, p, v, l) => ctx.mirror.source j p v l
  let notes ← IO.FS.readFile (FilePath.mk run.folder / "NOTES.md")
  let level := entry.bind fun e => match field e "level" with
    | .str s => some s
    | _ => none
  let isPartial := field run.run "partial" == .bool true
  let disputed := entry.any fun e => (items e "disputes").any (text · "outcome" == "open")
  let restricted := sources.any (text · "licence_class" == "restricted")
  let stale := entry.any fun e => match field e "review_due" with
    | .str due => decide (due < ctx.now.date)
    | _ => false
  let behind := topics.any fun t => t.id == run.topic.id && t.version > run.topic.version
  let flags := [("partial", isPartial), ("stale", stale), ("disputed", disputed),
    ("restricted-source", restricted), ("checklist-behind", behind)].filterMap fun (flag, on) =>
    if on then some flag else none
  let newestNumber := (entry.map (field · "revision")).getD .null
  let dual := entry.any fun e => (items e "contributors").any fun c =>
    text c "role" == "second-model" && field c "revision" == newestNumber &&
      field c "withdrawn" == .null
  let tiers := sources.map (text · "tier")
  let lowest := tiers.foldl (fun low t => match low with
    | some l => if tierRank t > tierRank l then some t else low
    | none => some t) none
  return {
    run, place, toml, entry, sources, level, isPartial, flags := flags.toArray,
    notes := if notes.trimAscii.isEmpty then .null else .str notes,
    placeholder := field run.run "placeholder" == .bool true,
    settles := (items run.run "outcomes").any (settlesOutcome run.topic.answerShape), disputed,
    marks := #["provisional"] ++ (if dual then #["dual-model"] else #[]),
    done := (level == some "L2" || level == some "L3") && !isPartial && !disputed,
    humanPoints := (items run.run "human_points").size, sourceTier := lowest,
    since := entry.bind fun e => level.bind (sinceOf e),
    restsOn := entry.bind fun e => level.bind (restsOnOf e) }

/-- A cell's file, cell/1. -/
def cellFile (ctx : Context) (m : Merged) (scopeKnown inTotal : Bool) : Except String Json := do
  let answer := Json.mkObj [("method", .str "evaluated"), ("as_of", .str ctx.now.date),
    ("standard_facts", field m.run.run "standard_facts"), ("local", field m.run.run "local"),
    ("branch", field m.run.run "branch"), ("outcome", m.outcome)]
  let topic := m.run.topic
  return Json.mkObj (header ctx "cell/1" ++ [("cell", .str m.id),
    ("jurisdiction", .str m.run.jurisdiction), ("invented", .bool (inventedId m.run.jurisdiction)),
    ("topic", .str topic.id), ("topic_version", natJson topic.version),
    ("topic_status", .str "provisional"), ("title", .str topic.title),
    ("question", .str topic.question), ("folder", .str m.run.folder),
    ("covers", field m.run.run "covers"), ("languages", field m.toml "languages"),
    ("needs", field m.run.run "needs"), ("scope_known", .bool scopeKnown),
    ("in_total", .bool inTotal), ("trust", m.trust), ("answer_type", topic.answerShape),
    ("local_type", m.run.localShape), ("answer", answer), ("rule", field m.run.run "rule"),
    ("human_points", field m.run.run "human_points"), ("cases", .arr m.run.cases),
    ("reviews", .arr m.run.reviews), ("sources", .arr m.sources), ("notes", m.notes),
    ("contributors", .arr ((m.entry.map (items · "contributors")).getD #[])),
    ("revisions", .arr m.revisions), ("currencies", ← currenciesJson ctx [answer])])

/-! ## The board -/

/-- One cell of the board: a topic in a jurisdiction, merged or not. -/
structure Slot where
  /-- The jurisdiction. -/
  place : Place
  /-- The topic id. -/
  topic : String
  /-- The merged cell, if there is one. -/
  merged : Option Merged
  /-- Whether its scope is known. -/
  scopeKnown : Bool
  /-- Why it is blocked, if the registry blocks it. -/
  blocked : Option String
  /-- The granted claim on it, if the claims were read and hold one. -/
  claim : Option Json

namespace Slot

/-- The cell id. -/
def id (s : Slot) : String :=
  s.place.id ++ ":" ++ s.topic

/-- Whether the cell is in the total: its scope is known and its jurisdiction is not invented. -/
def inTotal (s : Slot) : Bool :=
  s.scopeKnown && !inventedId s.place.id

/-- Whether the cell is done. -/
def done (s : Slot) : Bool :=
  s.merged.any (·.done)

/-- Whether the cell is merged, at any level or with none recorded yet. -/
def isMerged (s : Slot) : Bool :=
  s.merged.isSome

/-- Whether nothing is merged and nothing blocks it. -/
def isOpen (s : Slot) : Bool :=
  s.merged.isNone && s.blocked.isNone

/-- Whether nothing is merged and the registry blocks it. -/
def isBlocked (s : Slot) : Bool :=
  s.merged.isNone && s.blocked.isSome

/-- The one state the board shows. -/
def state (s : Slot) : String :=
  match s.merged with
  | some m => m.level.getD "merged"
  | none => if s.blocked.isSome then "blocked" else "open"

/-- The cell as the board writes it. -/
def json (s : Slot) : Json :=
  Json.mkObj [("cell", .str s.id), ("topic", .str s.topic), ("state", .str s.state),
    ("scope_known", .bool s.scopeKnown), ("in_total", .bool s.inTotal), ("done", .bool s.done),
    ("since", optionText (s.merged.bind (·.since))),
    ("rests_on", optionText (s.merged.bind (·.restsOn))),
    ("flags", texts ((s.merged.map (·.flags)).getD #[])),
    ("marks", texts ((s.merged.map (·.marks)).getD #[])),
    ("placeholder", .bool (s.merged.any (·.placeholder))),
    ("human_points", natJson ((s.merged.map (·.humanPoints)).getD 0)),
    ("claim", if s.isOpen then (s.claim.getD .null) else .null),
    ("blocked_reason", if s.isBlocked then optionText s.blocked else .null)]

end Slot

/-- How many items satisfy `p`. -/
def countIf {α : Type} (xs : Array α) (p : α → Bool) : Nat :=
  xs.foldl (fun n x => if p x then n + 1 else n) 0

/-- The median, rounded down, or none of no numbers. -/
def median (xs : Array Nat) : Option Nat :=
  let sorted := xs.qsort (· < ·)
  let n := sorted.size
  if n == 0 then none
  else if n % 2 == 1 then sorted[n / 2]?
  else some ((sorted[n / 2 - 1]!  + sorted[n / 2]!) / 2)

/-- A count out of a total. -/
def countOf (count total : Nat) : Json :=
  Json.mkObj [("count", natJson count), ("of", natJson total)]

/-- Merged cells by level, and those whose level the ledger does not record yet. -/
def levelCounts (cells : Array Merged) : Json :=
  Json.mkObj [("l1", natJson (countIf cells (·.level == some "L1"))),
    ("l2", natJson (countIf cells (·.level == some "L2"))),
    ("l3", natJson (countIf cells (·.level == some "L3"))),
    ("unrecorded", natJson (countIf cells (·.level.isNone)))]

/-- An optional number. -/
def optionNat (n : Option Nat) : Json :=
  (n.map natJson).getD .null

/-- The people living where a topic's cell is done, of the people living in every country-tier
jurisdiction with a population figure. A country whose cell answers delegated counts only the
people of the places it delegates to whose own cell is done. -/
def populationCovered (places : Array Place) (slots : Array Slot) (topic : String) : Json :=
  let countries := places.filter fun p =>
    kindOf p.id == "iso-3166-1" && !inventedId p.id && ownLaw p && (peopleOf p).isSome
  let done (place : String) := slots.any fun s => s.place.id == place && s.topic == topic && s.done
  let covered := countries.foldl (fun total p =>
    match slots.find? (fun s => s.place.id == p.id && s.topic == topic) with
    | some s =>
      match s.merged with
      | some m =>
        if !m.done then total
        else if text m.outcome "case" == "delegated" then
          total + (m.delegatedTo.filter done).foldl (fun sum id =>
            sum + (((places.find? (·.id == id)).bind peopleOf).getD 0)) 0
        else total + (peopleOf p).getD 0
      | none => total
    | none => total) 0
  countOf covered (countries.foldl (fun total p => total + (peopleOf p).getD 0) 0)

/-- The board, board/1. `topics` holds the newest version of each topic. -/
def boardFile (ctx : Context) (topics : Array TopicDef) (slots : Array Slot)
    (merged : Array Merged) : Json :=
  let today := ctx.now.date
  let inTotal := slots.filter (·.inTotal)
  let mergedIn := inTotal.filterMap (·.merged)
  let done := countIf inTotal (·.done)
  let country := inTotal.filter (kindOf ·.place.id == "iso-3166-1")
  let placesIn := ctx.places.filter fun p => inTotal.any (·.place.id == p.id)
  let launchDone (p : Place) := launchTopics.all fun t =>
    slots.any fun s => s.place.id == p.id && s.topic == t && s.done
  let waiting := mergedIn.filter (·.level == some "L1")
  let waits := waiting.filterMap fun m => do
    let since ← m.since
    let day ← dayOfText since
    return ctx.now.day - day
  let corrections := merged.foldl (fun acc m => acc ++ m.revisions.filterMap fun r =>
    match field r "correction" with
    | .str reason => some (m, Json.mkObj [("cell", .str m.id), ("revision", field r "revision"),
        ("merged_at", field r "merged_at"), ("reason", .str reason)])
    | _ => none) #[]
  let corrections := corrections.qsort fun a b =>
    decide (text b.2 "merged_at" < text a.2 "merged_at")
  let landed := mergedIn.filter fun m =>
    m.revisions[0]?.any fun r => (text r "merged_at").startsWith today
  let tier (t : String) := natJson (countIf mergedIn (·.sourceTier == some t))
  let disputes := mergedIn.foldl (fun acc m => acc ++ (m.entry.map (items · "disputes")).getD #[])
    #[]
  let resolved := disputes.filterMap fun d => do
    let checked ← dayOfText (text d "checked")
    let decided ← dayOfText (text d "decided")
    return decided - checked
  let totals := Json.mkObj [("cells", natJson inTotal.size), ("done", natJson done),
    ("left", natJson (inTotal.size - done)),
    ("country_tier", Json.mkObj [("cells", natJson country.size),
      ("done", natJson (countIf country (·.done)))]),
    ("levels", levelCounts mergedIn), ("merged_cells", natJson mergedIn.size),
    ("partial", natJson (countIf mergedIn (·.isPartial))),
    ("placeholder", natJson (countIf mergedIn (·.placeholder))),
    ("open", natJson (countIf inTotal (·.isOpen))),
    ("claimed", match ctx.claims with
      | some _ => natJson (countIf inTotal fun s => s.isOpen && s.claim.isSome)
      | none => .null),
    ("blocked", natJson (countIf inTotal (·.isBlocked))),
    ("scope_unknown", natJson (countIf slots fun s => !s.scopeKnown && !inventedId s.place.id)),
    ("jurisdictions", Json.mkObj [("in_total", natJson placesIn.size),
      ("started", natJson (countIf placesIn fun p =>
        inTotal.any fun s => s.place.id == p.id && s.done)),
      ("with_merged_cells", natJson (countIf placesIn fun p =>
        inTotal.any fun s => s.place.id == p.id && s.isMerged)),
      ("completed", natJson (countIf placesIn launchDone)),
      ("without_own_law", natJson (countIf ctx.places fun p => !ownLaw p && !inventedId p.id))]),
    ("freshness", countOf (countIf mergedIn (·.fresh today)) mergedIn.size),
    ("review_backlog", Json.mkObj [("waiting", natJson waiting.size),
      ("median_wait_days", optionNat (median waits))]),
    ("human_points", natJson (mergedIn.foldl (· + ·.humanPoints) 0)),
    ("disputes", Json.mkObj [("open", natJson (countIf disputes (text · "outcome" == "open"))),
      ("median_days_to_resolve", optionNat (median resolved))]),
    ("corrections", Json.mkObj [("since_release", natJson (countIf corrections fun (m, _) =>
        inTotal.any (·.id == m.id))), ("last_release", .null)]),
    ("source_tiers", Json.mkObj [("official", tier "official"),
      ("official_transcribed", tier "official-transcribed"), ("secondary", tier "secondary")]),
    ("audit", .null),
    ("today", Json.mkObj [("date", .str today),
      ("landed", if ctx.ledger.isSome then natJson landed.size else .null)])]
  let topicJson (t : TopicDef) :=
    let ofTopic := inTotal.filter (·.topic == t.id)
    let mergedOf := ofTopic.filterMap (·.merged)
    Json.mkObj [("topic", .str t.id), ("topic_version", natJson t.version),
      ("topic_status", .str "provisional"), ("title", .str t.title),
      ("question", .str t.question), ("launch", .bool (launchTopics.contains t.id)),
      ("provisional_cap", natJson (provisionalCap t.id)),
      ("merged",
        natJson (countIf merged fun m => m.topic == t.id && !inventedId m.run.jurisdiction)),
      ("cells", natJson ofTopic.size), ("done", natJson (countIf ofTopic (·.done))),
      ("levels", levelCounts mergedOf), ("partial", natJson (countIf mergedOf (·.isPartial))),
      ("human_points", natJson (mergedOf.foldl (· + ·.humanPoints) 0)),
      ("population_covered", populationCovered ctx.places slots t.id)]
  let placeJson (p : Place) :=
    let own := slots.filter (·.place.id == p.id)
    let wikidata := text p.entry "wikidata"
    Json.mkObj [("jurisdiction", .str p.id), ("kind", .str (kindOf p.id)),
      ("name", field p.entry "name"), ("native_names", field p.entry "native_names"),
      ("aliases", field p.entry "aliases"),
      ("wikidata", if wikidata.isEmpty then .null else .str wikidata),
      ("invented", .bool (inventedId p.id)), ("own_law", .bool (ownLaw p)),
      ("blocked_reason", optionText ((items p.entry "blocked").find? (text · "topic" == "*")
        |>.map (text · "reason"))),
      ("folder", .str p.folder), ("source_guide", .bool p.sourceGuide),
      ("publishers", .arr ((items p.entry "publishers").map fun pub => Json.mkObj [
        ("name", field pub "name"), ("domains", field pub "domains"),
        ("official", .bool (text pub "tier" == "official"))])),
      ("stewards", .arr #[]), ("population", (populationOf p).getD .null),
      ("human_points", natJson (merged.foldl (fun n m =>
        if m.run.jurisdiction == p.id then n + m.humanPoints else n) 0)),
      ("progress", countOf (countIf own fun s => s.scopeKnown && s.done)
        (countIf own (·.scopeKnown))),
      ("merged_cells", natJson (countIf own fun s => s.scopeKnown && s.isMerged)),
      ("cells", .arr (own.map (·.json)))]
  Json.mkObj (header ctx "board/1" ++ [("totals", totals), ("topics", .arr (topics.map topicJson)),
    ("jurisdictions", .arr (ctx.places.map placeJson)),
    ("corrections", .arr (corrections.map (·.2))),
    ("contributors", (ctx.points.map Json.arr).getD .null)])

/-! ## The matrices -/

/-- One version of a topic compared, matrix/1. -/
def matrixFile (ctx : Context) (topic : TopicDef) (slots : Array Slot) (merged : Array Merged)
    (scope : Merged → Bool × Bool) : Except String Json := do
  let ofTopic := slots.filter fun s => s.topic == topic.id && s.inTotal
  let thisVersion (m : Merged) := m.run.topic.const == topic.const
  let rows := (merged.filter thisVersion).qsort fun a b =>
    decide (a.run.jurisdiction < b.run.jurisdiction)
  let coverage := Json.mkObj [
    ("covered", natJson (countIf ofTopic fun s => s.merged.any thisVersion)),
    ("done", natJson (countIf ofTopic fun s => s.merged.any thisVersion && s.done)),
    ("open", natJson (countIf ofTopic (·.isOpen))),
    ("blocked", natJson (countIf ofTopic (·.isBlocked))),
    ("other_versions", natJson (countIf ofTopic fun s => s.merged.any (!thisVersion ·)))]
  let rowJson (m : Merged) :=
    let (known, inTotal) := scope m
    Json.mkObj [("cell", .str m.id), ("jurisdiction", .str m.run.jurisdiction),
      ("invented", .bool (inventedId m.run.jurisdiction)), ("scope_known", .bool known),
      ("in_total", .bool inTotal), ("trust", m.trust), ("branch", field m.run.run "branch"),
      ("outcome", m.outcome)]
  let rowsJson := rows.map rowJson
  return Json.mkObj (header ctx "matrix/1" ++ [("topic", .str topic.id),
    ("topic_version", natJson topic.version), ("topic_status", .str "provisional"),
    ("title", .str topic.title), ("question", .str topic.question),
    ("method", .str "evaluated"), ("as_of", .str ctx.now.date),
    ("standard_facts", topic.standardFacts), ("answer_type", topic.answerShape),
    ("coverage", coverage), ("rows", .arr rowsJson),
    ("currencies", ← currenciesJson ctx (topic.standardFacts :: rows.toList.map (·.outcome)))])

end OWL.Audit.Export
