import Lean
import OWL.Audit.Modules

/-!
# The score of a file of cases

`owl-audit score <file> [--json]` runs the cases in a file of cases, such as a review's
`Cases.lean`, against the cell they evaluate, and says of each whether it holds. Of each that does
not, it says which part of the statement fails and what the cell answers there. A build stops at a
case that fails and reports it as one of Lean's errors; the score runs every case, and shows each
failure with the cell's answer beside the answer the case expects.

It reads the file as Lean's own frontend reads it. The modules its header imports are loaded from
the package's build, which must hold them, so the cell is built first, with `lake build`. Then each
command is elaborated in turn, with the proof the file gives, and a theorem that logs no error
holds. Of one that logs an error, each part of the statement is evaluated with `#eval decide`: the
parts are the sides of `∧`, taken apart until none is left. For each part that is false and is an
equation, its left side, which a case writes as what the cell answers, is evaluated with `#eval`
and shown beside its right side as the case wrote it. When no part is false, as when `decide` gives
up on a statement that holds, Lean's error is shown as it is.

Evaluating runs the cell's code in this process, as `#eval` runs it in an editor, so the score is a
command for a reader's own checkout. CI never runs it: it builds a review's cases, and takes the
build's result.

It prints a line for each case, and under each that fails what fails, or with `--json` one JSON
object. It exits with 0 when every case holds, 1 when one does not, and 2 when it could not run.
-/

namespace OWL.Audit.Score

open Lean Elab Frontend

/-- A part of a case's statement that does not hold. -/
structure Failure where
  /-- The part, as the case writes it. -/
  part : String
  /-- Its right side, as the case writes it, when it is an equation. -/
  expected : Option String := none
  /-- What its left side evaluates to, when it is an equation. -/
  answered : Option String := none

/-- What the score found for one case. -/
structure CaseScore where
  /-- The theorem's name, as the file declares it. -/
  name : String
  /-- The line the theorem starts on. -/
  line : Nat
  /-- What the theorem states, as the case writes it. -/
  statement : String
  /-- Whether Lean accepts the theorem. -/
  holds : Bool
  /-- The parts of the statement that are false. -/
  failures : Array Failure := #[]
  /-- Lean's errors, for a case that does not hold with no part found false. -/
  errors : Array String := #[]

/-- Text on one line: each run of white space one space, with none at either end. -/
def oneLine (text : String) : String :=
  " ".intercalate ((text.split Char.isWhitespace).toList.map (·.toString)
    |>.filter (!·.isEmpty))

/-- The text of a piece of syntax, as the file writes it, on one line. -/
def written (stx : Syntax) : String :=
  oneLine (stx.reprint.getD "")

/-- The parts of a statement: the sides of `∧`, inside parentheses too, taken apart until none is
left. -/
partial def parts (stx : Syntax) : Array Syntax :=
  if stx.getKind == ``Lean.Parser.Term.paren then parts stx[1]
  else if stx.getKind == `«term_∧_» then parts stx[0] ++ parts stx[2]
  else #[stx]

/-- The two sides of an equation, `a = b`. -/
def sides? (stx : Syntax) : Option (Syntax × Syntax) :=
  if stx.getKind == `«term_=_» then some (stx[0], stx[2]) else none

/-- The name and statement of a theorem command, or `none` for any other command. -/
def theoremOf (cmd : Syntax) : Option (String × Syntax) :=
  if cmd.getKind == ``Lean.Parser.Command.declaration &&
      cmd[1].getKind == ``Lean.Parser.Command.theorem then
    some (cmd[1][1][0].getId.toString, cmd[1][2][1][1])
  else none

/-- Every message in a log, those Lean has marked reported too, oldest first. -/
def allMessages (log : MessageLog) : Array Message :=
  log.reportedPlusUnreported.toArray

/-- Run a step of the frontend with an empty log, and return the messages it logs. The log is left
as it was before the step. -/
def logging {α : Type} (step : FrontendM α) : FrontendM (α × Array Message) := do
  let saved := (← getCommandState).messages
  setMessages {}
  let result ← step
  let found := allMessages (← getCommandState).messages
  setMessages saved
  return (result, found)

/-- Elaborate `#eval` of a term, or of `decide` of it, where the file has got to, and return what
it prints, or Lean's error. -/
def evaluate (term : Syntax) (decided : Bool) : FrontendM (Except String String) := do
  let ((), found) ← logging <| runCommandElabM do
    let t : Term := ⟨term⟩
    let cmd ← if decided then `(command| #eval decide ($t)) else `(command| #eval $t)
    Command.elabCommandTopLevel cmd
  if let some error := found.find? (·.severity == .error) then
    return .error (oneLine (← error.data.toString))
  let texts ← found.mapM (·.data.toString)
  return .ok (oneLine (" ".intercalate texts.toList))

/-- Find what fails in a case that Lean did not accept. -/
def failuresOf (statement : Syntax) : FrontendM (Array Failure) := do
  let mut failures := #[]
  for part in parts statement do
    let .ok decided ← evaluate part true | continue
    if decided == "true" then continue
    match sides? part with
    | some (left, right) =>
      let answered ← match ← evaluate left false with
        | .ok value => pure value
        | .error why => pure s!"(not evaluated: {why})"
      failures := failures.push
        { part := written part, expected := some (written right), answered := some answered }
    | none => failures := failures.push { part := written part }
  return failures

/-- Elaborate the rest of the file, command by command, and score each theorem. -/
partial def scoreRest (found : Array CaseScore) : FrontendM (Array CaseScore) := do
  let (done, logged) ← logging processCommand
  let mut found := found
  if let some cmd := (← get).commands.back? then
    if let some (name, statement) := theoremOf cmd then
      let errors := logged.filter (·.severity == .error)
      let fileMap := (← getInputContext).fileMap
      let line := (cmd.getPos?.map (fileMap.toPosition · |>.line)).getD 0
      let text := written statement
      if errors.isEmpty then
        found := found.push { name, line, statement := text, holds := true }
      else
        let failures ← failuresOf statement
        let errors ← if failures.isEmpty then errors.mapM (oneLine <$> ·.data.toString)
          else pure #[]
        found := found.push { name, line, statement := text, holds := false, failures, errors }
  if done then return found else scoreRest found

/-- The options the package builds with, from `lakefile.toml`: every variable is bound where it can
be seen. -/
def packageOptions : Options :=
  ({} : Options).setBool `autoImplicit false |>.setBool `relaxedAutoImplicit false

/-- Score a file of cases, or say why its imports could not be loaded. -/
unsafe def scoreFileUnsafe (path : String) : IO (Except String (Array CaseScore)) := do
  let input ← IO.FS.readFile path
  discard useSearchPath
  enableInitializersExecution
  let inputCtx := Parser.mkInputContext input path
  let (header, parserState, messages) ← Parser.parseHeader inputCtx
  let (env, messages) ← processHeader header packageOptions messages inputCtx (trustLevel := 1024)
  if messages.hasErrors then
    let texts ← (allMessages messages).filter (·.severity == .error) |>.mapM (·.data.toString)
    return .error (oneLine (" ".intercalate texts.toList))
  let commandState := Command.mkState env messages packageOptions
  let (found, _) ← (scoreRest #[]).run { inputCtx } |>.run
    { commandState, parserState, cmdPos := parserState.pos }
  return .ok found

/-- Score a file of cases, or say why its imports could not be loaded. -/
@[implemented_by scoreFileUnsafe]
opaque scoreFile (path : String) : IO (Except String (Array CaseScore))

/-- A failure as JSON. -/
def Failure.json (f : Failure) : Json :=
  Json.mkObj [("part", f.part), ("expected", toJson f.expected), ("answered", toJson f.answered)]

/-- A case's score as JSON. -/
def CaseScore.json (c : CaseScore) : Json :=
  Json.mkObj [("name", c.name), ("line", c.line), ("statement", c.statement), ("holds", c.holds),
    ("failures", Json.arr (c.failures.map Failure.json)), ("errors", toJson c.errors)]

/-- The lines that show a case's score. -/
def CaseScore.lines (c : CaseScore) : Array String := Id.run do
  if c.holds then return #[s!"holds  {c.name}"]
  let mut lines := #[s!"FAILS  {c.name}, line {c.line}"]
  for f in c.failures do
    match f.expected, f.answered with
    | some expected, some answered =>
      lines := lines ++ #[s!"       {f.part}", s!"         the cell answers: {answered}",
        s!"         the case expects: {expected}"]
    | _, _ => lines := lines.push s!"       false: {f.part}"
  for e in c.errors do
    lines := lines.push s!"       Lean did not accept it: {e}"
  return lines

/-- Run `owl-audit score` with the arguments after its name, and return the exit status. -/
def runScore (args : List String) : IO UInt32 := do
  let (json, paths) := (args.contains "--json", args.filter (· != "--json"))
  let [path] := paths | do
    IO.eprintln "usage: owl-audit score FILE [--json]"
    return 2
  unless ← System.FilePath.pathExists path do
    IO.eprintln s!"owl-audit score: there is no file {path}"
    return 2
  match ← scoreFile path with
  | .error why =>
    IO.eprintln s!"owl-audit score: the imports of {path} could not be loaded; build the cell \
      first, with lake build: {why}"
    return 2
  | .ok found =>
    let failed := found.filter (!·.holds) |>.size
    if json then
      let cases := Json.arr (found.map CaseScore.json)
      IO.println (Json.mkObj [("file", path), ("cases", cases)]).pretty
    else
      IO.println s!"score: {path}"
      for c in found do
        for line in c.lines do IO.println line
      let noun := if found.size == 1 then "case" else "cases"
      IO.println s!"{found.size} {noun}: {found.size - failed} hold, {failed} fail"
    return if failed == 0 then 0 else 1

end OWL.Audit.Score
