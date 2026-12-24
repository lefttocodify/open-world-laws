import OWL.Topics.Mobility.DigitalNomadVisa.V1

/-!
# Cuba's remote work visa: local facts

Nothing beyond the standard question: Cuba sets up no visa or permit for remote work, whoever asks.
-/

namespace OWL.World.CU.Cells.MobilityDigitalNomadVisa

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.MobilityDigitalNomadVisa
