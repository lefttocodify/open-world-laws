import OWL.World.CU.Cells.GovPowersVeto.Local

/-!
# Cuba's veto: the encoding

Article 125 of the Constitution of 2019 makes the President of the Republic the head of state, and
article 128 d) has the President endorse («refrendar») the laws that the Asamblea Nacional del Poder
Popular passes and order their publication, as the law provides. No text in the mirror lets the
President refuse a law or return it, so there is no veto and nothing to override.

The time is thirty working days: from 16 January 2020 by article 151.1 of Ley 131/2019, and from 24
December 2020 by article 46 of Ley 136/2020 too, which counts them from the day the President
receives the law. No text says which days are working days for this period, so the time is left to a
person. Before 16 January 2020 it waits for the Assembly's rules of 1996.
-/

namespace OWL.World.CU.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 128 d): the President endorses the laws and orders their publication. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128", version := "2019-04-10"
    language := "es"
    quote := "refrendar las leyes que emita la Asamblea Nacional del Poder Popular y disponer su \
      publicación en la Gaceta Oficial de la República, de conformidad con lo previsto en la ley" }

/-- Ley 131/2019, article 150: the signed law goes to the President of the Republic. -/
def l150 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-150", version := "2020-01-16"
    language := "es"
    quote := "El presidente de la Asamblea Nacional una vez rubricada la ley la remite al \
      presidente de la República." }

/-- Ley 131/2019, article 151.1: thirty working days to endorse the law. -/
def l151 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-151", version := "2020-01-16"
    language := "es"
    quote := "El presidente de la República, en el término de treinta (30) días hábiles, procede a \
      refrendar la ley y dispone su publicación en la Gaceta Oficial de la República." }

/-- Ley 136/2020, article 46.1: thirty working days, by presidential decree. -/
def p46 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-46", version := "2020-12-24"
    language := "es"
    quote := "El Presidente, en un plazo de treinta días hábiles, refrenda las leyes aprobadas por \
      la Asamblea Nacional del Poder Popular y dispone su publicación en la Gaceta Oficial de la \
      República, mediante decreto presidencial." }

/-- Ley 136/2020, article 46.2: the period runs from the day the President receives the law. -/
def p46from : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-46", version := "2020-12-24"
    language := "es"
    quote := "El plazo se computa a partir de la recepción de las leyes por el Presidente." }

/-- The Assembly's rules of 1996, which the mirror does not hold. -/
def rules1996 : Blocker :=
  .gap "the Reglamento de la Asamblea Nacional del Poder Popular of 25 December 1996, which the \
    second final provision of Ley 131/2019 repealed, so far as it sets a time for the President of \
    the Republic to endorse a law, before 16 January 2020, and which the text mirror does not hold"

/-- Which days are working days for article 151.1 of Ley 131/2019. -/
def workingDays131 : Blocker :=
  .human l151 "treinta (30) días hábiles"
    "The text gives the time, thirty working days, and does not say which days those are, nor does \
    any provision read for this period. Core writes a working day only with the number of them in \
    the week: six if Saturdays count, five if they do not."

/-- Which days are working days for article 46 of Ley 136/2020. -/
def workingDays136 : Blocker :=
  .human p46 "treinta días hábiles"
    "The text gives the time, thirty working days from the day the President receives the law, and \
    does not say which days those are, nor does any provision read for this period. Core writes a \
    working day only with the number of them in the week: six if Saturdays count, five if they do \
    not."

/-- Where the law was searched on the days before Ley 131/2019, for a power to refuse or return a
law and for a time, and for what. -/
abbrev searchesConstitution : List String :=
  ["text mirror, CU at 3885d11, the Constitution of 2019 and Ley 127/2019, every provision: \
    veto, vetar, promulg, refrend, objeci, objeta, reconsider, \
    devol, devuel, rechaz, opon, firma, publica, hábil, sábado, laborables, comput, \
    vicepresidente, Consejo de Defensa Nacional"]

/-- Where the law was searched from Ley 131/2019 on, and for what. -/
abbrev searchesLaws : List String :=
  ["text mirror, CU at 3885d11, all 36 norms, every provision and wording: \
    veto, vetar, promulg, refrend, objeci, objeta, reconsider, \
    devol, devuel, rechaz, opon, firma, publica, hábil, sábado, laborables, comput, \
    vicepresidente, Consejo de Defensa Nacional"]

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "presidential-endorsement"
        summary := "A law the Assembly has passed, before Ley 131/2019."
        basis := [c125, c128]
        searched := searchesConstitution
        outcome := fun _ _ =>
          .determined
            { kinds := .determined [] [c128]
              override := .notApplicable
                "The President endorses every law the Assembly passes, so there is no veto to \
                  override." [c128]
              time := .undetermined [rules1996] }
            [c125, c128] } }

/-- The rule from 16 January 2020, when Ley 131/2019 came into force. -/
def sinceLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "presidential-endorsement"
        summary := "A law the Assembly has passed, under Ley 131/2019."
        basis := [c125, c128, l150, l151]
        searched := searchesLaws
        outcome := fun _ _ =>
          .determined
            { kinds := .determined [] [c128, l151]
              override := .notApplicable
                "The President endorses every law the Assembly passes, so there is no veto to \
                  override." [c128, l151]
              time := .undetermined [workingDays131] }
            [c125, c128, l150, l151] } }

/-- The rule from 24 December 2020, when Ley 136/2020 came into force. -/
def sinceLaw136 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 12, day := 24 } }
    general :=
      { name := "presidential-endorsement"
        summary := "A law the Assembly has passed, under Ley 131/2019 and Ley 136/2020."
        basis := [c125, c128, l150, l151, p46, p46from]
        searched := searchesLaws
        outcome := fun _ _ =>
          .determined
            { kinds := .determined [] [c128, l151, p46]
              override := .notApplicable
                "The President endorses every law the Assembly passes, so there is no veto to \
                  override." [c128, l151, p46]
              time := .undetermined [workingDays136] }
            [c125, c128, l150, l151, p46, p46from] } }

/-- Cuba's veto cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2019, sinceLaw131, sinceLaw136] }

end OWL.World.CU.Cells.GovPowersVeto
