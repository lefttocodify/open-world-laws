import OWL.World.ES.Cells.CivicAgeOfMajority.Local

/-!
# Spain's age of majority: the encoding

The Civil Code has set the age at eighteen since 17 November 1978: in article 320, from 8 June 1981
in article 315, and from 3 September 2021 in article 240. Since 29 December 1978, article 12 of the
Constitution says so too. The Code makes the law of a person's nationality govern their capacity,
and for a Spaniard the «vecindad civil» chooses between the common civil law and a foral or special
one, under which the Code applies only in default of that law's own rule. The mirror holds none of
the foral or special laws.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Civil Code, article 320, from 17 November 1978: eighteen. -/
def cc320 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-320", version := "1978-11-17"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 320, from 17 November 1978: full capacity. -/
def cc320capacity : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-320", version := "1978-11-17"
    language := "es"
    quote := "El mayor de edad es capaz para todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 315, from 8 June 1981: eighteen. -/
def cc315 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-315", version := "1981-06-08"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 322, from 8 June 1981: full capacity. -/
def cc322 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-322", version := "1981-06-08"
    language := "es"
    quote := "El mayor de edad es capaz para todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 240, from 3 September 2021: eighteen. -/
def cc240 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-240", version := "2021-09-03"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 246, from 3 September 2021: full capacity. -/
def cc246 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-246", version := "2021-09-03"
    language := "es"
    quote := "El mayor de edad puede realizar todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 9.1, from 29 July 1974: the law of nationality governs capacity. -/
def cc9 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "La ley personal correspondiente a las personas físicas es la determinada por su \
      nacionalidad. Dicha ley regirá la capacidad y el estado civil, los derechos y deberes de \
      familia y la sucesión por causa de muerte." }

/-- Civil Code, article 9.1, in the wording of 3 September 2021. -/
def cc9now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "La ley personal correspondiente a las personas físicas es la determinada por su \
      nacionalidad. Dicha ley regirá la capacidad y el estado civil, los derechos y deberes de \
      familia y la sucesión por causa de muerte." }

/-- Civil Code, article 13.2: elsewhere, the Code applies in default of the foral laws. -/
def cc13 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-13", version := "1974-07-29"
    language := "es"
    quote := "En lo demás, y con pleno respeto a los derechos especiales o forales de las \
      provincias o territorios en que están vigentes, regirá el Código Civil como derecho \
      supletorio, en defecto del que lo sea en cada una de aquéllas según sus normas \
      especiales." }

/-- Civil Code, article 14.1, from 29 July 1974: the «vecindad civil» decides. -/
def cc14 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-14", version := "1974-07-29"
    language := "es"
    quote := "La sujeción al derecho civil común o al especial o foral se determina por la \
      vecindad civil." }

/-- Civil Code, article 14.1, in the wording of 7 November 1990. -/
def cc14now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-14", version := "1990-11-07"
    language := "es"
    quote := "La sujeción al derecho civil común o al especial o foral se determina por la \
      vecindad civil." }

/-- Civil Code, article 16.1, rule 1.ª, from 29 July 1974: the personal law between Spain's civil
laws. -/
def cc16 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-16", version := "1974-07-29"
    language := "es"
    quote := "Será ley personal la determinada por la vecindad civil." }

/-- Civil Code, article 16.1, rule 1.ª, in the wording of 7 November 1990. -/
def cc16now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-16", version := "1990-11-07"
    language := "es"
    quote := "Será ley personal la determinada por la vecindad civil." }

/-- Constitution, article 12: Spaniards come of age at eighteen. -/
def a12 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-12", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son mayores de edad a los dieciocho años." }

/-- Constitution, second additional provision: the situations that the foral laws cover. -/
def da2 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-adicional-segunda"
    version := "1978-12-29", language := "es"
    quote := "La declaración de mayoría de edad contenida en el artículo 12 de esta Constitución \
      no perjudica las situaciones amparadas por los derechos forales en el ámbito del Derecho \
      privado." }

/-- Constitution, article 149.1.8ª: civil legislation, and the foral civil laws. -/
def a149 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-149", version := "1978-12-29"
    language := "es"
    quote := "Legislación civil, sin perjuicio de la conservación, modificación y desarrollo por \
      las Comunidades Autónomas de los derechos civiles, forales o especiales, allí donde \
      existan." }

/-- Eighteen years. -/
def eighteen : Answer := { age := { years := 18 } }

/-- The foral and special civil laws are not in the mirror. -/
def foralGap : Blocker :=
  .gap "the foral and special civil laws, which the text mirror does not hold: whether the \
    person's own civil law sets another age, failing which article 13.2 of the Civil Code applies \
    the Code's"

/-- The person's nationality decides whose law sets the age. -/
def nationality : Blocker :=
  .fact "the person's nationality, whose law article 9.1 of the Civil Code makes govern their \
    capacity"

/-- Before the Constitution: a Spaniard under a foral or special civil law. -/
def foralCode : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [cc13, cc14, cc16]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Since the Constitution: a Spaniard under a foral or special civil law. -/
def foralConstitution : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [da2, a149, cc13, cc14, cc16]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Since 3 September 2021: a Spaniard under a foral or special civil law. -/
def foralNow : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [da2, a149, cc13, cc14now, cc16now]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Until 2 September 2021: a person who is not a Spaniard. -/
def foreignBefore : Exception Local Answer :=
  { name := "foreigner"
    summary := "A person who is not a Spaniard."
    basis := [cc9]
    applies := fun _ l => l.standing == .foreigner
    outcome := fun _ _ => .undetermined [nationality] }

/-- Since 3 September 2021: a person who is not a Spaniard. -/
def foreignNow : Exception Local Answer :=
  { name := "foreigner"
    summary := "A person who is not a Spaniard."
    basis := [cc9now]
    applies := fun _ l => l.standing == .foreigner
    outcome := fun _ _ => .undetermined [nationality] }

/-- The Code alone, before the Constitution. -/
def since1978code : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 11, day := 17 },
                 stop := some { year := 1978, month := 12, day := 28 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [cc320, cc320capacity]
        outcome := fun _ _ => .determined eighteen [cc320, cc320capacity] }
    exceptions := [foralCode, foreignBefore] }

/-- The Constitution and article 320 of the Code. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1981, month := 6, day := 7 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc320, cc320capacity]
        outcome := fun _ _ => .determined eighteen [a12, cc320, cc320capacity] }
    exceptions := [foralConstitution, foreignBefore] }

/-- The Constitution and article 315 of the Code. -/
def since1981 : Rule Local Answer :=
  { inForce := { start := { year := 1981, month := 6, day := 8 },
                 stop := some { year := 2021, month := 9, day := 2 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc315, cc322]
        outcome := fun _ _ => .determined eighteen [a12, cc315, cc322] }
    exceptions := [foralConstitution, foreignBefore] }

/-- The Constitution and article 240 of the Code. -/
def since2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 9, day := 3 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc240, cc246]
        outcome := fun _ _ => .determined eighteen [a12, cc240, cc246] }
    exceptions := [foralNow, foreignNow] }

/-- Spain's age-of-majority cell. The standard person is a Spaniard under the common civil law. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 11, day := 17 } }
    Local := Local
    fromStandard := fun _ _ => { standing := .common }
    versions := [since1978code, since1978, since1981, since2021] }

end OWL.World.ES.Cells.CivicAgeOfMajority
