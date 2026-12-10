import OWL.World.ZZ.Harbour.Cells.LaborParentalLeave.Local

/-!
# Harbour City's parental leave: the encoding

Until 30 September 2026 the city gave parents no leave of its own. From 1 October 2026 its Family
Leave Bylaw gives an employee in the city whose partner gives birth 2 weeks of leave after the
birth, paid by the employer at 100 per cent of the employee's pay. The bylaw gives the mother
nothing of her own and no leave to share: Zedland's Family Leave Act answers for her. The law is
invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Family Leave Bylaw 2026, section 1: leave for the other parent. -/
def b1 : Cite :=
  { source := "ZZ/harbour", provision := "family-leave-bylaw/1", version := "2026-10-01"
    language := "en"
    quote := "An employee in the city whose partner gives birth is entitled to 2 weeks of leave \
      after the birth, paid by the employer at 100 per cent of the employee's pay." }

/-- Where the city's own law was searched for parental leave, and for what. Declared with
`abbrev`, so that the proofs that a branch and an answer rest on something see through the name to
the list. -/
abbrev searches : List String :=
  ["council.harbour.zz.example, bylaws of every year: leave, parent, partner, mother, birth"]

/-- Before the bylaw: no leave of the city's own. The branch cites no text, since none speaks
before the bylaw; it rests on the searches. -/
def beforeBylaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 9, day := 30 } }
    general :=
      { name := "no-city-leave"
        summary := "Any birth, before the bylaw."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [] } }

/-- The bylaw, from 1 October 2026: two weeks on full pay for the other parent. -/
def fromBylaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 10, day := 1 } }
    general :=
      { name := "city-leave"
        summary := "Any birth to the partner of an employee in the city."
        basis := [b1]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother := .noRule searches [b1]
              otherParent :=
                .determined
                  [{ lasts := { count := 2, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [b1]
              shared := .noRule searches [b1] }
            [b1] } }

/-- Harbour City's parental-leave cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ/harbour"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [beforeBylaw, fromBylaw] }

end OWL.World.ZZ.Harbour.Cells.LaborParentalLeave
