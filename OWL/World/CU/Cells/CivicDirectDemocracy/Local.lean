import OWL.Topics.Civic.DirectDemocracy.V1

/-!
# Cuba's direct democracy: local facts

Article 227 of the Constitution of 2019 asks more voters for a proposal to reform the Constitution
than article 164 asks for a bill. From 16 January 2020 article 248.2 of Ley 131/2019 does not let a
request of reform that was rejected be taken up again, and its article 236 has the Assembly cease in
its functions during the exceptional and disaster situations.
-/

namespace OWL.World.CU.Cells.CivicDirectDemocracy

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the voters propose a reform of the Constitution, under article 227 f) of the
  Constitution, and not a law. -/
  reform : Bool
  /-- Whether the Assembly already rejected the request of reform, or one with similar aims, in the
  terms of article 248.2 of Ley 131/2019. -/
  rejectedBefore : Bool
  /-- Whether the voters act during an exceptional situation or a disaster situation, in the terms
  of articles 218, 222 and 223 of the Constitution and, from 16 January 2020, of article 236 of Ley
  131/2019. -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicDirectDemocracy
