import OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-!
# Cuba's electoral system: local facts

The texts treat apart a deputy's seat that the voters' election leaves unfilled, or that falls
vacant during the mandate: the Consejo de Estado may then have the municipal delegates elect the
deputy.
-/

namespace OWL.World.CU.Cells.GovElectionsElectoralSystem

/-- The seats asked about, by how they come to be filled. -/
inductive Filling where
  /-- Seats that the voters fill, at the general election or at new elections. -/
  | voters
  /-- A seat that the voters' election has left unfilled, before the Consejo de Estado has chosen
  what follows. -/
  | undecided
  /-- A seat that the voters' election has left unfilled, and that the Consejo de Estado has given
  the municipal assembly or its delegates to fill. -/
  | collegeAfterVote
  /-- A seat that has fallen vacant during the mandate, and that the Consejo de Estado has given
  the municipal assembly or its delegates to fill. -/
  | collegeInMandate
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How the seats asked about come to be filled. The standard question asks about those that the
  voters fill at a general election. -/
  filling : Filling
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovElectionsElectoralSystem
