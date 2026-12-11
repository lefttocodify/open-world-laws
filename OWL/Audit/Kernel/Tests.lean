import OWL.Audit.Kernel

/-!
# Tests of where the kernel replay reads modules from

`#guard_msgs` checks the search path that the replay and the axiom audit set.
-/

namespace OWL.Audit.Kernel.Tests

open Lean System

-- The replay and the axiom audit look modules up in the toolchain's folder of Lean's own compiled
-- files first, then in the build's, and in no folder that `LEAN_PATH` names.
/-- info: the toolchain's folder, then the build's, and nothing else -/
#guard_msgs in
#eval show IO Unit from do
  let saved ← searchPathRef.get
  let toolchain ← useSearchPath
  let searchPath ← searchPathRef.get
  searchPathRef.set saved
  let expected := [← getLibDir (← findSysroot), (← IO.currentDir) / buildFolder]
  if toolchain == (← getLibDir (← findSysroot)) && searchPath == expected then
    IO.println "the toolchain's folder, then the build's, and nothing else"
  else
    IO.println s!"{searchPath}"

end OWL.Audit.Kernel.Tests
