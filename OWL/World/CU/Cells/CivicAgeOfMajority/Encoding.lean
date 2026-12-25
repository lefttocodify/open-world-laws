import OWL.World.CU.Cells.CivicAgeOfMajority.Local

/-!
# Cuba's age of majority: the encoding

The Civil Code, the Ley No. 59 of 1987, has set the age at eighteen since 12 April 1988: in item a)
of article 29.1 until 26 September 2022, and since then in article 29.3, as the Código de las
Familias words it. Article 12 makes the law of the State of which a person is a citizen govern their
capacity, and gives Cuban law to a person with no citizenship who lives in Cuba.

Until 26 September 2022 the marriage of a minor gave full capacity too, a person of age declared
incapable had none, and that of some others was restricted. The Código de las Familias ends these
three rules. It does not say what becomes of the capacity acquired by marriage, nor whether an
earlier declaration still holds. A court can provide a person with supports, from 1 January 2022
under the Código de Procesos and from 27 September 2022 under article 31.3 of the Civil Code too. No
text held settles which State's law counts for every person with two citizenships, nor whose law
governs a person with none who does not live in Cuba. Article 32 of the Constitution of 1976 says
who loses the Cuban citizenship and, from 13 July 1992, that dual citizenship is not admitted. In
neither wording does it say which of two counts.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Civil Code, article 29.1, until 26 September 2022: how full capacity is acquired. -/
def cc29first : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-29"
    version := "1988-04-12", language := "es"
    quote := "La plena capacidad para ejercer los derechos y realizar actos jurídicos se \
      adquiere:" }

/-- Civil Code, article 29.1 a), until 26 September 2022: by the majority of age, at eighteen. -/
def cc29age : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-29"
    version := "1988-04-12", language := "es"
    quote := "por arribar a la mayoría de edad, que comienza los 18 años cumplidos" }

/-- Civil Code, article 29.1 b), until 26 September 2022: by the marriage of a minor. -/
def cc29marriage : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-29"
    version := "1988-04-12", language := "es"
    quote := "por matrimonio del menor." }

/-- Civil Code, article 30, until 26 September 2022: the restricted capacity. -/
def cc30restricted : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-30"
    version := "1988-04-12", language := "es"
    quote := "Tienen restringida su capacidad para realizar actos jurídicos, salvo para \
      satisfacer sus necesidades normales de la vida diaria:" }

/-- Civil Code, article 30 b), until 26 September 2022: the first class of age whose capacity is
restricted. -/
def cc30illness : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-30"
    version := "1988-04-12", language := "es"
    quote := "los que padecen de enfermedad o retraso mental que no los priva totalmente \
      de discernimiento" }

/-- Civil Code, article 30 c), until 26 September 2022: the second. -/
def cc30expression : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-30"
    version := "1988-04-12", language := "es"
    quote := "los que por impedimento físico no pueden expresar su voluntad de modo \
      inequívoco." }

/-- Civil Code, article 31, until 26 September 2022: the lack of capacity. -/
def cc31lack : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-31"
    version := "1988-04-12", language := "es"
    quote := "Carecen de capacidad para realizar actos jurídicos:" }

/-- Civil Code, article 31 b), until 26 September 2022: persons of age declared incapable. -/
def cc31declared : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-31"
    version := "1988-04-12", language := "es"
    quote := "los mayores de edad que han sido declarados incapaces para regir su \
      persona y bienes." }

/-- Civil Code, article 7: civil laws are not retroactive unless they say so. -/
def cc7 : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-7"
    version := "1988-04-12", language := "es"
    quote := "Las leyes civiles no tienen efecto retroactivo, a menos que en ellas se \
      disponga lo contrario por razones de interés social o utilidad pública." }

/-- Civil Code, article 11: the civil rights and duties of permanent residents. -/
def cc11 : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-11"
    version := "1988-04-12", language := "es"
    quote := "Los ciudadanos extranjeros y las personas sin ciudadanía que sean \
      residentes permanentes en Cuba tienen los mismos derechos y deberes civiles que los \
      ciudadanos cubanos, salvo disposición legal en contrario." }

/-- Civil Code, article 12.1: the law of citizenship governs capacity. -/
def cc12 : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-12"
    version := "1988-04-12", language := "es"
    quote := "La capacidad civil de las personas para ejercer sus derechos y realizar \
      actos jurídicos se rige por la legislación del Estado del cual son ciudadanas." }

/-- Civil Code, article 12.2: Cuban law for residents with no citizenship. -/
def cc12stateless : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-12"
    version := "1988-04-12", language := "es"
    quote := "La de las personas sin ciudadanía que sean residentes en nuestro país se \
      rige por la legislación cubana." }

/-- Civil Code, article 19: a foreign law that refers back to Cuban law. -/
def cc19 : Cite :=
  { source := "CU", provision := "go-1987-ex9-ley-59/articulo-19"
    version := "1988-04-12", language := "es"
    quote := "En caso de remisión a la ley extranjera que, a su vez, remita a la cubana, \
      se aplica esta." }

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

/-- Constitution of 1976, article 32 a), until 12 July 1992: the loss by acquiring another
citizenship. -/
def constitution32acquired : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-32"
    version := "1976-02-24", language := "es"
    quote := "los que adquieran una ciudadanía extranjera;" }

/-- Constitution of 1976, article 32 d), until 12 July 1992: the loss by the naturalised who accept
two. -/
def constitution32naturalised : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-32"
    version := "1976-02-24", language := "es"
    quote := "los naturalizados que aceptaren una doble ciudadanía." }

/-- Constitution of 1976, article 32, from 13 July 1992 to 9 April 2019: dual citizenship. -/
def constitution32 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-32"
    version := "1992-07-13", language := "es"
    quote := "No se admitirá la doble ciudadanía. En consecuencia, cuando se adquiera una \
      ciudadanía extranjera, se perderá la cubana." }

/-- Constitution, article 36: Cuban citizens with another citizenship. -/
def constitution36 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-36"
    version := "2019-04-10", language := "es"
    quote := "Los ciudadanos cubanos, mientras se encuentren en el territorio nacional, \
      se rigen por esa condición, en los términos establecidos en la ley y no pueden hacer uso \
      de una ciudadanía extranjera." }

/-- Constitution, article 100: laws are not retroactive unless they say so. -/
def constitution100 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-100"
    version := "2019-04-10", language := "es"
    quote := "En el ordenamiento jurídico rige el principio de irretroactividad de las leyes, \
      salvo en materia penal cuando sean favorables a la persona encausada o sancionada, y en las \
      demás leyes, cuando así lo dispongan expresamente, atendiendo a razones de interés social o \
      utilidad pública." }

/-- Ley de Ciudadanía, article 15.1: where Cuban citizenship is the effective one. -/
def citizenship15 : Cite :=
  { source := "CU", provision := "goc-2026-291-o39/articulo-15"
    version := "2026-11-01", language := "es"
    quote := "La ciudadanía cubana se considera como la de uso efectivo para los cubanos \
      en el territorio nacional y sus representaciones diplomáticas y consulares en el exterior." }

/-- Código de Procesos, article 565.1: the proceedings on the exercise of capacity. -/
def process565 : Cite :=
  { source := "CU", provision := "goc-2021-1071-o138/articulo-565"
    version := "2022-01-01", language := "es"
    quote := "En los procesos sobre el ejercicio de la capacidad jurídica el tribunal \
      puede valorar el alcance de las posibilidades de actuación de la persona, proveer o \
      modificar el sistema de apoyos y sus medidas de control." }

/-- Código de Procesos, article 569.2 a): the acts that the judgment names. -/
def process569acts : Cite :=
  { source := "CU", provision := "goc-2021-1071-o138/articulo-569"
    version := "2022-01-01", language := "es"
    quote := "El acto jurídico que requiera el apoyo; en ningún caso el tribunal puede \
      pronunciarse sobre la necesidad de apoyos para la realización de actos jurídicos sobre los \
      que no verse el proceso;" }

/-- Código de Procesos, article 569.2 d): what the support may do. -/
def process569support : Cite :=
  { source := "CU", provision := "goc-2021-1071-o138/articulo-569"
    version := "2022-01-01", language := "es"
    quote := "la delimitación de las funciones y la naturaleza del apoyo, con especial \
      referencia a si incluye facultades de representación;" }

/-- Código de Procesos, first final provision: supports for persons under a tutela. -/
def processFinal1 : Cite :=
  { source := "CU", provision := "goc-2021-1071-o138/disposicion-final-primera"
    version := "2022-01-01", language := "es"
    quote := "El Tribunal Supremo Popular y la Fiscalía General de la República, en el \
      plazo de un año posterior a la entrada en vigor de este Código, en sus ámbitos de \
      actuación, adoptan las disposiciones relativas a la provisión de apoyos y salvaguardias \
      para las personas sujetas al régimen de tutela." }

/-- Eighteen years. -/
def eighteen : Answer := { age := { years := 18 } }

/-- The person's own State, whose law sets the age. -/
def citizenship : Blocker :=
  .fact "the State or States of which the person is a citizen, whose law article 12.1 of the \
    Civil Code makes govern their capacity, the age of majority that this law sets, and \
    whether it refers back to Cuban law, which article 19 then applies"

/-- Which citizenship counts for a person with more than one. -/
def severalStates : Blocker :=
  .human cc12 "del Estado del cual son ciudadanas"
    "Whose law governs the capacity of a person who is a citizen of two States or \
    more. Article 12.1 of the Civil Code gives it to the law of the State of which the person is \
    a citizen, as if there were one, and no provision read says which State counts where there \
    are several."

/-- Whether Cuban citizenship counts outside the national territory. -/
def cubanAbroad : Blocker :=
  .human constitution36 "mientras se encuentren en el territorio nacional"
    "Whether Cuban law governs the capacity of a Cuban citizen with another \
    citizenship who is outside the national territory. Article 12.1 of the Civil Code can be \
    read to give them Cuban law, since they are still a citizen of Cuba. Or it can be read to \
    give them the law of their other State, since they are its citizen too, and article 36 of \
    the Constitution has Cuban citizenship govern them while they are in the national territory. \
    No provision read chooses between the two States for the rest."

/-- From 13 July 1992 to 9 April 2019, whether Cuban citizenship counts beside another. -/
def notAdmitted : Blocker :=
  .human constitution32 "No se admitirá la doble ciudadanía."
    "Whether Cuban law governed the capacity of a Cuban citizen with another citizenship, from \
    13 July 1992 to 9 April 2019. Article 32 of the Constitution of 1976 has the Cuban citizenship \
    lost when a foreign one is acquired, and whoever lost it was a citizen of the other State \
    alone. It leaves those who had both from birth, and those whose loss was not yet put on \
    record, as the same article has the law provide. It can be read to give them Cuban law, since \
    it does not admit the other citizenship. Or it can be read to say only what is lost and when, \
    and then article 12.1 of the Civil Code speaks of the State of which the person is a citizen, \
    as if there were one, and no provision read says which State counts."

/-- Until 12 July 1992, whether Cuban citizenship counts beside another. -/
def notNamed : Blocker :=
  .human constitution32acquired "los que adquieran una ciudadanía extranjera"
    "Whether Cuban law governed the capacity of a Cuban citizen with another citizenship, from \
    12 April 1988 to 12 July 1992. Article 32 of the Constitution of 1976, as first worded, takes \
    the Cuban citizenship from those who acquire a foreign one and from the naturalised who accept \
    a second one, and whoever lost it was no longer a citizen of Cuba. It does not name those who \
    had both from birth. It can be read to leave them Cuban citizens, and so under Cuban law by \
    article 12.1 of the Civil Code. Or it can be read to say only who loses the Cuban citizenship, \
    and then article 12.1 speaks of the State of which the person is a citizen, as if there were \
    one, and no provision read says which State counts."

/-- Whose law governs a person with no citizenship who does not live in Cuba. -/
def statelessElsewhere : Blocker :=
  .human cc12stateless "que sean residentes en nuestro país"
    "Whose law governs the capacity of a person with no citizenship who does not \
    live in Cuba. Article 12.1 of the Civil Code points to the State of which the person is a \
    citizen, and they have none. Article 12.2 gives Cuban law to those who live in Cuba and says \
    nothing of the others. No provision read says whose law sets their age of majority."

/-- The age at which the person married. -/
def marriage : Blocker :=
  .fact "the age at which the person married, before eighteen: article 29.1 b) of the Civil Code, \
    in the wording in force until 26 September 2022, gave full capacity by the marriage of a \
    minor, and set no age for it"

/-- Whether the repeal of item b) ends the capacity acquired under it. -/
def acquiredCapacity : Blocker :=
  .human repeal "Se derogan"
    "Whether the repeal of item b) of article 29.1 of the Civil Code ends the \
    full capacity that a person had acquired under it by marrying before eighteen, or only stops \
    others from acquiring it. It can be read to end it, since article 29.3 gives full capacity \
    at eighteen with no exception. Or it can be read to leave it, since the provision only \
    repeals and says nothing of these persons, article 7 of the Civil Code and article 100 of \
    the Constitution keep a law from being retroactive unless it says so, and the first \
    transitional provision of the Código de las Familias keeps the legal relations constituted \
    under the Código de Familia of 1975, though it does not name the Civil Code."

/-- Until 26 September 2022: a person of age declared incapable has no capacity to act. -/
def incapable : Blocker :=
  .human cc31declared "declarados incapaces"
    "A person declared incapable of governing their person and property is of age \
    at eighteen, but article 31 says that they lack the capacity to do legal acts. They have no \
    full capacity while the declaration stands, at whatever age it ends, if it does. An age \
    cannot hold that answer, and Core has no kind for an answer the text gives and a cell cannot \
    write, so `human` stands in for it."

/-- Until 26 September 2022: a person whose capacity article 30 restricts. -/
def restriction : Blocker :=
  .human cc30restricted "Tienen restringida su capacidad"
    "A person of age with an illness or a mental impairment that does not wholly \
    deprive them of discernment, or with a physical impediment that keeps them from expressing \
    their will unequivocally, may do alone only the acts that meet the normal needs of daily \
    life. Article 30 makes that last as long as its cause, at whatever age it ends, if it does. \
    An age cannot hold that answer, and Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- From 1 January to 26 September 2022: whether supports limit capacity. -/
def processSupports : Blocker :=
  .human process569support "si incluye facultades de representación"
    "Whether a person whom a court provides with supports under the Código de \
    Procesos has full capacity at eighteen. The text can be read to say so, since article 29.1 \
    of the Civil Code gives full capacity at eighteen, neither article 30 nor article 31 names \
    these persons, and article 569.2 has the judgment speak only of the acts before the court. \
    Or it can be read to say that they do not, since the judgment can let the support represent \
    the person in those acts. Then no age answers: full capacity waits for the supports to end \
    or change."

/-- From 27 September 2022: whether a person whose acts a judgment limits has full capacity at
eighteen. -/
def limitedActs : Blocker :=
  .human cc31 "los actos que se limitan"
    "Whether a person whose acts a judgment limits acquires full capacity at \
    eighteen. The text can be read to say so, since article 29.3 gives full capacity at eighteen \
    with no exception, article 29.2 gives persons in a situation of disability the exercise of \
    their capacity on equal terms, and article 569.2 of the Código de Procesos has the judgment \
    speak only of the acts before the court. Or it can be read to say that they do not, since \
    the judgment limits some of their acts and can put them under the legal representation of \
    another, and article 29.1 leaves room for the exceptions that the law sets. Then no age \
    answers: full capacity waits for the judgment to end or change."

/-- Whether an earlier declaration of incapacity still holds until the file is reviewed. -/
def earlierDeclaration : Blocker :=
  .human transitional3 "revise todos los expedientes de declaración de incapacidad"
    "Whether a declaration of incapacity made under the earlier law still keeps \
    the person from full capacity until the courts review the file. It can be read to, since the \
    provision has the files reviewed so that supports are provided, does not say that the \
    declarations have ended, and does not say what follows if the two years pass with no review; \
    and since the first transitional provision keeps the legal relations constituted under the \
    Código de Familia of 1975, under which these tutelas were constituted. Or it can be read not \
    to, since article 31 of the Civil Code no longer says, from 27 September 2022, that persons \
    declared incapable lack capacity, articles 29.2 and 29.3 give full capacity at eighteen, on \
    equal terms for persons in a situation of disability, and make no exception for an earlier \
    declaration, and the twenty-eighth final provision of the Código de las Familias takes every \
    reference to civil incapacity out of two articles on the civil register. The first final \
    provision of the Código de Procesos has supports provided for the persons under a tutela, \
    and does not say whether the declarations hold meanwhile."

/-- The texts that govern the review, which the mirror does not hold. -/
def review : Blocker :=
  .gap "the indications of the Tribunal Supremo Popular by which the third transitional \
    provision of the Código de las Familias has the files of persons declared incapable \
    reviewed, and the provisions on supports for persons under a tutela that the first final \
    provision of the Código de Procesos has that court and the Fiscalía General adopt, so far as \
    either was in force on any day from 27 September 2022 on, which the text mirror does not \
    hold: whether a declaration of incapacity made under the earlier law still holds until the \
    review"

/-- A person who is not a Cuban citizen, with one citizenship. -/
def notCitizen : Exception Local Answer :=
  { name := "not-a-citizen"
    summary := "A person who is a citizen of one State, other than Cuba."
    basis := [cc12, cc11, cc19]
    applies := fun _ l => l.standing == .notCitizen
    outcome := fun _ _ => .undetermined [citizenship] }

/-- A person who is not a Cuban citizen, with two citizenships or more. -/
def several : Exception Local Answer :=
  { name := "several-citizenships"
    summary := "A person who is a citizen of two States or more, none of them Cuba."
    basis := [cc12, cc19]
    applies := fun _ l => l.standing == .several
    outcome := fun _ _ => .undetermined [severalStates, citizenship] }

/-- A person with no citizenship who does not live in Cuba. -/
def statelessAbroad : Exception Local Answer :=
  { name := "stateless-abroad"
    summary := "A person with no citizenship who does not live in Cuba."
    basis := [cc12, cc12stateless]
    applies := fun _ l => l.standing == .statelessAbroad
    outcome := fun _ _ => .undetermined [statelessElsewhere] }

/-- Until 12 July 1992: a Cuban citizen with another citizenship, under article 32 of the
Constitution of 1976 as first worded. -/
def dualBefore : Exception Local Answer :=
  { name := "dual-citizen"
    summary := "A Cuban citizen who is also a citizen of another State."
    basis := [cc12, cc19, constitution32acquired, constitution32naturalised]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [notNamed, citizenship] }

/-- From 13 July 1992 to 9 April 2019: the same, under article 32 of the Constitution of 1976. -/
def dualUnadmitted : Exception Local Answer :=
  { name := "dual-citizen"
    summary := "A Cuban citizen who is also a citizen of another State."
    basis := [cc12, cc19, constitution32]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [notAdmitted, citizenship] }

/-- From 10 April 2019 to 31 October 2026: the same, outside the national territory. -/
def dualAbroad : Exception Local Answer :=
  { name := "dual-citizen"
    summary := "A Cuban citizen who is also a citizen of another State, outside the \
      national territory."
    basis := [cc12, cc19, constitution36]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [cubanAbroad, citizenship] }

/-- Since 1 November 2026: the same, and not before one of Cuba's representations. -/
def dualNow : Exception Local Answer :=
  { name := "dual-citizen"
    summary := "A Cuban citizen who is also a citizen of another State, outside the \
      national territory and Cuba's diplomatic and consular representations."
    basis := [cc12, cc19, constitution36, citizenship15]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [cubanAbroad, citizenship] }

/-- Until 26 September 2022: a person who married before eighteen. -/
def married : Exception Local Answer :=
  { name := "full-capacity-before-eighteen"
    summary := "A person under Cuban law who married before eighteen."
    basis := [cc29first, cc29marriage]
    applies := fun _ l => l.standing == .early
    outcome := fun _ _ => .undetermined [marriage] }

/-- Since 27 September 2022: a person who had acquired full capacity by marrying before eighteen.
-/
def early : Exception Local Answer :=
  { name := "full-capacity-before-eighteen"
    summary := "A person under Cuban law who, until 26 September 2022, had full capacity \
      by marrying before eighteen."
    basis := [repeal, cc29full, cc7, constitution100, transitional1]
    applies := fun _ l => l.standing == .early
    outcome := fun _ _ => .undetermined [acquiredCapacity, marriage] }

/-- From 1 January to 26 September 2022: a person whom a court provides with supports. -/
def supported : Exception Local Answer :=
  { name := "limited-by-judgment"
    summary := "A person under Cuban law whom a court provides with supports."
    basis := [process565, process569acts, process569support, cc29first, cc29age]
    applies := fun _ l => l.standing == .limited
    outcome := fun _ _ => .undetermined [processSupports] }

/-- Since 27 September 2022: a person whose acts a judgment limits when it designates their
supports. -/
def limited : Exception Local Answer :=
  { name := "limited-by-judgment"
    summary := "A person under Cuban law whose acts a court's judgment limits when it \
      designates their supports."
    basis := [cc31, cc31representation, process569acts, cc29, cc29equal, cc29full]
    applies := fun _ l => l.standing == .limited
    outcome := fun _ _ => .undetermined [limitedActs] }

/-- Until 26 September 2022: a person declared incapable. -/
def incapableBefore : Exception Local Answer :=
  { name := "declared-incapable-before"
    summary := "A person under Cuban law declared incapable of governing their person and \
      property."
    basis := [cc31lack, cc31declared, cc29first, cc29age]
    applies := fun _ l => l.standing == .declared
    outcome := fun _ _ => .undetermined [incapable] }

/-- Since 27 September 2022: a person declared incapable under the earlier law, not yet reviewed.
-/
def declared : Exception Local Answer :=
  { name := "declared-incapable-before"
    summary := "A person under Cuban law declared incapable under the earlier law, whose \
      file awaits its review."
    basis := [transitional3, transitional1, registry, processFinal1, cc29equal, cc29full]
    applies := fun _ l => l.standing == .declared
    outcome := fun _ _ => .undetermined [earlierDeclaration, review] }

/-- Until 26 September 2022: a person of age whose capacity article 30 restricts. -/
def restricted : Exception Local Answer :=
  { name := "restricted-capacity"
    summary := "A person under Cuban law whom an illness, a mental impairment or a \
      physical impediment puts under article 30 of the Civil Code."
    basis := [cc30restricted, cc30illness, cc30expression]
    applies := fun _ l => l.standing == .restricted
    outcome := fun _ _ => .undetermined [restriction] }

/-- Until 26 September 2022: a person with no citizenship who lives in Cuba. -/
def statelessBefore : Exception Local Answer :=
  { name := "stateless-resident"
    summary := "A person with no citizenship who lives in Cuba."
    basis := [cc12stateless, cc29first, cc29age]
    applies := fun _ l => l.standing == .statelessResident
    outcome := fun _ _ => .determined eighteen [cc12stateless, cc29first, cc29age] }

/-- Since 27 September 2022: a person with no citizenship who lives in Cuba. -/
def statelessNow : Exception Local Answer :=
  { name := "stateless-resident"
    summary := "A person with no citizenship who lives in Cuba."
    basis := [cc12stateless, cc29full]
    applies := fun _ l => l.standing == .statelessResident
    outcome := fun _ _ => .determined eighteen [cc12stateless, cc29full] }

/-- The Civil Code in its first wording, with the Constitution of 1976 before the reform of 1992. -/
def since1988 : Rule Local Answer :=
  { inForce := { start := { year := 1988, month := 4, day := 12 },
                 stop := some { year := 1992, month := 7, day := 12 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29first, cc29age]
        outcome := fun _ _ => .determined eighteen [cc29first, cc29age] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualBefore, married, incapableBefore, restricted,
        statelessBefore] }

/-- The same, with the Constitution of 1976 as reformed in 1992. -/
def since1992 : Rule Local Answer :=
  { inForce := { start := { year := 1992, month := 7, day := 13 },
                 stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29first, cc29age]
        outcome := fun _ _ => .determined eighteen [cc29first, cc29age] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualUnadmitted, married, incapableBefore, restricted,
        statelessBefore] }

/-- The same, with the Constitution of 2019. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29first, cc29age]
        outcome := fun _ _ => .determined eighteen [cc29first, cc29age] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualAbroad, married, incapableBefore, restricted,
        statelessBefore] }

/-- The same, with the Código de Procesos. -/
def sinceProcess : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 1, day := 1 },
                 stop := some { year := 2022, month := 9, day := 26 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29first, cc29age]
        outcome := fun _ _ => .determined eighteen [cc29first, cc29age] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualAbroad, married, supported, incapableBefore,
        restricted, statelessBefore] }

/-- The Civil Code as the Código de las Familias words it. -/
def sinceFamilyCode : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 9, day := 27 },
                 stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29full]
        outcome := fun _ _ => .determined eighteen [cc29full] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualAbroad, early, limited, declared, statelessNow] }

/-- The same, with the Ley de Ciudadanía. -/
def sinceCitizenship : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "eighteen"
        summary := "A Cuban citizen in none of the classes below."
        basis := [cc29full]
        outcome := fun _ _ => .determined eighteen [cc29full] }
    exceptions :=
      [notCitizen, several, statelessAbroad, dualNow, early, limited, declared, statelessNow] }

/-- Cuba's age-of-majority cell. The standard person is a Cuban citizen in no other class. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1988, month := 4, day := 12 } }
    Local := Local
    fromStandard := fun _ _ => { standing := .citizen }
    versions := [since1988, since1992, since2019, sinceProcess, sinceFamilyCode, sinceCitizenship] }

end OWL.World.CU.Cells.CivicAgeOfMajority
