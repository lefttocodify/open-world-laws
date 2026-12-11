import OWL.World.ES.Cells.LaborAnnualLeave.Local

/-!
# Spain's annual leave: the encoding

Article 38.1 of the Workers' Statute leaves the paid annual leave to collective agreements and
individual contracts, and says that it is never shorter than thirty calendar days. The Statute
sets no other length for an age or for longer service.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Workers' Statute, article 38.1: never less than thirty calendar days. -/
def a38 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-38", version := "2015-11-13"
    language := "es"
    quote := "El periodo de vacaciones anuales retribuidas, no sustituible por compensación \
      económica, será el pactado en convenio colectivo o contrato individual. En ningún caso la \
      duración será inferior a treinta días naturales." }

/-- Since 13 November 2015, the first day of the Workers' Statute in the mirror: thirty calendar
days. -/
def sinceStatute : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 11, day := 13 } }
    general :=
      { name := "statute"
        summary := "Any worker."
        basis := [a38]
        outcome := fun _ _ => .determined { leave := { count := 30, unit := .day } } [a38] } }

/-- Spain's annual-leave cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceStatute] }

end OWL.World.ES.Cells.LaborAnnualLeave
