import OWL.Topics.Mobility.DigitalNomadVisa.V1
import OWL.Topics.Labor.MinimumWage.V1

/-!
# Zedland's remote work permit: what the rule turns on

How long the applicant has worked remotely, whether their income meets the minimum, and the
minimum wage, which Zedland's minimum-wage cell answers. The law is invented.
-/

namespace OWL.World.ZZ.Cells.MobilityDigitalNomadVisa

open OWL

/-- What this jurisdiction's rule turns on. -/
structure Local where
  /-- The months the applicant has worked for employers or clients outside Zedland. -/
  monthsRemote : Nat
  /-- Whether the applicant's monthly income meets the minimum. -/
  meetsIncome : Bool
  /-- The hourly minimum wage of a worker aged 21, from Zedland's minimum-wage cell. -/
  minimumWage : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.MobilityDigitalNomadVisa
