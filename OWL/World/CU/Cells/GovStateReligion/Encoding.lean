import OWL.World.CU.Cells.GovStateReligion.Local

/-!
# Cuba's state religion: the encoding

Article 15 of the Constitution of 2019 says that the Cuban State is secular and that religious
institutions are separate from it, so the State has no religion. No provision that the text mirror
holds requires a belief for any office, and none forbids such a requirement in so many words:
whether articles 42, 57 and 80 h) forbid it is left to a person.

Articles 147, 188, 207 and 214 leave requirements for offices to the law, so the versions follow
those laws: Ley 127/2019 on elections from 13 July 2019, Ley 132/2019 on the municipal assemblies
from 16 January 2020, and Ley 140/2021 on the courts from 1 January 2022. None requires a belief.
The laws they repealed are not in the mirror, and are a gap for the days before each.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- Constitution, article 15, second paragraph: the State is secular, and religious institutions
are separate from it. -/
def a15 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-15", version := "2019-04-10"
    language := "es"
    quote := "El Estado cubano es laico. En la República de Cuba las instituciones religiosas y \
      asociaciones fraternales están separadas del Estado y todas tienen los mismos derechos y \
      deberes." }

/-- Constitution, article 42, first paragraph: equality before the law, with no discrimination on
grounds of religious belief. -/
def a42 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-42", version := "2019-04-10"
    language := "es"
    quote := "Todas las personas son iguales ante la ley, reciben la misma protección y trato de \
      las autoridades y gozan de los mismos derechos, libertades y oportunidades, sin ninguna \
      discriminación por razones de sexo, género, orientación sexual, identidad de género, edad, \
      origen étnico, color de la piel, creencia religiosa, discapacidad, origen nacional o \
      territorial, o cualquier otra condición o circunstancia personal que implique distinción \
      lesiva a la dignidad humana." }

/-- Constitution, article 57: the right to profess religious beliefs or none. -/
def a57 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-57", version := "2019-04-10"
    language := "es"
    quote := "Toda persona tiene derecho a profesar o no creencias religiosas, a cambiarlas y a \
      practicar la religión de su preferencia, con el debido respeto a las demás y de conformidad \
      con la ley." }

/-- Constitution, article 80, opening words: the right of Cuban citizens to take part in the power
of the State, in keeping with the Constitution and the laws. -/
def a80 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-80", version := "2019-04-10"
    language := "es"
    quote := "Los ciudadanos cubanos tienen derecho a participar en la conformación, ejercicio y \
      control del poder del Estado; en razón a esto pueden, de conformidad con la Constitución y \
      las leyes:" }

/-- Constitution, article 80 h): to hold public functions and offices. -/
def a80offices : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-80", version := "2019-04-10"
    language := "es"
    quote := "h) desempeñar funciones y cargos públicos; y" }

/-- Ley 127/2019, the electoral law, article 11, opening words: who may be elected. Its items a) to
h) give the requirements of each elected office. -/
def e11 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "El ciudadano cubano en pleno goce de sus derechos civiles y políticos es elegible si \
      en cada caso cumple los requisitos siguientes:" }

/-- Ley 127/2019, the electoral law, article 25.1: the requirements for electoral authorities. -/
def e25 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-25", version := "2019-07-13"
    language := "es"
    quote := "Para ocupar responsabilidades como integrante de un Consejo Electoral, Comisión o \
      Mesa del Colegio Electoral se requiere estar en el pleno goce de los derechos civiles y \
      políticos, no ocupar cargos de elección popular y gozar de buen concepto público, según lo \
      establecido en esta Ley." }

/-- Ley 132/2019, on the municipal assemblies, article 14.1: the President and Vice-President are
elected under the requirements of the electoral law. -/
def m14 : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-14", version := "2020-01-16"
    language := "es"
    quote := "elige de entre sus delegados a su Presidente y Vicepresidente, de conformidad con \
      los requisitos y el procedimiento previsto en la Ley Electoral." }

/-- Ley 132/2019, article 14.2: the President proposes the Secretary, and the assembly votes. -/
def m14secretary : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-14", version := "2020-01-16"
    language := "es"
    quote := "una vez en posesión de su cargo el Presidente electo propone a quien debe ocupar el \
      cargo de Secretario, de no haber objeción, lo somete a votación ordinaria." }

/-- Ley 140/2021, on the courts, article 59.1, opening words: the general requirements for a
magistrate or a professional judge, which its items a) to c) give. -/
def j59 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-59", version := "2022-01-01"
    language := "es"
    quote := "Para ser elegido magistrado o juez profesional, se exigen los requisitos generales \
      siguientes:" }

/-- Ley 140/2021, article 60.1, opening words: the years of practice for the same offices. -/
def j60 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-60", version := "2022-01-01"
    language := "es"
    quote := "para ser elegido magistrado o juez profesional es necesario haber ejercido como \
      jurista o en la docencia en las facultades o carreras de Derecho durante:" }

/-- Ley 140/2021, article 124.1, opening words: the requirements for a lay judge, which its items
and article 124.2 give. -/
def j124 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-124", version := "2022-01-01"
    language := "es"
    quote := "Para desempeñar la función de juez lego, se requiere:" }

/-- Ley 140/2021, sixth final provision: the day the law came into force. -/
def jstart : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-final-sexta"
    version := "2022-01-01", language := "es"
    quote := "Esta Ley entra en vigor el primero de enero de 2022." }

/-- Where a requirement of a belief for an office was searched for, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at fe9b810, goc-2019-406-ex5, goc-2019-735-o60, goc-2020-48-ex5, \
    goc-2020-933-o89, goc-2021-1070-o137 and goc-2025-418-ex56, every provision: relig, \
    creencia, confesi, iglesia, católic, culto, laic, Dios, fe, profes, juram, jura, promet",
   "text mirror, CU at fe9b810, the same six norms, every provision: cargo, requisit, se \
    requiere, discrimina, ideolog, conciencia"]

/-- Whether the Constitution forbids an office to require a belief. -/
def forbidden : Blocker :=
  .human a42 "sin ninguna discriminación por razones de"
    "Whether article 42, with articles 57 and 80 h), forbids an office to require its holder to \
      profess a religion: no article requires a belief for any office, and none forbids such a \
      requirement in so many words."

/-- The electoral law in force until 12 July 2019, which the text mirror does not hold. -/
def electoral1992 : Blocker :=
  .gap "the Ley No. 72, Ley Electoral, of 29 October 1992, which was in force until the first \
    final provision of the Ley 127/2019 repealed it, and which the text mirror does not hold"

/-- The laws on the courts in force until 31 December 2021, which the text mirror does not hold. -/
def courts1997 : Blocker :=
  .gap "the requirements for the magistrates and judges, which article 147 of the Constitution \
    leaves to the law, before 1 January 2022: the Ley No. 82 of 11 July 1997, De los Tribunales \
    Populares, and the Decreto-Ley No. 195 of 23 August 1999, on the selection and election of \
    lay judges, which the fifth final provision of the Ley 140/2021 repealed, and which the text \
    mirror does not hold"

/-- The rules on the municipal assemblies in force until 15 January 2020, which the text mirror does
not hold. -/
def assemblies1995 : Blocker :=
  .gap "the requirements for the Secretary of a municipal assembly, which article 188 of the \
    Constitution leaves to the law, before 16 January 2020: the Reglamento of the municipal \
    assemblies of 13 September 1995, the one for the provinces of Artemisa and Mayabeque of 4 \
    October 2013, and the Ley No. 91 of 13 July 2000, De los Consejos Populares, which the first \
    final provision of the Ley 132/2019 repealed, and which the text mirror does not hold"

/-- The rule under the Constitution until the electoral law of 2019: a secular State, and whether an
office may require a belief left to a person, with the laws on offices missing from the mirror. -/
def underOldElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "secular-state"
        summary := "Cuba, whose State is secular, until the electoral law of 2019."
        basis := [a15, a42, a57, a80, a80offices]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, electoral1992, assemblies1995, courts1997] }
            [a15, a42, a57, a80, a80offices] } }

/-- The rule from the electoral law of 2019, whose requirements for offices name no belief, until
the law on the municipal assemblies: what is missing is the earlier rules on those assemblies and
the earlier law on the courts. -/
def underLey127 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "secular-state-since-ley-127"
        summary := "Cuba, whose State is secular, from the electoral law of 2019 until the law on \
          the municipal assemblies."
        basis := [a15, a42, a57, a80, a80offices, e11, e25]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, assemblies1995, courts1997] }
            [a15, a42, a57, a80, a80offices, e11, e25] } }

/-- The rule from the law on the municipal assemblies, which states no requirement of its own for
their officers, until the law on the courts: what is missing is the earlier law on the courts. -/
def underLey132 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "secular-state-since-ley-132"
        summary := "Cuba, whose State is secular, from the law on the municipal assemblies until \
          the law on the courts of 2021."
        basis := [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden, courts1997] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary] } }

/-- The rule since the law on the courts of 2021, whose requirements for judges name no belief: no
law that the Constitution leaves these requirements to is missing, and whether an office may require
a belief is left to a person. -/
def underLey140 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 1, day := 1 } }
    general :=
      { name := "secular-state-since-ley-140"
        summary := "Cuba, whose State is secular, since the law on the courts of 2021."
        basis :=
          [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124, jstart]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a15]
              tests := .undetermined [forbidden] }
            [a15, a42, a57, a80, a80offices, e11, e25, m14, m14secretary, j59, j60, j124,
              jstart] } }

/-- Cuba's state-religion cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [underOldElectoralLaw, underLey127, underLey132, underLey140] }

end OWL.World.CU.Cells.GovStateReligion
