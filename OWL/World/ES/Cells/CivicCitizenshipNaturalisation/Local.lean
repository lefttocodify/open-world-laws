import OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-!
# Spain's residence for naturalisation: local facts

Every class of person to which a wording of the Civil Code gives a period of residence other than
the standard one, each on a fact of its own, false for the standard applicant. A fact that only a
later wording names, such as `grandchild` or `curatorship`, gives its class nothing in the versions
before it.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipNaturalisation

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the applicant is married to a Spanish citizen and not separated, legally or in fact.
  -/
  spouse : Bool
  /-- Whether the applicant has obtained refugee status. -/
  refugee : Bool
  /-- Whether the applicant was born in Spain. -/
  bornHere : Bool
  /-- Whether the applicant is a national of origin of an Ibero-American country or of the
  Philippines. -/
  iberoamerican : Bool
  /-- Whether the applicant is a national of origin of Andorra, Equatorial Guinea or Portugal. -/
  listed : Bool
  /-- Whether the applicant is Sephardic. -/
  sephardic : Bool
  /-- Whether the applicant has rendered «señalados servicios», by any activity or work, that
  favoured Spanish interests «de modo notable», in the words of article 20 as worded in 1975. -/
  merit : Bool
  /-- Whether the applicant is a foreign national adopted by Spaniards while a minor. -/
  adopted : Bool
  /-- Whether the applicant was born outside Spain to a father or mother who was originally
  Spanish. -/
  descent : Bool
  /-- Whether the applicant was born outside Spain and a grandfather or grandmother of theirs was
  originally Spanish. -/
  grandchild : Bool
  /-- Whether the applicant had a right to opt for Spanish nationality and did not exercise it in
  time. -/
  lapsed : Bool
  /-- Whether the applicant was legally under the «tutela», «guarda» or «acogimiento» of a Spanish
  citizen or institution for two consecutive years. -/
  ward : Bool
  /-- Whether the applicant was legally under the «curatela con facultades de representación
  plena» of a Spanish citizen or institution for two consecutive years. -/
  curatorship : Bool
  /-- Whether the applicant is the widow or widower of a Spanish citizen, and the spouses were not
  separated, legally or in fact, at the death. -/
  widowed : Bool
  /-- Whether the applicant married a Spanish citizen and is neither `spouse` nor `widowed`: the
  spouses are separated, legally or in fact, or the marriage was dissolved by divorce, or by a
  death after such a separation. -/
  separated : Bool
  /-- Whether the applicant married a Spanish citizen and the marriage was declared null. -/
  annulled : Bool
  /-- Whether the applicant has obtained asylum («asilo») in Spain without refugee status. -/
  asylum : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
