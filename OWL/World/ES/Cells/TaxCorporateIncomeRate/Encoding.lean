import OWL.World.ES.Cells.TaxCorporateIncomeRate.Local

/-!
# Spain's corporate income tax rate: the encoding

The Law 27/2014 on the corporate income tax came into force on 1 January 2015 and applies to the
tax periods that begin from that day, by its twelfth final provision, so the cell's date is the
first day of the company's tax period. Article 29.1 sets the general rate at 25 per cent, and for
the periods that begin in 2015 the thirty-fourth transitional provision sets it at 28 per cent.
Exceptions give other rates to credit institutions and hydrocarbon companies, by article 29.6; to
new companies, by article 29.1; to the companies of letters j) and k) of the thirty-fourth
transitional provision in 2015; to companies whose turnover was under 1 million euros, from 2023;
and to the companies of article 101, from 2025, at rates that the forty-fourth transitional
provision steps down to 2028. Where two exceptions meet and no text says which prevails, an
exception of its own leaves the point to a person.

The text mirror dates the wording of article 29 of 2024 and the forty-fourth transitional
provision from 22 December 2024. A reader of the official gazette found that they apply to the tax
periods that begin from 1 January 2025, so for the periods that begin from 22 to 31 December 2024
the cell cites the wording of 2023, and the rates that the wording of 2024 changes are a gap.
-/

namespace OWL.World.ES.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- Law 27/2014, twelfth final provision: in force on 1 January 2015, for the tax periods that
begin from that day. -/
def f12 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-final-duodecima"
    version := "2015-01-01", language := "es"
    quote := "La presente Ley entrará en vigor el día 1 de enero de 2015 y será de aplicación a \
      los períodos impositivos que se inicien a partir de la expresada fecha" }

/-- Law 27/2014, article 29.1, as first worded: the general rate. -/
def a29y2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "El tipo general de gravamen para los contribuyentes de este Impuesto será el 25 por \
      ciento." }

/-- Law 27/2014, article 29.1, as first worded: new companies. -/
def a29newY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "No obstante, las entidades de nueva creación que realicen actividades económicas \
      tributarán, en el primer período impositivo en que la base imponible resulte positiva y en \
      el siguiente, al tipo del 15 por ciento, excepto si, de acuerdo con lo previsto en este \
      artículo, deban tributar a un tipo inferior." }

/-- Law 27/2014, article 29.6, as first worded: credit institutions and hydrocarbon companies. -/
def a29sixY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Tributarán al tipo del 30 por ciento las entidades de crédito, así como las \
      entidades que se dediquen a la exploración, investigación y explotación de yacimientos y \
      almacenamientos subterráneos de hidrocarburos en los términos establecidos en la Ley \
      34/1998, de 7 de octubre, del sector de hidrocarburos." }

/-- Law 27/2014, article 29.1, from 1 January 2023: the general rate, and 23 per cent under 1
million euros. -/
def a29y2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "El tipo general de gravamen para los contribuyentes de este Impuesto será el 25 por \
      ciento, excepto para las entidades cuyo importe neto de la cifra de negocios del período \
      impositivo inmediato anterior sea inferior a 1 millón de euros que será el 23 por ciento." }

/-- Law 27/2014, article 29.1, from 1 January 2023: new companies. -/
def a29newY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "No obstante, las entidades de nueva creación que realicen actividades económicas \
      tributarán, en el primer período impositivo en que la base imponible resulte positiva y en \
      el siguiente, al tipo del 15 por ciento, excepto si, de acuerdo con lo previsto en este \
      artículo, deban tributar a un tipo inferior." }

/-- Law 27/2014, article 29.6, from 1 January 2023. -/
def a29sixY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Tributarán al tipo del 30 por ciento las entidades de crédito, así como las \
      entidades que se dediquen a la exploración, investigación y explotación de yacimientos y \
      almacenamientos subterráneos de hidrocarburos en los términos establecidos en la Ley \
      34/1998, de 7 de octubre, del sector de hidrocarburos." }

/-- Law 27/2014, article 29.1, in the wording that the mirror dates 22 December 2024: the general
rate, and the scale under 1 million euros. -/
def a29y2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "El tipo general de gravamen para los contribuyentes de este Impuesto será el 25 por \
      ciento, excepto para las entidades cuyo importe neto de la cifra de negocios del período \
      impositivo inmediato anterior sea inferior a 1 millón de euros que aplicarán los tipos que \
      se indican en la siguiente escala, salvo que de acuerdo con lo previsto en este artículo \
      deban tributar a un tipo diferente del general: a) Por la parte de base imponible \
      comprendida entre 0 y 50.000 euros, al tipo del 17 por ciento. b) Por la parte de base \
      imponible restante, al tipo del 20 por ciento." }

/-- Law 27/2014, article 29.1, in the wording that the mirror dates 22 December 2024: the
companies of article 101. -/
def a29reducedY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "No obstante, las entidades que cumplan las previsiones previstas en el artículo 101 \
      de esta ley tributarán al tipo del 20 por ciento, excepto si de acuerdo con lo previsto en \
      este artículo deban tributar a un tipo diferente del general." }

/-- Law 27/2014, article 29.1, in the wording that the mirror dates 22 December 2024: new
companies. -/
def a29newY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Finalmente, las entidades de nueva creación que realicen actividades económicas \
      tributarán, en el primer período impositivo en que la base imponible resulte positiva y en \
      el siguiente, al tipo del 15 por ciento, excepto si, de acuerdo con lo previsto en este \
      artículo, deban tributar a un tipo inferior." }

/-- Law 27/2014, article 29.6, in the wording that the mirror dates 22 December 2024. -/
def a29sixY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Tributarán al tipo del 30 por ciento las entidades de crédito, así como las \
      entidades que se dediquen a la exploración, investigación y explotación de yacimientos y \
      almacenamientos subterráneos de hidrocarburos en los términos establecidos en la Ley \
      34/1998, de 7 de octubre, del sector de hidrocarburos." }

/-- Law 27/2014, article 101.1: the companies of the article. -/
def a101 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-101", version := "2015-01-01"
    language := "es"
    quote := "Los incentivos fiscales establecidos en este capítulo se aplicarán siempre que el \
      importe neto de la cifra de negocios habida en el período impositivo inmediato anterior sea \
      inferior a 10 millones de euros." }

/-- Law 27/2014, thirty-fourth transitional provision: for the tax periods that begin in 2015. -/
def dt34 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien dentro del año 2015, se \
      aplicarán las siguientes especialidades:" }

/-- The thirty-fourth transitional provision, letter i): the general rate of 2015. -/
def dt34i : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "El tipo general de gravamen establecido en el primer párrafo del apartado 1 del \
      artículo 29 de esta Ley será del 28 por ciento." }

/-- The thirty-fourth transitional provision, letter i): hydrocarbon companies in 2015. -/
def dt34hydro : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "Las entidades que se dediquen a la exploración, investigación y explotación de \
      yacimientos y almacenamientos subterráneos de hidrocarburos en los términos establecidos en \
      la Ley 34/1998, de 7 de octubre, del sector de hidrocarburos, tributarán al tipo de \
      gravamen del 33 por ciento." }

/-- The thirty-fourth transitional provision, letter j): the companies of article 101 in 2015. -/
def dt34j : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "Las entidades que cumplan los requisitos establecidos en el artículo 101 de esta Ley \
      tributarán con arreglo a la siguiente escala, excepto si de acuerdo con lo previsto en el \
      artículo 29 de esta Ley deban tributar a un tipo diferente del general: 1.º Por la parte de \
      base imponible comprendida entre 0 y 300.000 euros, al tipo del 25 por ciento. 2.º Por la \
      parte de base imponible restante, al tipo del 28 por ciento." }

/-- The thirty-fourth transitional provision, letter k): turnover and staff in 2015. -/
def dt34k : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "Las entidades cuyo importe neto de la cifra de negocios habida en los períodos \
      impositivos iniciados en 2015 sea inferior a 5 millones de euros y la plantilla media en los \
      mismos sea inferior a 25 empleados, tributarán al tipo de gravamen del 25 por ciento." }

/-- Law 27/2014, forty-fourth transitional provision, paragraph 1: the tax periods that begin in
2025. -/
def dt44y2025 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien dentro del año 2025, a \
      efectos de lo dispuesto en el artículo 29.1 de la LIS, se aplicarán las siguientes \
      especialidades:" }

/-- The forty-fourth transitional provision, paragraph 1 a): the scale of 2025. -/
def dt44microY2025 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Las entidades cuyo importe neto de la cifra de negocios del período impositivo \
      inmediato anterior sea inferior a 1 millón de euros, aplicarán la siguiente escala, salvo \
      que deban tributar a un tipo diferente del general: i) Por la parte de base imponible \
      comprendida entre 0 y 50.000 euros, al tipo del 21 por ciento. ii) Por la parte de base \
      imponible restante, al tipo del 22 por ciento." }

/-- The forty-fourth transitional provision, paragraph 1 b): the companies of article 101 in
2025. -/
def dt44reducedY2025 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Las entidades que cumplan las previsiones previstas en el artículo 101 de esta ley \
      tributarán al 24 %, salvo que deban tributar a un tipo diferente del general." }

/-- The forty-fourth transitional provision, paragraph 2: the tax periods that begin in 2026. -/
def dt44y2026 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien dentro del año 2026, a \
      efectos de lo dispuesto en el artículo 29.1 de la LIS, se aplicarán las siguientes \
      especialidades:" }

/-- The forty-fourth transitional provision, paragraph 2 a): the scale of 2026. -/
def dt44microY2026 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Las entidades cuyo importe neto de la cifra de negocios del período impositivo \
      inmediato anterior sea inferior a 1 millón de euros, aplicarán la siguiente escala, salvo \
      que deban tributar a un tipo diferente del general: i) Por la parte de base imponible \
      comprendida entre 0 y 50.000 euros, al tipo del 19 por ciento. ii) Por la parte de base \
      imponible restante, al tipo del 21 por ciento." }

/-- The forty-fourth transitional provision, paragraph 2 b): the companies of article 101 in
2026. -/
def dt44reducedY2026 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Las entidades que cumplan las previsiones previstas en el artículo 101 de esta ley \
      tributarán al 23 %, salvo que deban tributar a un tipo diferente del general." }

/-- The forty-fourth transitional provision, paragraph 3: the companies of article 101 in 2027. -/
def dt44y2027 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien dentro del año 2027, a \
      efectos de lo dispuesto en el artículo 29.1 de la LIS, las entidades que cumplan las \
      previsiones previstas en el artículo 101 de esta ley tributarán al 22 %, salvo que deban \
      tributar a un tipo diferente del general." }

/-- The forty-fourth transitional provision, paragraph 4: the companies of article 101 in 2028. -/
def dt44y2028 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-cuarta"
    version := "2024-12-22", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien dentro del año 2028, a \
      efectos de lo dispuesto en el artículo 29.1 de la LIS, las entidades que cumplan las \
      previsiones previstas en el artículo 101 de esta ley tributarán al 21 %, salvo que deban \
      tributar a un tipo diferente del general." }

/-- 15 per cent, on the whole taxable base. -/
def pct15 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 15, den := 100 } }]
        marginal := false } }

/-- 20 per cent, on the whole taxable base. -/
def pct20 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 20, den := 100 } }]
        marginal := false } }

/-- 21 per cent, on the whole taxable base. -/
def pct21 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } }]
        marginal := false } }

/-- 22 per cent, on the whole taxable base. -/
def pct22 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 22, den := 100 } }]
        marginal := false } }

/-- 23 per cent, on the whole taxable base. -/
def pct23 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 23, den := 100 } }]
        marginal := false } }

/-- 24 per cent, on the whole taxable base. -/
def pct24 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 24, den := 100 } }]
        marginal := false } }

/-- 25 per cent, on the whole taxable base. -/
def pct25 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } }]
        marginal := false } }

/-- 28 per cent, on the whole taxable base. -/
def pct28 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 28, den := 100 } }]
        marginal := false } }

/-- 30 per cent, on the whole taxable base. -/
def pct30 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 30, den := 100 } }]
        marginal := false } }

/-- 33 per cent, on the whole taxable base. -/
def pct33 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 33, den := 100 } }]
        marginal := false } }

/-- Letter j) in 2015: 25 per cent of the first 300,000 euros, and 28 per cent of the rest. -/
def scale2015 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } },
            { above := { minor := 30000000, currency := "EUR" }
              rate := { num := 28, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros in 2025: 21 per cent of the first 50,000 euros, and 22 per cent of the
rest. -/
def scale2025 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }, rate := { num := 22, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros in 2026: 19 per cent of the first 50,000 euros, and 21 per cent of the
rest. -/
def scale2026 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 19, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }, rate := { num := 21, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros from 2027: 17 per cent of the first 50,000 euros, and 20 per cent of
the rest. -/
def scale2027 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 17, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }, rate := { num := 20, den := 100 } }]
        marginal := true } }

/-- The Law 7/2024, which the mirror does not hold, says from which tax periods the wording of
2024 applies. -/
def law2024 : Blocker :=
  .gap "the Law 7/2024, published as the gazette entry BOE-A-2024-26694, which gave article 29.1 \
    of the Law 27/2014 the wording that the text mirror dates 22 December 2024, with the \
    forty-fourth transitional provision, and says from which tax periods they apply, and which \
    the text mirror does not hold"

/-- Whether a new credit institution or hydrocarbon company pays 15 per cent, as first worded. -/
def newSectorY2015 : Blocker :=
  .human a29newY2015 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that is a credit institution or a hydrocarbon company pays the 15 per \
      cent of article 29.1 or the rate of its kind: the clause says the 15 per cent yields only to \
      a lower rate under the article, and article 29.6 sets its rate for those kinds without any \
      reservation."

/-- The same point, from 1 January 2023. -/
def newSectorY2023 : Blocker :=
  .human a29newY2023 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that is a credit institution or a hydrocarbon company pays the 15 per \
      cent of article 29.1 or the rate of its kind: the clause says the 15 per cent yields only to \
      a lower rate under the article, and article 29.6 sets its rate for those kinds without any \
      reservation."

/-- The same point, in the wording that the mirror dates 22 December 2024. -/
def newSectorY2024 : Blocker :=
  .human a29newY2024 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that is a credit institution or a hydrocarbon company pays the 15 per \
      cent of article 29.1 or the rate of its kind: the clause says the 15 per cent yields only to \
      a lower rate under the article, and article 29.6 sets its rate for those kinds without any \
      reservation."

/-- In 2015, whether a company of both letter j) and letter k) pays the scale or 25 per cent. -/
def kScale : Blocker :=
  .human dt34j "excepto si de acuerdo con lo previsto en el artículo 29 de esta Ley deban tributar \
    a un tipo diferente del general"
    "Whether a company that meets both letter j) and letter k) of the thirty-fourth transitional \
      provision pays the scale of letter j) or the 25 per cent of letter k): letter j) yields only \
      to rates of article 29, and letter k) says nothing of the other rates."

/-- In 2015, whether a credit institution under letter k) pays 25 or 30 per cent. -/
def kCredit : Blocker :=
  .human dt34k "tributarán al tipo de gravamen del 25 por ciento"
    "Whether a credit institution that meets letter k) of the thirty-fourth transitional provision \
      pays its 25 per cent or the 30 per cent of article 29.6: neither says which prevails."

/-- In 2015, whether a hydrocarbon company under letter k) pays 25 or 33 per cent. -/
def kHydro : Blocker :=
  .human dt34k "tributarán al tipo de gravamen del 25 por ciento"
    "Whether a hydrocarbon company that meets letter k) of the thirty-fourth transitional \
      provision pays its 25 per cent or the 33 per cent that letter i) of the same provision sets \
      for such companies: neither says which prevails."

/-- In 2015, whether a new company under letter k) pays 15 or 25 per cent. -/
def kNew : Blocker :=
  .human a29newY2015 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that meets letter k) of the thirty-fourth transitional provision pays \
      the 15 per cent of article 29.1 or the 25 per cent of letter k): the clause yields only to a \
      lower rate under the article, and letter k) says nothing of the other rates."

/-- In 2015, a credit institution, not new and not under letter k): 30 per cent. -/
def creditIn2015 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company and does not meet letter k)."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .credit && !l.newCompany && !l.letterK
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- In 2015, a hydrocarbon company, not new and not under letter k): 33 per cent. -/
def hydroIn2015 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company and does not meet letter k)."
    basis := [dt34, dt34hydro]
    applies := fun _ l => l.sector == .hydrocarbons && !l.newCompany && !l.letterK
    outcome := fun _ _ => .determined pct33 [dt34, dt34hydro] }

/-- In 2015, a new company of no sector that article 29.6 names, not under letter k): 15 per
cent. -/
def newIn2015 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      in no sector of article 29.6, that does not meet letter k)."
    basis := [a29newY2015]
    applies := fun _ l => l.newCompany && l.sector == .general && !l.letterK
    outcome := fun _ _ => .determined pct15 [a29newY2015] }

/-- In 2015, a new company that is a credit institution or a hydrocarbon company, not under
letter k): left to a person. -/
def newSectorIn2015 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company and does not \
      meet letter k)."
    basis := [a29newY2015, a29sixY2015, dt34hydro]
    applies := fun _ l => l.newCompany && l.sector != .general && !l.letterK
    outcome := fun _ _ => .undetermined [newSectorY2015] }

/-- In 2015, a company of article 101, under the general rate otherwise and not under letter k):
the scale of letter j). -/
def reducedIn2015 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that no rate of article 29 other than the general one \
      reaches, and that does not meet letter k)."
    basis := [dt34, dt34j]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && !l.newCompany && !l.letterK
    outcome := fun _ _ => .determined scale2015 [dt34, dt34j] }

/-- In 2015, a company of letter k) that no other exception reaches: 25 per cent. -/
def letterKIn2015 : Exception Local Answer :=
  { name := "letter-k"
    summary := "A company that meets letter k), is not new, is in no sector of article 29.6 and \
      does not meet article 101."
    basis := [dt34, dt34k]
    applies := fun _ l =>
      l.letterK && l.sector == .general && !l.newCompany && l.turnover == .large
    outcome := fun _ _ => .determined pct25 [dt34, dt34k] }

/-- In 2015, a company of both letter k) and article 101: left to a person. -/
def kReducedIn2015 : Exception Local Answer :=
  { name := "letter-k-and-reduced-size"
    summary := "A company that meets letter k) and article 101, is not new and is in no sector of \
      article 29.6."
    basis := [dt34j, dt34k]
    applies := fun _ l =>
      l.letterK && l.sector == .general && !l.newCompany && l.turnover != .large
    outcome := fun _ _ => .undetermined [kScale] }

/-- In 2015, a credit institution under letter k), not new: left to a person. -/
def kCreditIn2015 : Exception Local Answer :=
  { name := "letter-k-and-credit"
    summary := "A credit institution that meets letter k) and is not new."
    basis := [dt34k, a29sixY2015]
    applies := fun _ l => l.letterK && l.sector == .credit && !l.newCompany
    outcome := fun _ l =>
      if l.turnover == .large then .undetermined [kCredit]
      else .undetermined [kCredit, kScale] }

/-- In 2015, a hydrocarbon company under letter k), not new: left to a person. -/
def kHydroIn2015 : Exception Local Answer :=
  { name := "letter-k-and-hydrocarbons"
    summary := "A hydrocarbon company that meets letter k) and is not new."
    basis := [dt34k, dt34hydro]
    applies := fun _ l => l.letterK && l.sector == .hydrocarbons && !l.newCompany
    outcome := fun _ l =>
      if l.turnover == .large then .undetermined [kHydro]
      else .undetermined [kHydro, kScale] }

/-- In 2015, a new company under letter k): left to a person, with every point its sector and
turnover add. -/
def kNewIn2015 : Exception Local Answer :=
  { name := "new-and-letter-k"
    summary := "A new company that meets letter k)."
    basis := [a29newY2015, dt34k]
    applies := fun _ l => l.newCompany && l.letterK
    outcome := fun _ l =>
      if l.sector == .credit then
        (if l.turnover == .large then .undetermined [kNew, newSectorY2015, kCredit]
          else .undetermined [kNew, newSectorY2015, kCredit, kScale])
      else if l.sector == .hydrocarbons then
        (if l.turnover == .large then .undetermined [kNew, newSectorY2015, kHydro]
          else .undetermined [kNew, newSectorY2015, kHydro, kScale])
      else (if l.turnover == .large then .undetermined [kNew] else .undetermined [kNew, kScale]) }

/-- From 2016 to 2022, a credit institution that is not new: 30 per cent. -/
def creditFrom2016 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .credit && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- From 2016 to 2022, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2016 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .hydrocarbons && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- From 2016 to 2022, a new company of no sector that article 29.6 names: 15 per cent. -/
def newFrom2016 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      in no sector of article 29.6."
    basis := [a29newY2015]
    applies := fun _ l => l.newCompany && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2015] }

/-- From 2016 to 2022, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2016 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2015, a29sixY2015]
    applies := fun _ l => l.newCompany && l.sector != .general
    outcome := fun _ _ => .undetermined [newSectorY2015] }

/-- From 2023, a credit institution that is not new: 30 per cent. -/
def creditFrom2023 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2023]
    applies := fun _ l => l.sector == .credit && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2023] }

/-- From 2023, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2023 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2023]
    applies := fun _ l => l.sector == .hydrocarbons && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2023] }

/-- From 2023, a new company of no sector that article 29.6 names: 15 per cent. -/
def newFrom2023 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      in no sector of article 29.6."
    basis := [a29newY2023]
    applies := fun _ l => l.newCompany && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2023] }

/-- From 2023, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2023 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2023, a29sixY2023]
    applies := fun _ l => l.newCompany && l.sector != .general
    outcome := fun _ _ => .undetermined [newSectorY2023] }

/-- From 2023 to 21 December 2024, a company under 1 million euros: 23 per cent, as part of the
general rate. -/
def microFrom2023 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros."
    basis := [a29y2023]
    applies := fun _ l => l.turnover == .micro
    outcome := fun _ _ => .determined pct23 [a29y2023] }

/-- From 22 to 31 December 2024, a company under 1 million euros or of article 101 that no other
exception reaches: the wording of 2024 changed its rate from a day the mirror cannot show. -/
def smallLate2024 : Exception Local Answer :=
  { name := "under-one-million-or-reduced-size"
    summary := "A company under 1 million euros or of article 101 that is not new and is in no \
      sector of article 29.6."
    basis := [a29y2023, a101]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .undetermined [law2024] }

/-- The 23 per cent is written as the general rate, which article 29.6 displaces for credit
institutions. -/
def creditOverMicro : Precedence :=
  { prevails := "credit-institution", over := "under-one-million"
    basis := [a29y2023, a29sixY2023] }

/-- The 23 per cent is written as the general rate, which article 29.6 displaces for hydrocarbon
companies. -/
def hydroOverMicro : Precedence :=
  { prevails := "hydrocarbons", over := "under-one-million", basis := [a29y2023, a29sixY2023] }

/-- The new-company paragraph follows the 23 per cent with "No obstante". -/
def newOverMicro : Precedence :=
  { prevails := "new-company", over := "under-one-million", basis := [a29y2023, a29newY2023] }

/-- A new credit institution or hydrocarbon company pays 15 per cent or the rate of its kind, and
either displaces the 23 per cent. -/
def newSectorOverMicro : Precedence :=
  { prevails := "new-in-article-29-6", over := "under-one-million"
    basis := [a29y2023, a29newY2023, a29sixY2023] }

/-- From 2025, a credit institution that is not new: 30 per cent. -/
def creditFrom2025 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2024]
    applies := fun _ l => l.sector == .credit && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2024] }

/-- From 2025, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2025 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2024]
    applies := fun _ l => l.sector == .hydrocarbons && !l.newCompany
    outcome := fun _ _ => .determined pct30 [a29sixY2024] }

/-- From 2025, a new company of no sector that article 29.6 names: 15 per cent. -/
def newFrom2025 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      in no sector of article 29.6."
    basis := [a29newY2024]
    applies := fun _ l => l.newCompany && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2024] }

/-- From 2025, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2025 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2024, a29sixY2024]
    applies := fun _ l => l.newCompany && l.sector != .general
    outcome := fun _ _ => .undetermined [newSectorY2024] }

/-- In 2025, a company under 1 million euros that no other rate of article 29 reaches: 21 per
cent of the first 50,000 euros and 22 per cent of the rest. -/
def microIn2025 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is in no sector of article 29.6."
    basis := [dt44y2025, dt44microY2025]
    applies := fun _ l => l.turnover == .micro && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined scale2025 [dt44y2025, dt44microY2025] }

/-- In 2025, a company of article 101 that no other rate of article 29 reaches: 24 per cent. -/
def reducedIn2025 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is in no sector of article 29.6."
    basis := [dt44y2025, dt44reducedY2025]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined pct24 [dt44y2025, dt44reducedY2025] }

/-- In 2026, a company under 1 million euros that no other rate of article 29 reaches: 19 per
cent of the first 50,000 euros and 21 per cent of the rest. -/
def microIn2026 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is in no sector of article 29.6."
    basis := [dt44y2026, dt44microY2026]
    applies := fun _ l => l.turnover == .micro && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined scale2026 [dt44y2026, dt44microY2026] }

/-- In 2026, a company of article 101 that no other rate of article 29 reaches: 23 per cent. -/
def reducedIn2026 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is in no sector of article 29.6."
    basis := [dt44y2026, dt44reducedY2026]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined pct23 [dt44y2026, dt44reducedY2026] }

/-- From 2027, a company under 1 million euros that no other rate of article 29 reaches: 17 per
cent of the first 50,000 euros and 20 per cent of the rest. -/
def microFrom2027 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is in no sector of article 29.6."
    basis := [a29y2024]
    applies := fun _ l => l.turnover == .micro && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined scale2027 [a29y2024] }

/-- In 2027, a company of article 101 that no other rate of article 29 reaches: 22 per cent. -/
def reducedIn2027 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is in no sector of article 29.6."
    basis := [dt44y2027]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined pct22 [dt44y2027] }

/-- In 2028, a company of article 101 that no other rate of article 29 reaches: 21 per cent. -/
def reducedIn2028 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is in no sector of article 29.6."
    basis := [dt44y2028]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined pct21 [dt44y2028] }

/-- From 2029, a company of article 101 that no other rate of article 29 reaches: 20 per cent. -/
def reducedFrom2029 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is in no sector of article 29.6."
    basis := [a29reducedY2024]
    applies := fun _ l => l.turnover != .large && l.sector == .general && !l.newCompany
    outcome := fun _ _ => .determined pct20 [a29reducedY2024] }

/-- In 2025, the scale prevails over the rate of article 101, which yields to a rate other than
the general one. -/
def microFirstIn2025 : Precedence :=
  { prevails := "under-one-million", over := "reduced-size", basis := [dt44reducedY2025] }

/-- In 2026, the same. -/
def microFirstIn2026 : Precedence :=
  { prevails := "under-one-million", over := "reduced-size", basis := [dt44reducedY2026] }

/-- In 2027, the same. -/
def microFirstIn2027 : Precedence :=
  { prevails := "under-one-million", over := "reduced-size", basis := [dt44y2027] }

/-- In 2028, the same. -/
def microFirstIn2028 : Precedence :=
  { prevails := "under-one-million", over := "reduced-size", basis := [dt44y2028] }

/-- From 2029, the same. -/
def microFirstFrom2029 : Precedence :=
  { prevails := "under-one-million", over := "reduced-size", basis := [a29reducedY2024] }

/-- The tax periods that begin in 2015: 28 per cent. -/
def in2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 1, day := 1 },
                 stop := some { year := 2015, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches, in a tax period that begins in 2015."
        basis := [f12, dt34, dt34i]
        outcome := fun _ _ => .determined pct28 [f12, dt34, dt34i] }
    exceptions :=
      [creditIn2015, hydroIn2015, newIn2015, newSectorIn2015, reducedIn2015, letterKIn2015,
        kReducedIn2015, kCreditIn2015, kHydroIn2015, kNewIn2015] }

/-- The tax periods that begin from 2016 to 2022: 25 per cent. -/
def from2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 1, day := 1 },
                 stop := some { year := 2022, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2015]
        outcome := fun _ _ => .determined pct25 [a29y2015] }
    exceptions := [creditFrom2016, hydroFrom2016, newFrom2016, newSectorFrom2016] }

/-- The tax periods that begin from 1 January 2023 to 21 December 2024: 25 per cent, and 23 per
cent under 1 million euros. -/
def from2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 1, day := 1 },
                 stop := some { year := 2024, month := 12, day := 21 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2023]
        outcome := fun _ _ => .determined pct25 [a29y2023] }
    exceptions := [creditFrom2023, hydroFrom2023, newFrom2023, newSectorFrom2023, microFrom2023]
    precedence := [creditOverMicro, hydroOverMicro, newOverMicro, newSectorOverMicro] }

/-- The tax periods that begin from 22 to 31 December 2024: the wording of 2023, with the rates
that the wording of 2024 changes left as a gap. -/
def late2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 12, day := 22 },
                 stop := some { year := 2024, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2023]
        outcome := fun _ _ => .determined pct25 [a29y2023] }
    exceptions := [creditFrom2023, hydroFrom2023, newFrom2023, newSectorFrom2023, smallLate2024] }

/-- The tax periods that begin in 2025. -/
def in2025 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 1, day := 1 },
                 stop := some { year := 2025, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024]
        outcome := fun _ _ => .determined pct25 [a29y2024] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microIn2025, reducedIn2025]
    precedence := [microFirstIn2025] }

/-- The tax periods that begin in 2026. -/
def in2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 },
                 stop := some { year := 2026, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024]
        outcome := fun _ _ => .determined pct25 [a29y2024] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microIn2026, reducedIn2026]
    precedence := [microFirstIn2026] }

/-- The tax periods that begin in 2027. -/
def in2027 : Rule Local Answer :=
  { inForce := { start := { year := 2027, month := 1, day := 1 },
                 stop := some { year := 2027, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024]
        outcome := fun _ _ => .determined pct25 [a29y2024] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microFrom2027, reducedIn2027]
    precedence := [microFirstIn2027] }

/-- The tax periods that begin in 2028. -/
def in2028 : Rule Local Answer :=
  { inForce := { start := { year := 2028, month := 1, day := 1 },
                 stop := some { year := 2028, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024]
        outcome := fun _ _ => .determined pct25 [a29y2024] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microFrom2027, reducedIn2028]
    precedence := [microFirstIn2028] }

/-- The tax periods that begin from 2029. -/
def from2029 : Rule Local Answer :=
  { inForce := { start := { year := 2029, month := 1, day := 1 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024]
        outcome := fun _ _ => .determined pct25 [a29y2024] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microFrom2027,
        reducedFrom2029]
    precedence := [microFirstFrom2029] }

/-- Spain's corporate income tax rate cell. The date is the first day of the company's tax
period, and the standard company is of no kind that an exception names. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { sector := .general, newCompany := false, turnover := .large, letterK := false }
    versions := [in2015, from2016, from2023, late2024, in2025, in2026, in2027, in2028, from2029] }

end OWL.World.ES.Cells.TaxCorporateIncomeRate
