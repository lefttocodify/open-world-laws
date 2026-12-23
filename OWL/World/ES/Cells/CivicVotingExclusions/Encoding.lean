import OWL.World.ES.Cells.CivicVotingExclusions.Local

/-!
# Spain's exclusion from voting: the encoding

Article 68.5 of the Constitution makes electors of the Spaniards in full use of their political
rights, so the headline is a qualified vote. Until 20 June 1985 the eighth transitional
provision held elections under the earlier electoral rules, the Real Decreto-ley 20/1977, which
gives the vote to the Spaniards of age who are in the census and in full use of their civil and
political rights, and takes it for every electoral offence. Who is in the census is a matter for
rules that the decree keeps, and until 23 May 1996 the penalties on the vote were those of the
Penal Code of 1973. The text mirror holds neither, so until 20 June 1985 the whole answer is a gap
for both, and until 23 May 1996 a gap for that Code.

From 24 May 1996 article 3 of the Organic Law on the General Electoral Regime says who lacks the
vote: those sentenced by a final judgment to the penalty of losing it, for as long as they serve
it; those whom a final judgment declares incapable and expressly without the vote; and those
committed to a psychiatric hospital with a judge's authorisation that says the same. On that day
the Penal Code of 1995 repealed the words by which article 137 took the vote for every electoral
offence, and the Code's own penalties reach only standing for election. For an offence committed
before, its first transitional provision keeps the earlier Code, so the answer for those sentenced
under it stays a gap. From 7 December 2018
the last two groups are gone. No text leaves prisoners as such, citizens abroad, the armed
forces, the police, naturalised citizens, ministers of religion or those who cannot read out of
the vote.
-/

namespace OWL.World.ES.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- Constitution, article 68.5: the electors are the Spaniards in full use of their political
rights. -/
def c68 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-68", version := "1978-12-29"
    language := "es"
    quote := "Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos \
      políticos." }

/-- Constitution, eighth transitional provision, paragraph 3: until a law develops articles 68
and 69, elections follow the rules in force before. -/
def cdt8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-octava"
    version := "1978-12-29", language := "es"
    quote := "En caso de disolución, de acuerdo con lo previsto en el artículo 115, y si no se \
      hubiera desarrollado legalmente lo previsto en los artículos 68 y 69, serán de aplicación \
      en las elecciones las normas vigentes con anterioridad" }

/-- Real Decreto-ley 20/1977, article 2.Uno, as first published: the vote of the Spaniards of age
who are in the census and in full use of their civil and political rights. -/
def d2 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-2", version := "1977-03-24"
    language := "es"
    quote := "Serán electores todos los españoles mayores de edad incluidos en el Censo y que se \
      hallen en pleno uso de sus derechos civiles y políticos." }

/-- Real Decreto-ley 20/1977, article 80, as first published: every electoral offence carries the
loss of the right to vote and to stand. -/
def d80 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-80", version := "1977-03-24"
    language := "es"
    quote := "Por todos los delitos a que se refiere este título se impondrán además de la pena \
      señalada en los artículos siguientes, la de inhabilitación especial para el derecho de \
      sufragio activo y pasivo." }

/-- Real Decreto-ley 20/1977, fourth transitional provision, as first published: the revision of
the census goes on under the rules that governed it. -/
def dt4 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/disposicion-transitoria-cuarta"
    version := "1977-03-24", language := "es"
    quote := "La revisión del Censo proseguirá de acuerdo con las normas que ahora la rigen" }

/-- Organic Law 5/1985 on the general electoral regime, article 2.1, as first worded: the vote
belongs to the Spaniards of age whom article 3 does not leave out. -/
def l2y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-2", version := "1985-06-21"
    language := "es"
    quote := "El derecho de sufragio corresponde a los españoles mayores de edad que no estén \
      comprendidos en ninguno de los supuestos previstos en el artículo siguiente." }

/-- The electoral law, article 2.1, as worded from 30 January 2011, in the same words. -/
def l2y2011 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-2", version := "2011-01-30"
    language := "es"
    quote := "El derecho de sufragio corresponde a los españoles mayores de edad que no estén \
      comprendidos en ninguno de los supuestos previstos en el artículo siguiente." }

/-- The electoral law, article 3.1 a), as first worded: those sentenced to lose the vote lack it
while they serve the penalty. -/
def l3a1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-3", version := "1985-06-21"
    language := "es"
    quote := "Carecen de derecho de sufragio: a) Los condenados por sentencia judicial firme a la \
      pena principal o accesoria de privación del derecho de sufragio durante el tiempo de su \
      cumplimiento." }

/-- The electoral law, article 3.1 b), as first worded: those declared incapable, where the
judgment expressly takes the vote. -/
def l3b : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-3", version := "1985-06-21"
    language := "es"
    quote := "Los declarados incapaces en virtud de sentencia judicial firme, siempre que la misma \
      declare expresamente la incapacidad para el ejercicio del derecho de sufragio." }

/-- The electoral law, article 3.1 c), as first worded: those committed to a psychiatric
hospital, where the judge's authorisation expressly takes the vote. -/
def l3c : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-3", version := "1985-06-21"
    language := "es"
    quote := "Los internados en un hospital psiquiátrico con autorización judicial, durante el \
      período que dure su internamiento siempre que en la autorización el Juez declare \
      expresamente la incapacidad para el ejercicio del derecho de sufragio." }

/-- The electoral law, article 3.1 a), as worded from 7 December 2018, in the same words. -/
def l3a2018 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-3", version := "2018-12-07"
    language := "es"
    quote := "Carecen de derecho de sufragio: a) Los condenados por sentencia judicial firme a la \
      pena principal o accesoria de privación del derecho de sufragio durante el tiempo de su \
      cumplimiento." }

/-- The electoral law, article 137, as first worded: every electoral offence carries the loss of
the right to vote and to stand. The Penal Code of 1995 repealed the words on the vote. -/
def l137 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/acientotreintaysiete", version := "1985-06-21"
    language := "es"
    quote := "Por todos los delitos a que se refiere este capítulo se impondrá, además de la pena \
      señalada en los artículos siguientes, la de inhabilitación especial para el derecho del \
      sufragio activo y pasivo." }

/-- The Penal Code of 1995, first transitional provision: an offence committed until the day the
Code came into force is judged under the laws it repeals. -/
def p1 : Cite :=
  { source := "ES", provision := "boe-a-1995-25444/disposicion-transitoria-primera"
    version := "1996-05-24", language := "es"
    quote := "Los delitos y faltas cometidos hasta el día de la entrada en vigor de este Código se \
      juzgarán conforme al cuerpo legal y demás leyes penales especiales que se derogan." }

/-- The rules on the revision of the census that the decree of 1977 keeps, which the mirror does
not hold. -/
def census : Blocker :=
  .gap "the rules on the revision of the census of voters to which the fourth transitional \
    provision of the Real Decreto-ley 20/1977 of 18 March sends («las normas que ahora la \
    rigen»), so far as they were in force from 29 December 1978 to 20 June 1985, which the text \
    mirror does not hold: which citizens were in the census, outside which article 2 of the \
    decree gives no one the vote"

/-- The Penal Code of 1973, in force until 23 May 1996, which the text mirror does not hold. -/
def code1973 : Blocker :=
  .gap "the Penal Code published by the Decreto 3096/1973 of 14 September, so far as it was in \
    force, which the text mirror does not hold"

/-- The Penal Code of 1973, as it goes on being applied to an offence committed while it was in
force, which the text mirror does not hold. -/
def code1973later : Blocker :=
  .gap "the Penal Code published by the Decreto 3096/1973 of 14 September, which the first \
    transitional provision of the Penal Code of 1995 keeps for the offences committed until the \
    day that Code came into force, unless its own provisions are more favourable to the \
    offender, and which the text mirror does not hold: which of its penalties took the vote"

/-- Where the law was searched for a provision that leaves prisoners out of the vote, and for
what. -/
abbrev prisonSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording: sufragio activo, \
    privación del derecho de sufragio",
   "text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: preso, presos, recluso, reclusos, internos, penitenciari, privados de \
    libertad"]

/-- Where the law was searched, from 7 December 2018, for a provision that leaves people under
guardianship or without legal capacity out of the vote, and for what. -/
abbrev guardianshipSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: incapa, discapacidad, tutela, curatela, internad, psiquiátric"]

/-- Where the law was searched for a provision that leaves citizens abroad out of the vote, and
for what. -/
abbrev abroadSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: extranjero, residentes-ausentes, residentes ausentes, fuera del \
    territorio"]

/-- Where the law was searched for a provision that leaves the armed forces or the police out of
the vote, and for what. -/
abbrev forcesSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: Fuerzas Armadas, militar, Policía, Guardia Civil, Cuerpos de \
    Seguridad"]

/-- Where the law was searched for a provision that leaves naturalised citizens out of the vote,
and for what. -/
abbrev naturalisedSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: naturaliza, nacionalidad adquirida, carta de naturaleza"]

/-- Where the law was searched for a provision that leaves ministers of religion out of the vote,
and for what. -/
abbrev clergySearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: ministro de culto, ministros de culto, clérig, sacerdot, religios"]

/-- Where the law was searched for a provision that leaves those who cannot read and write out
of the vote, and for what. -/
abbrev readSearches : List String :=
  ["text mirror, ES at 9d06deb, the 33 norms, every provision and wording that has sufragio, \
    elector, voto or votar: analfabet, no sepan leer, saber leer"]

/-- The group of article 3.1 c), which the checklist does not name. -/
def committed : Group :=
  .other "Los internados en un hospital psiquiátrico con autorización judicial"

/-- Every kind on the checklist from 24 May 1996 to 6 December 2018. -/
def conditions1996 : Kind → Accounted
  | .prisoners => .searched prisonSearches
  | .convicted => .found .narrows [l3a1985]
  | .underGuardianship => .found .narrows [l3b]
  | .abroad => .searched abroadSearches
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Every kind on the checklist from 7 December 2018. -/
def conditions2018 : Kind → Accounted
  | .prisoners => .searched prisonSearches
  | .convicted => .found .narrows [l3a2018]
  | .underGuardianship => .searched guardianshipSearches
  | .abroad => .searched abroadSearches
  | .military => .searched forcesSearches
  | .police => .searched forcesSearches
  | .naturalised => .searched naturalisedSearches
  | .clergy => .searched clergySearches
  | .illiterate => .searched readSearches

/-- Before the electoral law: the decree of 1977, while the rules on the census that it keeps and
the Penal Code of 1973 are not in the mirror. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "electores"
        summary := "Any citizen of voting age, under the electoral decree of 1977 and the Penal \
          Code of 1973."
        basis := [c68, cdt8, d2, d80, dt4]
        outcome := fun _ _ => .undetermined [code1973, census] } }

/-- The electoral law, while the Penal Code of 1973, which the mirror does not hold, gave the
penalties on the vote. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 },
                 stop := some { year := 1996, month := 5, day := 23 } }
    general :=
      { name := "electores"
        summary := "Any citizen of voting age, under the electoral law and the Penal Code of 1973."
        basis := [c68, l2y1985, l3a1985, l3b, l3c, l137]
        outcome := fun _ _ => .undetermined [code1973] } }

/-- From 24 May 1996, those sentenced under the Penal Code of 1973: whether a penalty of theirs
takes the vote is for that Code. -/
def earlier1996 : Exception Local Answer :=
  { name := "code-of-1973"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1973 still applies."
    basis := [l2y1985, l3a1985, p1]
    applies := fun _ l => l.earlierCode
    outcome := fun _ _ => .undetermined [code1973later] }

/-- The electoral law, under the Penal Code of 1995, which repealed the words of article 137 on the
vote. -/
def since1996 : Rule Local Answer :=
  { inForce := { start := { year := 1996, month := 5, day := 24 },
                 stop := some { year := 2018, month := 12, day := 6 } }
    general :=
      { name := "electores"
        summary := "Any citizen of voting age, under the electoral law and the Penal Code of 1995."
        basis := [c68, l2y1985, l3a1985, l3b, l3c]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c68]
              conditions := conditions1996
              effective :=
                .determined
                  { groups :=
                      [{ group := .convicted, condition := .determined .byCourt [l3a1985] },
                       { group := .underGuardianship, condition := .determined .byCourt [l3b] },
                       { group := committed, condition := .determined .byCourt [l3c] }] }
                  [l2y1985, l3a1985, l3b, l3c] }
            [c68, l2y1985, l3a1985, l3b, l3c] }
    exceptions := [earlier1996] }

/-- The same people, under article 3 as worded from 7 December 2018. -/
def earlier2018 : Exception Local Answer :=
  { name := "code-of-1973"
    summary := "A citizen sentenced for an offence to which the Penal Code of 1973 still applies."
    basis := [l2y2011, l3a2018, p1]
    applies := fun _ l => l.earlierCode
    outcome := fun _ _ => .undetermined [code1973later] }

/-- The electoral law, from the day its article 3 lost letters b) and c). -/
def since2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 12, day := 7 } }
    general :=
      { name := "electores"
        summary := "Any citizen of voting age, once article 3 of the electoral law lost letters b) \
          and c)."
        basis := [c68, l2y2011, l3a2018]
        outcome := fun _ _ =>
          .determined
            { headline := .determined .qualified [c68]
              conditions := conditions2018
              effective :=
                .determined
                  { groups :=
                      [{ group := .convicted, condition := .determined .byCourt [l3a2018] }] }
                  [l2y2011, l3a2018] }
            [c68, l2y2011, l3a2018] }
    exceptions := [earlier2018] }

/-- Spain's exclusion from voting cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { earlierCode := false }
    versions := [since1978, since1985, since1996, since2018] }

end OWL.World.ES.Cells.CivicVotingExclusions
