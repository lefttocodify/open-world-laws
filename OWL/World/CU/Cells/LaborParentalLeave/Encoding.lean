import OWL.World.CU.Cells.LaborParentalLeave.Local

/-!
# Cuba's parental leave: the encoding

Decreto-Ley 56/2021 gives a working mother six weeks before the birth and twelve after it, at her
whole average pay. It gives the other parent no leave of their own while the mother lives. After the
twelve weeks the parents choose which of them cares for the child, and that parent receives a social
benefit of sixty per cent of their average pay: until the child is one year old, and since 28 May
2024 until the child is fifteen months old. The text gives where that benefit ends, and the cell
cannot write how long it is.

A multiple pregnancy, a late or an early birth, the death of the mother or of the child, a contract
that ended before the leave, a student mother, a special scheme of social security, pay near the
minimum wage and a pregnancy that keeps the mother from working each change the answer. One set of
functions, `motherLeave`, `otherLeave` and the two for the shared leave, gives the answer where
several of these meet, and each exception names the one that comes first.
-/

namespace OWL.World.CU.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Article 2, wording of 2021: whom the decree-law covers. -/
def scope21 : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-2", version := "2021-12-14"
    language := "es"
    quote := "Este Decreto-Ley se aplica a la madre, al padre, a los abuelos u otros \
      familiares, trabajadores de los sectores estatal y no estatal, en lo que a cada cual \
      corresponda" }

/-- Article 2.1, wording of 2023: whom the decree-law covers. -/
def scope23 : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-2", version := "2023-05-10"
    language := "es"
    quote := "Son sujetos de este Decreto-Ley en lo que a cada cual corresponda, para \
      propiciar la responsabilidad compartida con la familia en el cuidado y atención del \
      menor, y con independencia del sector donde laboran, los siguientes: a) La madre, el \
      padre y los abuelos;" }

/-- Article 3: the rights arise from the mother being a worker. -/
def origin : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-3", version := "2021-12-14"
    language := "es"
    quote := "Los derechos contenidos en este Decreto-Ley se originan por la condición de \
      trabajadora de la madre." }

/-- Article 5.2: six weeks before the birth and twelve after it. -/
def comprises : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-5", version := "2021-12-14"
    language := "es"
    quote := "Comprende las seis (6) semanas anteriores al parto y las doce (12) semanas \
      posteriores a este." }

/-- Article 6.1: the prenatal leave, six weeks from week thirty-four. -/
def prenatal : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-6", version := "2021-12-14"
    language := "es"
    quote := "La trabajadora gestante, cualquiera que sea la actividad que realice, está en la \
      obligación de recesar en sus labores y disfrutar de una licencia por maternidad prenatal \
      al cumplir las treinta y cuatro (34) semanas de embarazo, por un término de seis (6) \
      semanas." }

/-- Article 6.2: eight weeks of prenatal leave in a multiple pregnancy. -/
def twins : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-6", version := "2021-12-14"
    language := "es"
    quote := "Si el embarazo es múltiple, recesa en sus labores a las treinta y dos (32) \
      semanas y la licencia prenatal se extiende a ocho (8) semanas." }

/-- Article 6.3: the mother's twelve weeks after the birth. -/
def postnatal : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-6", version := "2021-12-14"
    language := "es"
    quote := "Posterior al nacimiento del menor, la madre tiene derecho a disfrutar de una \
      licencia por maternidad posnatal, por un término de doce (12) semanas." }

/-- Article 7: the economic benefit is what the mother receives during the leave. -/
def economic : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-7", version := "2021-12-14"
    language := "es"
    quote := "La prestación económica es la cuantía que recibe la madre durante el período de \
      licencia retribuida por maternidad pre y posnatal." }

/-- Article 8, wording of 2021: the social benefit, until the child is one. -/
def social21 : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-8", version := "2021-12-14"
    language := "es"
    quote := "La prestación social es la cuantía que se otorga a la madre, padre o a uno de \
      los abuelos maternos o paternos a quien se encargue el cuidado del menor, al vencimiento \
      de la licencia posnatal y hasta que este arribe a su primer año de vida." }

/-- Article 8, wording of 2024: the social benefit, until fifteen months. -/
def social24 : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-8", version := "2024-05-28"
    language := "es"
    quote := "La prestación social es la cuantía que se otorga a la madre, padre o a uno de \
      los abuelos maternos o paternos a quien se encarga el cuidado del menor, al vencimiento \
      de la licencia posnatal y hasta que este arribe a los quince (15) meses de vida." }

/-- Article 9: no benefit is lower than the minimum wage. -/
def floor : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-9", version := "2021-12-14"
    language := "es"
    quote := "La cuantía de las prestaciones mensuales, económica y social, que se conceden no \
      puede ser inferior al salario mínimo vigente en el país; de resultar menor, se eleva \
      hasta dicha cuantía." }

/-- Article 10.1: the economic benefit equals the mother's average pay. -/
def average : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-10", version := "2021-12-14"
    language := "es"
    quote := "La cuantía de la prestación económica que recibe la madre durante el período de \
      licencia retribuida por maternidad pre y posnatal es equivalente al salario promedio \
      percibido en los doce (12) meses inmediatos anteriores al inicio del disfrute de la \
      licencia prenatal." }

/-- Article 11.2: a certificate that keeps the mother from working in the pregnancy. -/
def unfitness : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-11", version := "2021-12-14"
    language := "es"
    quote := "Si acredita certificado médico que la incapacita para laborar durante el \
      embarazo o no puede ser reubicada, se abona el cien (100) por ciento del promedio de los \
      salarios percibidos en los doce (12) meses inmediatos anteriores a la interrupción de su \
      labor, hasta la fecha de inicio de la licencia prenatal." }

