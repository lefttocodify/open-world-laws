import OWL.World.ZZ.Cells.CivicCompulsoryVoting.Local

/-!
# Zedland's compulsory voting: the encoding

The Elections Act 2005 makes every voter vote in elections to the Assembly and for President. A
voter who does not vote without a reasonable excuse is liable to a fine of 50.00, and a voter who
has reached 70 need not vote. Whether an excuse is reasonable is left to whoever imposes the fine.
The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- Elections Act 2005, section 4: the duty to vote. -/
def s4 : Cite :=
  { source := "ZZ", provision := "elections-act/4", version := "2005-07-01", language := "en"
    quote := "Every voter must vote in elections to the Assembly and for President." }

/-- Elections Act 2005, section 5: the fine. -/
def s5 : Cite :=
  { source := "ZZ", provision := "elections-act/5", version := "2005-07-01", language := "en"
    quote := "A voter who does not vote without a reasonable excuse is liable to a fine of 50.00." }

/-- Elections Act 2005, section 6: the age at which the duty ends. -/
def s6 : Cite :=
  { source := "ZZ", provision := "elections-act/6", version := "2005-07-01", language := "en"
    quote := "A voter who has reached the age of 70 need not vote." }

/-- A voter who gives an excuse: whether it is reasonable, and so whether the fine is due, is a
judgment the Act leaves to whoever imposes it. -/
def excuse : Exception Local Answer :=
  { name := "excuse"
    summary := "The voter gives an excuse for not voting."
    basis := [s4, s5, s6]
    applies := fun _ l => l.excuse
    outcome := fun _ _ =>
      .determined
        { duty :=
            .compulsory
              (.undetermined
                [.human s5 "reasonable excuse"
                  "Whether the excuse is reasonable decides whether the fine is due; the Act \
                    does not say who judges it or how."])
              (.determined { years := 70 } [s6])
              (.determined [] [s4]) }
        [s4, s5, s6] }

/-- Since the Elections Act came into force: a voter who gives no excuse owes the duty and is
liable to the fine. -/
def sinceElectionsAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 7, day := 1 } }
    general :=
      { name := "no-excuse"
        summary := "A voter who gives no excuse."
        basis := [s4, s5, s6]
        outcome := fun _ _ =>
          .determined
            { duty :=
                .compulsory (.determined [.fine { minor := 5000, currency := "ZZD" }] [s5])
                  (.determined { years := 70 } [s6])
                  (.determined [] [s4]) }
            [s4, s5, s6] }
    exceptions := [excuse] }

/-- Zedland's compulsory-voting cell. The standard voter gives no excuse. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2005, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { excuse := false }
    versions := [sinceElectionsAct] }

end OWL.World.ZZ.Cells.CivicCompulsoryVoting
