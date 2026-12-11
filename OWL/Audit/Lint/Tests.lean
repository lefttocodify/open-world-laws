import OWL.Audit.Lint
import OWL.Core

/-!
# Tests of what the lint reads

Each test lints the text of a cell's `Encoding.lean`, written out below, with the syntax and names
this module imports, and logs what the lint finds that bears on the test: the figures the report
gives each determined answer, which the number check looks for in the answer's quotes, or the
definitions whose delegated answer's target it rejects. `#guard_msgs` compares it with what is
written above the test, so the build fails when the lint reads otherwise.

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

end OWL.Audit.Lint.Tests
