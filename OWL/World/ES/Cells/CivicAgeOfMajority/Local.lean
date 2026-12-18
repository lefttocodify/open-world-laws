import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Spain's age of majority: local facts

Whose law sets the age, and the classes that law treats differently. Article 9.1 of the Civil Code
makes the law of a person's nationality govern their capacity, and keeps the majority they reached
under the personal law they had before. Article 9.9 settles which nationality counts for a person
with two, and article 9.10 gives the law of the habitual residence to a person with none. For a
Spaniard the «vecindad civil» decides whether the common civil law or a foral or special one
applies (articles 14.1 and 16.1). Under the common civil law, a person who reaches eighteen under
another's guard, or from 3 September 2021 with a measure of support, is a class of their own.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

/-- Whose law sets the person's age of majority, and the class of it that they are in. A person in
more than one class is in the first of these that holds: `changed`; then the class their
nationality and «vecindad civil» give, `foreigner`, `several`, `stateless`, `dual` or `foral`;
then `ward`. -/
inductive Standing where
  /-- A Spaniard under the common civil law, in none of the classes below: the standard person. -/
  | common
  /-- A Spaniard whose «vecindad civil» puts them under a foral or special civil law. -/
  | foral
  /-- A person who is not a Spaniard, with one nationality. -/
  | foreigner
  /-- A Spaniard with another nationality as well, in a case of dual nationality that Spanish law
  provides for. A Spaniard whose other nationality neither Spanish law nor a treaty provides for
  is `common` or `foral`: article 9.9 makes the Spanish one prevail. -/
  | dual
  /-- A person with two nationalities or more, none of them Spanish. -/
  | several
  /-- A person with no nationality, or with one that is undetermined. -/
  | stateless
  /-- A person who came of age under the personal law they had before the one they have now. -/
  | changed
  /-- A Spaniard under the common civil law who reaches eighteen under another's guard: until 14
  November 1983, in a state other than minority that the Code makes a restriction of legal
  personality, such as insanity, prodigality or civil interdiction; from 15 November 1983 to 2
  September 2021, incapacitated or declared a prodigal by a court before they came of age; and
  from 3 September 2021, with a measure of support for the exercise of their legal capacity. -/
  | ward
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whose law sets the person's age of majority, and the class of it that they are in. -/
  standing : Standing
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicAgeOfMajority
