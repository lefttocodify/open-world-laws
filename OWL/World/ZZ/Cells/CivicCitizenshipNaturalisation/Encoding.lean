import OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation.Local

/-!
# Zedland's residence for naturalisation: the encoding

Section 4 of the Nationality Act 1999 lets a person apply to be naturalised after 8 years of
lawful residence, after 3 years for the spouse of a citizen and after 5 years for a refugee, and
says that the shortest period applies where more than one does. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- Nationality Act 1999, section 4, first sentence: the general period. -/
def s4 : Cite :=
  { source := "ZZ", provision := "nationality-act/4", version := "1999-10-01", language := "en"
    quote := "A person who has lived lawfully in Zedland for 8 years may apply to be \
      naturalised." }

/-- Nationality Act 1999, section 4, second sentence: spouses and refugees. -/
def s4shorter : Cite :=
  { source := "ZZ", provision := "nationality-act/4", version := "1999-10-01", language := "en"
    quote := "For the spouse of a citizen the period is 3 years, and for a refugee it is 5 \
      years." }

/-- Nationality Act 1999, section 4, third sentence: the shortest period applies. -/
def s4shortest : Cite :=
  { source := "ZZ", provision := "nationality-act/4", version := "1999-10-01", language := "en"
    quote := "Where more than one period applies, the shortest applies." }

/-- The spouse of a citizen may apply after 3 years. -/
def spouse : Exception Local Answer :=
  { name := "spouse"
    summary := "The applicant is the spouse of a citizen."
    basis := [s4shorter]
    applies := fun _ l => l.spouse
    outcome := fun _ _ => .determined { residence := { count := 3, unit := .year } } [s4shorter] }

/-- A refugee may apply after 5 years. -/
def refugee : Exception Local Answer :=
  { name := "refugee"
    summary := "The applicant is a refugee."
    basis := [s4shorter]
    applies := fun _ l => l.refugee
    outcome := fun _ _ => .determined { residence := { count := 5, unit := .year } } [s4shorter] }

/-- Where an applicant is both, the shorter period of a spouse applies. -/
def spouseFirst : Precedence :=
  { prevails := "spouse", over := "refugee", basis := [s4shortest] }

/-- The rule since the Nationality Act came into force. -/
def since1999 : Rule Local Answer :=
  { inForce := { start := { year := 1999, month := 10, day := 1 } }
    general :=
      { name := "general-period"
        summary := "Any applicant no exception covers."
        basis := [s4]
        outcome := fun _ _ => .determined { residence := { count := 8, unit := .year } } [s4] }
    exceptions := [spouse, refugee]
    precedence := [spouseFirst] }

/-- Zedland's cell for the residence naturalisation requires. The standard applicant is neither
a spouse nor a refugee. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 1999, month := 10, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { spouse := false, refugee := false }
    versions := [since1999] }

end OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation
