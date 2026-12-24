import OWL.World.CU.Cells.GovHeadOfStateSelection.Local

/-!
# Cuba's selection of the head of state: the encoding

Article 125 of the Constitution of 2019 makes the President of the Republic the head of state, and
articles 109 and 126 have the National Assembly elect the President from among its deputies. The
Constitution leaves the procedure to the law. The Ley Electoral, in force from 13 July 2019, has the
Comisión de Candidaturas Nacional present the candidates, and the Assembly approve them before it
votes. The Ley No. 131/2019 and the Ley No. 136/2020 repeat that the Assembly elects. The President
of the National Assembly holds the office in the interim while it and the Vice President's are both
vacant. Who elects during an exceptional or disaster situation is left to a person.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def a125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 109 a): the National Assembly elects the President. -/
def a109 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "La Asamblea Nacional del Poder Popular, en ejercicio de sus atribuciones: a) elige \
      al Presidente y al Vicepresidente de la República" }

/-- Constitution, article 109, last paragraph: the procedure is left to the law. -/
def a109law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "La ley regula el procedimiento para hacer efectivas estas atribuciones." }

/-- Constitution, article 126, first paragraph: elected by the Assembly from its deputies. -/
def a126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados" }

/-- Constitution, article 131, fourth paragraph: the interim holder of the office. -/
def a131interim : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-131"
    version := "2019-04-10", language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Constitution, article 132: the President stays until the Assembly elects a successor. -/
def a132 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-132"
    version := "2019-04-10", language := "es"
    quote := "El Presidente y Vicepresidente de la República se mantienen en sus cargos hasta \
      la elección de sus sucesores por la Asamblea Nacional del Poder Popular." }

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the organs of the State. -/
def a218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, first transitional provision: a new Ley Electoral is to regulate the election of
the President. -/
def transitional1 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-primera"
    version := "2019-04-10", language := "es"
    quote := "la Asamblea Nacional del Poder Popular aprueba una nueva Ley Electoral, en la que \
      regule la elección de los diputados a la Asamblea Nacional, su Presidente, Vicepresidente \
      y Secretario; el Consejo de Estado, el Presidente y Vicepresidente de la República" }

/-- Ley Electoral of 2019, article 141.1: how a list of candidates is approved, which article 221.3
applies to the President. -/
def e141 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-141"
    version := "2019-07-13", language := "es"
    quote := "somete a aprobación el proyecto de candidatura, el que resulta aprobado si obtiene \
      más del cincuenta (50) por ciento de los votos de los delegados presentes" }

/-- Ley Electoral of 2019, article 166 d): the Comisión de Candidaturas Nacional prepares and
presents the candidates for President. -/
def e166 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-166"
    version := "2019-07-13", language := "es"
    quote := "preparar y presentar a la Asamblea Nacional del Poder Popular, conforme a la ley, \
      el proyecto de candidatura para nominar y elegir al presidente y al vicepresidente de la \
      República" }

/-- Ley Electoral of 2019, article 221.1: the commission asks the deputies for proposals, and then
presents the candidates. -/
def e221 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-221"
    version := "2019-07-13", language := "es"
    quote := "Para la conformación de la candidatura de los cargos de presidente y \
      vicepresidente de la República, la Comisión de Candidaturas Nacional solicita a los \
      diputados que con carácter personal le hagan llegar por escrito sus propuestas, sin \
      identificar la identidad del proponente, luego de lo cual presenta el referido proyecto." }

/-- Ley Electoral of 2019, article 221.3: the candidates are put to the Assembly's approval. -/
def e221approval : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-221"
    version := "2019-07-13", language := "es"
    quote := "Para la aprobación de esta candidatura el presidente de la Asamblea Nacional del \
      Poder Popular actúa, en lo atinente, de conformidad con el procedimiento descrito en el \
      artículo 141 de esta Ley." }

/-- Ley Electoral of 2019, article 222: the vote comes once the deputies approved the candidates. -/
def e222 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-222"
    version := "2019-07-13", language := "es"
    quote := "una vez aprobada la candidatura por más del cincuenta (50) por ciento de los \
      diputados presentes, explica la forma en que se realiza la votación" }

/-- Ley Electoral of 2019, article 224.1: who is declared elected. -/
def e224 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-224"
    version := "2019-07-13", language := "es"
    quote := "declara electos presidente y vicepresidente de la República a los que hayan \
      obtenido el voto favorable de la mayoría absoluta de los diputados que integran la Asamblea \
      Nacional del Poder Popular" }

/-- Ley No. 131/2019, article 20.1 a): the National Assembly elects the President. -/
def n20 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-20"
    version := "2020-01-16", language := "es"
    quote := "la Asamblea Nacional del Poder Popular, en correspondencia con sus atribuciones, \
      elige: a) Al presidente y al vicepresidente de la República" }

/-- Ley No. 131/2019, article 236.1: the Assembly ceases its functions and the Consejo de Defensa
Nacional takes them on. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley No. 136/2020, article 8.1: elected by the Assembly from its deputies. -/
def p8 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-8"
    version := "2020-12-24", language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados" }

/-- Ley No. 136/2020, article 14.2: the interim holder of the office. -/
def p14 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-14"
    version := "2020-12-24", language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Who elects during an exceptional or disaster situation, on the Constitution alone. -/
def elector : Blocker :=
  .human a218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects the President of the Republic during an \
    exceptional or disaster situation. To elect the President is a power of the National \
    Assembly under article 109, and the Council takes on the powers of the organs of the State, \
    all but the constituent one. But articles 126 and 131 name the Assembly alone, and article \
    132 keeps the President in office until the Assembly elects a successor, so the election can \
    also be read to wait until the situation ends."

/-- Who elects during an exceptional or disaster situation, since the Ley No. 131/2019. -/
def electorSince2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects the President of the Republic during an \
    exceptional or disaster situation. The National Assembly ceases its functions, to elect the \
    President among them, and the Council takes them on. But articles 126 and 131 of the \
    Constitution name the Assembly alone, and article 132 keeps the President in office until \
    the Assembly elects a successor, so the election can also be read to wait until the \
    situation ends."

/-- Who puts candidates forward and approves them during such a situation, under the Ley Electoral.
-/
def candidates : Blocker :=
  .human a218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether, if the Consejo de Defensa Nacional elects the President of the Republic during an \
    exceptional or disaster situation, the Comisión de Candidaturas Nacional still presents the \
    candidates and the Council approves them in the National Assembly's place. Articles 221 and \
    222 of the Ley Electoral are written for an election by the Assembly and its deputies."

/-- The rules on the Council and on disaster situations that the mirror does not hold. -/
def councilRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the law on the situations of \
    disaster that article 223 of the Constitution calls for, so far as each is in force on or \
    after 10 April 2019: whether they say who elects the President of the Republic during an \
    exceptional or disaster situation, and which the text mirror does not hold"

/-- The President of the National Assembly, who holds the office in the interim, until the Ley No.
136/2020. -/
def interim : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who holds the office in the interim while \
      it and the Vice President's are both vacant."
    basis := [a125, a131interim]
    applies := fun _ l => l.holding == .interim
    outcome := fun _ _ =>
      .determined
        { method := .determined
            (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
            [a131interim]
          nominate := .notApplicable
            "The interim office goes with that of President of the National Assembly." [a131interim]
          vetting := .notApplicable
            "The interim office goes with that of President of the National Assembly."
            [a131interim] }
        [a125, a131interim] }

/-- The President of the National Assembly, who holds the office in the interim, since the Ley No.
136/2020. -/
def interimSince2020 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who holds the office in the interim while \
      it and the Vice President's are both vacant."
    basis := [a125, a131interim, p14]
    applies := fun _ l => l.holding == .interim
    outcome := fun _ _ =>
      .determined
        { method := .determined
            (.exOfficio (.other "Presidente de la Asamblea Nacional del Poder Popular"))
            [a131interim, p14]
          nominate := .notApplicable
            "The interim office goes with that of President of the National Assembly."
            [a131interim, p14]
          vetting := .notApplicable
            "The interim office goes with that of President of the National Assembly."
            [a131interim, p14] }
        [a125, a131interim, p14] }

/-- An election during an exceptional or disaster situation, before the Ley Electoral of 2019. -/
def exceptional1 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be elected during an exceptional or disaster situation."
    basis := [a125, a109, a126, a132, a218, a109law, transitional1]
    applies := fun _ l => l.exceptional && l.holding == .elected
    outcome := fun _ _ =>
      .determined
        { method := .undetermined [elector, councilRules]
          nominate := .delegated (.body .legislature) [a109law, transitional1]
          vetting := .delegated (.body .legislature) [a109law, transitional1] }
        [a125, a109, a126, a132, a218, a109law, transitional1] }

/-- An election during an exceptional or disaster situation, under the Ley Electoral of 2019. -/
def exceptional2 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be elected during an exceptional or disaster situation."
    basis := [a125, a109, a126, a132, a218, e221, e222]
    applies := fun _ l => l.exceptional && l.holding == .elected
    outcome := fun _ _ =>
      .determined
        { method := .undetermined [elector, councilRules]
          nominate := .undetermined [candidates, councilRules]
          vetting := .undetermined [candidates, councilRules] }
        [a125, a109, a126, a132, a218, e221, e222] }

/-- An election during an exceptional or disaster situation, since the Ley No. 131/2019. -/
def exceptional3 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "The President would be elected during an exceptional or disaster situation."
    basis := [a125, a109, a126, a132, a218, e221, e222, n236]
    applies := fun _ l => l.exceptional && l.holding == .elected
    outcome := fun _ _ =>
      .determined
        { method := .undetermined [electorSince2020, councilRules]
          nominate := .undetermined [candidates, councilRules]
          vetting := .undetermined [candidates, councilRules] }
        [a125, a109, a126, a132, a218, e221, e222, n236] }

/-- From the Constitution's first day to the day before the Ley Electoral of 2019. -/
def beforeElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "assembly-election"
        summary := "A President of the Republic elected on an ordinary day."
        basis := [a125, a109, a126, a109law, transitional1]
        outcome := fun _ _ =>
          .determined
            { method := .determined (.indirect .legislature) [a109, a126]
              nominate := .delegated (.body .legislature) [a109law, transitional1]
              vetting := .delegated (.body .legislature) [a109law, transitional1] }
            [a125, a109, a126, a109law, transitional1] }
    exceptions := [interim, exceptional1] }

/-- From the Ley Electoral of 2019 to the day before the Ley No. 131/2019. -/
def underElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "assembly-election"
        summary := "A President of the Republic elected on an ordinary day."
        basis := [a125, a109, a126, e224, e166, e221, e221approval, e141, e222]
        outcome := fun _ _ =>
          .determined
            { method := .determined (.indirect .legislature) [a109, a126, e224]
              nominate := .determined
                (.only [.actor (.other "Comisión de Candidaturas Nacional")]) [e166, e221]
              vetting := .determined [.legislature] [e221approval, e141, e222] }
            [a125, a109, a126, e224, e166, e221, e221approval, e141, e222] }
    exceptions := [interim, exceptional2] }

/-- From the Ley No. 131/2019 to the day before the Ley No. 136/2020. -/
def underAssemblyLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "assembly-election"
        summary := "A President of the Republic elected on an ordinary day."
        basis := [a125, a109, a126, e224, n20, e166, e221, e221approval, e141, e222]
        outcome := fun _ _ =>
          .determined
            { method := .determined (.indirect .legislature) [a109, a126, e224, n20]
              nominate := .determined
                (.only [.actor (.other "Comisión de Candidaturas Nacional")]) [e166, e221]
              vetting := .determined [.legislature] [e221approval, e141, e222] }
            [a125, a109, a126, e224, n20, e166, e221, e221approval, e141, e222] }
    exceptions := [interim, exceptional3] }

/-- Since the Ley No. 136/2020, on the President and the Vice President. -/
def sinceLaw136 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 12, day := 24 } }
    general :=
      { name := "assembly-election"
        summary := "A President of the Republic elected on an ordinary day."
        basis := [a125, a109, a126, e224, n20, p8, e166, e221, e221approval, e141, e222]
        outcome := fun _ _ =>
          .determined
            { method := .determined (.indirect .legislature) [a109, a126, e224, n20, p8]
              nominate := .determined
                (.only [.actor (.other "Comisión de Candidaturas Nacional")]) [e166, e221]
              vetting := .determined [.legislature] [e221approval, e141, e222] }
            [a125, a109, a126, e224, n20, p8, e166, e221, e221approval, e141, e222] }
    exceptions := [interimSince2020, exceptional3] }

/-- Cuba's head-of-state selection cell. The standard question is about a President elected on an
ordinary day, so it is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { holding := .elected, exceptional := false }
    versions := [beforeElectoralLaw, underElectoralLaw, underAssemblyLaw, sinceLaw136] }

end OWL.World.CU.Cells.GovHeadOfStateSelection
