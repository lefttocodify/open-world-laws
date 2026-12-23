import OWL.World.CU.Cells.GovHeadOfStateTermLimit.Local

/-!
# Cuba's head-of-state term limit: the encoding

Article 125 of the Constitution of 2019 makes the President of the Republic the head of state.
Article 126 has the National Assembly elect the President for five years, and lets the President
hold the office for up to two consecutive periods, after which the same person may not hold it
again. The Ley Electoral, in force from 13 July 2019, gives the first President the rest of the
mandate then running, and bars whoever has held the office for two periods. The Ley No. 136/2020,
in force from 24 December 2020, repeats the five years and the limit, and gives the interim
holder of the office no more than 180 days.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def a125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 126, first paragraph: the period of five years. -/
def a126term : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados, por un período de cinco años" }

/-- Constitution, article 126, third paragraph: the limit. -/
def a126limit : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República puede ejercer su cargo hasta dos períodos \
      consecutivos, luego de lo cual no puede desempeñarlo nuevamente." }

/-- Constitution, article 131, second paragraph: a new President after a definitive absence. -/
def a131new : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-131"
    version := "2019-04-10", language := "es"
    quote := "Cuando la ausencia es definitiva, la Asamblea Nacional del Poder Popular elige al \
      nuevo Presidente de la República." }

/-- Constitution, article 131, fourth paragraph: the interim holder of the office. -/
def a131interim : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-131"
    version := "2019-04-10", language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Constitution, article 131, last paragraph: a law regulates the procedure. -/
def a131law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-131"
    version := "2019-04-10", language := "es"
    quote := "La ley regula el procedimiento para su cumplimiento." }

/-- Constitution, article 132: the President stays until a successor is elected. -/
def a132 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-132"
    version := "2019-04-10", language := "es"
    quote := "El Presidente y Vicepresidente de la República se mantienen en sus cargos hasta \
      la elección de sus sucesores por la Asamblea Nacional del Poder Popular." }

/-- Constitution, first special provision: the deputies of the ninth legislature stay until their
mandate ends. -/
def special1 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-especial-primera"
    version := "2019-04-10", language := "es"
    quote := "Los diputados a la Asamblea Nacional del Poder Popular de la IX Legislatura se \
      mantienen en sus cargos hasta tanto concluya su mandato." }

/-- Constitution, second transitional provision: the first election of the President. -/
def transitional2 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-segunda"
    version := "2019-04-10", language := "es"
    quote := "Luego de aprobada la Ley Electoral, la Asamblea Nacional del Poder Popular, en el \
      plazo de tres meses, elige de entre sus diputados, a su Presidente, Vicepresidente y \
      Secretario, a los demás miembros del Consejo de Estado, y al Presidente y Vicepresidente \
      de la República." }

/-- Ley Electoral of 2019, article 11 g): no one who has held the office for two periods may be
elected. -/
def e11 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-11"
    version := "2019-07-13", language := "es"
    quote := "para presidente de la República se exige, además, no haber ejercido este cargo \
      por dos períodos" }

/-- Ley Electoral of 2019, article 13.1: the period of the offices of direction within the organs
of People's Power. -/
def e13 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-13"
    version := "2019-07-13", language := "es"
    quote := "El ejercicio de los cargos de dirección a elegir dentro de los órganos del Poder \
      Popular tiene un período igual al mandato para el que fueron elegidos sus integrantes \
      como miembros de dichos órganos." }

/-- Ley Electoral of 2019, article 238: how a vacancy in the office of President is filled. -/
def e238 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-238"
    version := "2019-07-13", language := "es"
    quote := "Para cubrir las vacantes de los demás miembros del Consejo de Estado, del \
      presidente y vicepresidente de la República, se actúa de conformidad con los \
      procedimientos establecidos en esta ley." }

/-- Ley Electoral of 2019, third transitional provision: the first President serves for the rest of
the mandate then running. -/
def eThird : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/disposicion-transitoria-tercera"
    version := "2019-07-13", language := "es"
    quote := "así como el presidente y vicepresidente de la República son electos, en esta \
      ocasión, por lo que resta del presente mandato." }

/-- Ley No. 136/2020, article 8.1: the period of five years. -/
def p8 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-8"
    version := "2020-12-24", language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional del Poder \
      Popular de entre sus diputados, por un período de cinco años, de conformidad con la \
      Constitución y las leyes." }

/-- Ley No. 136/2020, article 10: the President stays until a successor is elected. -/
def p10 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-10"
    version := "2020-12-24", language := "es"
    quote := "El Presidente de la República se mantiene en su cargo hasta la elección de su \
      sucesor." }

/-- Ley No. 136/2020, article 11: the limit. -/
def p11 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-11"
    version := "2020-12-24", language := "es"
    quote := "El Presidente puede ejercer su cargo hasta dos períodos consecutivos, luego de lo \
      cual no puede desempeñarlo nuevamente." }

/-- Ley No. 136/2020, article 13.2: for up to 180 days, in which a President is elected. -/
def p13days : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-13"
    version := "2020-12-24", language := "es"
    quote := "La sustitución se realiza por un plazo de hasta ciento ochenta días, lapso en el \
      que la Asamblea Nacional del Poder Popular elige al Presidente de la República." }

/-- Ley No. 136/2020, article 14.2: the interim holder of the office. -/
def p14 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-14"
    version := "2020-12-24", language := "es"
    quote := "Hasta tanto se realice la elección, el Presidente de la Asamblea Nacional del \
      Poder Popular asume interinamente el cargo de Presidente de la República." }

/-- Ley No. 136/2020, article 14.3: for no more than 180 days. -/
def p14days : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-14"
    version := "2020-12-24", language := "es"
    quote := "La sustitución ocurre por un período de tiempo no mayor a ciento ochenta días." }

/-- What a break between two periods does to the limit, until the electoral law. -/
def afterBreak : Blocker :=
  .human a126limit "hasta dos períodos consecutivos"
    "Whether a person who served one period and left the office may hold it again, and for how \
    many periods. The paragraph can be read to allow two periods in all, to bar only a person \
    who has served two in a row, or to allow a second period only where it follows the first."

/-- What a break between two periods does to the limit, since the electoral law. -/
def returnAfterBreak : Blocker :=
  .human a126limit "hasta dos períodos consecutivos"
    "Whether a person who served one period and left the office may hold it for one more, or \
    for none. The paragraph can be read to allow two periods in all, or to allow a second \
    period only where it follows the first. Article 11 g) of the Ley Electoral bars whoever has \
    held the office for two periods, in a row or not, so no reading allows a third."

/-- How long the first President serves, until the electoral law says so. -/
def firstLength : Blocker :=
  .human transitional2 "elige de entre sus diputados"
    "Whether the President elected in the first election serves the five years of article 126, \
    or only until the mandate ends of the deputies of the ninth legislature who elect the \
    President from among themselves. The provision gives no period, and the electoral law that \
    it waits for was not yet approved."

/-- An end the text gives and a cell cannot write: the end of the mandate then running. -/
def restOfMandate : Blocker :=
  .human eThird "por lo que resta del presente mandato"
    "The text gives the answer: the first President serves for the rest of the mandate then \
    running, that of the ninth legislature. That time has no fixed length in the text, and a \
    cell writes a term only as a length. Core has no kind for an answer the text gives and a \
    cell cannot write, so `human` stands in for it."

/-- How long a President elected to replace another serves, until the electoral law. -/
def replacementLength : Blocker :=
  .human a131new "elige al nuevo Presidente de la República"
    "Whether the new President serves a period of five years of their own, under article 126, \
    or only what is left of the period of the President they replace. The article gives no \
    period."

/-- How long a President elected to replace another serves, under the electoral law. -/
def replacementElectoral : Blocker :=
  .human e13 "cargos de dirección a elegir dentro de los órganos del Poder Popular"
    "Whether the new President serves a period of five years of their own, under article 126 of \
    the Constitution, or only what is left of the mandate of the deputies, under this article. \
    Article 238 sends the filling of the vacancy to the law's procedures and gives no period, \
    and this article does not say whether the President of the Republic is one of the offices \
    it speaks of."

/-- How long a President elected to replace another serves, since the Ley No. 136/2020. -/
def replacementSince2020 : Blocker :=
  .human p8 "por un período de cinco años"
    "Whether the five years are also those of a President elected to replace another. The \
    article repeats article 126 of the Constitution and does not speak of that case; articles \
    13 and 14 order the election and give no period; and article 13.1 of the Ley Electoral, \
    which gives the offices of direction within the organs of People's Power the period of the \
    mandate of their members, does not say whether the President of the Republic is one of \
    them."

/-- Whether a time in office that may be shorter than five years is one of the two periods. -/
def shortCounts : Blocker :=
  .human a126limit "hasta dos períodos consecutivos"
    "Whether a time in office that began in the first election or in the replacement of another \
    President counts as one of the two periods, if it is shorter than five years. The article \
    does not say."

/-- An end the text gives and a cell cannot write: the election of a successor. -/
def untilSuccessor : Blocker :=
  .human a132 "hasta la elección de sus sucesores"
    "The text gives the answer: the five years of article 126, and then the time until the \
    National Assembly elects a successor. That time has no fixed length in the text, and a cell \
    writes a term only as a length. Core has no kind for an answer the text gives and a cell \
    cannot write, so `human` stands in for it."

/-- An end the text gives and a cell cannot write: the election after both absences. -/
def untilElection : Blocker :=
  .human a131interim "Hasta tanto se realice la elección"
    "The text gives the answer: the interim holder serves until the National Assembly elects a \
    President. That time has no fixed length in the text, and a cell writes a term only as a \
    length. Core has no kind for an answer the text gives and a cell cannot write, so `human` \
    stands in for it."

/-- A maximum the text gives and a cell cannot write: the interim holder's 180 days. -/
def interimMaximum : Blocker :=
  .human p14days "un período de tiempo no mayor a ciento ochenta días"
    "The text gives the answer: the interim holder serves until the National Assembly elects a \
    President, and for no more than 180 days. The text gives a maximum and not a length, and \
    the answer has no form for a maximum, so `human` stands in for it."

/-- Whether an interim time in office is one of the two periods. -/
def interimCounts : Blocker :=
  .human a126limit "hasta dos períodos consecutivos"
    "Whether the time for which the President of the National Assembly holds the office in the \
    interim counts as one of the two periods. The article does not say."

/-- The law that article 131 leaves the procedure to, before the Ley Electoral of 2019. -/
def lawBefore2019 : Blocker :=
  .gap "any law that regulated, under article 131 of the Constitution of 2019, the procedure to \
    replace the President of the Republic on a day from 10 April to 12 July 2019, the Ley No. \
    72, “Ley Electoral”, of 29 October 1992 among them, so far as it was in force, for what it \
    says of the time that a new President or an interim President serves, and which the text \
    mirror does not hold"

/-- The law that article 131 leaves the procedure to, before the Ley No. 136/2020. -/
def lawBefore2020 : Blocker :=
  .gap "any law other than the Ley No. 127, “Ley Electoral”, that regulated, under article 131 \
    of the Constitution of 2019, the procedure to replace the President of the Republic on a \
    day from 13 July 2019 to 23 December 2020, so far as it was in force, for what it says of \
    the time that a new President or an interim President serves, and which the text mirror \
    does not hold"

/-- A person who served one period and would return after a break, before the electoral law. -/
def broken1 : Exception Local Answer :=
  { name := "broken-service"
    summary := "A person who served one period as President, left the office, and would serve \
      again."
    basis := [a125, a126term, a126limit]
    applies := fun _ l => l.brokenService && l.holding == .elected
    outcome := fun _ _ =>
      .determined
        { term := .determined { count := 5, unit := .year } [a126term]
          limit := .undetermined [afterBreak] }
        [a125, a126term, a126limit] }

/-- A person who served one period and would return after a break, since the electoral law. -/
def broken2 : Exception Local Answer :=
  { name := "broken-service"
    summary := "A person who served one period as President, left the office, and would serve \
      again."
    basis := [a125, a126term, a126limit, e11]
    applies := fun _ l => l.brokenService && l.holding == .elected
    outcome := fun _ _ =>
      .determined
        { term := .determined { count := 5, unit := .year } [a126term]
          limit := .undetermined [returnAfterBreak] }
        [a125, a126term, a126limit, e11] }

/-- The President elected in the first election, before the electoral law. -/
def first1 : Exception Local Answer :=
  { name := "first-election"
    summary := "The President elected in the first election, by the Assembly then sitting."
    basis := [a125, a126term, a126limit, special1, transitional2]
    applies := fun _ l => l.holding == .firstElection
    outcome := fun _ l =>
      .determined
        { term := .undetermined [firstLength]
          limit :=
            if l.brokenService then .undetermined [shortCounts, afterBreak]
            else .undetermined [shortCounts] }
        [a125, a126term, a126limit, special1, transitional2] }

/-- The President elected in the first election, since the electoral law gave the time. -/
def first2 : Exception Local Answer :=
  { name := "first-election"
    summary := "The President elected in the first election, by the Assembly then sitting."
    basis := [a125, a126limit, special1, transitional2, eThird]
    applies := fun _ l => l.holding == .firstElection
    outcome := fun _ l =>
      .determined
        { term := .undetermined [restOfMandate]
          limit :=
            if l.brokenService then .undetermined [shortCounts, returnAfterBreak]
            else .undetermined [shortCounts] }
        [a125, a126limit, special1, transitional2, eThird] }

/-- A President elected to replace another, before the electoral law. -/
def replacement1 : Exception Local Answer :=
  { name := "replacement-president"
    summary := "A President elected to replace one whose absence is definitive."
    basis := [a125, a126term, a126limit, a131new, a131law]
    applies := fun _ l => l.holding == .replacement
    outcome := fun _ l =>
      .determined
        { term := .undetermined [replacementLength, lawBefore2019]
          limit :=
            if l.brokenService then .undetermined [shortCounts, afterBreak, lawBefore2019]
            else .undetermined [shortCounts, lawBefore2019] }
        [a125, a126term, a126limit, a131new, a131law] }

/-- A President elected to replace another, since the electoral law. -/
def replacement2 : Exception Local Answer :=
  { name := "replacement-president"
    summary := "A President elected to replace one whose absence is definitive."
    basis := [a125, a126term, a126limit, a131new, a131law, e13, e238]
    applies := fun _ l => l.holding == .replacement
    outcome := fun _ l =>
      .determined
        { term := .undetermined [replacementElectoral, lawBefore2020]
          limit :=
            if l.brokenService then .undetermined [shortCounts, returnAfterBreak, lawBefore2020]
            else .undetermined [shortCounts, lawBefore2020] }
        [a125, a126term, a126limit, a131new, a131law, e13, e238] }

/-- A President elected to replace another, since the Ley No. 136/2020. -/
def replacement3 : Exception Local Answer :=
  { name := "replacement-president"
    summary := "A President elected to replace one whose absence is definitive."
    basis := [a125, a126limit, a131new, e13, e238, p8, p13days]
    applies := fun _ l => l.holding == .replacement
    outcome := fun _ l =>
      .determined
        { term := .undetermined [replacementSince2020]
          limit :=
            if l.brokenService then .undetermined [shortCounts, returnAfterBreak]
            else .undetermined [shortCounts] }
        [a125, a126limit, a131new, e13, e238, p8, p13days] }

/-- A President whose five years are over and whose successor is not elected yet, before the
electoral law. -/
def keptOn1 : Exception Local Answer :=
  { name := "kept-on"
    summary := "A President whose five years are over, until a successor is elected."
    basis := [a125, a126term, a126limit, a132]
    applies := fun _ l => l.holding == .keptOn
    outcome := fun _ l =>
      .determined
        { term := .undetermined [untilSuccessor]
          limit :=
            if l.brokenService then .undetermined [afterBreak]
            else .determined (.total 2) [a126limit] }
        [a125, a126term, a126limit, a132] }

/-- A President whose five years are over and whose successor is not elected yet, since the
electoral law. -/
def keptOn2 : Exception Local Answer :=
  { name := "kept-on"
    summary := "A President whose five years are over, until a successor is elected."
    basis := [a125, a126term, a126limit, a132]
    applies := fun _ l => l.holding == .keptOn
    outcome := fun _ l =>
      .determined
        { term := .undetermined [untilSuccessor]
          limit :=
            if l.brokenService then .undetermined [returnAfterBreak]
            else .determined (.total 2) [a126limit] }
        [a125, a126term, a126limit, a132] }

/-- A President whose five years are over and whose successor is not elected yet, since the Ley No.
136/2020. -/
def keptOn3 : Exception Local Answer :=
  { name := "kept-on"
    summary := "A President whose five years are over, until a successor is elected."
    basis := [a125, a126term, a126limit, a132, p10]
    applies := fun _ l => l.holding == .keptOn
    outcome := fun _ l =>
      .determined
        { term := .undetermined [untilSuccessor]
          limit :=
            if l.brokenService then .undetermined [returnAfterBreak]
            else .determined (.total 2) [a126limit] }
        [a125, a126term, a126limit, a132, p10] }

/-- The President of the National Assembly, while both offices are vacant, before the electoral
law. -/
def interim1 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who holds the office in the interim."
    basis := [a125, a126limit, a131interim, a131law]
    applies := fun _ l => l.holding == .interim
    outcome := fun _ l =>
      .determined
        { term := .undetermined [untilElection, lawBefore2019]
          limit :=
            if l.brokenService then .undetermined [interimCounts, afterBreak, lawBefore2019]
            else .undetermined [interimCounts, lawBefore2019] }
        [a125, a126limit, a131interim, a131law] }

/-- The President of the National Assembly, while both offices are vacant, since the electoral law.
-/
def interim2 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who holds the office in the interim."
    basis := [a125, a126limit, a131interim, a131law]
    applies := fun _ l => l.holding == .interim
    outcome := fun _ l =>
      .determined
        { term := .undetermined [untilElection, lawBefore2020]
          limit :=
            if l.brokenService then .undetermined [interimCounts, returnAfterBreak, lawBefore2020]
            else .undetermined [interimCounts, lawBefore2020] }
        [a125, a126limit, a131interim, a131law] }

/-- The President of the National Assembly, while both offices are vacant, since the Ley No.
136/2020. -/
def interim3 : Exception Local Answer :=
  { name := "interim-president"
    summary := "The President of the National Assembly, who holds the office in the interim."
    basis := [a125, a126limit, a131interim, p14, p14days]
    applies := fun _ l => l.holding == .interim
    outcome := fun _ l =>
      .determined
        { term := .undetermined [interimMaximum]
          limit :=
            if l.brokenService then .undetermined [interimCounts, returnAfterBreak]
            else .undetermined [interimCounts] }
        [a125, a126limit, a131interim, p14, p14days] }

/-- From the Constitution's first day to the day before the Ley Electoral of 2019. -/
def beforeElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "presidential-period"
        summary := "A President elected for five years, whose periods follow one another."
        basis := [a125, a126term, a126limit]
        outcome := fun _ _ =>
          .determined
            { term := .determined { count := 5, unit := .year } [a126term]
              limit := .determined (.total 2) [a126limit] }
            [a125, a126term, a126limit] }
    exceptions := [broken1, first1, replacement1, keptOn1, interim1] }

/-- From the Ley Electoral of 2019 to the day before the Ley No. 136/2020. -/
def underElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "presidential-period"
        summary := "A President elected for five years, whose periods follow one another."
        basis := [a125, a126term, a126limit, e11]
        outcome := fun _ _ =>
          .determined
            { term := .determined { count := 5, unit := .year } [a126term]
              limit := .determined (.total 2) [a126limit, e11] }
            [a125, a126term, a126limit, e11] }
    exceptions := [broken2, first2, replacement2, keptOn2, interim2] }

/-- Since the Ley No. 136/2020, on the President and the Vice President. -/
def sinceLaw136 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 24 } }
    general :=
      { name := "presidential-period"
        summary := "A President elected for five years, whose periods follow one another."
        basis := [a125, a126term, p8, a126limit, e11, p11]
        outcome := fun _ _ =>
          .determined
            { term := .determined { count := 5, unit := .year } [a126term, p8]
              limit := .determined (.total 2) [a126limit, e11, p11] }
            [a125, a126term, p8, a126limit, e11, p11] }
    exceptions := [broken2, first2, replacement3, keptOn3, interim3] }

/-- Cuba's head-of-state term-limit cell. The standard President is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { holding := .elected, brokenService := false }
    versions := [beforeElectoralLaw, underElectoralLaw, sinceLaw136] }

end OWL.World.CU.Cells.GovHeadOfStateTermLimit
