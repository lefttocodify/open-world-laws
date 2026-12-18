import OWL.Audit.Lint.Facts

/-!
# The report

The lint writes what it read as JSON under the contract `lint-report/1`, which
`tools/schemas/lint-report.schema.json` defines and `tools/schemas/README.md` explains. The checks
that need a cell's citations, amounts, branches or cases read this report, so only one program, the
lint, reads Lean syntax.

Indexes in the report count from 0 within the cell: a branch's `basis` lists positions in the
cell's `citations`, an outcome's `amounts` positions in its `amounts`, and so on.
-/

namespace OWL.Audit.Lint

open Lean

/-- The contract the report follows. -/
def reportSchema : String := "lint-report/1"

/-- A place, as `{"file", "line", "column"}`. -/
def Place.json (p : Place) : Json :=
  Json.mkObj [("file", p.file), ("line", p.line), ("column", p.column)]

/-- A problem, as `{"file", "line", "column", "rule", "message"}`. -/
def Problem.json (p : Problem) : Json :=
  Json.mkObj [("file", p.place.file), ("line", p.place.line), ("column", p.place.column),
    ("rule", p.rule), ("message", p.message)]

/-- A text that may be missing, as a string or `null`. -/
def optText (s : Option String) : Json :=
  match s with
  | some t => t
  | none => .null

/-- An index that may be missing, as a number or `null`. -/
def optIndex (i : Option Nat) : Json :=
  match i with
  | some n => n
  | none => .null

/-- A list of indexes. -/
def indexes (is : Array Nat) : Json := .arr (is.map toJson)

/-- A list of strings. -/
def texts (ss : Array String) : Json := .arr (ss.map toJson)

/-- A period, as `{"start", "stop"}`. -/
def period (start stop : Option String) : Json :=
  Json.mkObj [("start", optText start), ("stop", optText stop)]

/-- The unit of a duration, as `{"case", "per_week"}`: the constructor of Core's `Period` in kebab
case, and the working days in a week for a working day, otherwise `null`; `null` for a unit the
lint could not read. -/
def periodJson (unit : Option PeriodUnit) : Json :=
  match unit with
  | some u => Json.mkObj [("case", u.case), ("per_week", optIndex u.perWeek)]
  | none => .null

/-- A citation, with Core's `source` written `jurisdiction`, as the export writes it. -/
def Citation.json (c : Citation) : Json :=
  Json.mkObj [("name", optText c.name), ("jurisdiction", c.source), ("provision", c.provision),
    ("version", c.version), ("language", c.language), ("quote", c.quote), ("at", c.place.json)]

/-- An amount, with its form and the fields of that form. -/
def AmountAt.json (a : AmountAt) : Json :=
  let fields : List (String × Json) := match a.amount with
    | .money minor currency => [("form", "money"), ("minor", minor), ("currency", currency)]
    | .ratio num den => [("form", "ratio"), ("num", num), ("den", den), ("bound", optText a.bound)]
    | .duration count unit => [("form", "duration"), ("count", count), ("unit", periodJson unit)]
    | .age years months => [("form", "age"), ("years", years), ("months", months)]
    | .number value => [("form", "number"), ("value", value)]
  Json.mkObj (fields ++ [("at", a.place.json)])

/-- A date. -/
def DateAt.json (d : DateAt) : Json :=
  Json.mkObj [("date", d.date), ("at", d.place.json)]

/-- A span of text that may be missing, as `{"start", "end"}` or `null`: the place of its first
character and the place just after its last. -/
def span (s : Option (Place × Place)) : Json :=
  match s with
  | some (start, stop) => Json.mkObj [("start", start.json), ("end", stop.json)]
  | none => .null

/-- A branch or exception. -/
def BranchAt.json (b : BranchAt) : Json :=
  Json.mkObj [("name", b.name), ("kind", b.kind), ("summary", b.summary),
    ("basis", indexes b.basis), ("searched", texts b.searched), ("at", b.place.json),
    ("condition", span b.condition)]

/-- A precedence entry. -/
def PrecedenceAt.json (p : PrecedenceAt) : Json :=
  Json.mkObj [("prevails", p.prevails), ("over", p.over), ("basis", indexes p.basis),
    ("at", p.place.json)]

/-- An outcome. -/
def OutcomeAt.json (o : OutcomeAt) : Json :=
  Json.mkObj [("case", o.case), ("branch", optIndex o.branch), ("basis", indexes o.basis),
    ("amounts", indexes o.amounts), ("searched", texts o.searched), ("at", o.place.json)]

/-- A version of the rule. -/
def VersionAt.json (v : VersionAt) : Json :=
  Json.mkObj [("name", optText v.name), ("in_force", period v.start v.stop),
    ("general", optIndex v.general), ("exceptions", indexes v.exceptions),
    ("precedence", indexes v.precedence), ("at", v.place.json)]

/-- A case. -/
def CaseAt.json (c : CaseAt) : Json :=
  Json.mkObj [("theorem", c.name), ("doc", optText c.doc), ("proof", optText c.proof),
    ("origin", c.origin), ("review", optText c.review), ("strings", texts c.strings),
    ("evaluates", c.evaluates), ("dates", texts c.dates), ("amounts", indexes c.amounts),
    ("at", c.place.json)]

/-- An interaction record. -/
def InteractionAt.json (r : InteractionAt) : Json :=
  Json.mkObj [("topic", r.topic), ("upper", r.upper), ("lower", r.lower), ("mode", r.mode),
    ("basis", indexes r.basis), ("in_force", period r.start r.stop), ("at", r.place.json)]

/-- A cell's header. -/
def Header.json (h : Header) : Json :=
  Json.mkObj [("id", s!"{h.jurisdiction}:{h.topic}"), ("jurisdiction", h.jurisdiction),
    ("topic", h.topic), ("topic_version", h.topicVersion),
    ("topic_module", h.topicModule.toString), ("covers", period h.start h.stop),
    ("needs", .arr (h.needs.map fun (cell, own) =>
      Json.mkObj [("cell", cell), ("own_facts", own)])), ("at", h.place.json)]

/-- What the report says about one cell. -/
def cellJson (folder : String) (ns : Name) (facts : Facts) : Json :=
  Json.mkObj [("folder", folder), ("namespace", ns.toString),
    ("header", match facts.header with
      | some h => h.json
      | none => .null),
    ("citations", .arr (facts.citations.map (·.json))),
    ("amounts", .arr (facts.amounts.map (·.json))),
    ("dates", .arr (facts.dates.map (·.json))),
    ("branches", .arr (facts.branches.map (·.json))),
    ("precedence", .arr (facts.precedence.map (·.json))),
    ("outcomes", .arr (facts.outcomes.map (·.json))),
    ("versions", .arr (facts.versions.map (·.json))),
    ("cases", .arr (facts.cases.map (·.json)))]

/-- What the report says about one `Interactions.lean`. -/
def interactionsJson (file : String) (ns : Name) (facts : Facts) : Json :=
  Json.mkObj [("file", file), ("namespace", ns.toString),
    ("citations", .arr (facts.citations.map (·.json))),
    ("records", .arr (facts.interactions.map (·.json)))]

/-- The whole report. -/
def reportJson (problems : Array Problem) (files : Array (String × String)) (cells : Array Json)
    (interactions : Array Json) : Json :=
  Json.mkObj [("schema", reportSchema), ("passed", problems.isEmpty),
    ("problems", .arr (problems.map (·.json))),
    ("files", .arr (files.map fun (path, role) => Json.mkObj [("path", path), ("role", role)])),
    ("cells", .arr cells), ("interactions", .arr interactions)]

end OWL.Audit.Lint
