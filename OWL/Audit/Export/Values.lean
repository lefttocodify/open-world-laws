import Lean.Data.Json
import OWL.Core

/-!
# What the export runs

The export writes a Lean value as JSON by one rule for every type, and the code it generates for
each type calls the functions here: one for each of Lean's own types and Core's `Date`, `Cite`
and `Narrowed`, which the cell contract writes in a form of their own. Everything else about a
cell that the files show is read here too, by running the cell: its answer on a date, the
dated versions of its rule, the points it leaves to a person, and whether it is partial.

The export loads this module with the compiled package, so that the code it generates can call
these functions in Lean's interpreter.
-/

namespace OWL.Audit.Export

open Lean (Json JsonNumber)

/-- A natural number. -/
def natJson (n : Nat) : Json :=
  .num (JsonNumber.fromNat n)

/-- An integer. -/
def intJson (n : Int) : Json :=
  .num (JsonNumber.fromInt n)

/-- A string. -/
def stringJson (s : String) : Json :=
  .str s

/-- A Boolean. -/
def boolJson (b : Bool) : Json :=
  .bool b

/-- A character, as a string of one character. -/
def charJson (c : Char) : Json :=
  .str c.toString

/-- A list, each item written by `f`. -/
def listJson {α : Type} (f : α → Json) (xs : List α) : Json :=
  .arr (xs.map f).toArray

/-- An array, each item written by `f`. -/
def arrayJson {α : Type} (f : α → Json) (xs : Array α) : Json :=
  .arr (xs.map f)

/-- An option: null, or its value written by `f`. -/
def optionJson {α : Type} (f : α → Json) : Option α → Json
  | none => .null
  | some a => f a

/-- An object, one key for each field. -/
def objectJson (fields : List (String × Json)) : Json :=
  Json.mkObj fields

/-- A constructor with fields: its name under `case`, its fields beside it. -/
def caseJson (name : String) (fields : List (String × Json)) : Json :=
  Json.mkObj (("case", .str name) :: fields)

/-- A number with at least `width` digits, zeros in front. -/
def padded (width n : Nat) : String :=
  let digits := toString n
  String.ofList (List.replicate (width - digits.length) '0') ++ digits

/-- A date as `YYYY-MM-DD`. -/
def dateText (d : Date) : String :=
  padded 4 d.year ++ "-" ++ padded 2 d.month ++ "-" ++ padded 2 d.day

/-- A date. -/
def dateJson (d : Date) : Json :=
  .str (dateText d)

/-- A citation, with Core's field `source` written as `jurisdiction`. -/
def citeJson (c : Cite) : Json :=
  Json.mkObj [("jurisdiction", .str c.source), ("provision", .str c.provision),
    ("version", .str c.version), ("language", .str c.language), ("quote", .str c.quote)]

/-- A narrowed answer: its headline, every kind on the checklist in order with how it is
accounted for, and its effective answer. -/
def narrowedJson {Kind : Type} [Listed Kind] {H E : Type} (kind : Kind → Json)
    (headline : Outcome H → Json) (effective : Outcome E → Json) (accounted : Accounted → Json)
    (n : Narrowed Kind H E) : Json :=
  Json.mkObj [("headline", headline n.headline),
    ("conditions", .arr ((Listed.all : List Kind).map fun k =>
      Json.mkObj [("kind", kind k), ("accounted", accounted (n.conditions k))]).toArray),
    ("effective", effective n.effective)]

/-- The checklist of a narrowed answer, in order, each kind written by `kind`. -/
def checklistJson (Kind : Type) [Listed Kind] (kind : Kind → Json) : Json :=
  .arr ((Listed.all : List Kind).map kind).toArray

/-- How to write the values of one cell: its topic's standard facts, its own local facts, an
outcome of its topic's answer, and Core's periods of dates and precedence entries, each written
by the rule for every type. -/
structure Writers (t : Topic) (c : Cell t) where
  /-- The topic's standard facts. -/
  facts : t.Facts → Json
  /-- The cell's local facts. -/
  localFacts : c.Local → Json
  /-- An outcome of the topic's answer. -/
  outcome : Outcome t.Answer → Json
  /-- A period of dates. -/
  inForce : InForce → Json
  /-- A precedence entry. -/
  precedence : Precedence → Json

/-- One branch of a rule: its name, its summary, and what it rests on. -/
def branchJson {L A : Type} (b : Branch L A) : Json :=
  Json.mkObj [("name", .str b.name), ("summary", .str b.summary),
    ("basis", listJson citeJson b.basis), ("searched", listJson stringJson b.searched)]

/-- Whether an outcome says nothing but that written law is not encoded: undetermined, with a
gap and nothing else in its way. -/
def onlyGaps {α : Type} : Outcome α → Bool
  | .undetermined bs _ => bs.all fun
    | .gap _ => true
    | _ => false
  | _ => false

/-- The day on which a version of a rule is read: the export's date when the version is in force
then, and its first day otherwise. -/
def readingDay {L A : Type} (r : Rule L A) (asOf : Date) : Date :=
  if r.inForce.contains asOf then asOf else r.inForce.start

/-- Every branch of every version of a cell's rule, each with what it says for the standard
facts on the day its version is read. -/
def branchOutcomes {t : Topic} (c : Cell t) (filled : Date → Given c.needs) (asOf : Date) :
    List (Rule c.Local t.Answer × Branch c.Local t.Answer × Outcome t.Answer) :=
  c.versions.flatMap fun r =>
    let d := readingDay r asOf
    let l := c.fromStandard t.standard (filled d)
    r.branches.map fun b => (r, b, b.outcome d l)

/-- The points a cell leaves to a person: each human blocker in what a branch says, with the
branch, once each. -/
def humanPointsJson {t : Topic} (c : Cell t) (filled : Date → Given c.needs) (asOf : Date) :
    Json :=
  let points := (branchOutcomes c filled asOf).flatMap fun (_, b, o) =>
    (humanPoints o).map fun h => (b.name, h)
  let unique := points.foldl (fun seen p => if seen.contains p then seen else seen ++ [p]) []
  .arr (unique.filterMap fun (branch, h) => match h with
    | .human cite standard note => some (Json.mkObj [("branch", .str branch),
        ("cite", citeJson cite), ("standard", .str standard), ("note", .str note)])
    | _ => none).toArray

/-- One dated version of a rule: when it is in force, its general branch, its exceptions and
their precedence. -/
def ruleJson {t : Topic} {c : Cell t} (w : Writers t c) (r : Rule c.Local t.Answer) : Json :=
  Json.mkObj [("in_force", w.inForce r.inForce), ("general", branchJson r.general),
    ("exceptions", listJson (fun e => branchJson e.toBranch) r.exceptions),
    ("precedence", listJson w.precedence r.precedence)]

/-- What running a cell gives the files, on the export's date: the standard facts and the local
facts they become, the branch that fired and its outcome, the rule's versions, the points left to
a person, the cells it needs, the dates it covers, whether it is partial or a placeholder, the
jurisdictions a delegation in its answer reaches among `places`, and what every branch of every
version says, as `branchOutcomes` reads it. -/
def cellJson (t : Topic) (c : Cell t) (w : Writers t c) (filled : Date → Given c.needs)
    (asOf : Date) (places : List String) : Json :=
  let l := c.fromStandard t.standard (filled asOf)
  let (branch, outcome) := c.fire asOf l
  let current := (branchOutcomes c filled asOf).filter fun (r, _, _) => r.inForce.contains asOf
  let reached := match outcome with
    | .delegated target _ _ => places.filter (target.reaches c.jurisdiction)
    | _ => []
  Json.mkObj [("standard_facts", w.facts t.standard), ("local", w.localFacts l),
    ("branch", .str branch), ("outcome", w.outcome outcome),
    ("rule", listJson (ruleJson w) c.versions),
    ("human_points", humanPointsJson c filled asOf),
    ("needs", listJson stringJson (c.needs.map Need.cell)),
    ("covers", w.inForce c.covers),
    ("jurisdiction", .str c.jurisdiction),
    ("partial", .bool (isPartial outcome || current.any fun (_, _, o) => isPartial o)),
    ("placeholder", .bool (!current.isEmpty && current.all fun (_, _, o) => onlyGaps o)),
    ("delegated_to", listJson stringJson reached),
    ("outcomes", listJson (fun (_, _, o) => w.outcome o) (branchOutcomes c filled asOf))]

/-- The topics whose scope interaction records set at each place among `places` on a date: a
record in force reaches the place, or names it as the higher tier. -/
def recordsReach (records : List Interaction) (places : List String) (d : Date) : Json :=
  .arr (places.flatMap (fun p => records.filterMap fun i =>
    if i.inForce.contains d && (i.reaches p || i.upper == p) then
      some (Json.mkObj [("topic", .str i.topic), ("place", .str p)])
    else none)).toArray

end OWL.Audit.Export
