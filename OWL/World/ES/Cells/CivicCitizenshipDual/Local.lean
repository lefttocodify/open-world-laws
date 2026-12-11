import OWL.Topics.Civic.Citizenship.Dual.V1

/-!
# Spain's dual citizenship: local facts

Whether the other country is one the Civil Code lists. It is false for the standard question,
whose other country is in no list.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the other nationality is that of a country the wording of the Civil Code in force on
  the day lists: from 29 December 1978, an Ibero-American country or the Philippines; from 19
  August 1982, an Ibero-American country, Andorra, the Philippines, Equatorial Guinea or Portugal.
  A country with a treaty of dual nationality that the list does not name is not listed. -/
  listed : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipDual
