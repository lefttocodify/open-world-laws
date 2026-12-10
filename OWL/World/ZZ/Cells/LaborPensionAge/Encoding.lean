import OWL.World.ZZ.Cells.LaborPensionAge.Local

/-!
# Zedland's pension age: the encoding

The Pensions Act 2004 lets a person who has reached pension age draw the state pension in full,
and sets that age by year of birth: 65 for a person born before 1960, 65 years and 6 months for one
born in 1960, and 66 for one born after. It sets one age for men and women, and none that turns on
the years paid in. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- Pensions Act 2004, section 2: the pension in full from pension age. -/
def s2 : Cite :=
  { source := "ZZ", provision := "pensions-act/2", version := "2005-01-01", language := "en"
    quote := "A person who has reached pension age may draw the state pension in full." }

/-- Pensions Act 2004, section 3, first sentence: born before 1960. -/
def s3before : Cite :=
  { source := "ZZ", provision := "pensions-act/3", version := "2005-01-01", language := "en"
    quote := "A person born before 1960 reaches pension age at 65." }

/-- Pensions Act 2004, section 3, second sentence: born in 1960. -/
def s3in1960 : Cite :=
  { source := "ZZ", provision := "pensions-act/3", version := "2005-01-01", language := "en"
    quote := "A person born in 1960 reaches pension age at 65 years and 6 months." }

/-- Pensions Act 2004, section 3, third sentence: born after 1960. -/
def s3after : Cite :=
  { source := "ZZ", provision := "pensions-act/3", version := "2005-01-01", language := "en"
    quote := "A person born after 1960 reaches pension age at 66." }

/-- Pension age by date of birth, as section 3 sets it, each row citing its sentence. -/
def schedule : Cohorts :=
  { rows :=
      [{ bornUntil := some { year := 1959, month := 12, day := 31 }
         age := { years := 65 }
         basis := [s3before] },
        { bornFrom := some { year := 1960, month := 1, day := 1 }
          bornUntil := some { year := 1960, month := 12, day := 31 }
          age := { years := 65, months := 6 }
          basis := [s3in1960] },
        { bornFrom := some { year := 1961, month := 1, day := 1 }
          age := { years := 66 }
          basis := [s3after] }] }

/-- Since the Pensions Act came into force: the age for the person's date of birth, the same for
men and women. -/
def sincePensionsAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 1, day := 1 } }
    general :=
      { name := "pensions-act"
        summary := "Any person."
        basis := [s2, s3before, s3in1960, s3after]
        outcome := fun _ l =>
          .determined
            { men := (schedule.outcome l.born).cite [s2]
              women := (schedule.outcome l.born).cite [s2] }
            [s2] } }

/-- Zedland's pension-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2005, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun f _ => { born := f.born }
    versions := [sincePensionsAct] }

end OWL.World.ZZ.Cells.LaborPensionAge
