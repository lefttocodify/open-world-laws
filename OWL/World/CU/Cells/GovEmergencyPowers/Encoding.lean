import OWL.World.CU.Cells.GovEmergencyPowers.Local

/-!
# Cuba's emergency powers: the encoding

Cuban law has three exceptional situations: the state of war, the general mobilisation and the
state of emergency. The cell's general answer is on the state of emergency, the one declared for
threats to public order, to the country's security or to the stability of the State.

From 24 February 1995 the Ley No. 75, De la Defensa Nacional, has the President of the Consejo de
Estado declare it for the time that the declaration sets, extend it while its causes last, and
report to the National Assembly. The Constitution of 1976, in force until 9 April 2019, says so of
the declaration too, and makes that President the head of state. From 10 April 2019 the Constitution
gives the declaration to the President of the Republic, and adds a situation of disaster. The Ley
No. 131/2019 repeats the report, and the Ley No. 136/2020 leaves an extension to "la Ley Especial".
From 19 January 2023 the Directiva 1/2022 of the Consejo de Defensa Nacional speaks of the disaster
situation. Whether it can stand for the law that the Constitution calls for is left to a person.
In 2026 the Ley No. 178/2025, on children, and the Leyes No. 171/2024 and 173/2024, on migration and
on foreigners, add rules on rights during these situations.
-/

namespace OWL.World.CU.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- Ley 75/1994, article 10: the rights whose exercise may be regulated differently during the
exceptional situations. -/
def l10 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-10", version := "1995-02-24"
    language := "es"
    quote := "El Consejo de Defensa Nacional, durante las situaciones excepcionales, adopta \
      disposiciones de carácter general y de obligatorio cumplimiento para todos, así como podrá \
      regular de manera diferente y ajustada a las circunstancias y al territorio donde dichas \
      situaciones estén vigentes, el ejercicio de los derechos y el cumplimiento de los deberes \
      fundamentales reconocidos en la Constitución, que a continuación se expresan: a) el derecho \
      al trabajo, recogido en sus artículos 45 y 46; b) la libertad de palabra y prensa, recogida \
      en su artículo 53; c) los derechos de reunión, manifestación y asociación, recogidos en su \
      artículo 54; d) la inviolabilidad del domicilio, recogida en su artículo 56; e) la \
      inviolabilidad de la correspondencia, recogida en su artículo 57; f) el régimen de detención \
      de las personas, recogido en su artículo 58." }

/-- Ley 75/1994, article 11: the measures that may be made binding during an exceptional
situation. -/
def l11 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-11", version := "1995-02-24"
    language := "es"
    quote := "Las autoridades facultadas por el Consejo de Defensa Nacional pueden establecer, con \
      carácter obligatorio, en dependencia de la situación excepcional que se declare y en el \
      territorio en que ésta se encuentre vigente, entre otras, algunas o la totalidad de las \
      medidas siguientes:" }

/-- Ley 75/1994, article 11 i): the measure on circulation and changes of domicile. -/
def l11moves : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-11", version := "1995-02-24"
    language := "es"
    quote := "i) la regulación de la circulación y los cambios de domicilio de las personas;" }

/-- Ley 75/1994, article 11 k): the measure on entry and exit. -/
def l11border : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-11", version := "1995-02-24"
    language := "es"
    quote := "k) la implantación de un régimen especial de entrada y salida del territorio \
      nacional." }

/-- Ley 75/1994, article 18: the Consejo de Estado decrees the general mobilisation. -/
def l18 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-18", version := "1995-02-24"
    language := "es"
    quote := "El Consejo de Estado, de conformidad con el artículo 90 inciso f) de la \
      Constitución, decreta la movilización general cuando la defensa del país lo exija, mediante \
      un Acuerdo en el que exprese las causas que la originan y las medidas que se adopten." }

/-- Ley 75/1994, article 19: how a general mobilisation ends. No article extends one. -/
def l19 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-19", version := "1995-02-24"
    language := "es"
    quote := "El Consejo de Defensa Nacional informará al Consejo de Estado la desaparición de las \
      causas que dieron origen a la movilización general, al efecto de que considere su \
      terminación." }

/-- Ley 75/1994, article 20: what the state of emergency is for. -/
def l20 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-20", version := "1995-02-24"
    language := "es"
    quote := "El estado de emergencia, de conformidad con el artículo 67 de la Constitución, se \
      declara en caso o ante la inminencia de desastres naturales o catástrofes u otras \
      circunstancias que por su naturaleza, proporción o entidad afecten el orden interior, la \
      seguridad del país o la estabilidad del Estado, en todo el territorio nacional o en una \
      parte de él y durante su vigencia se puede disponer la movilización de la población." }

/-- Ley 75/1994, article 21: the President of the Consejo de Estado declares it, for the time that
the declaration sets. -/
def l21 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-21", version := "1995-02-24"
    language := "es"
    quote := "El estado de emergencia, de conformidad con los artículos 67 y 93 inciso i) de la \
      Constitución, se declara por el Presidente del Consejo de Estado mediante una Resolución en \
      la que exprese las causas que lo originan, la delimitación del territorio donde se establece \
      y el plazo de vigencia que tendrá." }

/-- Ley 75/1994, article 23: the extension, while the causes are present. -/
def l23 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-23", version := "1995-02-24"
    language := "es"
    quote := "El Presidente del Consejo de Estado puede extender o declarar terminado el plazo de \
      vigencia del estado de emergencia, en dependencia de la presencia o desaparición de las \
      causas que lo originaron, e informará de su decisión a la Asamblea Nacional del Poder \
      Popular o al Consejo de Estado, según lo dispuesto en el artículo anterior." }

/-- Constitution of 1976, article 67 of the print since 1992, `articulo-67-de-1992` in the mirror:
who may declare the state of emergency. -/
def e67 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-67-de-1992"
    version := "1992-07-13", language := "es"
    quote := "el Presidente del Consejo de Estado puede declarar el estado de emergencia en todo \
      el territorio nacional o en una parte de él" }

/-- Constitution of 1976, article 74 of the print since 1992, `articulo-72` in the mirror: the
president of the Consejo de Estado is the head of state. -/
def e74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 90 f) of the print since 1992, `articulo-88` in the mirror: the
Consejo de Estado decrees the general mobilisation. -/
def e90 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-88"
    version := "1992-07-13", language := "es"
    quote := "decretar la movilización general cuando la defensa del país lo exija" }

/-- Constitution of 1976, article 91 of the print since 1992, `articulo-89` in the mirror: how the
Consejo de Estado decides. -/
def e91 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-89"
    version := "1992-07-13", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable de la \
      mayoría simple de sus integrantes." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 128 k): the President decrees the general mobilisation, and declares the
state of emergency and the disaster situation. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128", version := "2019-04-10"
    language := "es"
    quote := "k) decretar la Movilización General cuando la defensa del país lo exija, así como \
      declarar el Estado de Emergencia y la Situación de Desastre, en los casos previstos en la \
      Constitución, dando cuenta de su decisión, tan pronto las circunstancias lo permitan, a la \
      Asamblea Nacional del Poder Popular o al Consejo de Estado, de no poder reunirse aquella, a \
      los efectos legales procedentes;" }

/-- Constitution, article 222: the exceptional situations, and the law that regulates them. -/
def c222 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-222", version := "2019-04-10"
    language := "es"
    quote := "pueden decretarse de forma temporal, en todo el país, según corresponda, las \
      situaciones excepcionales del Estado de Guerra o la Guerra, la Movilización General y el \
      Estado de Emergencia, esta última también puede decretarse en una parte del territorio \
      nacional. La ley regula la forma en que se declaran las situaciones excepcionales, sus \
      efectos y terminación." }

/-- Constitution, article 223: the disaster situation, and the law that regulates it. -/
def c223 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-223", version := "2019-04-10"
    language := "es"
    quote := "Ante la ocurrencia de desastres, cualquiera que sea su naturaleza, en cuyas \
      circunstancias se afecte la población o la infraestructura social y económica, en magnitud \
      tal que supere la capacidad habitual de respuesta y recuperación del país o del territorio \
      afectado, se puede decretar la Situación de Desastre. La ley regula lo concerniente al \
      establecimiento, efectos y terminación de las situaciones de desastre." }

/-- Constitution, article 224: the law determines the rights whose exercise is regulated
differently. -/
def c224 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-224", version := "2019-04-10"
    language := "es"
    quote := "Durante la vigencia de las situaciones excepcionales y de desastre, la ley determina \
      los derechos y deberes reconocidos por la Constitución, cuyo ejercicio debe ser regulado de \
      manera diferente." }

/-- Ley 131/2019, article 235: the President reports the decision to the National Assembly, or to
the Consejo de Estado. -/
def n235 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-235", version := "2020-01-16"
    language := "es"
    quote := "El presidente de la República da cuenta, tan pronto las circunstancias lo permitan, \
      a la Asamblea Nacional o al Consejo de Estado, de no poder reunirse aquella, de su decisión \
      de decretar la Movilización General, declarar el Estado de Emergencia y la situación de \
      desastre." }

/-- Ley 136/2020, article 61.1: the President decrees and declares the situations. -/
def p61 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-61", version := "2020-12-24"
    language := "es"
    quote := "1. El Presidente decreta la Movilización General cuando la defensa del país lo exija \
      y declara el Estado de Emergencia y la Situación de Desastre, en los casos previstos en la \
      Constitución y en las leyes." }

/-- Ley 136/2020, article 61.3: the declaration states how long it is in force. -/
def p61time : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-61", version := "2020-12-24"
    language := "es"
    quote := "3. Al decretar o declarar estas situaciones excepcionales y de desastre, expresa las \
      causas que originaron su decisión, los efectos previstos y el período de vigencia." }

/-- Ley 136/2020, article 61.4: an extension follows "la Ley Especial". -/
def p61more : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-61", version := "2020-12-24"
    language := "es"
    quote := "4. Para la extensión del período de vigencia a que se refiere el apartado anterior \
      se actúa conforme a lo que se disponga en la Ley Especial." }

/-- Directiva 1/2022 of the Consejo de Defensa Nacional, item Tercero: who decrees the disaster
situation, on whose proposal, and what the decree states. -/
def t3 : Cite :=
  { source := "CU", provision := "goc-2022-1137-o130/tercero"
    version := "2023-01-19", language := "es"
    quote := "El inicio y la terminación de la Situación de Desastre se decreta por el que \
      suscribe, a propuesta del Jefe del Estado Mayor Nacional de la Defensa Civil, mediante \
      Resolución, en la que se expresan las causas que la originan, la delimitación del \
      territorio donde se establece y el plazo de vigencia que tendrá." }

/-- Directiva 1/2022, item Tercero: the rights during a disaster situation. -/
def t3rights : Cite :=
  { source := "CU", provision := "goc-2022-1137-o130/tercero"
    version := "2023-01-19", language := "es"
    quote := "Durante la vigencia de la Situación de Desastre, el Consejo de Defensa Nacional \
      adopta disposiciones de carácter general y de obligatorio cumplimiento para todos; puede \
      regular de manera diferente, y ajustada a las circunstancias del territorio, el ejercicio \
      de los derechos y deberes consagrados en la Constitución de la República de Cuba" }

/-- Ley 178/2025, article 18.2: when the rights of children and adolescents may be limited. -/
def k18 : Cite :=
  { source := "CU", provision := "goc-2026-128-o11/articulo-18", version := "2026-01-28"
    language := "es"
    quote := "2. Las limitaciones de derechos de niñas, niños y adolescentes solo tienen lugar \
      cuando estén previstas en la ley y sean estrictamente necesarias, se encuentren debidamente \
      fundamentadas y basadas en la evaluación y determinación de su interés superior y en la \
      ponderación de los derechos que se protegen." }

/-- Ley 178/2025, article 97.1: the rights of children and adolescents in exceptional and disaster
situations. -/
def k97 : Cite :=
  { source := "CU", provision := "goc-2026-128-o11/articulo-97", version := "2026-01-28"
    language := "es"
    quote := "el Estado garantiza el ejercicio, disfrute, protección y restauración de los \
      derechos de niñas, niños y adolescentes en situaciones excepcionales y de desastre, de \
      conformidad con lo establecido en la Constitución de la República, las leyes y demás \
      disposiciones normativas." }

/-- Ley 171/2024, article 98.1: Cuban citizens may be limited in entering the country in a state
of emergency. -/
def g98 : Cite :=
  { source := "CU", provision := "goc-2026-290-o39/articulo-98", version := "2026-11-01"
    language := "es"
    quote := "98.1. La Autoridad Migratoria puede disponer excepcionalmente la aplicación de la \
      medida de limitación de entrada al país a ciudadanos cubanos cuando concurran las causales \
      siguientes: a) Interés de garantizar la Defensa, la Seguridad Nacional o el Orden Interior; \
      b) medidas dirigidas a combatir o impedir la propagación de epidemias, catástrofes u otras \
      calamidades públicas; c) orden e interés público; d) situaciones excepcionales, movilización \
      general o estado de emergencia;" }

/-- Ley 173/2024, article 5: the limits on the rights of foreigners. -/
def x5 : Cite :=
  { source := "CU", provision := "goc-2026-292-o39/articulo-5", version := "2026-11-01"
    language := "es"
    quote := "El ejercicio de los derechos de los extranjeros en el país solo está limitado por \
      los derechos de los demás, por razones de Defensa y Seguridad Nacional, orden público, \
      sanidad, situaciones excepcionales y de desastre, por fuerza mayor u otras circunstancias \
      que así lo exijan, previa aprobación de las autoridades competentes." }

/-- Who may extend the state of emergency, since the declaration passed to the President of the
Republic. -/
def extender : Blocker :=
  .human l23 "El Presidente del Consejo de Estado"
    "Who holds the power to extend the state of emergency since the Constitution of 2019. The Ley \
    No. 75 gives it to the President of the Consejo de Estado, who also declared the state, and \
    who was the head of state until 9 April 2019, by article 74 of the Constitution of 1976. \
    Article 128 k) of the Constitution gives the declaration to the President of the Republic, \
    and article 121 makes the President of the National Assembly the President of the Consejo de \
    Estado. On one reading the extension follows the declaration, to the President of the \
    Republic. On the other it stays with the office that the Ley No. 75 names."

/-- Which law governs an extension, from the Ley No. 136/2020. -/
def special : Blocker :=
  .human p61more "la Ley Especial"
    "Which law article 61.4 means, and so what it says of an extension. On one reading it is the \
    Ley No. 75, whose article 23 allows the state of emergency to be extended while its causes are \
    present, with no limit, and which says nothing of extending a general mobilisation. On the \
    other it is a law of its own for these situations, as the «legislación especial» that article \
    13 of the Ley No. 75 tells apart from that law, and which the text mirror does not hold."

/-- Whether the list of rights takes in movement, since the Constitution of 2019 recognises it. -/
def movement : Blocker :=
  .human l11moves "la regulación de la circulación y los cambios de domicilio de las personas"
    "Whether freedom of movement and residence is one of the rights that an emergency may \
    restrict. Article 224 of the Constitution leaves it to the law to say which rights are \
    regulated differently, and article 10 of the Ley No. 75 lists six headings: work; speech and \
    press; assembly, demonstration and association; the home; correspondence; and detention. \
    Article 11 of the same law, at i) and k), lets the authorities regulate circulation, changes \
    of domicile, entry and exit, which article 52 of the Constitution of 2019 makes a freedom. On \
    one reading the rights are those of article 10 alone, and article 11 lists measures. On the \
    other article 11 determines one right more."

/-- Whether the entry of Cuban citizens is one of the rights, from the Ley No. 171/2024. -/
def entry : Blocker :=
  .human g98 "situaciones excepcionales, movilización general o estado de emergencia"
    "Whether the power to limit the entry of Cuban citizens makes entry one of the rights that an \
    emergency may restrict. Article 98.1 d) of the Ley No. 171/2024 names the state of emergency \
    among its grounds, beside others that need no emergency. On one reading it is a limit that the \
    law sets to the freedom of article 52 of the Constitution at any time. On the other it \
    determines, for article 224 of the Constitution, a right regulated differently in an \
    emergency."

/-- What an emergency may do to the rights of children and adolescents. -/
def children : Blocker :=
  .human k97 "de conformidad con lo establecido en la Constitución de la República, las leyes"
    "Whether an emergency may restrict the rights of a person under eighteen as it may those of \
    others. On one reading the State guarantees the exercise of all their rights during these \
    situations, so none is suspended. On the other the guarantee is subject to the Constitution \
    and the laws, article 224 of the Constitution and article 10 of the Ley No. 75 among them, and \
    article 18 of the Ley No. 178/2025 only adds conditions to each limit."

/-- Which rights of foreigners an emergency may restrict, from the Ley No. 173/2024. -/
def foreigners : Blocker :=
  .human x5 "situaciones excepcionales y de desastre"
    "Which rights of a foreigner an emergency may restrict. Article 5 makes these situations a \
    limit on the exercise of the rights of foreigners, names no right, and asks for the approval \
    of the competent authorities. On one reading any right may be limited. On the other the rights \
    are those that the law determines for everyone under article 224 of the Constitution, as \
    article 27.1 of the same law puts foreign residents on a par with citizens."

/-- The texts on disaster situations before the Directiva 1/2022, for how one is declared. -/
def disasterSteps : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, the \
    Directiva 1 of the President of the Consejo de Defensa Nacional of 8 April 2010, which the \
    fourth final provision of the Directiva 1/2022 repeals, and the Reglamento del Consejo de \
    Defensa Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so \
    far as each was in force from 10 April 2019 to 18 January 2023, and which the text mirror \
    does not hold: whether anyone must propose a disaster situation, be heard on it or agree to \
    it before it is declared. The President of the Republic declares it whatever they say, by \
    article 128 k) of the Constitution"

/-- The texts on disaster situations before the Directiva 1/2022, for their length. -/
def disasterTime : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, the \
    Directiva 1 of the President of the Consejo de Defensa Nacional of 8 April 2010, which the \
    fourth final provision of the Directiva 1/2022 repeals, and the Reglamento del Consejo de \
    Defensa Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so \
    far as each was in force from 10 April 2019 to 18 January 2023, and which the text mirror \
    does not hold: how long one declaration of a disaster situation may last, whether and by whom \
    it is extended, and for how long in all"

/-- The texts on disaster situations before the Directiva 1/2022, for the rights. -/
def disasterRights : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, the \
    Directiva 1 of the President of the Consejo de Defensa Nacional of 8 April 2010, which the \
    fourth final provision of the Directiva 1/2022 repeals, and the Reglamento del Consejo de \
    Defensa Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so \
    far as each was in force from 10 April 2019 to 18 January 2023, and which the text mirror \
    does not hold: which rights are regulated differently during a disaster situation, under \
    article 224 of the Constitution"

/-- The law on disaster situations beside the Directiva 1/2022, for how one is declared. -/
def disasterSteps2023 : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, so \
    far as it is in force on or after 19 January 2023, and the Reglamento del Consejo de Defensa \
    Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so far as it \
    is in force on those days, and which the text mirror does not hold: whether anyone must \
    propose a disaster situation, be heard on it or agree to it before it is declared. The \
    President of the Republic declares it whatever they say, by article 128 k) of the \
    Constitution"

/-- The law on disaster situations beside the Directiva 1/2022, for their length. -/
def disasterTime2023 : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, so \
    far as it is in force on or after 19 January 2023, and the Reglamento del Consejo de Defensa \
    Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so far as it \
    is in force on those days, and which the text mirror does not hold: how long one declaration \
    of a disaster situation may last, whether and by whom it is extended, and for how long in all"

/-- The law on disaster situations beside the Directiva 1/2022, for the rights. -/
def disasterRights2023 : Blocker :=
  .gap "the law on the situations of disaster that article 223 of the Constitution calls for, so \
    far as it is in force on or after 19 January 2023, and the Reglamento del Consejo de Defensa \
    Nacional, which article 27 of the Ley No. 75 has the Consejo de Estado approve, so far as it \
    is in force on those days, and which the text mirror does not hold: which rights are \
    regulated differently during a disaster situation, under article 224 of the Constitution"

/-- Whether the disaster situation needs a proposal, from the Directiva 1/2022. -/
def proposal : Blocker :=
  .human t3 "a propuesta del Jefe del Estado Mayor Nacional de la Defensa Civil"
    "Whether a proposal of the head of the national staff of civil defence is a step of the \
    declaration. The President of the Republic decides on both readings: article 128 k) of the \
    Constitution gives the declaration to that office, which presides over the Consejo de Defensa \
    Nacional by article 219 and so signs the directive. Article 223 leaves to the law how the \
    situation is set up. On one reading the Directiva 1/2022 stands for that law: it repeats the \
    words of article 223 on when the situation may be decreed, and binds all who live in the \
    country. On the other it does not: it is an act of the President of the Consejo de Defensa \
    Nacional, and not a law of the National Assembly, so the law is still to be found. On the \
    first reading the proposal comes before the decision. On the second what comes before it is \
    as that law says."

/-- Whether the Directiva 1/2022 settles how long a disaster situation lasts. -/
def directiveTime : Blocker :=
  .human t3 "el plazo de vigencia que tendrá"
    "Whether the directive can stand for the law that article 223 of the Constitution calls for, \
    on the length and the extension of a disaster situation. On one reading the Directiva 1/2022 \
    stands for that law: it repeats the words of article 223 on when the situation may be \
    decreed, and binds all who live in the country. On the other it does not: it is an act of the \
    President of the Consejo de Defensa Nacional, and not a law of the National Assembly, so the \
    law is still to be found. On the first reading each decree states its own time, no text sets \
    a longest one, and the directive says nothing of an extension, which article 61.4 of the Ley \
    No. 136/2020 leaves to «la Ley Especial». On the second the length, the extension and the \
    limit are as that law says."

/-- Whether the Directiva 1/2022 settles the rights in a disaster situation. -/
def directiveRights : Blocker :=
  .human t3rights "el ejercicio de los derechos y deberes consagrados en la Constitución"
    "Whether the directive can stand for the law that article 224 of the Constitution has \
    determine the rights whose exercise is regulated differently in a disaster situation. On one \
    reading the Directiva 1/2022 stands for that law: it repeats the words of article 223 on when \
    the situation may be decreed, and binds all who live in the country. On the other it does \
    not: it is an act of the President of the Consejo de Defensa Nacional, and not a law of the \
    National Assembly, and article 224 asks for a law that says which rights they are. On the \
    first reading the exercise of any right of the Constitution may be regulated differently, \
    since the directive names none and leaves none out. On the second the rights are those that \
    the law determines."

/-- Where the law before the Constitution of 2019 was searched for a longest time and for an
extension of a general mobilisation, and for what. -/
abbrev searches1995 : List String :=
  ["text mirror, CU at ce5cb7b, the Constitution of 1976, Ley 75/1994, the Reglamento of the \
    National Assembly of 1996 and Decreto-Ley 170/1997, every provision: situación excepcional, \
    estado de emergencia, movilización general, prorrog, prórroga, extender, extensión, vigencia, \
    plazo, terminación"]

/-- Where the law since the Constitution of 2019 was searched for the same, and for what. -/
abbrev searches2019 : List String :=
  ["text mirror, CU at ce5cb7b, the Constitution of 2019, Ley 75/1994, Decreto-Ley 170/1997, Ley \
    131/2019, Ley 136/2020 and Directiva 1/2022, every provision: situación excepcional, \
    situación de desastre, estado de emergencia, movilización general, prorrog, prórroga, \
    extender, extensión, vigencia, plazo, terminación"]

/-- More than half of all the members. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Consejo de Estado decrees, by the majority of its members, under the Constitution of 1976.
-/
def councilVote : Step := .vote (.other "Consejo de Estado") [halfOfMembers]

/-- The rights whose exercise article 10 of the Ley No. 75 lets the Consejo de Defensa Nacional
regulate differently, until the Constitution of 2019. -/
def rights1995 : Outcome (Among Right) :=
  .determined
    (.only [.other "derecho al trabajo", .expression, .assembly, .association, .home, .privacy,
      .liberty]) [l10]

/-- The rights in an exceptional situation, from the Ley No. 178/2025, on children. -/
def rightsJanuary : Local → Outcome (Among Right) :=
  fun l => if l.child then .undetermined [movement, children] else .undetermined [movement]

/-- The rights in an exceptional situation, from the Ley No. 173/2024, on foreigners. -/
def rightsNovember : Local → Outcome (Among Right) :=
  fun l =>
    if l.child then
      (if l.foreigner then .undetermined [movement, children, foreigners]
        else .undetermined [movement, entry, children])
    else
      (if l.foreigner then .undetermined [movement, foreigners]
        else .undetermined [movement, entry])

/-- The rights in a disaster situation, from the Ley No. 178/2025, on children. -/
def reliefJanuary : Local → Outcome (Among Right) :=
  fun l =>
    if l.child then .undetermined [directiveRights, disasterRights2023, children]
    else .undetermined [directiveRights, disasterRights2023]

/-- The rights in a disaster situation, from the Ley No. 173/2024, on foreigners. -/
def reliefNovember : Local → Outcome (Among Right) :=
  fun l =>
    if l.child then
      (if l.foreigner then .undetermined [directiveRights, disasterRights2023, children, foreigners]
        else .undetermined [directiveRights, disasterRights2023, children])
    else
      (if l.foreigner then .undetermined [directiveRights, disasterRights2023, foreigners]
        else .undetermined [directiveRights, disasterRights2023])

/-- The Ley No. 75 and the Constitution of 1976, before that of 2019. -/
def since1995 : Rule Local Answer :=
  { inForce := { start := { year := 1995, month := 2, day := 24 },
                 stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for threats to public order, to security or to the \
          State, and for disasters."
        basis := [l10, l20, l21, l23, e67, e74]
        searched := searches1995
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [l21, e67, e74]
              lasts := .noRule searches1995 [l21]
              renew := .determined [.decision .headOfState] [l23, e74]
              longest := .determined none [l23]
              rights := rights1995 }
            [l10, l20, l21, l23, e67, e74] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [l10, l18, l19, e90, e91]
        searched := searches1995
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ _ =>
          .determined
            { declare := .determined [councilVote] [l18, e90, e91]
              lasts := .noRule searches1995 [l18, l19]
              renew := .noRule searches1995 [l18, l19]
              longest := .noRule searches1995 [l18, l19]
              rights := rights1995 }
            [l10, l18, l19, e90, e91] }] }

/-- The Constitution of 2019 and the Ley No. 75. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 10 },
                 stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, c222, c224, l10, l11, l11moves, l11border, l21, l23]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125]
              lasts := .noRule searches2019 [c222, l21]
              renew := .undetermined [extender]
              longest := .determined none [l23]
              rights := .undetermined [movement] }
            [c128, c125, c222, c224, l10, l11, l11moves, l11border, l21, l23] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, c222, c224, l10, l11, l11moves, l11border, l19]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125]
              lasts := .noRule searches2019 [c222, l19]
              renew := .noRule searches2019 [c222, l19]
              longest := .noRule searches2019 [c222, l19]
              rights := .undetermined [movement] }
            [c128, c125, c222, c224, l10, l11, l11moves, l11border, l19] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, c223, c224]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ _ =>
          .determined
            { declare := .undetermined [disasterSteps]
              lasts := .undetermined [disasterTime]
              renew := .undetermined [disasterTime]
              longest := .undetermined [disasterTime]
              rights := .undetermined [disasterRights] }
            [c128, c125, c223, c224] }] }

/-- With the Ley No. 131/2019, on the National Assembly and the Consejo de Estado. -/
def since131 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 1, day := 16 },
                 stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, n235, c222, c224, l10, l11, l11moves, l11border, l21, l23]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235]
              lasts := .noRule searches2019 [c222, l21]
              renew := .undetermined [extender]
              longest := .determined none [l23]
              rights := .undetermined [movement] }
            [c128, c125, n235, c222, c224, l10, l11, l11moves, l11border, l21, l23] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, n235, c222, c224, l10, l11, l11moves, l11border, l19]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235]
              lasts := .noRule searches2019 [c222, l19]
              renew := .noRule searches2019 [c222, l19]
              longest := .noRule searches2019 [c222, l19]
              rights := .undetermined [movement] }
            [c128, c125, n235, c222, c224, l10, l11, l11moves, l11border, l19] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, n235, c223, c224]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ _ =>
          .determined
            { declare := .undetermined [disasterSteps]
              lasts := .undetermined [disasterTime]
              renew := .undetermined [disasterTime]
              longest := .undetermined [disasterTime]
              rights := .undetermined [disasterRights] }
            [c128, c125, n235, c223, c224] }] }

/-- With the Ley No. 136/2020, on the President of the Republic. -/
def since136 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 12, day := 24 },
                 stop := some { year := 2023, month := 1, day := 18 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
                  p61more]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l19, p61time]
              renew := .undetermined [special]
              longest := .undetermined [special]
              rights := .undetermined [movement] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
             p61more] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, n235, p61, c223, c224, p61time, p61more]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ _ =>
          .determined
            { declare := .undetermined [disasterSteps]
              lasts := .undetermined [disasterTime]
              renew := .undetermined [disasterTime]
              longest := .undetermined [disasterTime]
              rights := .undetermined [disasterRights] }
            [c128, c125, n235, p61, c223, c224, p61time, p61more] }] }

/-- With the Directiva 1/2022 of the Consejo de Defensa Nacional, on disasters. -/
def sinceDirective : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 1, day := 19 },
                 stop := some { year := 2026, month := 1, day := 27 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
                  p61more]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l19, p61time]
              renew := .undetermined [special]
              longest := .undetermined [special]
              rights := .undetermined [movement] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
             p61more] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ _ =>
          .determined
            { declare := .undetermined [proposal, disasterSteps2023]
              lasts := .undetermined [directiveTime, disasterTime2023]
              renew := .undetermined [directiveTime, disasterTime2023]
              longest := .undetermined [directiveTime, disasterTime2023]
              rights := .undetermined [directiveRights, disasterRights2023] }
            [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights] }] }

/-- With the Ley No. 178/2025, on children, adolescents and young people. -/
def since178 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 28 },
                 stop := some { year := 2026, month := 10, day := 31 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
                  p61more, k18, k97]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ l =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l19, p61time]
              renew := .undetermined [special]
              longest := .undetermined [special]
              rights := rightsJanuary l }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
             p61more, k18, k97] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights, k18, k97]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ l =>
          .determined
            { declare := .undetermined [proposal, disasterSteps2023]
              lasts := .undetermined [directiveTime, disasterTime2023]
              renew := .undetermined [directiveTime, disasterTime2023]
              longest := .undetermined [directiveTime, disasterTime2023]
              rights := reliefJanuary l }
            [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights, k18, k97] },
      { name := "child"
        summary := "A state of emergency, for a person under eighteen."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more, k18, k97]
        searched := searches2019
        applies := fun _ l => l.situation == .emergency && l.child
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement, children] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more, k18, k97] }] }

/-- With the Leyes No. 171/2024 and 173/2024, on migration and on foreigners. -/
def since173 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 1 } }
    general :=
      { name := "state-of-emergency"
        summary := "A state of emergency, for a grave threat to public order, to security or to \
          the State."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more, g98]
        searched := searches2019
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement, entry] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more, g98] }
    exceptions := [
      { name := "general-mobilisation"
        summary := "A general mobilisation, decreed when the defence of the country requires it."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
                  p61more, k18, k97, g98, x5]
        searched := searches2019
        applies := fun _ l => l.situation == .mobilisation
        outcome := fun _ l =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l19, p61time]
              renew := .undetermined [special]
              longest := .undetermined [special]
              rights := rightsNovember l }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l19, p61time,
             p61more, k18, k97, g98, x5] },
      { name := "disaster-situation"
        summary := "A disaster situation, which the Constitution of 2019 sets apart from the state \
          of emergency."
        basis := [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights, k18, k97, x5]
        applies := fun _ l => l.situation == .disaster
        outcome := fun _ l =>
          .determined
            { declare := .undetermined [proposal, disasterSteps2023]
              lasts := .undetermined [directiveTime, disasterTime2023]
              renew := .undetermined [directiveTime, disasterTime2023]
              longest := .undetermined [directiveTime, disasterTime2023]
              rights := reliefNovember l }
            [c128, c125, n235, p61, c223, c224, p61time, p61more, t3, t3rights, k18, k97, x5] },
      { name := "child"
        summary := "A state of emergency, for a person under eighteen."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more, k18, k97, g98, x5]
        searched := searches2019
        applies := fun _ l => l.situation == .emergency && l.child
        outcome := fun _ l =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := rightsNovember l }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more, k18, k97, g98, x5] },
      { name := "foreigner"
        summary := "A state of emergency, for a foreigner or a stateless person of eighteen or \
          more."
        basis := [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23,
                  p61time, p61more, x5]
        searched := searches2019
        applies := fun _ l => l.situation == .emergency && l.foreigner && !l.child
        outcome := fun _ _ =>
          .determined
            { declare := .determined [.decision .headOfState] [c128, c125, n235, p61]
              lasts := .noRule searches2019 [c222, l21, p61time]
              renew := .undetermined [extender, special]
              longest := .undetermined [special]
              rights := .undetermined [movement, foreigners] }
            [c128, c125, n235, p61, c222, c224, l10, l11, l11moves, l11border, l21, l23, p61time,
             p61more, x5] }] }

/-- Cuba's emergency powers cell. The standard question is on a state of emergency, for an adult
Cuban citizen where the person matters. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1995, month := 2, day := 24 } }
    Local := Local
    fromStandard := fun _ _ => { situation := .emergency, child := false, foreigner := false }
    versions := [since1995, since2019, since131, since136, sinceDirective, since178, since173] }

end OWL.World.CU.Cells.GovEmergencyPowers
