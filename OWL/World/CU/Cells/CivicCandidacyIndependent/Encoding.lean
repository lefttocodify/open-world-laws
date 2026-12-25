import OWL.World.CU.Cells.CivicCandidacyIndependent.Local

/-!
# Cuba's independent candidacy: the encoding

A citizen may stand for the Asamblea Nacional del Poder Popular without a party, and no party
nominates anyone. Under Ley 72/1992, from 2 November 1992, and Ley 127/2019, from 13 July 2019, a
candidature commission of six mass organisations chooses whom to propose, the national electoral
body checks that they meet the requirements, and the municipal assemblies nominate the candidates.
No text sets a deposit.

The voters elect no head of state: the National Assembly elects the President of the Republic and,
until 9 April 2019, the President of the Consejo de Estado, who held that office under the
Constitution of 1976. There is no upper chamber on any day, since both Constitutions give the
Assembly alone the power to make laws.

One class has a branch of its own: a vacant seat that the municipal delegates fill, for which the
voters do not vote.
-/

namespace OWL.World.CU.Cells.CivicCandidacyIndependent

open OWL OWL.Topics.Civic.Candidacy.Independent.V1

/-- Ley 72/1992, article 8: who has the right to be elected. -/
def e8 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-8", version := "1992-11-02"
    language := "es"
    quote := "Tienen derecho a ser elegidos todos los cubanos, hombres o mujeres, incluidos \
      los miembros de los institutos armados que se hallen en el pleno goce de sus derechos \
      políticos, sean residentes permanentes en el país por un período no menor de cinco (5) \
      años antes de las elecciones y no se encuentren comprendidos en las excepciones \
      previstas en la Constitución y la ley." }

/-- Ley 72/1992, article 10 d): a deputy must first have been nominated by a municipal assembly.
-/
def e10 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-10", version := "1992-11-02"
    language := "es"
    quote := "para Diputado a la Asamblea Nacional del Poder Popular tener cumplidos dieciocho \
      (18) años de edad y haber resultado nominado previamente como candidato por una Asamblea \
      Municipal del Poder Popular" }

/-- Ley 72/1992, article 14, second paragraph: the voters elect the deputies. -/
def e14 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-14", version := "1992-11-02"
    language := "es"
    quote := "Los Diputados serán elegidos por el voto directo de los electores del \
      Municipio." }

/-- Ley 72/1992, article 22 ch): the national electoral commission checks the requirements. -/
def e22 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-22", version := "1992-11-02"
    language := "es"
    quote := "verificar el cumplimiento de los requisitos de los propuestos como candidatos a \
      Diputados para ocupar esos cargos" }

/-- Ley 72/1992, article 68: six mass organisations, and no party, make up the candidature
commissions. -/
def e68 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-68", version := "1992-11-02"
    language := "es"
    quote := "Las Comisiones de Candidaturas se integran por representantes de la Central de \
      Trabajadores de Cuba, de los Comités de Defensa de la Revolución, de la Federación de \
      Mujeres Cubanas, de la Asociación Nacional de Agricultores Pequeños, de la Federación \
      Estudiantil Universitaria y de la Federación de Estudiantes de la Enseñanza Media" }

/-- Ley 72/1992, article 86 c): the National commission may propose any citizen. -/
def e86 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-86", version := "1992-11-02"
    language := "es"
    quote := "en el caso de los precandidatos a Diputados, además, los ciudadanos en el pleno \
      goce de sus derechos electorales, que sean propuestos por la Comisión de Candidaturas \
      Nacional." }

/-- Ley 72/1992, article 87: the commissions prepare the proposals, from those they receive and
their own. -/
def e87 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-87", version := "1992-11-02"
    language := "es"
    quote := "Las Comisiones de Candidaturas Provinciales y Nacional, preparan las \
      proposiciones de precandidatos a Delegados y a Diputados a las Asambleas Provinciales y \
      Nacional; respectivamente, teniendo en cuenta las propuestas de las Comisiones de \
      Candidaturas Municipales y las que ellas mismas elaboran." }

/-- Ley 72/1992, article 88: the electoral commission checks the proposals that the commissions
approved. -/
def e88 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-88", version := "1992-11-02"
    language := "es"
    quote := "Una vez aprobadas por las Comisiones de Candidaturas Provinciales y Nacional las \
      proposiciones de precandidatos a Delegados y a Diputados a las Asambleas Provinciales y \
      Nacional del Poder Popular, éstas las remiten a las correspondientes Comisiones \
      Electorales Provinciales y Nacional, respectivamente, para que comprueben que los \
      propuestos reúnen los requisitos exigidos por la Ley para ocupar esos cargos." }

/-- Ley 72/1992, article 91: the commissions describe the fitness of each person proposed. -/
def e91 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-91", version := "1992-11-02"
    language := "es"
    quote := "una caracterización de sus cualidades y capacidades personales que evidencien \
      que pueden desempeñar cabalmente las funciones inherentes al cargo de Delegado a la \
      Asamblea Provincial o de Diputado a la Asamblea Nacional del Poder Popular" }

/-- Ley 72/1992, article 92, first paragraph: the municipal assemblies nominate. -/
def e92 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-92", version := "1992-11-02"
    language := "es"
    quote := "Los candidatos a Delegados a las Asambleas Provinciales y a Diputados a la \
      Asamblea Nacional del Poder Popular son nominados por las Asambleas Municipales del \
      Poder Popular." }

/-- Ley 72/1992, article 92, second paragraph: the municipal assemblies may turn a proposal down.
-/
def e92refuse : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-92", version := "1992-11-02"
    language := "es"
    quote := "Es facultad de las Asambleas Municipales del Poder Popular aprobar o rechazar a \
      uno o a todos los precandidatos, en cuyo caso las Comisiones de Candidaturas deberán \
      presentar otro u otros precandidatos" }

/-- Ley 72/1992, article 125 b): a seat left vacant once the voters have voted. -/
def e125 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-125", version := "1992-11-02"
    language := "es"
    quote := "asignar a la Asamblea Municipal del Poder Popular, constituida en Colegio \
      Electoral, la función de elegir al Delegado a la Asamblea Provincial o al Diputado a la \
      Asamblea Nacional del Poder Popular" }

/-- Ley 72/1992, article 153: a seat that falls vacant during the mandate. -/
def e153 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-153", version := "1992-11-02"
    language := "es"
    quote := "En los casos en que durante el mandato resulte vacante un cargo de Diputado, el \
      Consejo de Estado podrá disponer, si así lo considera, que la Asamblea Municipal del \
      Poder Popular, constituida en Colegio Electoral, elija al Diputado para cubrir el \
      cargo." }

/-- Constitution of 1976, article 70 of the print since 1992: the Assembly alone has the power to
make laws. -/
def k70 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-68"
    version := "1992-07-13", language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution of 1976, article 71 of the print since 1992: the voters elect the deputies who make
up the Assembly. -/
def k71 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-69"
    version := "1992-07-13", language := "es"
    quote := "La Asamblea Nacional del Poder Popular se compone de diputados elegidos por el voto \
      libre, directo y secreto de los electores, en la proporción y según el procedimiento que \
      determina la ley." }

/-- Constitution of 1976, article 74 of the print since 1992, first paragraph: the Assembly elects
the Consejo de Estado, with its President. -/
def k74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "La Asamblea Nacional del Poder Popular elige, de entre sus diputados, al Consejo de \
      Estado, integrado por un Presidente" }

/-- The same article, second paragraph: the President of the Consejo de Estado is the head of
state. -/
def k74head : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 133 of the print since 1992, first paragraph: who has the right to
be elected. -/
def k133 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-136"
    version := "1992-07-13", language := "es"
    quote := "Tienen derecho a ser elegidos los ciudadanos cubanos, hombres o mujeres, que se \
      hallen en el pleno goce de sus derechos políticos." }

/-- Constitution of 1976, article 136 of the print since 1992, second paragraph: the law says how a
vacant seat is filled. -/
def k136 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-140"
    version := "1992-07-13", language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la ley \
      regula la forma en que se procederá." }

/-- Constitution, article 103: the Assembly alone has the power to make laws. -/
def c103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular es el único órgano con potestad \
      constituyente y legislativa en la República." }

/-- Constitution, article 104: the voters elect the deputies who make up the Assembly. -/
def c104 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-104", version := "2019-04-10"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular está integrada por diputados elegidos por \
      el voto libre, igual, directo y secreto de los electores, en la proporción y según el \
      procedimiento que determina la ley." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 126, first paragraph: the National Assembly elects the President. -/
def c126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126", version := "2019-04-10"
    language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados" }

/-- Constitution, article 207, first paragraph: who has the right to be elected. -/
def c207 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-207", version := "2019-04-10"
    language := "es"
    quote := "Tienen derecho a ser elegidos los ciudadanos cubanos, hombres y mujeres, que se \
      hallen en el pleno goce de sus derechos políticos y que cumplan con los demás requisitos \
      previstos en la ley." }

/-- Constitution, article 210, second paragraph: the law says how a vacant seat is filled. -/
def c210 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-210", version := "2019-04-10"
    language := "es"
    quote := "De no concurrir esta circunstancia, o en los demás casos de plazas vacantes, la \
      ley regula la forma en que se procederá." }

/-- Ley 127/2019, article 11 c): a deputy must first have been nominated by a municipal assembly.
-/
def l11 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11", version := "2019-07-13"
    language := "es"
    quote := "para diputado a la Asamblea Nacional del Poder Popular, tener cumplidos \
      dieciocho (18) años de edad y haber resultado nominado previamente como candidato por \
      una Asamblea Municipal del Poder Popular" }

/-- Ley 127/2019, article 21.3: the voters elect the deputies. -/
def l21 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-21", version := "2019-07-13"
    language := "es"
    quote := "Los diputados son elegidos por el voto libre, igual, directo y secreto de los \
      electores" }

/-- Ley 127/2019, article 35 h): the Consejo Electoral Nacional checks the requirements. -/
def l35 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-35", version := "2019-07-13"
    language := "es"
    quote := "comprobar que los propuestos como candidatos a diputados reúnen los requisitos \
      establecidos y validar su elección" }

/-- Ley 127/2019, article 153.1: six mass organisations, and no party, make up the candidature
commissions. -/
def l153 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-153", version := "2019-07-13"
    language := "es"
    quote := "Las comisiones de candidaturas se integran por representantes de la Central de \
      Trabajadores de Cuba, de los Comités de Defensa de la Revolución, de la Federación de \
      Mujeres Cubanas, de la Asociación Nacional de Agricultores Pequeños, de la Federación \
      Estudiantil Universitaria y de la Federación de Estudiantes de la Enseñanza Media" }

/-- Ley 127/2019, article 166 a): the National commission presents the proposals, for the
municipal delegates to nominate. -/
def l166 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-166", version := "2019-07-13"
    language := "es"
    quote := "Preparar y presentar, conforme a la ley, a las comisiones de candidaturas \
      municipales las propuestas de precandidatos a diputado a la Asamblea Nacional del Poder \
      Popular, a los fines de su nominación por los delegados a las asambleas municipales del \
      Poder Popular" }

/-- Ley 127/2019, article 177: the commissions weigh the merits of those they propose. -/
def l177 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-177", version := "2019-07-13"
    language := "es"
    quote := "Las comisiones de candidaturas para proponer sus precandidatos tienen en \
      consideración sus cualidades para esa labor, sobre la base de su capacidad, méritos, \
      autoridad moral, aceptación popular con que cuentan" }

/-- Ley 127/2019, article 180 c): the National commission may propose any citizen. -/
def l180 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-180", version := "2019-07-13"
    language := "es"
    quote := "los actuales diputados y otros ciudadanos en el pleno goce de sus derechos \
      civiles y políticos que sean propuestos por la Comisión de Candidaturas Nacional." }

/-- Ley 127/2019, article 183: the National commission weighs the proposals it receives and its
own. -/
def l183 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-183", version := "2019-07-13"
    language := "es"
    quote := "La Comisión de Candidaturas Nacional, a fin de preparar el proyecto de \
      candidatura de diputado, analiza cada una de las propuestas que reciba de la dirección \
      de las organizaciones de masas a su nivel; las propuestas de precandidatos que les \
      remitan las comisiones de candidaturas municipales y provinciales; a los actuales \
      diputados y las que ella misma seleccione" }

/-- Ley 127/2019, article 185: the Consejo Electoral Nacional checks the list that the commission
approved. -/
def l185 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-185", version := "2019-07-13"
    language := "es"
    quote := "después de aprobar la candidatura para la nominación de los candidatos a \
      diputado, la remite al Consejo Electoral Nacional para que compruebe si esas personas \
      reúnen los requisitos exigidos por la ley para ocupar ese cargo." }

/-- Ley 127/2019, article 186: the commission hands over its list once that council has found no
legal objection. -/
def l186 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-186", version := "2019-07-13"
    language := "es"
    quote := "Verificado por el Consejo Electoral Nacional que no existen objeciones legales al \
      respecto, la Comisión de Candidaturas Nacional entrega a cada Comisión de Candidaturas \
      Municipal la propuesta de candidatura" }

/-- Ley 127/2019, article 191: the municipal delegates may turn a proposal down. -/
def l191 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-191", version := "2019-07-13"
    language := "es"
    quote := "Los delegados a las asambleas municipales del Poder Popular tienen la facultad \
      de aprobar o rechazar a uno, a algunos o a todos los precandidatos que les presenten" }

/-- Ley 127/2019, article 196.4: the vote by which the municipal delegates nominate. -/
def l196 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-196", version := "2019-07-13"
    language := "es"
    quote := "Resultan nominados como candidatos a diputado los que obtengan más de la mitad \
      de los votos de los delegados presentes en votación a mano alzada." }

/-- Ley 127/2019, article 211.1 b): a seat left vacant once the voters have voted. -/
def l211 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-211", version := "2019-07-13"
    language := "es"
    quote := "asignar a los delegados a la Asamblea Municipal del Poder Popular \
      correspondiente, constituidos en Colegio Electoral en representación de los electores, \
      la función de elegir al diputado a la Asamblea Nacional del Poder Popular" }

/-- Ley 127/2019, article 232: a seat that falls vacant during the mandate. -/
def l232 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-232", version := "2019-07-13"
    language := "es"
    quote := "Si durante el mandato resulta vacante un cargo de diputado, el Consejo de Estado \
      dispone, si así lo considera, que los delegados a la Asamblea Municipal del Poder \
      Popular correspondiente, constituidos en Colegio Electoral, elijan a otro diputado para \
      cubrir el cargo" }

/-- Where the texts were searched for a deposit, and for what. Declared with `abbrev`, so that the
proofs that an answer rests on something see through the name to the list. -/
abbrev depositSearches : List String :=
  ["text mirror, CU at 1ce210c, go-1976-es2-constitucion-p3, go-1992-ex9-ley-72, \
    go-1996-o48-reglamento-p758, go-2007-ex32-decreto-ley-248, goc-2019-406-ex5, goc-2019-735-o60, \
    goc-2020-48-ex5 and goc-2020-49-ex6, every provision in every wording: depósit, \
    deposit, fianza, caución, consign, tasa, arancel",
   "text mirror, CU at 1ce210c, every norm, every provision in every wording: candidat in the \
    same paragraph as depósit, deposit, fianza, caución or consign"]

/-- The voters elect no head of state, under the Constitution of 1976. -/
def headByAssembly1992 : Outcome Standing :=
  .notApplicable "The head of state is the President of the Consejo de Estado, whom the Asamblea \
    Nacional del Poder Popular elects from among its deputies." [k74, k74head]

/-- The voters elect no head of state, under the Constitution of 2019. -/
def headByAssembly : Outcome Standing :=
  .notApplicable "The head of state is the President of the Republic, whom the Asamblea Nacional \
    del Poder Popular elects from among its deputies." [c125, c126]

/-- No second chamber, under the Constitution of 1976. -/
def single1992 : Outcome Standing :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [k70, k71]

/-- No second chamber, under the Constitution of 2019. -/
def single : Outcome Standing :=
  .notApplicable "The Asamblea Nacional del Poder Popular is the only body with legislative power, \
    and has a single chamber, made up of deputies." [c103, c104]

/-- Under Ley 72/1992, a municipal assembly nominates, once the National candidature commission has
chosen whom to propose and the national electoral commission has checked the requirements. -/
def standing1992 : Standing :=
  .independent
    (.determined [.actor (.other "Asamblea Municipal del Poder Popular")] [e10, e92, e92refuse])
    (.noRule depositSearches [e92])
    (.determined
      [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
      [e68, e86, e87, e91, e88, e22])

/-- The same under Ley 127/2019, whose electoral body is the Consejo Electoral Nacional. -/
def standing2019 : Standing :=
  .independent
    (.determined [.actor (.other "Asamblea Municipal del Poder Popular")]
      [l11, l166, l191, l196])
    (.noRule depositSearches [l196])
    (.determined
      [.judgment (.other "Comisión de Candidaturas Nacional"), .formal .electionBody]
      [l153, l177, l180, l183, l185, l186, l35])

/-- The rule from 2 November 1992, when Ley 72/1992 came into force. -/
def since1992 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 11, day := 2 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "municipal-nomination"
        summary := "A citizen who belongs to no party and stands for deputy under the Constitution \
          of 1976 and Ley 72/1992."
        basis := [k74, k74head, k70, k71, k133, e8, e10, e14, e22, e68, e86, e87, e88, e91, e92,
          e92refuse]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState := headByAssembly1992
              lowerChamber := .determined standing1992 [k71, k133, e14, e8, e10, e92, e86]
              upperChamber := single1992 }
            [k74, k74head, k70, k71, k133, e14, e8, e10, e92, e86] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A vacant seat that the municipal assembly, constituted as an electoral \
           college, fills."
         basis := [k74, k74head, k70, k71, k136, e125, e153]
         applies := fun _ l => l.college
         outcome := fun _ _ =>
           .determined
             { headOfState := headByAssembly1992
               lowerChamber :=
                 .notApplicable "The municipal assembly, constituted as an electoral college, \
                   elects the deputy to this seat, and the voters do not." [k136, e125, e153]
               upperChamber := single1992 }
             [k74, k74head, k70, k71, k136, e125, e153] }] }

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "municipal-nomination"
        summary := "A citizen who belongs to no party and stands for deputy under the Constitution \
          of 2019 and Ley 72/1992."
        basis := [c125, c126, c103, c104, c207, e8, e10, e14, e22, e68, e86, e87, e88, e91, e92,
          e92refuse]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState := headByAssembly
              lowerChamber := .determined standing1992 [c104, c207, e14, e8, e10, e92, e86]
              upperChamber := single }
            [c125, c126, c103, c104, c207, e14, e8, e10, e92, e86] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A vacant seat that the municipal assembly, constituted as an electoral \
           college, fills."
         basis := [c125, c126, c103, c104, c210, e125, e153]
         applies := fun _ l => l.college
         outcome := fun _ _ =>
           .determined
             { headOfState := headByAssembly
               lowerChamber :=
                 .notApplicable "The municipal assembly, constituted as an electoral college, \
                   elects the deputy to this seat, and the voters do not." [c210, e125, e153]
               upperChamber := single }
             [c125, c126, c103, c104, c210, e125, e153] }] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceLaw : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 7, day := 13 } }
    general :=
      { name := "municipal-nomination"
        summary := "A citizen who belongs to no party and stands for deputy under Ley 127/2019."
        basis := [c125, c126, c103, c104, c207, l11, l21, l35, l153, l166, l177, l180, l183, l185,
          l186, l191, l196]
        searched := depositSearches
        outcome := fun _ _ =>
          .determined
            { headOfState := headByAssembly
              lowerChamber := .determined standing2019 [c104, c207, l21, l11, l166, l180]
              upperChamber := single }
            [c125, c126, c103, c104, c207, l21, l11, l166, l180] }
    exceptions :=
      [{ name := "vacant-seat"
         summary := "A vacant seat that the municipal delegates, constituted as an electoral \
           college, fill."
         basis := [c125, c126, c103, c104, c210, l211, l232]
         applies := fun _ l => l.college
         outcome := fun _ _ =>
           .determined
             { headOfState := headByAssembly
               lowerChamber :=
                 .notApplicable "The municipal delegates, constituted as an electoral college, \
                   elect the deputy to this seat, and the voters do not." [c210, l211, l232]
               upperChamber := single }
             [c125, c126, c103, c104, c210, l211, l232] }] }

/-- Cuba's independent candidacy cell. The standard question is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 11, day := 2 } }
    Local := Local
    fromStandard := fun _ _ => { college := false }
    versions := [since1992, since2019, sinceLaw] }

end OWL.World.CU.Cells.CivicCandidacyIndependent
