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

/-- The Act that set the benefit before the General Social Security Act of 2015. -/
def act1994 : Blocker :=
  .gap "the texto refundido de la Ley General de la Seguridad Social, aprobado por el Real \
    Decreto Legislativo 1/1994, de 20 de junio, which the Act of 2015 repealed and which set the \
    benefit during the leave before it; the text mirror does not hold it"

/-- The law that says when a family is large, which the mirror does not hold. -/
def law2003 : Blocker :=
  .gap "the Ley 40/2003, de 18 de noviembre, de Protección a las Familias Numerosas, as article \
    182 of the General Social Security Act names it, which says when a family is large: until \
    the Ley 9/2009 came into force, the seventh transitional provision of the Statute gives the \
    other parent twenty days in place of thirteen where the birth makes the family large, and \
    the text mirror does not hold that law"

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

/-- Where the law was searched for leave the parents may share from 1 January 2021, and for
what. -/
abbrev searches : List String :=
  ["text mirror, ES at f665a6c, all 51 norms whose texts it holds, every provision and wording: \
    transferir, compartid, a opción de los interesados, permiso parental",
   "text mirror, ES at f665a6c, boe-a-2015-11430, article 48 and the thirteenth transitional \
    provision, every wording, read in full"]

/-- From 13 November 2015, the Statute's first day in the mirror, to 1 January 2016: the pay waits
for the Act of 1994. The Ley 9/2009 is not in force on any of these days, so the other parent's
leave is the thirteen days of the seventh transitional provision, whose pay waits too. -/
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
            [birth2015, paternity2015, thirteenDays, entry2016, entry2017] } }

/-- Twins, from 2 January 2016 to 31 December 2016. -/
def twinsIn2016 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays]
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, pay2016]
          otherParent := .undetermined [law2003]
          shared :=
            .determined
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016] }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays] }

/-- Triplets, from 2 January 2016 to 31 December 2016. -/
def tripletsIn2016 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays]
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, pay2016]
          otherParent := .undetermined [law2003]
          shared :=
            .determined
              [{ lasts := { count := 14, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016] }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays] }

/-- Four children or more, from 2 January 2016 to 31 December 2016. -/
def moreIn2016 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2015, cession2015, pay2016, thirteenDays, twentyDays]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, pay2016]
          otherParent := .undetermined [law2003, daysMore]
          shared := .undetermined [weeksMore] }
        [birth2015, cession2015, pay2016, thirteenDays, twentyDays] }

/-- A child with a disability, from 2 January 2016 to 31 December 2016. -/
def disabilityIn2016 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2015, cession2015, pay2016, disability2015, thirteenDays, twentyDays]
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, pay2016]
          otherParent := .undetermined [disabled2016]
          shared :=
            .determined
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016, disability2015] }
        [birth2015, cession2015, pay2016, disability2015, thirteenDays, twentyDays] }

/-- A newborn in hospital for more than seven days, from 2 January 2016 to 31 December 2016. -/
def hospitalIn2016 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2015, cession2015, pay2016, hospital2015, thirteenDays, twentyDays,
      exclusive2015, entry2017, paternityPay2016]
    applies := fun _ l => l.hospital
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
          shared := .undetermined [stay] }
        [birth2015, cession2015, pay2016, hospital2015, thirteenDays, twentyDays, exclusive2015,
         entry2017, paternityPay2016] }

/-- A parent whose pay exceeds the maximum contribution base, from 2 January 2016 to 31 December
2016. -/
def capIn2016 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2016]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2016, paternityPay2016] }

/-- From 2 January 2016, the first day of the General Social Security Act of 2015 in the mirror,
to 31 December 2016: the Ley 9/2009 is not yet in force, so the other parent has the thirteen
days of the seventh transitional provision. -/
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
      capIn2016] }

/-- Twins, from 1 January 2017 to 4 July 2018. -/
def twinsIn2017 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
      paternityPay2016]
    applies := fun _ l => l.children == 2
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
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 2, unit := .unqualifiedDay }
                 pay := .share { num := 100, den := 100 } none }]
              [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016]
          shared :=
            .determined
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016] }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016] }

/-- Triplets, from 1 January 2017 to 4 July 2018. -/
def tripletsIn2017 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
      paternityPay2016]
    applies := fun _ l => l.children == 3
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
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 4, unit := .unqualifiedDay }
                 pay := .share { num := 100, den := 100 } none }]
              [paternity2015, exclusive2015, entry2017, paternityPay2016, pay2016]
          shared :=
            .determined
              [{ lasts := { count := 14, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016] }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016] }

/-- Four children or more, from 1 January 2017 to 4 July 2018. -/
def moreIn2017 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
      paternityPay2016]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, pay2016]
          otherParent := .undetermined [daysMore]
          shared := .undetermined [weeksMore] }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016] }

/-- A child with a disability, from 1 January 2017 to 4 July 2018. -/
def disabilityIn2017 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
      paternityPay2016, disability2015]
    applies := fun _ l => l.disability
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
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2015, cession2015, pay2016, disability2015] }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, disability2015] }

/-- A newborn in hospital for more than seven days, from 1 January 2017 to 4 July 2018. -/
def hospitalIn2017 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
      paternityPay2016, hospital2015]
    applies := fun _ l => l.hospital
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
          shared := .undetermined [stay] }
        [birth2015, cession2015, pay2016, paternity2015, exclusive2015, entry2017,
         paternityPay2016, hospital2015] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2017 to 4 July
2018. -/
def capIn2017 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2016]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2016, paternityPay2016] }

/-- From 1 January 2017, the day the second final provision of the Ley 9/2009 brings that law into
force, to 4 July 2018: four weeks of paternity leave, as article 48.7 says. -/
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
      capIn2017] }

/-- Twins, from 5 July 2018. -/
def twinsIn2018 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018]
    applies := fun _ l => l.children == 2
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
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 2, unit := .unqualifiedDay }
                 pay := .share { num := 100, den := 100 } none }]
              [paternity2018, exclusive2018, paternityPay2018, pay2016]
          shared :=
            .determined
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2016] }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018] }

/-- Triplets, from 5 July 2018. -/
def tripletsIn2018 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018]
    applies := fun _ l => l.children == 3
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
                 pay := .share { num := 100, den := 100 } none },
               { lasts := { count := 4, unit := .unqualifiedDay }
                 pay := .share { num := 100, den := 100 } none }]
              [paternity2018, exclusive2018, paternityPay2018, pay2016]
          shared :=
            .determined
              [{ lasts := { count := 14, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2016] }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018] }

/-- Four children or more, from 5 July 2018. -/
def moreIn2018 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, pay2016]
          otherParent := .undetermined [daysMore]
          shared := .undetermined [weeksMore] }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018] }

/-- A child with a disability, from 5 July 2018. -/
def disabilityIn2018 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
      disability2018]
    applies := fun _ l => l.disability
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
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2016, disability2018] }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         disability2018] }

/-- A newborn in hospital for more than seven days, from 5 July 2018. -/
def hospitalIn2018 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
      hospital2018]
    applies := fun _ l => l.hospital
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
          shared := .undetermined [stay] }
        [birth2018, cession2018, pay2016, paternity2018, exclusive2018, paternityPay2018,
         hospital2018] }

/-- A parent whose pay exceeds the maximum contribution base, from 5 July 2018. -/
def capIn2018 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2016, paternityPay2018]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2016, paternityPay2018] }

/-- From 5 July 2018: five weeks of paternity leave. -/
def from2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 7, day := 5 },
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
    exceptions := [twinsIn2018, tripletsIn2018, moreIn2018, disabilityIn2018, hospitalIn2018,
      capIn2018] }

/-- Twins, from 8 March 2019. -/
def twinsInMarch2019 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [birth2018, cession2018, pay2019]
    applies := fun _ l => l.children == 2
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
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2019] }
        [birth2018, cession2018, pay2019] }

/-- Triplets, from 8 March 2019. -/
def tripletsInMarch2019 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [birth2018, cession2018, pay2019]
    applies := fun _ l => l.children == 3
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
              [{ lasts := { count := 14, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2019] }
        [birth2018, cession2018, pay2019] }

/-- Four children or more, from 8 March 2019. -/
def moreInMarch2019 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [birth2018, cession2018, pay2019]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, pay2019]
          otherParent := .undetermined [decree2019, daysMore]
          shared := .undetermined [weeksMore] }
        [birth2018, cession2018, pay2019] }

/-- A child with a disability, from 8 March 2019. -/
def disabilityInMarch2019 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [birth2018, cession2018, pay2019, disability2018]
    applies := fun _ l => l.disability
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
              [{ lasts := { count := 12, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, cession2018, pay2019, disability2018] }
        [birth2018, cession2018, pay2019, disability2018] }

/-- A newborn in hospital for more than seven days, from 8 March 2019. -/
def hospitalInMarch2019 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [birth2018, cession2018, pay2019, hospital2018]
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 6, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [birth2018, pay2019]
          otherParent := .undetermined [decree2019]
          shared := .undetermined [stay] }
        [birth2018, cession2018, pay2019, hospital2018] }

/-- A parent whose pay exceeds the maximum contribution base, from 8 March 2019. -/
def capInMarch2019 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [decree2019, ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2019] }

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
      hospitalInMarch2019, capInMarch2019] }

/-- Twins, from 1 April 2019. -/
def twinsInApril2019 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight]
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 13, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, cedeFour, pay2019, extension2019]
          otherParent := .undetermined [totalEight]
          shared :=
            .determined
              [{ lasts := { count := 4, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [cedeFour, pay2019] }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight] }

/-- Triplets, from 1 April 2019. -/
def tripletsInApril2019 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight]
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 14, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, cedeFour, pay2019, extension2019]
          otherParent := .undetermined [totalEight]
          shared :=
            .determined
              [{ lasts := { count := 4, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [cedeFour, pay2019] }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight] }

/-- Four children or more, from 1 April 2019. -/
def moreInApril2019 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore, totalEight]
          shared :=
            .determined
              [{ lasts := { count := 4, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [cedeFour, pay2019] }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight] }

/-- A child with a disability, from 1 April 2019. -/
def disabilityInApril2019 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight]
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 13, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, cedeFour, pay2019, extension2019]
          otherParent := .undetermined [totalEight]
          shared :=
            .determined
              [{ lasts := { count := 4, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [cedeFour, pay2019] }
        [mother2019, phaseMother, cedeFour, pay2019, extension2019, phaseEight] }

/-- A newborn in hospital for more than seven days, from 1 April 2019. -/
def hospitalInApril2019 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseMother, cedeFour, pay2019, hospital2019, phaseEight]
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay, totalEight]
          shared :=
            .determined
              [{ lasts := { count := 4, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [cedeFour, pay2019] }
        [mother2019, phaseMother, cedeFour, pay2019, hospital2019, phaseEight] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 April 2019. -/
def capInApril2019 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2019] }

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
      hospitalInApril2019, capInApril2019] }

/-- Twins, from 1 January 2020. -/
def twinsIn2020 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 15, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
          otherParent := .undetermined [totalTwelve]
          shared :=
            .determined
              [{ lasts := { count := 2, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [phaseTwelve, pay2019] }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019] }

/-- Triplets, from 1 January 2020. -/
def tripletsIn2020 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 16, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
          otherParent := .undetermined [totalTwelve]
          shared :=
            .determined
              [{ lasts := { count := 2, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [phaseTwelve, pay2019] }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019] }

/-- Four children or more, from 1 January 2020. -/
def moreIn2020 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore, totalTwelve]
          shared :=
            .determined
              [{ lasts := { count := 2, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [phaseTwelve, pay2019] }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019] }

/-- A child with a disability, from 1 January 2020. -/
def disabilityIn2020 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 15, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseMother, phaseTwelve, pay2019, extension2019]
          otherParent := .undetermined [totalTwelve]
          shared :=
            .determined
              [{ lasts := { count := 2, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [phaseTwelve, pay2019] }
        [mother2019, phaseMother, phaseTwelve, pay2019, extension2019] }

/-- A newborn in hospital for more than seven days, from 1 January 2020. -/
def hospitalIn2020 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseMother, phaseTwelve, pay2019, hospital2019]
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay, totalTwelve]
          shared :=
            .determined
              [{ lasts := { count := 2, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [phaseTwelve, pay2019] }
        [mother2019, phaseMother, phaseTwelve, pay2019, hospital2019] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2020. -/
def capIn2020 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019]
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .undetermined [ceiling] }
        [ceiling2016, pay2019] }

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
      capIn2020] }

/-- Twins, from 1 January 2021. -/
def twinsIn2021 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseEqual, pay2019, extension2019]
          otherParent :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2019, phaseEqual, pay2019, extension2019]
          shared := .noRule searches [individual2019] }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- Triplets, from 1 January 2021. -/
def tripletsIn2021 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 18, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseEqual, pay2019, extension2019]
          otherParent :=
            .determined
              [{ lasts := { count := 18, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2019, phaseEqual, pay2019, extension2019]
          shared := .noRule searches [individual2019] }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- Four children or more, from 1 January 2021. -/
def moreIn2021 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore]
          shared := .noRule searches [individual2019] }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- A child with a disability, from 1 January 2021. -/
def disabilityIn2021 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2019, phaseEqual, pay2019, other2019, extension2019]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2019, phaseEqual, pay2019, extension2019]
          otherParent :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2019, phaseEqual, pay2019, extension2019]
          shared := .noRule searches [individual2019] }
        [mother2019, phaseEqual, pay2019, other2019, extension2019] }

/-- A newborn in hospital for more than seven days, from 1 January 2021. -/
def hospitalIn2021 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2019, phaseEqual, pay2019, other2019, hospital2019]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay]
          shared := .noRule searches [individual2019] }
        [mother2019, phaseEqual, pay2019, other2019, hospital2019] }

/-- A parent whose pay exceeds the maximum contribution base, from 1 January 2021. -/
def capIn2021 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2019]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .noRule searches [individual2019] }
        [ceiling2016, pay2019] }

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
      capIn2021] }

/-- Twins, from 30 June 2023. -/
def twinsIn2023 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [mother2023, pay2023, other2023, extension2023]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2023, pay2023, extension2023]
          otherParent :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2023, pay2023, extension2023]
          shared := .noRule searches [individual2023] }
        [mother2023, pay2023, other2023, extension2023] }

/-- Triplets, from 30 June 2023. -/
def tripletsIn2023 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [mother2023, pay2023, other2023, extension2023]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 18, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2023, pay2023, extension2023]
          otherParent :=
            .determined
              [{ lasts := { count := 18, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2023, pay2023, extension2023]
          shared := .noRule searches [individual2023] }
        [mother2023, pay2023, other2023, extension2023] }

/-- Four children or more, from 30 June 2023. -/
def moreIn2023 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [mother2023, pay2023, other2023, extension2023]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore]
          shared := .noRule searches [individual2023] }
        [mother2023, pay2023, other2023, extension2023] }

/-- A child with a disability, from 30 June 2023. -/
def disabilityIn2023 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [mother2023, pay2023, other2023, extension2023]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [mother2023, pay2023, extension2023]
          otherParent :=
            .determined
              [{ lasts := { count := 17, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [other2023, pay2023, extension2023]
          shared := .noRule searches [individual2023] }
        [mother2023, pay2023, other2023, extension2023] }

/-- A newborn in hospital for more than seven days, from 30 June 2023. -/
def hospitalIn2023 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [mother2023, pay2023, other2023, hospital2023]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay]
          shared := .noRule searches [individual2023] }
        [mother2023, pay2023, other2023, hospital2023] }

/-- A parent whose pay exceeds the maximum contribution base, from 30 June 2023. -/
def capIn2023 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2016, pay2023]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .noRule searches [individual2023] }
        [ceiling2016, pay2023] }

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
      capIn2023] }

/-- Twins, from 31 July 2025. -/
def twinsIn2025 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [weeks2025, pay2023, extension2025]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 20, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          otherParent :=
            .determined
              [{ lasts := { count := 20, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          shared := .noRule searches [individual2025] }
        [weeks2025, pay2023, extension2025] }

/-- Triplets, from 31 July 2025. -/
def tripletsIn2025 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [weeks2025, pay2023, extension2025]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          otherParent :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          shared := .noRule searches [individual2025] }
        [weeks2025, pay2023, extension2025] }

/-- Four children or more, from 31 July 2025. -/
def moreIn2025 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [weeks2025, pay2023, extension2025]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore]
          shared := .noRule searches [individual2025] }
        [weeks2025, pay2023, extension2025] }

/-- A child with a disability, from 31 July 2025. -/
def disabilityIn2025 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [weeks2025, pay2023, extension2025]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 20, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          otherParent :=
            .determined
              [{ lasts := { count := 20, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2025, pay2023, extension2025]
          shared := .noRule searches [individual2025] }
        [weeks2025, pay2023, extension2025] }

/-- A newborn in hospital for more than seven days, from 31 July 2025. -/
def hospitalIn2025 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [weeks2025, pay2023, hospital2025]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay]
          shared := .noRule searches [individual2025] }
        [weeks2025, pay2023, hospital2025] }

/-- A parent whose pay exceeds the maximum contribution base, from 31 July 2025. -/
def capIn2025 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2024, pay2023]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .noRule searches [individual2025] }
        [ceiling2024, pay2023] }

/-- From 31 July 2025: nineteen weeks for each parent. -/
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
      capIn2025] }

/-- Twins, from 26 November 2026. -/
def twinsIn2026 : Exception Local Answer :=
  { name := "twins"
    summary := "Twins."
    basis := [weeks2026, pay2023, extension2026]
    searched := searches
    applies := fun _ l => l.children == 2
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          otherParent :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          shared := .noRule searches [individual2026] }
        [weeks2026, pay2023, extension2026] }

/-- Triplets, from 26 November 2026. -/
def tripletsIn2026 : Exception Local Answer :=
  { name := "triplets"
    summary := "Triplets."
    basis := [weeks2026, pay2023, extension2026]
    searched := searches
    applies := fun _ l => l.children == 3
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 22, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          otherParent :=
            .determined
              [{ lasts := { count := 22, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          shared := .noRule searches [individual2026] }
        [weeks2026, pay2023, extension2026] }

/-- Four children or more, from 26 November 2026. -/
def moreIn2026 : Exception Local Answer :=
  { name := "four-or-more"
    summary := "Four children or more at one birth."
    basis := [weeks2026, pay2023, extension2026]
    searched := searches
    applies := fun _ l => 3 < l.children
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [weekMore]
          otherParent := .undetermined [weekMore]
          shared := .noRule searches [individual2026] }
        [weeks2026, pay2023, extension2026] }

/-- A child with a disability, from 26 November 2026. -/
def disabilityIn2026 : Exception Local Answer :=
  { name := "disability"
    summary := "A child with a disability."
    basis := [weeks2026, pay2023, extension2026]
    searched := searches
    applies := fun _ l => l.disability
    outcome := fun _ _ =>
      .determined
        { mother :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          otherParent :=
            .determined
              [{ lasts := { count := 21, unit := .week }
                 pay := .share { num := 100, den := 100 } none }]
              [weeks2026, pay2023, extension2026]
          shared := .noRule searches [individual2026] }
        [weeks2026, pay2023, extension2026] }

/-- A newborn in hospital for more than seven days, from 26 November 2026. -/
def hospitalIn2026 : Exception Local Answer :=
  { name := "hospital"
    summary := "A newborn in hospital after the birth for more than seven days."
    basis := [weeks2026, pay2023, hospital2026]
    searched := searches
    applies := fun _ l => l.hospital
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [stay]
          otherParent := .undetermined [stay]
          shared := .noRule searches [individual2026] }
        [weeks2026, pay2023, hospital2026] }

/-- A parent whose pay exceeds the maximum contribution base, from 26 November 2026. -/
def capIn2026 : Exception Local Answer :=
  { name := "above-ceiling"
    summary := "A parent whose pay exceeds the maximum contribution base."
    basis := [ceiling2024, pay2023]
    searched := searches
    applies := fun _ l => l.aboveCeiling
    outcome := fun _ _ =>
      .determined
        { mother := .undetermined [ceiling]
          otherParent := .undetermined [ceiling]
          shared := .noRule searches [individual2026] }
        [ceiling2024, pay2023] }

/-- From 26 November 2026: twenty weeks for each parent. -/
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
      capIn2026] }

/-- Spain's parental-leave cell. The standard birth is of one child, at full term, with no
disability, to two employees whose pay is within the maximum contribution base, in a family of the
two parents and the newborn. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun _ _ =>
      { children := 1, disability := false, hospital := false, aboveCeiling := false }
    versions :=
      [before2016, from2016, from2017, from2018, fromMarch2019, fromApril2019, from2020,
        from2021, from2023, from2025, from2026] }

end OWL.World.ES.Cells.LaborParentalLeave
