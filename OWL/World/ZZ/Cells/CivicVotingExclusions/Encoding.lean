import OWL.World.ZZ.Cells.CivicVotingExclusions.Local

/-!
# Zedland's exclusion from voting: the encoding

Section 2 of the Elections Act 2005 gives the vote to every citizen of 18, naming no group left
out: the headline is universal suffrage. Section 3 of the same Act takes it from two groups: a
person serving a sentence of imprisonment of more than one year, and a citizen who has lived
abroad for more than fifteen years. Nothing else on the checklist was found. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- Elections Act 2005, section 2: the headline. -/
def s2 : Cite :=
  { source := "ZZ", provision := "elections-act/2", version := "2005-07-01", language := "en"
    quote := "A citizen who has reached the age of 18 on the day of the vote may vote in elections \
      to the Assembly and for President." }

/-- Elections Act 2005, section 3, first sentence: prisoners. -/
def s3prison : Cite :=
  { source := "ZZ", provision := "elections-act/3", version := "2005-07-01", language := "en"
    quote := "A person serving a sentence of imprisonment of more than 1 year may not vote." }

/-- Elections Act 2005, section 3, second sentence: citizens abroad. -/
def s3abroad : Cite :=
  { source := "ZZ", provision := "elections-act/3", version := "2005-07-01", language := "en"
    quote := "A citizen who has lived abroad for more than 15 years may not vote." }

/-- Every kind on the checklist, found or searched for. -/
def conditions : Kind → Accounted
  | .prisoners => .found .narrows [s3prison]
  | .convicted =>
    .searched ["laws.zz.example, constitution and acts in force: conviction, convicted, offence"]
  | .underGuardianship =>
    .searched
      ["laws.zz.example, constitution and acts in force: guardianship, guardian, legal capacity"]
  | .abroad => .found .narrows [s3abroad]
  | .military =>
    .searched ["laws.zz.example, constitution and acts in force: armed forces, soldier, military"]
  | .police => .searched ["laws.zz.example, constitution and acts in force: police, officer"]
  | .naturalised =>
    .searched ["laws.zz.example, constitution and acts in force: naturalised, naturalisation"]
  | .clergy =>
    .searched ["laws.zz.example, constitution and acts in force: minister of religion, clergy"]
  | .illiterate =>
    .searched ["laws.zz.example, constitution and acts in force: read, write, literacy"]

/-- Who is left out once section 3 is applied: prisoners serving more than a year, and citizens
abroad for more than fifteen years. -/
def excluded : Excluded :=
  { groups :=
      [{ group := .prisoners
         condition :=
           .determined (.beyond { count := 1, unit := .year } .moreThan) [s3prison] },
        { group := .abroad
          condition :=
            .determined (.beyond { count := 15, unit := .year } .moreThan) [s3abroad] }] }

/-- Since the Elections Act came into force. -/
def sinceElectionsAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 7, day := 1 } }
    general :=
      { name := "citizen-of-age"
        summary := "Any citizen of 18."
        basis := [s2, s3prison, s3abroad]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .universal [s2]
              conditions := conditions
              effective := .determined excluded [s2, s3prison, s3abroad] }
            [s2, s3prison, s3abroad] } }

/-- Zedland's voting-exclusions cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2005, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceElectionsAct] }

end OWL.World.ZZ.Cells.CivicVotingExclusions
