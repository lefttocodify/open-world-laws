import OWL.World.CU.Cells.LaborAnnualLeave.Local

/-!
# Cuba's annual leave: the encoding

Both labour codes give a month of paid annual leave, of thirty calendar days, for each eleven
months of effective work: article 101 of Ley 116/2013 until 24 September 2026, and article 238 of
Ley 189/2026 since. Who works less has leave in proportion. Until 24 September 2026 an employer
who is a natural person had to guarantee seven days only. Who stays at work instead of the leave,
by agreement, keeps a least rest of seven days, and of fifteen under Ley 189/2026. Other norms,
which the text mirror does not hold, govern the two armed ministries and, under Ley 189/2026,
prisoners, seafarers with foreign shipowners and those who work abroad. Ley 116/2013 governs the
work of Cubans and permanent residents only, and Ley 189/2026 that of Cubans and of foreigners under
five migratory classifications. No norm read gives a leave to the foreigners whom each leaves out.
From 28 June 2014 to 24 September 2026, Ley 118/2014 lets the companies of foreign investment set
the labour rules of those who hold some of their posts.
-/

namespace OWL.World.CU.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Ley 116/2013, article 101, first paragraph: a month of thirty calendar days. -/
def month2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-101"
    version := "2014-06-18", language := "es"
    quote := "Los trabajadores tienen derecho al disfrute de un mes de vacaciones anuales \
      pagadas por cada once meses de trabajo efectivo. El mes de vacaciones se considera de \
      treinta días naturales." }

/-- Ley 116/2013, article 101, second paragraph: leave in proportion for fewer months of work. -/
def share2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-101"
    version := "2014-06-18", language := "es"
    quote := "El trabajador que por la índole de la actividad que desempeña u otras \
      circunstancias, no labora once meses, tiene derecho a vacaciones pagadas de duración \
      proporcional a los días efectivamente laborados." }

/-- Ley 116/2013, article 74 c): the least that an employer who is a natural person guarantees. -/
def floor2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-74"
    version := "2014-06-18", language := "es"
    quote := "un día de descanso semanal y siete días naturales de vacaciones anuales pagadas, \
      como mínimo" }

/-- Ley 116/2013, article 74, opening words: they are minimum rights. -/
def minimum2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-74"
    version := "2014-06-18", language := "es"
    quote := "Los derechos mínimos que debe garantizar el empleador son:" }

/-- Ley 116/2013, article 72, first paragraph: who the employer of article 74 is. -/
def private2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-72"
    version := "2014-06-18", language := "es"
    quote := "En el sector no estatal las relaciones de trabajo entre trabajadores y personas \
      naturales autorizadas a actuar como empleadores se formalizan mediante un contrato de \
      trabajo o documento equivalente, donde se precisan las cláusulas y condiciones acordadas, \
      con copias para las partes." }

/-- Ley 116/2013, article 107, second paragraph: seven days of rest for who stays at work. -/
def kept2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-107"
    version := "2014-06-18", language := "es"
    quote := "puede posponer su disfrute o acordar con el trabajador simultanear el cobro de \
      las vacaciones acumuladas y el salario por el trabajo realizado, garantizando el descanso \
      efectivo de siete días al año como mínimo." }

/-- Ley 116/2013, first special provision: its days are calendar days. -/
def calendar2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-especial-primera"
    version := "2014-06-18", language := "es"
    quote := "Los términos establecidos en el presente Código y en la legislación \
      complementaria se consideran referidos a días naturales, salvo cuando expresamente se \
      dispone que sean días hábiles." }

/-- Ley 116/2013, fourth final provision: the two ministries approve their own labour rules. -/
def armed2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/disposicion-final-cuarta"
    version := "2014-06-18", language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de dichas instituciones, aprueban las normas y disposiciones que en materia \
      laboral, salarial y de otras retribuciones monetarias corresponda aplicar a los militares \
      y a sus trabajadores civiles." }

/-- Decreto 326/2014, article 143: the two ministries grant a reservist in service the leave. -/
def reservist2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-143"
    version := "2014-06-18", language := "es"
    quote := "los ministerios de las Fuerzas Armadas Revolucionarias y del Interior les \
      conceden los períodos de vacaciones que les correspondan durante el tiempo que presten \
      servicios en estos." }

/-- Ley 116/2013, article 4, first paragraph: whose work the Code governs. -/
def scope2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-4"
    version := "2014-06-18", language := "es"
    quote := "Este Código regula las relaciones de trabajo que se establecen entre empleadores \
      radicados en el territorio nacional y las personas nacionales o extranjeras con residencia \
      permanente en el país, para el cumplimiento de los derechos y deberes recíprocos de las \
      partes." }

/-- Ley 116/2013, article 9 a): who is a worker. -/
def worker2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-9"
    version := "2014-06-18", language := "es"
    quote := "trabajador: persona natural cubana o extranjera residente permanente en el \
      territorio nacional con capacidad jurídica, que labora con subordinación a una persona \
      jurídica o natural y percibe por ello una remuneración" }

/-- Ley 116/2013, article 79: temporary residents need a permit to work. -/
def permit2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-ley-116/articulo-79"
    version := "2014-06-18", language := "es"
    quote := "Los extranjeros y las personas sin ciudadanía residentes temporales en Cuba, están \
      obligados a obtener el permiso de trabajo para realizar cualquier labor, en cumplimiento \
      de las disposiciones contenidas al respecto en el Reglamento de este Código." }

/-- Decreto 326/2014, article 224 a): the foreigners who need it are all but permanent residents. -/
def unpermitted2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-224"
    version := "2014-06-18", language := "es"
    quote := "a extranjeros no residentes permanentes en Cuba sin poseer el Permiso de Trabajo o \
      la autorización excepcional prevista en la ley a esos efectos" }

/-- Decreto 326/2014, article 107: who may employ temporary residents, with the permit. -/
def employ2014 : Cite :=
  { source := "CU", provision := "go-2014-ex29-decreto-326/articulo-107"
    version := "2014-06-18", language := "es"
    quote := "pueden emplear extranjeros y personas sin ciudadanía residentes temporales en Cuba \
      solo cuando posean el Permiso de Trabajo actualizado" }

/-- Ley 118/2014, article 28.2: who sets the labour rules of these posts in foreign investment. -/
def posts2014 : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-28"
    version := "2014-06-28", language := "es"
    quote := "No obstante, los órganos de dirección y administración de las empresas mixtas o de \
      las empresas de capital totalmente extranjero o las partes en los contratos de asociación \
      económica internacional pueden decidir, que determinados cargos de dirección superior o \
      algunos puestos de trabajo de carácter técnico, se desempeñen por personas no residentes \
      permanentes en el país y en esos casos determinar el régimen laboral a aplicar así como los \
      derechos y obligaciones de esos trabajadores." }

/-- Ley 189/2026, article 3.1: the Code applies to Cuban workers. -/
def scope2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Este Código se aplica a las relaciones de trabajo individuales que se establecen \
      entre empleadores radicados en el territorio nacional y trabajadoras cubanas" }

/-- Ley 189/2026, article 3.2: the foreigners to whom it applies, by five classifications. -/
def listed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-3"
    version := "2026-09-25", language := "es"
    quote := "Es aplicable a los extranjeros bajo la clasificación migratoria de residente \
      permanente, provisional, temporal, de inmobiliaria y humanitario, según lo previsto en la \
      legislación migratoria." }

/-- Ley 189/2026, article 238.1: a month for each eleven months of effective work. -/
def month2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "Los trabajadores tienen derecho al disfrute de un mes de vacaciones anuales \
      pagadas por cada once meses de trabajo efectivo." }

/-- Ley 189/2026, article 238.2: the month is of thirty calendar days. -/
def thirty2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "El mes de vacaciones se considera de treinta días naturales." }

/-- Ley 189/2026, article 238.3: leave in proportion for fewer months of work. -/
def share2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-238"
    version := "2026-09-25", language := "es"
    quote := "La persona trabajadora que por la índole de la actividad que desempeña u otras \
      circunstancias, no labora once meses, tiene derecho a vacaciones pagadas de duración \
      proporcional a los días efectivamente laborados." }

/-- Ley 189/2026, article 55.3: leave in proportion for part-time workers. -/
def partial2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-55"
    version := "2026-09-25", language := "es"
    quote := "La persona trabajadora que labora a tiempo parcial tiene derecho al disfrute de \
      vacaciones anuales pagadas de duración proporcional a los días efectivamente laborados." }

/-- Ley 189/2026, article 243.2 b): who stays at work loses the days of rest. -/
def kept2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "acordar de forma excepcional que permanezca en sus labores, abonar el salario por \
      el trabajo realizado y la cuantía de las vacaciones acumuladas, de forma simultánea, en \
      cuyo caso pierde el derecho a disfrutar los días de descanso." }

/-- Ley 189/2026, article 243.4: fifteen days of rest all the same. -/
def rest2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "el empleador viene obligado a garantizar un descanso efectivo de quince días como \
      mínimo en un año de trabajo." }

/-- Ley 189/2026, article 243.1: the leave is taken in calendar days. -/
def calendar2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-243"
    version := "2026-09-25", language := "es"
    quote := "Las vacaciones se disfrutan por la persona trabajadora en días naturales, en el \
      transcurso del año de trabajo." }

/-- Ley 189/2026, tenth special provision: the two ministries approve their own labour rules. -/
def armed2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/disposicion-especial-decima"
    version := "2026-09-25", language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior, teniendo \
      en cuenta la política y los lineamientos trazados en el país y las características \
      propias de sus instituciones, aprueban las disposiciones normativas que en materia del \
      trabajo, disciplina, solución de conflictos, salarial y de otras retribuciones \
      monetarias, corresponde aplicar a los militares, combatientes y a sus trabajadores \
      civiles." }

/-- Ley 189/2026, article 108.2: the two ministries grant a reservist in service the leave. -/
def reservist2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-108"
    version := "2026-09-25", language := "es"
    quote := "los ministerios de las Fuerzas Armadas Revolucionarias y del Interior les \
      conceden los períodos de vacaciones que les correspondan durante el tiempo que presten \
      servicios en estos." }

/-- Ley 189/2026, article 446.1: the matters on which the Code governs the work of prisoners. -/
def prison2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-446"
    version := "2026-09-25", language := "es"
    quote := "Las personas privadas de libertad que cumplen sanciones penales o se encuentran \
      bajo medida cautelar de prisión provisional dentro de los establecimientos \
      penitenciarios, y se incorporan al trabajo dentro o fuera de estos establecimientos, se \
      rigen por lo previsto en este Código en las cuestiones relativas a los adolescentes con \
      edades entre los dieciséis y hasta cumplir los dieciocho años autorizados a incorporarse \
      al trabajo, el régimen de trabajo y descanso, el trabajo extraordinario, el tratamiento \
      laboral y salarial en los días de conmemoración nacional, oficial, feriados y de receso \
      adicional retribuido, la seguridad y salud en el trabajo." }

/-- Ley 189/2026, article 447.1: a specific norm regulates their special relation of work. -/
def prisonNorm2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-447"
    version := "2026-09-25", language := "es"
    quote := "Para los sujetos de este régimen laboral especial se regula mediante la \
      disposición normativa específica, la relación de trabajo especial que establece la \
      autoridad penitenciaria con la persona privada de libertad apta y en condiciones de \
      trabajar" }

/-- Ley 189/2026, article 449.1: seafarers with foreign shipowners have their own rules. -/
def sea2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-449"
    version := "2026-09-25", language := "es"
    quote := "Para la contratación de la Gente de Mar, que presta servicios en buques de \
      navieras o armadores extranjeros, destinados al transporte de mercancías y pasajeros por \
      vía marítima, lacustre y fluvial, embarcaciones de recreo u otros usos comerciales \
      incluidos los cruceros, los remolcadores, y de aquellos medios navales destinados a las \
      actividades auxiliares o conexas, se establecen una relación de trabajo especial que se \
      rige por las disposiciones normativas específicas." }

/-- Ley 189/2026, article 444: work abroad has the labour rights that specific norms give. -/
def abroad2026 : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-444"
    version := "2026-09-25", language := "es"
    quote := "Durante el período en que la persona trabajadora labora en el exterior, le \
      asisten los derechos del trabajo y la seguridad social que le correspondan, según lo \
      previsto en las disposiciones normativas específicas." }

/-- A proportion of the month, under Ley 116/2013, which the cell does not write. -/
def part2014 : Blocker :=
  .human share2014 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- A proportion of the month, under Ley 189/2026, which the cell does not write. -/
def part2026 : Blocker :=
  .human share2026 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- The same proportion for part-time workers. -/
def hours2026 : Blocker :=
  .human partial2026 "proporcional a los días efectivamente laborados"
    "The text gives the answer: the month of thirty calendar days for eleven months of work, in \
    proportion to the days worked. That is one length for each number of days, and a cell \
    writes a length only as a literal. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- The two ministries' labour rules, under Ley 116/2013. -/
def armedGap2014 : Blocker :=
  .gap "the labour rules that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    fourth final provision of Ley 116/2013, which the text mirror does not hold: whether they \
    set a paid annual leave of their own, and how long"

/-- From 18 to 27 June 2014: the leave of foreigners who are not permanent residents. -/
def firstDaysGap : Blocker :=
  .gap "the written law on the paid annual leave of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Articles 4 and 9 a) of Ley 116/2013 \
    limit the Code to Cubans and permanent residents. Its article 79 and articles 107 and 224 a) \
    of Decreto 326/2014 speak of the work permit of these persons, and state no leave. Ley \
    118/2014, on foreign investment, is held from 28 June 2014. The law before it, Ley 77 of 1995, \
    and the norms on migration and on foreigners of those days are not in the text mirror: whether \
    any gives a paid annual leave, and how long"

/-- From 28 June 2014 to 24 September 2026: the same leave, outside the posts of article 28.2 of
Ley 118/2014. -/
def residentGap : Blocker :=
  .gap "the written law on the paid annual leave of a foreigner or stateless person who is not a \
    permanent resident in Cuba, with or without a work permit. Articles 4 and 9 a) of Ley 116/2013 \
    limit the Code to Cubans and permanent residents. Its article 79 and articles 107 and 224 a) \
    of Decreto 326/2014 speak of the work permit of these persons, and state no leave. Article 28 \
    of Ley 118/2014, on foreign investment, states none either, and leaves the labour rules of \
    some posts to the companies. Its Reglamento and the norms on migration and on foreigners of \
    those days are not in the text mirror: whether any gives a paid annual leave, and how long"

/-- The two ministries' labour rules, under Ley 189/2026. -/
def armedGap2026 : Blocker :=
  .gap "the labour rules that the Ministerio de las Fuerzas Armadas Revolucionarias and the \
    Ministerio del Interior approve for the military and for their civilian workers, under the \
    tenth special provision of Ley 189/2026, which the text mirror does not hold: whether they \
    set a paid annual leave of their own, and how long"

/-- From 25 September 2026: the leave of foreigners whom the Code does not list. -/
def unlistedGap : Blocker :=
  .gap "the written law on the paid annual leave of a foreigner or stateless person whose \
    migratory classification is none of the five that article 3.2 of Ley 189/2026 lists. Article 3 \
    applies the Code to Cubans and to foreigners under those five, and names no others. Ley \
    118/2014, on foreign investment, states no leave. Its Reglamento, and the norms on migration \
    and on foreigners before 1 November 2026, are not in the text mirror: whether any gives a paid \
    annual leave, and how long"

/-- The special regime of prisoners' work. -/
def prisonGap : Blocker :=
  .gap "the specific norm on the work of persons deprived of liberty, to which article 447.1 of \
    Ley 189/2026 leaves their special relation of work, and which the text mirror does not \
    hold: whether it gives a paid annual leave, and how long"

/-- The specific rules on seafarers with foreign shipowners. -/
def seaGap : Blocker :=
  .gap "the specific norms on seafarers who serve on ships of foreign owners or operators, to \
    which article 449.1 of Ley 189/2026 leaves their relation of work, and which the text \
    mirror does not hold: whether they give a paid annual leave, and how long"

/-- The specific rules on work abroad. -/
def abroadGap : Blocker :=
  .gap "the specific norms on work in another country, by which article 444 of Ley 189/2026 has \
    the worker keep the labour rights that correspond, and which the text mirror does not hold: \
    whether they give another paid annual leave, and how long"

/-- Ley 116/2013: fewer than eleven months of work give leave in proportion. -/
def fewer2014 : Exception Local Answer :=
  { name := "under-eleven-months"
    summary := "The worker, by the nature of the activity or for other circumstances, does not \
      work eleven months."
    basis := [share2014, month2014]
    applies := fun _ l =>
      l.underElevenMonths && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [part2014] }

/-- Ley 116/2013: a worker kept at work rests seven days a year at least. -/
def atWork2014 : Exception Local Answer :=
  { name := "kept-at-work"
    summary := "In exceptional circumstances the employer and the worker agree that the worker \
      stays at work and is paid the leave and the wage at the same time."
    basis := [kept2014, calendar2014]
    applies := fun _ l =>
      l.keptAtWork && !(l.regime == .armedInstitutions) &&
        !(l.regime == .notPermanentResident) && !(l.regime == .unlistedForeigner) &&
        !(l.regime == .foreignInvestmentPost)
    outcome := fun _ _ =>
      .determined { leave := { count := 7, unit := .day } } [kept2014, calendar2014] }

/-- Ley 116/2013: an employer who is a natural person guarantees seven days at least. -/
def person2014 : Exception Local Answer :=
  { name := "natural-person-employer"
    summary := "The employer is a natural person authorised to act as an employer."
    basis := [private2014, minimum2014, floor2014]
    applies := fun _ l => l.regime == .naturalPerson
    outcome := fun _ _ =>
      .determined { leave := { count := 7, unit := .day } }
        [private2014, minimum2014, floor2014] }

/-- Ley 116/2013: the armed forces and the Ministry of the Interior. -/
def forces2014 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the ministries of the armed forces and \
      of the interior, and the reservists in active service there."
    basis := [armed2014, reservist2014]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2014] }

/-- From 18 to 27 June 2014: foreigners who are not permanent residents, outside Ley 116/2013. -/
def residentFirst : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner ||
        l.regime == .foreignInvestmentPost
    outcome := fun _ _ => .undetermined [firstDaysGap] }

/-- From 28 June 2014 to 24 September 2026: the same persons, outside the posts of article 28.2 of
Ley 118/2014. -/
def resident2014 : Exception Local Answer :=
  { name := "not-permanent-resident"
    summary := "A foreigner or stateless person who is not a permanent resident in Cuba, with or \
      without a work permit, who holds no post under article 28.2 of Ley 118/2014."
    basis := [scope2014, worker2014, permit2014, employ2014, unpermitted2014]
    applies := fun _ l =>
      l.regime == .notPermanentResident || l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [residentGap] }

/-- From 28 June 2014 to 24 September 2026: the posts of article 28.2 of Ley 118/2014. -/
def investmentPost : Exception Local Answer :=
  { name := "foreign-investment-post"
    summary := "A person who is not a permanent resident in Cuba and holds a senior management \
      post or a technical post that the governing bodies of a joint venture or of a wholly foreign \
      company, or the parties to an international economic association contract, decided to give \
      to such a person."
    basis := [posts2014]
    applies := fun _ l => l.regime == .foreignInvestmentPost
    outcome := fun _ _ =>
      .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
          o de las empresas de capital totalmente extranjero o las partes en los contratos de \
          asociación económica internacional"))
        [posts2014] }

/-- Article 74 c) sets its seven days with no condition on the time worked, while its item b), on
pay, sets one, so it prevails over the proportion of article 101. -/
def personOverFewer : Precedence :=
  { prevails := "natural-person-employer", over := "under-eleven-months"
    basis := [minimum2014, floor2014] }

/-- Article 74 c) is the minimum of every worker of these employers, so it prevails over the
guarantee of article 107, which is of seven days too. -/
def personOverKept : Precedence :=
  { prevails := "natural-person-employer", over := "kept-at-work"
    basis := [minimum2014, floor2014] }

/-- From 18 to 27 June 2014: Ley 116/2013, before Ley 118/2014. -/
def firstDays : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 18 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "month-of-leave"
        summary := "A worker who works eleven months in the year."
        basis := [month2014]
        outcome := fun _ _ =>
          .determined { leave := { count := 30, unit := .day } } [month2014] }
    exceptions := [fewer2014, atWork2014, person2014, forces2014, residentFirst]
    precedence := [personOverFewer, personOverKept] }

/-- From 28 June 2014 to 24 September 2026: Ley 116/2013, with Ley 118/2014. -/
def underLey116 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "month-of-leave"
        summary := "A worker who works eleven months in the year."
        basis := [month2014]
        outcome := fun _ _ =>
          .determined { leave := { count := 30, unit := .day } } [month2014] }
    exceptions := [fewer2014, atWork2014, person2014, forces2014, resident2014, investmentPost]
    precedence := [personOverFewer, personOverKept] }

/-- Ley 189/2026: fewer than eleven months of work give leave in proportion. -/
def fewer2026 : Exception Local Answer :=
  { name := "under-eleven-months"
    summary := "The worker, by the nature of the activity or for other circumstances, does not \
      work eleven months, and does not work part-time."
    basis := [share2026, month2026, thirty2026]
    applies := fun _ l =>
      l.underElevenMonths && !l.partTime &&
        (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [part2026] }

/-- Ley 189/2026: part-time work gives leave in proportion. -/
def part2026Leave : Exception Local Answer :=
  { name := "part-time"
    summary := "The agreed day and week are shorter than the full ones."
    basis := [partial2026, month2026, thirty2026]
    applies := fun _ l =>
      l.partTime && (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost)
    outcome := fun _ _ => .undetermined [hours2026] }

/-- Ley 189/2026: a worker kept at work rests fifteen days a year at least. -/
def atWork2026 : Exception Local Answer :=
  { name := "kept-at-work"
    summary := "In unforeseen circumstances of the work, and with the worker's written consent, \
      the worker stays at work and is paid the leave and the wage at the same time."
    basis := [kept2026, rest2026, calendar2026]
    applies := fun _ l =>
      l.keptAtWork && (l.regime == .ordinary || l.regime == .naturalPerson ||
          l.regime == .notPermanentResident || l.regime == .foreignInvestmentPost)
    outcome := fun _ _ =>
      .determined { leave := { count := 15, unit := .day } } [kept2026, rest2026, calendar2026] }

/-- Ley 189/2026: the armed forces and the Ministry of the Interior. -/
def forces2026 : Exception Local Answer :=
  { name := "armed-institutions"
    summary := "The military and the civilian workers of the ministries of the armed forces and \
      of the interior, and the reservists in active service there."
    basis := [armed2026, reservist2026]
    applies := fun _ l => l.regime == .armedInstitutions
    outcome := fun _ _ => .undetermined [armedGap2026] }

/-- Ley 189/2026: prisoners who work. -/
def prisoners : Exception Local Answer :=
  { name := "prisoner"
    summary := "A person deprived of liberty who works."
    basis := [prison2026, prisonNorm2026]
    applies := fun _ l => l.regime == .prisoner
    outcome := fun _ _ => .undetermined [prisonGap] }

/-- Ley 189/2026: seafarers on ships of foreign owners. -/
def seafarers : Exception Local Answer :=
  { name := "seafarer"
    summary := "A seafarer who serves on a ship of a foreign owner or operator."
    basis := [sea2026]
    applies := fun _ l => l.regime == .seafarer
    outcome := fun _ _ => .undetermined [seaGap] }

/-- Ley 189/2026: work in another country. -/
def abroad : Exception Local Answer :=
  { name := "working-abroad"
    summary := "A worker who works in another country under a cooperation agreement, a contract \
      for the export of services or the like."
    basis := [abroad2026]
    applies := fun _ l => l.regime == .workingAbroad
    outcome := fun _ _ => .undetermined [abroadGap] }

/-- From 25 September 2026: foreigners under none of the classifications that the code lists. -/
def unlisted2026 : Exception Local Answer :=
  { name := "unlisted-foreigner"
    summary := "A foreigner or stateless person whose migratory classification is none of the five \
      that the labour code lists."
    basis := [scope2026, listed2026]
    applies := fun _ l => l.regime == .unlistedForeigner
    outcome := fun _ _ => .undetermined [unlistedGap] }

/-- From 25 September 2026: Ley 189/2026. -/
def underLey189 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "month-of-leave"
        summary := "A worker who works full time and eleven months in the year."
        basis := [month2026, thirty2026]
        outcome := fun _ _ =>
          .determined { leave := { count := 30, unit := .day } } [month2026, thirty2026] }
    exceptions :=
      [fewer2026, part2026Leave, atWork2026, forces2026, prisoners, seafarers, abroad,
        unlisted2026] }

/-- Cuba's annual-leave cell. The standard worker is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2014, month := 6, day := 18 } }
    Local := Local
    fromStandard := fun _ _ =>
      { underElevenMonths := false, partTime := false, keptAtWork := false, regime := .ordinary }
    versions := [firstDays, underLey116, underLey189] }

end OWL.World.CU.Cells.LaborAnnualLeave
