import OWL.World.ES.Cells.GovLegislatureGenderQuota.Local

/-!
# Spain's gender quota in the legislature: the encoding

Until 20 June 1985 the eighth transitional provision of the Constitution held elections under the
earlier electoral rules, the Real Decreto-ley 20/1977 of 18 March. No provision of it that the text
mirror holds sets a quota or reserves seats, but two of them send to article 20 for what a list
must contain and for how the seats go to the lists, and the mirror does not hold its wording. So
until then the answer is a gap for that article.
From 21 June 1985 the Organic Law 5/1985 on the general electoral regime governs the lists for the
Congreso de los Diputados, and until 23 March 2007 no text read sets a quota or reserves seats.
From 24 March 2007 its article 44 bis asks each list for at least 40 per cent of each sex, in the
whole list and in each stretch of five places, and a list for fewer than five seats for a
proportion as close as possible to equal numbers. From 22 August 2024 women and men alternate on
every list. No text read reserves seats for women.
-/

namespace OWL.World.ES.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- Where the law was searched for a quota or reserved seats, and for what. -/
abbrev searches : List String :=
  ["text mirror, ES at 9d06deb, boe-a-1985-11672, every provision in every wording: mujer, sexo, \
    paritari, equilibrad",
   "text mirror, ES at 9d06deb, boe-a-1978-31229, every provision in every wording: mujer, sexo",
   "text mirror, ES at 9d06deb, every norm, every provision in every wording: candidatur or listas \
    in the same paragraph as mujer or sexo",
   "text mirror, ES at 9d06deb, every norm, every provision in every wording: reserv in the same \
    paragraph as mujer or sexo"]

/-- Constitution, article 68.1: the law sets the terms of the Congreso's election. -/
def c68 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "El Congreso se compone de un mínimo de 300 y un máximo de 400 Diputados, elegidos \
      por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la \
      ley." }

/-- Constitution, eighth transitional provision, paragraph 3: until a law develops articles 68
and 69, elections follow the rules in force before. -/
def cdt8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Real Decreto-ley 20/1977, article 33.Dos, as first published: the grounds on which a candidature
is not proclaimed. -/
def d33 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-33", version := "1977-03-24"
    language := "es"
    quote := "Las Juntas Provinciales no proclamarán las candidaturas en las que concurra alguna \
      de las circunstancias siguientes:" }

/-- Real Decreto-ley 20/1977, article 33.Dos, fourth ground, as first published: a list needs the
number of candidates that article 20.Dos asks for. -/
def d33number : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-33", version := "1977-03-24"
    language := "es"
    quote := "No alcanzar la relación de candidatos incluidos en la lista el número exigido en el \
      apartado dos del artículo veinte." }

/-- Real Decreto-ley 20/1977, article 69.Uno a), as first published: the seats go to the lists by
the rules of article 20. -/
def d69 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-69", version := "1977-03-24"
    language := "es"
    quote := "A adjudicar a las listas tantos escaños de Diputados como resulten de la aplicación \
      de las reglas del número cuarto del artículo veinte." }

/-- Organic Law 5/1985 on the general electoral regime, article 44 bis.1, as first worded: at
least 40 per cent of each sex in the whole list. -/
def b07 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44-bis", version := "2007-03-24"
    language := "es"
    quote := "Las candidaturas que se presenten para las elecciones de diputados al Congreso, \
      municipales y de miembros de los consejos insulares y de los cabildos insulares canarios en \
      los términos previstos en esta Ley, diputados al Parlamento Europeo y miembros de las \
      Asambleas Legislativas de las Comunidades Autónomas deberán tener una composición \
      equilibrada de mujeres y hombres, de forma que en el conjunto de la lista los candidatos de \
      cada uno de los sexos supongan como mínimo el cuarenta por ciento." }

/-- The electoral law, article 44 bis.1, as first worded: a list for fewer than five seats. -/
def b07short : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44-bis", version := "2007-03-24"
    language := "es"
    quote := "Cuando el número de puestos a cubrir sea inferior a cinco, la proporción de mujeres \
      y hombres será lo más cercana posible al equilibrio numérico." }

/-- The electoral law, article 44 bis.2, as first worded: each stretch of five places. -/
def b07block : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44-bis", version := "2007-03-24"
    language := "es"
    quote := "También se mantendrá la proporción mínima del cuarenta por ciento en cada tramo de \
      cinco puestos." }

