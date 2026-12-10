import OWL.World.ZZ.Cells.LaborWorkingHours.Local

/-!
# Zedland's working hours: the encoding

The Working Time Act 2011 makes the normal working week 38 hours, makes work beyond 38 hours in a
week overtime, and lets no worker work more than 10 hours in a day or 48 hours in a week, overtime
included. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- Working Time Act 2011, section 5, first sentence: the normal week. -/
def s5normal : Cite :=
  { source := "ZZ", provision := "working-time-act/5", version := "2011-04-01", language := "en"
    quote := "The normal working week is 38 hours." }

/-- Working Time Act 2011, section 5, second sentence: overtime. -/
def s5overtime : Cite :=
  { source := "ZZ", provision := "working-time-act/5", version := "2011-04-01", language := "en"
    quote := "Work beyond 38 hours in a week is overtime." }

/-- Working Time Act 2011, section 6: the maximum. -/
def s6 : Cite :=
  { source := "ZZ", provision := "working-time-act/6", version := "2011-04-01", language := "en"
    quote := "No worker may work more than 10 hours in a day or more than 48 hours in a week, \
      overtime included." }

/-- Since the Working Time Act came into force. -/
def sinceWorkingTimeAct : Rule Local Answer :=
  { inForce := { start := { year := 2011, month := 4, day := 1 } }
    general :=
      { name := "working-time-act"
        summary := "Any worker."
        basis := [s5normal, s5overtime, s6]
        outcome := fun _ _ =>
          .determined
            { normal :=
                .determined [{ amount := { count := 38, unit := .hour }, per := .week }]
                  [s5normal]
              overtime :=
                .determined [{ amount := { count := 38, unit := .hour }, per := .week }]
                  [s5overtime]
              maximum :=
                .determined
                  [{ amount := { count := 10, unit := .hour }, per := .day },
                    { amount := { count := 48, unit := .hour }, per := .week }]
                  [s6] }
            [s5normal, s5overtime, s6] } }

/-- Zedland's working-hours cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2011, month := 4, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceWorkingTimeAct] }

end OWL.World.ZZ.Cells.LaborWorkingHours
