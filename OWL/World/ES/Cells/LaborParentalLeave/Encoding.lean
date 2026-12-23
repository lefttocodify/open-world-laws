import OWL.World.ES.Cells.LaborParentalLeave.Local

/-!
# Spain's parental leave: the encoding

Article 48 of the Workers' Statute suspends a parent's contract at a birth, and the General Social
Security Act pays a benefit of 100 per cent of the parent's base during it. Until 31 March 2019
the mother has sixteen weeks, six of them hers alone after the birth, and may let the other
parent take part of the rest; the other parent has paternity leave of their own: thirteen days
until the Ley 9/2009 came into force on 1 January 2017, then four weeks, and five weeks from 5
July 2018. From 1 April 2019 each parent has leave of their own, phased in for the other parent
until 2021: sixteen weeks each, nineteen from 31 July 2025 and twenty from 26 November 2026.
Twins, triplets and a disability lengthen the leave; more children, and a newborn's stay in
hospital, lengthen it by a number the cell is not given.

Other classes of parent have answers of their own. The Statute leaves out public staff under
administrative or statutory rules, and gives the special relationships of employment rules of
their own; the mirror holds neither. The Organic Law of the Judiciary gives a judge fifteen days
of paternity leave until 29 December 2018, and from 30 December 2018 four weeks and at least the
rights of the State's own staff, whose rules the mirror does not hold. Until 31 December 2016 a
large family, or one with a member with a disability, gives the other parent twenty days. The
other parent may take the mother's leave when she dies, by article 48.4 and, during the phase-in,
the thirteenth transitional provision; from 31 July 2025 either parent may take the other's, and
a single parent has thirty-two weeks, then thirty-four.
-/

namespace OWL.World.ES.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- Workers' Statute, article 48.4 (2015): sixteen weeks, six after the birth. -/
def birth2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "En el supuesto de parto, la suspensión tendrá una duración de dieciséis semanas \
      ininterrumpidas, ampliables en el supuesto de parto múltiple en dos semanas más por cada \
      hijo a partir del segundo. El periodo de suspensión se distribuirá a opción de la interesada \
      siempre que seis semanas sean inmediatamente posteriores al parto." }

/-- Workers' Statute, article 48.4 (2015): the mother may let the other parent take a part. -/
def cession2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "No obstante lo anterior, y sin perjuicio de las seis semanas inmediatamente \
      posteriores al parto de descanso obligatorio para la madre, en el caso de que ambos \
      progenitores trabajen, la madre, al iniciarse el periodo de descanso por maternidad, podrá \
      optar por que el otro progenitor disfrute de una parte determinada e ininterrumpida del \
      periodo de descanso posterior al parto bien de forma simultánea o sucesiva con el de la \
      madre." }

/-- Workers' Statute, article 48.4 (2015): longer leave for a newborn in hospital. -/
def hospital2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y aquellos otros en que el neonato \
      precise, por alguna condición clínica, hospitalización a continuación del parto, por un \
      periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como el \
      nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2015): two weeks more for a disability, to share. -/
def disability2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o del menor adoptado, en situación de guarda \
      con fines de adopción o acogido, la suspensión del contrato a que se refieren los citados \
      apartados tendrá una duración adicional de dos semanas. En caso de que ambos progenitores \
      trabajen, este periodo adicional se distribuirá a opción de los interesados, que podrán \
      disfrutarlo de forma simultánea o sucesiva y siempre de forma ininterrumpida." }

/-- Workers' Statute, article 48.7 (2015): four weeks of paternity leave. -/
def paternity2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "el trabajador tendrá derecho a la suspensión del contrato por paternidad durante \
      cuatro semanas ininterrumpidas, ampliables en los supuestos de parto, adopción, guarda con \
      fines de adopción o acogimiento múltiples en dos días más por cada hijo a partir del \
      segundo." }

/-- Workers' Statute, article 48.7 (2015): the paternity leave is the other parent's. -/
def exclusive2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "En el supuesto de parto, la suspensión corresponde en exclusiva al otro progenitor." }

/-- Workers' Statute, seventh transitional provision: thirteen days until Ley 9/2009. -/
def thirteenDays : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-septima"
    version := "2015-11-13", language := "es"
    quote := "En tanto no entre en vigor la Ley 9/2009, de 6 de octubre, de ampliación de la \
      duración del permiso de paternidad en los casos de nacimiento, adopción o acogida, la \
      duración del permiso de paternidad a que se refiere el primer párrafo del artículo 48.7 será \
      de trece días ininterrumpidos ampliables en los supuestos de parto, adopción, guarda con \
      fines de adopción o acogimiento múltiples en dos días más por cada hijo a partir del \
      segundo." }

/-- Workers' Statute, seventh transitional provision: twenty days in a large family or where a
family member has a disability. -/
def twentyDays : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-septima"
    version := "2015-11-13", language := "es"
    quote := "dicho permiso tendrá una duración de veinte días cuando el nuevo nacimiento, \
      adopción, guarda con fines de adopción o acogimiento se produzca en una familia numerosa, \
      cuando la familia adquiera dicha condición con el nuevo nacimiento, adopción, guarda con \
      fines de adopción o acogimiento o cuando en la familia haya una persona con discapacidad. La \
      duración indicada se ampliará en los supuestos de parto, adopción, guarda con fines de \
      adopción o acogimiento múltiples en dos días más por cada hijo o menor a partir del segundo, \
      o si uno de ellos es una persona con discapacidad." }

/-- Ley 9/2009, second final provision, in the wording the mirror dates 1 January 2015: in force
from 1 January 2016. -/
def entry2016 : Cite :=
  { source := "ES", provision := "boe-a-2009-15958/disposicion-final-segunda"
    version := "2015-01-01", language := "es"
    quote := "La presente ley entrará en vigor a partir del 1 de enero de 2016." }

/-- Ley 9/2009, second final provision, in the wording the mirror dates 1 January 2016: in force
from 1 January 2017. -/
def entry2017 : Cite :=
  { source := "ES", provision := "boe-a-2009-15958/disposicion-final-segunda"
    version := "2016-01-01", language := "es"
    quote := "La presente Ley entrará en vigor a partir del 1 de enero de 2017." }

/-- Workers' Statute, article 48.4 (2018): sixteen weeks, six after the birth. -/
def birth2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "En el supuesto de parto, la suspensión tendrá una duración de dieciséis semanas \
      ininterrumpidas, ampliables en el supuesto de parto múltiple en dos semanas más por cada \
      hijo a partir del segundo. El periodo de suspensión se distribuirá a opción de la interesada \
      siempre que seis semanas sean inmediatamente posteriores al parto." }

/-- Workers' Statute, article 48.4 (2018): the mother may let the other parent take a part. -/
def cession2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "No obstante lo anterior, y sin perjuicio de las seis semanas inmediatamente \
      posteriores al parto de descanso obligatorio para la madre, en el caso de que ambos \
      progenitores trabajen, la madre, al iniciarse el periodo de descanso por maternidad, podrá \
      optar por que el otro progenitor disfrute de una parte determinada e ininterrumpida del \
      periodo de descanso posterior al parto bien de forma simultánea o sucesiva con el de la \
      madre." }

/-- Workers' Statute, article 48.4 (2018): longer leave for a newborn in hospital. -/
def hospital2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y aquellos otros en que el neonato \
      precise, por alguna condición clínica, hospitalización a continuación del parto, por un \
      periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como el \
      nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2018): two weeks more for a disability, to share. -/
def disability2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o del menor adoptado, en situación de guarda \
      con fines de adopción o acogido, la suspensión del contrato a que se refieren los citados \
      apartados tendrá una duración adicional de dos semanas. En caso de que ambos progenitores \
      trabajen, este periodo adicional se distribuirá a opción de los interesados, que podrán \
      disfrutarlo de forma simultánea o sucesiva y siempre de forma ininterrumpida." }

/-- Workers' Statute, article 48.7 (2018): five weeks of paternity leave. -/
def paternity2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "el trabajador tendrá derecho a la suspensión del contrato por paternidad durante \
      cinco semanas, ampliables en los supuestos de parto, adopción, guarda con fines de adopción \
      o acogimiento múltiples en dos días más por cada hijo a partir del segundo." }

/-- Workers' Statute, article 48.7 (2018): the paternity leave is the other parent's. -/
def exclusive2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "En el supuesto de parto, la suspensión corresponde en exclusiva al otro progenitor." }

/-- Workers' Statute, article 48.4 (2019): the mother's sixteen weeks. -/
def mother2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2019-04-01"
    language := "es"
    quote := "El nacimiento, que comprende el parto y el cuidado de menor de doce meses, \
      suspenderá el contrato de trabajo de la madre biológica durante 16 semanas, de las cuales \
      serán obligatorias las seis semanas ininterrumpidas inmediatamente posteriores al parto, que \
      habrán de disfrutarse a jornada completa, para asegurar la protección de la salud de la \
      madre." }

/-- Workers' Statute, article 48.4 (2019): the other parent's sixteen weeks. -/
def other2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2019-04-01"
    language := "es"
    quote := "El nacimiento suspenderá el contrato de trabajo del progenitor distinto de la madre \
      biológica durante 16 semanas, de las cuales serán obligatorias las seis semanas \
      ininterrumpidas inmediatamente posteriores al parto, que habrán de disfrutarse a jornada \
      completa, para el cumplimiento de los deberes de cuidado previstos en el artículo 68 del \
      Código Civil." }

/-- Workers' Statute, article 48.4 (2019): each parent's leave is their own. -/
def individual2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2019-04-01"
    language := "es"
    quote := "Este derecho es individual de la persona trabajadora sin que pueda transferirse su \
      ejercicio al otro progenitor." }

/-- Workers' Statute, article 48.4 (2019): longer leave for a newborn in hospital. -/
def hospital2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2019-04-01"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y en aquellos otros en que el \
      neonato precise, por alguna condición clínica, hospitalización a continuación del parto, por \
      un periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como \
      el nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2019): a week more for each parent. -/
def extension2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2019-04-01"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o hija en el nacimiento, adopción, en \
      situación de guarda con fines de adopción o de acogimiento, la suspensión del contrato a que \
      se refieren los apartados 4 y 5 tendrá una duración adicional de dos semanas, una para cada \
      uno de los progenitores. Igual ampliación procederá en el supuesto de nacimiento, adopción, \
      guarda con fines de adopción o acogimiento múltiple por cada hijo o hija distinta del \
      primero." }

/-- Workers' Statute, thirteenth transitional provision 1 a): the mother's full leave. -/
def phaseMother : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "a) En el caso de nacimiento, la madre biológica disfrutará completamente de los \
      periodos de suspensión regulados en el Real Decreto-ley 6/2019, de 1 de marzo, desde su \
      entrada en vigor." }

/-- Workers' Statute, thirteenth transitional provision 1 b): eight weeks. -/
def phaseEight : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "b) A partir de la entrada en vigor del Real Decreto-ley 6/2019, de 1 de marzo, en el \
      caso de nacimiento, el otro progenitor contará con un periodo de suspensión total de ocho \
      semanas, de las cuales las dos primeras, deberá disfrutarlas de forma ininterrumpida \
      inmediatamente tras el parto." }

/-- Workers' Statute, thirteenth transitional provision 1 b): up to four weeks ceded. -/
def cedeFour : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "La madre biológica podrá ceder al otro progenitor un periodo de hasta cuatro semanas \
      de su periodo de suspensión de disfrute no obligatorio." }

/-- Workers' Statute, thirteenth transitional provision 1 d): twelve weeks. -/
def phaseTwelve : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "d) A partir de 1 de enero de 2020, en el caso de nacimiento, el otro progenitor \
      contará con un periodo de suspensión total de doce semanas, de las cuales las cuatro \
      primeras deberá disfrutarlas de forma ininterrumpida inmediatamente tras el parto. La madre \
      biológica podrá ceder al otro progenitor un periodo de hasta dos semanas de su periodo de \
      suspensión de disfrute no obligatorio" }

/-- Workers' Statute, thirteenth transitional provision 1 f): equal leave from 2021. -/
def phaseEqual : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "f) A partir de 1 de enero de 2021, cada progenitor disfrutará de igual periodo de \
      suspensión del contrato de trabajo, incluyendo seis semanas de permiso obligatorio para cada \
      uno de ellos, siendo de aplicación íntegra la nueva regulación dispuesta en el Real \
      Decreto-ley 6/2019, de 1 de marzo." }

/-- Workers' Statute, article 48.4 (2023): the mother's sixteen weeks. -/
def mother2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "El nacimiento, que comprende el parto y el cuidado de menor de doce meses, \
      suspenderá el contrato de trabajo de la madre biológica durante 16 semanas, de las cuales \
      serán obligatorias las seis semanas ininterrumpidas inmediatamente posteriores al parto, que \
      habrán de disfrutarse a jornada completa, para asegurar la protección de la salud de la \
      madre." }

/-- Workers' Statute, article 48.4 (2023): the other parent's sixteen weeks. -/
def other2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "El nacimiento suspenderá el contrato de trabajo del progenitor distinto de la madre \
      biológica durante 16 semanas, de las cuales serán obligatorias las seis semanas \
      ininterrumpidas inmediatamente posteriores al parto, que habrán de disfrutarse a jornada \
      completa, para el cumplimiento de los deberes de cuidado previstos en el artículo 68 del \
      Código Civil." }

/-- Workers' Statute, article 48.4 (2023): each parent's leave is their own. -/
def individual2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "Este derecho es individual de la persona trabajadora sin que pueda transferirse su \
      ejercicio al otro progenitor." }

/-- Workers' Statute, article 48.4 (2023): longer leave for a newborn in hospital. -/
def hospital2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y en aquellos otros en que el \
      neonato precise, por alguna condición clínica, hospitalización a continuación del parto, por \
      un periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como \
      el nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2023): a week more for each parent. -/
def extension2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o hija en el nacimiento, adopción, en \
      situación de guarda con fines de adopción o de acogimiento, la suspensión del contrato a que \
      se refieren los apartados 4 y 5 tendrá una duración adicional de dos semanas, una para cada \
      una de las personas progenitoras. Igual ampliación procederá en el supuesto de nacimiento, \
      adopción, guarda con fines de adopción o acogimiento múltiple por cada hijo o hija distinta \
      del primero." }

/-- Workers' Statute, article 48.4 (2025): nineteen weeks for each parent. -/
def weeks2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "El nacimiento, que comprende el parto y el cuidado de menor, suspenderá el contrato \
      de trabajo de la madre biológica y el del progenitor distinto de la madre biológica durante \
      diecinueve semanas." }

/-- Workers' Statute, article 48.4 (2025): each parent's leave is their own. -/
def individual2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "Este derecho es individual de la persona trabajadora sin que pueda transferirse su \
      ejercicio al otro progenitor." }

/-- Workers' Statute, article 48.4 (2025): longer leave for a newborn in hospital. -/
def hospital2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y en aquellos otros en que el \
      neonato precise, por alguna condición clínica, hospitalización a continuación del parto, por \
      un periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como \
      el nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2025): a week more for each parent. -/
def extension2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o hija en el nacimiento, adopción, en \
      situación de guarda con fines de adopción o de acogimiento, la suspensión del contrato a que \
      se refieren los apartados 4 y 5 tendrá una duración adicional de dos semanas, una para cada \
      una de las personas progenitoras. Igual ampliación procederá en el supuesto de nacimiento, \
      adopción, guarda con fines de adopción o acogimiento múltiple por cada hijo o hija distinta \
      del primero." }

/-- Workers' Statute, article 48.4 (2026): twenty weeks for each parent. -/
def weeks2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "El nacimiento, que comprende el parto y el cuidado de menor, suspenderá el contrato \
      de trabajo de la madre biológica y el del progenitor distinto de la madre biológica durante \
      veinte semanas." }

/-- Workers' Statute, article 48.4 (2026): each parent's leave is their own. -/
def individual2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "Este derecho es individual de la persona trabajadora sin que pueda transferirse su \
      ejercicio al otro progenitor." }

/-- Workers' Statute, article 48.4 (2026): longer leave for a newborn in hospital. -/
def hospital2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "En los casos de parto prematuro con falta de peso y en aquellos otros en que el \
      neonato precise, por alguna condición clínica, hospitalización a continuación del parto, por \
      un periodo superior a siete días, el periodo de suspensión se ampliará en tantos días como \
      el nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales, y en los \
      términos en que reglamentariamente se desarrolle." }

/-- Workers' Statute, article 48.6 (2026): a week more for each parent. -/
def extension2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "En el supuesto de discapacidad del hijo o hija en el nacimiento, adopción, en \
      situación de guarda con fines de adopción o de acogimiento, la suspensión del contrato a que \
      se refieren los apartados 4 y 5 tendrá una duración adicional de dos semanas, una para cada \
      una de las personas progenitoras. Igual ampliación procederá en el supuesto de nacimiento, \
      adopción, guarda con fines de adopción o acogimiento múltiple por cada hijo o hija distinta \
      del primero." }

/-- General Social Security Act, article 179.1 (2016): 100 per cent of the base. -/
def pay2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-179", version := "2016-01-02"
    language := "es"
    quote := "La prestación económica por maternidad consistirá en un subsidio equivalente al 100 \
      por ciento de la base reguladora correspondiente." }

/-- General Social Security Act, article 185 (2016): paid as article 179 says. -/
def paternityPay2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-185", version := "2016-01-02"
    language := "es"
    quote := "La prestación económica por paternidad consistirá en un subsidio que se determinará \
      en la forma establecida por el artículo 179 para la prestación por maternidad" }

/-- General Social Security Act, article 185 (2018): paid as article 179 says. -/
def paternityPay2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-185", version := "2018-07-05"
    language := "es"
    quote := "La prestación económica por paternidad consistirá en un subsidio que se determinará \
      en la forma establecida por el artículo 179 para la prestación por maternidad" }

/-- General Social Security Act, article 179.1 (2019): 100 per cent of the base. -/
def pay2019 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-179", version := "2019-03-08"
    language := "es"
    quote := "La prestación económica por nacimiento y cuidado de menor consistirá en un subsidio \
      equivalente al 100 por ciento de la base reguladora correspondiente." }

/-- General Social Security Act, article 179.1 (2023): 100 per cent of the base. -/
def pay2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-179", version := "2023-01-01"
    language := "es"
    quote := "La prestación económica por nacimiento y cuidado de menor consistirá en un subsidio \
      equivalente al 100 por ciento de la base reguladora correspondiente." }

/-- General Social Security Act, article 19.2 (2016): a yearly maximum contribution base. -/
def ceiling2016 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-19", version := "2016-01-02"
    language := "es"
    quote := "Las bases de cotización a la Seguridad Social, en cada uno de sus regímenes, tendrán \
      como tope máximo las cuantías fijadas para cada año por la correspondiente Ley de \
      Presupuestos Generales del Estado" }

/-- General Social Security Act, article 19.2 (2024): a yearly maximum contribution base. -/
def ceiling2024 : Cite :=
  { source := "ES", provision := "boe-a-2015-11724/articulo-19", version := "2024-01-01"
    language := "es"
    quote := "Las bases de cotización a la Seguridad Social, en cada uno de sus regímenes, tendrán \
      como tope máximo las cuantías fijadas para cada año por la correspondiente Ley de \
      Presupuestos Generales del Estado" }

/-- Workers' Statute, article 48.4 (2015): on the mother's death, the other parent may take her
leave. -/
def death2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2015-11-13"
    language := "es"
    quote := "En caso de fallecimiento de la madre, con independencia de que esta realizara o no \
      algún trabajo, el otro progenitor podrá hacer uso de la totalidad o, en su caso, de la parte \
      que reste del periodo de suspensión, computado desde la fecha del parto, y sin que se \
      descuente del mismo la parte que la madre hubiera podido disfrutar con anterioridad al \
      parto." }

/-- Workers' Statute, article 48.4 (2018): on the mother's death, the other parent may take her
leave. -/
def death2018 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2018-07-05"
    language := "es"
    quote := "En caso de fallecimiento de la madre, con independencia de que esta realizara o no \
      algún trabajo, el otro progenitor podrá hacer uso de la totalidad o, en su caso, de la parte \
      que reste del periodo de suspensión, computado desde la fecha del parto, y sin que se \
      descuente del mismo la parte que la madre hubiera podido disfrutar con anterioridad al \
      parto." }

/-- Workers' Statute, thirteenth transitional provision 2 a): on the mother's death, her sixteen
weeks. -/
def phaseDeath : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-transitoria-decimotercera"
    version := "2019-03-08", language := "es"
    quote := "a) En caso de fallecimiento de la madre biológica, con independencia de que ésta \
      realizara o no algún trabajo, el otro progenitor tendrá derecho a la totalidad de 16 semanas \
      de suspensión previstas para la madre biológica de conformidad con el artículo 48.4." }

/-- Workers' Statute, article 48.6 (2023): a single parent takes the extensions of both parents. -/
def alone2023 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2023-06-30"
    language := "es"
    quote := "En caso de haber una única persona progenitora, esta podrá disfrutar de las \
      ampliaciones completas previstas en este apartado para el caso de familias con dos personas \
      progenitoras." }

/-- Workers' Statute, article 48.4 (2025): thirty-two weeks for a single parent. -/
def single2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "En el supuesto de monoparentalidad, por existir una única persona progenitora, el \
      periodo de suspensión será de treinta y dos semanas." }

/-- Workers' Statute, article 48.6 (2025): a single parent takes the extensions of both parents. -/
def alone2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "En caso de haber una única persona progenitora, esta podrá disfrutar de las \
      ampliaciones completas previstas en este apartado para el caso de familias con dos personas \
      progenitoras." }

/-- Workers' Statute, article 48.4 (2025): on a parent's death, the other may take their leave. -/
def death2025 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2025-07-31"
    language := "es"
    quote := "En caso de fallecimiento de uno de los progenitores, el otro progenitor podrá hacer \
      uso de la totalidad o, en su caso, de la parte que reste de permiso." }

/-- Workers' Statute, article 48.4 (2026): thirty-four weeks for a single parent. -/
def single2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "En el supuesto de monoparentalidad, por existir una única persona progenitora, el \
      periodo de suspensión será de treinta y cuatro semanas." }

/-- Workers' Statute, article 48.6 (2026): a single parent takes the extensions of both parents. -/
def alone2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "En caso de haber una única persona progenitora, esta podrá disfrutar de las \
      ampliaciones completas previstas en este apartado para el caso de familias con dos personas \
      progenitoras." }

/-- Workers' Statute, article 48.4 (2026): on a parent's death, the other may take their leave. -/
def death2026 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-48", version := "2026-11-26"
    language := "es"
    quote := "En caso de fallecimiento de uno de los progenitores, el otro progenitor podrá hacer \
      uso de la totalidad o, en su caso, de la parte que reste de permiso." }

/-- Workers' Statute, article 1.3 a): public staff under administrative or statutory rules are
outside it. -/
def staff2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-1", version := "2015-11-13"
    language := "es"
    quote := "Se excluyen del ámbito regulado por esta ley: a) La relación de servicio de los \
      funcionarios públicos, que se regirá por las correspondientes normas legales y \
      reglamentarias, así como la del personal al servicio de las Administraciones Públicas y \
      demás entes, organismos y entidades del sector público, cuando, al amparo de una ley, dicha \
      relación se regule por normas administrativas o estatutarias." }

/-- Workers' Statute, article 2.1 (2015): the special relationships of employment. -/
def special2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 (May 2017): the special relationships of employment. -/
def special2017 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 (2022): the special relationships of employment. -/
def special2022 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2022-03-31"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Organic Statute of the Public Prosecutor's Office, article 52: prosecutors' leave, by
regulation. -/
def prosecutors : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-52", version := "1982-02-02"
    language := "es"
    quote := "Los miembros del Ministerio Fiscal gozarán de los permisos y licencias, y del \
      régimen de recompensas, que reglamentariamente se establezcan, inspirados unos y otros en lo \
      dispuesto para Jueces y Magistrados por la Ley Orgánica del Poder Judicial." }

/-- Workers' Statute, twenty-second additional provision: the public administrations' employees take
the public staff's leave. -/
def labourStaff : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/disposicion-adicional-vigesimosegunda"
    version := "2019-03-08", language := "es"
    quote := "Resultarán de aplicación al personal laboral de las Administraciones públicas los \
      permisos de nacimiento, adopción, del progenitor diferente de la madre biológica y lactancia \
      regulados en el texto refundido de la Ley del Estatuto Básico del Empleado Público, aprobado \
      por Real Decreto Legislativo 5/2015, de 30 de octubre, no siendo de aplicación a este \
      personal, por tanto, las previsiones de la presente Ley sobre las suspensiones de los \
      contratos de trabajo que, en su caso, corresponderían por los mismos supuestos de hecho." }

/-- Organic Law of the Judiciary, article 503.1 (2012): the court staff's leave is the State
staff's. -/
def courtStaff2012 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientostres", version := "2012-12-29"
    language := "es"
    quote := "Por causas justificadas, los funcionarios tendrán derecho a iguales permisos y con \
      la misma extensión que los establecidos en la normativa vigente aplicable a los funcionarios \
      de la Administración General del Estado." }

/-- Organic Law of the Judiciary, article 503.1 (2018): the court staff's leave is the State
staff's. -/
def courtStaff2018 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientostres", version := "2018-12-30"
    language := "es"
    quote := "Por causas justificadas, los funcionarios tendrán derecho a iguales permisos y con \
      la misma extensión que los establecidos en la normativa vigente aplicable a los funcionarios \
      de la Administración General del Estado" }

