import OWL.World.ZZ.Cells.GovPowersIncompatibility.Local

/-!
# Zedland's incompatible offices: the encoding

Article 25 of the constitution bars a member of the Government from sitting in the Assembly: a
member appointed to the Government gives up their seat. Article 58 bars a judge only from a public
office that is incompatible with the independence of the judiciary, so whether a judge may sit in
the Assembly or the Government is left to a person's judgment. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- Constitution, article 25: the bar. -/
def a25 : Cite :=
  { source := "ZZ", provision := "constitution/25", version := "2001-01-01", language := "en"
    quote := "No member of the Government may sit in the Assembly." }

/-- Constitution, article 25: the seat given up. -/
def a25seat : Cite :=
  { source := "ZZ", provision := "constitution/25", version := "2001-01-01", language := "en"
    quote := "A member of the Assembly who is appointed to the Government gives up their seat." }

/-- Constitution, article 58: judges and other offices. -/
def a58 : Cite :=
  { source := "ZZ", provision := "constitution/58", version := "2001-01-01", language := "en"
    quote := "A judge may not hold any other public office that is incompatible with the \
      independence of the judiciary." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "offices"
        summary := "Members of the Government and judges."
        basis := [a25, a25seat, a58]
        outcome := fun _ _ =>
          .determined
            { ministerInLegislature := .determined .barred [a25, a25seat]
              judgeInLegislature := .undetermined
                [.human a58 "incompatible with the independence of the judiciary"
                  "Whether a seat in the Assembly is a public office incompatible with the \
                  independence of the judiciary."]
              judgeInGovernment := .undetermined
                [.human a58 "incompatible with the independence of the judiciary"
                  "Whether membership of the Government is a public office incompatible with \
                  the independence of the judiciary."] }
            [a25, a25seat, a58] } }

/-- Zedland's incompatibility cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovPowersIncompatibility
