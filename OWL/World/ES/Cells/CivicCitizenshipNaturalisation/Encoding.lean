import OWL.World.ES.Cells.CivicCitizenshipNaturalisation.Local

/-!
# Spain's residence for naturalisation: the encoding

Article 11.1 of the Constitution leaves nationality to the law, and the Civil Code sets the
residence after which a foreign national may ask for Spanish nationality. The cell covers from 29
December 1978, the Constitution's first day in the text mirror, in five versions:

- From 29 December 1978, article 20 as worded in 1975: ten years; five for one who rendered
  «señalados servicios»; two for one in a case of article 18 who did not opt, born in Spain or
  born abroad to a parent originally Spanish, for a foreign national adopted by Spaniards while a
  minor, and for a national of origin of an Ibero-American country or of the Philippines.
- From 19 August 1982, article 22: ten years; two for a national of origin of an Ibero-American
  country, Andorra, the Philippines, Equatorial Guinea or Portugal, or a Sephardic person; one for
  one born in Spain, one born abroad to a parent originally Spanish, one who did not opt in time,
  and one who married a Spaniard, even if the marriage has ended. Whether one whose marriage was
  declared null is in that class is left to a person.
- From 7 January 1991, article 22 as reworded: ten years; five for one granted asylum or refuge;
  two for the same nationals; one for one born in Spain, one who did not opt in time, a ward of a
  Spanish citizen or institution, a spouse not separated, a widow or widower not separated at the
  death, and one born abroad to a parent originally Spanish.
- From 9 January 2003, article 22 as reworded again: five years for a refugee alone, and one year
  also for one born abroad to a grandparent originally Spanish.
- From 3 September 2021, article 22.2 c) as reworded: one year also for one under the «curatela
  con facultades de representación plena» of a Spanish citizen or institution.

The exceptions exclude one another, the shortest period first: each period suffices for its
class, so an applicant in two classes needs only the shorter. Within one period they follow the
order of the text.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- Constitution, article 11.1: the law governs nationality. -/
def law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-11", version := "1978-12-29"
    language := "es"
    quote := "1. La nacionalidad española se adquiere, se conserva y se pierde de acuerdo con lo \
      establecido por la ley." }

/-- Article 19, as worded on 17 November 1978: nationality by residence. -/
def route1978 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-19", version := "1978-11-17"
    language := "es"
    quote := "También podrá adquirirse la nacionalidad española mediante la obtención de carta de \
      naturaleza, otorgable discrecionalmente por el Jefe del Estado, cuando en el peticionario \
      concurran circunstancias excepcionales, o por la residencia en territorio español durante el \
      tiempo establecido en el artículo siguiente." }

/-- Article 20, first paragraph, as worded on 25 May 1975: ten years. -/
def ten1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-20", version := "1975-05-25"
    language := "es"
    quote := "El tiempo de residencia en España que confiere derecho a solicitar la nacionalidad \
      española es el de diez años." }

/-- Article 20, second paragraph, as worded on 25 May 1975: five years for «señalados servicios».
-/
def five1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-20", version := "1975-05-25"
    language := "es"
    quote := "Sin embargo, bastarán cinco años de residencia cuando el solicitante haya prestado \
      señalados servicios, mediante cualquier actividad o trabajo, que hubieren favorecido de modo \
      notable los intereses españoles." }

/-- Article 20, third paragraph, as worded on 25 May 1975: two years. -/
def two1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-20", version := "1975-05-25"
    language := "es"
    quote := "Excepcionalmente, sólo se exigirá la residencia durante dos años, sin necesidad de \
      que concurra ninguna de las circunstancias establecidas en el párrafo anterior, cuando se \
      trate de personas comprendidas en alguno de los casos señalados en el artículo 18, no \
      habiendo ejercitado oportunamente la facultad de optar; de extranjeros adoptados durante su \
      menor edad por españoles y de nacionales, por origen, de paises iberoamericanos o de \
      Filipinas." }

/-- Article 20, fourth paragraph, as worded on 25 May 1975: continuous residence. -/
def continuous1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-20", version := "1975-05-25"
    language := "es"
    quote := "En todos los casos, el tiempo de residencia habrá de ser continuado e inmediatamente \
      anterior a la petición." }

/-- Article 18, «Primero», as worded in 1954: the option of one born in Spain. -/
def option1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-18", version := "1954-08-05"
    language := "es"
    quote := "Primero. Los nacidos en territorio español de padres extranjeros que no se hallen \
      comprendidos en el número tercero del artículo diecisiete." }

/-- Article 18, «Segundo», as worded in 1954: the option of one born abroad to a parent originally
Spanish. -/
def abroad1954 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-18", version := "1954-08-05"
    language := "es"
    quote := "Segundo. Los nacidos fuera de España de padre o madre que originariamente hubieran \
      sido españoles." }

/-- Article 22, first paragraph, as worded on 19 August 1982: ten years. -/
def ten1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "La nacionalidad española se adquirirá por residencia en España por tiempo de diez \
      años, previa solicitud del interesado y mediante concesión otorgada por el Ministro de \
      Justicia, que podrá denegarla por motivos de orden público o interés nacional." }

/-- Article 22, second paragraph, as worded on 19 August 1982: two years. -/
def two1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "Serán suficientes dos años, cuando se trate de nacionales de origen de los países \
      Iberoamericanos, Andorra, Filipinas, Guinea Ecuatorial o Portugal o de sefardíes, que \
      acrediten su respectiva condición." }

/-- Article 22, third paragraph, as worded on 19 August 1982: one year. -/
def one1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "Bastará, sin embargo, el tiempo de residencia de un año para:" }

/-- Article 22, third paragraph, 1, as worded on 19 August 1982: one born in Spain. -/
def born1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "1. El que haya nacido en territorio español." }

/-- Article 22, third paragraph, 2, as worded on 19 August 1982: one born abroad to a parent
originally Spanish. -/
def abroad1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "2. El nacido fuera de España de padre o madre que originariamente hubieran sido \
      españoles." }

/-- Article 22, third paragraph, 3, as worded on 19 August 1982: one who did not opt in time. -/
def opt1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "3. El que no haya ejercitado oportunamente la facultad de optar." }

/-- Article 22, third paragraph, 4, as worded on 19 August 1982: a spouse. -/
def married1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "4. Quien se haya casado con español o española, aunque el matrimonio se hubiere \
      disuelto." }

/-- Article 22, as worded on 19 August 1982: legal, continuous residence. -/
def legal1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "En todos los casos la residencia habrá de ser legal, continuada e inmediatamente \
      anterior a la petición." }

/-- Whether one whose marriage to a Spaniard was declared null is in the fourth class of article 22
as worded in 1982. -/
def nullity : Blocker :=
  .human married1982 "se haya casado"
    "Whether one whose marriage to a Spanish citizen was declared null «se haya casado con español \
    o española», the fourth class of article 22 as worded on 19 August 1982. The class takes in a \
    marriage that has ended, «aunque el matrimonio se hubiere disuelto»; article 85 of the Code, \
    as worded on 9 August 1981, dissolves a marriage by death, a declaration of death or divorce, \
    not by a declaration of nullity, and article 79 keeps the effects that a null marriage has \
    already produced for a spouse in good faith. If such a person is in the class, the period is \
    one year; if not, it is that of any other class the person is in, or ten years."

/-- Article 22.1, as worded on 7 January 1991: ten years. -/
def ten1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "1. Para la concesión de la nacionalidad por residencia se requiere que ésta haya \
      durado diez años." }

/-- Article 22.1, as worded on 7 January 1991: five years and two. -/
def shorter1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "Serán suficientes cinco años para los que hayan obtenido asilo o refugio, y dos años \
      cuando se trate de nacionales de origen de países iberoamericanos, Andorra, Filipinas, \
      Guinea Ecuatorial o Portugal o de sefardíes." }

/-- Article 22.2, as worded on 7 January 1991: one year. -/
def one1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "2. Bastará el tiempo de residencia de un año para:" }

/-- Article 22.2 a), as worded on 7 January 1991: one born in Spain. -/
def born1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "a) El que haya nacido en territorio español." }

/-- Article 22.2 b), as worded on 7 January 1991: one who did not opt in time. -/
def opt1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "b) El que no haya ejercitado oportunamente la facultad de optar." }

/-- Article 22.2 c), as worded on 7 January 1991: a ward of a Spanish citizen or institution. -/
def tutela1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "c) El que haya estado sujeto legalmente a la tutela, guarda o acogimiento de un \
      ciudadano o institución españoles durante dos años consecutivos, incluso si continuare en \
      esta situación en el momento de la solicitud." }

/-- Article 22.2 d), as worded on 7 January 1991: a spouse. -/
def married1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "d) El que al tiempo de la solicitud llevare un año casado con español o española y \
      no estuviere separado legalmente o de hecho." }

/-- Article 22.2 e), as worded on 7 January 1991: a widow or widower. -/
def widow1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "e) El viudo o viuda de española o español, si a la muerte del cónyuge no existiera \
      separación legal o de hecho." }

/-- Article 22.2 f), as worded on 7 January 1991: one born abroad to a parent originally Spanish.
-/
def abroad1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "f) El nacido fuera de España de padre o madre que originariamente hubieran sido \
      españoles." }

/-- Article 22.3, as worded on 7 January 1991: legal, continuous residence. -/
def legal1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1991-01-07"
    language := "es"
    quote := "3. En todos los casos la residencia habrá de ser legal, continuada e inmediatamente \
      anterior a la petición." }

/-- Article 22.1, as worded on 9 January 2003: ten years. -/
def ten2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "1. Para la concesión de la nacionalidad por residencia se requiere que ésta haya \
      durado diez años." }

/-- Article 22.1, as worded on 9 January 2003: five years and two. -/
def shorter2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "Serán suficientes cinco años para los que hayan obtenido la condición de refugiado y \
      dos años cuando se trate de nacionales de origen de países iberoamericanos, Andorra, \
      Filipinas, Guinea Ecuatorial o Portugal o de sefardíes." }

/-- Article 22.2, as worded on 9 January 2003: one year. -/
def one2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "2. Bastará el tiempo de residencia de un año para:" }

/-- Article 22.2 a), as worded on 9 January 2003: one born in Spain. -/
def born2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "a) El que haya nacido en territorio español." }

/-- Article 22.2 b), as worded on 9 January 2003: one who did not opt in time. -/
def opt2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "b) El que no haya ejercitado oportunamente la facultad de optar." }

/-- Article 22.2 c), as worded on 9 January 2003: a ward of a Spanish citizen or institution. -/
def tutela2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "c) El que haya estado sujeto legalmente a la tutela, guarda o acogimiento de un \
      ciudadano o institución españoles durante dos años consecutivos, incluso si continuare en \
      esta situación en el momento de la solicitud." }

/-- Article 22.2 d), as worded on 9 January 2003: a spouse. -/
def married2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "d) El que al tiempo de la solicitud llevare un año casado con español o española y \
      no estuviere separado legalmente o de hecho." }

/-- Article 22.2 e), as worded on 9 January 2003: a widow or widower. -/
def widow2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "e) El viudo o viuda de española o español, si a la muerte del cónyuge no existiera \
      separación legal o de hecho." }

/-- Article 22.2 f), as worded on 9 January 2003: one born abroad to a parent or grandparent
originally Spanish. -/
def abroad2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "f) El nacido fuera de España de padre o madre, abuelo o abuela, que originariamente \
      hubieran sido españoles." }

/-- Article 22.3, as worded on 9 January 2003: legal, continuous residence. -/
def legal2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2003-01-09"
    language := "es"
    quote := "3. En todos los casos, la residencia habrá de ser legal, continuada e inmediatamente \
      anterior a la petición." }

/-- Article 22.1, as worded on 3 September 2021: ten years. -/
def ten2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "1. Para la concesión de la nacionalidad por residencia se requiere que ésta haya \
      durado diez años." }

/-- Article 22.1, as worded on 3 September 2021: five years and two. -/
def shorter2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "Serán suficientes cinco años para los que hayan obtenido la condición de refugiado y \
      dos años cuando se trate de nacionales de origen de países iberoamericanos, Andorra, \
      Filipinas, Guinea Ecuatorial o Portugal o de sefardíes." }

/-- Article 22.2, as worded on 3 September 2021: one year. -/
def one2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "2. Bastará el tiempo de residencia de un año para:" }

/-- Article 22.2 a), as worded on 3 September 2021: one born in Spain. -/
def born2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "a) El que haya nacido en territorio español." }

/-- Article 22.2 b), as worded on 3 September 2021: one who did not opt in time. -/
def opt2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "b) El que no haya ejercitado oportunamente la facultad de optar." }

/-- Article 22.2 c), as worded on 3 September 2021: a ward of a Spanish citizen or institution,
the «curatela con facultades de representación plena» added. -/
def tutela2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "c) El que haya estado sujeto legalmente a la tutela, curatela con facultades de \
      representación plena, guarda o acogimiento de un ciudadano o institución españoles durante \
      dos años consecutivos, incluso si continuare en esta situación en el momento de la \
      solicitud." }

/-- Article 22.2 d), as worded on 3 September 2021: a spouse. -/
def married2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "d) El que al tiempo de la solicitud llevare un año casado con español o española y \
      no estuviere separado legalmente o de hecho." }

/-- Article 22.2 e), as worded on 3 September 2021: a widow or widower. -/
def widow2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "e) El viudo o viuda de española o español, si a la muerte del cónyuge no existiera \
      separación legal o de hecho." }

/-- Article 22.2 f), as worded on 3 September 2021: one born abroad to a parent or grandparent
originally Spanish. -/
def abroad2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "f) El nacido fuera de España de padre o madre, abuelo o abuela, que originariamente \
      hubieran sido españoles." }

/-- Article 22.3, as worded on 3 September 2021: legal, continuous residence. -/
def legal2021 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "2021-09-03"
    language := "es"
    quote := "3. En todos los casos, la residencia habrá de ser legal, continuada e inmediatamente \
      anterior a la petición." }

/-- 1978: one born in Spain to foreign parents, in the first case of article 18, who did not opt. -/
def native1978 : Exception Local Answer :=
  { name := "born-in-spain"
    summary := "Born in Spain, in the first case of article 18, without having opted."
    basis := [two1975, option1954]
    applies := fun _ l => l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 2, unit := .year } } [two1975, option1954] }

/-- 1978: one born abroad to a parent originally Spanish, in the second case of article 18, who did
not opt. -/
def descent1978 : Exception Local Answer :=
  { name := "born-abroad"
    summary := "Born abroad to a parent originally Spanish, without having opted."
    basis := [two1975, abroad1954]
    applies := fun _ l => l.descent && !l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 2, unit := .year } } [two1975, abroad1954] }

/-- 1978: a foreign national adopted by Spaniards while a minor. -/
def adopted1978 : Exception Local Answer :=
  { name := "adopted"
    summary := "A foreign national adopted by Spaniards while a minor."
    basis := [two1975]
    applies := fun _ l => l.adopted && !l.bornHere && !l.descent
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [two1975] }

/-- 1978: a national of origin of an Ibero-American country or of the Philippines. -/
def ibero1978 : Exception Local Answer :=
  { name := "ibero-american"
    summary := "A national of origin of an Ibero-American country or of the Philippines."
    basis := [two1975]
    applies := fun _ l => l.iberoamerican && !l.bornHere && !l.descent && !l.adopted
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [two1975] }

/-- 1978: one who rendered «señalados servicios» that favoured Spanish interests. -/
def merit1978 : Exception Local Answer :=
  { name := "services"
    summary := "Rendered «señalados servicios» that favoured Spanish interests notably."
    basis := [five1975]
    applies := fun _ l => l.merit && !l.bornHere && !l.descent && !l.adopted && !l.iberoamerican
    outcome := fun _ _ => .determined { residence := { count := 5, unit := .year } } [five1975] }

/-- From 29 December 1978 to 18 August 1982: articles 19 and 20 as worded then. -/
def from1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 8, day := 18 } }
    general :=
      { name := "residence"
        summary := "Any applicant no exception covers."
        basis := [law, route1978, ten1975, continuous1975]
        outcome := fun _ _ =>
          .determined { residence := { count := 10, unit := .year } } [ten1975] }
    exceptions := [native1978, descent1978, adopted1978, ibero1978, merit1978] }

/-- 1982: one born in Spain. -/
def native1982 : Exception Local Answer :=
  { name := "born-in-spain"
    summary := "Born in Spain."
    basis := [one1982, born1982]
    applies := fun _ l => l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1982, born1982] }

/-- 1982: one born abroad to a parent originally Spanish. -/
def descent1982 : Exception Local Answer :=
  { name := "born-abroad"
    summary := "Born abroad to a parent originally Spanish."
    basis := [one1982, abroad1982]
    applies := fun _ l => l.descent && !l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1982, abroad1982] }

/-- 1982: one who did not opt in time. -/
def lapsed1982 : Exception Local Answer :=
  { name := "did-not-opt"
    summary := "Did not exercise a right to opt in time."
    basis := [one1982, opt1982]
    applies := fun _ l => l.lapsed && !l.bornHere && !l.descent
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1982, opt1982] }

/-- 1982: one who married a Spaniard, even if the marriage has ended. -/
def spouse1982 : Exception Local Answer :=
  { name := "spouse"
    summary := "Married a Spaniard, even if the marriage has ended."
    basis := [one1982, married1982]
    applies := fun _ l =>
      (l.spouse || l.widowed || l.separated) && !l.bornHere && !l.descent && !l.lapsed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1982, married1982] }

/-- 1982: one whose marriage to a Spaniard was declared null, whose period a person must settle. -/
def annulled1982 : Exception Local Answer :=
  { name := "annulled"
    summary := "Married a Spaniard, and the marriage was declared null."
    basis := [one1982, married1982]
    applies := fun _ l =>
      l.annulled && !l.bornHere && !l.descent && !l.lapsed && !l.spouse && !l.widowed &&
        !l.separated
    outcome := fun _ _ => .undetermined [nullity] }

/-- 1982: a national of origin of an Ibero-American country or of the Philippines. -/
def ibero1982 : Exception Local Answer :=
  { name := "ibero-american"
    summary := "A national of origin of an Ibero-American country or of the Philippines."
    basis := [two1982]
    applies := fun _ l =>
      l.iberoamerican && !l.bornHere && !l.descent && !l.lapsed && !l.spouse && !l.widowed &&
        !l.separated && !l.annulled
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [two1982] }

/-- 1982: a national of origin of Andorra, Equatorial Guinea or Portugal. -/
def country1982 : Exception Local Answer :=
  { name := "listed-country"
    summary := "A national of origin of Andorra, Equatorial Guinea or Portugal."
    basis := [two1982]
    applies := fun _ l =>
      l.listed && !l.bornHere && !l.descent && !l.lapsed && !l.spouse && !l.widowed &&
        !l.separated && !l.annulled && !l.iberoamerican
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [two1982] }

/-- 1982: a Sephardic person. -/
def sephardi1982 : Exception Local Answer :=
  { name := "sephardic"
    summary := "A Sephardic person."
    basis := [two1982]
    applies := fun _ l =>
      l.sephardic && !l.bornHere && !l.descent && !l.lapsed && !l.spouse && !l.widowed &&
        !l.separated && !l.annulled && !l.iberoamerican && !l.listed
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [two1982] }

/-- From 19 August 1982 to 6 January 1991: article 22 as worded on 19 August 1982. -/
def from1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 8, day := 19 },
                 stop := some { year := 1991, month := 1, day := 6 } }
    general :=
      { name := "residence"
        summary := "Any applicant no exception covers."
        basis := [law, ten1982, legal1982]
        outcome := fun _ _ =>
          .determined { residence := { count := 10, unit := .year } } [ten1982] }
    exceptions :=
      [native1982, descent1982, lapsed1982, spouse1982, annulled1982, ibero1982, country1982,
        sephardi1982] }

/-- 1991: one born in Spain. -/
def native1991 : Exception Local Answer :=
  { name := "born-in-spain"
    summary := "Born in Spain."
    basis := [one1991, born1991]
    applies := fun _ l => l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, born1991] }

/-- 1991: one who did not opt in time. -/
def lapsed1991 : Exception Local Answer :=
  { name := "did-not-opt"
    summary := "Did not exercise a right to opt in time."
    basis := [one1991, opt1991]
    applies := fun _ l => l.lapsed && !l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, opt1991] }

/-- 1991: a ward of a Spanish citizen or institution for two consecutive years. -/
def ward1991 : Exception Local Answer :=
  { name := "ward"
    summary := "Two years in the tutela, guarda or acogimiento of a Spanish citizen or \
      institution."
    basis := [one1991, tutela1991]
    applies := fun _ l => l.ward && !l.bornHere && !l.lapsed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, tutela1991] }

/-- 1991: a spouse of a Spaniard, not separated. -/
def spouse1991 : Exception Local Answer :=
  { name := "spouse"
    summary := "Married to a Spaniard, and not separated."
    basis := [one1991, married1991]
    applies := fun _ l => l.spouse && !l.bornHere && !l.lapsed && !l.ward
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, married1991] }

/-- 1991: a widow or widower of a Spaniard, not separated at the death. -/
def widowed1991 : Exception Local Answer :=
  { name := "widowed"
    summary := "The widow or widower of a Spaniard, not separated at the death."
    basis := [one1991, widow1991]
    applies := fun _ l => l.widowed && !l.bornHere && !l.lapsed && !l.ward && !l.spouse
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, widow1991] }

/-- 1991: one born abroad to a parent originally Spanish. -/
def descent1991 : Exception Local Answer :=
  { name := "born-abroad"
    summary := "Born abroad to a parent originally Spanish."
    basis := [one1991, abroad1991]
    applies := fun _ l =>
      l.descent && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one1991, abroad1991] }

/-- 1991: a national of origin of an Ibero-American country or of the Philippines. -/
def ibero1991 : Exception Local Answer :=
  { name := "ibero-american"
    summary := "A national of origin of an Ibero-American country or of the Philippines."
    basis := [shorter1991]
    applies := fun _ l =>
      l.iberoamerican && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter1991] }

/-- 1991: a national of origin of Andorra, Equatorial Guinea or Portugal. -/
def country1991 : Exception Local Answer :=
  { name := "listed-country"
    summary := "A national of origin of Andorra, Equatorial Guinea or Portugal."
    basis := [shorter1991]
    applies := fun _ l =>
      l.listed && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.iberoamerican
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter1991] }

/-- 1991: a Sephardic person. -/
def sephardi1991 : Exception Local Answer :=
  { name := "sephardic"
    summary := "A Sephardic person."
    basis := [shorter1991]
    applies := fun _ l =>
      l.sephardic && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.iberoamerican && !l.listed
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter1991] }

/-- 1991: one granted asylum or refuge. -/
def refugee1991 : Exception Local Answer :=
  { name := "refugee"
    summary := "Granted asylum or refuge."
    basis := [shorter1991]
    applies := fun _ l =>
      (l.refugee || l.asylum) && !l.bornHere && !l.lapsed && !l.ward && !l.spouse &&
        !l.widowed && !l.descent && !l.iberoamerican && !l.listed && !l.sephardic
    outcome := fun _ _ => .determined { residence := { count := 5, unit := .year } } [shorter1991] }

/-- From 7 January 1991 to 8 January 2003: article 22 as worded on 7 January 1991. -/
def from1991 : Rule Local Answer :=
  { inForce := { start := { year := 1991, month := 1, day := 7 },
                 stop := some { year := 2003, month := 1, day := 8 } }
    general :=
      { name := "residence"
        summary := "Any applicant no exception covers."
        basis := [law, ten1991, legal1991]
        outcome := fun _ _ =>
          .determined { residence := { count := 10, unit := .year } } [ten1991] }
    exceptions :=
      [native1991, lapsed1991, ward1991, spouse1991, widowed1991, descent1991, ibero1991,
        country1991, sephardi1991, refugee1991] }

/-- 2003: one born in Spain. -/
def native2003 : Exception Local Answer :=
  { name := "born-in-spain"
    summary := "Born in Spain."
    basis := [one2003, born2003]
    applies := fun _ l => l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, born2003] }

/-- 2003: one who did not opt in time. -/
def lapsed2003 : Exception Local Answer :=
  { name := "did-not-opt"
    summary := "Did not exercise a right to opt in time."
    basis := [one2003, opt2003]
    applies := fun _ l => l.lapsed && !l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, opt2003] }

/-- 2003: a ward of a Spanish citizen or institution for two consecutive years. -/
def ward2003 : Exception Local Answer :=
  { name := "ward"
    summary := "Two years in the tutela, guarda or acogimiento of a Spanish citizen or \
      institution."
    basis := [one2003, tutela2003]
    applies := fun _ l => l.ward && !l.bornHere && !l.lapsed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, tutela2003] }

/-- 2003: a spouse of a Spaniard, not separated. -/
def spouse2003 : Exception Local Answer :=
  { name := "spouse"
    summary := "Married to a Spaniard, and not separated."
    basis := [one2003, married2003]
    applies := fun _ l => l.spouse && !l.bornHere && !l.lapsed && !l.ward
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, married2003] }

/-- 2003: a widow or widower of a Spaniard, not separated at the death. -/
def widowed2003 : Exception Local Answer :=
  { name := "widowed"
    summary := "The widow or widower of a Spaniard, not separated at the death."
    basis := [one2003, widow2003]
    applies := fun _ l => l.widowed && !l.bornHere && !l.lapsed && !l.ward && !l.spouse
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, widow2003] }

/-- 2003: one born abroad to a parent or grandparent originally Spanish. -/
def descent2003 : Exception Local Answer :=
  { name := "born-abroad"
    summary := "Born abroad to a parent or grandparent originally Spanish."
    basis := [one2003, abroad2003]
    applies := fun _ l =>
      (l.descent || l.grandchild) && !l.bornHere && !l.lapsed && !l.ward && !l.spouse &&
        !l.widowed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2003, abroad2003] }

/-- 2003: a national of origin of an Ibero-American country or of the Philippines. -/
def ibero2003 : Exception Local Answer :=
  { name := "ibero-american"
    summary := "A national of origin of an Ibero-American country or of the Philippines."
    basis := [shorter2003]
    applies := fun _ l =>
      l.iberoamerican && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.grandchild
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2003] }

/-- 2003: a national of origin of Andorra, Equatorial Guinea or Portugal. -/
def country2003 : Exception Local Answer :=
  { name := "listed-country"
    summary := "A national of origin of Andorra, Equatorial Guinea or Portugal."
    basis := [shorter2003]
    applies := fun _ l =>
      l.listed && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.grandchild && !l.iberoamerican
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2003] }

/-- 2003: a Sephardic person. -/
def sephardi2003 : Exception Local Answer :=
  { name := "sephardic"
    summary := "A Sephardic person."
    basis := [shorter2003]
    applies := fun _ l =>
      l.sephardic && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.grandchild && !l.iberoamerican && !l.listed
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2003] }

/-- 2003: a refugee. -/
def refugee2003 : Exception Local Answer :=
  { name := "refugee"
    summary := "A refugee."
    basis := [shorter2003]
    applies := fun _ l =>
      l.refugee && !l.bornHere && !l.lapsed && !l.ward && !l.spouse && !l.widowed &&
        !l.descent && !l.grandchild && !l.iberoamerican && !l.listed && !l.sephardic
    outcome := fun _ _ => .determined { residence := { count := 5, unit := .year } } [shorter2003] }

/-- From 9 January 2003 to 2 September 2021: article 22 as worded on 9 January 2003. -/
def from2003 : Rule Local Answer :=
  { inForce := { start := { year := 2003, month := 1, day := 9 },
                 stop := some { year := 2021, month := 9, day := 2 } }
    general :=
      { name := "residence"
        summary := "Any applicant no exception covers."
        basis := [law, ten2003, legal2003]
        outcome := fun _ _ =>
          .determined { residence := { count := 10, unit := .year } } [ten2003] }
    exceptions :=
      [native2003, lapsed2003, ward2003, spouse2003, widowed2003, descent2003, ibero2003,
        country2003, sephardi2003, refugee2003] }

/-- 2021: one born in Spain. -/
def native2021 : Exception Local Answer :=
  { name := "born-in-spain"
    summary := "Born in Spain."
    basis := [one2021, born2021]
    applies := fun _ l => l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, born2021] }

/-- 2021: one who did not opt in time. -/
def lapsed2021 : Exception Local Answer :=
  { name := "did-not-opt"
    summary := "Did not exercise a right to opt in time."
    basis := [one2021, opt2021]
    applies := fun _ l => l.lapsed && !l.bornHere
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, opt2021] }

/-- 2021: a ward of a Spanish citizen or institution for two consecutive years, the «curatela con
facultades de representación plena» included. -/
def ward2021 : Exception Local Answer :=
  { name := "ward"
    summary := "Two years in the tutela, full curatela, guarda or acogimiento of a Spanish \
      citizen or institution."
    basis := [one2021, tutela2021]
    applies := fun _ l => (l.ward || l.curatorship) && !l.bornHere && !l.lapsed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, tutela2021] }

/-- 2021: a spouse of a Spaniard, not separated. -/
def spouse2021 : Exception Local Answer :=
  { name := "spouse"
    summary := "Married to a Spaniard, and not separated."
    basis := [one2021, married2021]
    applies := fun _ l => l.spouse && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, married2021] }

/-- 2021: a widow or widower of a Spaniard, not separated at the death. -/
def widowed2021 : Exception Local Answer :=
  { name := "widowed"
    summary := "The widow or widower of a Spaniard, not separated at the death."
    basis := [one2021, widow2021]
    applies := fun _ l =>
      l.widowed && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship && !l.spouse
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, widow2021] }

/-- 2021: one born abroad to a parent or grandparent originally Spanish. -/
def descent2021 : Exception Local Answer :=
  { name := "born-abroad"
    summary := "Born abroad to a parent or grandparent originally Spanish."
    basis := [one2021, abroad2021]
    applies := fun _ l =>
      (l.descent || l.grandchild) && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship &&
        !l.spouse && !l.widowed
    outcome := fun _ _ =>
      .determined { residence := { count := 1, unit := .year } } [one2021, abroad2021] }

/-- 2021: a national of origin of an Ibero-American country or of the Philippines. -/
def ibero2021 : Exception Local Answer :=
  { name := "ibero-american"
    summary := "A national of origin of an Ibero-American country or of the Philippines."
    basis := [shorter2021]
    applies := fun _ l =>
      l.iberoamerican && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship && !l.spouse &&
        !l.widowed && !l.descent && !l.grandchild
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2021] }

/-- 2021: a national of origin of Andorra, Equatorial Guinea or Portugal. -/
def country2021 : Exception Local Answer :=
  { name := "listed-country"
    summary := "A national of origin of Andorra, Equatorial Guinea or Portugal."
    basis := [shorter2021]
    applies := fun _ l =>
      l.listed && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship && !l.spouse &&
        !l.widowed && !l.descent && !l.grandchild && !l.iberoamerican
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2021] }

/-- 2021: a Sephardic person. -/
def sephardi2021 : Exception Local Answer :=
  { name := "sephardic"
    summary := "A Sephardic person."
    basis := [shorter2021]
    applies := fun _ l =>
      l.sephardic && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship && !l.spouse &&
        !l.widowed && !l.descent && !l.grandchild && !l.iberoamerican && !l.listed
    outcome := fun _ _ => .determined { residence := { count := 2, unit := .year } } [shorter2021] }

/-- 2021: a refugee. -/
def refugee2021 : Exception Local Answer :=
  { name := "refugee"
    summary := "A refugee."
    basis := [shorter2021]
    applies := fun _ l =>
      l.refugee && !l.bornHere && !l.lapsed && !l.ward && !l.curatorship && !l.spouse &&
        !l.widowed && !l.descent && !l.grandchild && !l.iberoamerican && !l.listed &&
        !l.sephardic
    outcome := fun _ _ => .determined { residence := { count := 5, unit := .year } } [shorter2021] }

/-- From 3 September 2021: article 22 as worded on 3 September 2021. -/
def from2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 9, day := 3 } }
    general :=
      { name := "residence"
        summary := "Any applicant no exception covers."
        basis := [law, ten2021, legal2021]
        outcome := fun _ _ =>
          .determined { residence := { count := 10, unit := .year } } [ten2021] }
    exceptions :=
      [native2021, lapsed2021, ward2021, spouse2021, widowed2021, descent2021, ibero2021,
        country2021, sephardi2021, refugee2021] }

/-- Spain's cell for the residence naturalisation requires. The standard applicant is in none of
the classes. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ =>
      { spouse := false, refugee := false, bornHere := false, iberoamerican := false
        listed := false, sephardic := false, merit := false, adopted := false
        descent := false, grandchild := false, lapsed := false, ward := false
        curatorship := false, widowed := false, separated := false, annulled := false
        asylum := false }
    versions := [from1978, from1982, from1991, from2003, from2021] }

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