/-- Article 15.1: the mother is employed when the prenatal leave begins. -/
def linked : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-15", version := "2021-12-14"
    language := "es"
    quote := "Para tener derecho al cobro de la prestación económica por maternidad y en \
      consecuencia a la prestación social, es requisito indispensable que la madre esté \
      vinculada laboralmente en la fecha de inicio de la licencia prenatal, con independencia \
      del tipo de contrato que tenga suscrito." }

/-- Article 19.1: a birth before the prenatal leave begins. -/
def early : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-19", version := "2021-12-14"
    language := "es"
    quote := "Si el parto tiene lugar antes del inicio de la licencia prenatal, la prestación \
      económica se abona en la cuantía que le hubiere correspondido." }

/-- Article 19.2: a birth after the prenatal leave, paid for up to two weeks more. -/
def late : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-19", version := "2021-12-14"
    language := "es"
    quote := "Cuando el nacimiento no se produce dentro del período establecido para la \
      licencia prenatal, esta se extiende hasta la fecha en que el parto ocurra y el nuevo \
      plazo es retribuido hasta el término de dos (2) semanas." }

/-- Article 19.3: the delay is counted in whole weeks, in the worker's favour. -/
def whole : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-19", version := "2021-12-14"
    language := "es"
    quote := "El ajuste de la prestación económica por maternidad, cuando el parto se atrasa, \
      se realiza por semanas completas a favor de la trabajadora." }

/-- Article 21.1: a contract that ended up to three months before the leave. -/
def expired : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-21", version := "2021-12-14"
    language := "es"
    quote := "La gestante que estuvo contratada por períodos superiores a un (1) año, cuyo \
      último contrato haya vencido en un plazo no mayor de tres (3) meses con anterioridad a \
      cumplir las treinta y cuatro (34) semanas de embarazo o treinta y dos (32) semanas si \
      este es múltiple, que se encuentra sin vínculo de trabajo, tiene derecho a disfrutar de \
      la prestación económica." }

/-- Article 22.1: six weeks where the child dies by the end of the fourth week. -/
def loss : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-22", version := "2021-12-14"
    language := "es"
    quote := "La trabajadora tiene garantizada una licencia posnatal de seis (6) semanas \
      necesarias para su recuperación, cuando por circunstancias adversas de accidente o \
      enfermedad congénita o adquirida, fallece el hijo antes o en el momento del parto o \
      dentro de las cuatro (4) primeras semanas de nacido." }

/-- Article 22.2: the twelve weeks where the child dies after the fourth week. -/
def lossLater : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-22", version := "2021-12-14"
    language := "es"
    quote := "Si el fallecimiento ocurre con posterioridad a las cuatro (4) semanas del \
      nacimiento, la trabajadora tiene derecho a percibir la prestación económica hasta el \
      vencimiento de las doce (12) semanas posteriores al parto." }

/-- Article 23: the father has the dead mother's benefits. -/
def widower : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-23", version := "2021-12-14"
    language := "es"
    quote := "Si la madre trabajadora fallece en el momento del parto o dentro del período de \
      licencia posnatal, el padre, si es trabajador del sector estatal o no estatal, tiene \
      derecho a la prestación económica y social que le hubiere correspondido a la madre para \
      el cuidado del menor" }

/-- Article 25.1: after the mother's death, the economic benefit is counted from the pay of the
one who takes the leave. -/
def widowerPay : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-25", version := "2021-12-14"
    language := "es"
    quote := "Cuando el padre o el familiar encargado del cuidado del menor, si es trabajador \
      del sector estatal, se acoge al disfrute de la licencia posnatal por fallecimiento de la \
      madre trabajadora, recibe la prestación económica que le corresponda, para la que se \
      toma como base, lo devengado por el trabajador en los doce (12) meses inmediatos \
      anteriores al nacimiento del menor." }

/-- Article 26.1: the same, from a non-state worker's contribution base. -/
def widowerBase : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-26", version := "2021-12-14"
    language := "es"
    quote := "Si el padre o el familiar encargado del cuidado del menor, es trabajador del \
      sector no estatal, para el cálculo de la prestación económica por maternidad se \
      considera la base de contribución por la que aportó al presupuesto de la seguridad \
      social en los doce (12) meses inmediatos anteriores al nacimiento del menor." }

/-- Article 30.1: the parents decide which of them cares for the child. -/
def choice : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-30", version := "2021-12-14"
    language := "es"
    quote := "Al vencimiento de la licencia posnatal, la madre y el padre pueden decidir cuál \
      de ellos cuida al menor, la forma en que se distribuyen esta responsabilidad y optar por \
      una de las variantes siguientes:" }

/-- Article 30.1 a): sixty per cent of the mother's base. -/
def motherShare : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-30", version := "2021-12-14"
    language := "es"
    quote := "La madre queda al cuidado del menor y se le concede la prestación social, cuya \
      cuantía asciende al sesenta (60) por ciento de la base de cálculo de la prestación \
      económica por maternidad;" }

/-- Article 30.1 c): sixty per cent of the father's or a grandparent's average pay. -/
def fatherShare : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-30", version := "2021-12-14"
    language := "es"
    quote := "la madre se reincorpora al trabajo y la prestación social se le concede al \
      padre, o a uno de los abuelos, encargado del cuidado del menor cuya cuantía es \
      equivalente al sesenta (60) por ciento de su salario promedio mensual, calculado a \
      partir de lo percibido en los doce (12) meses inmediatos anteriores al nacimiento del \
      menor." }

/-- Article 30.2: the social benefit from a non-state worker's contribution base. -/
def fatherBase : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-30", version := "2021-12-14"
    language := "es"
    quote := "Si el padre o el abuelo encargado del cuidado del menor, es trabajador del \
      sector no estatal, para el cálculo de la prestación social se considera la base de \
      contribución por la que aportó al presupuesto de la seguridad social en los doce (12) \
      meses inmediatos anteriores al nacimiento del menor." }

/-- Article 31: the benefit for a grandparent where the mother is a student. -/
def grandparent : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-31", version := "2021-12-14"
    language := "es"
    quote := "Tiene derecho a acogerse a los beneficios contenidos en el artículo anterior, en \
      iguales términos y condiciones, uno de los abuelos trabajadores de un menor, cuya madre \
      es estudiante." }

/-- Article 35: the same certificate, for a mother who contributes to a special scheme. -/
def unfitBase : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-35", version := "2021-12-14"
    language := "es"
    quote := "La trabajadora gestante, que acredita certificado médico que la incapacita para \
      laborar durante el embarazo, se le abona el cien (100) por ciento del promedio de la \
      base de contribución, hasta la fecha de inicio de la licencia prenatal." }

/-- Article 36.1: a contributor's benefit is counted from her contribution base. -/
def base : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/articulo-36", version := "2021-12-14"
    language := "es"
    quote := "Para realizar el cálculo de las prestaciones monetarias por maternidad a que \
      tenga derecho la trabajadora, se considera la base de contribución por la que aportó al \
      presupuesto de la seguridad social en los doce (12) meses inmediatos anteriores al \
      inicio de su disfrute." }

/-- First transitional provision: the same floor for the special schemes. -/
def baseFloor : Cite :=
  { source := "CU", provision := "goc-2021-1134-o145/disposicion-transitoria-primera"
    version := "2021-12-14", language := "es"
    quote := "la cuantía de las prestaciones mensuales, económica y social, a que tengan \
      derecho la madre, padre o familiar trabajador, no puede ser inferior al salario mínimo \
      vigente, de ser así, se elevan a dicha cuantía." }

/-- Código de Trabajo of 2026, article 178.1: the leave, by the law on maternity. -/
def code : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-178", version := "2026-09-25"
    language := "es"
    quote := "La trabajadora gestante, cualquiera que sea la actividad que realiza, está en la \
      obligación de recesar en sus labores cuando arriba a las treinta y cuatro semanas de \
      embarazo o las treinta y dos si este fuera múltiple, y a disfrutar de una licencia \
      retribuida, en la forma y cuantía establecidas en la legislación específica de \
      maternidad." }

/-- Código de Trabajo of 2026, article 178.2: the mother may not waive the leave. -/
def codeRight : Cite :=
  { source := "CU", provision := "goc-2026-540-o78/articulo-178", version := "2026-09-25"
    language := "es"
    quote := "El disfrute de la licencia pre y postnatal es un derecho irrenunciable de la \
      mujer trabajadora." }

/-- Where the law was searched for leave of the other parent's own, or leave that the parents may
share, and for what. -/
abbrev searches : List String :=
  ["text mirror, CU at 2477e0f, every provision of its 34 norms: paternidad, licencia, prestación \
    social, posnatal, postnatal, nacimiento",
   "text mirror, CU at 2477e0f, Decreto-Ley 56/2021 whole, in every wording: padre, prestación \
    económica, prestación social"]

/-- The minimum wage, taken from Cuba's minimum-wage cell as a fact. -/
abbrev wage : Need :=
  { jurisdiction := "CU", topic := OWL.Topics.Labor.MinimumWage.V1.topic }

/-- The social benefit until the child is one: the text gives it, and the cell cannot write how
long it lasts. -/
def untilOne : Blocker :=
  .human social21 "hasta que este arribe a su primer año de vida"
    "The text gives the answer. The parent who takes care of the child receives sixty per cent \
    of their own average pay, under article 30.1, from the end of the postnatal leave, twelve \
    weeks after the birth, until the child is one year old. That is a year less twelve weeks, \
    281 days or 282 where the year holds a 29 February, and a part of a leave takes one number \
    written out. Core has no kind for an answer the text gives and a cell cannot write, so \
    human stands in for it."

/-- The social benefit until the child is fifteen months old: the text gives it, and the cell
cannot write how long it lasts. -/
def untilFifteen : Blocker :=
  .human social24 "hasta que este arribe a los quince (15) meses de vida"
    "The text gives the answer. The parent who takes care of the child receives sixty per cent \
    of their own average pay, under article 30.1, from the end of the postnatal leave, twelve \
    weeks after the birth, until the child is fifteen months old. That is fifteen months less \
    twelve weeks, whose number of days changes with the months, and a part of a leave takes \
    one number written out. Core has no kind for an answer the text gives and a cell cannot \
    write, so human stands in for it."

/-- A social benefit that is raised to the minimum wage. -/
def raised : Blocker :=
  .human floor "no puede ser inferior al salario mínimo vigente en el país"
    "The text gives the answer: sixty per cent of this parent's average pay, or contribution \
    base, is less than the minimum wage, so the social benefit is the minimum wage, for as \
    long as the benefit lasts. The cell cannot write it, since it cannot write how long that \
    is."

/-- A contributor's benefits, counted from her contribution base. -/
def motherBase : Blocker :=
  .human base "la base de contribución por la que aportó al presupuesto de la seguridad social"
    "The text gives the answer. The mother has the same weeks as any other, and her benefits \
    are the same shares, but of the average of the base by which she contributed in the twelve \
    months before, and not of her pay. The topic's pay is a share of the parent's own pay or a \
    flat amount, and has no form for a share of a contribution base."

/-- The other parent's social benefit, counted from their contribution base. -/
def otherBase : Blocker :=
  .human fatherBase
    "la base de contribución por la que aportó al presupuesto de la seguridad social"
    "The text gives the answer. Where this parent receives the social benefit, it is the same \
    sixty per cent, but of the average of the base by which they contributed in the twelve \
    months before the birth, and not of their pay. The topic's pay has no form for a share of \
    a contribution base."

/-- Paid time before the prenatal leave, on a medical certificate. -/
def certified : Blocker :=
  .human unfitness "hasta la fecha de inicio de la licencia prenatal"
    "The text gives the answer. The mother is paid her whole average pay, or under article 35 \
    the whole average of her contribution base, from the day she stops work until the prenatal \
    leave begins, and then has the leave of any other mother. How long the first part lasts \
    turns on that day, and a part of a leave takes one number written out."

/-- A birth before the prenatal leave begins: the text settles the money and not the weeks. -/
def bornEarly : Blocker :=
  .human early "la prestación económica se abona en la cuantía que le hubiere correspondido"
    "The benefit is paid in the amount that the whole leave would have given. The text does \
    not say what becomes of the weeks before the birth that were not taken. On one reading the \
    leave is the twelve weeks after the birth, with the money of the whole leave; on the \
    other, the weeks not taken are added after the birth."

/-- The leave of a mother who dies during it. -/
def untilDeath : Blocker :=
  .human widower "dentro del período de licencia posnatal"
    "The mother's leave ends with her death, so the weeks she had after the birth turn on the \
    day she dies, which the question does not give. The weeks before the birth are those of \
    any other mother."

/-- The dead mother's benefits, which pass to the father. -/
def bereaved : Blocker :=
  .human widower
    "tiene derecho a la prestación económica y social que le hubiere correspondido a la madre"
    "The text gives the answer. The father, if he works, has what was left of the mother's \
    twelve weeks after the birth, all twelve where she dies at the birth, at the whole of his \
    own average pay under article 25.1, and then the social benefit of sixty per cent until \
    the age of the child that article 8 sets. The cell cannot write how long the second part \
    lasts, nor what was left of the first where she dies on leave. Under article 24 he may \
    have a grandparent, a brother or sister or another relative who works take his place."

/-- The same benefits, counted from the father's contribution base. -/
def bereavedBase : Blocker :=
  .human widowerBase
    "se considera la base de contribución por la que aportó al presupuesto de la seguridad \
      social"
    "The text gives the answer: the benefits that pass to a father of the non-state sector are \
    counted from the base by which he contributed in the twelve months before the birth, and \
    not from his pay. The topic's pay has no form for a share of a contribution base."

/-- The death of the mother and of the child. -/
def bothDie : Blocker :=
  .human widower "para el cuidado del menor"
    "The text gives the father the mother's benefits for the care of the child, and does not \
    say what he keeps where the child dies too. On one reading his right ends with the care; \
    on the other he has the weeks that article 22 keeps for the mother of a child who dies."

/-- The death of a mother whose contract had ended. -/
def noWidower : Blocker :=
  .human widower "Si la madre trabajadora fallece"
    "Article 23 speaks of the death of a mother who works, and article 21 gives the economic \
    benefit to a pregnant woman with no employment. The text does not say whether the father \
    has the benefit that was hers. On one reading she is no longer a working mother, and \
    nothing passes to him; on the other he has the economic benefit that would have been hers."

/-- The benefit of a student's child, which goes to a grandparent. -/
def forGrandparent : Blocker :=
  .human grandparent "uno de los abuelos trabajadores de un menor, cuya madre es estudiante"
    "The text gives an answer that the topic has no form for. One of the child's grandparents \
    who works has the social benefit of article 30, sixty per cent of their own average pay, \
    until the age of the child that article 8 sets. The topic asks for the leave of the \
    parents, and article 31 gives none to either of them."

/-- Six weeks, at the pay given. -/
def six : Pay → Part := fun p => { lasts := { count := 6, unit := .week }, pay := p }

/-- Eight weeks, at the pay given. -/
def eight : Pay → Part := fun p => { lasts := { count := 8, unit := .week }, pay := p }

/-- Twelve weeks, at the pay given. -/
def twelve : Pay → Part := fun p => { lasts := { count := 12, unit := .week }, pay := p }

/-- One week more, for a birth up to a week late, at the pay given. -/
def oneMore : Pay → Part := fun p => { lasts := { count := 1, unit := .week }, pay := p }

/-- Two weeks more, for a birth more than a week late, at the pay given. -/
def twoMore : Pay → Part := fun p => { lasts := { count := 2, unit := .week }, pay := p }

/-- The weeks of a mother who dies at the birth: those before it. -/
def before : Local → Pay → List Part :=
  fun l p =>
    if l.multiple then
      if l.birth == .weekLate then [eight p, oneMore p]
      else if l.birth == .later then [eight p, twoMore p]
      else [eight p]
    else if l.birth == .weekLate then [six p, oneMore p]
    else if l.birth == .later then [six p, twoMore p]
    else [six p]

/-- The weeks of a mother whose child dies by the end of the fourth week: six after the birth. -/
def shortened : Local → Pay → List Part :=
  fun l p =>
    if l.multiple then
      if l.birth == .weekLate then [eight p, oneMore p, six p]
      else if l.birth == .later then [eight p, twoMore p, six p]
      else [eight p, six p]
    else if l.birth == .weekLate then [six p, oneMore p, six p]
    else if l.birth == .later then [six p, twoMore p, six p]
    else [six p, six p]

/-- The weeks of every other mother: twelve after the birth. -/
def complete : Local → Pay → List Part :=
  fun l p =>
    if l.multiple then
      if l.birth == .weekLate then [eight p, oneMore p, twelve p]
      else if l.birth == .later then [eight p, twoMore p, twelve p]
      else [eight p, twelve p]
    else if l.birth == .weekLate then [six p, oneMore p, twelve p]
    else if l.birth == .later then [six p, twoMore p, twelve p]
    else [six p, twelve p]

/-- The mother's weeks, in the order she takes them, for a birth after the prenatal leave has
begun. -/
def weeks : Local → Pay → List Part :=
  fun l p =>
    if l.mother == .diesAtBirth then before l p
    else if l.child == .diesEarly then shortened l p
    else complete l p

/-- Whether the mother's own benefit is a share of her contribution base. One that does not reach
the minimum wage is the minimum wage, whatever the base. -/
def onBase : Local → Bool := fun l => l.work == .contributor && l.earns != .below

/-- The mother's leave where one thing at least keeps the cell from writing it, with every
blocker, and where nothing does, her weeks: at her whole average pay, or at the minimum wage where
her pay does not reach it. -/
def motherLeave : Local → Outcome (List Part) :=
  fun l =>
    if l.unfit then
      if l.birth == .beforeLeave then
        if l.mother == .diesOnLeave then
          if onBase l then .undetermined [certified, bornEarly, untilDeath, motherBase]
          else .undetermined [certified, bornEarly, untilDeath]
        else if onBase l then .undetermined [certified, bornEarly, motherBase]
        else .undetermined [certified, bornEarly]
      else if l.mother == .diesOnLeave then
        if onBase l then .undetermined [certified, untilDeath, motherBase]
        else .undetermined [certified, untilDeath]
      else if onBase l then .undetermined [certified, motherBase]
      else .undetermined [certified]
    else if l.birth == .beforeLeave then
      if l.mother == .diesOnLeave then
        if onBase l then .undetermined [bornEarly, untilDeath, motherBase]
        else .undetermined [bornEarly, untilDeath]
      else if onBase l then .undetermined [bornEarly, motherBase]
      else .undetermined [bornEarly]
    else if l.mother == .diesOnLeave then
      if onBase l then .undetermined [untilDeath, motherBase]
      else .undetermined [untilDeath]
    else if onBase l then .undetermined [motherBase]
    else if l.earns == .below then
      (l.minimum.map (fun w => weeks l (.flat w.rate))).cite
        [prenatal, twins, postnatal, late, whole, loss, lossLater, floor, baseFloor]
    else
      .determined (weeks l (.share { num := 100, den := 100 } none))
        [prenatal, twins, postnatal, late, whole, loss, lossLater, average]

/-- The other parent's own leave: none while the mother lives, and her benefits after her death. -/
def otherLeave : Local → Outcome (List Part) :=
  fun l =>
    if l.mother == .survives then .noRule searches [economic, choice]
    else if l.work == .ended then
      if l.child == .lives then .undetermined [noWidower] else .undetermined [noWidower, bothDie]
    else if l.child != .lives then .undetermined [bothDie]
    else if l.earns == .above then
      if l.otherContributes then .undetermined [bereaved, bereavedBase]
      else .undetermined [bereaved]
    else .undetermined [bereaved, raised]

/-- The leave the parents may share, where the benefit lasts until the child is one.
There is none after the mother's death, when the benefit is the father's; for a mother whose
contract had ended, who has the economic benefit alone; or where the child dies. -/
def untilOneYear : Local → Outcome (List Part) :=
  fun l =>
    if l.mother != .survives then .noRule searches [widower]
    else if l.work == .ended then .noRule searches [expired, linked]
    else if l.child != .lives then .noRule searches [social21]
    else if l.earns != .above then .undetermined [untilOne, raised]
    else if l.work == .contributor then
      if l.otherContributes then .undetermined [untilOne, motherBase, otherBase]
      else .undetermined [untilOne, motherBase]
    else if l.otherContributes then .undetermined [untilOne, otherBase]
    else .undetermined [untilOne]

/-- The leave the parents may share, where the benefit lasts until the child is fifteen months old.
There is none after the mother's death, when the benefit is the father's; for a mother whose
contract had ended, who has the economic benefit alone; or where the child dies. -/
def untilFifteenMonths : Local → Outcome (List Part) :=
  fun l =>
    if l.mother != .survives then .noRule searches [widower]
    else if l.work == .ended then .noRule searches [expired, linked]
    else if l.child != .lives then .noRule searches [social24]
    else if l.earns != .above then .undetermined [untilFifteen, raised]
    else if l.work == .contributor then
      if l.otherContributes then .undetermined [untilFifteen, motherBase, otherBase]
      else .undetermined [untilFifteen, motherBase]
    else if l.otherContributes then .undetermined [untilFifteen, otherBase]
    else .undetermined [untilFifteen]

/-- Whether the mother works, lives, and her child lives: the cases that the exceptions below
divide once the student, the ended contract and the deaths are set apart. -/
def family : Local → Bool :=
  fun l =>
    (l.work == .employee || l.work == .contributor) && l.mother == .survives && l.child == .lives

/-- The same, for a mother who is an employee and another parent whose benefit is counted from
their pay. -/
def employees : Local → Bool :=
  fun l => family l && l.work == .employee && !l.otherContributes

/-- The same, for parents whose benefits all exceed the minimum wage and a mother fit to work until
her leave. -/
def ordinary : Local → Bool :=
  fun l => employees l && l.earns == .above && !l.unfit

/-- A mother who is a student and does not work. -/
def student : Exception Local Answer :=
  { name := "student-mother"
    summary := "The mother is a student and does not work."
    basis := [origin, linked, grandparent]
    searched := searches
    applies := fun _ l => l.work == .student
    outcome := fun _ _ =>
      .determined
        { mother := .noRule searches [origin, linked]
          otherParent := .noRule searches [origin, grandparent]
          shared := .undetermined [forGrandparent] }
        [origin, linked, grandparent] }

/-- The mother's death, until 27 May 2024. -/
def motherDiesOne : Exception Local Answer :=
  { name := "mother-dies"
    summary := "The mother dies at the birth or during the postnatal leave."
    basis := [prenatal, twins, late, whole, postnatal, average, widower, widowerPay]
    applies := fun _ l => l.work != .student && l.mother != .survives
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [prenatal, twins, late, whole, postnatal, average, widower, widowerPay] }

/-- A mother whose last contract ended shortly before the leave, until 27 May 2024. -/
def contractEndedOne : Exception Local Answer :=
  { name := "contract-ended"
    summary := "The mother has no employment, and her last contract ended no more than three \
      months before the prenatal leave would begin."
    basis := [expired, linked, prenatal, twins, late, whole, postnatal, average]
    applies := fun _ l => l.work == .ended && l.mother == .survives
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [expired, linked, prenatal, twins, late, whole, postnatal, average] }

/-- The child's death by the end of the fourth week, until 27 May 2024. -/
def childDiesEarlyOne : Exception Local Answer :=
  { name := "child-dies-early"
    summary := "The mother works, and the child dies before the birth, at it, or in the first \
      four weeks."
    basis := [loss, prenatal, twins, late, whole, average]
    applies := fun _ l =>
      (l.work == .employee || l.work == .contributor) && l.mother == .survives &&
        l.child == .diesEarly
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [loss, prenatal, twins, late, whole, average] }

/-- The child's death after the fourth week, until 27 May 2024. -/
def childDiesLaterOne : Exception Local Answer :=
  { name := "child-dies-later"
    summary := "The mother works, and the child dies after the first four weeks and before the \
      postnatal leave ends."
    basis := [lossLater, prenatal, twins, late, whole, average]
    applies := fun _ l =>
      (l.work == .employee || l.work == .contributor) && l.mother == .survives &&
        l.child == .diesLater
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [lossLater, prenatal, twins, late, whole, average] }

/-- A mother under a special scheme of social security, until 27 May 2024. -/
def specialMotherOne : Exception Local Answer :=
  { name := "special-scheme-mother"
    summary := "The mother works in the non-state sector and contributes to a special scheme \
      of social security."
    basis := [base, prenatal, twins, late, whole, postnatal, social21, unfitBase]
    applies := fun _ l => family l && l.work == .contributor
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [base, prenatal, twins, late, whole, postnatal, social21, unfitBase] }

/-- Another parent under a special scheme of social security, until 27 May 2024. -/
def specialOtherOne : Exception Local Answer :=
  { name := "special-scheme-other-parent"
    summary := "The mother is an employee, and the other parent works in the non-state sector \
      and contributes to a special scheme of social security."
    basis := [fatherBase, prenatal, twins, late, whole, postnatal, average, social21]
    applies := fun _ l => family l && l.work == .employee && l.otherContributes
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [fatherBase, prenatal, twins, late, whole, postnatal, average, social21] }

/-- Pay below the minimum wage, until 27 May 2024. -/
def payBelowOne : Exception Local Answer :=
  { name := "pay-below-minimum-wage"
    summary := "The parents' average pay does not reach the minimum wage."
    basis := [floor, prenatal, twins, late, whole, postnatal, social21]
    applies := fun _ l => employees l && l.earns == .below
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [floor, prenatal, twins, late, whole, postnatal, social21] }

/-- A social benefit that would not reach the minimum wage, until 27 May 2024. -/
def benefitRaisedOne : Exception Local Answer :=
  { name := "social-benefit-raised"
    summary := "The parents' average pay reaches the minimum wage, and sixty per cent of it \
      does not."
    basis := [floor, motherShare, fatherShare, prenatal, twins, late, whole, postnatal, average,
              social21]
    applies := fun _ l => employees l && l.earns == .between
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [floor, motherShare, fatherShare, prenatal, twins, late, whole, postnatal, average,
         social21] }

/-- A mother who cannot work in the pregnancy, until 27 May 2024. -/
def unfitMotherOne : Exception Local Answer :=
  { name := "unfit-in-pregnancy"
    summary := "The mother stops work before the prenatal leave, on a medical certificate or \
      because she cannot be moved to another post."
    basis := [unfitness, prenatal, postnatal, average, social21]
    applies := fun _ l => employees l && l.earns == .above && l.unfit
    outcome := fun _ l =>
      .determined
        { mother :=
            if l.birth == .beforeLeave then .undetermined [certified, bornEarly]
            else .undetermined [certified]
          otherParent := otherLeave l
          shared := untilOneYear l }
        [unfitness, prenatal, postnatal, average, social21] }

/-- A birth before the prenatal leave, until 27 May 2024. -/
def earlyBirthOne : Exception Local Answer :=
  { name := "early-birth"
    summary := "The child is born before the prenatal leave begins."
    basis := [early, postnatal, social21]
    applies := fun _ l => ordinary l && l.birth == .beforeLeave
    outcome := fun _ l =>
      .determined
        { mother := .undetermined [bornEarly]
          otherParent := otherLeave l
          shared := untilOneYear l }
        [early, postnatal, social21] }

/-- A birth after the prenatal leave, until 27 May 2024. -/
def lateBirthOne : Exception Local Answer :=
  { name := "late-birth"
    summary := "The child is born after the prenatal leave ends."
    basis := [late, whole, prenatal, twins, postnatal, average, social21]
    applies := fun _ l => ordinary l && (l.birth == .weekLate || l.birth == .later)
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilOneYear l }
        [late, whole, prenatal, twins, postnatal, average, social21] }

/-- A multiple pregnancy, until 27 May 2024. -/
def multipleBirthOne : Exception Local Answer :=
  { name := "multiple-birth"
    summary := "The pregnancy is of more than one child, and the birth comes in time."
    basis := [twins, postnatal, average, social21]
    applies := fun _ l => ordinary l && l.multiple && l.birth == .inTime
    outcome := fun _ l =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 8, unit := .week }
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [twins, postnatal, average]
          otherParent := otherLeave l
          shared := untilOneYear l }
        [twins, postnatal, average, social21] }

/-- The mother's death, from 28 May 2024. -/
def motherDiesFifteen : Exception Local Answer :=
  { name := "mother-dies"
    summary := "The mother dies at the birth or during the postnatal leave."
    basis := [prenatal, twins, late, whole, postnatal, average, widower, widowerPay]
    applies := fun _ l => l.work != .student && l.mother != .survives
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [prenatal, twins, late, whole, postnatal, average, widower, widowerPay] }

/-- A mother whose last contract ended shortly before the leave, from 28 May 2024. -/
def contractEndedFifteen : Exception Local Answer :=
  { name := "contract-ended"
    summary := "The mother has no employment, and her last contract ended no more than three \
      months before the prenatal leave would begin."
    basis := [expired, linked, prenatal, twins, late, whole, postnatal, average]
    applies := fun _ l => l.work == .ended && l.mother == .survives
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [expired, linked, prenatal, twins, late, whole, postnatal, average] }

/-- The child's death by the end of the fourth week, from 28 May 2024. -/
def childDiesEarlyFifteen : Exception Local Answer :=
  { name := "child-dies-early"
    summary := "The mother works, and the child dies before the birth, at it, or in the first \
      four weeks."
    basis := [loss, prenatal, twins, late, whole, average]
    applies := fun _ l =>
      (l.work == .employee || l.work == .contributor) && l.mother == .survives &&
        l.child == .diesEarly
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [loss, prenatal, twins, late, whole, average] }

/-- The child's death after the fourth week, from 28 May 2024. -/
def childDiesLaterFifteen : Exception Local Answer :=
  { name := "child-dies-later"
    summary := "The mother works, and the child dies after the first four weeks and before the \
      postnatal leave ends."
    basis := [lossLater, prenatal, twins, late, whole, average]
    applies := fun _ l =>
      (l.work == .employee || l.work == .contributor) && l.mother == .survives &&
        l.child == .diesLater
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [lossLater, prenatal, twins, late, whole, average] }

/-- A mother under a special scheme of social security, from 28 May 2024. -/
def specialMotherFifteen : Exception Local Answer :=
  { name := "special-scheme-mother"
    summary := "The mother works in the non-state sector and contributes to a special scheme \
      of social security."
    basis := [base, prenatal, twins, late, whole, postnatal, social24, unfitBase]
    applies := fun _ l => family l && l.work == .contributor
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [base, prenatal, twins, late, whole, postnatal, social24, unfitBase] }

/-- Another parent under a special scheme of social security, from 28 May 2024. -/
def specialOtherFifteen : Exception Local Answer :=
  { name := "special-scheme-other-parent"
    summary := "The mother is an employee, and the other parent works in the non-state sector \
      and contributes to a special scheme of social security."
    basis := [fatherBase, prenatal, twins, late, whole, postnatal, average, social24]
    applies := fun _ l => family l && l.work == .employee && l.otherContributes
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [fatherBase, prenatal, twins, late, whole, postnatal, average, social24] }

/-- Pay below the minimum wage, from 28 May 2024. -/
def payBelowFifteen : Exception Local Answer :=
  { name := "pay-below-minimum-wage"
    summary := "The parents' average pay does not reach the minimum wage."
    basis := [floor, prenatal, twins, late, whole, postnatal, social24]
    applies := fun _ l => employees l && l.earns == .below
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [floor, prenatal, twins, late, whole, postnatal, social24] }

/-- A social benefit that would not reach the minimum wage, from 28 May 2024. -/
def benefitRaisedFifteen : Exception Local Answer :=
  { name := "social-benefit-raised"
    summary := "The parents' average pay reaches the minimum wage, and sixty per cent of it \
      does not."
    basis := [floor, motherShare, fatherShare, prenatal, twins, late, whole, postnatal, average,
              social24]
    applies := fun _ l => employees l && l.earns == .between
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [floor, motherShare, fatherShare, prenatal, twins, late, whole, postnatal, average,
         social24] }

/-- A mother who cannot work in the pregnancy, from 28 May 2024. -/
def unfitMotherFifteen : Exception Local Answer :=
  { name := "unfit-in-pregnancy"
    summary := "The mother stops work before the prenatal leave, on a medical certificate or \
      because she cannot be moved to another post."
    basis := [unfitness, prenatal, postnatal, average, social24]
    applies := fun _ l => employees l && l.earns == .above && l.unfit
    outcome := fun _ l =>
      .determined
        { mother :=
            if l.birth == .beforeLeave then .undetermined [certified, bornEarly]
            else .undetermined [certified]
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [unfitness, prenatal, postnatal, average, social24] }

/-- A birth before the prenatal leave, from 28 May 2024. -/
def earlyBirthFifteen : Exception Local Answer :=
  { name := "early-birth"
    summary := "The child is born before the prenatal leave begins."
    basis := [early, postnatal, social24]
    applies := fun _ l => ordinary l && l.birth == .beforeLeave
    outcome := fun _ l =>
      .determined
        { mother := .undetermined [bornEarly]
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [early, postnatal, social24] }

/-- A birth after the prenatal leave, from 28 May 2024. -/
def lateBirthFifteen : Exception Local Answer :=
  { name := "late-birth"
    summary := "The child is born after the prenatal leave ends."
    basis := [late, whole, prenatal, twins, postnatal, average, social24]
    applies := fun _ l => ordinary l && (l.birth == .weekLate || l.birth == .later)
    outcome := fun _ l =>
      .determined
        { mother := motherLeave l
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [late, whole, prenatal, twins, postnatal, average, social24] }

/-- A multiple pregnancy, from 28 May 2024. -/
def multipleBirthFifteen : Exception Local Answer :=
  { name := "multiple-birth"
    summary := "The pregnancy is of more than one child, and the birth comes in time."
    basis := [twins, postnatal, average, social24]
    applies := fun _ l => ordinary l && l.multiple && l.birth == .inTime
    outcome := fun _ l =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 8, unit := .week }
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [twins, postnatal, average]
          otherParent := otherLeave l
          shared := untilFifteenMonths l }
        [twins, postnatal, average, social24] }

/-- Decreto-Ley 56/2021 as first published. -/
def from2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 12, day := 14 }
        stop := some { year := 2023, month := 5, day := 9 } }
    general :=
      { name := "maternity-leave"
        summary := "A working mother and father, a pregnancy of one child, a birth in time and \
          pay whose benefits all exceed the minimum wage."
        basis := [scope21, comprises, prenatal, postnatal, average, economic, social21, choice,
                  motherShare, fatherShare]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none },
                   { lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [comprises, prenatal, postnatal, average]
              otherParent := .noRule searches [economic, choice]
              shared := .undetermined [untilOne] }
            [scope21, comprises, prenatal, postnatal, average, economic, social21, choice,
             motherShare, fatherShare] }
    exceptions := [student, motherDiesOne, contractEndedOne, childDiesEarlyOne, childDiesLaterOne,
                   specialMotherOne, specialOtherOne, payBelowOne, benefitRaisedOne,
                   unfitMotherOne, earlyBirthOne, lateBirthOne, multipleBirthOne] }

/-- Decreto-Ley 56/2021 with the articles 1 and 2 of Decreto-Ley 71/2023: more persons are
covered, and the leave of the standard parents is the same. -/
def from2023 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 5, day := 10 }
        stop := some { year := 2024, month := 5, day := 27 } }
    general :=
      { name := "maternity-leave"
        summary := "A working mother and father, a pregnancy of one child, a birth in time and \
          pay whose benefits all exceed the minimum wage."
        basis := [scope23, comprises, prenatal, postnatal, average, economic, social21, choice,
                  motherShare, fatherShare]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none },
                   { lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [comprises, prenatal, postnatal, average]
              otherParent := .noRule searches [economic, choice]
              shared := .undetermined [untilOne] }
            [scope23, comprises, prenatal, postnatal, average, economic, social21, choice,
             motherShare, fatherShare] }
    exceptions := [student, motherDiesOne, contractEndedOne, childDiesEarlyOne, childDiesLaterOne,
                   specialMotherOne, specialOtherOne, payBelowOne, benefitRaisedOne,
                   unfitMotherOne, earlyBirthOne, lateBirthOne, multipleBirthOne] }

/-- Decreto-Ley 56/2021 as Decreto-Ley 84/2024 changes it: the social benefit lasts until the
child is fifteen months old. -/
def from2024 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 5, day := 28 }
        stop := some { year := 2026, month := 9, day := 24 } }
    general :=
      { name := "maternity-leave"
        summary := "A working mother and father, a pregnancy of one child, a birth in time and \
          pay whose benefits all exceed the minimum wage."
        basis := [scope23, comprises, prenatal, postnatal, average, economic, social24, choice,
                  motherShare, fatherShare]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none },
                   { lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [comprises, prenatal, postnatal, average]
              otherParent := .noRule searches [economic, choice]
              shared := .undetermined [untilFifteen] }
            [scope23, comprises, prenatal, postnatal, average, economic, social24, choice,
             motherShare, fatherShare] }
    exceptions := [student, motherDiesFifteen, contractEndedFifteen, childDiesEarlyFifteen,
                   childDiesLaterFifteen, specialMotherFifteen, specialOtherFifteen,
                   payBelowFifteen, benefitRaisedFifteen, unfitMotherFifteen, earlyBirthFifteen,
                   lateBirthFifteen, multipleBirthFifteen] }

/-- The same, once the Código de Trabajo of 2026 gives the leave too, in the form and amount of
the law on maternity. -/
def from2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 25 } }
    general :=
      { name := "maternity-leave"
        summary := "A working mother and father, a pregnancy of one child, a birth in time and \
          pay whose benefits all exceed the minimum wage."
        basis := [scope23, comprises, prenatal, postnatal, average, economic, social24, choice,
                  motherShare, fatherShare, code, codeRight]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none },
                   { lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [comprises, prenatal, postnatal, average, code, codeRight]
              otherParent := .noRule searches [economic, choice]
              shared := .undetermined [untilFifteen] }
            [scope23, comprises, prenatal, postnatal, average, economic, social24, choice,
             motherShare, fatherShare, code, codeRight] }
    exceptions := [student, motherDiesFifteen, contractEndedFifteen, childDiesEarlyFifteen,
                   childDiesLaterFifteen, specialMotherFifteen, specialOtherFifteen,
                   payBelowFifteen, benefitRaisedFifteen, unfitMotherFifteen, earlyBirthFifteen,
                   lateBirthFifteen, multipleBirthFifteen] }

/-- Cuba's parental-leave cell. The standard parents are in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2021, month := 12, day := 14 } }
    needs := [wage]
    Local := Local
    fromStandard := fun _ given =>
      { work := .employee, multiple := false, birth := .inTime, child := .lives
        mother := .survives, unfit := false, otherContributes := false, earns := .above
        minimum := given.1 }
    versions := [from2021, from2023, from2024, from2026] }

end OWL.World.CU.Cells.LaborParentalLeave
