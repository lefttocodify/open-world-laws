import OWL.World.ZZ.Cells.GovPowersJudicialReview.Local

/-!
# Zedland's review of laws: the encoding

Article 55 of the constitution lets the Supreme Court declare a law contrary to the constitution
void, and article 56 lets the President refer a law to it before promulgating it. Under article
57 a law in force may be challenged by a court in a case before it, by at least twenty members of
the Assembly, and by any other person the Supreme Court Act allows. That Act is not in the text
mirror, so who may challenge a law in force is the two movers the article names, and the others
are a gap. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- Constitution, article 55: the Supreme Court's power. -/
def a55 : Cite :=
  { source := "ZZ", provision := "constitution/55", version := "2001-01-01", language := "en"
    quote := "The Supreme Court may declare a law contrary to this Constitution void." }

/-- Constitution, article 56: review before promulgation. -/
def a56 : Cite :=
  { source := "ZZ", provision := "constitution/56", version := "2001-01-01", language := "en"
    quote := "Before promulgating a law, the President may refer it to the Supreme Court." }

/-- Constitution, article 57: review of laws in force. -/
def a57 : Cite :=
  { source := "ZZ", provision := "constitution/57", version := "2001-01-01", language := "en"
    quote := "A law in force may be challenged before the Supreme Court by a court in a case \
      before it, by at least twenty members of the Assembly, and by any other person the \
      Supreme Court Act allows." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "supreme-court"
        summary := "Review by the Supreme Court."
        basis := [a55, a56, a57]
        outcome := fun _ _ =>
          .determined
            { courts := .determined [{ court := .apexCourt, remedy := .annul }] [a55]
              before := .determined [.actor .headOfState] [a56]
              after := .determined
                { named := [.actor .courts, .members .legislature (.number 20)]
                  rest := .undetermined
                    [.gap "the other persons whom the Supreme Court Act allows to challenge a law \
                      in force, beside a court in a case and twenty members of the Assembly: the \
                      Act is not in the text mirror"] }
                [a57] }
            [a55, a56, a57] } }

/-- Zedland's judicial-review cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovPowersJudicialReview
