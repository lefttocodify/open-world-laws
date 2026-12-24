import OWL.World.CU.Cells.GovPowersJudicialReview.Local

/-!
# Cuba's judicial review: the encoding

Article 108 e) of the Constitution of 2019 gives the control of the constitutionality of laws to
the National Assembly of People's Power, which is not a court, so the topic does not apply. The
Ley 131/2019, in force from 16 January 2020, sets the procedure, in which the Assembly declares a
law unconstitutional and repeals it.

From 1 January 2022, article 13.1 a) of the Ley 140/2021 has the courts abstain from observing the
«disposiciones normativas» that are contrary to the Constitution. Whether those words reach a law
of the Assembly is left to a person: if they do, each court sets a law aside in its case, and if
they do not, the topic still does not apply. From 15 July 2022 the Ley 153/2022, on the amparo of
constitutional rights, bears on the same point and does not settle it: its article 6 b) keeps the
declaration that a law is unconstitutional out of the amparo, and its article 7 has courts decide a
case even where they see a norm contrary to the Constitution, without saying whether they apply it.
-/

namespace OWL.World.CU.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- Constitution, article 108, opening words: the list of what falls to the National Assembly. -/
def a108 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-108", version := "2019-04-10"
    language := "es"
    quote := "Corresponde a la Asamblea Nacional del Poder Popular:" }

/-- Constitution, article 108 e): the control of the constitutionality of laws. -/
def a108control : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-108", version := "2019-04-10"
    language := "es"
    quote := "e) ejercer el control de constitucionalidad sobre las leyes, decretos-leyes, \
      decretos presidenciales, decretos y demás disposiciones generales, de conformidad con el \
      procedimiento previsto en la ley;" }

/-- Constitution, article 150, first paragraph: judges owe obedience only to the law. -/
def a150 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-150", version := "2019-04-10"
    language := "es"
    quote := "Los magistrados y jueces, en su función de impartir justicia, son independientes y \
      no deben obediencia más que a la ley." }

/-- Constitution, article 165, first paragraph: it calls a law or a decree-law a «disposición
normativa». -/
def a165 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-165", version := "2019-04-10"
    language := "es"
    quote := "Las leyes y decretos-leyes que emitan la Asamblea Nacional del Poder Popular o el \
      Consejo de Estado, según corresponda, entran en vigor en la fecha que, en cada caso, \
      determine la propia disposición normativa." }

/-- Ley 131/2019, article 152.1: the National Assembly exercises the control of article 108 e). -/
def n152 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-152", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular, de acuerdo con lo establecido en el \
      artículo 108, inciso e), de la Constitución de la República, ejerce el control de \
      constitucionalidad de las leyes, decretos-leyes, decretos presidenciales, decretos y demás \
      disposiciones generales." }

/-- Ley 131/2019, article 164.1 b): the Assembly declares a norm unconstitutional and repeals it. -/
def n164 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-164", version := "2020-01-16"
    language := "es"
    quote := "b) declarar la inconstitucionalidad total o parcial de la disposición normativa \
      cuestionada y derogarla en la extensión correspondiente." }

/-- Ley 140/2021, on the courts, article 13.1 a): the principle of the supremacy of the
Constitution. -/
def j13 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-13", version := "2022-01-01"
    language := "es"
    quote := "a) Supremacía constitucional: la Constitución de la República, norma suprema del \
      Estado, se aplica directamente por los tribunales, los que la emplean para la \
      interpretación e integración de las leyes; se abstienen de observar las disposiciones \
      normativas que se le opongan; dejan sin efecto, en los procesos que conocen, los actos que \
      la restrinjan o menoscaben; el Consejo de Gobierno del Tribunal Supremo Popular promueve la \
      interpretación general y obligatoria de las leyes, su modificación, revocación o \
      declaración de inconstitucionalidad, según la ley;" }

/-- Ley 140/2021, sixth final provision: the day the law came into force. -/
def jstart : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-final-sexta"
    version := "2022-01-01", language := "es"
    quote := "Esta Ley entra en vigor el primero de enero de 2022." }

/-- Ley 153/2022, on the amparo of constitutional rights, article 6, opening words: what is kept out
of that jurisdiction. -/
def p6 : Cite :=
  { source := "CU", provision := "goc-2022-734-o74/articulo-6", version := "2022-07-15"
    language := "es"
    quote := "Se excluyen de esta jurisdicción:" }

/-- Ley 153/2022, article 6 b): the declaration that laws are unconstitutional is kept out. -/
def p6declaration : Cite :=
  { source := "CU", provision := "goc-2022-734-o74/articulo-6", version := "2022-07-15"
    language := "es"
    quote := "b) la declaración de inconstitucionalidad de las leyes y otros actos normativos;" }

/-- Ley 153/2022, article 7: courts decide the case even where they see a norm contrary to the
Constitution. -/
def p7 : Cite :=
  { source := "CU", provision := "goc-2022-734-o74/articulo-7", version := "2022-07-15"
    language := "es"
    quote := "Los tribunales están obligados a resolver, inexorablemente, los asuntos que se les \
      presenten, aun cuando en ellos aprecien la existencia de una disposición normativa que se \
      contraponga a la Constitución de la República, de forma total o parcial, sin perjuicio de \
      comunicarlo al Consejo de Gobierno del Tribunal Supremo Popular al efecto de que este, de \
      estimarlo pertinente, promueva, ante el órgano correspondiente, la suspensión, revocación, \
      modificación o declaración de inconstitucionalidad de aquella, conforme a lo establecido en \
      la ley." }

/-- Ley 153/2022, sole final provision: the law came into force from its publication. -/
def pstart : Cite :=
  { source := "CU", provision := "goc-2022-734-o74/disposicion-final-unica"
    version := "2022-07-15", language := "es"
    quote := "La presente Ley entra en vigor a partir de su publicación en la Gaceta Oficial de \
      la República de Cuba." }

/-- Where a power of a court to review laws was searched for, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at a4f30a4, every provision of the 41 norms: constitucionalidad, \
    inconstitucional, control constitucional, norma suprema, norma jurídica suprema, supremacía \
    constitucional, se abstien, se le opongan, que se opong, se contrapon, directamente por los \
    tribunales, aplicación directa, disposición normativa",
   "text mirror, CU at a4f30a4, every provision of the 41 norms: tribunal, juez or jueces in one \
    sentence with Constitución or constitucional"]

/-- Whether the courts' duty to abstain from norms contrary to the Constitution reaches laws. -/
def reachesLaws : Blocker :=
  .human j13 "se abstienen de observar las disposiciones normativas que se le opongan"
    "Whether the «disposiciones normativas» that the courts abstain from observing include a law \
    of the National Assembly. If they do, every court sets a law contrary to the Constitution \
    aside in the case before it, beside the Assembly's control. If they do not, a court applies \
    the law until the Assembly declares it unconstitutional, and no court reviews laws. Article \
    165 of the Constitution calls a law a «disposición normativa»; article 108 e) gives the \
    control of laws to the Assembly, article 150 has judges obey only the law, and for laws this \
    paragraph has the Consejo de Gobierno promote the declaration of unconstitutionality."

/-- The same point since the law on the amparo, whose articles 6 b) and 7 bear on it and leave it
open. -/
def stillOpen : Blocker :=
  .human j13 "se abstienen de observar las disposiciones normativas que se le opongan"
    "Whether the «disposiciones normativas» that the courts abstain from observing include a law \
    of the National Assembly. If they do, every court sets a law contrary to the Constitution \
    aside in the case before it, beside the Assembly's control. If they do not, a court applies \
    the law until the Assembly declares it unconstitutional, and no court reviews laws. Article 7 \
    of the Ley 153/2022 has courts decide the case even where they see a «disposición normativa» \
    contrary to the Constitution, and lets them report it to the Consejo de Gobierno, but does \
    not say whether they apply it or set it aside. Article 6 b) keeps the declaration that a law \
    is unconstitutional out of the amparo, and does not say what a court does with the law in its \
    case. Article 165 of the Constitution calls a law a «disposición normativa»; article 108 e) \
    gives the control of laws to the Assembly, article 150 has judges obey only the law, and for \
    laws article 13.1 a) has the Consejo de Gobierno promote the declaration of \
    unconstitutionality."

/-- The rule under the Constitution alone: the National Assembly, not a court, reviews laws. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "assembly-reviews-laws"
        summary := "Any law of the National Assembly, until the law on the Assembly of 2019."
        basis := [a108, a108control]
        searched := searches
        outcome := fun _ _ =>
          .notApplicable
            "No court reviews laws: the National Assembly controls their constitutionality."
            [a108, a108control] } }

/-- The rule from the law on the National Assembly, which sets the procedure of its control, until
the law on the courts of 2021. -/
def underLey131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "assembly-reviews-laws-since-ley-131"
        summary := "Any law of the National Assembly, from the law on the Assembly of 2019 until \
          the law on the courts of 2021."
        basis := [a108, a108control, n152, n164]
        searched := searches
        outcome := fun _ _ =>
          .notApplicable
            "No court reviews laws: the National Assembly controls their constitutionality."
            [a108, a108control, n152, n164] } }

/-- The rule from the law on the courts of 2021 until the law on the amparo: whether the courts set
laws aside is left to a person. -/
def underLey140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2022, month := 7, day := 14 } }
    general :=
      { name := "courts-and-laws-since-ley-140"
        summary := "Any law of the National Assembly, from the law on the courts of 2021 until \
          the law on the amparo of constitutional rights."
        basis := [a108, a108control, a150, a165, n152, n164, j13, jstart]
        searched := searches
        outcome := fun _ _ => .undetermined [reachesLaws] } }

/-- The rule since the law on the amparo of constitutional rights, which leaves the same point to a
person. -/
def sinceAmparo : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 7, day := 15 } }
    general :=
      { name := "courts-and-laws-since-amparo"
        summary := "Any law of the National Assembly, since the law on the amparo of \
          constitutional rights."
        basis :=
          [a108, a108control, a150, a165, n152, n164, j13, p6, p6declaration, p7, pstart]
        searched := searches
        outcome := fun _ _ => .undetermined [stillOpen] } }

/-- Cuba's judicial-review cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underConstitution, underLey131, underLey140, sinceAmparo] }

end OWL.World.CU.Cells.GovPowersJudicialReview