/-- The electoral law, article 44 bis.1, in its wording of 22 August 2024: women and men
alternate. -/
def b24 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44-bis", version := "2024-08-22"
    language := "es"
    quote := "Las candidaturas que se presenten para las elecciones de diputados y diputadas al \
      Congreso, municipales, de miembros de los consejos insulares y de los cabildos insulares, \
      diputados y diputadas al Parlamento Europeo y miembros de las Asambleas Legislativas de las \
      comunidades autónomas y Juntas Generales de los Territorios Históricos vascos deberán tener \
      una composición paritaria de mujeres y hombres, integrándose las listas por personas de uno \
      y otro sexo ordenados de forma alternativa." }

/-- The electoral law, article 44 bis.2, in its wording of 22 August 2024: candidates and
substitutes together. -/
def b24whole : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-44-bis", version := "2024-08-22"
    language := "es"
    quote := "La regla anterior se aplicará en el conjunto de las listas, sin separar titulares y \
      suplentes." }

/-- The article of the earlier electoral rules on the lists and their seats, whose wording the
mirror does not hold. -/
def article20 : Blocker :=
  .gap "the wording of article 20 of the Real Decreto-ley 20/1977 of 18 March on electoral rules, \
    so far as it was in force from 29 December 1978 to 20 June 1985, which the text mirror does \
    not hold: whether it asks a list for a share of women or of each sex, or reserves seats, \
    since article 33 of the decree-law sends to it for the number of candidates a list must have \
    and article 69 for the rules that give the lists their seats"

/-- The number of places on a list for fewer than five seats, on which the proportion turns. -/
def places : Blocker :=
  .fact "the number of places on a list for a constituency that fills fewer than five seats, for \
    which article 44 bis.1 of the electoral law asks a proportion of women and men as close as \
    possible to equal numbers"

/-- Before the electoral law: the article of the earlier electoral rules on the lists and their
seats is not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "lista"
        summary := "A full list of candidates for a constituency of the Congreso, before the \
          electoral law of 1985."
        basis := [c68, cdt8, d33, d33number, d69]
        outcome := fun _ _ => .undetermined [article20] } }

/-- The electoral law before article 44 bis: no text read sets a quota or reserves seats. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 2007, month := 3, day := 23 } }
    general :=
      { name := "lista"
        summary := "A full list of candidates for a constituency of the Congreso, under the \
          electoral law before article 44 bis."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [] } }

/-- A list for a constituency that fills fewer than five seats: as close as possible to equal
numbers, which turns on how many places it has. -/
def shortList : Exception Local Answer :=
  { name := "menos-de-cinco"
    summary := "A full list of candidates for a constituency of the Congreso that fills fewer \
      than five seats."
    basis := [b07short]
    searched := searches
    applies := fun _ l => l.short
    outcome := fun _ _ =>
      .determined
        { candidates := .undetermined [places]
          reserved := .noRule searches [] }
        [b07short] }

/-- Article 44 bis as first worded: at least 40 per cent of each sex, in the whole list and in
each stretch of five places. -/
def since2007 : Rule Local Answer :=
  { inForce := { start := { year := 2007, month := 3, day := 24 },
                 stop := some { year := 2024, month := 8, day := 21 } }
    general :=
      { name := "lista"
        summary := "A full list of candidates for a constituency of the Congreso that fills five \
          seats or more."
        basis := [b07, b07block]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { candidates :=
                .determined
                  [.share { num := 40, den := 100 } .eachSex, .placement 2 5 .eachBlock .eachSex]
                  [b07, b07block]
              reserved := .noRule searches [] }
            [b07, b07block] }
    exceptions := [shortList] }

/-- Article 44 bis from 22 August 2024: women and men alternate on every list. -/
def since2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 8, day := 22 } }
    general :=
      { name := "lista"
        summary := "A full list of candidates for a constituency of the Congreso."
        basis := [b24, b24whole]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { candidates := .determined [.placement 1 2 .everyRun .eachSex] [b24, b24whole]
              reserved := .noRule searches [] }
            [b24, b24whole] } }

/-- Spain's gender-quota cell. The standard list is a full list for a constituency that fills
five seats or more. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { short := false }
    versions := [since1978, since1985, since2007, since2024] }

end OWL.World.ES.Cells.GovLegislatureGenderQuota
