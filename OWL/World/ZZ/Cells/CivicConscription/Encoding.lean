import OWL.World.ZZ.Cells.CivicConscription.Local

/-!
# Zedland's conscription: the encoding

The National Service Act 1990 makes every male citizen serve in the armed forces for 12 months
from the year in which he turns 19, exempts ministers of religion, and sends conscientious
objectors to a civilian service instead. From 1 January 2015 a section that the National Service
Amendment Act 2014 inserted calls no one up unless the Assembly resolves that the defence of
Zedland requires it. The Act puts no duty on women. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- National Service Act 1990, section 2: the duty, its length and the age of call-up. -/
def s2 : Cite :=
  { source := "ZZ", provision := "national-service-act/2", version := "1990-07-01"
    language := "en"
    quote := "Every male citizen must serve in the armed forces for 12 months from the year in \
      which he reaches the age of 19." }

/-- National Service Act 1990, section 3, first sentence: ministers of religion. -/
def s3clergy : Cite :=
  { source := "ZZ", provision := "national-service-act/3", version := "1990-07-01"
    language := "en"
    quote := "A minister of religion is exempt from service." }

/-- National Service Act 1990, section 3, second sentence: conscientious objectors. -/
def s3objectors : Cite :=
  { source := "ZZ", provision := "national-service-act/3", version := "1990-07-01"
    language := "en"
    quote := "A conscientious objector serves for 15 months in a civilian service instead." }

/-- National Service Act 1990, section 4, as inserted from 1 January 2015: the consolidated
text. -/
def s4 : Cite :=
  { source := "ZZ", provision := "national-service-act/4", version := "2015-01-01"
    language := "en"
    quote := "No one is called up under section 2 unless the Assembly resolves that the defence \
      of Zedland requires it." }

/-- Until the end of 2014: men are called up, and women have no duty. -/
def untilSuspension : Rule Local Answer :=
  { inForce :=
      { start := { year := 1990, month := 7, day := 1 }
        stop := some { year := 2014, month := 12, day := 31 } }
    general :=
      { name := "call-up"
        summary := "Any citizen."
        basis := [s2, s3clergy, s3objectors]
        outcome := fun _ _ =>
          .determined
            { men :=
                .determined
                  (.compulsory (.determined { count := 12, unit := .month } [s2])
                    (.determined { years := 19 } [s2])
                    (.determined [.clergy, .objectors] [s3clergy, s3objectors]))
                  [s2, s3clergy, s3objectors]
              women := .determined .voluntary [s2] }
            [s2, s3clergy, s3objectors] } }

/-- From 2015: the duty stays, and no one is called up without a resolution of the Assembly. -/
def sinceSuspension : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 1, day := 1 } }
    general :=
      { name := "call-up-suspended"
        summary := "Any citizen."
        basis := [s2, s4]
        outcome := fun _ _ =>
          .determined
            { men := .determined .suspended [s2, s4]
              women := .determined .voluntary [s2] }
            [s2, s4] } }

/-- Zedland's conscription cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 1990, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [untilSuspension, sinceSuspension] }

end OWL.World.ZZ.Cells.CivicConscription
