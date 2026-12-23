import OWL.Topics.Civic.Candidacy.Independent.V1

/-!
# Spain's independent candidacy: local facts

Three cases in which a citizen who belongs to no party is not put forward as the standard one is:
in an election held again after a judgment annulled it, by a group of voters that continues a party
declared illegal, and by one whose signatures for the last general election serve again.
-/

namespace OWL.World.ES.Cells.CivicCandidacyIndependent

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the election is one held again in a district after a final judgment annulled it, as
  article 29 of the Real Decreto-ley 20/1977 says. -/
  annulled : Bool
  /-- Whether the group of voters that puts the candidate forward in fact continues a party
  declared illegal and dissolved, or suspended, as article 44.4 of the electoral law says. -/
  continuesParty : Bool
  /-- Whether the election is one called under article 99.5 of the Constitution, because the
  Congreso invested no President, and the group presented valid signatures above the number
  required for the last general election. -/
  signedBefore : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCandidacyIndependent
