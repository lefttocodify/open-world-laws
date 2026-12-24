import OWL.World.CU.Cells.CivicConscription.Local

/-!
# Cuba's conscription: the encoding

The Ley No. 75 of National Defence, from 24 February 1995, makes men do two years of active
service, exempts those declared unfit in body or mind, and lets citizens of both sexes join by
choice from seventeen. It puts no duty of active service on women. From 25 October 2001 the
Decreto-Ley No. 224 has those called up join from the age of eighteen, and says when recruitment
can be deferred. From 10 April 2019 the Constitution lists military service among the duties of
citizens and leaves its rules to the law, so the two laws still answer.

Until 24 October 2001 the age of call-up is a gap: the Ley No. 75 gives the years within which a
man must serve, and rules that the mirror does not hold said when he was called.
-/

namespace OWL.World.CU.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- Ley No. 75, article 65: who is exempt. -/
def l65 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-65", version := "1995-02-24"
    language := "es"
    quote := "Están exentos del cumplimiento del Servicio Militar los incapacitados físicos o \
      mentales, declarados oficialmente como tales, de conformidad con lo establecido por el \
      Ministerio de las Fuerzas Armadas Revolucionarias." }

/-- Ley No. 75, article 67, first sentence: the duty of men, its years and its length. -/
def l67 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-67", version := "1995-02-24"
    language := "es"
    quote := "Los ciudadanos del sexo masculino, desde el primero de enero del año en que \
      cumplen los diecisiete años de edad hasta el treinta y uno de diciembre del año en que \
      arriben a la edad de veintiocho años, deben cumplir el Servicio Militar Activo por un \
      plazo de dos años." }

/-- Ley No. 75, article 67, second sentence: the two months more in the Ejército Juvenil del
Trabajo. -/
def l67army : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-67", version := "1995-02-24"
    language := "es"
    quote := "En el caso de los designados para el Ejército Juvenil del Trabajo cumplen dos \
      meses adicionales para su preparación combativa." }

/-- Ley No. 75, article 71: citizens of both sexes may join by choice. -/
def l71 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-71", version := "1995-02-24"
    language := "es"
    quote := "Los ciudadanos de ambos sexos que así lo deseen y expresamente lo manifiesten \
      podrán incorporarse voluntariamente al Servicio Militar Activo o al de Reserva cuando \
      tengan cumplidos los diecisiete años de edad" }

/-- Ley No. 75, article 7: the duty of all citizens to join when called to the ranks. -/
def l7 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-7", version := "1995-02-24"
    language := "es"
    quote := "y el deber de incorporarse a la defensa al ser llamados a las filas del servicio \
      militar o al ser movilizados." }

/-- Ley No. 75, article 11 g): the call-up that may be ordered in an exceptional situation. -/
def l11 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-11", version := "1995-02-24"
    language := "es"
    quote := "el llamado a las filas del servicio militar o la movilización de los ciudadanos \
      durante el tiempo que resulte necesario;" }

/-- Decreto-Ley No. 224, article 2: the duty is on male citizens. -/
def d2 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-2", version := "2001-10-25"
    language := "es"
    quote := "Todos los ciudadanos cubanos del sexo masculino están obligados a cumplir el \
      Servicio Militar en la forma y términos que se establecen en la Ley de la Defensa \
      Nacional, en el presente Decreto-Ley" }

/-- Decreto-Ley No. 224, article 3: those called up join from eighteen. -/
def d3 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-3", version := "2001-10-25"
    language := "es"
    quote := "La incorporación de los ciudadanos llamados al Servicio Militar Activo debe \
      realizarse a partir de que estos hayan cumplido los dieciocho años de edad." }

/-- Decreto-Ley No. 224, article 19: the exempt are those not fit in body and mind. -/
def d19 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-19", version := "2001-10-25"
    language := "es"
    quote := "no estén aptos física y mentalmente para el cumplimiento de las obligaciones del \
      Servicio Militar." }

/-- Decreto-Ley No. 224, article 21: recruitment can be deferred. -/
def d21 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-21", version := "2001-10-25"
    language := "es"
    quote := "El reclutamiento de los ciudadanos al Servicio Militar Activo puede aplazarse por \
      las causas y el tiempo que a continuación se señalan:" }

/-- Decreto-Ley No. 224, article 44: joining by choice, which covers the voluntary service of
women. -/
def d44 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-44", version := "2001-10-25"
    language := "es"
    quote := "La incorporación voluntaria al Servicio Militar Activo se realiza para:" }

/-- Decreto-Ley No. 224, article 44 c): the voluntary service of women. -/
def d44women : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-44", version := "2001-10-25"
    language := "es"
    quote := "desempeñar cargos del servicio militar voluntario femenino." }

/-- Decreto-Ley No. 224, article 45: those who leave a course for professional soldiers. -/
def d45 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-45", version := "2001-10-25"
    language := "es"
    quote := "Los que causen baja antes de culminar el curso, deben cumplir como no \
      profesionales el plazo de dos años de Servicio Militar Activo establecido en la Ley No. 75 \
      de la Defensa Nacional. A estos puede reconocérseles el tiempo cursado como alumnos, como \
      plazo de Servicio Militar Activo" }

/-- Decreto-Ley No. 224, article 46: professional soldiers who break their contract. -/
def d46 : Cite :=
  { source := "CU", provision := "go-2001-o75-decreto-ley-224/articulo-46", version := "2001-10-25"
    language := "es"
    quote := "se pasan a la condición de no profesionales, donde deben cumplir como tales el \
      plazo de dos años de Servicio Militar Activo establecido en la Ley de la Defensa Nacional. \
      En este caso, el tiempo total de Servicio Militar Activo desde la fecha en que se \
      incorporaron como profesionales más el que deben cumplir como no profesionales, no puede \
      exceder de tres años." }

/-- Constitution, article 90 f): military service is a duty, as the law sets it. -/
def c90 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-90", version := "2019-04-10"
    language := "es"
    quote := "prestar servicio militar y social de acuerdo con la ley;" }

/-- Constitution, article 220: the law regulates the military service that citizens must do. -/
def c220 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-220", version := "2019-04-10"
    language := "es"
    quote := "La ley regula la organización y funcionamiento de estas instituciones, así como el \
      servicio militar que los ciudadanos deben prestar." }

/-- Until 24 October 2001, the rules on the age of call-up, not in the mirror. -/
def oldRules : Blocker :=
  .gap "the regulations made under the legislation that the Ley No. 75 repeals, such as the \
    Decreto 3732 of 3 August 1973, which its transitional provision kept applying so far as they \
    did not oppose it, and any complementary provision of that law made before the Decreto-Ley \
    No. 224, so far as they say at what age, within the years that article 67 gives, a man was \
    called up, and which the text mirror does not hold"

/-- The age of call-up of a man whose recruitment was deferred. -/
def causeEnds : Blocker :=
  .fact "the cause of the deferment and the age at which it ends, until which article 21 of the \
    Decreto-Ley No. 224 lets the recruitment be put off"

/-- What is left to serve after a military career is left. -/
def timeServed : Blocker :=
  .fact "the time already served as a professional soldier, which with the two years still owed \
    may not exceed three years under article 46 of the Decreto-Ley No. 224, or the time spent in \
    the course, which article 45 lets be recognised"

/-- When a person who leaves a military career begins the service owed. -/
def ageOnLeaving : Blocker :=
  .fact "the age at which the person leaves the course or is taken out of the professional \
    soldiers"

/-- Whether a woman who leaves a military career owes the two years. -/
def womenLeaving : Blocker :=
  .human d46 "deben cumplir como tales el plazo de dos años"
    "Articles 45 and 46 put the two years on those who leave a course and on professional \
    soldiers who break their contract, and do not speak of sex. Read by their words, a woman \
    owes the two years too. Read with article 2 and with article 67 of the Ley No. 75, which put \
    the service on men alone, she does not. The text does not say which."

/-- How long, and from what age, the call-up of an exceptional situation lasts. -/
def whileNeeded : Blocker :=
  .human l11 "durante el tiempo que resulte necesario"
    "The authorities that the Consejo de Defensa Nacional empowers decide how long the call-up \
    lasts and whom it reaches. Article 11 sets no length and no age."

/-- Whether the call-up of an exceptional situation reaches women. -/
def womenInWar : Blocker :=
  .human l11 "el llamado a las filas del servicio militar o la movilización de los ciudadanos"
    "Article 11 g) speaks of citizens, and article 7 puts on all of them the duty to join when \
    called to the ranks, which would reach women. Articles 67, 70 and 72 put active service, its \
    call-up and the reserve on men alone, which would leave women out. The text does not say \
    which."

/-- Until 24 October 2001, a man designated for the Ejército Juvenil del Trabajo: two years and
two months. -/
def youthArmy1995 : Exception Local Answer :=
  { name := "youth-labour-army"
    summary := "A citizen designated for the Ejército Juvenil del Trabajo."
    basis := [l67, l67army, l65, l71]
    applies := fun _ l => l.route == .youthArmy
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
                (.undetermined [oldRules])
                (.determined [.other "incapacitados físicos o mentales"] [l65]))
              [l67, l67army, l65]
          women := .determined .voluntary [l67, l71] }
        [l67, l67army, l65, l71] }

/-- Until 24 October 2001, a person called up by a measure of an exceptional situation. -/
def exceptional1995 : Exception Local Answer :=
  { name := "exceptional-call-up"
    summary := "A citizen called up by a measure taken in an exceptional situation."
    basis := [l7, l11, l65]
    applies := fun _ l => l.route == .exceptional
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.undetermined [whileNeeded])
                (.undetermined [whileNeeded])
                (.determined [.other "incapacitados físicos o mentales"] [l65]))
              [l7, l11, l65]
          women := .undetermined [womenInWar] }
        [l7, l11, l65] }

/-- From 24 February 1995, the Ley No. 75: men serve two years, at an age the mirror does not
give. -/
def since1995 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1995, month := 2, day := 24 }
        stop := some { year := 2001, month := 10, day := 24 } }
    general :=
      { name := "two-years-for-men"
        summary := "A citizen who lives in Cuba, in the general active service."
        basis := [l67, l65, l71]
        outcome := fun _ _ =>
          .determined
            { men :=
                .determined
                  (.compulsory (.determined { count := 2, unit := .year } [l67])
                    (.undetermined [oldRules])
                    (.determined [.other "incapacitados físicos o mentales"] [l65]))
                  [l67, l65]
              women := .determined .voluntary [l67, l71] }
            [l67, l65, l71] }
    exceptions := [youthArmy1995, exceptional1995] }

/-- From 25 October 2001 to 9 April 2019, a man designated for the Ejército Juvenil del Trabajo:
two years and two months. -/
def youthArmy2001 : Exception Local Answer :=
  { name := "youth-labour-army"
    summary := "A citizen designated for the Ejército Juvenil del Trabajo whose recruitment was \
      not deferred."
    basis := [l67, d2, l67army, d3, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.route == .youthArmy && !l.deferred
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
                (.determined { years := 18 } [d3])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [l67, d2, l67army, d3, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [l67, d2, l67army, d3, l65, d19, l71, d44, d44women] }

/-- From 25 October 2001 to 9 April 2019, a man whose recruitment was deferred: the same two
years, from when the cause ends. -/
def deferred2001 : Exception Local Answer :=
  { name := "deferred"
    summary := "A citizen whose recruitment to active service in the general forces was \
      deferred."
    basis := [l67, d2, d3, d21, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.deferred && l.route == .ordinary
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 2, unit := .year } [l67])
                (.undetermined [causeEnds])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [l67, d2, d3, d21, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [l67, d2, d3, d21, l65, d19, l71, d44, d44women] }

/-- From 25 October 2001 to 9 April 2019, a man deferred and then designated for the Ejército
Juvenil del Trabajo. -/
def deferredArmy2001 : Exception Local Answer :=
  { name := "deferred-youth-labour-army"
    summary := "A citizen whose recruitment was deferred and who is designated for the Ejército \
      Juvenil del Trabajo."
    basis := [l67, d2, l67army, d3, d21, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.deferred && l.route == .youthArmy
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
                (.undetermined [causeEnds])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [l67, d2, l67army, d3, d21, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [l67, d2, l67army, d3, d21, l65, d19, l71, d44, d44women] }

/-- From 25 October 2001 to 9 April 2019, a person who leaves a course for professional soldiers
or breaks the contract of one. -/
def leftCareer2001 : Exception Local Answer :=
  { name := "left-military-career"
    summary := "A citizen who left a course for professional soldiers before its end, or broke \
      the contract of a professional soldier."
    basis := [l67, d2, d45, d46, l65, d19]
    applies := fun _ l => l.route == .leftCareer
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.undetermined [timeServed])
                (.undetermined [ageOnLeaving])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [l67, d2, d45, d46, l65, d19]
          women := .undetermined [womenLeaving] }
        [l67, d2, d45, d46, l65, d19] }

/-- From 25 October 2001 to 9 April 2019, a person called up by a measure of an exceptional
situation. -/
def exceptional2001 : Exception Local Answer :=
  { name := "exceptional-call-up"
    summary := "A citizen called up by a measure taken in an exceptional situation."
    basis := [l7, l11, l65, d19]
    applies := fun _ l => l.route == .exceptional
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.undetermined [whileNeeded])
                (.undetermined [whileNeeded])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [l7, l11, l65, d19]
          women := .undetermined [womenInWar] }
        [l7, l11, l65, d19] }

/-- From 25 October 2001, the Decreto-Ley No. 224: men are called up from eighteen. -/
def since2001 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2001, month := 10, day := 25 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "two-years-for-men"
        summary := "A citizen who lives in Cuba, in the general active service."
        basis := [l67, d2, d3, l65, d19, l71, d44, d44women]
        outcome := fun _ _ =>
          .determined
            { men :=
                .determined
                  (.compulsory (.determined { count := 2, unit := .year } [l67])
                    (.determined { years := 18 } [d3])
                    (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
                  [l67, d2, d3, l65, d19]
              women := .determined .voluntary [l67, l71, d2, d44, d44women] }
            [l67, d2, d3, l65, d19, l71, d44, d44women] }
    exceptions := [youthArmy2001, deferred2001, deferredArmy2001, leftCareer2001,
      exceptional2001] }

/-- From 10 April 2019, a man designated for the Ejército Juvenil del Trabajo: two years and two
months. -/
def youthArmy2019 : Exception Local Answer :=
  { name := "youth-labour-army"
    summary := "A citizen designated for the Ejército Juvenil del Trabajo whose recruitment was \
      not deferred."
    basis := [c90, c220, l67, d2, l67army, d3, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.route == .youthArmy && !l.deferred
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
                (.determined { years := 18 } [d3])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [c90, c220, l67, d2, l67army, d3, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [c90, c220, l67, d2, l67army, d3, l65, d19, l71, d44, d44women] }

/-- From 10 April 2019, a man whose recruitment was deferred: the same two years, from when the
cause ends. -/
def deferred2019 : Exception Local Answer :=
  { name := "deferred"
    summary := "A citizen whose recruitment to active service in the general forces was \
      deferred."
    basis := [c90, c220, l67, d2, d3, d21, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.deferred && l.route == .ordinary
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 2, unit := .year } [l67])
                (.undetermined [causeEnds])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [c90, c220, l67, d2, d3, d21, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [c90, c220, l67, d2, d3, d21, l65, d19, l71, d44, d44women] }

/-- From 10 April 2019, a man deferred and then designated for the Ejército Juvenil del Trabajo.
-/
def deferredArmy2019 : Exception Local Answer :=
  { name := "deferred-youth-labour-army"
    summary := "A citizen whose recruitment was deferred and who is designated for the Ejército \
      Juvenil del Trabajo."
    basis := [c90, c220, l67, d2, l67army, d3, d21, l65, d19, l71, d44, d44women]
    applies := fun _ l => l.deferred && l.route == .youthArmy
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.determined { count := 26, unit := .month } [l67, l67army])
                (.undetermined [causeEnds])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [c90, c220, l67, d2, l67army, d3, d21, l65, d19]
          women := .determined .voluntary [l67, l71, d2, d44, d44women] }
        [c90, c220, l67, d2, l67army, d3, d21, l65, d19, l71, d44, d44women] }

/-- From 10 April 2019, a person who leaves a course for professional soldiers or breaks the
contract of one. -/
def leftCareer2019 : Exception Local Answer :=
  { name := "left-military-career"
    summary := "A citizen who left a course for professional soldiers before its end, or broke \
      the contract of a professional soldier."
    basis := [c90, c220, l67, d2, d45, d46, l65, d19]
    applies := fun _ l => l.route == .leftCareer
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.undetermined [timeServed])
                (.undetermined [ageOnLeaving])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [c90, c220, l67, d2, d45, d46, l65, d19]
          women := .undetermined [womenLeaving] }
        [c90, c220, l67, d2, d45, d46, l65, d19] }

/-- From 10 April 2019, a person called up by a measure of an exceptional situation. -/
def exceptional2019 : Exception Local Answer :=
  { name := "exceptional-call-up"
    summary := "A citizen called up by a measure taken in an exceptional situation."
    basis := [c90, c220, l7, l11, l65, d19]
    applies := fun _ l => l.route == .exceptional
    outcome := fun _ _ =>
      .determined
        { men :=
            .determined
              (.compulsory (.undetermined [whileNeeded])
                (.undetermined [whileNeeded])
                (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
              [c90, c220, l7, l11, l65, d19]
          women := .undetermined [womenInWar] }
        [c90, c220, l7, l11, l65, d19] }

/-- From 10 April 2019, the Constitution: military service is a duty as the law sets it. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 } }
    general :=
      { name := "two-years-for-men"
        summary := "A citizen who lives in Cuba, in the general active service."
        basis := [c90, c220, l67, d2, d3, l65, d19, l71, d44, d44women]
        outcome := fun _ _ =>
          .determined
            { men :=
                .determined
                  (.compulsory (.determined { count := 2, unit := .year } [l67])
                    (.determined { years := 18 } [d3])
                    (.determined [.other "incapacitados físicos o mentales"] [l65, d19]))
                  [c90, c220, l67, d2, d3, l65, d19]
              women := .determined .voluntary [l67, l71, d2, d44, d44women] }
            [c90, c220, l67, d2, d3, l65, d19, l71, d44, d44women] }
    exceptions := [youthArmy2019, deferred2019, deferredArmy2019, leftCareer2019,
      exceptional2019] }

/-- Cuba's conscription cell. The standard citizen serves in the general forces, undeferred. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1995, month := 2, day := 24 } }
    Local := Local
    fromStandard := fun _ _ => { route := .ordinary, deferred := false }
    versions := [since1995, since2001, since2019] }

end OWL.World.CU.Cells.CivicConscription
