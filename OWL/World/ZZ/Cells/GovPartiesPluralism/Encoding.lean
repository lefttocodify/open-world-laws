import OWL.World.ZZ.Cells.GovPartiesPluralism.Local

/-!
# Zedland's party pluralism: the encoding

Article 10 of the constitution lets citizens form parties freely: the headline is that several
parties are allowed. Three provisions in other instruments narrow it: the Political Parties Act
2015 requires 500 members to register and bans religious parties, and the Emergency Powers Act
2010 lets the Government suspend any party during a state of emergency. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- Constitution, article 10: the headline. -/
def a10 : Cite :=
  { source := "ZZ", provision := "constitution/10", version := "2001-01-01", language := "en"
    quote := "Citizens may form political parties freely." }

/-- Political Parties Act 2015, section 4: registration. -/
def p4 : Cite :=
  { source := "ZZ", provision := "party-act/4", version := "2016-01-01", language := "en"
    quote := "A party must have at least 500 members to be registered." }

/-- Political Parties Act 2015, section 5: religious parties. -/
def p5 : Cite :=
  { source := "ZZ", provision := "party-act/5", version := "2016-01-01", language := "en"
    quote := "No party may be formed on the basis of religion." }

/-- Emergency Powers Act 2010, section 12: suspension. -/
def e12 : Cite :=
  { source := "ZZ", provision := "emergency-act/12", version := "2010-06-01", language := "en"
    quote := "During a state of emergency, the Government may suspend the activities of any \
      party." }

/-- Every kind on the checklist, found or searched for. -/
def conditions : Kind → Accounted
  | .requiredIdeology =>
    .searched ["laws.zz.example, constitution and acts in force: ideology, loyalty, principles"]
  | .leadingParty =>
    .searched ["laws.zz.example, constitution and acts in force: leading party, leading role"]
  | .bannedKinds => .found .narrows [p5]
  | .compulsoryFront =>
    .searched ["laws.zz.example, constitution and acts in force: front, coalition, bloc"]
  | .registrationThreshold => .found .narrows [p4]
  | .dissolutionGrounds =>
    .searched ["laws.zz.example, constitution and acts in force: dissolution, dissolve, ban"]
  | .emergencySuspension => .found .suspends [e12]

/-- The rule since the Political Parties Act came into force. -/
def since2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 1, day := 1 } }
    general :=
      { name := "free-formation"
        summary := "Any party, in ordinary times."
        basis := [a10, p4, p5, e12]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .several [a10]
              conditions := conditions
              effective := .determined .several [a10, p4, p5] }
            [a10, p4, p5, e12] } }

/-- Zedland's party-pluralism cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2016, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2016] }

end OWL.World.ZZ.Cells.GovPartiesPluralism
