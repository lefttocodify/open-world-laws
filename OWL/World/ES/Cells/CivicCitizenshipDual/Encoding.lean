import OWL.World.ES.Cells.CivicCitizenshipDual.Local

/-!
# Spain's dual citizenship: the encoding

Article 11.1 of the Constitution leaves nationality to the law. The Civil Code says when a
Spaniard who acquires another nationality loses the Spanish one, and what a foreigner who becomes
Spanish must renounce. The cell covers from 29 December 1978, the Constitution's first day in the
text mirror, in five versions, one for each wording of the Code's articles on that loss and on the
renunciation.

- From 29 December 1978, article 22 as worded in 1975: the loss takes effect only after three
  years abroad, and not for a man in active military service. The question gives neither fact.
  For an Ibero-American country or the Philippines there is no loss where an agreement with that
  State says so, and whether article 11.3 of the Constitution keeps the nationality without one is
  left to a person.
- From 19 August 1982, article 23: the loss needs three years abroad, and the person keeps the
  nationality on justifying that the acquisition was by reason of emigration. The nationality of
  a listed country causes no loss unless the person declares it.
- From 7 January 1991, article 24: the loss follows three years after the acquisition, and the
  nationality of a listed country causes none.
- From 9 January 2003, article 24: a declaration within the three years keeps the nationality.
- From 1 October 2015, article 23 b) also spares Sephardic people originating from Spain the
  renunciation.

A foreigner who is naturalised must renounce their nationality in every version. Before 19 August
1982 an agreement with an Ibero-American State or the Philippines may keep their nationality of
origin, and from 7 January 1991 the nationals of the listed countries need not renounce it. No
wording makes a person with two nationalities from birth choose one.

Each class to which a wording gives a different answer is an exception on a local fact: Spain at
war; a citizen under eighteen, living in Spain, in military service, emigrating or not a Spaniard
of origin; a country listed, with a treaty or with a particular link; a foreign national under
fourteen, Sephardic, or a child to whom a naturalisation extends; and a person with two
nationalities from birth who uses only the foreign one. One question may put several persons in
classes, such as a citizen under eighteen and a Sephardic person naturalised. So every exception
of a version answers with that version's answer for all the facts the question gives, and its
conditions exclude the exceptions listed before it in the version: the one named is the first
whose class the question gives.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- Constitution, article 11.1: the law governs nationality. -/
def law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-11", version := "1978-12-29"
    language := "es"
    quote := "1. La nacionalidad española se adquiere, se conserva y se pierde de acuerdo con lo \
      establecido por la ley." }

/-- Constitution, article 11.3, second sentence: naturalised in the countries it names. -/
def treaties : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-11", version := "1978-12-29"
    language := "es"
    quote := "En estos mismos países, aun cuando no reconozcan a sus ciudadanos un derecho \
      recíproco, podrán naturalizarse los españoles sin perder su nacionalidad de origen." }

/-- Constitution, repealing provision, paragraph 3: what is opposed to it is repealed. -/
def repealing : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-derogatoria", version := "1978-12-29"
    language := "es"
    quote := "3. Asimismo quedan derogadas cuantas disposiciones se opongan a lo establecido en \
      esta Constitución." }

/-- Article 22, first paragraph, as worded in 1975: acquiring another nationality. -/
def loss1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1975-05-25"
    language := "es"
    quote := "Perderán la nacionalidad española los que hubieran adquirido voluntariamente otra \
      nacionalidad." }

/-- Article 22, second paragraph, as worded in 1975: when the loss takes effect. -/
def effects1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1975-05-25"
    language := "es"
    quote := "Para que la pérdida produzca efectos, se requiere tener veintiún años cumplidos, o \
      dieciocho y hallarse emancipado; haber residido fuera de España, al menos, durante los tres \
      años inmediatamente anteriores, y, en cuanto a los varones, no estar sujetos al servicio \
      militar en período activo, salvo que medie dispensa del Gobierno." }

/-- Article 22, fourth paragraph, as worded in 1975: an agreement with the State. -/
def agreed1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1975-05-25"
    language := "es"
    quote := "No obstante lo dispuesto en el párrafo primero, la adquisición de la nacionalidad de \
      un país iberoamericano o de Filipinas no producirá pérdida de la nacionalidad española \
      cuando así se haya convenido expresamente con el Estado cuya nacionalidad se adquiere." }

/-- Article 22, fifth paragraph, as worded in 1975: the nationality of origin kept. -/
def correlative1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1975-05-25"
    language := "es"
    quote := "Correlativamente, y siempre que mediare convenio que de modo expreso así lo \
      establezca, la adquisición de la nacionalidad española no implicará la pérdida de la de \
      origen, cuando esta última fuera la de un país iberoamericano o de Filipinas." }

/-- Article 23, as worded in 1975: the other ways to lose the nationality. -/
def also1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1975-05-25"
    language := "es"
    quote := "También perderán la nacionalidad española: 1.º Los que entren al servicio de las \
      armas o ejerzan cargo público en un Estado extranjero contra la prohibición expresa de Jefe \
      del Estado español. 2.º Los que por sentencia firme sean condenados a la pérdida de la \
      nacionalidad española, conforme a lo establecido en las Leyes penales. 3.º Los hijos que se \
      encuentren bajo la patria potestad, si el que la ejerce pierde la nacionalidad española, \
      siempre que les corresponde la que adquiera éste." }

/-- Article 19, as worded on 17 November 1978: the renunciation. -/
def renounce1978 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-19", version := "1978-11-17"
    language := "es"
    quote := "Son requisitos comunes a ambas formas de adquirir la nacionalidad: 1.º La renuncia \
      previa a la nacionalidad anterior," }

/-- Article 23, first paragraph, as worded on 19 August 1982: another nationality. -/
def loss1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1982-08-19"
    language := "es"
    quote := "Perderán la nacionalidad española los que hallándose emancipados y residiendo fuera \
      de España con tres años de anterioridad adquieran voluntariamente otra nacionalidad. No la \
      perderán cuando justifiquen ante los Registros Consular o Central que la adquisición de la \
      nacionalidad extranjera se produjo por razón de emigración." }

/-- Article 23, second paragraph, as worded on 19 August 1982: since childhood. -/
def minor1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1982-08-19"
    language := "es"
    quote := "Cuando se trate de españoles que ostenten desde su menor edad, además, una \
      nacionalidad extranjera, sólo perderán la nacionalidad española si, una vez emancipados, \
      renunciaren expresamente a ella en cualquier momento." }

/-- Article 23, fourth paragraph, as worded on 19 August 1982: the listed countries. -/
def listed1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1982-08-19"
    language := "es"
    quote := "La adquisición de la nacionalidad de países Iberoamericanos, Andorra, Filipinas, \
      Guinea Ecuatorial y Portugal o de aquellos con los que se concierte un tratado de doble \
      nacionalidad, sólo producirá pérdida de la nacionalidad española de origen cuando el \
      interesado así lo declare expresamente en el Registro Civil una vez emancipado." }

/-- Article 20, as worded on 19 August 1982: the renunciation. -/
def renounce1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-20", version := "1982-08-19"
    language := "es"
    quote := "Son requisitos de esta adquisición por opción: La declaración de renuncia a la \
      nacionalidad anterior, el juramento o promesa de fidelidad al Rey y de obediencia a la \
      Constitución y a las Leyes, y la inscripción como español en el Registro Civil." }

/-- Article 22, as worded on 19 August 1982: a grant by residence needs it too. -/
def residence1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1982-08-19"
    language := "es"
    quote := "Para que la concesión tenga eficacia será necesario cumplir los requisitos \
      establecidos en al último párrafo del artículo 20." }

/-- Article 24.1, as worded on 7 January 1991: who loses the nationality. -/
def loss1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "1991-01-07"
    language := "es"
    quote := "1. Pierden la nacionalidad española los emancipados que, residiendo habitualmente en \
      el extranjero, adquieran voluntariamente otra nacionalidad o utilicen exclusivamente la \
      nacionalidad extranjera que tuvieran atribuida antes de la emancipación." }

/-- Article 24.2, as worded on 7 January 1991: three years. -/
def three1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "1991-01-07"
    language := "es"
    quote := "2. La pérdida se producirá una vez que transcurran tres años a contar, \
      respectivamente, desde la adquisición de la nacionalidad extranjera o desde la \
      emancipación." }

/-- Article 24.2, as worded on 7 January 1991: the listed countries. -/
def listed1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "1991-01-07"
    language := "es"
    quote := "La adquisición de la nacionalidad de países iberoamericanos, Andorra, Filipinas, \
      Guinea Ecuatorial o Portugal, no es bastante para producir, conforme a este apartado la \
      pérdida de la nacionalidad española de origen." }

/-- Article 23, as worded on 7 January 1991: the common requirements. -/
def common1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1991-01-07"
    language := "es"
    quote := "Son requisitos comunes para la validez de la adquisición de la nacionalidad española \
      por opción, carta de naturaleza o residencia:" }

/-- Article 23 b), as worded on 7 January 1991: the renunciation. -/
def renounce1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1991-01-07"
    language := "es"
    quote := "b) Que la misma persona declare que renuncia a su anterior nacionalidad." }

/-- Article 23 b), as worded on 7 January 1991: the listed countries exempted. -/
def exempt1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1991-01-07"
    language := "es"
    quote := "Quedan a salvo de este requisito los naturales de países mencionados en el apartado \
      2 del artículo 24." }

/-- Article 24.1, as worded on 9 January 2003: who loses the nationality. -/
def loss2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "1. Pierden la nacionalidad española los emancipados que, residiendo habitualmente en \
      el extranjero, adquieran voluntariamente otra nacionalidad o utilicen exclusivamente la \
      nacionalidad extranjera que tuvieran atribuida antes de la emancipación." }

/-- Article 24.1, as worded on 9 January 2003: three years. -/
def three2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "La pérdida se producirá una vez que transcurran tres años, a contar, \
      respectivamente, desde la adquisición de la nacionalidad extranjera o desde la \
      emancipación." }

/-- Article 24.1, as worded on 9 January 2003: the declaration that keeps it. -/
def keep2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "No obstante, los interesados podrán evitar la pérdida si dentro del plazo indicado \
      declaran su voluntad de conservar la nacionalidad española al encargado del Registro Civil." }

/-- Article 24.1, as worded on 9 January 2003: the listed countries. -/
def listed2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "La adquisición de la nacionalidad de países iberoamericanos, Andorra, Filipinas, \
      Guinea Ecuatorial o Portugal no es bastante para producir, conforme a este apartado, la \
      pérdida de la nacionalidad española de origen." }

/-- Article 24.3, as worded on 9 January 2003: born abroad to a parent born abroad. -/
def abroad2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "3. Los que habiendo nacido y residiendo en el extranjero ostenten la nacionalidad \
      española por ser hijos de padre o madre españoles, también nacidos en el extranjero, cuando \
      las leyes del país donde residan les atribuyan la nacionalidad del mismo, perderán, en todo \
      caso, la nacionalidad española si no declaran su voluntad de conservarla ante el encargado \
      del Registro Civil en el plazo de tres años, a contar desde su mayoría de edad o \
      emancipación." }

/-- Article 23, as worded on 9 January 2003: the common requirements. -/
def common2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2003-01-09"
    language := "es"
    quote := "Son requisitos comunes para la validez de la adquisición de la nacionalidad española \
      por opción, carta de naturaleza o residencia:" }

/-- Article 23 b), as worded on 9 January 2003: the renunciation. -/
def renounce2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2003-01-09"
    language := "es"
    quote := "b) Que la misma persona declare que renuncia a su anterior nacionalidad." }

/-- Article 23 b), as worded on 9 January 2003: the listed countries exempted. -/
def exempt2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2003-01-09"
    language := "es"
    quote := "Quedan a salvo de este requisito los naturales de países mencionados en el apartado \
      1 del artículo 24" }

/-- Constitution, article 11.3, first sentence: the treaties of dual nationality. -/
def concert : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-11", version := "1978-12-29"
    language := "es"
    quote := "El Estado podrá concertar tratados de doble nacionalidad con los países \
      iberoamericanos o con aquellos que hayan tenido o tengan una particular vinculación con \
      España." }

/-- Constitution, article 96.1: a treaty published in Spain is part of its law. -/
def incorporated : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-96", version := "1978-12-29"
    language := "es"
    quote := "1. Los tratados internacionales válidamente celebrados, una vez publicados \
      oficialmente en España, formarán parte del ordenamiento interno." }

/-- Article 22, third paragraph, as worded in 1975: Spain at war. -/
def war1975 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-22", version := "1975-05-25"
    language := "es"
    quote := "No podrá perderse la nacionalidad española por adquisición voluntaria de otra, \
      incluso por razón de matrimonio, si España se hallare en guerra." }

/-- Article 19, as worded on 17 November 1978: the nationality extends to the children. -/
def extend1978 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-19", version := "1978-11-17"
    language := "es"
    quote := "La nacionalidad así obtenida se extiende a los hijos que se encuentren bajo la \
      patria potestad." }

/-- Article 23, third paragraph, as worded on 19 August 1982: Spain at war. -/
def war1982 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1982-08-19"
    language := "es"
    quote := "No se perderá la nacionalidad española en virtud de lo dispuesto en este artículo, \
      si España se hallase en guerra." }

/-- Article 24.4, as worded on 7 January 1991: Spain at war. -/
def war1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "1991-01-07"
    language := "es"
    quote := "4. No se pierde la nacionalidad española, en virtud de lo dispuesto en este \
      precepto, si España se hallare en guerra." }

/-- Article 23 a), as worded on 7 January 1991: the oath, from fourteen. -/
def oath1991 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "1991-01-07"
    language := "es"
    quote := "a) Que el mayor de catorce años, y capaz para prestar una declaración por sí, jure \
      o prometa fidelidad al Rey y obediencia a la Constitución y a las Leyes." }

/-- Article 24.4, as worded on 9 January 2003: Spain at war. -/
def war2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-24", version := "2003-01-09"
    language := "es"
    quote := "4. No se pierde la nacionalidad española, en virtud de lo dispuesto en este \
      precepto, si España se hallare en guerra." }

/-- Article 23 a), as worded on 9 January 2003: the oath, from fourteen. -/
def oath2003 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2003-01-09"
    language := "es"
    quote := "a) Que el mayor de catorce años y capaz para prestar una declaración por sí jure o \
      prometa fidelidad al Rey y obediencia a la Constitución y a las leyes." }

/-- Article 23, as worded on 1 October 2015: the common requirements. -/
def common2015 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2015-10-01"
    language := "es"
    quote := "Son requisitos comunes para la validez de la adquisición de la nacionalidad española \
      por opción, carta de naturaleza o residencia:" }

/-- Article 23 a), as worded on 1 October 2015: the oath, from fourteen. -/
def oath2015 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2015-10-01"
    language := "es"
    quote := "a) Que el mayor de catorce años y capaz para prestar una declaración por sí jure o \
      prometa fidelidad al Rey y obediencia a la Constitución y a las leyes." }

/-- Article 23 b), as worded on 1 October 2015: the renunciation. -/
def renounce2015 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2015-10-01"
    language := "es"
    quote := "b) Que la misma persona declare que renuncia a su anterior nacionalidad." }

/-- Article 23 b), as worded on 1 October 2015: the listed countries and Sephardic people
exempted. -/
def exempt2015 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-23", version := "2015-10-01"
    language := "es"
    quote := "Quedan a salvo de este requisito los naturales de países mencionados en el apartado \
      1 del artículo 24 y los sefardíes originarios de España." }

/-- From 29 December 1978 to 18 August 1982: whether the citizen lived abroad for the three years
before. -/
def abroad : Blocker :=
  .fact "whether the citizen had lived outside Spain for at least the three years immediately \
    before acquiring the other nationality: article 22 of the Civil Code as worded in 1975 gives \
    the loss effect only on «haber residido fuera de España, al menos, durante los tres años \
    inmediatamente anteriores»"

/-- From 29 December 1978 to 18 August 1982: whether the citizen is a man in active military
service. -/
def service : Blocker :=
  .fact "whether the citizen is a man subject to military service in its active period, without \
    the Government's dispensation: article 22 of the Civil Code as worded in 1975 gives the loss \
    no effect for «los varones» while they are «sujetos al servicio militar en período activo, \
    salvo que medie dispensa del Gobierno»"

/-- From 29 December 1978 to 18 August 1982, for a listed country: the agreements, which the
mirror does not hold. -/
def agreements : Blocker :=
  .gap "the agreements with each Ibero-American State and with the Philippines under which, by \
    the fourth and fifth paragraphs of article 22 of the Civil Code as worded in 1975, a \
    Spaniard who acquires that State's nationality keeps the Spanish one, «cuando así se haya \
    convenido expresamente con el Estado cuya nacionalidad se adquiere», and one of its \
    nationals who acquires the Spanish nationality keeps that of origin, «siempre que mediare \
    convenio que de modo expreso así lo establezca»: the text mirror holds none of them"

/-- From 29 December 1978 to 18 August 1982, for a listed country: whether article 11.3 of the
Constitution keeps the nationality without an agreement. -/
def constitution : Blocker :=
  .human treaties "En estos mismos países"
    "Whether, from 29 December 1978, the second sentence of article 11.3 of the Constitution \
    keeps the Spanish nationality of a Spaniard who acquires that of an Ibero-American country, \
    or of the Philippines if it is one of those «que hayan tenido o tengan una particular \
    vinculación con España», without an agreement with that State. If it does, the fourth \
    paragraph of article 22 of the Civil Code as worded in 1975, which asks for one, is opposed \
    to it and was repealed by paragraph 3 of the Constitution's repealing provision, and the \
    agreements no longer matter for the acquisition of that nationality."

/-- From 19 August 1982 to 6 January 1991: whether the citizen had lived abroad for three years.
-/
def threeYears : Blocker :=
  .fact "whether the citizen had lived outside Spain for three years when acquiring the other \
    nationality: article 23 of the Civil Code as worded on 19 August 1982 takes the Spanish one \
    only from those «residiendo fuera de España con tres años de anterioridad»"

/-- From 19 August 1982 to 6 January 1991: whether the acquisition was by reason of emigration.
-/
def emigration : Blocker :=
  .human loss1982 "por razón de emigración"
    "Whether the citizen acquired the other nationality by reason of emigration, which the \
    citizen must justify before the Consular or Central Registry. If the registry accepts the \
    justification, the citizen keeps the Spanish nationality."

/-- In every version, for a country with a treaty of dual nationality: the treaty, which the
mirror does not hold. -/
def treatyText : Blocker :=
  .gap "the treaty of dual nationality between Spain and the country of the other nationality, \
    which article 11.3 of the Constitution lets the State conclude and which, by article 96.1, \
    forms part of Spain's law once published there: the text mirror holds none of Spain's \
    conventions on nationality with other States. Its manifest records thirteen, from that with \
    Chile, in force from 28 October 1958, to that with France, in force from 1 April 2022, none \
    with its text"

/-- In every version, for a country with a particular link that the Code does not list and no
treaty covers: whether article 11.3 of the Constitution keeps the nationality. -/
def linkPoint : Blocker :=
  .human treaties "En estos mismos países"
    "Whether the second sentence of article 11.3 of the Constitution keeps the Spanish \
    nationality of origin of a Spaniard who acquires the nationality of a country that has had \
    or has a particular link with Spain, which the Civil Code does not list on the day and with \
    which Spain has no treaty of dual nationality. «En estos mismos países» may mean every \
    country that the first sentence names, or only those with which a treaty is concluded. If \
    the article keeps it, the citizen keeps the Spanish nationality; if not, the Code's rule for \
    any other country applies."

/-- From 29 December 1978 to 18 August 1982: whether the renunciation binds a child to whom a
naturalisation extends. -/
def extension : Blocker :=
  .human extend1978 "se extiende a los hijos"
    "Whether the requirements that article 19 as worded on 17 November 1978 sets for both ways of \
    acquiring the nationality, the first of them «La renuncia previa a la nacionalidad \
    anterior», bind a child under the parental authority of one naturalised, to whom the \
    nationality so obtained extends. The article sets an age for «el que pretenda adquirir la \
    nacionalidad española», eighteen, or sixteen and emancipated, and none for the child."

/-- From 29 December 1978 to 18 August 1982: the answer for every class the question gives. A
class of the citizen's keeps the nationality whatever the country, and a listed country, a treaty
or a particular link leaves the loss to the text that may keep it. -/
def answer1978 : Local → Answer := fun l =>
  { acquiring :=
      if l.war then .determined .keeps [war1975]
      else if l.minor || l.emancipated || l.home || l.recent || l.conscript then
        .determined .keeps [effects1975]
      else if l.listed && l.derived then .undetermined [agreements]
      else if l.listed then .undetermined [agreements, constitution]
      else if l.treaty then .undetermined [treatyText]
      else if l.linked && !l.derived then .undetermined [linkPoint]
      else .undetermined [abroad, service]
    naturalising :=
      if l.listed && l.extended then .undetermined [agreements, extension]
      else if l.listed then .undetermined [agreements]
      else if l.treaty && l.extended then .undetermined [treatyText, extension]
      else if l.treaty then .undetermined [treatyText]
      else if l.extended then .undetermined [extension]
      else .determined true [renounce1978]
    fromBirth := .determined true [loss1975, also1975] }

/-- From 19 August 1982 to 6 January 1991: the answer for every class the question gives. -/
def answer1982 : Local → Answer := fun l =>
  { acquiring :=
      if l.war then .determined .keeps [war1982]
      else if l.minor || l.home || l.recent then .determined .keeps [loss1982]
      else if (l.listed || l.treaty) && !l.derived then .determined .keeps [listed1982]
      else if l.treaty then .undetermined [treatyText]
      else if l.linked && !l.derived then .undetermined [linkPoint]
      else if l.emigrant then .determined .losesUnless [loss1982]
      else .undetermined [threeYears, emigration]
    naturalising :=
      if l.treaty then .undetermined [treatyText]
      else .determined true [renounce1982, residence1982]
    fromBirth := .determined true [minor1982] }

/-- From 7 January 1991 to 8 January 2003: the answer for every class the question gives. -/
def answer1991 : Local → Answer := fun l =>
  { acquiring :=
      if l.war then .determined .keeps [war1991]
      else if l.minor || l.home then .determined .keeps [loss1991]
      else if l.listed && !l.derived then .determined .keeps [listed1991]
      else if l.treaty then .undetermined [treatyText]
      else if l.linked && !l.derived then .undetermined [linkPoint]
      else .determined .loses [loss1991, three1991]
    naturalising :=
      if l.listed then .determined false [common1991, renounce1991, exempt1991, listed1991]
      else if l.young then .determined false [common1991, oath1991, renounce1991]
      else if l.treaty then .undetermined [treatyText]
      else .determined true [common1991, renounce1991]
    fromBirth :=
      if l.exclusive && l.war then .determined true [loss1991, war1991]
      else if l.exclusive && l.treaty then .undetermined [treatyText]
      else if l.exclusive then .determined false [loss1991, three1991]
      else .determined true [loss1991] }

/-- From 9 January 2003 to 30 September 2015: the answer for every class the question gives. -/
def answer2003 : Local → Answer := fun l =>
  { acquiring :=
      if l.war then .determined .keeps [war2003]
      else if l.minor || l.home then .determined .keeps [loss2003]
      else if l.listed && !l.derived then .determined .keeps [listed2003]
      else if l.treaty then .undetermined [treatyText]
      else if l.linked && !l.derived then .undetermined [linkPoint]
      else .determined .losesUnless [loss2003, three2003, keep2003]
    naturalising :=
      if l.listed then .determined false [common2003, renounce2003, exempt2003, listed2003]
      else if l.young then .determined false [common2003, oath2003, renounce2003]
      else if l.treaty then .undetermined [treatyText]
      else .determined true [common2003, renounce2003]
    fromBirth := .determined true [loss2003, abroad2003] }

/-- From 1 October 2015: the answer for every class the question gives. Article 24 keeps its
wording of 9 January 2003, and article 23 b) also spares Sephardic people the renunciation. -/
def answer2015 : Local → Answer := fun l =>
  { acquiring := (answer2003 l).acquiring
    naturalising :=
      if l.listed then .determined false [common2015, renounce2015, exempt2015, listed2003]
      else if l.young then .determined false [common2015, oath2015, renounce2015]
      else if l.sephardic then .determined false [common2015, renounce2015, exempt2015]
      else if l.treaty then .undetermined [treatyText]
      else .determined true [common2015, renounce2015]
    fromBirth := .determined true [loss2003, abroad2003] }

/-- From 29 December 1978 to 18 August 1982: Spain at war. -/
def wartime1978 : Exception Local Answer :=
  { name := "at-war"
    summary := "Spain at war: no voluntary acquisition of another nationality loses the Spanish \
      one."
    basis := [war1975]
    applies := fun _ l => l.war
    outcome := fun _ l => .determined (answer1978 l) [war1975] }

/-- From 29 December 1978 to 18 August 1982: a citizen under eighteen. -/
def underage1978 : Exception Local Answer :=
  { name := "under-eighteen"
    summary := "A citizen under eighteen, emancipated or not: the loss takes no effect."
    basis := [effects1975]
    applies := fun _ l => (l.minor || l.emancipated) && !l.war
    outcome := fun _ l => .determined (answer1978 l) [effects1975] }

/-- From 29 December 1978 to 18 August 1982: a citizen without the three years abroad. -/
def resident1978 : Exception Local Answer :=
  { name := "under-three-years-abroad"
    summary := "A citizen who lives in Spain, or had not lived outside Spain for the three years \
      before: the loss takes no effect."
    basis := [effects1975]
    applies := fun _ l => (l.home || l.recent) && !l.war && !l.minor && !l.emancipated
    outcome := fun _ l => .determined (answer1978 l) [effects1975] }

/-- From 29 December 1978 to 18 August 1982: a man in active military service. -/
def soldier1978 : Exception Local Answer :=
  { name := "military-service"
    summary := "A man subject to military service in its active period, without the Government's \
      dispensation: the loss takes no effect."
    basis := [effects1975]
    applies := fun _ l =>
      l.conscript && !l.war && !l.minor && !l.emancipated && !l.home && !l.recent
    outcome := fun _ l => .determined (answer1978 l) [effects1975] }

/-- From 29 December 1978 to 18 August 1982: a Spaniard not of origin. -/
def acquired1978 : Exception Local Answer :=
  { name := "not-of-origin"
    summary := "A Spaniard not of origin, with the nationality of a listed country, a country with \
      a treaty or one with a particular link: article 11.3 of the Constitution keeps only a \
      nationality of origin."
    basis := [agreed1975, treaties]
    applies := fun _ l =>
      l.derived && (l.listed || l.treaty || l.linked) && !l.war && !l.minor && !l.emancipated &&
        !l.home && !l.recent && !l.conscript
    outcome := fun _ l => .determined (answer1978 l) [agreed1975, treaties] }

/-- From 29 December 1978 to 18 August 1982: an Ibero-American country or the Philippines. -/
def country1978 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country or of the Philippines."
    basis := [agreed1975, correlative1975, renounce1978, treaties, repealing]
    applies := fun _ l =>
      l.listed && !l.derived && !l.war && !l.minor && !l.emancipated && !l.home && !l.recent &&
        !l.conscript
    outcome := fun _ l =>
      .determined (answer1978 l) [agreed1975, correlative1975, renounce1978, treaties] }

/-- From 29 December 1978 to 18 August 1982: a country with a treaty of dual nationality. -/
def bilateral1978 : Exception Local Answer :=
  { name := "treaty-country"
    summary := "The nationality of a country with a treaty of dual nationality with Spain, which \
      the Code does not list."
    basis := [concert, incorporated]
    applies := fun _ l =>
      l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.emancipated && !l.home &&
        !l.recent && !l.conscript
    outcome := fun _ l => .determined (answer1978 l) [concert, incorporated] }

/-- From 29 December 1978 to 18 August 1982: a country with a particular link. -/
def link1978 : Exception Local Answer :=
  { name := "particular-link"
    summary := "The nationality of a country with a particular link with Spain, which the Code \
      does not list and with which Spain has no treaty."
    basis := [concert, treaties]
    applies := fun _ l =>
      l.linked && !l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.emancipated &&
        !l.home && !l.recent && !l.conscript
    outcome := fun _ l => .determined (answer1978 l) [concert, treaties] }

/-- From 29 December 1978 to 18 August 1982: a child to whom a naturalisation extends. -/
def children1978 : Exception Local Answer :=
  { name := "extended-to-children"
    summary := "A child under the parental authority of one naturalised, to whom the nationality \
      extends."
    basis := [extend1978, renounce1978]
    applies := fun _ l =>
      l.extended && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor && !l.emancipated &&
        !l.home && !l.recent && !l.conscript
    outcome := fun _ l => .determined (answer1978 l) [extend1978, renounce1978] }

/-- From 29 December 1978, the day the Constitution came into force, to 18 August 1982: articles
22 and 23 as worded in 1975, and article 19 as worded on 17 November 1978. -/
def from1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 8, day := 18 } }
    general :=
      { name := "wording-1975"
        summary := "Any other country, under articles 19, 22 and 23 of the Civil Code."
        basis := [law, loss1975, effects1975, also1975, renounce1978]
        outcome := fun _ _ =>
          .determined
            { acquiring := .undetermined [abroad, service]
              naturalising := .determined true [renounce1978]
              fromBirth := .determined true [loss1975, also1975] }
            [law, loss1975, effects1975, renounce1978] }
    exceptions :=
      [wartime1978, underage1978, resident1978, soldier1978, acquired1978, country1978,
        bilateral1978, link1978, children1978] }

/-- From 19 August 1982 to 6 January 1991: Spain at war. -/
def wartime1982 : Exception Local Answer :=
  { name := "at-war"
    summary := "Spain at war: article 23 takes the nationality from no one."
    basis := [war1982]
    applies := fun _ l => l.war
    outcome := fun _ l => .determined (answer1982 l) [war1982] }

/-- From 19 August 1982 to 6 January 1991: a citizen not emancipated. -/
def underage1982 : Exception Local Answer :=
  { name := "not-emancipated"
    summary := "A citizen under eighteen and not emancipated: the loss is for the emancipated."
    basis := [loss1982]
    applies := fun _ l => l.minor && !l.war
    outcome := fun _ l => .determined (answer1982 l) [loss1982] }

/-- From 19 August 1982 to 6 January 1991: a citizen without the three years abroad. -/
def resident1982 : Exception Local Answer :=
  { name := "under-three-years-abroad"
    summary := "A citizen who lives in Spain, or had not lived outside Spain for the three years \
      before: the loss is for those who had."
    basis := [loss1982]
    applies := fun _ l => (l.home || l.recent) && !l.war && !l.minor
    outcome := fun _ l => .determined (answer1982 l) [loss1982] }

/-- From 19 August 1982 to 6 January 1991: a Spaniard not of origin. -/
def acquired1982 : Exception Local Answer :=
  { name := "not-of-origin"
    summary := "A Spaniard not of origin, with the nationality of a listed country, a country with \
      a treaty or one with a particular link: article 23 spares only the nationality of origin."
    basis := [listed1982, treaties]
    applies := fun _ l =>
      l.derived && (l.listed || l.treaty || l.linked) && !l.war && !l.minor && !l.home &&
        !l.recent
    outcome := fun _ l => .determined (answer1982 l) [listed1982, treaties] }

/-- From 19 August 1982 to 6 January 1991: the countries article 23 lists. -/
def country1982 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed1982]
    applies := fun _ l => l.listed && !l.derived && !l.war && !l.minor && !l.home && !l.recent
    outcome := fun _ l =>
      .determined (answer1982 l) [listed1982, renounce1982, residence1982, minor1982] }

/-- From 19 August 1982 to 6 January 1991: a country with a treaty of dual nationality. -/
def bilateral1982 : Exception Local Answer :=
  { name := "treaty-country"
    summary := "The nationality of a country with a treaty of dual nationality with Spain, which \
      the Code does not list."
    basis := [listed1982, concert, incorporated]
    applies := fun _ l =>
      l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home && !l.recent
    outcome := fun _ l => .determined (answer1982 l) [listed1982, concert, incorporated] }

/-- From 19 August 1982 to 6 January 1991: a country with a particular link. -/
def link1982 : Exception Local Answer :=
  { name := "particular-link"
    summary := "The nationality of a country with a particular link with Spain, which the Code \
      does not list and with which Spain has no treaty."
    basis := [concert, treaties]
    applies := fun _ l =>
      l.linked && !l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home &&
        !l.recent
    outcome := fun _ l => .determined (answer1982 l) [concert, treaties] }

/-- From 19 August 1982 to 6 January 1991: an acquisition by reason of emigration. -/
def emigrant1982 : Exception Local Answer :=
  { name := "emigrant"
    summary := "A citizen who acquired the other nationality by reason of emigration: they keep \
      the Spanish one on justifying it before the registry."
    basis := [loss1982]
    applies := fun _ l =>
      l.emigrant && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor && !l.home &&
        !l.recent
    outcome := fun _ l => .determined (answer1982 l) [loss1982] }

/-- From 19 August 1982 to 6 January 1991: articles 20, 22 and 23 as worded on 19 August 1982. -/
def from1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 8, day := 19 },
                 stop := some { year := 1991, month := 1, day := 6 } }
    general :=
      { name := "wording-1982"
        summary := "Any other country, under articles 20, 22 and 23 of the Civil Code."
        basis := [law, loss1982, minor1982, renounce1982, residence1982]
        outcome := fun _ _ =>
          .determined
            { acquiring := .undetermined [threeYears, emigration]
              naturalising := .determined true [renounce1982, residence1982]
              fromBirth := .determined true [minor1982] }
            [law, loss1982, minor1982, renounce1982, residence1982] }
    exceptions :=
      [wartime1982, underage1982, resident1982, acquired1982, country1982, bilateral1982,
        link1982, emigrant1982] }

/-- From 7 January 1991 to 8 January 2003: Spain at war. -/
def wartime1991 : Exception Local Answer :=
  { name := "at-war"
    summary := "Spain at war: article 24 takes the nationality from no one."
    basis := [war1991]
    applies := fun _ l => l.war
    outcome := fun _ l => .determined (answer1991 l) [war1991] }

/-- From 7 January 1991 to 8 January 2003: a citizen not emancipated. -/
def underage1991 : Exception Local Answer :=
  { name := "not-emancipated"
    summary := "A citizen under eighteen and not emancipated: the loss is for the emancipated."
    basis := [loss1991]
    applies := fun _ l => l.minor && !l.war
    outcome := fun _ l => .determined (answer1991 l) [loss1991] }

/-- From 7 January 1991 to 8 January 2003: a citizen who lives in Spain. -/
def resident1991 : Exception Local Answer :=
  { name := "living-in-spain"
    summary := "A citizen who lives in Spain: the loss is for those living abroad."
    basis := [loss1991]
    applies := fun _ l => l.home && !l.war && !l.minor
    outcome := fun _ l => .determined (answer1991 l) [loss1991] }

/-- From 7 January 1991 to 8 January 2003: a Spaniard not of origin. -/
def acquired1991 : Exception Local Answer :=
  { name := "not-of-origin"
    summary := "A Spaniard not of origin, with the nationality of a listed country, a country with \
      a treaty or one with a particular link: article 24 spares only the nationality of origin."
    basis := [listed1991, treaties]
    applies := fun _ l =>
      l.derived && (l.listed || l.treaty || l.linked) && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer1991 l) [listed1991, treaties] }

/-- From 7 January 1991 to 8 January 2003: the countries article 24.2 lists. -/
def country1991 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed1991, exempt1991]
    applies := fun _ l => l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l =>
      .determined (answer1991 l) [listed1991, common1991, renounce1991, exempt1991, loss1991] }

/-- From 7 January 1991 to 8 January 2003: a country with a treaty of dual nationality. -/
def bilateral1991 : Exception Local Answer :=
  { name := "treaty-country"
    summary := "The nationality of a country with a treaty of dual nationality with Spain, which \
      the Code does not list."
    basis := [concert, incorporated]
    applies := fun _ l => l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer1991 l) [concert, incorporated] }

/-- From 7 January 1991 to 8 January 2003: a country with a particular link. -/
def link1991 : Exception Local Answer :=
  { name := "particular-link"
    summary := "The nationality of a country with a particular link with Spain, which the Code \
      does not list and with which Spain has no treaty."
    basis := [concert, treaties]
    applies := fun _ l =>
      l.linked && !l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer1991 l) [concert, treaties] }

/-- From 7 January 1991 to 8 January 2003: a foreign national under fourteen. -/
def child1991 : Exception Local Answer :=
  { name := "under-fourteen"
    summary := "A foreign national under fourteen, or not able to make a declaration by \
      themselves: the renunciation is asked of the one who swears the oath."
    basis := [common1991, oath1991, renounce1991]
    applies := fun _ l =>
      l.young && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer1991 l) [common1991, oath1991, renounce1991] }

/-- From 7 January 1991 to 8 January 2003: one who uses only the foreign nationality. -/
def exclusive1991 : Exception Local Answer :=
  { name := "exclusive-use"
    summary := "A person with two nationalities from birth, emancipated and living abroad, who \
      uses only the foreign one: they lose the Spanish one three years after emancipation."
    basis := [loss1991, three1991]
    applies := fun _ l =>
      l.exclusive && !l.young && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor &&
        !l.home
    outcome := fun _ l => .determined (answer1991 l) [loss1991, three1991] }

/-- From 7 January 1991 to 8 January 2003: articles 23 and 24 as worded on 7 January 1991. -/
def from1991 : Rule Local Answer :=
  { inForce := { start := { year := 1991, month := 1, day := 7 },
                 stop := some { year := 2003, month := 1, day := 8 } }
    general :=
      { name := "wording-1991"
        summary := "Any other country, under articles 23 and 24 of the Civil Code."
        basis := [law, loss1991, three1991, common1991, renounce1991]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .loses [loss1991, three1991]
              naturalising := .determined true [common1991, renounce1991]
              fromBirth := .determined true [loss1991] }
            [law, loss1991, three1991, common1991, renounce1991] }
    exceptions :=
      [wartime1991, underage1991, resident1991, acquired1991, country1991, bilateral1991,
        link1991, child1991, exclusive1991] }

/-- From 9 January 2003 to 30 September 2015: Spain at war. -/
def wartime2003 : Exception Local Answer :=
  { name := "at-war"
    summary := "Spain at war: article 24 takes the nationality from no one."
    basis := [war2003]
    applies := fun _ l => l.war
    outcome := fun _ l => .determined (answer2003 l) [war2003] }

/-- From 9 January 2003 to 30 September 2015: a citizen not emancipated. -/
def underage2003 : Exception Local Answer :=
  { name := "not-emancipated"
    summary := "A citizen under eighteen and not emancipated: the loss is for the emancipated."
    basis := [loss2003]
    applies := fun _ l => l.minor && !l.war
    outcome := fun _ l => .determined (answer2003 l) [loss2003] }

/-- From 9 January 2003 to 30 September 2015: a citizen who lives in Spain. -/
def resident2003 : Exception Local Answer :=
  { name := "living-in-spain"
    summary := "A citizen who lives in Spain: the loss is for those living abroad."
    basis := [loss2003]
    applies := fun _ l => l.home && !l.war && !l.minor
    outcome := fun _ l => .determined (answer2003 l) [loss2003] }

/-- From 9 January 2003 to 30 September 2015: a Spaniard not of origin. -/
def acquired2003 : Exception Local Answer :=
  { name := "not-of-origin"
    summary := "A Spaniard not of origin, with the nationality of a listed country, a country with \
      a treaty or one with a particular link: article 24 spares only the nationality of origin."
    basis := [listed2003, treaties]
    applies := fun _ l =>
      l.derived && (l.listed || l.treaty || l.linked) && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2003 l) [listed2003, treaties] }

/-- From 9 January 2003 to 30 September 2015: the countries article 24.1 lists. -/
def country2003 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed2003, exempt2003]
    applies := fun _ l => l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l =>
      .determined (answer2003 l)
        [listed2003, common2003, renounce2003, exempt2003, loss2003, abroad2003] }

/-- From 9 January 2003 to 30 September 2015: a country with a treaty of dual nationality. -/
def bilateral2003 : Exception Local Answer :=
  { name := "treaty-country"
    summary := "The nationality of a country with a treaty of dual nationality with Spain, which \
      the Code does not list."
    basis := [concert, incorporated]
    applies := fun _ l => l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2003 l) [concert, incorporated] }

/-- From 9 January 2003 to 30 September 2015: a country with a particular link. -/
def link2003 : Exception Local Answer :=
  { name := "particular-link"
    summary := "The nationality of a country with a particular link with Spain, which the Code \
      does not list and with which Spain has no treaty."
    basis := [concert, treaties]
    applies := fun _ l =>
      l.linked && !l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2003 l) [concert, treaties] }

/-- From 9 January 2003 to 30 September 2015: a foreign national under fourteen. -/
def child2003 : Exception Local Answer :=
  { name := "under-fourteen"
    summary := "A foreign national under fourteen, or not able to make a declaration by \
      themselves: the renunciation is asked of the one who swears the oath."
    basis := [common2003, oath2003, renounce2003]
    applies := fun _ l =>
      l.young && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2003 l) [common2003, oath2003, renounce2003] }

/-- From 9 January 2003 to 30 September 2015: articles 23 and 24 as worded on 9 January 2003. -/
def from2003 : Rule Local Answer :=
  { inForce := { start := { year := 2003, month := 1, day := 9 },
                 stop := some { year := 2015, month := 9, day := 30 } }
    general :=
      { name := "wording-2003"
        summary := "Any other country, under articles 23 and 24 of the Civil Code."
        basis := [law, loss2003, three2003, keep2003, abroad2003, common2003, renounce2003]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
              naturalising := .determined true [common2003, renounce2003]
              fromBirth := .determined true [loss2003, abroad2003] }
            [law, loss2003, three2003, keep2003, common2003, renounce2003, abroad2003] }
    exceptions :=
      [wartime2003, underage2003, resident2003, acquired2003, country2003, bilateral2003,
        link2003, child2003] }

/-- From 1 October 2015: Spain at war. -/
def wartime2015 : Exception Local Answer :=
  { name := "at-war"
    summary := "Spain at war: article 24 takes the nationality from no one."
    basis := [war2003]
    applies := fun _ l => l.war
    outcome := fun _ l => .determined (answer2015 l) [war2003] }

/-- From 1 October 2015: a citizen not emancipated. -/
def underage2015 : Exception Local Answer :=
  { name := "not-emancipated"
    summary := "A citizen under eighteen and not emancipated: the loss is for the emancipated."
    basis := [loss2003]
    applies := fun _ l => l.minor && !l.war
    outcome := fun _ l => .determined (answer2015 l) [loss2003] }

/-- From 1 October 2015: a citizen who lives in Spain. -/
def resident2015 : Exception Local Answer :=
  { name := "living-in-spain"
    summary := "A citizen who lives in Spain: the loss is for those living abroad."
    basis := [loss2003]
    applies := fun _ l => l.home && !l.war && !l.minor
    outcome := fun _ l => .determined (answer2015 l) [loss2003] }

/-- From 1 October 2015: a Spaniard not of origin. -/
def acquired2015 : Exception Local Answer :=
  { name := "not-of-origin"
    summary := "A Spaniard not of origin, with the nationality of a listed country, a country with \
      a treaty or one with a particular link: article 24 spares only the nationality of origin."
    basis := [listed2003, treaties]
    applies := fun _ l =>
      l.derived && (l.listed || l.treaty || l.linked) && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2015 l) [listed2003, treaties] }

/-- From 1 October 2015: the countries article 24.1 lists. -/
def country2015 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed2003, exempt2015]
    applies := fun _ l => l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l =>
      .determined (answer2015 l)
        [listed2003, common2015, renounce2015, exempt2015, loss2003, abroad2003] }

/-- From 1 October 2015: a country with a treaty of dual nationality. -/
def bilateral2015 : Exception Local Answer :=
  { name := "treaty-country"
    summary := "The nationality of a country with a treaty of dual nationality with Spain, which \
      the Code does not list."
    basis := [concert, incorporated]
    applies := fun _ l => l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2015 l) [concert, incorporated] }

/-- From 1 October 2015: a country with a particular link. -/
def link2015 : Exception Local Answer :=
  { name := "particular-link"
    summary := "The nationality of a country with a particular link with Spain, which the Code \
      does not list and with which Spain has no treaty."
    basis := [concert, treaties]
    applies := fun _ l =>
      l.linked && !l.treaty && !l.listed && !l.derived && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2015 l) [concert, treaties] }

/-- From 1 October 2015: a foreign national under fourteen. -/
def child2015 : Exception Local Answer :=
  { name := "under-fourteen"
    summary := "A foreign national under fourteen, or not able to make a declaration by \
      themselves: the renunciation is asked of the one who swears the oath."
    basis := [common2015, oath2015, renounce2015]
    applies := fun _ l =>
      l.young && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor && !l.home
    outcome := fun _ l => .determined (answer2015 l) [common2015, oath2015, renounce2015] }

/-- From 1 October 2015: a Sephardic person originating from Spain. -/
def sephardi2015 : Exception Local Answer :=
  { name := "sephardic"
    summary := "A Sephardic person originating from Spain: article 23 b) spares them the \
      renunciation."
    basis := [common2015, renounce2015, exempt2015]
    applies := fun _ l =>
      l.sephardic && !l.young && !l.linked && !l.treaty && !l.listed && !l.war && !l.minor &&
        !l.home
    outcome := fun _ l => .determined (answer2015 l) [common2015, renounce2015, exempt2015] }

/-- From 1 October 2015: article 23 as worded on 1 October 2015, and article 24 as worded on 9
January 2003. -/
def from2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 10, day := 1 } }
    general :=
      { name := "wording-2015"
        summary := "Any other country, under articles 23 and 24 of the Civil Code."
        basis := [law, loss2003, three2003, keep2003, abroad2003, common2015, renounce2015]
        outcome := fun _ _ =>
          .determined
            { acquiring := .determined .losesUnless [loss2003, three2003, keep2003]
              naturalising := .determined true [common2015, renounce2015]
              fromBirth := .determined true [loss2003, abroad2003] }
            [law, loss2003, three2003, keep2003, common2015, renounce2015, abroad2003] }
    exceptions :=
      [wartime2015, underage2015, resident2015, acquired2015, country2015, bilateral2015,
        link2015, child2015, sephardi2015] }

/-- Spain's dual citizenship cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ =>
      { listed := false, treaty := false, linked := false, war := false, minor := false
        emancipated := false, home := false, recent := false, conscript := false
        emigrant := false, derived := false, young := false, sephardic := false
        extended := false, exclusive := false }
    versions := [from1978, from1982, from1991, from2003, from2015] }

end OWL.World.ES.Cells.CivicCitizenshipDual
