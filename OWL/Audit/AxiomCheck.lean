import Lean
import OWL.Core
import OWL.Topics.Gov.Constitution.Amendment.V1
import OWL.Topics.Gov.HeadOfState.TermLimit.V1
import OWL.Topics.Gov.Office.EligibilityAge.V1
import OWL.Topics.Gov.Parties.Pluralism.V1
import OWL.Topics.Labor.MinimumWage.V1
import OWL.World.ZZ.Interactions
import OWL.World.ZZ.Cells.GovConstitutionAmendment.Cases
import OWL.World.ZZ.Cells.GovHeadOfStateTermLimit.Cases
import OWL.World.ZZ.Cells.GovOfficeEligibilityAge.Cases
import OWL.World.ZZ.Cells.GovPartiesPluralism.Cases
import OWL.World.ZZ.Cells.LaborMinimumWage.Cases
import OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Cases
import OWL.Queries.ZZ.MinimumWage

/-!
# The axiom check

Every declaration in the package may rest on Lean's three standard axioms, `propext`,
`Classical.choice` and `Quot.sound`, and on nothing else. A declaration that rests on any other,
such as the axiom behind an unfinished proof, the one that trusts compiled code, or one a file
declares itself, fails the build.

`#check_axioms OWL` walks every declaration whose name starts with `OWL`, except this library's
own under `OWL.Audit`, collects the axioms each depends on, and logs an error for each declaration
that depends on another. It prints the axioms of every theorem with a doc comment, which every
case has, so the build log shows what each case rests on; theorems Lean generates are checked but
not printed.

This module imports every module whose declarations it checks. Until the registry of cells is
generated, each library's modules are imported here as they arrive.

The audit imports Lean's meta-programming library; Core, Topics and cells never do.
-/

open Lean Elab Command

namespace OWL.Audit

/-- The axioms a declaration may depend on. -/
def allowedAxioms : List Name :=
  [``propext, ``Classical.choice, ``Quot.sound]

/-- The declarations to check: every one under the namespace `pfx`, except internal ones and
the audit's own. -/
def declarationsUnder (env : Environment) (pfx : Name) : Array Name := Id.run do
  let mut names : Array Name := #[]
  for (n, _) in env.constants.toList do
    if pfx.isPrefixOf n && !(`OWL.Audit).isPrefixOf n && !n.isInternal then
      names := names.push n
  return names.qsort (fun a b => a.toString < b.toString)

/-- `#check_axioms N` fails if a declaration under the namespace `N` depends on an axiom other
than the three allowed, and prints the axioms of every documented theorem under it. -/
elab "#check_axioms " ns:ident : command => do
  let env ← getEnv
  let names := declarationsUnder env ns.getId
  let mut bad : Nat := 0
  let mut theorems : Nat := 0
  for n in names do
    let axioms ← liftCoreM <| Lean.collectAxioms n
    let others := axioms.filter (fun a => !allowedAxioms.contains a)
    if !others.isEmpty then
      bad := bad + 1
      logError m!"{n} depends on {others.toList}, which is not allowed"
    else if (env.find? n).any (fun c => c matches .thmInfo _) then
      if (← findDocString? env n).isSome then
        theorems := theorems + 1
        logInfo m!"{n}: {axioms.toList}"
  if bad == 0 then
    logInfo m!"{names.size} declarations checked, {theorems} documented theorems among them; \
      none depends on an axiom outside {allowedAxioms}"

end OWL.Audit

#check_axioms OWL
