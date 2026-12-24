import OWL.World.CU.Cells.GovLegislatureGenderQuota.Local

/-!
# Cuba's gender quota in the legislature: the encoding

Article 104 of the Constitution of 2019 has the deputies to the Asamblea Nacional del Poder Popular
elected by the procedure that the law sets. Until 12 July 2019 that law is Ley 72/1992. The one
share that its article 87 sets on the persons proposed is on municipal delegates, and article 92
asks of a candidature only its number of names. From 13 July 2019 the law is Ley 127/2019. Its
articles 173 and 177 ask that the persons proposed as candidates for deputy reflect "una adecuada
composición social", with no share, no number and no word on sex. No provision that the mirror holds
sets a quota on the candidatures or reserves seats for women, and the topic says that silence is no
rule.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- Where the law was searched for a quota or reserved seats, and for what. The electoral norms are
the Constitution, its reform law and the laws on elections and on the organs elected, with those
that Ley 127/2019 and Ley 131/2019 replaced. -/
abbrev searches : List String :=
  ["text mirror, CU at 2ec1fe8, go-1992-ex9-ley-72, go-1996-o48-reglamento-p758, \
    go-1999-o62-ley-89, go-2007-ex32-decreto-ley-248, goc-2019-406-ex5, goc-2019-735-o60, \
    goc-2020-48-ex5, goc-2020-49-ex6, goc-2020-932-o88, goc-2020-933-o89 and goc-2025-418-ex56, \
    every provision in every wording: mujer, sexo, género, femenin, masculin, varón, hembra, \
    hombre",
   "text mirror, CU at 2ec1fe8, the same eleven norms, every provision in every wording: cuota, \
    paridad, paritari, equilibr, alternad, alternativ, composición, reserv",
   "text mirror, CU at 2ec1fe8, go-1992-ex9-ley-72 and goc-2019-735-o60, every provision in \
    every wording: por ciento, mitad, terci, tercera parte, proporci",
   "text mirror, CU at 2ec1fe8, every norm, every provision in every wording: candidat, diputad, \
    lista, Asamblea Nacional, elector, electiv or cargo público in the same paragraph as mujer, \
    sexo, género, femenin, masculin, varón, hembra or hombre",
   "text mirror, CU at 2ec1fe8, every norm, every provision in every wording: reserv, cuota, por \
    ciento, paridad, paritari, equilibr or composici in the same paragraph as mujer, sexo, \
    género, femenin, masculin, varón, hembra or hombre",
   "text mirror, CU at 2ec1fe8, go-1992-ex9-ley-72 and go-2007-ex32-decreto-ley-248, read in \
    full for any quota or reserved seat"]

/-- Constitution, article 104: the law sets the procedure by which the deputies are elected. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y \
      según el procedimiento que determina la ley." }

/-- Ley 72/1992, article 92: how many candidates a municipal assembly nominates. -/
def n92 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-92", version := "1992-11-02"
    language := "es"
    quote := "Cada Asamblea Municipal nomina igual número de candidatos a Delegados a la \
      Asamblea Provincial y a Diputados a la Asamblea Nacional del Poder Popular que \
      aquellos que le corresponda elegir al municipio." }

/-- Ley 72/1992, article 87: the one share set on the persons proposed, on municipal delegates. -/
def n87 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-87", version := "1992-11-02"
    language := "es"
    quote := "El número de Delegados a las Asambleas Municipales del Poder Popular que sean \
      seleccionados como precandidatos a Delegados a las Asambleas Provinciales y a \
      Diputados a la Asamblea Nacional del Poder Popular no debe exceder de un \
      cincuenta (50) por ciento del total de los precandidatos propuestos para dichos \
      cargos en cada municipio." }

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

/-- Under Ley 72/1992: no quota and no reserved seats. The articles on the number of candidates and
on the share of municipal delegates are kept as evidence. -/
def underLey72 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "candidature"
        summary := "A full candidature for deputies to the Asamblea Nacional del Poder Popular, \
          for one municipality or electoral district, under Ley 72/1992."
        basis := [c104, n92, n87]
        searched := searches
        outcome := fun _ _ => .noRule searches [c104, n92, n87] } }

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
