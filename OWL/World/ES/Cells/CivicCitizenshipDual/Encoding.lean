import OWL.World.ES.Cells.CivicCitizenshipDual.Local

/-!
# Spain's dual citizenship: the encoding

Article 11.1 of the Constitution leaves nationality to the law. The Civil Code says when a
Spaniard who acquires another nationality loses the Spanish one, and what a foreigner who becomes
Spanish must renounce. The cell covers from 29 December 1978, the Constitution's first day in the
text mirror, in four versions, one for each wording of the Code's article on that loss.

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

A foreigner who is naturalised must renounce their nationality in every version. Before 19 August
1982 an agreement with an Ibero-American State or the Philippines may keep their nationality of
origin, and from 7 January 1991 the nationals of the listed countries need not renounce it. No
wording makes a person with two nationalities from birth choose one.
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

/-- From 29 December 1978 to 18 August 1982: an Ibero-American country or the Philippines. -/
def country1978 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country or of the Philippines."
    basis := [agreed1975, correlative1975, renounce1978, treaties, repealing]
    applies := fun _ l => l.listed
    outcome := fun _ _ =>
      .determined
        { acquiring := .undetermined [agreements, constitution]
          naturalising := .undetermined [agreements]
          fromBirth := .determined true [loss1975, also1975] }
        [agreed1975, correlative1975, renounce1978, treaties] }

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
    exceptions := [country1978] }

/-- From 19 August 1982 to 6 January 1991: the countries article 23 lists. -/
def country1982 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed1982]
    applies := fun _ l => l.listed
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [listed1982]
          naturalising := .determined true [renounce1982, residence1982]
          fromBirth := .determined true [minor1982] }
        [listed1982, renounce1982, residence1982, minor1982] }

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
    exceptions := [country1982] }

/-- From 7 January 1991 to 8 January 2003: the countries article 24.2 lists. -/
def country1991 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed1991, exempt1991]
    applies := fun _ l => l.listed
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [listed1991]
          naturalising := .determined false [common1991, renounce1991, exempt1991, listed1991]
          fromBirth := .determined true [loss1991] }
        [listed1991, common1991, renounce1991, exempt1991, loss1991] }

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
    exceptions := [country1991] }

/-- From 9 January 2003: the countries article 24.1 lists. -/
def country2003 : Exception Local Answer :=
  { name := "listed-country"
    summary := "The nationality of an Ibero-American country, Andorra, the Philippines, \
      Equatorial Guinea or Portugal."
    basis := [listed2003, exempt2003]
    applies := fun _ l => l.listed
    outcome := fun _ _ =>
      .determined
        { acquiring := .determined .keeps [listed2003]
          naturalising := .determined false [common2003, renounce2003, exempt2003, listed2003]
          fromBirth := .determined true [loss2003, abroad2003] }
        [listed2003, common2003, renounce2003, exempt2003, loss2003, abroad2003] }

/-- From 9 January 2003: articles 23 and 24 as worded on 9 January 2003. -/
def from2003 : Rule Local Answer :=
  { inForce := { start := { year := 2003, month := 1, day := 9 } }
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
    exceptions := [country2003] }

/-- Spain's dual citizenship cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { listed := false }
    versions := [from1978, from1982, from1991, from2003] }

end OWL.World.ES.Cells.CivicCitizenshipDual
