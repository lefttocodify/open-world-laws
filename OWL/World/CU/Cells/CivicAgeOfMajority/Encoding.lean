import OWL.World.CU.Cells.CivicAgeOfMajority.Local

/-!
# Cuba's age of majority: the encoding

Article 29.3 of the Civil Code gives full capacity with the majority of age, at eighteen years
completed. The first final provision of the Código de las Familias words it so, in force from 27
September 2022. The rest of the Civil Code, the Ley No. 59 of 1987, is not in the mirror.

Four classes are left undetermined. The Civil Code makes the law of a person's own State govern
their civil status, and the texts held do not say whether that reaches the age of majority. The
Código de las Familias repeals item b) of article 29.1 of the Civil Code, and does not say what
becomes of those who had acquired full capacity under it before eighteen. A court's judgment that
designates supports can limit a person's acts. And persons declared incapable under the earlier law
wait for a review of their files.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Civil Code, article 29.1, as the Código de las Familias words it: capacity, and its
exceptions. -/
def cc29 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-primera"
    version := "2022-09-27", language := "es"
    quote := "Toda persona natural tiene capacidad jurídica para el goce y ejercicio de sus \
      derechos, salvo las excepciones establecidas en la ley." }

/-- Civil Code, article 29.2: persons in a situation of disability. -/
def cc29equal : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-primera"
    version := "2022-09-27", language := "es"
    quote := "Las personas en situación de discapacidad tienen capacidad de ejercicio en igualdad \
      de condiciones en todos los aspectos de la vida." }

/-- Civil Code, article 29.3: full capacity at eighteen. -/
def cc29full : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-primera"
    version := "2022-09-27", language := "es"
    quote := "La plena capacidad para ejercer los derechos y realizar actos jurídicos se adquiere \
      con la mayoría de edad, a los 18 años cumplidos." }

/-- Civil Code, article 31.3: the judgment that designates supports, and the acts it limits. -/
def cc31 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-primera"
    version := "2022-09-27", language := "es"
    quote := "La sentencia que se dicte por el tribunal competente determina y especifica, según \
      las circunstancias específicas de cada caso, los actos que se limitan, procurando que la \
      afectación de la autonomía personal sea la menor posible." }

/-- Civil Code, article 31.3: legal representation, in exceptional cases. -/
def cc31representation : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-primera"
    version := "2022-09-27", language := "es"
    quote := "Excepcionalmente, puede disponerse la representación legal de la persona en \
      situación de discapacidad por un apoyo intenso." }

/-- Civil Code, second special provision, as the Código de las Familias words it: the law that
governs civil status. -/
def special2 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-vigesimotercera"
    version := "2022-09-27", language := "es"
    quote := "El estado civil de las personas se rige por la ley del Estado del que son \
      ciudadanas." }

/-- Código de las Familias, twenty-third final provision: the repeal of item b) of article 29.1 of
the Civil Code. -/
def repeal : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-vigesimotercera"
    version := "2022-09-27", language := "es"
    quote := "Se derogan el inciso b) del apartado 1 del Artículo 29, contenido en la Sección \
      Segunda “Ejercicio de la capacidad jurídica civil”" }

/-- Código de las Familias, first transitional provision: rights acquired under the earlier family
code. -/
def transitional1 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-transitoria-primera"
    version := "2022-09-27", language := "es"
    quote := "Las relaciones jurídicas constituidas y los derechos adquiridos al amparo del \
      Código de Familia, Ley No. 1289, de 14 de febrero de 1975, conservan su validez." }

/-- Constitution, article 100: laws are not retroactive unless they say so. -/
def constitution100 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-100"
    version := "2019-04-10", language := "es"
    quote := "En el ordenamiento jurídico rige el principio de irretroactividad de las leyes, \
      salvo en materia penal cuando sean favorables a la persona encausada o sancionada, y en las \
      demás leyes, cuando así lo dispongan expresamente, atendiendo a razones de interés social o \
      utilidad pública." }

/-- Código de las Familias, third transitional provision: the review of the files of persons
declared incapable. -/
def transitional3 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-transitoria-tercera"
    version := "2022-09-27", language := "es"
    quote := "El Tribunal Supremo Popular emite las indicaciones necesarias para que en el plazo \
      de dos (2) años, contados desde la entrada en vigor de este Código, revise todos los \
      expedientes de declaración de incapacidad, así como las tutelas de las personas mayores de \
      edad constituidas al amparo del Código de Familia, Ley No. 1289, de 14 de febrero de 1975, a \
      los fines de que se adopten las disposiciones relativas a la provisión de apoyos y \
      salvaguardias respecto a dichas personas, según la reforma contenida en esta norma y lo \
      dispuesto en la Disposición Final Primera del Código de Procesos." }

/-- Código de las Familias, twenty-eighth final provision: civil incapacity leaves two articles of
the law on the civil register. -/
def registry : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-vigesimoctava"
    version := "2022-09-27", language := "es"
    quote := "para eliminar toda referencia a la incapacidad civil y delimitar la tutela a las \
      personas menores de edad" }

/-- Whether the law of a person's own State, which governs their civil status, sets their age of
majority. -/
def civilStatus : Blocker :=
  .human special2 "El estado civil de las personas"
    "Whether a person's civil status takes in the age at which they come of age. It can be read to \
    take it in, since being a minor or of age is a condition of the person, and then the law of \
    the State of which the person is a citizen sets the age. Or it can be read as the person's \
    family status, apart from their capacity, and then this provision does not say whose law sets \
    the age."

/-- The rest of the Civil Code, which may say whose law governs a person's capacity. -/
def civilCode : Blocker :=
  .gap "articles 11 and 12 of the Ley No. 59, 'Código Civil', of 16 July 1987, and any other of \
    its provisions that the Código de las Familias does not print, so far as they say whose law \
    governs the capacity of a person who is not a Cuban citizen, and which the text mirror does \
    not hold"

/-- The person's own State, where its law sets the age. -/
def citizenship : Blocker :=
  .fact "the State of which the person is a citizen, if any, and the age that its law sets, where \
    the second special provision of the Civil Code is read to make that law govern the age of \
    majority"

/-- The wording of item b) of article 29.1 of the Civil Code before its repeal. -/
def itemB : Blocker :=
  .gap "article 29.1 b) of the Ley No. 59, 'Código Civil', of 16 July 1987, in the wording in \
    force until 26 September 2022, which the text mirror does not hold: in what case, and from \
    what age, it gave full capacity before eighteen"

/-- Whether the repeal of item b) ends the capacity acquired under it. -/
def acquiredCapacity : Blocker :=
  .human repeal "Se derogan"
    "Whether the repeal of item b) of article 29.1 of the Civil Code ends the full capacity that \
    a person under eighteen had already acquired under it, or only stops others from acquiring \
    it. It can be read to end it, since article 29.3 gives full capacity at eighteen with no \
    exception. Or it can be read to leave it, since the provision only repeals and says nothing \
    of these persons, article 100 of the Constitution keeps a law from being retroactive unless \
    it expressly says so, and the first transitional provision of the Código de las Familias \
    keeps the rights acquired under the Código de Familia of 1975, though it does not name the \
    Civil Code."

/-- Whether a person whose acts a judgment limits has full capacity at eighteen. -/
def limitedActs : Blocker :=
  .human cc31 "los actos que se limitan"
    "Whether a person whose acts a judgment limits acquires full capacity at eighteen. The text \
    can be read to say so, since article 29.3 gives full capacity at eighteen with no exception, \
    and article 29.2 gives persons in a situation of disability the exercise of their capacity on \
    equal terms. Or it can be read to say that they do not, since the judgment limits some of \
    their acts and can put them under the legal representation of another, and article 29.1 \
    leaves room for the exceptions that the law sets. Then no age answers: full capacity waits \
    for the judgment to end or change."

/-- Whether an earlier declaration of incapacity still holds until the file is reviewed. -/
def earlierDeclaration : Blocker :=
  .human transitional3 "revise todos los expedientes de declaración de incapacidad"
    "Whether a declaration of incapacity made under the earlier law still keeps the person from \
    full capacity until the courts review the file. It can be read to, since the provision has the \
    files reviewed so that supports are provided, does not say that the declarations have ended, \
    and does not say what follows if the two years pass with no review. Or it can be read not to, \
    since articles 29.2 and 29.3 of the Civil Code give full capacity at eighteen, on equal terms \
    for persons in a situation of disability, and make no exception for an earlier declaration, \
    and the twenty-eighth final provision of the Código de las Familias takes every reference to \
    civil incapacity out of two articles on the civil register."

/-- The texts that govern the review, which the mirror does not hold. -/
def review : Blocker :=
  .gap "the first final provision of the Código de Procesos, and the indications of the Tribunal \
    Supremo Popular, by which the third transitional provision of the Código de las Familias has \
    the files of persons declared incapable reviewed, and which the text mirror does not hold"

/-- A person who is not a Cuban citizen. -/
def notCitizen : Exception Local Answer :=
  { name := "not-a-citizen"
    summary := "A person who is not a Cuban citizen."
    basis := [special2, cc29full]
    applies := fun _ l => l.standing == .notCitizen
    outcome := fun _ _ => .undetermined [civilStatus, civilCode, citizenship] }

/-- A citizen who had acquired full capacity before eighteen under the repealed item b). -/
def early : Exception Local Answer :=
  { name := "full-capacity-before-eighteen"
    summary := "A citizen who had full capacity before eighteen by the law until 26 September 2022."
    basis := [repeal, cc29full, constitution100, transitional1]
    applies := fun _ l => l.standing == .early
    outcome := fun _ _ => .undetermined [itemB, acquiredCapacity] }

/-- A citizen whose acts a court's judgment limits when it designates their supports. -/
def limited : Exception Local Answer :=
  { name := "limited-by-judgment"
    summary := "A citizen whose acts a court's judgment limits when it designates their supports."
    basis := [cc31, cc31representation, cc29, cc29equal, cc29full]
    applies := fun _ l => l.standing == .limited
    outcome := fun _ _ => .undetermined [limitedActs] }

/-- A citizen declared incapable under the earlier law, whose file has not been reviewed. -/
def declared : Exception Local Answer :=
  { name := "declared-incapable-before"
    summary := "A citizen declared incapable under the earlier law, whose file awaits its review."
    basis := [transitional3, registry, cc29equal, cc29full]
    applies := fun _ l => l.standing == .declared
    outcome := fun _ _ => .undetermined [earlierDeclaration, review] }

/-- Since the Código de las Familias: eighteen. -/
def sinceFamilyCode : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 9, day := 27 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29full]
        outcome := fun _ _ => .determined { age := { years := 18 } } [cc29full] }
    exceptions := [notCitizen, early, limited, declared] }

/-- Cuba's age-of-majority cell. The standard person is a Cuban citizen in no other class. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2022, month := 9, day := 27 } }
    Local := Local
    fromStandard := fun _ _ => { standing := .citizen }
    versions := [sinceFamilyCode] }

end OWL.World.CU.Cells.CivicAgeOfMajority
