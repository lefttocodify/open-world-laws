import OWL.World.ZZ.Cells.CivicDirectDemocracy.Local

/-!
# Zedland's direct democracy: the encoding

From 2001 the constitution sends one kind of change to the voters, an amendment to its Part 1,
and gives them no way to force a vote. From 1 September 2012 the Referendums Act 2012 lets 50,000
voters force a referendum on an Act within 100 days of its publication, except an Act about taxes
or the budget, and lets 10,000 voters make the Assembly vote on a proposal of theirs within six
months. The Act does not say whether the 100 days are calendar days or working days, and no text
says how a period of days is counted, so they are days as the text counts them. No text lets
voters put a proposal of their own to a vote of the voters. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- Constitution, article 92: an amendment to Part 1 goes to the voters. -/
def c92 : Cite :=
  { source := "ZZ", provision := "constitution/92", version := "2001-01-01", language := "en"
    quote := "An amendment to Part 1 must also be approved in a referendum by more than half of \
      the votes cast." }

/-- Referendums Act 2012, section 2, first sentence: a referendum on an Act. -/
def r2petition : Cite :=
  { source := "ZZ", provision := "referendums-act/2", version := "2012-09-01", language := "en"
    quote := "An Act is put to a referendum if 50,000 voters sign a petition for it within 100 \
      days of its publication." }

/-- Referendums Act 2012, section 2, second sentence: when the Act is repealed. -/
def r2repeal : Cite :=
  { source := "ZZ", provision := "referendums-act/2", version := "2012-09-01", language := "en"
    quote := "The Act is repealed if more than half of the votes cast are against it." }

/-- Referendums Act 2012, section 3: the subjects excluded. -/
def r3 : Cite :=
  { source := "ZZ", provision := "referendums-act/3", version := "2012-09-01", language := "en"
    quote := "No referendum may be held under section 2 on an Act about taxes or the budget." }

/-- Referendums Act 2012, section 4, first sentence: a proposal the Assembly must vote on. -/
def r4proposal : Cite :=
  { source := "ZZ", provision := "referendums-act/4", version := "2012-09-01", language := "en"
    quote := "If 10,000 voters sign a proposal for an Act, the Assembly must vote on it within 6 \
      months." }

/-- Referendums Act 2012, section 4, second sentence: when the proposal passes. -/
def r4passed : Cite :=
  { source := "ZZ", provision := "referendums-act/4", version := "2012-09-01", language := "en"
    quote := "The proposal is passed if more than half of the votes cast are for it." }

/-- Where the law was searched for a way for voters to force a vote, and for what. -/
abbrev searches : List String :=
  ["laws.zz.example, constitution and acts in force: referendum, initiative, petition, \
    signatures, proposal"]

/-- Where the Referendums Act and the other acts were searched for a time to gather the
signatures for a proposal to the Assembly, and for what. -/
abbrev proposalSearches : List String :=
  ["laws.zz.example, Referendums Act 2012 and acts in force: proposal, signatures, within, days, \
    months"]

/-- Before the Referendums Act: only an amendment to Part 1 goes to the voters, and no text
lets them force a vote. -/
def beforeReferendumsAct : Rule Local Answer :=
  { inForce :=
      { start := { year := 2001, month := 1, day := 1 }
        stop := some { year := 2012, month := 8, day := 31 } }
    general :=
      { name := "constitution-only"
        summary := "Any change, before the Referendums Act."
        basis := [c92]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := .noRule searches []
              referendum := .noRule searches []
              agenda := .noRule searches []
              mandatory := .determined [.constitution (.part "Part 1")] [c92] }
            [c92] } }

/-- Since the Referendums Act came into force: a referendum on an Act, and a proposal the
Assembly must vote on. -/
def sinceReferendumsAct : Rule Local Answer :=
  { inForce := { start := { year := 2012, month := 9, day := 1 } }
    general :=
      { name := "referendums-act"
        summary := "Any Act or proposal, since the Referendums Act."
        basis := [c92, r2petition, r2repeal, r3, r4proposal, r4passed]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := .noRule searches [r2petition, r4proposal]
              referendum :=
                .determined
                  { signatures := .determined (.number 50000) [r2petition]
                    period := .determined { count := 100, unit := .unqualifiedDay } [r2petition]
                    steps :=
                      .determined
                        [.vote .electorate
                          [{ share := { num := 1, den := 2 }, base := .votesCast
                             bound := .moreThan }]]
                        [r2repeal]
                    excluded := .determined [.tax, .budget] [r3] }
                  [r2petition, r2repeal, r3]
              agenda :=
                .determined
                  { signatures := .determined (.number 10000) [r4proposal]
                    period := .noRule proposalSearches [r4proposal]
                    steps :=
                      .determined
                        [.deadline { count := 6, unit := .month } .unstated,
                          .vote .legislature
                            [{ share := { num := 1, den := 2 }, base := .votesCast
                               bound := .moreThan }]]
                        [r4proposal, r4passed]
                    excluded := .determined [] [r4proposal] }
                  [r4proposal, r4passed]
              mandatory := .determined [.constitution (.part "Part 1")] [c92] }
            [c92, r2petition, r2repeal, r3, r4proposal, r4passed] } }

/-- Zedland's direct-democracy cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [beforeReferendumsAct, sinceReferendumsAct] }

end OWL.World.ZZ.Cells.CivicDirectDemocracy