/-- Organic Law of the Judiciary, article 503.1 (2025): the court staff's leave is the State
staff's. -/
def courtStaff2025 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientostres", version := "2025-01-23"
    language := "es"
    quote := "Por causas justificadas, las personas funcionarias tendrán derecho a iguales \
      permisos y con la misma extensión que los establecidos en la normativa vigente aplicable a \
      los funcionarios de la Administración del Estado" }

/-- Military Career Act, article 6.2: the State staff's rules on reconciling work and family apply
to the military. -/
def military : Cite :=
  { source := "ES", provision := "boe-a-2007-19880/articulo-6", version := "2008-01-01"
    language := "es"
    quote := "Las normas y criterios relativos a la igualdad, la prevención de la violencia de \
      género y la conciliación de la vida profesional, personal y familiar establecidos para el \
      personal al servicio de la Administración General del Estado serán aplicables a los \
      militares profesionales con las adaptaciones y desarrollos que sean necesarios." }

/-- Organic Law of the Judiciary, article 373.2 (2014): a judge's licence at a birth. -/
def judgeBirth2014 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2014-07-13", language := "es"
    quote := "También tendrán derecho a una licencia en caso de parto, adopción y acogimiento \
      tanto preadoptivo como permanente, cuya duración y condiciones se regularán por la \
      legislación general en esta materia. El Consejo General del Poder Judicial, mediante \
      reglamento, adaptará dicha normativa a las particularidades de la carrera judicial." }

/-- Organic Law of the Judiciary, article 373.6 (2014): fifteen days of paternity leave. -/
def judgeLeave2014 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2014-07-13", language := "es"
    quote := "Por el nacimiento, acogimiento o adopción de un hijo, el juez o magistrado tendrá \
      derecho a disfrutar de un permiso de paternidad de quince días, a partir de la fecha del \
      nacimiento, de la decisión administrativa o judicial de acogimiento o de la resolución \
      judicial por la que se constituya la adopción." }

/-- Organic Law of the Judiciary, article 375.3: a judge's other leave leaves the pay as it is. -/
def salary : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaycinco"
    version := "2012-12-29", language := "es"
    quote := "Las demás licencias y permisos no afectarán al régimen retributivo de quien los \
      disfrute, sin perjuicio de lo dispuesto en esta Ley." }

/-- Organic Law of the Judiciary, article 373.2 (2018): a judge's licence at a birth. -/
def judgeBirth2018 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2018-12-30", language := "es"
    quote := "También tendrán derecho a una licencia en caso de parto, guarda con fines de \
      adopción, acogimiento o adopción, cuya duración y condiciones se regularán por la \
      legislación general en esta materia. El Consejo General del Poder Judicial, mediante \
      reglamento, adaptará dicha normativa a las particularidades de la carrera judicial." }

/-- Organic Law of the Judiciary, article 373.6 (2018): four weeks of paternity leave. -/
def judgeLeave2018 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2018-12-30", language := "es"
    quote := "Por el nacimiento, guarda con fines de adopción, acogimiento o adopción, los jueces \
      y magistrados tendrán derecho a un permiso de paternidad de cuatro semanas de duración, a \
      disfrutar por el padre o el otro progenitor a partir de la fecha del nacimiento, de la \
      decisión administrativa de guarda con fines de adopción o acogimiento, o de la resolución \
      judicial por la que se constituya la adopción." }

/-- Organic Law of the Judiciary, article 373.7 (2018): at least the rights of the State's staff. -/
def judgeFloor : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2018-12-30", language := "es"
    quote := "Los jueces y magistrados dispondrán, al menos, de todos los derechos establecidos \
      para los miembros de la Administración General del Estado y que supongan una mejora en \
      materia de conciliación, permisos, licencias y cualquier otro derecho reconocido en dicho \
      ámbito." }

/-- The Act that set the benefit before the General Social Security Act of 2015. -/
def act1994 : Blocker :=
  .gap "the texto refundido de la Ley General de la Seguridad Social, aprobado por el Real \
    Decreto Legislativo 1/1994, de 20 de junio, which the Act of 2015 repealed and which set the \
    benefit during the leave before it; the text mirror does not hold it"

/-- Whether a child's disability gives the other parent twenty days, or more, in 2016. -/
def disabled2016 : Blocker :=
  .human twentyDays "o si uno de ellos es una persona con discapacidad"
    "Whether a child with a disability, as article 48.6 says, is a person with a disability in \
      the family, for whom the seventh transitional provision gives the other parent twenty days \
      in place of thirteen; and whether, at the birth of one child, the two days more of «o si \
      uno de ellos es una persona con discapacidad» add to them."

/-- The decree-law of 2019, whose own provisions the mirror does not hold. -/
def decree2019 : Blocker :=
  .gap "the Real Decreto-ley 6/2019, de 1 de marzo, de medidas urgentes para garantía de la \
    igualdad de trato y de oportunidades entre mujeres y hombres en el empleo y la ocupación, \
    whose own transitional and final provisions the text mirror does not hold: from 8 March 2019 \
    the General Social Security Act no longer has the paternity benefit, while article 48.7 of \
    the Statute gives the leave until 31 March 2019"

/-- The maximum contribution base of the year, which no text in the mirror gives. -/
def ceiling : Blocker :=
  .gap "the maximum contribution base of the year, which article 19.2 of the General Social \
    Security Act leaves to each year's Ley de Presupuestos Generales del Estado, none of which \
    the text mirror holds"

/-- How many children are born, before 1 April 2019: two weeks for each from the second. -/
def weeksMore : Blocker :=
  .fact "how many children are born: article 48.4 lengthens the leave by two weeks for each \
    child from the second"

/-- How many children are born, for the paternity leave: two days for each from the second. -/
def daysMore : Blocker :=
  .fact "how many children are born: article 48.7 lengthens the other parent's leave by two \
    days for each child from the second"

/-- How many children are born, from 1 April 2019: a week for each parent for each from the
second. -/
def weekMore : Blocker :=
  .fact "how many children are born: article 48.6 gives each parent one week more for each \
    child after the first"

/-- How many days the newborn stays in hospital. -/
def stay : Blocker :=
  .fact "how many days the newborn stays in hospital after the birth: where the stay is longer \
    than seven days, article 48.4 lengthens the leave by as many days as it lasts, up to \
    thirteen weeks more"

/-- Whether the week of article 48.6 adds to the other parent's eight weeks in 2019. -/
def totalEight : Blocker :=
  .human phaseEight "un periodo de suspensión total de ocho semanas"
    "Whether the week that article 48.6 gives each parent, for a disability or for each child \
      after the first, and the days a newborn spends in hospital, add to the other parent's \
      total of eight weeks under the thirteenth transitional provision, or fall within it."

/-- Whether the week of article 48.6 adds to the other parent's twelve weeks in 2020. -/
def totalTwelve : Blocker :=
  .human phaseTwelve "un periodo de suspensión total de doce semanas"
    "Whether the week that article 48.6 gives each parent, for a disability or for each child \
      after the first, and the days a newborn spends in hospital, add to the other parent's \
      total of twelve weeks under the thirteenth transitional provision, or fall within it."

/-- The regulation of a special relationship of employment, which the mirror does not hold. -/
def relationship : Blocker :=
  .gap "the regulation of the special relationship of employment, which article 2.1 of the \
    Workers' Statute lists and whose regulation article 2.2 makes respect the basic rights the \
    Constitution recognises: whether and how it gives a parent the leave of article 48 is for \
    it to say, and the text mirror holds none of the decrees that regulate those relationships"

/-- The rules on the leave of public staff, which the mirror does not hold. -/
def servant : Blocker :=
  .gap "the rules on the leave of the public staff whose relationship administrative or \
    statutory rules govern, which article 1.3 a) of the Workers' Statute leaves out of it, such \
    as the texto refundido de la Ley del Estatuto Básico del Empleado Público, whose leave at a \
    birth the twenty-second additional provision of the Statute applies, from 8 March 2019, to \
    the employees of the public administrations too; for prosecutors, \
    the regulation that article 52 of their Organic Statute names; and the rules for the staff \
    of the General State Administration, whose leave article 503 of the Organic Law of the \
    Judiciary gives the court staff, and which article 6.2 of the Ley 39/2007, de la carrera \
    militar, applies to the military with the adaptations needed: the text mirror holds none of \
    them"

/-- The rules on a judge's leave at a birth, which the mirror does not hold. -/
def judiciary : Blocker :=
  .gap "the rules on a judge's leave at a birth: article 373.2 of the Organic Law of the \
    Judiciary leaves its length and conditions to the general legislation, as a regulation of \
    the General Council of the Judiciary adapts it, and from 30 December 2018 article 373.7 \
    gives judges at least every right of the members of the General State Administration that \
    improves them; the text mirror holds neither that regulation nor those rules"

/-- The day the mother dies, until 31 March 2019. -/
def remains : Blocker :=
  .fact "the day the mother dies, and how much of her leave she had taken: article 48.4 lets \
    the other parent take the whole of her leave, counted from the birth, or the part of it \
    that remains"

/-- Whether the mother's sixteen weeks add to the other parent's own, in 2019 and 2020. -/
def phase : Blocker :=
  .human phaseDeath "la totalidad de 16 semanas de suspensión previstas para la madre biológica"
    "Whether the sixteen weeks of the mother's that the thirteenth transitional provision gives \
      the other parent when she dies take the place of the other parent's own weeks of the \
      phase-in or add to them, and whether they include the weeks she had taken."

/-- The day a parent dies, from 31 July 2025. -/
def survivor : Blocker :=
  .fact "the day a parent dies, and how much of their leave they had taken: article 48.4 lets \
    the other parent use the whole of it, or the part of it that remains"

/-- Where the law was searched for leave the parents may share from 1 January 2021, and for
what. -/
abbrev searches : List String :=
  ["text mirror, ES at 73bd99d, all 51 norms whose texts it holds, every provision and wording: \
    transferir, compartid, a opción de los interesados, permiso parental",
   "text mirror, ES at 73bd99d, boe-a-2015-11430, article 48 and the thirteenth transitional \
    provision, every wording, read in full"]

/-- Two weeks at full pay. -/
def week2 : Part :=
  { lasts := { count := 2, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Four weeks at full pay. -/
def week4 : Part :=
  { lasts := { count := 4, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Five weeks at full pay. -/
def week5 : Part :=
  { lasts := { count := 5, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Six weeks at full pay. -/
def week6 : Part :=
  { lasts := { count := 6, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Eight weeks at full pay. -/
def week8 : Part :=
  { lasts := { count := 8, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Ten weeks at full pay. -/
def week10 : Part :=
  { lasts := { count := 10, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twelve weeks at full pay. -/
def week12 : Part :=
  { lasts := { count := 12, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirteen weeks at full pay. -/
def week13 : Part :=
  { lasts := { count := 13, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Fourteen weeks at full pay. -/
def week14 : Part :=
  { lasts := { count := 14, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Fifteen weeks at full pay. -/
def week15 : Part :=
  { lasts := { count := 15, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Sixteen weeks at full pay. -/
def week16 : Part :=
  { lasts := { count := 16, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Seventeen weeks at full pay. -/
def week17 : Part :=
  { lasts := { count := 17, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Eighteen weeks at full pay. -/
def week18 : Part :=
  { lasts := { count := 18, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Nineteen weeks at full pay. -/
def week19 : Part :=
  { lasts := { count := 19, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty weeks at full pay. -/
def week20 : Part :=
  { lasts := { count := 20, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty-one weeks at full pay. -/
def week21 : Part :=
  { lasts := { count := 21, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twenty-two weeks at full pay. -/
def week22 : Part :=
  { lasts := { count := 22, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-two weeks at full pay. -/
def week32 : Part :=
  { lasts := { count := 32, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-four weeks at full pay. -/
def week34 : Part :=
  { lasts := { count := 34, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-six weeks at full pay. -/
def week36 : Part :=
  { lasts := { count := 36, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Thirty-eight weeks at full pay. -/
def week38 : Part :=
  { lasts := { count := 38, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Two days, as the text counts them, at full pay. -/
def day2 : Part :=
  { lasts := { count := 2, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Four days, as the text counts them, at full pay. -/
def day4 : Part :=
  { lasts := { count := 4, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Thirteen days, as the text counts them, at full pay. -/
def day13 : Part :=
  { lasts := { count := 13, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Fifteen days, as the text counts them, at full pay. -/
def day15 : Part :=
  { lasts := { count := 15, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- Twenty days, as the text counts them, at full pay. -/
def day20 : Part :=
  { lasts := { count := 20, unit := .unqualifiedDay }
    pay := .share { num := 100, den := 100 } none }

/-- The gap of a kind of employment other than an ordinary contract of the Statute. -/
def kind : Work → Blocker := fun w =>
  if w == .special then relationship else if w == .statutory then servant else judiciary

/-- Whether both parents are employees under an ordinary contract of the Statute. -/
def employees : Local → Bool := fun l => l.motherWork == .ordinary && l.otherWork == .ordinary

/-- Whether the birth is of one child, with no disability and no stay in hospital: none of the
classes that lengthen the leave. -/
def simple : Local → Bool := fun l => l.children < 2 && !l.disability && !l.hospital

/-- Whether the birth is simple and each parent's pay within the maximum contribution base: none
of the classes of the merged branches. -/
def usual : Local → Bool := fun l => simple l && !l.aboveCeiling

/-- A parent's own leave: `o` for an employee under an ordinary contract, and the gap of the
parent's kind of employment for any other. -/
def own : Work → Outcome (List Part) → Outcome (List Part) := fun w o =>
  if w == .ordinary then o else .undetermined [kind w]

/-- The leave the parents may share: `o` where both are employees under an ordinary contract, and
the gaps of their kinds of employment where either is not. -/
def pooled : Local → Outcome (List Part) → Outcome (List Part) := fun l o =>
  if employees l then o
  else if l.motherWork == .ordinary then .undetermined [kind l.otherWork]
  else if l.otherWork == .ordinary || l.otherWork == l.motherWork then
    .undetermined [kind l.motherWork]
  else .undetermined [kind l.motherWork, kind l.otherWork]

/-- Before 2 January 2016, a parent's own leave: as `own`, with the gap of the Act of 1994 beside
that of a kind of employment. -/
def early : Work → Outcome (List Part) → Outcome (List Part) := fun w o =>
  if w == .ordinary then o else .undetermined [kind w, act1994]

/-- Before 2 January 2016, the leave the parents may share: as `pooled`, with the gap of the Act
of 1994. -/
def earlyPooled : Local → Outcome (List Part) → Outcome (List Part) := fun l o =>
  if employees l then o
  else if l.motherWork == .ordinary then .undetermined [kind l.otherWork, act1994]
  else if l.otherWork == .ordinary || l.otherWork == l.motherWork then
    .undetermined [kind l.motherWork, act1994]
  else .undetermined [kind l.motherWork, kind l.otherWork, act1994]

/-- A judge's leave as the other parent, from 13 November 2015 to 29 December 2018: the fifteen
days of article 373.6 of the Organic Law of the Judiciary, with the pay that article 375.3 leaves
as it is; on the mother's death, the rules on a judge's leave. -/
def paternal : Local → Outcome (List Part) := fun l =>
  if l.parents == .motherDies then .undetermined [judiciary]
  else .determined [day15] [judgeLeave2014, salary]

/-- The answer from 13 November 2015 to 1 January 2016 at a birth of one child with no disability
and no stay in hospital, for each kind of employment and on the mother's death: each field waits for
the Act of 1994, and that of a parent of another kind of employment for the rules of that kind too,
save a judge's fifteen days. -/
def answer2015 : Local → Answer := fun l =>
  { mother :=
      early l.motherWork
        (if l.parents == .motherDies then .undetermined [remains, act1994]
         else .undetermined [act1994])
    otherParent :=
      if l.otherWork == .judge then paternal l
      else
        early l.otherWork
          (if l.parents == .motherDies then .undetermined [remains, act1994]
           else .undetermined [act1994])
    shared :=
      earlyPooled l
        (if l.parents == .motherDies then .undetermined [remains, act1994]
         else .undetermined [act1994]) }

/-- Twins, from 13 November 2015 to 1 January 2016. -/
def twinsIn2015 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary] }

/-- Triplets, from 13 November 2015 to 1 January 2016. -/
def tripletsIn2015 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary] }

/-- Four children or more, from 13 November 2015 to 1 January 2016. -/
def moreIn2015 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary] }

/-- A child with a disability, from 13 November 2015 to 1 January 2016. -/
def disabilityIn2015 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, disability2015]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, disability2015] }

/-- A newborn in hospital for more than seven days, from 13 November 2015 to 1 January 2016. -/
def hospitalIn2015 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, hospital2015]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, hospital2015] }

/-- A mother employed under a special relationship of employment, from 13 November 2015 to 1 January
2016. -/
def specialMotherIn2015 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, special2015]
    applies := fun _ l => simple l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, special2015] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 13 November 2015 to 1
January 2016. -/
def staffMotherIn2015 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military]
    applies := fun _ l => simple l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, staff2015, prosecutors, courtStaff2012, military] }

/-- A mother who is a judge or a magistrate, from 13 November 2015 to 1 January 2016. -/
def judgeMotherIn2015 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, judgeBirth2014]
    applies := fun _ l => simple l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, judgeBirth2014] }

/-- Another parent employed under a special relationship of employment, from 13 November 2015 to 1
January 2016. -/
def specialOtherIn2015 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, special2015]
    applies := fun _ l => simple l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, special2015] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 13 November 2015
to 1 January 2016. -/
def staffOtherIn2015 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military]
    applies := fun _ l => simple l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, staff2015, prosecutors, courtStaff2012, military] }

/-- Another parent who is a judge or a magistrate, from 13 November 2015 to 1 January 2016. -/
def judgeOtherIn2015 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => simple l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary] }

/-- The mother's death, from 13 November 2015 to 1 January 2016. -/
def motherDeathIn2015 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => simple l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary] }

/-- A large family, from 13 November 2015 to 1 January 2016. -/
def largeIn2015 : Exception Local Answer :=
  { name := "large-family"
    summary := "Two employees, a family that is large or becomes large with the birth, and the \
      mother does not die."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, twentyDays]
    applies := fun _ l => simple l && employees l && l.parents != .motherDies && l.largeFamily
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, twentyDays] }

/-- A family member with a disability, from 13 November 2015 to 1 January 2016. -/
def memberIn2015 : Exception Local Answer :=
  { name := "family-member-with-disability"
    summary := "Two employees, a family that is not large and has a member with a disability other \
      than the child born, and the mother does not die."
    basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015,
              judgeLeave2014, salary, twentyDays]
    applies := fun _ l =>
      simple l && employees l && l.parents != .motherDies && !l.largeFamily && l.disabledMember
    outcome := fun _ l =>
      .determined (answer2015 l)
        [birth2015, paternity2015, thirteenDays, entry2016, entry2017, death2015, judgeLeave2014,
         salary, twentyDays] }

/-- From 13 November 2015, the Statute's first day in the mirror, to 1 January 2016: the pay waits
for the Act of 1994. The Ley 9/2009 is not in force on any of these days, so the other parent's
leave is the thirteen days of the seventh transitional provision, whose pay waits too. A judge as
the other parent has the fifteen days of article 373.6 of the Organic Law of the Judiciary. -/
def before2016 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 11, day := 13 },
                 stop := some { year := 2016, month := 1, day := 1 } }
    general :=
      { name := "before-the-act"
        summary := "Any birth, before the General Social Security Act of 2015."
        basis := [birth2015, paternity2015, thirteenDays, entry2016, entry2017]
        outcome := fun _ _ =>
          .determined
            { mother := .undetermined [act1994]
              otherParent := .undetermined [act1994]
              shared := .undetermined [act1994] }
            [birth2015, paternity2015, thirteenDays, entry2016, entry2017] }
    exceptions := [twinsIn2015, tripletsIn2015, moreIn2015, disabilityIn2015, hospitalIn2015,
                   specialMotherIn2015, staffMotherIn2015, judgeMotherIn2015, specialOtherIn2015,
                   staffOtherIn2015, judgeOtherIn2015, motherDeathIn2015, largeIn2015,
                   memberIn2015] }

/-- The answer from 2 January 2016 to 31 December 2016 at a birth of one child with no disability
and no stay in hospital, and pay within the maximum contribution base, for each kind of employment
and on the mother's death. -/
def answer2016 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week6] [birth2015, pay2016])
    otherParent :=
      if l.otherWork == .judge then paternal l
      else
        own l.otherWork
          (if l.parents == .motherDies then .undetermined [remains]
           else if l.largeFamily || l.disabledMember then
             .determined [day20] [twentyDays, exclusive2015, entry2017, paternityPay2016, pay2016]
           else
             .determined [day13]
               [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week10] [birth2015, cession2015, pay2016]) }

/-- Twins, from 2 January 2016 to 31 December 2016. -/
def twinsIn2016 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays, exclusive2015, entry2017,
              paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else if l.largeFamily || l.disabledMember then
                   .determined [day20, day2]
                     [twentyDays, exclusive2015, entry2017, paternityPay2016, pay2016]
                 else
                   .determined [day13, day2]
                     [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2015, cession2015, pay2016]) }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays, exclusive2015, entry2017,
         paternityPay2016, death2015, judgeLeave2014, salary] }

/-- Triplets, from 2 January 2016 to 31 December 2016. -/
def tripletsIn2016 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays, exclusive2015, entry2017,
              paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else if l.largeFamily || l.disabledMember then
                   .determined [day20, day4]
                     [twentyDays, exclusive2015, entry2017, paternityPay2016, pay2016]
                 else
                   .determined [day13, day4]
                     [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week14] [birth2015, cession2015, pay2016]) }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays, exclusive2015, entry2017,
         paternityPay2016, death2015, judgeLeave2014, salary] }

/-- Four children or more, from 2 January 2016 to 31 December 2016. -/
def moreIn2016 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays, death2015, judgeLeave2014,
              salary]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, daysMore]
                 else .undetermined [daysMore])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, weeksMore]
               else .undetermined [weeksMore]) }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays, death2015, judgeLeave2014,
         salary] }

/-- A child with a disability, from 2 January 2016 to 31 December 2016. -/
def disabilityIn2016 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2015, cession2015, pay2016, disability2015, thirteenDays, twentyDays, death2015,
              judgeLeave2014, salary]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, disabled2016]
                 else .undetermined [disabled2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2015, cession2015, pay2016, disability2015]) }
        [birth2015, cession2015, pay2016, disability2015, thirteenDays, twentyDays, death2015,
         judgeLeave2014, salary] }

/-- A newborn in hospital for more than seven days, from 2 January 2016 to 31 December 2016. -/
def hospitalIn2016 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2015, cession2015, pay2016, hospital2015, thirteenDays, twentyDays,
              exclusive2015, entry2017, paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else if l.largeFamily || l.disabledMember then
                   .determined [day20]
                     [twentyDays, exclusive2015, entry2017, paternityPay2016, pay2016]
                 else
                   .determined [day13]
                     [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, stay]
               else .undetermined [stay]) }
        [birth2015, cession2015, pay2016, hospital2015, thirteenDays, twentyDays, exclusive2015,
         entry2017, paternityPay2016, death2015, judgeLeave2014, salary] }

/-- A parent whose pay exceeds the maximum contribution base, from 2 January 2016 to 31 December
2016. -/
def capIn2016 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, ceiling]
                 else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2016, paternityPay2016, death2015, judgeLeave2014, salary] }

/-- A mother employed under a special relationship of employment, from 2 January 2016 to 31 December
2016. -/
def specialMotherIn2016 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 2 January 2016 to 31
December 2016. -/
def staffMotherIn2016 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015,
              prosecutors, courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015,
         prosecutors, courtStaff2012, military] }

/-- A mother who is a judge or a magistrate, from 2 January 2016 to 31 December 2016. -/
def judgeMotherIn2016 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary,
              judgeBirth2014]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, judgeBirth2014] }

/-- Another parent employed under a special relationship of employment, from 2 January 2016 to 31
December 2016. -/
def specialOtherIn2016 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 2 January 2016 to
31 December 2016. -/
def staffOtherIn2016 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015,
              prosecutors, courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015,
         prosecutors, courtStaff2012, military] }

/-- Another parent who is a judge or a magistrate, from 2 January 2016 to 31 December 2016. -/
def judgeOtherIn2016 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- The mother's death, from 2 January 2016 to 31 December 2016. -/
def motherDeathIn2016 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- A large family, from 2 January 2016 to 31 December 2016. -/
def largeIn2016 : Exception Local Answer :=
  { name := "large-family"
    summary := "Two employees, a family that is large or becomes large with the birth, and the \
      mother does not die."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => usual l && employees l && l.parents != .motherDies && l.largeFamily
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- A family member with a disability, from 2 January 2016 to 31 December 2016. -/
def memberIn2016 : Exception Local Answer :=
  { name := "family-member-with-disability"
    summary := "Two employees, a family that is not large and has a member with a disability other \
      than the child born, and the mother does not die."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
              entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l =>
      usual l && employees l && l.parents != .motherDies && !l.largeFamily && l.disabledMember
    outcome := fun _ l =>
      .determined (answer2016 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
         entry2017, paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- From 2 January 2016, the first day of the General Social Security Act of 2015 in the mirror,
to 31 December 2016: the Ley 9/2009 is not yet in force, so the other parent has the thirteen days
of the seventh transitional provision, or its twenty in a large family or one with a member with a
disability. -/
def from2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 1, day := 2 },
                 stop := some { year := 2016, month := 12, day := 31 } }
    general :=
      { name := "thirteen-days"
        summary := "Any birth to two employees, before the Ley 9/2009 came into force."
        basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
          entry2017, paternityPay2016, pay2016]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2015, pay2016]
              otherParent :=
                .determined
                  [{ lasts := { count := 13, unit := .unqualifiedDay }
                     pay := .share { num := 100, den := 100 } none }]
                  [thirteenDays, exclusive2015, entry2017, paternityPay2016, pay2016]
              shared :=
                .determined
                  [{ lasts := { count := 10, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2015, cession2015, pay2016] }
            [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, twentyDays,
             entry2017, paternityPay2016, pay2016] }
    exceptions := [twinsIn2016, tripletsIn2016, moreIn2016, disabilityIn2016, hospitalIn2016,
                   capIn2016, specialMotherIn2016, staffMotherIn2016, judgeMotherIn2016,
                   specialOtherIn2016, staffOtherIn2016, judgeOtherIn2016, motherDeathIn2016,
                   largeIn2016, memberIn2016] }

/-- The answer from 1 January 2017 to 4 July 2018 at a birth of one child with no disability and no
stay in hospital, and pay within the maximum contribution base, for each kind of employment and on
the mother's death. -/
def answer2017 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week6] [birth2015, pay2016])
    otherParent :=
      if l.otherWork == .judge then paternal l
      else
        own l.otherWork
          (if l.parents == .motherDies then .undetermined [remains]
           else
             .determined [week4]
               [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week10] [birth2015, cession2015, pay2016]) }

/-- Twins, from 1 January 2017 to 4 July 2018. -/
def twinsIn2017 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
              paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week4, day2]
                     [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2015, cession2015, pay2016]) }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, death2015, judgeLeave2014, salary] }

/-- Triplets, from 1 January 2017 to 4 July 2018. -/
def tripletsIn2017 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
              paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week4, day4]
                     [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week14] [birth2015, cession2015, pay2016]) }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, death2015, judgeLeave2014, salary] }

/-- Four children or more, from 1 January 2017 to 4 July 2018. -/
def moreIn2017 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
              paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, daysMore]
                 else .undetermined [daysMore])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, weeksMore]
               else .undetermined [weeksMore]) }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, death2015, judgeLeave2014, salary] }

/-- A child with a disability, from 1 January 2017 to 4 July 2018. -/
def disabilityIn2017 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
              paternityPay2016, disability2015, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week4]
                     [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2015, cession2015, pay2016, disability2015]) }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, disability2015, death2015, judgeLeave2014, salary] }

/-- A newborn in hospital for more than seven days, from 1 January 2017 to 4 July 2018. -/
def hospitalIn2017 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
              paternityPay2016, hospital2015, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2015, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week4]
                     [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, stay]
               else .undetermined [stay]) }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, hospital2015, death2015, judgeLeave2014, salary] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2017 to 4 July 2018. -/
def capIn2017 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, ceiling]
                 else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2016, paternityPay2016, death2015, judgeLeave2014, salary] }

/-- A mother employed under a special relationship of employment, from 1 January 2017 to 4 July
2018. -/
def specialMotherIn2017 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 1 January 2017 to 4 July
2018. -/
def staffMotherIn2017 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015, prosecutors,
              courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015, prosecutors,
         courtStaff2012, military] }

/-- A mother who is a judge or a magistrate, from 1 January 2017 to 4 July 2018. -/
def judgeMotherIn2017 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary, judgeBirth2014]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary, judgeBirth2014] }

/-- Another parent employed under a special relationship of employment, from 1 January 2017 to 4
July 2018. -/
def specialOtherIn2017 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary, special2015] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 1 January 2017 to
4 July 2018. -/
def staffOtherIn2017 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015, prosecutors,
              courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary, staff2015, prosecutors,
         courtStaff2012, military] }

/-- Another parent who is a judge or a magistrate, from 1 January 2017 to 4 July 2018. -/
def judgeOtherIn2017 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- The mother's death, from 1 January 2017 to 4 July 2018. -/
def motherDeathIn2017 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
              paternityPay2016, pay2016, death2015, judgeLeave2014, salary]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answer2017 l)
        [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
         paternityPay2016, pay2016, death2015, judgeLeave2014, salary] }

/-- From 1 January 2017, the day the second final provision of the Ley 9/2009 brings that law
into force, to 4 July 2018: four weeks of paternity leave, as article 48.7 says. -/
def from2017 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 1, day := 1 },
                 stop := some { year := 2018, month := 7, day := 4 } }
    general :=
      { name := "four-weeks"
        summary := "Any birth to two employees, from the day the Ley 9/2009 came into force."
        basis := [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
          paternityPay2016, pay2016]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2015, pay2016]
              otherParent :=
                .determined
                  [{ lasts := { count := 4, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016]
              shared :=
                .determined
                  [{ lasts := { count := 10, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2015, cession2015, pay2016] }
            [birth2015, cession2015, paternity2015, exclusive2015, thirteenDays, entry2017,
             paternityPay2016, pay2016] }
    exceptions := [twinsIn2017, tripletsIn2017, moreIn2017, disabilityIn2017, hospitalIn2017,
                   capIn2017, specialMotherIn2017, staffMotherIn2017, judgeMotherIn2017,
                   specialOtherIn2017, staffOtherIn2017, judgeOtherIn2017, motherDeathIn2017] }

/-- The answer from 5 July 2018 to 29 December 2018 at a birth of one child with no disability and
no stay in hospital, and pay within the maximum contribution base, for each kind of employment and
on the mother's death. -/
def answer2018 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week6] [birth2018, pay2016])
    otherParent :=
      if l.otherWork == .judge then paternal l
      else
        own l.otherWork
          (if l.parents == .motherDies then .undetermined [remains]
           else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week10] [birth2018, cession2018, pay2016]) }

/-- Twins, from 5 July 2018 to 29 December 2018. -/
def twinsIn2018 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018, judgeLeave2014, salary]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week5, day2]
                     [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2016]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018, judgeLeave2014, salary] }

/-- Triplets, from 5 July 2018 to 29 December 2018. -/
def tripletsIn2018 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018, judgeLeave2014, salary]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else
                   .determined [week5, day4]
                     [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week14] [birth2018, cession2018, pay2016]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018, judgeLeave2014, salary] }

/-- Four children or more, from 5 July 2018 to 29 December 2018. -/
def moreIn2018 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018, judgeLeave2014, salary]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, daysMore]
                 else .undetermined [daysMore])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, weeksMore]
               else .undetermined [weeksMore]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018, judgeLeave2014, salary] }

/-- A child with a disability, from 5 July 2018 to 29 December 2018. -/
def disabilityIn2018 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              disability2018, death2018, judgeLeave2014, salary]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2016, disability2018]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         disability2018, death2018, judgeLeave2014, salary] }

/-- A newborn in hospital for more than seven days, from 5 July 2018 to 29 December 2018. -/
def hospitalIn2018 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              hospital2018, death2018, judgeLeave2014, salary]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains]
                 else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, stay]
               else .undetermined [stay]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         hospital2018, death2018, judgeLeave2014, salary] }

/-- A parent whose pay exceeds the maximum contribution base, from 5 July 2018 to 29 December 2018.
-/
def capIn2018 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2018, death2018, judgeLeave2014, salary]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            if l.otherWork == .judge then paternal l
            else
              own l.otherWork
                (if l.parents == .motherDies then .undetermined [remains, ceiling]
                 else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2016, paternityPay2018, death2018, judgeLeave2014, salary] }

/-- A mother employed under a special relationship of employment, from 5 July 2018 to 29 December
2018. -/
def specialMotherIn2018 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary, special2017]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary, special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 5 July 2018 to 29
December 2018. -/
def staffMotherIn2018 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military] }

/-- A mother who is a judge or a magistrate, from 5 July 2018 to 29 December 2018. -/
def judgeMotherIn2018 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary, judgeBirth2014]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary, judgeBirth2014] }

/-- Another parent employed under a special relationship of employment, from 5 July 2018 to 29
December 2018. -/
def specialOtherIn2018 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary, special2017]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary, special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 5 July 2018 to 29
December 2018. -/
def staffOtherIn2018 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary, staff2015, prosecutors, courtStaff2012, military] }

/-- Another parent who is a judge or a magistrate, from 5 July 2018 to 29 December 2018. -/
def judgeOtherIn2018 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary] }

/-- The mother's death, from 5 July 2018 to 29 December 2018. -/
def motherDeathIn2018 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2014, salary]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answer2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2014, salary] }

/-- From 5 July 2018 to 29 December 2018: five weeks of paternity leave, and a judge's fifteen
days. -/
def from2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 7, day := 5 },
                 stop := some { year := 2018, month := 12, day := 29 } }
    general :=
      { name := "five-weeks"
        summary := "Any birth to two employees."
        basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, pay2016]
              otherParent :=
                .determined
                  [{ lasts := { count := 5, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [paternity2018, exclusive2018, paternityPay2018, pay2016]
              shared :=
                .determined
                  [{ lasts := { count := 10, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, cession2018, pay2016] }
            [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016] }
    exceptions := [twinsIn2018, tripletsIn2018, moreIn2018, disabilityIn2018, hospitalIn2018,
                   capIn2018, specialMotherIn2018, staffMotherIn2018, judgeMotherIn2018,
                   specialOtherIn2018, staffOtherIn2018, judgeOtherIn2018, motherDeathIn2018] }

/-- The answer from 30 December 2018 to 7 March 2019 at a birth of one child with no disability and
no stay in hospital, and pay within the maximum contribution base, for each kind of employment and
on the mother's death. -/
def answerDecember2018 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week6] [birth2018, pay2016])
    otherParent :=
      own l.otherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week10] [birth2018, cession2018, pay2016]) }

/-- Twins, from 30 December 2018 to 7 March 2019. -/
def twinsInDecember2018 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else
                 .determined [week5, day2]
                   [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2016]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018] }

/-- Triplets, from 30 December 2018 to 7 March 2019. -/
def tripletsInDecember2018 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else
                 .determined [week5, day4]
                   [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week14] [birth2018, cession2018, pay2016]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018] }

/-- Four children or more, from 30 December 2018 to 7 March 2019. -/
def moreInDecember2018 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              death2018]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, daysMore]
               else .undetermined [daysMore])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, weeksMore]
               else .undetermined [weeksMore]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         death2018] }

/-- A child with a disability, from 30 December 2018 to 7 March 2019. -/
def disabilityInDecember2018 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              disability2018, death2018]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2016, disability2018]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         disability2018, death2018] }

/-- A newborn in hospital for more than seven days, from 30 December 2018 to 7 March 2019. -/
def hospitalInDecember2018 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
              hospital2018, death2018]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2016])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week5] [paternity2018, exclusive2018, paternityPay2018, pay2016])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, stay]
               else .undetermined [stay]) }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         hospital2018, death2018] }

/-- A parent whose pay exceeds the maximum contribution base, from 30 December 2018 to 7 March 2019.
-/
def capInDecember2018 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2018, death2018]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2016, paternityPay2018, death2018] }

/-- A mother employed under a special relationship of employment, from 30 December 2018 to 7 March
2019. -/
def specialMotherInDecember2018 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, special2017]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 30 December 2018 to 7
March 2019. -/
def staffMotherInDecember2018 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, staff2015, prosecutors, courtStaff2018, military]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, staff2015, prosecutors, courtStaff2018, military] }

/-- A mother who is a judge or a magistrate, from 30 December 2018 to 7 March 2019. -/
def judgeMotherInDecember2018 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeBirth2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 30 December 2018 to 7
March 2019. -/
def specialOtherInDecember2018 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, special2017]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 30 December 2018
to 7 March 2019. -/
def staffOtherInDecember2018 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, staff2015, prosecutors, courtStaff2018, military]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, staff2015, prosecutors, courtStaff2018, military] }

/-- Another parent who is a judge or a magistrate, from 30 December 2018 to 7 March 2019. -/
def judgeOtherInDecember2018 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018, judgeLeave2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018, judgeLeave2018, judgeFloor] }

/-- The mother's death, from 30 December 2018 to 7 March 2019. -/
def motherDeathInDecember2018 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
              death2018]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answerDecember2018 l)
        [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016,
         death2018] }

/-- From 30 December 2018, when article 373 of the Organic Law of the Judiciary takes new words,
to 7 March 2019: five weeks of paternity leave, and a judge's leave left to rules the mirror does
not hold. -/
def fromDecember2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 12, day := 30 },
                 stop := some { year := 2019, month := 3, day := 7 } }
    general :=
      { name := "five-weeks"
        summary := "Any birth to two employees."
        basis := [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, pay2016]
              otherParent :=
                .determined
                  [{ lasts := { count := 5, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [paternity2018, exclusive2018, paternityPay2018, pay2016]
              shared :=
                .determined
                  [{ lasts := { count := 10, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, cession2018, pay2016] }
            [birth2018, cession2018, paternity2018, exclusive2018, paternityPay2018, pay2016] }
    exceptions := [twinsInDecember2018, tripletsInDecember2018, moreInDecember2018,
                   disabilityInDecember2018, hospitalInDecember2018, capInDecember2018,
                   specialMotherInDecember2018, staffMotherInDecember2018,
                   judgeMotherInDecember2018, specialOtherInDecember2018,
                   staffOtherInDecember2018, judgeOtherInDecember2018, motherDeathInDecember2018] }

/-- The answer from 8 March 2019 to 31 March 2019 at a birth of one child with no disability and no
stay in hospital, and pay within the maximum contribution base, for each kind of employment and on
the mother's death. -/
def answerMarch2019 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week6] [birth2018, pay2019])
    otherParent :=
      own l.otherWork
        (if l.parents == .motherDies then .undetermined [remains, decree2019]
         else .undetermined [decree2019])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [remains]
         else .determined [week10] [birth2018, cession2018, pay2019]) }

/-- Twins, from 8 March 2019 to 31 March 2019. -/
def twinsInMarch2019 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2018, cession2018, pay2019, death2018]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019]
               else .undetermined [decree2019])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2019]) }
        [birth2018, cession2018, pay2019, death2018] }

/-- Triplets, from 8 March 2019 to 31 March 2019. -/
def tripletsInMarch2019 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2018, cession2018, pay2019, death2018]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019]
               else .undetermined [decree2019])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week14] [birth2018, cession2018, pay2019]) }
        [birth2018, cession2018, pay2019, death2018] }

/-- Four children or more, from 8 March 2019 to 31 March 2019. -/
def moreInMarch2019 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2018, cession2018, pay2019, death2018]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019, daysMore]
               else .undetermined [decree2019, daysMore])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, weeksMore]
               else .undetermined [weeksMore]) }
        [birth2018, cession2018, pay2019, death2018] }

/-- A child with a disability, from 8 March 2019 to 31 March 2019. -/
def disabilityInMarch2019 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2018, cession2018, pay2019, disability2018, death2018]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019]
               else .undetermined [decree2019])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week12] [birth2018, cession2018, pay2019, disability2018]) }
        [birth2018, cession2018, pay2019, disability2018, death2018] }

/-- A newborn in hospital for more than seven days, from 8 March 2019 to 31 March 2019. -/
def hospitalInMarch2019 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2018, cession2018, pay2019, hospital2018, death2018]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains]
               else .determined [week6] [birth2018, pay2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019]
               else .undetermined [decree2019])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, stay]
               else .undetermined [stay]) }
        [birth2018, cession2018, pay2019, hospital2018, death2018] }

/-- A parent whose pay exceeds the maximum contribution base, from 8 March 2019 to 31 March 2019. -/
def capInMarch2019 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019, death2018]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [remains, decree2019, ceiling]
               else .undetermined [decree2019, ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [remains, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2019, death2018] }

/-- A mother employed under a special relationship of employment, from 8 March 2019 to 31 March
2019. -/
def specialMotherInMarch2019 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, special2017]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 8 March 2019 to 31 March
2019. -/
def staffMotherInMarch2019 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, staff2015, prosecutors,
         courtStaff2018, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 8 March 2019 to 31 March 2019. -/
def judgeMotherInMarch2019 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, judgeBirth2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 8 March 2019 to 31
March 2019. -/
def specialOtherInMarch2019 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, special2017]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 8 March 2019 to 31
March 2019. -/
def staffOtherInMarch2019 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, staff2015, prosecutors,
         courtStaff2018, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 8 March 2019 to 31 March 2019. -/
def judgeOtherInMarch2019 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018, judgeLeave2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018, judgeLeave2018, judgeFloor] }

/-- The mother's death, from 8 March 2019 to 31 March 2019. -/
def motherDeathInMarch2019 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [birth2018, cession2018, paternity2018, pay2019, death2018]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answerMarch2019 l)
        [birth2018, cession2018, paternity2018, pay2019, death2018] }

/-- From 8 March 2019, when the General Social Security Act's paternity benefit ends. -/
def fromMarch2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 3, day := 8 },
                 stop := some { year := 2019, month := 3, day := 31 } }
    general :=
      { name := "march-2019"
        summary := "Any birth to two employees."
        basis := [birth2018, cession2018, paternity2018, pay2019]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 6, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, pay2019]
              otherParent := .undetermined [decree2019]
              shared :=
                .determined
                  [{ lasts := { count := 10, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [birth2018, cession2018, pay2019] }
            [birth2018, cession2018, paternity2018, pay2019] }
    exceptions := [twinsInMarch2019, tripletsInMarch2019, moreInMarch2019, disabilityInMarch2019,
                   hospitalInMarch2019, capInMarch2019, specialMotherInMarch2019,
                   staffMotherInMarch2019, judgeMotherInMarch2019, specialOtherInMarch2019,
                   staffOtherInMarch2019, judgeOtherInMarch2019, motherDeathInMarch2019] }

/-- The answer from 1 April 2019 to 31 December 2019 at a birth of one child with no disability and
no stay in hospital, and pay within the maximum contribution base, for each kind of employment and
on the mother's death. -/
def answerApril2019 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week12] [mother2019, phaseMother, cedeFour, pay2019])
    otherParent :=
      own l.otherWork
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week8] [phaseEight, pay2019])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week4] [cedeFour, pay2019]) }

/-- Twins, from 1 April 2019 to 31 December 2019. -/
def twinsInApril2019 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week13] [mother2019, phaseMother, cedeFour, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalEight]
               else .undetermined [totalEight])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week4] [cedeFour, pay2019]) }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath] }

/-- Triplets, from 1 April 2019 to 31 December 2019. -/
def tripletsInApril2019 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week14] [mother2019, phaseMother, cedeFour, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalEight]
               else .undetermined [totalEight])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week4] [cedeFour, pay2019]) }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath] }

/-- Four children or more, from 1 April 2019 to 31 December 2019. -/
def moreInApril2019 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, weekMore]
               else .undetermined [weekMore])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, weekMore, totalEight]
               else .undetermined [weekMore, totalEight])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week4] [cedeFour, pay2019]) }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath] }

/-- A child with a disability, from 1 April 2019 to 31 December 2019. -/
def disabilityInApril2019 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week13] [mother2019, phaseMother, cedeFour, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalEight]
               else .undetermined [totalEight])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week4] [cedeFour, pay2019]) }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight, phaseDeath] }

/-- A newborn in hospital for more than seven days, from 1 April 2019 to 31 December 2019. -/
def hospitalInApril2019 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseMother, cedeFour, pay2019, hospital2019, phaseEight, phaseDeath]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, stay]
               else .undetermined [stay])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, stay, totalEight]
               else .undetermined [stay, totalEight])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week4] [cedeFour, pay2019]) }
        [mother2019, phaseMother, cedeFour, pay2019, hospital2019, phaseEight, phaseDeath] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 April 2019 to 31 December 2019.
-/
def capInApril2019 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019, phaseDeath]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2019, phaseDeath] }

/-- A mother employed under a special relationship of employment, from 1 April 2019 to 31 December
2019. -/
def specialMotherInApril2019 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              special2017]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
         special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 1 April 2019 to 31
December 2019. -/
def staffMotherInApril2019 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              staff2015, prosecutors, courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath, staff2015,
         prosecutors, courtStaff2018, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 1 April 2019 to 31 December 2019. -/
def judgeMotherInApril2019 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              judgeBirth2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
         judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 1 April 2019 to 31
December 2019. -/
def specialOtherInApril2019 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              special2017]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
         special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 1 April 2019 to 31
December 2019. -/
def staffOtherInApril2019 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              staff2015, prosecutors, courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath, staff2015,
         prosecutors, courtStaff2018, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 1 April 2019 to 31 December 2019. -/
def judgeOtherInApril2019 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
              judgeLeave2018, judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath,
         judgeLeave2018, judgeFloor] }

/-- The mother's death, from 1 April 2019 to 31 December 2019. -/
def motherDeathInApril2019 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answerApril2019 l)
        [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019, phaseDeath] }

/-- From 1 April 2019: the other parent's eight weeks. -/
def fromApril2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 4, day := 1 },
                 stop := some { year := 2019, month := 12, day := 31 } }
    general :=
      { name := "eight-weeks"
        summary := "Any birth to two employees."
        basis := [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [mother2019, phaseMother, cedeFour, pay2019]
              otherParent :=
                .determined
                  [{ lasts := { count := 8, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [phaseEight, pay2019]
              shared :=
                .determined
                  [{ lasts := { count := 4, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [cedeFour, pay2019] }
            [mother2019, other2019, phaseMother, phaseEight, cedeFour, pay2019] }
    exceptions := [twinsInApril2019, tripletsInApril2019, moreInApril2019, disabilityInApril2019,
                   hospitalInApril2019, capInApril2019, specialMotherInApril2019,
                   staffMotherInApril2019, judgeMotherInApril2019, specialOtherInApril2019,
                   staffOtherInApril2019, judgeOtherInApril2019, motherDeathInApril2019] }

/-- The answer from 1 January 2020 to 31 December 2020 at a birth of one child with no disability
and no stay in hospital, and pay within the maximum contribution base, for each kind of employment
and on the mother's death. -/
def answer2020 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week14] [mother2019, phaseMother, phaseTwelve, pay2019])
    otherParent :=
      own l.otherWork
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week12] [phaseTwelve, pay2019])
    shared :=
      pooled l
        (if l.parents == .motherDies then .undetermined [phase]
         else .determined [week2] [phaseTwelve, pay2019]) }

/-- Twins, from 1 January 2020 to 31 December 2020. -/
def twinsIn2020 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath]
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week15]
                   [mother2019, phaseMother, phaseTwelve, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalTwelve]
               else .undetermined [totalTwelve])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week2] [phaseTwelve, pay2019]) }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath] }

/-- Triplets, from 1 January 2020 to 31 December 2020. -/
def tripletsIn2020 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath]
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week16]
                   [mother2019, phaseMother, phaseTwelve, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalTwelve]
               else .undetermined [totalTwelve])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week2] [phaseTwelve, pay2019]) }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath] }

/-- Four children or more, from 1 January 2020 to 31 December 2020. -/
def moreIn2020 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath]
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, weekMore]
               else .undetermined [weekMore])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, weekMore, totalTwelve]
               else .undetermined [weekMore, totalTwelve])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week2] [phaseTwelve, pay2019]) }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath] }

/-- A child with a disability, from 1 January 2020 to 31 December 2020. -/
def disabilityIn2020 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath]
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase]
               else
                 .determined [week15]
                   [mother2019, phaseMother, phaseTwelve, pay2019, extension2019])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, totalTwelve]
               else .undetermined [totalTwelve])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week2] [phaseTwelve, pay2019]) }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019, phaseDeath] }

/-- A newborn in hospital for more than seven days, from 1 January 2020 to 31 December 2020. -/
def hospitalIn2020 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, hospital2019, phaseDeath]
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, stay]
               else .undetermined [stay])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, stay, totalTwelve]
               else .undetermined [stay, totalTwelve])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase]
               else .determined [week2] [phaseTwelve, pay2019]) }
        [mother2019, phaseMother, phaseTwelve, pay2019, hospital2019, phaseDeath] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2020 to 31 December
2020. -/
def capIn2020 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019, phaseDeath]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling])
          otherParent :=
            own l.otherWork
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling])
          shared :=
            pooled l
              (if l.parents == .motherDies then .undetermined [phase, ceiling]
               else .undetermined [ceiling]) }
        [ceiling2016, pay2019, phaseDeath] }

/-- A mother employed under a special relationship of employment, from 1 January 2020 to 31 December
2020. -/
def specialMotherIn2020 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, special2017]
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 1 January 2020 to 31
December 2020. -/
def staffMotherIn2020 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, staff2015,
              prosecutors, courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, staff2015,
         prosecutors, courtStaff2018, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 1 January 2020 to 31 December 2020. -/
def judgeMotherIn2020 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, judgeBirth2018,
              judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, judgeBirth2018,
         judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 1 January 2020 to 31
December 2020. -/
def specialOtherIn2020 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, special2017]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 1 January 2020 to
31 December 2020. -/
def staffOtherIn2020 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, staff2015,
              prosecutors, courtStaff2018, military, labourStaff]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, staff2015,
         prosecutors, courtStaff2018, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 1 January 2020 to 31 December 2020. -/
def judgeOtherIn2020 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, judgeLeave2018,
              judgeFloor]
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath, judgeLeave2018,
         judgeFloor] }

/-- The mother's death, from 1 January 2020 to 31 December 2020. -/
def motherDeathIn2020 : Exception Local Answer :=
  { name := "death-of-the-mother"
    summary := "Two employees, and the mother dies at the birth or during her leave."
    basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath]
    applies := fun _ l => usual l && employees l && l.parents == .motherDies
    outcome := fun _ l =>
      .determined (answer2020 l)
        [mother2019, other2019, phaseMother, phaseTwelve, pay2019, phaseDeath] }

/-- From 1 January 2020: the other parent's twelve weeks. -/
def from2020 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 1, day := 1 },
                 stop := some { year := 2020, month := 12, day := 31 } }
    general :=
      { name := "twelve-weeks"
        summary := "Any birth to two employees."
        basis := [mother2019, other2019, phaseMother, phaseTwelve, pay2019]
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 14, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [mother2019, phaseMother, phaseTwelve, pay2019]
              otherParent :=
                .determined
                  [{ lasts := { count := 12, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [phaseTwelve, pay2019]
              shared :=
                .determined
                  [{ lasts := { count := 2, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [phaseTwelve, pay2019] }
            [mother2019, other2019, phaseMother, phaseTwelve, pay2019] }
    exceptions := [twinsIn2020, tripletsIn2020, moreIn2020, disabilityIn2020, hospitalIn2020,
                   capIn2020, specialMotherIn2020, staffMotherIn2020, judgeMotherIn2020,
                   specialOtherIn2020, staffOtherIn2020, judgeOtherIn2020, motherDeathIn2020] }

/-- The answer from 1 January 2021 to 29 June 2023 at a birth of one child with no disability and no
stay in hospital, and pay within the maximum contribution base, for each kind of employment. -/
def answer2021 : Local → Answer := fun l =>
  { mother := own l.motherWork (.determined [week16] [mother2019, phaseEqual, pay2019])
    otherParent := own l.otherWork (.determined [week16] [other2019, phaseEqual, pay2019])
    shared := pooled l (.noRule searches [individual2019]) }

/-- Twins, from 1 January 2021 to 29 June 2023. -/
def twinsIn2021 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork (.determined [week17] [mother2019, phaseEqual, pay2019, extension2019])
          otherParent :=
            own l.otherWork (.determined [week17] [other2019, phaseEqual, pay2019, extension2019])
          shared := pooled l (.noRule searches [individual2019]) }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- Triplets, from 1 January 2021 to 29 June 2023. -/
def tripletsIn2021 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork (.determined [week18] [mother2019, phaseEqual, pay2019, extension2019])
          otherParent :=
            own l.otherWork (.determined [week18] [other2019, phaseEqual, pay2019, extension2019])
          shared := pooled l (.noRule searches [individual2019]) }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- Four children or more, from 1 January 2021 to 29 June 2023. -/
def moreIn2021 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother := own l.motherWork (.undetermined [weekMore])
          otherParent := own l.otherWork (.undetermined [weekMore])
          shared := pooled l (.noRule searches [individual2019]) }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- A child with a disability, from 1 January 2021 to 29 June 2023. -/
def disabilityIn2021 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork (.determined [week17] [mother2019, phaseEqual, pay2019, extension2019])
          otherParent :=
            own l.otherWork (.determined [week17] [other2019, phaseEqual, pay2019, extension2019])
          shared := pooled l (.noRule searches [individual2019]) }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- A newborn in hospital for more than seven days, from 1 January 2021 to 29 June 2023. -/
def hospitalIn2021 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseEqual, pay2019, other2019, hospital2019]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother := own l.motherWork (.undetermined [stay])
          otherParent := own l.otherWork (.undetermined [stay])
          shared := pooled l (.noRule searches [individual2019]) }
        [mother2019, phaseEqual, pay2019, other2019, hospital2019] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2021 to 29 June 2023.
-/
def capIn2021 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother := own l.motherWork (.undetermined [ceiling])
          otherParent := own l.otherWork (.undetermined [ceiling])
          shared := pooled l (.noRule searches [individual2019]) }
        [ceiling2016, pay2019] }

/-- A mother employed under a special relationship of employment, from 1 January 2021 to 29 June
2023. -/
def specialMotherIn2021 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, special2017]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, special2017] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 1 January 2021 to 29
June 2023. -/
def staffMotherIn2021 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, staff2015, prosecutors,
         courtStaff2018, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 1 January 2021 to 29 June 2023. -/
def judgeMotherIn2021 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, judgeBirth2018,
              judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 1 January 2021 to 29
June 2023. -/
def specialOtherIn2021 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, special2017]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, special2017] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 1 January 2021 to
29 June 2023. -/
def staffOtherIn2021 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, staff2015, prosecutors,
         courtStaff2018, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 1 January 2021 to 29 June 2023. -/
def judgeOtherIn2021 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [mother2019, phaseEqual, pay2019, other2019, individual2019, judgeLeave2018,
              judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2021 l)
        [mother2019, phaseEqual, pay2019, other2019, individual2019, judgeLeave2018, judgeFloor] }

/-- From 1 January 2021: sixteen weeks for each parent. -/
def from2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 1, day := 1 },
                 stop := some { year := 2023, month := 6, day := 29 } }
    general :=
      { name := "sixteen-weeks"
        summary := "Any birth to two employees."
        basis := [mother2019, phaseEqual, pay2019, other2019, individual2019]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 16, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [mother2019, phaseEqual, pay2019]
              otherParent :=
                .determined
                  [{ lasts := { count := 16, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [other2019, phaseEqual, pay2019]
              shared := .noRule searches [individual2019] }
            [mother2019, phaseEqual, pay2019, other2019, individual2019] }
    exceptions := [twinsIn2021, tripletsIn2021, moreIn2021, disabilityIn2021, hospitalIn2021,
                   capIn2021, specialMotherIn2021, staffMotherIn2021, judgeMotherIn2021,
                   specialOtherIn2021, staffOtherIn2021, judgeOtherIn2021] }

/-- The answer from 30 June 2023 to 30 July 2025 at a birth of one child with no disability and no
stay in hospital, and pay within the maximum contribution base, for each kind of employment. -/
def answer2023 : Local → Answer := fun l =>
  { mother := own l.motherWork (.determined [week16] [mother2023, pay2023])
    otherParent := own l.otherWork (.determined [week16] [other2023, pay2023])
    shared := pooled l (.noRule searches [individual2023]) }

/-- Twins, from 30 June 2023 to 30 July 2025. -/
def twinsIn2023 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2023, pay2023, other2023, extension2023, alone2023]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .single then
                 .determined [week18] [mother2023, alone2023, extension2023, pay2023]
               else .determined [week17] [mother2023, pay2023, extension2023])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [alone2023]
            else own l.otherWork (.determined [week17] [other2023, pay2023, extension2023])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2023])
            else pooled l (.noRule searches [individual2023]) }
        [mother2023, pay2023, other2023, extension2023, alone2023] }

/-- Triplets, from 30 June 2023 to 30 July 2025. -/
def tripletsIn2023 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2023, pay2023, other2023, extension2023, alone2023]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .single then
                 .determined [week20] [mother2023, alone2023, extension2023, pay2023]
               else .determined [week18] [mother2023, pay2023, extension2023])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [alone2023]
            else own l.otherWork (.determined [week18] [other2023, pay2023, extension2023])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2023])
            else pooled l (.noRule searches [individual2023]) }
        [mother2023, pay2023, other2023, extension2023, alone2023] }

/-- Four children or more, from 30 June 2023 to 30 July 2025. -/
def moreIn2023 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2023, pay2023, other2023, extension2023, alone2023]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .single then .undetermined [weekMore] else .undetermined [weekMore])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [alone2023]
            else own l.otherWork (.undetermined [weekMore])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2023])
            else pooled l (.noRule searches [individual2023]) }
        [mother2023, pay2023, other2023, extension2023, alone2023] }

/-- A child with a disability, from 30 June 2023 to 30 July 2025. -/
def disabilityIn2023 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2023, pay2023, other2023, extension2023, alone2023]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .single then
                 .determined [week18] [mother2023, alone2023, extension2023, pay2023]
               else .determined [week17] [mother2023, pay2023, extension2023])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [alone2023]
            else own l.otherWork (.determined [week17] [other2023, pay2023, extension2023])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2023])
            else pooled l (.noRule searches [individual2023]) }
        [mother2023, pay2023, other2023, extension2023, alone2023] }

/-- A newborn in hospital for more than seven days, from 30 June 2023 to 30 July 2025. -/
def hospitalIn2023 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2023, pay2023, other2023, hospital2023]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother := own l.motherWork (.undetermined [stay])
          otherParent := own l.otherWork (.undetermined [stay])
          shared := pooled l (.noRule searches [individual2023]) }
        [mother2023, pay2023, other2023, hospital2023] }

/-- A parent whose pay exceeds the maximum contribution base, from 30 June 2023 to 30 July 2025. -/
def capIn2023 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2023]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother := own l.motherWork (.undetermined [ceiling])
          otherParent := own l.otherWork (.undetermined [ceiling])
          shared := pooled l (.noRule searches [individual2023]) }
        [ceiling2016, pay2023] }

/-- A mother employed under a special relationship of employment, from 30 June 2023 to 30 July 2025.
-/
def specialMotherIn2023 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [mother2023, pay2023, other2023, individual2023, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, special2022] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 30 June 2023 to 30 July
2025. -/
def staffMotherIn2023 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [mother2023, pay2023, other2023, individual2023, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, staff2015, prosecutors, courtStaff2018,
         military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 30 June 2023 to 30 July 2025. -/
def judgeMotherIn2023 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [mother2023, pay2023, other2023, individual2023, judgeBirth2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 30 June 2023 to 30 July
2025. -/
def specialOtherIn2023 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [mother2023, pay2023, other2023, individual2023, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, special2022] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 30 June 2023 to 30
July 2025. -/
def staffOtherIn2023 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [mother2023, pay2023, other2023, individual2023, staff2015, prosecutors,
              courtStaff2018, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, staff2015, prosecutors, courtStaff2018,
         military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 30 June 2023 to 30 July 2025. -/
def judgeOtherIn2023 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [mother2023, pay2023, other2023, individual2023, judgeLeave2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2023 l)
        [mother2023, pay2023, other2023, individual2023, judgeLeave2018, judgeFloor] }

/-- From 30 June 2023, when article 48.6 takes new words. -/
def from2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 6, day := 30 },
                 stop := some { year := 2025, month := 7, day := 30 } }
    general :=
      { name := "sixteen-weeks"
        summary := "Any birth to two employees."
        basis := [mother2023, pay2023, other2023, individual2023]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 16, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [mother2023, pay2023]
              otherParent :=
                .determined
                  [{ lasts := { count := 16, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [other2023, pay2023]
              shared := .noRule searches [individual2023] }
            [mother2023, pay2023, other2023, individual2023] }
    exceptions := [twinsIn2023, tripletsIn2023, moreIn2023, disabilityIn2023, hospitalIn2023,
                   capIn2023, specialMotherIn2023, staffMotherIn2023, judgeMotherIn2023,
                   specialOtherIn2023, staffOtherIn2023, judgeOtherIn2023] }

/-- The answer from 31 July 2025 to 25 November 2026 at a birth of one child with no disability and
no stay in hospital, and pay within the maximum contribution base, for each kind of employment and
on a parent's death or for a single parent. -/
def answer2025 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .couple then .determined [week19] [weeks2025, pay2023]
         else if l.parents == .single then .determined [week32] [single2025, pay2023]
         else .undetermined [survivor])
    otherParent :=
      if l.parents == .single then .notApplicable "There is one parent." [single2025]
      else
        own l.otherWork
          (if l.parents == .couple then .determined [week19] [weeks2025, pay2023]
           else .undetermined [survivor])
    shared :=
      if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
      else pooled l (.noRule searches [individual2025]) }

/-- Twins, from 31 July 2025 to 25 November 2026. -/
def twinsIn2025 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [weeks2025, pay2023, extension2025, death2025, single2025, alone2025]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week20] [weeks2025, pay2023, extension2025]
               else if l.parents == .single then
                 .determined [week34] [single2025, alone2025, extension2025, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week20] [weeks2025, pay2023, extension2025]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [weeks2025, pay2023, extension2025, death2025, single2025, alone2025] }

/-- Triplets, from 31 July 2025 to 25 November 2026. -/
def tripletsIn2025 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [weeks2025, pay2023, extension2025, death2025, single2025, alone2025]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week21] [weeks2025, pay2023, extension2025]
               else if l.parents == .single then
                 .determined [week36] [single2025, alone2025, extension2025, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week21] [weeks2025, pay2023, extension2025]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [weeks2025, pay2023, extension2025, death2025, single2025, alone2025] }

/-- Four children or more, from 31 July 2025 to 25 November 2026. -/
def moreIn2025 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [weeks2025, pay2023, extension2025, death2025, single2025, alone2025]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [weekMore]
               else if l.parents == .single then .undetermined [weekMore]
               else .undetermined [survivor, weekMore])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [weekMore]
                 else .undetermined [survivor, weekMore])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [weeks2025, pay2023, extension2025, death2025, single2025, alone2025] }

/-- A child with a disability, from 31 July 2025 to 25 November 2026. -/
def disabilityIn2025 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [weeks2025, pay2023, extension2025, death2025, single2025, alone2025]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week20] [weeks2025, pay2023, extension2025]
               else if l.parents == .single then
                 .determined [week34] [single2025, alone2025, extension2025, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week20] [weeks2025, pay2023, extension2025]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [weeks2025, pay2023, extension2025, death2025, single2025, alone2025] }

/-- A newborn in hospital for more than seven days, from 31 July 2025 to 25 November 2026. -/
def hospitalIn2025 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [weeks2025, pay2023, hospital2025, death2025, single2025]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [stay]
               else if l.parents == .single then .undetermined [stay]
               else .undetermined [survivor, stay])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [stay]
                 else .undetermined [survivor, stay])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [weeks2025, pay2023, hospital2025, death2025, single2025] }

/-- A parent whose pay exceeds the maximum contribution base, from 31 July 2025 to 25 November 2026.
-/
def capIn2025 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2024, pay2023, death2025, single2025]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [ceiling]
               else if l.parents == .single then .undetermined [ceiling]
               else .undetermined [survivor, ceiling])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2025]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [ceiling]
                 else .undetermined [survivor, ceiling])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2025])
            else pooled l (.noRule searches [individual2025]) }
        [ceiling2024, pay2023, death2025, single2025] }

/-- A mother employed under a special relationship of employment, from 31 July 2025 to 25 November
2026. -/
def specialMotherIn2025 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, special2022] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 31 July 2025 to 25
November 2026. -/
def staffMotherIn2025 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, staff2015, prosecutors,
              courtStaff2025, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, staff2015, prosecutors,
         courtStaff2025, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 31 July 2025 to 25 November 2026. -/
def judgeMotherIn2025 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, judgeBirth2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 31 July 2025 to 25
November 2026. -/
def specialOtherIn2025 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, special2022] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 31 July 2025 to 25
November 2026. -/
def staffOtherIn2025 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, staff2015, prosecutors,
              courtStaff2025, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, staff2015, prosecutors,
         courtStaff2025, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 31 July 2025 to 25 November 2026. -/
def judgeOtherIn2025 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025, judgeLeave2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025, judgeLeave2018, judgeFloor] }

/-- A single parent, from 31 July 2025 to 25 November 2026. -/
def singleIn2025 : Exception Local Answer :=
  { name := "single-parent"
    summary := "An employee who is the child's only parent."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025]
    searched := searches
    applies := fun _ l => usual l && employees l && l.parents == .single
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025] }

/-- A parent's death, from 31 July 2025 to 25 November 2026. -/
def parentDeathIn2025 : Exception Local Answer :=
  { name := "death-of-a-parent"
    summary := "Two employees, and one of them dies at the birth or during their leave."
    basis := [weeks2025, pay2023, individual2025, death2025, single2025]
    searched := searches
    applies := fun _ l =>
      usual l && employees l && (l.parents == .motherDies || l.parents == .otherDies)
    outcome := fun _ l =>
      .determined (answer2025 l)
        [weeks2025, pay2023, individual2025, death2025, single2025] }

/-- From 31 July 2025: nineteen weeks for each parent, thirty-two for a single parent. -/
def from2025 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 7, day := 31 },
                 stop := some { year := 2026, month := 11, day := 25 } }
    general :=
      { name := "nineteen-weeks"
        summary := "Any birth to two employees."
        basis := [weeks2025, pay2023, individual2025]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 19, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [weeks2025, pay2023]
              otherParent :=
                .determined
                  [{ lasts := { count := 19, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [weeks2025, pay2023]
              shared := .noRule searches [individual2025] }
            [weeks2025, pay2023, individual2025] }
    exceptions := [twinsIn2025, tripletsIn2025, moreIn2025, disabilityIn2025, hospitalIn2025,
                   capIn2025, specialMotherIn2025, staffMotherIn2025, judgeMotherIn2025,
                   specialOtherIn2025, staffOtherIn2025, judgeOtherIn2025, singleIn2025,
                   parentDeathIn2025] }

/-- The answer from 26 November 2026 at a birth of one child with no disability and no stay in
hospital, and pay within the maximum contribution base, for each kind of employment and on a
parent's death or for a single parent. -/
def answer2026 : Local → Answer := fun l =>
  { mother :=
      own l.motherWork
        (if l.parents == .couple then .determined [week20] [weeks2026, pay2023]
         else if l.parents == .single then .determined [week34] [single2026, pay2023]
         else .undetermined [survivor])
    otherParent :=
      if l.parents == .single then .notApplicable "There is one parent." [single2026]
      else
        own l.otherWork
          (if l.parents == .couple then .determined [week20] [weeks2026, pay2023]
           else .undetermined [survivor])
    shared :=
      if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
      else pooled l (.noRule searches [individual2026]) }

/-- Twins, from 26 November 2026. -/
def twinsIn2026 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [weeks2026, pay2023, extension2026, death2026, single2026, alone2026]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week21] [weeks2026, pay2023, extension2026]
               else if l.parents == .single then
                 .determined [week36] [single2026, alone2026, extension2026, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week21] [weeks2026, pay2023, extension2026]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [weeks2026, pay2023, extension2026, death2026, single2026, alone2026] }

/-- Triplets, from 26 November 2026. -/
def tripletsIn2026 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [weeks2026, pay2023, extension2026, death2026, single2026, alone2026]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week22] [weeks2026, pay2023, extension2026]
               else if l.parents == .single then
                 .determined [week38] [single2026, alone2026, extension2026, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week22] [weeks2026, pay2023, extension2026]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [weeks2026, pay2023, extension2026, death2026, single2026, alone2026] }

/-- Four children or more, from 26 November 2026. -/
def moreIn2026 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [weeks2026, pay2023, extension2026, death2026, single2026, alone2026]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [weekMore]
               else if l.parents == .single then .undetermined [weekMore]
               else .undetermined [survivor, weekMore])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [weekMore]
                 else .undetermined [survivor, weekMore])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [weeks2026, pay2023, extension2026, death2026, single2026, alone2026] }

/-- A child with a disability, from 26 November 2026. -/
def disabilityIn2026 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [weeks2026, pay2023, extension2026, death2026, single2026, alone2026]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then
                 .determined [week21] [weeks2026, pay2023, extension2026]
               else if l.parents == .single then
                 .determined [week36] [single2026, alone2026, extension2026, pay2023]
               else .undetermined [survivor])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then
                   .determined [week21] [weeks2026, pay2023, extension2026]
                 else .undetermined [survivor])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [weeks2026, pay2023, extension2026, death2026, single2026, alone2026] }

/-- A newborn in hospital for more than seven days, from 26 November 2026. -/
def hospitalIn2026 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [weeks2026, pay2023, hospital2026, death2026, single2026]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [stay]
               else if l.parents == .single then .undetermined [stay]
               else .undetermined [survivor, stay])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [stay]
                 else .undetermined [survivor, stay])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [weeks2026, pay2023, hospital2026, death2026, single2026] }

/-- A parent whose pay exceeds the maximum contribution base, from 26 November 2026. -/
def capIn2026 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2024, pay2023, death2026, single2026]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ l =>
      .determined
        { mother :=
            own l.motherWork
              (if l.parents == .couple then .undetermined [ceiling]
               else if l.parents == .single then .undetermined [ceiling]
               else .undetermined [survivor, ceiling])
          otherParent :=
            if l.parents == .single then .notApplicable "There is one parent." [single2026]
            else
              own l.otherWork
                (if l.parents == .couple then .undetermined [ceiling]
                 else .undetermined [survivor, ceiling])
          shared :=
            if l.parents == .single then own l.motherWork (.noRule searches [individual2026])
            else pooled l (.noRule searches [individual2026]) }
        [ceiling2024, pay2023, death2026, single2026] }

/-- A mother employed under a special relationship of employment, from 26 November 2026. -/
def specialMotherIn2026 : Exception Local Answer :=
  { name := "mother-special-relationship"
    summary := "The mother is employed under a special relationship of employment that article 2.1 \
      of the Workers' Statute lists."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .special
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, special2022] }

/-- A mother on the public staff that the Workers' Statute leaves out, from 26 November 2026. -/
def staffMotherIn2026 : Exception Local Answer :=
  { name := "mother-public-staff"
    summary := "The mother is on the public staff whose relationship article 1.3 a) of the \
      Workers' Statute leaves out of it, such as a prosecutor, the court staff and the military, \
      or an employee of a public administration, to whom the Statute's twenty-second additional \
      provision applies the public staff's leave at a birth."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, staff2015, prosecutors,
              courtStaff2025, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, staff2015, prosecutors,
         courtStaff2025, military, labourStaff] }

/-- A mother who is a judge or a magistrate, from 26 November 2026. -/
def judgeMotherIn2026 : Exception Local Answer :=
  { name := "mother-judge"
    summary := "The mother is a judge or a magistrate of the judicial career."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, judgeBirth2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .judge
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, judgeBirth2018, judgeFloor] }

/-- Another parent employed under a special relationship of employment, from 26 November 2026. -/
def specialOtherIn2026 : Exception Local Answer :=
  { name := "other-parent-special-relationship"
    summary := "The mother is an employee under an ordinary contract, and the other parent is \
      employed under a special relationship of employment that article 2.1 of the Workers' Statute \
      lists."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, special2022]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .special
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, special2022] }

/-- Another parent on the public staff that the Workers' Statute leaves out, from 26 November 2026.
-/
def staffOtherIn2026 : Exception Local Answer :=
  { name := "other-parent-public-staff"
    summary := "The mother is an employee under an ordinary contract, and the other parent is on \
      the public staff whose relationship article 1.3 a) of the Workers' Statute leaves out of it, \
      such as a prosecutor, the court staff and the military, or an employee of a public \
      administration, to whom the Statute's twenty-second additional provision applies the public \
      staff's leave at a birth."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, staff2015, prosecutors,
              courtStaff2025, military, labourStaff]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .statutory
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, staff2015, prosecutors,
         courtStaff2025, military, labourStaff] }

/-- Another parent who is a judge or a magistrate, from 26 November 2026. -/
def judgeOtherIn2026 : Exception Local Answer :=
  { name := "other-parent-judge"
    summary := "The mother is an employee under an ordinary contract, and the other parent is a \
      judge or a magistrate of the judicial career."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026, judgeLeave2018, judgeFloor]
    searched := searches
    applies := fun _ l => usual l && l.motherWork == .ordinary && l.otherWork == .judge
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026, judgeLeave2018, judgeFloor] }

/-- A single parent, from 26 November 2026. -/
def singleIn2026 : Exception Local Answer :=
  { name := "single-parent"
    summary := "An employee who is the child's only parent."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026]
    searched := searches
    applies := fun _ l => usual l && employees l && l.parents == .single
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026] }

/-- A parent's death, from 26 November 2026. -/
def parentDeathIn2026 : Exception Local Answer :=
  { name := "death-of-a-parent"
    summary := "Two employees, and one of them dies at the birth or during their leave."
    basis := [weeks2026, pay2023, individual2026, death2026, single2026]
    searched := searches
    applies := fun _ l =>
      usual l && employees l && (l.parents == .motherDies || l.parents == .otherDies)
    outcome := fun _ l =>
      .determined (answer2026 l)
        [weeks2026, pay2023, individual2026, death2026, single2026] }

/-- From 26 November 2026: twenty weeks for each parent, thirty-four for a single parent. -/
def from2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 11, day := 26 } }
    general :=
      { name := "twenty-weeks"
        summary := "Any birth to two employees."
        basis := [weeks2026, pay2023, individual2026]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { mother :=
                .determined
                  [{ lasts := { count := 20, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [weeks2026, pay2023]
              otherParent :=
                .determined
                  [{ lasts := { count := 20, unit := .week }
                     pay := .share { num := 100, den := 100 } none }]
                  [weeks2026, pay2023]
              shared := .noRule searches [individual2026] }
            [weeks2026, pay2023, individual2026] }
    exceptions := [twinsIn2026, tripletsIn2026, moreIn2026, disabilityIn2026, hospitalIn2026,
                   capIn2026, specialMotherIn2026, staffMotherIn2026, judgeMotherIn2026,
                   specialOtherIn2026, staffOtherIn2026, judgeOtherIn2026, singleIn2026,
                   parentDeathIn2026] }

/-- Spain's parental-leave cell. The standard birth is of one child, at full term, with no
disability, to two living parents who are employees under an ordinary contract and whose pay is
within the maximum contribution base, in a family of the two parents and the newborn that is not
large and has no member with a disability. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun _ _ =>
      { children := 1, disability := false, hospital := false, aboveCeiling := false
        motherWork := .ordinary, otherWork := .ordinary, parents := .couple
        largeFamily := false, disabledMember := false }
    versions :=
      [before2016, from2016, from2017, from2018, fromDecember2018, fromMarch2019, fromApril2019,
        from2020, from2021, from2023, from2025, from2026] }

end OWL.World.ES.Cells.LaborParentalLeave
