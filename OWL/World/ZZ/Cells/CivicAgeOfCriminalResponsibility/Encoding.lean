import OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility.Local

/-!
# Zedland's age of criminal responsibility: the encoding

The Youth Justice Act 2008 lets no child under 12 be charged with an offence, lets a child of 12
or 13 be charged only with homicide, and lets a person of 14 or more be charged with any offence.
Section 4 keeps any rule of law under which a child is presumed not to know that an act is
seriously wrong. That rule is the courts', and no act sets its age. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- Youth Justice Act 2008, section 2: no one under 12. -/
def s2 : Cite :=
  { source := "ZZ", provision := "youth-justice-act/2", version := "2008-09-01", language := "en"
    quote := "No child under the age of 12 may be charged with an offence." }

/-- Youth Justice Act 2008, section 3, first sentence: homicide only, at 12 and 13. -/
def s3homicide : Cite :=
  { source := "ZZ", provision := "youth-justice-act/3", version := "2008-09-01", language := "en"
    quote := "A child aged 12 or 13 may be charged only with homicide." }

/-- Youth Justice Act 2008, section 3, second sentence: any offence from 14. -/
def s3any : Cite :=
  { source := "ZZ", provision := "youth-justice-act/3", version := "2008-09-01", language := "en"
    quote := "A person who has reached the age of 14 may be charged with any offence." }

/-- Youth Justice Act 2008, section 4: the rules of law the Act keeps. -/
def s4 : Cite :=
  { source := "ZZ", provision := "youth-justice-act/4", version := "2008-09-01", language := "en"
    quote := "Nothing in this Act affects any rule of law under which a child is presumed not to \
      know that an act is seriously wrong." }

/-- The rule since the Youth Justice Act came into force. -/
def since2008 : Rule Local Answer :=
  { inForce := { start := { year := 2008, month := 9, day := 1 } }
    general :=
      { name := "youth-justice-act"
        summary := "Any child or young person."
        basis := [s2, s3homicide, s3any, s4]
        outcome := fun _ _ =>
          .determined
            { minimum := .determined { years := 12 } [s2, s3homicide]
              general := .determined { years := 14 } [s3any]
              presumption :=
                .undetermined
                  [.outside .caseLaw
                    "the presumption that a child does not know an act is seriously wrong, \
                      a rule of the courts that section 4 keeps"] }
            [s2, s3homicide, s3any, s4] } }

/-- Zedland's cell for the age of criminal responsibility. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2008, month := 9, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2008] }

end OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility
