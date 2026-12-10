import OWL.World.ZZ.Cells.CivicCandidacyIndependent.Local

/-!
# Zedland's independent candidacy: the encoding

The Elections Act 2005 lets a person stand for the Assembly in a constituency without a party if
200 voters of the constituency sign the nomination, against a deposit of 1,000.00. Any candidate
for President is nominated by the signatures of 5,000 voters, which the Electoral Commission
checks and must accept if enough are valid; the Act sets no deposit for President. The Assembly
has a single chamber. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- Elections Act 2005, section 10: a candidate for the Assembly without a party. -/
def s10 : Cite :=
  { source := "ZZ", provision := "elections-act/10", version := "2005-07-01", language := "en"
    quote := "A person may stand for election to the Assembly in a constituency without a party \
      if 200 voters of that constituency sign the nomination." }

/-- Elections Act 2005, section 10: the deposit. -/
def s10deposit : Cite :=
  { source := "ZZ", provision := "elections-act/10", version := "2005-07-01", language := "en"
    quote := "Such a candidate pays a deposit of 1,000.00." }

/-- Elections Act 2005, section 11, first sentence: nominating a candidate for President. -/
def s11 : Cite :=
  { source := "ZZ", provision := "elections-act/11", version := "2005-07-01", language := "en"
    quote := "A candidate for President is nominated by the signatures of 5,000 voters." }

/-- Elections Act 2005, section 11, second sentence: the Electoral Commission's check. -/
def s11check : Cite :=
  { source := "ZZ", provision := "elections-act/11", version := "2005-07-01", language := "en"
    quote := "The Electoral Commission checks the signatures and must accept a nomination that \
      has enough valid ones." }

/-- Constitution, article 20: a legislature of one chamber. -/
def c20 : Cite :=
  { source := "ZZ", provision := "constitution/20", version := "2001-01-01", language := "en"
    quote := "The Assembly is the legislature of Zedland. It has a single chamber." }

/-- Constitution, article 33: the President is elected by the voters, and an Act sets how
candidates are nominated. -/
def c33 : Cite :=
  { source := "ZZ", provision := "constitution/33", version := "2001-01-01", language := "en"
    quote := "The President is elected by the voters in a direct election. An Act of the \
      Assembly sets how candidates are nominated." }

/-- Where the law was searched for a deposit for President, and for what. -/
abbrev depositSearches : List String :=
  ["laws.zz.example, constitution and acts in force: deposit, candidate for President"]

/-- Since the Elections Act came into force. -/
def sinceElectionsAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 7, day := 1 } }
    general :=
      { name := "nomination-by-voters"
        summary := "A candidate whom no party nominates."
        basis := [c20, c33, s10, s10deposit, s11, s11check]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState :=
                .determined
                  (.independent (.determined [.members .electorate (.number 5000)] [s11])
                    (.noRule depositSearches [s11])
                    (.determined [.formal .electionBody] [s11check]))
                  [c33, s11, s11check]
              lowerChamber :=
                .determined
                  (.independent (.determined [.members .electorate (.number 200)] [s10])
                    (.determined { minor := 100000, currency := "ZZD" } [s10deposit])
                    (.determined [] [s10]))
                  [s10, s10deposit]
              upperChamber := .notApplicable "The Assembly has a single chamber." [c20] }
            [c20, c33, s10, s10deposit, s11, s11check] } }

/-- Zedland's independent-candidacy cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2005, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceElectionsAct] }

end OWL.World.ZZ.Cells.CivicCandidacyIndependent
