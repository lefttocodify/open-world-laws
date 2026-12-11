import OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility.Local

/-!
# Spain's age of criminal responsibility: the encoding

From 13 January 2001 the Ley Orgánica 5/2000 holds persons over fourteen and under eighteen
responsible for any offence of the Penal Code or the special penal laws, and holds no one under
fourteen responsible under it. Article 19 of the Penal Code, in force the same day, leaves those
under eighteen to that law. No text in the mirror presumes a child not to be responsible below an
age.
-/

namespace OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- Ley Orgánica 5/2000, article 1.1: from fourteen to eighteen. -/
def ages : Cite :=
  { source := "ES", provision := "boe-a-2000-641/articulo-1", version := "2001-01-13"
    language := "es"
    quote := "1. Esta Ley se aplicará para exigir la responsabilidad de las personas mayores de \
      catorce años y menores de dieciocho por la comisión de hechos tipificados como delitos o \
      faltas en el Código Penal o las leyes penales especiales." }

/-- Ley Orgánica 5/2000, article 3: no responsibility under fourteen. -/
def younger : Cite :=
  { source := "ES", provision := "boe-a-2000-641/articulo-3", version := "2001-01-13"
    language := "es"
    quote := "Cuando el autor de los hechos mencionados en los artículos anteriores sea menor de \
      catorce años, no se le exigirá responsabilidad con arreglo a la presente Ley, sino que se le \
      aplicará lo dispuesto en las normas sobre protección de menores previstas en el Código Civil \
      y demás disposiciones vigentes." }

/-- Penal Code, article 19: minors answer under the law on minors. -/
def penal : Cite :=
  { source := "ES", provision := "boe-a-1995-25444/articulo-19", version := "2001-01-13"
    language := "es"
    quote := "Los menores de dieciocho años no serán responsables criminalmente con arreglo a este \
      Código. Cuando un menor de dicha edad cometa un hecho delictivo podrá ser responsable con \
      arreglo a lo dispuesto en la ley que regule la responsabilidad penal del menor." }

/-- Where the text mirror was searched for a presumption that a child is not responsible, and for
what. -/
abbrev searches : List String :=
  ["text mirror, ES at 9d06deb, the Ley Orgánica 5/2000 (boe-a-2000-641), every provision and \
    wording: presun",
   "text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: presunción, \
    se presume, presumirá, menores de catorce, mayores de catorce, responsables criminalmente"]

/-- From 13 January 2001, the day the Ley Orgánica 5/2000 and article 19 of the Penal Code came
into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 13 } }
    general :=
      { name := "minors-law"
        summary := "Any person, under the Ley Orgánica 5/2000 and article 19 of the Penal Code."
        basis := [ages, younger, penal]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { minimum := .determined { years := 14 } [ages, younger]
              general := .determined { years := 14 } [ages]
              presumption := .noRule searches [] }
            [ages, younger, penal] } }

/-- Spain's cell for the age of criminal responsibility. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2001, month := 1, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility
