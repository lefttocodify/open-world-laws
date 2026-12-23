import OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-!
# Spain's supreme audit body: local facts

There is one Tribunal de Cuentas. The standard question is a President elected for a whole
period. From 27 April 1988 article 21.4 of Law 7/1988 has a President elected on a vacancy, or for
a period that the renewal of the whole Tribunal cuts short, serve only what is left; and the
second transitional provision of the Organic Law 2/1982 ends the time in office of the President
in office on 10 June 1982 on the day the Consejeros' appointments are published.
-/

namespace OWL.World.ES.Cells.GovOversightSupremeAudit

/-- Which President the question is about. -/
inductive Holder where
  /-- A President elected for a whole period. -/
  | whole
  /-- A President elected on a vacancy, or for a period that the renewal of the whole Tribunal
  cuts short. -/
  | remainder
  /-- The President in office on 10 June 1982, under the earlier law on the Tribunal. -/
  | incumbent
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Which President: one elected for a whole period, one elected for what is left, or the one
  in office on 10 June 1982. -/
  holder : Holder
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovOversightSupremeAudit
