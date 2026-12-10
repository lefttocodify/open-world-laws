import OWL.World.ZZ.Cells.CivicCitizenshipDual.Local

/-!
# Zedland's dual citizenship: the encoding

Section 6 of the Nationality Act 1999 takes citizenship from a citizen who becomes a citizen of
another country of their own will, unless they declare within one year that they wish to keep it.
Section 5 makes a person who is naturalised give up any other nationality, unless the law of the
other country does not allow it. Nothing makes a person with two nationalities from birth choose
one. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- Nationality Act 1999, section 5: giving up another nationality on naturalisation. -/
def s5 : Cite :=
  { source := "ZZ", provision := "nationality-act/5", version := "1999-10-01", language := "en"
    quote := "A person who is naturalised must give up any other nationality, unless the law of \
      the other country does not allow it." }

/-- Nationality Act 1999, section 6: loss on becoming a citizen of another country. -/
def s6 : Cite :=
  { source := "ZZ", provision := "nationality-act/6", version := "1999-10-01", language := "en"
    quote := "A citizen who becomes a citizen of another country of their own will loses Zedland \
      citizenship, unless they declare within one year that they wish to keep it." }

/-- Where the other country's law does not let the person give up its nationality, they keep
it on naturalisation. -/
def renunciationBarred : Exception Local Answer :=
  { name := "renunciation-barred"
    summary := "The other country's law does not let the person give up its nationality."
    basis := [s5, s6]
    applies := fun _ l => l.renunciationBarred
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .losesUnless [s6]
          naturalising := .determined false [s5]
          fromBirth := .determined true [s6] }
        [s5, s6] }

/-- The rule since the Nationality Act came into force. -/
def since1999 : Rule Local Answer :=
  { inForce := { start := { year := 1999, month := 10, day := 1 } }
    general :=
      { name := "nationality-act"
        summary := "Any citizen, and any applicant whose other country lets them give it up."
        basis := [s5, s6]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .losesUnless [s6]
              naturalising := .determined true [s5]
              fromBirth := .determined true [s6] }
            [s5, s6] }
    exceptions := [renunciationBarred] }

/-- Zedland's cell for dual citizenship. The standard applicant's other country lets them give
up its nationality. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 1999, month := 10, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { renunciationBarred := false }
    versions := [since1999] }

end OWL.World.ZZ.Cells.CivicCitizenshipDual
