import OWL.Topics.Civic.Citizenship.Dual.V1

/-!
# Spain's dual citizenship: local facts

The facts that put a question in a class to which a wording of the Civil Code or the Constitution
gives a different answer: the country of the other nationality, the day asked, the citizen who
acquires another nationality, the foreign national who is naturalised, and the person with two
nationalities from birth. Each fact is true when the question puts its person or case in the class,
and every one is false for the standard question.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the other nationality is that of a country the wording of the Civil Code in force on
  the day lists: from 29 December 1978, an Ibero-American country or the Philippines; from 19
  August 1982, an Ibero-American country, Andorra, the Philippines, Equatorial Guinea or Portugal.
  A country with a treaty of dual nationality that the list does not name is not listed. -/
  listed : Bool
  /-- Whether Spain has a treaty of dual nationality with the country of the other nationality,
  in force on the day, whether or not the Code lists the country. -/
  treaty : Bool
  /-- Whether the country of the other nationality is one of those that have had or have a
  particular link with Spain, in the words of article 11.3 of the Constitution, which the Code does
  not list on the day and with which Spain has no treaty of dual nationality. -/
  linked : Bool
  /-- Whether Spain is at war on the day asked. -/
  war : Bool
  /-- Whether the citizen who acquires the other nationality is under eighteen and not
  emancipated. -/
  minor : Bool
  /-- Whether that citizen is under eighteen and emancipated. -/
  emancipated : Bool
  /-- Whether that citizen lives in Spain when acquiring the other nationality. -/
  home : Bool
  /-- Whether that citizen lives abroad, but had not lived outside Spain for the three years
  immediately before acquiring the other nationality. -/
  recent : Bool
  /-- Whether that citizen is a man subject to military service in its active period, without the
  Government's dispensation. -/
  conscript : Bool
  /-- Whether that citizen, having lived outside Spain for the three years before, acquired the
  other nationality by reason of emigration. -/
  emigrant : Bool
  /-- Whether that citizen is a Spaniard not of origin, who acquired the Spanish nationality after
  birth. -/
  derived : Bool
  /-- Whether the foreign national who is naturalised is under fourteen, or not able to make a
  declaration by themselves. -/
  young : Bool
  /-- Whether that foreign national is a Sephardic person originating from Spain. -/
  sephardic : Bool
  /-- Whether that foreign national is a child under the parental authority of one naturalised, to
  whom the nationality so obtained extends. -/
  extended : Bool
  /-- Whether the person with two nationalities from birth, emancipated and living abroad, uses
  only the foreign nationality they held before emancipation. -/
  exclusive : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipDual
