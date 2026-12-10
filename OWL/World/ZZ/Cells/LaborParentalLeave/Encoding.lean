import OWL.World.ZZ.Cells.LaborParentalLeave.Local

/-!
# Zedland's parental leave: the encoding

The Family Leave Act 2016 gives a mother who is an employee 18 weeks of leave after the birth,
paid at 80 per cent of her pay up to 900.00 a week. It gives the other parent nothing, and no
leave the parents may share, and it lets a city give parents more. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Family Leave Act 2016, section 2: the mother's leave. -/
def s2 : Cite :=
  { source := "ZZ", provision := "family-leave-act/2", version := "2016-04-01", language := "en"
    quote := "A mother who is an employee is entitled to 18 weeks of leave after the birth of her \
      child, paid at 80 per cent of her pay, up to 900.00 a week." }

/-- Where the law was searched for leave for the other parent, or leave to share, and for what. -/
abbrev searches : List String :=
  ["laws.zz.example, acts in force: father, partner, other parent, parental leave, shared leave"]

/-- Since the Family Leave Act came into force. -/
def sinceFamilyLeaveAct : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 4, day := 1 } }
    general :=
      { name := "family-leave-act"
        summary := "Any birth to an employee."
        basis := [s2]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 18, unit := .week }
                     pay :=
                       .share { num := 80, den := 100 }
                         (some { amount := { minor := 90000, currency := "ZZD" }, per := .week }) }]
                  [s2]
              otherParent := .noRule searches [s2]
              shared := .noRule searches [s2] }
            [s2] } }

/-- Zedland's parental-leave cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2016, month := 4, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceFamilyLeaveAct] }

end OWL.World.ZZ.Cells.LaborParentalLeave
