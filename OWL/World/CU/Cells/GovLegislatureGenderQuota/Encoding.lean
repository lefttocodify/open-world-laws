import OWL.World.CU.Cells.GovLegislatureGenderQuota.Local

/-!
# Cuba's gender quota in the legislature: the encoding

Article 104 of the Constitution of 2019 has the deputies to the Asamblea Nacional del Poder Popular
elected by the procedure that the law sets. Until 12 July 2019 that law is the Ley 72 of 1992,
which the text mirror does not hold, so the answer waits for it. From 13 July 2019 it is Ley
127/2019. Its articles 173 and 177 ask that the persons proposed as candidates for deputy reflect
"una adecuada composición social", with no share, no number and no word on sex. No provision that
the mirror holds sets a quota on the candidatures or reserves seats for women, and the topic says
that silence is no rule.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- Where the law was searched for a quota or reserved seats, and for what. The electoral norms are
the Constitution, its reform law and the laws on elections and on the organs elected. -/
abbrev searches : List String :=
  ["text mirror, CU at 2477e0f, goc-2019-406-ex5, goc-2019-735-o60, goc-2020-48-ex5, \
    goc-2020-49-ex6, goc-2020-932-o88, goc-2020-933-o89 and goc-2025-418-ex56, every provision in \
    every wording: mujer, sexo, género, femenin, masculin, varón, hembra, hombre",
   "text mirror, CU at 2477e0f, the same seven norms, every provision in every wording: cuota, \
    paridad, paritari, equilibr, alternad, alternativ, composición, reserv",
   "text mirror, CU at 2477e0f, goc-2019-735-o60, every provision in every wording: por ciento, \
    mitad, terci, proporci",
   "text mirror, CU at 2477e0f, every norm, every provision in every wording: candidat, diputad, \
    lista, Asamblea Nacional, elector, electiv or cargo público in the same paragraph as mujer, \
    sexo, género, femenin, masculin, varón, hembra or hombre",
   "text mirror, CU at 2477e0f, every norm, every provision in every wording: reserv, cuota, por \
    ciento, paridad, paritari, equilibr or composici in the same paragraph as mujer, sexo, \
    género, femenin, masculin, varón, hembra or hombre"]

/-- Constitution, article 104: the law sets the procedure by which the deputies are elected. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y \
      según el procedimiento que determina la ley." }

/-- Ley 127/2019, article 177: what the candidature commissions weigh when they propose. -/
def l177 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-177", version := "2019-07-13"
    language := "es"
    quote := "Las comisiones de candidaturas para proponer sus precandidatos tienen en \
      consideración sus cualidades para esa labor, sobre la base de su capacidad, \
      méritos, autoridad moral, aceptación popular con que cuentan, que sean a su vez \
      representativos de los distintos sectores y actividades y que reflejen una \
      adecuada composición social." }

/-- Ley 127/2019, article 173 a): what the mass organisations see to when they propose. -/
def l173 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-173", version := "2019-07-13"
    language := "es"
    quote := "Velar porque los seleccionados reúnan las condiciones de capacidad, méritos, \
      autoridad moral, aceptación popular y ser representativos de los distintos \
      sectores y actividades, así como reflejar una adecuada composición social" }

/-- Until Ley 127/2019: the electoral law then in force. -/
def electoral : Blocker :=
  .gap "the Ley No. 72, 'Ley Electoral', of 29 October 1992, which the first final provision of \
    Ley 127/2019 repeals, so far as it was in force from 10 April to 12 July 2019, and which \
    the text mirror does not hold: whether a candidature for the Asamblea Nacional del Poder \
    Popular had to include a share of women or of each sex, and whether seats were reserved \
    for women, under the procedure that article 104 of the Constitution leaves to the law"

/-- Under the Constitution of 2019 and the electoral law of 1992, which the mirror lacks. -/
def underLey72 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "candidature"
        summary := "A full candidature for deputies to the Asamblea Nacional del Poder Popular, \
          before Ley 127/2019."
        basis := [c104]
        outcome := fun _ _ => .undetermined [electoral] } }

/-- Under Ley 127/2019: no quota and no reserved seats. The two articles that ask for a suitable
social composition are kept as evidence. -/
def underLey127 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "candidature"
        summary := "A full candidature for deputies to the Asamblea Nacional del Poder Popular, \
          for one municipality or electoral district, under Ley 127/2019."
        basis := [l177, l173]
        searched := searches
        outcome := fun _ _ => .noRule searches [l177, l173] } }

/-- Cuba's gender quota in the legislature cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underLey72, underLey127] }

end OWL.World.CU.Cells.GovLegislatureGenderQuota
