import OWL.World.CU.Cells.CivicVotingExclusions.Local

/-!
# Cuba's exclusion from voting: the encoding

Article 205 of the Constitution of 2019 gives the vote to Cubans over sixteen, except three groups:
those whose legal capacity a court has restricted by reason of disability, those a court has
disqualified, and those who do not meet the requirements of residence that the law sets. So the
headline is a qualified vote.

Until 12 July 2019 the electoral law is the Ley No. 72 of 1992, whose article 7 leaves out everyone
sentenced to imprisonment, and those serving a sentence in place of it. Whether they are all among
those a court has disqualified is left open: the Constitution does not say, and the mirror does not
hold the Penal Code of 1987. From 13 July 2019 the Ley 127/2019 repeats the three groups of the
Constitution and names no prisoner, so until 28 November 2022 the whole answer waits for that Code.

From 29 November 2022 the Penal Code, Ley 151/2022, attaches the loss of the vote to every sentence
of imprisonment, for the same time, and lets a court add it to some other sentences. So a person
sentenced to imprisonment who is out of prison is left out too, unless a court suspends the loss:
the cell lists them as a group of their own, in both determined versions. The Ley 152/2022, on the
execution of sentences, has the loss begin with the sentence and says how a court suspends it. For
an offence committed before, the earlier Code can still apply, and that class stays a gap.

A citizen without two years of effective residence before the election has no vote. Whether a
citizen who lives abroad still has that residence turns on presence or on acts that show a will to
stay, so it is left to a person.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- Constitution, article 205: the vote of Cubans over sixteen, and the three groups without it. -/
def c205 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "El voto es un derecho de los ciudadanos. Lo ejercen voluntariamente los cubanos, \
      hombres y mujeres, mayores de dieciséis años de edad, excepto: a) Las personas que por razón \
      de su discapacidad tengan restringido judicialmente el ejercicio de la capacidad jurídica; \
      b) los inhabilitados judicialmente; y c) los que no cumplan con los requisitos de residencia \
      en el país previstos en la ley." }

/-- Constitution, article 205 a): those whose legal capacity a court has restricted. -/
def c205a : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "Las personas que por razón de su discapacidad tengan restringido judicialmente el \
      ejercicio de la capacidad jurídica" }

/-- Constitution, article 205 b): those a court has disqualified. -/
def c205b : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "los inhabilitados judicialmente" }

/-- Constitution, article 205 c): those without the residence that the law requires. -/
def c205c : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "los que no cumplan con los requisitos de residencia en el país previstos en la ley" }

/-- Ley 72/1992, article 6 b): two years of permanent residence before the elections. -/
def l6b : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-6", version := "1992-11-02"
    language := "es"
    quote := "ser residente permanente en el país por un período no menor de dos (2) años antes de \
      las elecciones" }

/-- Ley 72/1992, article 7 a): those a court has declared without mental capacity. -/
def l7a : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "Están incapacitados para ejercer el derecho de sufragio activo, las personas que \
      estuvieren comprendidas en los casos siguientes: a) los incapacitados mentales, previa \
      declaración judicial de su incapacidad;" }

/-- Ley 72/1992, article 7 b): everyone sentenced to imprisonment, even on conditional release. -/
def l7b : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los sancionados a privación de libertad, aun cuando se encuentren disfrutando de \
      libertad condicional, licencia extrapenal o gozando de pase;" }

/-- Ley 72/1992, article 7 c): those serving a sentence in place of imprisonment. -/
def l7c : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los que se encuentren cumpliendo una sanción subsidiaria de la privación de \
      libertad;" }

/-- Ley 72/1992, article 7 ch): those a court sentenced to lose their political rights. -/
def l7ch : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-7", version := "1992-11-02"
    language := "es"
    quote := "los que hayan sido sancionados a privación de sus derechos políticos, durante el \
      tiempo establecido por los Tribunales, como sanción accesoria, a partir del cumplimiento de \
      su sanción principal." }

/-- Ley 127/2019, article 7 c): two years of effective residence before the elections. -/
def e7c : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-7", version := "2019-07-13"
    language := "es"
    quote := "tener residencia efectiva en el país por un período no menor de dos (2) años antes \
      de las elecciones" }

/-- Ley 127/2019, article 8 a): those whose legal capacity a court has restricted. -/
def e8a : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "El derecho al sufragio activo no se ejerce por aquellas personas que: a) Por razón \
      de su discapacidad tengan restringido judicialmente el ejercicio de la capacidad jurídica;" }

/-- Ley 127/2019, article 8 b): those a court has disqualified. -/
def e8b : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "estén inhabilitadas judicialmente" }

/-- Ley 127/2019, article 8 c): those without the residence that the law requires. -/
def e8c : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-8", version := "2019-07-13"
    language := "es"
    quote := "no cumplan con el requisito de residencia en el país previsto en esta Ley." }

/-- Ley 127/2019, article 9.2: how effective residence is told. -/
def e9 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-9", version := "2019-07-13"
    language := "es"
    quote := "A los efectos de esta Ley la residencia efectiva se determina a partir de la \
      presencia física del ciudadano en el territorio nacional o de los actos que evidencien su \
      voluntad de permanecer en el mismo como su domicilio permanente." }

/-- Ley 151/2022, article 3.1: the penal law of the day of the offence applies, unless the new one
is more favourable. -/
def p3 : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-3", version := "2022-11-29"
    language := "es"
    quote := "La ley penal aplicable es la vigente en el momento de la comisión del delito, no \
      obstante, esta Ley es de aplicación al hecho delictivo cometido con anterioridad a su \
      vigencia si es más favorable al imputado o acusado." }

/-- Ley 151/2022, article 42.1 a): the loss of rights takes the vote. -/
def p42loss : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "La sanción accesoria de privación de derechos comprende: a) La pérdida del derecho \
      al sufragio activo y pasivo;" }

/-- Ley 151/2022, article 42.2: a court may add it to a suspended sentence or to a sentence served
outside prison. -/
def p42may : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "El tribunal puede imponerla cuando la privativa de libertad sea remitida \
      condicionalmente, o cuando se trate de las sanciones alternativas de reclusión domiciliaria, \
      trabajo correccional sin internamiento, servicio en beneficio de la comunidad y limitación \
      de libertad" }

/-- Ley 151/2022, article 42.3: it always goes with imprisonment, for the same time. -/
def p42always : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "Cuando la sanción impuesta sea la de privación de libertad o trabajo correccional \
      con internamiento, siempre se aplica la sanción accesoria de privación de derechos, y su \
      duración es por un término igual al de la principal." }

/-- Ley 151/2022, article 42.4: a court may suspend it for a person who is at liberty. -/
def p42lift : Cite :=
  { source := "CU", provision := "goc-2022-861-o93/articulo-42", version := "2022-11-29"
    language := "es"
    quote := "En los casos en los que el tribunal haya impuesto la sanción de privación de \
      derechos, puede suspender su ejecución, en lo relativo al ejercicio del sufragio activo o \
      del derecho a ocupar cargo de dirección, siempre que el sancionado esté en libertad y la \
      naturaleza del hecho por el que fue condenado lo haga razonable." }

/-- Ley 152/2022, article 64: the loss of rights begins with the main sentence. -/
def x64 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-64", version := "2022-11-29"
    language := "es"
    quote := "La sanción accesoria de privación de derechos comienza a cumplirse conjuntamente \
      con la sanción principal." }

/-- Ley 152/2022, article 160: a court may suspend the loss of the vote on request, and when it
grants early release. -/
def x160 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-160", version := "2022-11-29"
    language := "es"
    quote := "El tribunal competente, previa solicitud, puede suspender la aplicación de la \
      sanción accesoria de privación de derechos en lo relativo al ejercicio del sufragio activo, \
      o a ocupar cargos de dirección; asimismo, al resolver las solicitudes de otorgamiento de \
      los beneficios de excarcelación anticipada, puede disponerlo en la resolución que dicte." }

/-- Ley 152/2022, article 161: what the court weighs before it suspends the loss. -/
def x161 : Cite :=
  { source := "CU", provision := "goc-2022-862-o94/articulo-161", version := "2022-11-29"
    language := "es"
    quote := "Para conceder la suspensión de la aplicación de la sanción accesoria de privación \
      de derechos en lo relativo al ejercicio del sufragio activo o a ocupar cargos de dirección, \
      el tribunal valora la índole del delito, su repercusión social y las características \
      personales del sancionado." }

/-- The Penal Code of 1987, in force until 28 November 2022, which the mirror does not hold. -/
def code1987 : Blocker :=
  .gap "the Ley No. 62 of 29 December 1987, «Código Penal», so far as it was in force until 28 \
    November 2022, which the first final provision of the Ley 151/2022 repealed, and which the \
    text mirror does not hold: which of its sentences took the vote"

/-- The Penal Code of 1987, as it goes on being applied to an offence committed while it was in
force, which the mirror does not hold. -/
def code1987later : Blocker :=
  .gap "the Ley No. 62 of 29 December 1987, «Código Penal», which article 3.1 of the Ley 151/2022 \
    keeps for the offences committed while it was in force, unless the Ley 151/2022 is more \
    favourable, and which the text mirror does not hold: which of its sentences took the vote"

/-- The migration law, in force until 31 October 2026, which the mirror does not hold. -/
def migration : Blocker :=
  .gap "the Ley 1312 of 20 September 1976, «Ley de Migración», with the decretos-leyes 302 of 2012 \
    and 327 of 2015, so far as they were in force, which the third final provision of the Ley \
    171/2024 repealed, and which the text mirror does not hold: when a citizen who lives abroad is \
    still a permanent resident of the country, as article 6 b) of the Ley No. 72 of 1992 asks"

/-- Until 12 July 2019, whether article 205 b) covers everyone whom article 7 b) and c) of the Ley
No. 72 leaves out. -/
def disqualified : Blocker :=
  .human c205b "inhabilitados judicialmente"
    "Article 7 b) and c) of the Ley No. 72 of 1992 takes the vote from everyone sentenced to \
    imprisonment, and from everyone serving a sentence in place of it. Article 205 of the \
    Constitution leaves out, among those sentenced, only the judicially disqualified. It does not \
    say whether a court's sentence is enough for that, or whether the court must itself impose the \
    loss of the vote."

/-- From 29 November 2022, whether a citizen who lives abroad has effective residence in Cuba. -/
def residence : Blocker :=
  .human e9 "los actos que evidencien su voluntad de permanecer en el mismo como su domicilio \
    permanente"
    "Article 9.2 of the Ley 127/2019 tells effective residence by presence in the country or by \
    acts that show a will to stay there as a permanent home, and does not say which acts are \
    enough. So whether a citizen who lives abroad keeps it, and has the vote, is for a person to \
    judge."

/-- Where the law was searched for a provision that leaves the armed forces or the police out of
the vote, and for what. -/
abbrev forcesSearches : List String :=
  ["text mirror, CU at 2ec1fe8, the 58 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: instituciones \
    armadas, institutos armados, Fuerzas Armadas, militar, policía, Ministerio del Interior"]

/-- Where the law was searched for a provision that leaves naturalised citizens out of the vote,
and for what. -/
abbrev naturalisedSearches : List String :=
  ["text mirror, CU at 2ec1fe8, the 58 norms, every provision and wording: naturaliza"]

/-- Where the law was searched for a provision that leaves ministers of religion out of the vote,
and for what. -/
abbrev clergySearches : List String :=
  ["text mirror, CU at 2ec1fe8, the 58 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: religi, culto, \
    sacerdo, iglesia, clérig"]

/-- Where the law was searched for a provision that leaves those who cannot read and write out of
the vote, and for what. -/
abbrev readSearches : List String :=
  ["text mirror, CU at 2ec1fe8, the 58 norms, every provision and wording that has sufragio, \
    elector, voto, votar, votación, elección, elegir, referendo or plebiscito: analfabet, \
    alfabetiz, leer, escribir, nivel de instrucción"]

/-- The group of article 205 c), which the checklist does not name. -/
def nonresident : Group :=
  .other "los que no cumplan con los requisitos de residencia en el país previstos en la ley"

/-- The group of article 7 c) of the Ley No. 72, which the checklist does not name. -/
def subsidiary : Group :=
  .other "los que se encuentren cumpliendo una sanción subsidiaria de la privación de libertad"

/-- Those whom article 7 b) of the Ley No. 72 leaves out though they are out of prison. -/
def released2019 : Group :=
  .other "los sancionados a privación de libertad que se encuentren disfrutando de libertad \
    condicional, licencia extrapenal o gozando de pase"

/-- Those to whose sentence article 42.3 of the Ley 151/2022 always joins the loss of the vote, and
who are at liberty, as article 42.4 says. -/
def released2022 : Group :=
  .other "los sancionados a privación de libertad o trabajo correccional con internamiento que \
    estén en libertad"

/-- Every kind on the checklist until 12 July 2019. -/
def conditions2019 : Kind → Accounted
  | .prisoners => .found .narrows [l7b]
  | .convicted => .found .narrows [c205b, l7b, l7c, l7ch]
  | .underGuardianship => .found .narrows [c205a, l7a]
  | .abroad => .found .narrows [c205c, l6b]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist from 29 November 2022. -/
def conditions2022 : Kind → Accounted
  | .prisoners => .found .narrows [c205b, e8b, p42loss, p42always]
  | .convicted => .found .narrows [c205b, e8b, p42loss, p42may, p42always]
  | .underGuardianship => .found .narrows [c205a, e8a]
  | .abroad => .found .narrows [c205c, e7c, e8c]
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- The Constitution, with the electoral law of 1992. -/
def fromConstitution : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the Constitution and the electoral law of \
          1992."
        basis := [c205, l6b, l7a, l7b, l7c, l7ch]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c205]
              conditions := conditions2019
              effective :=
                .determined
                  { groups :=
                      [{ group := .prisoners, condition := .undetermined [disqualified, code1987] },
                       { group := released2019,
                         condition := .undetermined [disqualified, code1987] },
                       { group := subsidiary, condition := .undetermined [disqualified, code1987] },
                       { group := .convicted, condition := .determined .byCourt [c205b, l7ch] },
                       { group := .underGuardianship,
                         condition := .determined .all [c205a, l7a] },
                       { group := .abroad, condition := .undetermined [migration] },
                       { group := nonresident, condition := .determined .all [c205c, l6b] }] }
                  [c205, l6b, l7a, l7b, l7c, l7ch] }
            [c205, l6b, l7a, l7b, l7c, l7ch] } }

/-- The electoral law of 2019, while the Penal Code of 1987, which the mirror does not hold, said
which sentences took the vote. -/
def fromElectoralLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 },
                 stop := some { year := 2022, month := 11, day := 28 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the electoral law of 2019 and the Penal Code \
          of 1987."
        basis := [c205, e7c, e8a, e8b, e8c, e9]
        outcome := fun _ _ => .undetermined [code1987] } }

/-- From 29 November 2022, those sentenced for an offence to which the Penal Code of 1987 still
applies: whether their sentence takes the vote is for that Code. -/
def earlier : Exception Local Answer :=
  { name := "code-of-1987"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1987 still applies."
    basis := [c205b, e8b, p3]
    applies := fun _ l => l.earlierCode
    outcome := fun _ _ => .undetermined [code1987later] }

/-- The electoral law of 2019, under the Penal Code of 2022. -/
def fromPenalCode : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 11, day := 29 } }
    general :=
      { name := "citizens-over-sixteen"
        summary := "Any citizen of voting age, under the electoral law of 2019 and the Penal Code \
          of 2022."
        basis :=
          [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160, x161]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c205]
              conditions := conditions2022
              effective :=
                .determined
                  { groups :=
                      [{ group := .prisoners,
                         condition :=
                           .determined .all [c205b, e8b, p42loss, p42always, p42lift, x64] },
                       { group := released2022,
                         condition :=
                           .determined .all
                             [c205b, e8b, p42loss, p42always, p42lift, x64, x160, x161] },
                       { group := .convicted,
                         condition :=
                           .determined .byCourt
                             [c205b, e8b, p42loss, p42may, p42lift, x160, x161] },
                       { group := .underGuardianship,
                         condition := .determined .all [c205a, e8a] },
                       { group := .abroad, condition := .undetermined [residence] },
                       { group := nonresident,
                         condition := .determined .all [c205c, e7c, e8c] }] }
                  [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160,
                    x161] }
            [c205, e7c, e8a, e8b, e8c, e9, p42loss, p42may, p42always, p42lift, x64, x160, x161] }
    exceptions := [earlier] }

/-- Cuba's exclusion from voting cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { earlierCode := false }
    versions := [fromConstitution, fromElectoralLaw, fromPenalCode] }

end OWL.World.CU.Cells.CivicVotingExclusions
