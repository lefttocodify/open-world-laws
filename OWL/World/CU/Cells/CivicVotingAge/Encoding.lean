import OWL.World.CU.Cells.CivicVotingAge.Local

/-!
# Cuba's voting age: the encoding

Article 205 of the Constitution of 2019 gives the vote to Cubans over sixteen. The electors elect
the deputies of the Asamblea Nacional del Poder Popular, the only chamber, and the Assembly elects
the President of the Republic, who is the head of state. So the age is sixteen for the only
chamber, and no other direct election is asked about.

The Constitution leaves who is in the register of electors to the law. Until 12 July 2019 that is
the Ley No. 72 of 1992, with Title II of the Decreto-Ley No. 248 of 2007 on the register. The first
asks the voter to have reached sixteen and names no day. The second registers whoever has the vote
under the first, keeps the register up to date all the time, and lets a citizen ask to be entered at
any time before the day of the election. From 13 July 2019 the Ley Electoral, Ley 127/2019, asks the
voter to have reached sixteen and names no earlier day, registers at once whoever meets the
requirements, and lets an elector missing from the list be added at the polling station. So in both
versions the age is reckoned on the day of the vote.
-/

namespace OWL.World.CU.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- Constitution, article 103: the Assembly is the only body with legislative power. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 104: the electors elect the deputies by a direct vote. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos \
      por el voto libre, igual, directo y secreto de los electores, en la proporción y según \
      el procedimiento que determina la ley." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 126, first paragraph: the Assembly elects the President. -/
def c126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados, por un período de cinco años, y le rinde cuenta a esta \
      de su gestión." }

/-- Constitution, article 205, opening words: the vote is for those over sixteen. -/
def c205 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-205", version := "2019-04-10"
    language := "es"
    quote := "El voto es un derecho de los ciudadanos. Lo ejercen voluntariamente los \
      cubanos, hombres y mujeres, mayores de dieciséis años de edad" }

/-- Constitution, article 206: who is in the register of electors follows the law. -/
def c206 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-206", version := "2019-04-10"
    language := "es"
    quote := "El Registro de Electores tiene carácter público y permanente; lo conforman de \
      oficio todos los ciudadanos con capacidad legal para ejercer el derecho al voto, de \
      conformidad con lo previsto en la ley." }

/-- Ley 72/1992, article 5: who has reached sixteen takes part in the elections. -/
def l5 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-5", version := "1992-11-02"
    language := "es"
    quote := "Todos los cubanos, hombres y mujeres, incluidos los miembros de los institutos \
      armados, que hayan cumplido los dieciséis (16) años de edad, que se encuentren en pleno \
      goce de sus derechos políticos y no estén comprendidos en las excepciones previstas en la \
      Constitución y la ley, tienen derecho a participar como electores en las elecciones \
      periódicas y referendos que se convoquen." }

/-- Ley 72/1992, article 6 a): to vote, a Cuban has reached sixteen. -/
def l6 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-6", version := "1992-11-02"
    language := "es"
    quote := "Todo cubano para ejercer el derecho de sufragio activo debe reunir los siguientes \
      requisitos: a) haber cumplido dieciséis (16) años de edad;" }

/-- Decreto-Ley 248/2007, article 10: the register holds whoever has the vote under the electoral
law. -/
def d10 : Cite :=
  { source := "CU", provision := "go-2007-ex32-decreto-ley-248/articulo-10"
    version := "2007-07-02", language := "es"
    quote := "En cada municipio se constituye el Registro de Electores con carácter público y \
      permanente, y en él se inscriben, de oficio, todos los ciudadanos con capacidad legal para \
      ejercer el derecho al sufragio, según lo establecido en la Ley Electoral." }

/-- Decreto-Ley 248/2007, article 16: the register is kept up to date all the time. -/
def d16 : Cite :=
  { source := "CU", provision := "go-2007-ex32-decreto-ley-248/articulo-16"
    version := "2007-07-02", language := "es"
    quote := "El Registro de Electores se actualiza, permanentemente, con la información que \
      brindan:" }

/-- Decreto-Ley 248/2007, article 18: a citizen may ask to be entered at any time before the day of
the election. -/
def d18 : Cite :=
  { source := "CU", provision := "go-2007-ex32-decreto-ley-248/articulo-18"
    version := "2007-07-02", language := "es"
    quote := "Los ciudadanos con capacidad para ejercer el sufragio pueden solicitar, por sí, \
      mediante un representante, o un familiar allegado, al Responsable del Registro de \
      Electores de su demarcación, la inclusión, exclusión, o subsanación de errores en \
      cualquier momento anterior a la fecha fijada por el Consejo de Estado para la celebración \
      de las elecciones." }

/-- Ley Electoral of 2019, article 6: who has reached sixteen votes in national elections. -/
def e6 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-6", version := "2019-07-13"
    language := "es"
    quote := "Los ciudadanos cubanos, incluidos los miembros de las instituciones armadas, \
      que hayan cumplido los dieciséis (16) años de edad, se encuentren en pleno goce de sus \
      derechos civiles y políticos, que no estén comprendidos en las excepciones previstas \
      en la Constitución y la ley, tienen derecho a participar como electores en las \
      elecciones municipales, nacionales, referendos y plebiscitos que se convoquen." }

/-- Ley Electoral of 2019, article 7 a): to vote, a citizen has reached sixteen. -/
def e7 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-7", version := "2019-07-13"
    language := "es"
    quote := "Para ejercer el derecho al sufragio activo, los ciudadanos cubanos deben \
      reunir los requisitos siguientes: a) Haber cumplido dieciséis (16) años de edad;" }

/-- Ley Electoral of 2019, article 78.1: whoever meets the requirements is registered at once. -/
def e78 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-78", version := "2019-07-13"
    language := "es"
    quote := "Su conformación de oficio se expresa en la inscripción inmediata por el \
      Registro de todos los ciudadanos que cumplan los requisitos establecidos para ejercer \
      su derecho al voto." }

/-- Ley Electoral of 2019, article 103.2: a minor who has reached sixteen votes at the polling
station with the minor's card. -/
def e103 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-103", version := "2019-07-13"
    language := "es"
    quote := "En aquellos casos en que una persona menor de edad haya arribado a los \
      dieciséis (16) años y tenga la aptitud para ejercer el derecho al voto sin haber \
      obtenido el carné de identidad, puede hacerlo con la presentación de la tarjeta del \
      menor, en la que se verifica la capacidad legal para ello." }

/-- Ley Electoral of 2019, article 104.1: an elector missing from the list is checked at the
polling station. -/
def e104 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-104", version := "2019-07-13"
    language := "es"
    quote := "Si el elector no está inscripto en la lista y por su lugar de residencia le \
      corresponde votar en ese colegio, se realizan las verificaciones que se consideren \
      oportunas por los miembros de la Mesa del Colegio Electoral, a fin de comprobar que el \
      interesado tiene su residencia en la demarcación y que no existe impedimento legal que \
      le imposibilite votar." }

/-- Ley Electoral of 2019, article 104.2: that elector is then put on the list, or not. -/
def e104list : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-104", version := "2019-07-13"
    language := "es"
    quote := "Realizadas esas comprobaciones y conforme a sus resultados, se procede a su \
      inscripción o no en la Lista de Electores." }

/-- No direct election chooses the head of state. -/
def president : Outcome Age :=
  .notApplicable "The Asamblea Nacional del Poder Popular elects the President of the Republic, \
    who is the head of state, from among its deputies." [c125, c126]

/-- The legislature has one chamber, so there is no upper one. -/
def single : Outcome Age :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- The Constitution, with Ley 72/1992 and Decreto-Ley 248/2007: the age, which the voter must have
reached by the day of the vote. -/
def fromConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "sixteen-for-deputies"
        summary := "Any citizen who may vote, under the electoral law of 1992."
        basis := [c205, c104, l5, l6, c125, c126, c103, c206, d10, d16, d18]
        outcome := fun _ _ =>
          .determined
            { headOfState := president
              lowerChamber := .determined { years := 16 } [c205, c104, l5, l6]
              upperChamber := single
              reckoned := .determined .onTheDay [l6, d10, d16, d18] }
            [c205, c104, l5, l6, c125, c126, c103, c206, d10, d16, d18] } }

/-- From Ley 127/2019: the same age, which the voter must have reached by the day of the vote. -/
def fromElectoralLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "sixteen-for-deputies"
        summary := "Any citizen who may vote, under the electoral law of 2019."
        basis := [c205, c104, e6, e7, c125, c126, c103, e78, e103, e104, e104list]
        outcome := fun _ _ =>
          .determined
            { headOfState := president
              lowerChamber := .determined { years := 16 } [c205, c104, e6, e7]
              upperChamber := single
              reckoned := .determined .onTheDay [e7, e78, e103, e104, e104list] }
            [c205, c104, e6, e7, c125, c126, c103, e78, e103, e104, e104list] } }

/-- Cuba's voting age cell. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [fromConstitution, fromElectoralLaw] }

end OWL.World.CU.Cells.CivicVotingAge
