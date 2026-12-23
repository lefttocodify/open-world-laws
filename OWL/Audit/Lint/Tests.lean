import OWL.Audit.Lint
import OWL.Core

/-!
# Tests of what the lint reads

Each test lints the text of a cell's `Encoding.lean`, or of a file of Core or a query, written out
below, with the syntax and names this module imports, and logs what the lint finds that bears on the
test: the figures the report gives each determined answer, which the number check looks for in the
answer's quotes, the definitions whose delegated answer's target it rejects, the unit of each
duration, or the terms it refuses in Core, the topics and the queries.
`#guard_msgs` compares it with what is written above the test, so the build fails when the lint
reads otherwise.

The texts need not build, since the lint reads them as syntax. A test leaves out what does not
bear on it, such as the cell's `Local` and `cell`, so the lint finds other problems in each text;
the tests do not look at those.
-/

namespace OWL.Audit.Lint.Tests

open Lean Elab Command

/-- An amount, as a test prints it. -/
def shown : Amount → String
  | .money minor currency => s!"money {minor} {currency}"
  | .ratio num den => s!"ratio {num}/{den}"
  | .duration count _ => s!"duration {count}"
  | .age years months => s!"age {years} {months}"
  | .number value => s!"number {value}"

/-- Lint the text of a cell's `Encoding.lean`, with this module's syntax and names and with no
words for field accesses, which only the checks use; return its definitions and facts. -/
def lintEncoding (text : String) : CommandElabM (Array Definition × Facts) := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let ns := `OWL.World.ZZ.Cells.Test
  let result ← lintText libs "OWL/World/ZZ/Cells/Test/Encoding.lean" text .encoding ns {}
    (fun _ => none) [] []
  return (result.definitions, factsOf result.definitions (ns ++ `cell) (fun _ => none))

/-- Log the figures of each determined answer in the text of a cell's `Encoding.lean`, as the lint
reads them: a line for each answer, in the order written. -/
def figures (text : String) : CommandElabM Unit := do
  let (_, facts) ← lintEncoding text
  let lines := facts.outcomes.filter (·.case == "determined") |>.map fun o =>
    if o.amounts.isEmpty then "no figures" else
      ", ".intercalate (o.amounts.toList.map fun i =>
        (facts.amounts[i]?.map (shown ·.amount)).getD "nothing")
  logInfo m!"{"\n".intercalate lines.toList}"

/-- Log the definitions whose delegated answer's target the lint rejects, in the order written. -/
def targets (text : String) : CommandElabM Unit := do
  let (definitions, facts) ← lintEncoding text
  let rejected := facts.problems.filter (·.message.startsWith "a delegated answer's target")
  let owner (p : Problem) : String := Id.run do
    let mut found := ("?", 0)
    for d in definitions do
      if found.2 ≤ d.place.line && d.place.line ≤ p.place.line then
        found := (d.name.getString!, d.place.line)
    return found.1
  logInfo <| if rejected.isEmpty then "every target is written out"
    else s!"rejected: {", ".intercalate (rejected.toList.map owner)}"

-- The multiplier of a rounded amount is a figure; the rounding's step is not, written out or
-- named, since a rounding is the cell's own statement of how it computes.
/--
info: ratio 320/1
money 250000 ZZD, ratio 3/2
-/
#guard_msgs in
#eval figures r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 1. -/
def s1 : Cite :=
  { source := "ZZ", provision := "act/1", version := "2020-01-01", language := "en"
    quote := "The sum is 320 times the monthly wage, or one and a half times 2,500.00." }

/-- To the whole unit above. -/
def upward : Rounding := { step := 100, mode := .up }

/-- 320 times the wage, up to the cent. -/
def times : Money → Outcome Money := fun wage =>
  .determined (wage.scale { num := 320, den := 1 } { step := 1, mode := .up }) [s1]

/-- One and a half times 2,500.00, up to the whole unit. -/
def half : Outcome Money :=
  .determined (Money.scale { minor := 250000, currency := "ZZD" } { num := 3, den := 2 } upward)
    [s1]

end OWL.World.ZZ.Cells.Test
"#

-- A name is followed once. Lean rejects a definition that names itself, but the lint reads it
-- first, and ends: the basis, searches and exceptions, the period and its days, the share and
-- bound of a threshold and the value of an answer below each name themselves.
/--
info: ratio 1/2
no figures
-/
#guard_msgs in
#eval figures r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Citations that are themselves. -/
def selfCites : List Cite := selfCites

/-- Searches that are themselves. -/
def selfSearches : List String := selfSearches

/-- Exceptions that are themselves. -/
def selfExceptions : List (Exception Local Answer) := selfExceptions

/-- A period that is itself. -/
def selfPeriod : InForce := selfPeriod

/-- A day that is itself. -/
def selfDay : Date := selfDay

/-- A last day that is itself. -/
def selfStop : Option Date := selfStop

/-- A share that is itself. -/
def selfShare : Ratio := selfShare

/-- A bound that is itself. -/
def selfBound : Bound := selfBound

/-- A threshold of a share and a bound that are themselves. -/
def threshold : VoteThreshold := { share := selfShare, base := .present, bound := selfBound }

/-- Everyone, on citations that are themselves. -/
def everyone : Branch Local Answer :=
  { name := "everyone"
    summary := "Everyone."
    basis := selfCites
    searched := selfSearches
    outcome := fun _ _ => .determined { num := 1, den := 2 } selfCites }

/-- An answer that is itself. -/
def selfAnswer : Outcome Ratio := .determined selfShare selfCites

/-- A rule over a period that is itself. -/
def first : Rule Local Answer :=
  { inForce := selfPeriod, general := everyone, exceptions := selfExceptions }

/-- A rule from a day that is itself to a last day that is itself. -/
def second : Rule Local Answer :=
  { inForce := { start := selfDay, stop := selfStop }, general := everyone }

end OWL.World.ZZ.Cells.Test
"#

-- Core requires a schedule's first band to start at zero, so no text states that zero, written
-- out or named. A zero anywhere else is a figure.
/--
info: ratio 20/100, money 10000000 ZZD, ratio 25/100
ratio 20/100, money 10000000 ZZD, ratio 25/100
money 0 ZZD
-/
#guard_msgs in
#eval figures r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- Act 1, section 4. -/
def s4 : Cite :=
  { source := "ZZ", provision := "act/4", version := "2020-01-01", language := "en"
    quote := "Tax is charged at 20 per cent of the first 100,000.00, and at 25 per cent of the \
      rest." }

/-- Nothing. -/
def zero : Money := { minor := 0, currency := "ZZD" }

/-- The first band, from a zero that is named. -/
def lower : Band := { above := zero, rate := { num := 20, den := 100 } }

/-- The second band. -/
def upper : Band :=
  { above := { minor := 10000000, currency := "ZZD" }, rate := { num := 25, den := 100 } }

/-- The two bands, written out. -/
def written : Outcome Answer :=
  .determined
    { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "ZZD" }, rate := { num := 20, den := 100 } },
              { above := { minor := 10000000, currency := "ZZD" }
                rate := { num := 25, den := 100 } }]
          marginal := true } }
    [s4]

/-- The two bands, named. -/
def named : Outcome Answer :=
  .determined { rates := { bands := [lower, upper], marginal := true } } [s4]

/-- A fee of nothing, from the same zero: a figure. -/
def free : Outcome Money := .determined zero [s4]

end OWL.World.ZZ.Cells.Test
"#

-- A target is another tier with its id, every tier below, or a body: an actor written out, a
-- constructor of Core's `Actor` with a string literal for each field.
/-- info: every target is written out -/
#guard_msgs in
#eval targets r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 2. -/
def s2 : Cite :=
  { source := "ZZ", provision := "act/2", version := "2020-01-01", language := "en"
    quote := "The rate is set as section 2 says." }

/-- The legislature. -/
def legislature : Outcome Ratio := .delegated (.body .legislature) [s2]

/-- An actor the text names. -/
def board : Outcome Ratio := .delegated (.body (.other "Agricultural Wages Board")) [s2]

/-- An independent body the text names. -/
def commission : Outcome Ratio :=
  .delegated (.body (.independentBody "Judicial Appointments Commission")) [s2]

/-- Another tier. -/
def harbour : Outcome Ratio := .delegated (.tier "ZZ/harbour") [s2]

/-- Every tier below. -/
def tiers : Outcome Ratio := .delegated .below [s2]

/-- Core's names in full. -/
def full : Outcome Ratio := .delegated (Target.body Actor.legislature) [s2]

end OWL.World.ZZ.Cells.Test
"#

-- A target that is not written out where it is used is rejected: one the cell names, a variable,
-- an application of the cell's own definition, an actor the cell names or given a variable, a
-- tier given a variable, a mover's constructor, which is no actor, and a body by its name alone,
-- as Core 0.9 took it.
/--
info: rejected: named, given, applied, actorNamed, actorGiven, tierGiven, mover, nameAlone
-/
#guard_msgs in
#eval targets r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 2. -/
def s2 : Cite :=
  { source := "ZZ", provision := "act/2", version := "2020-01-01", language := "en"
    quote := "The rate is set as section 2 says." }

/-- A target of the cell's own. -/
def target : Target := .body .legislature

/-- An actor of the cell's own. -/
def chamber : Actor := .legislature

/-- A target the cell names. -/
def named : Outcome Ratio := .delegated target [s2]

/-- A variable. -/
def given : Target → Outcome Ratio := fun t => .delegated t [s2]

/-- The cell's own definition, applied. -/
def applied : Outcome Ratio := .delegated (pick 1) [s2]

/-- An actor the cell names. -/
def actorNamed : Outcome Ratio := .delegated (.body chamber) [s2]

/-- An actor given a variable. -/
def actorGiven : String → Outcome Ratio := fun name => .delegated (.body (.other name)) [s2]

/-- A tier given a variable. -/
def tierGiven : String → Outcome Ratio := fun id => .delegated (.tier id) [s2]

/-- A mover's constructor. -/
def mover : Outcome Ratio := .delegated (.body (.actor .person)) [s2]

/-- A body by its name alone, as Core 0.9 took it. -/
def nameAlone : Outcome Ratio := .delegated (.body "Assembly") [s2]

end OWL.World.ZZ.Cells.Test
"#

/-- Log the problems of rule `deriving` that the lint finds in the text of a cell's `Local.lean`, a
line each: the line, and the message up to its first colon. -/
def derivings (text : String) : CommandElabM Unit := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let result ← lintText libs "OWL/World/ZZ/Cells/Test/Local.lean" text .dimensions
    `OWL.World.ZZ.Cells.Test {} (fun _ => none) [] []
  let found := result.problems.filter (·.rule == "deriving")
  logInfo <| if found.isEmpty then "every type derives as written" else
    "\n".intercalate (found.toList.map fun p => s!"{p.place.line}: {(p.message.splitOn ":")[0]!}")

-- A type that holds itself inside another type, in a constructor's argument or in a field, at any
-- depth, derives nothing, since Lean 4.36 would derive its `Repr` with a `partial def`. A type
-- that holds itself directly, and one that holds another such type, derive as written.
/--
info: 14: `Office` holds itself inside another type, so it derives nothing
20: `Deputy` holds itself inside another type, so it derives nothing
-/
#guard_msgs in
#eval derivings r#"
import OWL.Core

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- A tree of offices. -/
inductive Office where
  /-- An office with none below it. -/
  | single
  /-- An office over others. -/
  | over (below : Option (List Office))
  deriving Repr

/-- A chain of deputies. -/
structure Deputy where
  /-- The deputy's own deputy, if any. -/
  next : Option Deputy
  deriving DecidableEq

/-- A count of terms. -/
inductive Terms where
  /-- The first term. -/
  | first
  /-- One term more. -/
  | after (earlier : (Terms))
  deriving DecidableEq, Repr

/-- A tree that derives nothing. -/
inductive Plain where
  /-- A leaf. -/
  | leaf
  /-- A node over others. -/
  | node (below : List Plain)

/-- What the cell asks. -/
structure Local where
  /-- The office. -/
  office : Office
  /-- The trees. -/
  trees : List Plain
  deriving Repr

end OWL.World.ZZ.Cells.Test
"#

/-- Log each bidirectional control the lint finds in a text, by its line, column and code point, or
that it finds none. -/
def controls (text : String) : CommandElabM Unit := do
  let found := bidiProblems "f" text.toUTF8
  logInfo <| if found.isEmpty then "no control" else
    "\n".intercalate (found.toList.map fun p =>
      s!"{p.place.line}:{p.place.column} {(p.message.splitOn " is not")[0]!}")

-- An override in a comment, an isolate around a word in a string, and an embedding after a letter
-- of two bytes, each where an editor shows it: a column counts characters, not bytes.
/--
info: 1:14 U+202E RIGHT-TO-LEFT OVERRIDE
2:11 U+2066 LEFT-TO-RIGHT ISOLATE
2:17 U+2069 POP DIRECTIONAL ISOLATE
3:2 U+202A LEFT-TO-RIGHT EMBEDDING
-/
#guard_msgs in
#eval controls "-- a comment \u202E with an override\ndef x := \"\u2066words\u2069\"\n\u00E9\u202A"

-- Every control the rule refuses.
/--
info: 1:1 U+202A LEFT-TO-RIGHT EMBEDDING
1:2 U+202B RIGHT-TO-LEFT EMBEDDING
1:3 U+202C POP DIRECTIONAL FORMATTING
1:4 U+202D LEFT-TO-RIGHT OVERRIDE
1:5 U+202E RIGHT-TO-LEFT OVERRIDE
1:6 U+2066 LEFT-TO-RIGHT ISOLATE
1:7 U+2067 RIGHT-TO-LEFT ISOLATE
1:8 U+2068 FIRST STRONG ISOLATE
1:9 U+2069 POP DIRECTIONAL ISOLATE
-/
#guard_msgs in
#eval controls "\u202A\u202B\u202C\u202D\u202E\u2066\u2067\u2068\u2069"

-- The marks and joiners that Arabic, Hebrew and Persian text needs are allowed, in Arabic text
-- here, and so are the characters on either side of the two refused ranges.
/-- info: no control -/
#guard_msgs in
#eval controls
  "\u0646\u0635 \u200F\u0639\u0631\u0628\u064A\u200E \u200C\u200D \u2029\u202F\u2065\u206A"

-- A file that ends inside a character, and one that is not UTF-8, are read too.
#guard (bidiProblems "f" ⟨#[0x61, 0xE2, 0x80]⟩).isEmpty
#guard (bidiProblems "f" ⟨#[0xFF, 0xE2, 0x80, 0xAE]⟩).map (·.place.column) == #[2]

/-- The text from one place to another, as the report gives places: lines and columns from 1, and
columns in characters. -/
def between (text : String) (start stop : Place) : String :=
  let lines := text.splitOn "\n"
  let offset (p : Place) : Nat :=
    ((lines.take (p.line - 1)).map (·.length + 1)).sum + (p.column - 1)
  String.ofList ((text.toList.drop (offset start)).take (offset stop - offset start))

/-- Log where each branch's condition is in the text of a cell's `Encoding.lean`, as the report
gives it: a line for each branch, with its name and the text between its condition's places. -/
def conditions (text : String) : CommandElabM Unit := do
  let (_, facts) ← lintEncoding text
  let lines := facts.branches.map fun b =>
    match b.condition with
    | some (start, stop) => s!"{b.name}: {between text start stop}"
    | none => s!"{b.name}: no condition"
  logInfo m!"{"\n".intercalate lines.toList}"

-- An exception's condition is the body of the `fun` its `applies` is, in parentheses or not, on
-- one line or on several, so that a copy of the cell can negate it there. A column counts
-- characters, so the `λ` before a condition and the `≥` in it count once each. A condition that
-- names a definition has no body to point to, and a branch has no condition.
/--
info: everyone: no condition
apprentice: l.apprentice && l.age ≥ 16
young: l.age < 18 ||
        l.trainee
farm: l.sector == .agriculture
named: no condition
-/
#guard_msgs in
#eval conditions r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 1. -/
def s1 : Cite :=
  { source := "ZZ", provision := "act/1", version := "2020-01-01", language := "en"
    quote := "Every worker is paid half, apprentices a quarter and the young a third." }

/-- Whether a worker is an apprentice. -/
def isApprentice : Date → Local → Bool := fun _ l => l.apprentice

/-- Everyone. -/
def everyone : Branch Local Answer :=
  { name := "everyone", summary := "Everyone.", basis := [s1]
    outcome := fun _ _ => .determined { num := 1, den := 2 } [s1] }

/-- Apprentices of 16 or more. -/
def apprentice : Exception Local Answer :=
  { name := "apprentice", summary := "Apprentices.", basis := [s1]
    applies := λ _ l => l.apprentice && l.age ≥ 16
    outcome := fun _ _ => .determined { num := 1, den := 4 } [s1] }

/-- The young. -/
def young : Exception Local Answer :=
  { name := "young", summary := "The young.", basis := [s1]
    applies := fun _ l =>
      l.age < 18 ||
        l.trainee
    outcome := fun _ _ => .determined { num := 1, den := 3 } [s1] }

/-- Farm workers. -/
def farm : Exception Local Answer :=
  { name := "farm", summary := "Farm workers.", basis := [s1]
    applies := (fun _ l => l.sector == .agriculture)
    outcome := fun _ _ => .determined { num := 1, den := 5 } [s1] }

/-- Apprentices, by a name. -/
def named : Exception Local Answer :=
  { name := "named", summary := "Apprentices, by a name.", basis := [s1]
    applies := isApprentice
    outcome := fun _ _ => .determined { num := 1, den := 4 } [s1] }

end OWL.World.ZZ.Cells.Test
"#

/-- Log the unit of each duration in the text of a cell's `Encoding.lean`, as the report writes
it, in the order written. -/
def units (text : String) : CommandElabM Unit := do
  let (_, facts) ← lintEncoding text
  let lines := facts.amounts.toList.filterMap fun a =>
    match a.amount with
    | .duration count unit => some s!"{count} {(periodJson unit).compress}"
    | _ => none
  logInfo ("\n".intercalate lines)

-- The lint reads a period's constructors from Core, with no list of its own, so a day as the text
-- counts it is read as the others are, written with a leading dot or Core's name, and one named
-- through a definition of the cell's own is not read.
/--
info: 15 {"case":"unqualified-day","per_week":null}
15 {"case":"unqualified-day","per_week":null}
30 {"case":"day","per_week":null}
20 {"case":"working-day","per_week":5}
15 null
-/
#guard_msgs in
#eval units r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 1. -/
def s1 : Cite :=
  { source := "ZZ", provision := "act/1", version := "2020-01-01", language := "en"
    quote := "The President promulgates a law within 15 days. Leave is 30 calendar days, or 20 \
      working days." }

/-- A day as the text counts it, by a name of the cell's own. -/
def counted : Period := .unqualifiedDay

/-- Fifteen days, as the text counts them. -/
def time : Outcome Duration := .determined { count := 15, unit := .unqualifiedDay } [s1]

/-- The same, with Core's name for the unit. -/
def timeNamed : Outcome Duration := .determined { count := 15, unit := Period.unqualifiedDay } [s1]

/-- Thirty calendar days. -/
def leave : Outcome Duration := .determined { count := 30, unit := .day } [s1]

/-- Twenty working days of a five-day week. -/
def working : Outcome Duration := .determined { count := 20, unit := .workingDay 5 } [s1]

/-- Fifteen days, by the cell's own name for the unit. -/
def timeByName : Outcome Duration := .determined { count := 15, unit := counted } [s1]

end OWL.World.ZZ.Cells.Test
"#

/-- Log the problems of rule `literal` that the lint finds in the text of a cell's `Encoding.lean`,
a line each: the line, and the message up to its first colon. -/
def literals (text : String) : CommandElabM Unit := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let result ← lintText libs "OWL/World/ZZ/Cells/Test/Encoding.lean" text .encoding
    `OWL.World.ZZ.Cells.Test {} (fun _ => none) [] []
  let found := result.problems.filter (·.rule == "literal")
  logInfo <| if found.isEmpty then "every literal is written as its form says" else
    "\n".intercalate (found.toList.map fun p => s!"{p.place.line}: {(p.message.splitOn ":")[0]!}")

-- A rate or a time rate per day counts no days, so its `per` is never a day as the text counts
-- it, written with a leading dot or with Core's name. A duration alone counts in such days, the
-- length of a time rate among them, and a rate per calendar day is per `.day`.
/--
info: 16: `per` of a rate is never `.unqualifiedDay`
20: `per` of a rate is never `.unqualifiedDay`
-/
#guard_msgs in
#eval literals r#"
import OWL.World.ZZ.Cells.Test.Local

namespace OWL.World.ZZ.Cells.Test

open OWL

/-- Act 1, section 1. -/
def s1 : Cite :=
  { source := "ZZ", provision := "act/1", version := "2020-01-01", language := "en"
    quote := "A worker earns at least 90.00 a day, works no more than 10 hours in a day, and \
      has 30 days of leave a year." }

/-- A wage per day. -/
def wage : Outcome Rate :=
  .determined { amount := { minor := 9000, currency := "ZZD" }, per := .unqualifiedDay } [s1]

/-- Hours in a day, with Core's name for the period. -/
def hours : Outcome TimeRate :=
  .determined { amount := { count := 10, unit := .hour }, per := Period.unqualifiedDay } [s1]

/-- Thirty days of leave a year, as the text counts them. -/
def leave : Outcome TimeRate :=
  .determined { amount := { count := 30, unit := .unqualifiedDay }, per := .year } [s1]

/-- A wage per calendar day. -/
def daily : Outcome Rate :=
  .determined { amount := { minor := 9000, currency := "ZZD" }, per := .day } [s1]

end OWL.World.ZZ.Cells.Test
"#

/-- Log the problems of the given rules that the lint finds in the text of a file of Core, a topic
or a query, a line each: the line, the rule, and the message up to its first colon. -/
def libraryProblems (rules : List String) (role : Role) (path : String) (text : String) :
    CommandElabM Unit := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let result ← lintText libs path text role `OWL {} (fun _ => none) [] []
  let found := result.problems.filter (rules.contains ·.rule)
  logInfo <| if found.isEmpty then "nothing is refused" else
    "\n".intercalate (found.toList.map fun p =>
      s!"{p.place.line}: [{p.rule}] {(p.message.splitOn ":")[0]!}")

-- Core and the topics may not leave a value out with `sorry`, read a file with `include_str`, run
-- code with `by_elab` or set an option with `set_option … in`, in a definition or in a proof. Every
-- other term is theirs to use, such as the `match` and `let` a cell may not write.
/--
info: 9: [term] `include_str` reads a file while the package builds
12: [term] `by_elab` runs compiled code while the package builds
15: [term] `by_elab` runs compiled code while the package builds
18: [term] `set_option … in` changes how Lean reads and builds the term
21: [term] `sorry` leaves a proof or a value out
-/
#guard_msgs in
#eval libraryProblems ["term"] .library "OWL/Core/Test.lean" r#"
import OWL.Core.Date

/-! A file of Core. -/

namespace OWL

/-- The text of a file beside this one. -/
def text : String := include_str "Test.lean"

/-- A number that elaborator code makes. -/
def made : Nat := by_elab pure (Lean.mkNatLit 1)

/-- A proof that elaborator code makes. -/
theorem madeTrue : True := by exact by_elab pure (Lean.mkConst `True.intro)

/-- A number read with an option of its own. -/
def optioned : Nat := set_option maxRecDepth 100 in 1

/-- A value left out. -/
def missing : Nat := sorry

/-- Terms a cell may not write, which Core may. -/
def kept (n : Nat) : Nat := match n with
  | 0 => 1
  | k + 1 => let m := k; m * 2

end OWL
"#

-- A query is held to the same rules.
/--
info: 9: [term] `include_str` reads a file while the package builds
12: [term] `by_elab` runs compiled code while the package builds
15: [term] `set_option … in` changes how Lean reads and builds the term
-/
#guard_msgs in
#eval libraryProblems ["term"] .query "OWL/Queries/ZZ/Test.lean" r#"
import OWL.Core.Date

/-! A query. -/

namespace OWL.Queries.ZZ.Test

/-- The text of a file beside this one. -/
def text : String := include_str "Test.lean"

/-- A number that elaborator code makes. -/
def made : Nat := by_elab pure (Lean.mkNatLit 1)

/-- A number read with an option of its own. -/
def optioned : Nat := set_option maxRecDepth 100 in 1

end OWL.Queries.ZZ.Test
"#

-- An option set by the command, alone or before `in`, or by the tactic is refused as a command or
-- a tactic: with `doc.verso`, each would have Lean run the code in a doc comment while it builds.
/--
info: 5: [command] `set_option` (set_option) is not allowed in Core or a topic
9: [command] `set_option` (set_option) … in is not allowed
15: [tactic] `set_option` (set_option) is not among the tactics Core, topics and queries use
-/
#guard_msgs in
#eval libraryProblems ["command", "tactic"] .library "OWL/Core/Test.lean" r#"
import OWL.Core.Date

/-! A file of Core. -/
set_option doc.verso true

namespace OWL

set_option doc.verso true in
/-- A doc comment. -/
def plain : Nat := 1

/-- A proof with an option set by a tactic. -/
theorem proved : True := by
  set_option doc.verso true in exact True.intro

end OWL
"#

/-- Log what the lint reads of each proof in the text of a cell's `Cases.lean`: a line for each
case, with its line, its name and the form the report gives its proof, or `none`; then a line for
each problem of rule `proof` or `tactic`, with its line and its message up to the first colon, the
list of the forms a proof may take written `…`. -/
def proofs (text : String) : CommandElabM Unit := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let ns := `OWL.World.ZZ.Cells.Test
  let result ← lintText libs "OWL/World/ZZ/Cells/Test/Cases.lean" text .cases ns {}
    (fun _ => none) [] []
  let facts := factsOf result.definitions (ns ++ `cell) (fun _ => none)
  let cases := facts.cases.toList.map fun c => s!"{c.place.line} {c.name}: {c.proof.getD "none"}"
  let found := result.problems.filter (["proof", "tactic"].contains ·.rule)
  let problems := found.toList.map fun p =>
    s!"{p.place.line}: [{p.rule}] {((p.message.splitOn ":")[0]!).replace proofForms "…"}"
  logInfo m!"{"\n".intercalate (cases ++ problems)}"

-- A case is proved by `and_intros <;> rfl`, `decide` or `decide +kernel`: one step, written as it
-- is, on the line of `by` or below it. The report names each form, and gives no form to any other
-- proof, which the lint refuses: `rfl` alone or as a term, either half of the form changed, the
-- form inside parentheses, or anything before or after it.
/--
info: 8 decided: decide
9 kernelDecided: decide +kernel
10 split: and_intros <;> rfl
11 splitBelow: and_intros <;> rfl
13 alone: none
14 asTerm: none
15 splitDecided: none
16 twice: none
17 thenDecided: none
18 nextLine: none
21 wrapped: none
22 wrappedRfl: none
23 exactRfl: none
24 reducibleRfl: none
25 swapped: none
26 twoSteps: none
27 native: none
13: [tactic] `rfl` (tacticRfl) is not allowed
14: [proof] a case is proved by …
15: [tactic] `and_intros` (tactic_<;>_) is not allowed
16: [tactic] `and_intros` (tactic_<;>_) is not allowed
17: [tactic] a proof is …, and nothing else
18: [tactic] a proof is …, and nothing else
21: [tactic] `(` (paren) is not allowed
22: [tactic] `and_intros` (tactic_<;>_) is not allowed
23: [tactic] `and_intros` (tactic_<;>_) is not allowed
24: [tactic] `and_intros` (tactic_<;>_) is not allowed
25: [tactic] `rfl` (tactic_<;>_) is not allowed
26: [tactic] a proof is …, and nothing else
27: [tactic] `decide` takes no option but `+kernel`
-/
#guard_msgs in
#eval proofs r#"
import OWL.Core

namespace OWL.World.ZZ.Cells.Test

open OWL

theorem decided : 1 ≠ 2 := by decide
theorem kernelDecided : 1 ≠ 2 := by decide +kernel
theorem split : 1 = 1 ∧ 2 = 2 := by and_intros <;> rfl
theorem splitBelow : 1 = 1 ∧ 2 = 2 := by
  and_intros <;> rfl
theorem alone : 1 = 1 := by rfl
theorem asTerm : 1 = 1 := rfl
theorem splitDecided : 1 = 1 ∧ 2 = 2 := by and_intros <;> decide
theorem twice : 1 = 1 := by and_intros <;> rfl <;> rfl
theorem thenDecided : 1 = 1 := by and_intros <;> rfl; decide
theorem nextLine : 1 = 1 := by
  and_intros <;> rfl
  decide
theorem wrapped : 1 = 1 := by (and_intros <;> rfl)
theorem wrappedRfl : 1 = 1 := by and_intros <;> (rfl)
theorem exactRfl : 1 = 1 := by and_intros <;> exact rfl
theorem reducibleRfl : 1 = 1 := by and_intros <;> with_reducible rfl
theorem swapped : 1 = 1 := by rfl <;> and_intros
theorem twoSteps : 1 = 1 := by and_intros; rfl
theorem native : 1 = 1 := by decide +native

end OWL.World.ZZ.Cells.Test
"#

/-- The lines of a `Cases.lean` where the lint refuses `decide` for a case that
`and_intros <;> rfl` proves, in a cell's cases or in a review's. -/
def needless (role : Role) (statements : List String) : CommandElabM Unit := do
  let env ← getEnv
  let libs : Libraries := { grammar := env, names := env, words := {}, libraryWords := {} }
  let ns := `OWL.World.ZZ.Cells.Test
  let cases := statements.zipIdx.map fun (s, i) => s!"theorem t{i} : {s}"
  let text := s!"import OWL.Core\n\nnamespace {ns}\n\nopen OWL\n\n{"\n".intercalate cases}\n\n\
    end {ns}\n"
  let result ← lintText libs "OWL/World/ZZ/Cells/Test/Cases.lean" text role ns {}
    (fun _ => none) [] []
  let shown := result.problems.toList.map fun p =>
    let said := if p.message == needlessDecide then "needless `decide`" else p.message
    s!"{(statements[p.place.line - 7]?).getD "?"}: [{p.rule}] {said}"
  logInfo m!"{"\n".intercalate shown}"

/-- Equalities, alone, in parentheses and joined by `∧`, whatever their sides hold; and values
that Lean reads as "it is true". -/
def equalities : List String :=
  ["1 = 1 := by decide", "1 = 1 := by decide +kernel", "((1 = 1)) := by decide",
   "1 = 1 ∧ 2 = 2 := by decide", "(1 = 1 ∧ 2 = 2) ∧ (3 = 3 ∧ (4 = 4)) := by decide +kernel",
   "(!false) = true := by decide", "(1 != 2) = true := by decide", "(1 == 1) := by decide",
   "(true || false) = true := by decide", "(fun x => x != 2) 1 = true := by decide",
   "true := by decide"]

/-- Statements with a part that `rfl` cannot prove. -/
def others : List String :=
  ["¬ 1 = 2 := by decide", "¬ (1 = 2) := by decide +kernel", "1 ≠ 2 := by decide",
   "1 = 1 ∨ 1 = 2 := by decide", "1 = 1 ∧ 1 ≠ 2 := by decide",
   "1 = 1 ∧ (2 = 2 ∧ (3 = 3 ∨ 3 = 4)) := by decide", "1 = 2 → 1 = 3 := by decide",
   "1 < 2 := by decide", "2 ≥ 1 := by decide", "1 = 1 ∧ 2 = 2 := by and_intros <;> rfl"]

-- `decide` is refused for an equality and for equalities joined by `∧`, in both roles.
/--
info: 1 = 1 := by decide: [proof] needless `decide`
1 = 1 := by decide +kernel: [proof] needless `decide`
((1 = 1)) := by decide: [proof] needless `decide`
1 = 1 ∧ 2 = 2 := by decide: [proof] needless `decide`
(1 = 1 ∧ 2 = 2) ∧ (3 = 3 ∧ (4 = 4)) := by decide +kernel: [proof] needless `decide`
(!false) = true := by decide: [proof] needless `decide`
(1 != 2) = true := by decide: [proof] needless `decide`
(1 == 1) := by decide: [proof] needless `decide`
(true || false) = true := by decide: [proof] needless `decide`
(fun x => x != 2) 1 = true := by decide: [proof] needless `decide`
true := by decide: [proof] needless `decide`
-/
#guard_msgs in
#eval needless .cases equalities

/--
info: 1 = 1 := by decide: [proof] needless `decide`
1 = 1 := by decide +kernel: [proof] needless `decide`
((1 = 1)) := by decide: [proof] needless `decide`
1 = 1 ∧ 2 = 2 := by decide: [proof] needless `decide`
-/
#guard_msgs in
#eval needless .review (equalities.take 4)

-- It passes where a part of the statement is one that `rfl` cannot prove.
/-- info: -/
#guard_msgs in
#eval needless .cases others

/-- info: -/
#guard_msgs in
#eval needless .review others

end OWL.Audit.Lint.Tests
