import OWL.World.ES.Cells.CivicCompulsoryVoting.Local

/-!
# Spain's compulsory voting: the encoding

Article 23.1 of the Constitution gives citizens the right to take part in public affairs through
representatives chosen by universal suffrage, and article 68.5 makes electors of the Spaniards in
full use of their political rights. Until 20 June 1985 the eighth transitional provision held
elections under the earlier electoral rules, the Real Decreto-ley 20/1977. The decree gives the vote
to the Spaniards of age, punishes whoever presses them not to use that right or to use it against
their will, and repeals the earlier provisions on elections to the Cortes. It makes no one vote, and
a text that is silent leaves voting voluntary. From 21 June 1985 article 5 of the Organic Law on the
General Electoral Regime says that no one may be forced in the exercise of the vote, so voting is
voluntary.
-/

namespace OWL.World.ES.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- Constitution, article 23.1: citizens take part in public affairs through representatives
chosen by universal suffrage. -/
def c23 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-23", version := "1978-12-29"
    language := "es"
    quote := "Los ciudadanos tienen el derecho a participar en los asuntos públicos, directamente \
      o por medio de representantes, libremente elegidos en elecciones periódicas por sufragio \
      universal." }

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
who are in the census. -/
def d2 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-2", version := "1977-03-24"
    language := "es"
    quote := "Serán electores todos los españoles mayores de edad incluidos en el Censo y que se \
      hallen en pleno uso de sus derechos civiles y políticos." }

/-- Real Decreto-ley 20/1977, article 86.Uno, as first published: the vote is the electors' right,
and pressing them not to use it, or to use it against their will, is an offence. -/
def d86 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/articulo-86", version := "1977-03-24"
    language := "es"
    quote := "Quienes realicen actos, omisiones o manifestaciones contrarios a lo establecido en \
      esta Ley con el objeto de cohibir o ejercer presión sobre los electores para que no usen de \
      su derecho o lo ejerciten contra su voluntad votando o dejando de votar candidaturas \
      determinadas." }

/-- Real Decreto-ley 20/1977, third final provision, as first published: the earlier provisions on
elections to the Cortes are repealed. -/
def df3 : Cite :=
  { source := "ES", provision := "boe-a-1977-7445/disposicion-final-tercera"
    version := "1977-03-24", language := "es"
    quote := "Queda derogada la Ley de ocho de agosto de mil novecientos siete, así como cuantas \
      disposiciones se refieren a las elecciones a Cortes" }

/-- Organic Law 5/1985 on the general electoral regime, article 5: no one may be forced in the
exercise of the vote. -/
def l5 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-5", version := "1985-06-21"
    language := "es"
    quote := "Nadie puede ser obligado o coaccionado bajo ningún pretexto en el ejercicio de su \
      derecho de sufragio, ni a revelar su voto." }

/-- The electoral law, article 2.1, as first worded: the vote belongs to the Spaniards of age
whom article 3 does not leave out. -/
def l2 : Cite :=
  { source := "ES", provision := "boe-a-1985-11672/articulo-2", version := "1985-06-21"
    language := "es"
    quote := "El derecho de sufragio corresponde a los españoles mayores de edad que no estén \
      comprendidos en ninguno de los supuestos previstos en el artículo siguiente." }

/-- Before the electoral law: the Constitution and the decree of 1977 give the vote as a right, and
neither makes a duty of it. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1985, month := 6, day := 20 } }
    general :=
      { name := "sufragio"
        summary := "Any voter, under the electoral decree of 1977."
        basis := [d2, d86, df3, c23, c68, cdt8]
        outcome := fun _ _ =>
          .determined { duty := .voluntary } [d2, d86, df3, c23, c68, cdt8] } }

/-- The electoral law: no one may be forced in the exercise of the vote. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 6, day := 21 } }
    general :=
      { name := "sufragio"
        summary := "Any voter, under the electoral law."
        basis := [l5, l2, c23, c68]
        outcome := fun _ _ => .determined { duty := .voluntary } [l5, l2, c23, c68] } }

/-- Spain's compulsory voting cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1985] }

end OWL.World.ES.Cells.CivicCompulsoryVoting
