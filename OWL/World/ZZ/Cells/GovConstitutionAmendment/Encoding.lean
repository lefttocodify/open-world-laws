import OWL.World.ZZ.Cells.GovConstitutionAmendment.Local

/-!
# Zedland's constitutional amendment: the encoding

Article 91 of the constitution adopts an amendment when at least two thirds of all members of the
Assembly vote for it; the English and French texts are both authentic. Article 92 adds a
referendum for an amendment to Part 1, passed by more than half of the votes cast. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- Constitution, article 91, in English. -/
def a91 : Cite :=
  { source := "ZZ", provision := "constitution/91", version := "2001-01-01", language := "en"
    quote := "An amendment is adopted when at least two thirds of all members of the Assembly \
      vote for it." }

/-- Constitution, article 91, in French; equally authentic. -/
def a91fr : Cite :=
  { source := "ZZ", provision := "constitution/91", version := "2001-01-01", language := "fr"
    quote := "Une modification est adoptée lorsque deux tiers au moins de tous les membres de \
      l’Assemblée votent en sa faveur." }

/-- Constitution, article 92: Part 1. -/
def a92 : Cite :=
  { source := "ZZ", provision := "constitution/92", version := "2001-01-01", language := "en"
    quote := "An amendment to Part 1 must also be approved in a referendum by more than half of \
      the votes cast." }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- More than half of the votes cast. -/
def moreThanHalfOfVotesCast : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- The Assembly's vote. -/
def assemblyVote : Step :=
  .vote .legislature [twoThirdsOfAllMembers]

/-- The referendum. -/
def referendum : Step :=
  .vote .electorate [moreThanHalfOfVotesCast]

/-- An amendment to Part 1 also needs a referendum. -/
def partOne : Exception Local Answer :=
  { name := "part-one"
    summary := "The amendment changes Part 1 of the constitution."
    basis := [a91, a92]
    applies := fun _ l => l.partOne
    outcome := fun _ _ => .determined { steps := [assemblyVote, referendum] } [a91, a92] }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "assembly-vote"
        summary := "An amendment to any part but Part 1."
        basis := [a91, a91fr]
        outcome := fun _ _ => .determined { steps := [assemblyVote] } [a91, a91fr] }
    exceptions := [partOne] }

/-- Zedland's constitutional-amendment cell. The standard amendment does not change Part 1. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { partOne := false }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovConstitutionAmendment
