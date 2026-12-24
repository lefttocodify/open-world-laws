import OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility.Local

/-!
# Cuba's age of criminal responsibility: the encoding

From 25 August 1997 to 28 November 2022, article 16.2 of the Penal Code of 1987, Ley 62/1987, holds
a natural person criminally responsible from sixteen, whatever the offence. The mirror holds no
wording of that article for the days before.

From 29 November 2022, article 18 of the Penal Code of 2022, Ley 151/2022, holds a natural person
criminally responsible from sixteen. From sixteen to eighteen it does so only in three cases: an
offence against legal interests of special significance, an offence carried out with contempt for
human life or notorious disrespect for the rights of others, or a person who offends repeatedly.
From eighteen it sets no such condition.

From 28 January 2026, article 95.3 of the Code on childhood, adolescence and youth, Ley 178/2025,
also says that no one under sixteen can be charged, tried or declared criminally responsible.

No text in the mirror presumes a child not to be responsible below an age.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- Penal Code of 1987, article 16.2: from sixteen, at the moment of the act, for any offence. -/
def p16 : Cite :=
  { source := "CU", provision := "go-1987-es3-ley-62/articulo-16", version := "1997-08-25"
    language := "es"
    quote := "2. La responsabilidad penal es exigible a la persona natural a partir de los 16 años \
      de edad cumplidos en el momento de cometer el acto punible." }

/-- Penal Code of 2022, article 18.1: from sixteen, at the moment of the act. -/
def p18 : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-18", version := "2022-11-29"
    language := "es"
    quote := "Artículo 18.1. La responsabilidad penal es exigible a la persona natural si al \
      momento de cometer el hecho punible tiene cumplidos los dieciséis años de edad." }

/-- Penal Code of 2022, article 18.2: from sixteen to eighteen, in three cases only. -/
def p18cases : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-18", version := "2022-11-29"
    language := "es"
    quote := "2. A la persona con dieciséis y menos de dieciocho años de edad se le exige \
      responsabilidad penal si: a) Se trata de hechos delictivos que afecten bienes jurídicos \
      con especial connotación; b) para la ejecución del delito utiliza medios o modos que \
      denoten desprecio por la vida humana o demuestra notorio irrespeto a los derechos de los \
      demás; o c) sea reiterativa en la comisión de hechos delictivos." }

/-- Code on childhood, adolescence and youth, article 95.3: no one under sixteen. -/
def n95 : Cite :=
  { source := "CU", provision := "goc-2026-128-o11/articulo-95", version := "2026-01-28"
    language := "es"
    quote := "3. Las niñas, niños y adolescentes menores de dieciséis (16) años de edad no pueden \
      ser imputados, juzgados ni declarados penalmente responsables como consecuencia de haber \
      cometido una conducta que contravenga la ley penal;" }

/-- Where the text mirror was searched for a presumption that a child is not responsible, and for
what. -/
abbrev searches : List String :=
  ["text mirror, CU at 2c62d60, all 64 norms it holds, every provision and wording: presun, \
    presum, discern, imputab, penalmente, responsabilidad penal",
   "text mirror, CU at 2c62d60, the Penal Code of 1987 (go-1987-es3-ley-62), the Penal Code of \
    2022 (goc-2022-861-o93) and the Code on childhood, adolescence and youth (goc-2026-128-o11), \
    every provision: each age in years, in words or in digits"]

/-- From 25 August 1997, under the Penal Code of 1987. -/
def oldCode : Rule Local Answer :=
  { inForce :=
      { start := { year := 1997, month := 8, day := 25 }
        stop := some { year := 2022, month := 11, day := 28 } }
    general :=
      { name := "sixteen-under-the-code-of-1987"
        summary := "Any person: from sixteen, for every offence."
        basis := [p16]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { minimum := .determined { years := 16 } [p16]
              general := .determined { years := 16 } [p16]
              presumption := .noRule searches [] }
            [p16] } }

/-- From 29 November 2022, under the Penal Code of 2022. -/
def penalCode : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 11, day := 29 }
        stop := some { year := 2026, month := 1, day := 27 } }
    general :=
      { name := "eighteen-for-every-offence"
        summary := "Any person: from sixteen for some offences, and from eighteen for all."
        basis := [p18, p18cases]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { minimum := .determined { years := 16 } [p18, p18cases]
              general := .determined { years := 18 } [p18, p18cases]
              presumption := .noRule searches [] }
            [p18, p18cases] }
    exceptions :=
      [{ name := "sixteen-for-every-offence"
         summary := "A person who carries out the offence with contempt for human life or \
           notorious disrespect for the rights of others, or who offends repeatedly."
         basis := [p18, p18cases]
         searched := searches
         applies := fun _ l => l.contempt || l.reiterative
         outcome := fun _ _ =>
           .determined
             { minimum := .determined { years := 16 } [p18, p18cases]
               general := .determined { years := 16 } [p18, p18cases]
               presumption := .noRule searches [] }
             [p18, p18cases] }] }

/-- From 28 January 2026, under the Penal Code of 2022 and the Code on childhood,
adolescence and youth. -/
def withYouthCode : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 28 } }
    general :=
      { name := "eighteen-for-every-offence"
        summary := "Any person: from sixteen for some offences, and from eighteen for all."
        basis := [p18, p18cases, n95]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { minimum := .determined { years := 16 } [p18, p18cases, n95]
              general := .determined { years := 18 } [p18, p18cases]
              presumption := .noRule searches [] }
            [p18, p18cases, n95] }
    exceptions :=
      [{ name := "sixteen-for-every-offence"
         summary := "A person who carries out the offence with contempt for human life or \
           notorious disrespect for the rights of others, or who offends repeatedly."
         basis := [p18, p18cases, n95]
         searched := searches
         applies := fun _ l => l.contempt || l.reiterative
         outcome := fun _ _ =>
           .determined
             { minimum := .determined { years := 16 } [p18, p18cases, n95]
               general := .determined { years := 16 } [p18, p18cases, n95]
               presumption := .noRule searches [] }
             [p18, p18cases, n95] }] }

/-- Cuba's cell for the age of criminal responsibility. The standard person is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1997, month := 8, day := 25 } }
    Local := Local
    fromStandard := fun _ _ => { contempt := false, reiterative := false }
    versions := [oldCode, penalCode, withYouthCode] }

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
