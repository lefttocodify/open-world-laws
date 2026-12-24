import OWL.Topics.Gov.Constitution.Amendment.V1

/-!
# Cuba's constitutional amendment: local facts

Article 228 of the Constitution of 2019 has the voters ratify a reform of the matters it names, and
article 229 lets two pronouncements of the Constitution never be reformed. Articles 222 and 223
leave the effects of the exceptional and disaster situations to the law. Until 15 January 2020
article 80 of the Assembly's rules of 1996 has a list of its own of the reforms that need a
referendum, and says how its majority is counted. From 16 January 2020 article 236.2 of Ley 131/2019
stops the constituent power while one of those situations lasts, and article 248.2 does not let a
request of reform that was rejected be taken up again.
-/

namespace OWL.World.CU.Cells.GovConstitutionAmendment

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the reform refers to a matter that article 228 names: the make-up and functions of the
  Asamblea Nacional del Poder Popular or of the Consejo de Estado; the powers or the period of
  office of the President of the Republic; or the rights, duties and guarantees that the
  Constitution enshrines. -/
  referendumMatter : Bool
  /-- Whether the reform touches a pronouncement that article 229 lets no one reform: that the
  socialist system set in article 4 is irrevocable, or the ban on negotiating in the circumstances
  of article 16 a). -/
  unamendable : Bool
  /-- Whether the reform would be adopted during an exceptional situation or a disaster situation,
  in the terms of articles 222 and 223 of the Constitution and, from 16 January 2020, of article
  236 of Ley 131/2019. -/
  exceptional : Bool
  /-- Whether the Assembly already rejected the request of reform, or one with similar aims, in the
  terms of article 248.2 of Ley 131/2019. -/
  rejectedBefore : Bool
  /-- Whether the reform is total, or refers to a matter that article 80 of the Reglamento de la
  Asamblea Nacional of 1996 names: the make-up and powers of the Asamblea Nacional or of its Consejo
  de Estado, or rights and duties that the Constitution enshrines. That article does not name the
  powers or the period of office of the President of the Republic, or the guarantees. It counts
  until 15 January 2020, the last day of those rules; from the next day no rule turns on it. -/
  rulesOf1996 : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovConstitutionAmendment
