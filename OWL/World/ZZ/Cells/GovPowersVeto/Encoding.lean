import OWL.World.ZZ.Cells.GovPowersVeto.Local

/-!
# Zedland's President's veto: the encoding

Article 38 of the constitution has the President promulgate each law that the Assembly passes, or
return it to the Assembly once, with reasons, within the time that the conventions of the
Constitution allow. A law that the Assembly passes again by a majority of all members is
promulgated. The time rests on convention, which the project does not encode. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- Constitution, article 38: promulgation or return. -/
def a38 : Cite :=
  { source := "ZZ", provision := "constitution/38", version := "2001-01-01", language := "en"
    quote := "The President promulgates each law that the Assembly passes, or returns it to the \
      Assembly once, with reasons, within the time that the conventions of the Constitution \
      allow." }

/-- Constitution, article 38: the law passed again. -/
def a38override : Cite :=
  { source := "ZZ", provision := "constitution/38", version := "2001-01-01", language := "en"
    quote := "A law that the Assembly passes again by a majority of all members is \
      promulgated." }

/-- More than half of all members. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "president"
        summary := "The President."
        basis := [a38, a38override]
        outcome := fun _ _ =>
          .determined
            { kinds := .determined [.whole] [a38]
              override := .determined [.vote .legislature [majorityOfAllMembers]] [a38override]
              time := .undetermined
                [.outside .convention "the time that the conventions of the Constitution allow \
                  the President to promulgate a law or return it"] }
            [a38, a38override] } }

/-- Zedland's veto cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovPowersVeto
