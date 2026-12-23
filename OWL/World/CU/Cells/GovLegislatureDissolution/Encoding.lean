import OWL.World.CU.Cells.GovLegislatureDissolution.Local

/-!
# Cuba's dissolution of the legislature: the encoding

Article 105 of the Constitution of 2019 has the Asamblea Nacional del Poder Popular elected for five
years, a period that only the Assembly itself may change, and only by extending it. From 13 July
2019 articles 12 and 189 of Ley 127/2019 give the deputies the same period and hold their election
every five years. No text in the mirror gives the President of the Republic, the Consejo de
Ministros, the Consejo de Estado or the Assembly itself a power to dissolve it. So the list of ways
is empty, and there is nothing for a bar to stop.
-/

namespace OWL.World.CU.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- Constitution, article 105, first paragraph: the period of five years. -/
def c105 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es elegida por un período de cinco años." }

/-- Constitution, article 105, second paragraph: the one change to the period that the text allows,
an extension by the Assembly itself. -/
def c105more : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10"
    language := "es"
    quote := "Este período solo podrá extenderse por la propia Asamblea mediante acuerdo \
      adoptado por una mayoría no inferior a las dos terceras partes del número total \
      de sus integrantes, en caso de circunstancias excepcionales que impidan la \
      celebración normal de las elecciones y mientras subsistan tales circunstancias." }

/-- Ley 127/2019, article 12: the deputies' period of five years. -/
def l12 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-12", version := "2019-07-13"
    language := "es"
    quote := "Los diputados a la Asamblea Nacional, los delegados a las asambleas municipales \
      del Poder Popular, los gobernadores y vicegobernadores provinciales se eligen \
      por un período de cinco (5) años." }

/-- Ley 127/2019, article 189.1: the deputies are elected every five years. -/
def l189 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-189", version := "2019-07-13"
    language := "es"
    quote := "La elección de los diputados a la Asamblea Nacional del Poder Popular se celebra \
      cada cinco (5) años, el mismo día en todo el territorio nacional, en la fecha \
      que fije el Consejo de Estado." }

/-- Where the law was searched for a power to dissolve the Assembly, or to end its period early, and
for what, on the days before Ley 127/2019. -/
abbrev searches2019 : List String :=
  ["text mirror, CU at fe9b810, the Constitution of 2019, every provision: disol, disuel, \
    anticipad, mandato, legislatura, revoca, convoca, renova, cese, cesa, atribuciones, \
    excepcional"]

/-- Where the law was searched from Ley 127/2019, and for what. -/
abbrev searchesLaw : List String :=
  ["text mirror, CU at fe9b810, the Constitution of 2019 and its reform of 2025, Ley 127/2019, \
    Ley 132/2019, Ley 136/2020 and Ley 140/2021, every provision and wording: disol, disuel, \
    anticipad, mandato, legislatura, revoca, convoca, renova, cese, cesa, atribuciones, \
    excepcional"]

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular, before Ley 127/2019."
        basis := [c105, c105more]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { ways := .determined [] [c105, c105more]
              bars := .notApplicable
                "No text gives anyone a power to dissolve the Assembly, so there is no \
                  dissolution to bar." [c105, c105more] }
            [c105, c105more] } }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "asamblea-nacional"
        summary := "The Asamblea Nacional del Poder Popular, under Ley 127/2019."
        basis := [c105, c105more, l12, l189]
        searched := searchesLaw
        outcome := fun _ _ =>
          .determined
            { ways := .determined [] [c105, c105more, l12, l189]
              bars := .notApplicable
                "No text gives anyone a power to dissolve the Assembly, so there is no \
                  dissolution to bar." [c105, c105more, l12, l189] }
            [c105, c105more, l12, l189] } }

/-- Cuba's dissolution of the legislature cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2019, sinceLaw] }

end OWL.World.CU.Cells.GovLegislatureDissolution
