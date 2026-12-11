import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Spain's age of majority: local facts

Whose civil law sets the age. Article 9.1 of the Civil Code makes the law of a person's
nationality govern their capacity, and for a Spaniard the «vecindad civil» decides whether the
common civil law or a foral or special one applies (articles 14.1 and 16.1).
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

/-- Whose civil law the person is under. -/
inductive Standing where
  /-- A Spaniard under the common civil law: the standard person. -/
  | common
  /-- A Spaniard whose «vecindad civil» puts them under a foral or special civil law. -/
  | foral
  /-- A person who is not a Spaniard. -/
  | foreigner
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whose civil law the person is under. -/
  standing : Standing
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicAgeOfMajority
