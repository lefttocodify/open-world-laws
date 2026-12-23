import OWL.World.ES.Cells.CivicConscription.Local

/-!
# Spain's conscription: the encoding

Article 30 of the Constitution gives Spaniards the right and the duty to defend Spain, and leaves
their military obligations to the law. The Organic Law 5/2005 of National Defence makes any further
call on citizens the incorporation of reservists, in the form the law sets. From 1 January 2008 the
Law 39/2007 of the military career rests its reservists on the constitutional duty. A general
declaration of compulsory reservists reaches those who turn 19 to 25 in the year, and it waits on
the Council of Ministers, which must ask the Congress of Deputies to authorise it. So the duty is
kept, and no one is called up until those bodies act: for men and for women, the duty is
suspended.

A person who reaches, in the year, an age outside nineteen to twenty-five is outside the duty the
law keeps: for them the armed forces are joined by engagement alone, so the answer is voluntary.
-/

namespace OWL.World.ES.Cells.CivicConscription

open OWL OWL.Topics.Civic.Conscription.V1

/-- The Constitution, article 30.1: the right and the duty to defend Spain. -/
def c30 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-30", version := "1978-12-29"
    language := "es"
    quote := "Los españoles tienen el derecho y el deber de defender a España." }

/-- Organic Law 5/2005, article 29 a): any further call on citizens is the incorporation of
reservists, in the form the law sets. -/
def d29 : Cite :=
  { source := "ES", provision := "boe-a-2005-18933/articulo-29", version := "2005-12-08"
    language := "es"
    quote := "De acuerdo con el derecho y el deber que los españoles tienen de defender a España, \
      según lo establecido en el artículo 30 de la Constitución, la incorporación adicional de \
      ciudadanos a la Defensa se apoyará en el principio de contribución gradual y proporcionada \
      a la situación de amenaza que sea necesario afrontar, en la forma que establezca la ley, \
      mediante la incorporación a las Fuerzas Armadas de los reservistas que se consideren \
      necesarios." }

/-- Law 39/2007, article 122.1: the reservists rest on the constitutional duty to defend Spain. -/
def l122 : Cite :=
  { source := "ES", provision := "boe-a-2007-19880/articulo-122", version := "2008-01-01"
    language := "es"
    quote := "Son reservistas los españoles que, en aplicación del derecho y deber \
      constitucionales de defender a España, pueden ser llamados a incorporarse a las Fuerzas \
      Armadas para participar en las misiones definidas en la Ley Orgánica 5/2005, de 17 de \
      noviembre, de la Defensa Nacional, en las circunstancias y condiciones que se establecen en \
      esta ley." }

/-- Law 39/2007, article 123.2, first paragraph: a general declaration of compulsory reservists
waits on the Council of Ministers and on the authorisation of the Congress of Deputies. -/
def l123 : Cite :=
  { source := "ES", provision := "boe-a-2007-19880/articulo-123", version := "2008-01-01"
    language := "es"
    quote := "Si el Consejo de Ministros prevé que no quedarán satisfechas las necesidades de la \
      defensa nacional con las medidas previstas en el apartado anterior y considerara necesaria \
      la incorporación de un número mayor de efectivos a las Fuerzas Armadas, solicitará del \
      Congreso de los Diputados autorización para la declaración general de reservistas \
      obligatorios." }

/-- Law 39/2007, article 136.1, first sentence: whom a general declaration reaches. -/
def l136 : Cite :=
  { source := "ES", provision := "boe-a-2007-19880/articulo-136", version := "2008-01-01"
    language := "es"
    quote := "El Gobierno, obtenida la autorización a la que se refiere el artículo 123.2, \
      establecerá, mediante real decreto, las normas para la declaración general de reservistas \
      obligatorios que afectará a los que en el año cumplan una edad comprendida entre diecinueve \
      y veinticinco años." }

/-- Law 39/2007, article 3.1: Spaniards may join the armed forces as professionals. -/
def l3 : Cite :=
  { source := "ES", provision := "boe-a-2007-19880/articulo-3", version := "2008-01-01"
    language := "es"
    quote := "Los españoles podrán vincularse profesionalmente a las Fuerzas Armadas como \
      militares de carrera, como militares de tropa y marinería y también como militares de \
      complemento." }

/-- From 1 January 2008, a person who reaches, in the year, an age outside nineteen to twenty-five
is outside the duty the law keeps, and joins the armed forces only by engagement. -/
def outside2008 : Exception Local Answer :=
  { name := "fuera-de-edad"
    summary := "A Spaniard who lives in Spain, man or woman, and reaches in the year an age \
      outside nineteen to twenty-five."
    basis := [l3, l136]
    applies := fun _ l => l.outsideAges
    outcome := fun _ _ =>
      .determined
        { men := .determined .voluntary [l3, l136]
          women := .determined .voluntary [l3, l136] }
        [l3, l136] }

/-- From 1 January 2008: the duty is kept, and no one is called up until the Council of
Ministers, with the authorisation of the Congress of Deputies, declares compulsory reservists. -/
def since2008 : Rule Local Answer :=
  { inForce := { start := { year := 2008, month := 1, day := 1 } }
    general :=
      { name := "reservistas-obligatorios"
        summary := "A Spaniard who lives in Spain, man or woman."
        basis := [c30, d29, l122, l123, l136]
        outcome := fun _ _ =>
          .determined
            { men := .determined .suspended [c30, d29, l122, l123, l136]
              women := .determined .suspended [c30, d29, l122, l123, l136] }
            [c30, d29, l122, l123, l136] }
    exceptions := [outside2008] }

/-- Spain's conscription cell. The standard citizen is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2008, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { outsideAges := false }
    versions := [since2008] }

end OWL.World.ES.Cells.CivicConscription
