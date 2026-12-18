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

Every other kind of company to which the law gives a rate, or a rule on its rate, of its own has an
exception in every version whose wording gives it: the cooperatives of article 29.2 and of the first
final provision, and the especially protected cooperatives, to which a law that the mirror does not
hold gives a bonus on the tax; the entities of article 29.3, 29.4 and 29.5; the companies that only
store the hydrocarbons of others, by article 29.6; in 2015, the kinds that letter i) of the
thirty-fourth transitional provision lists; the political parties of article 9.4; a tax group that
holds a credit institution, by article 69; the communities that own common woodland, by article 112;
the shipping companies of article 115; the SOCIMI of the third final provision; the entities that
article 9.1 exempts, those of article 6 whose income is attributed to their members, and the
groupings of articles 43 to 45; an entity to which a provision of another law, or a treaty, gives a
rate of its own; and the new companies set up in 2013 or 2014, and those that had taken up the
reduced rate for jobs, by the twenty-second transitional provision. A rate that the law sets for a
kind of income, such as the extra-cooperative results of a cooperative, is not one of them: the
topic leaves such rates out, and the notes give each. The exceptions exclude each other, but where a
precedence entry says which prevails.

The text mirror dates the wording of article 29 of 2024 and the forty-fourth transitional
provision from 22 December 2024. The eighth final provision of the Law 7/2024, which wrote them,
gives them effect for the tax periods that begin from 1 January 2025, so the version of 2023 runs
to 31 December 2024 and the version of 2025 also cites that clause.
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

/-- Law 7/2024, eighth final provision, paragraph Tres: the wording of article 29.1 and 29.2 of
2024 has effect for the tax periods that begin from 1 January 2025. -/
def effect2025 : Cite :=
  { source := "ES", provision := "boe-a-2024-26694/disposicion-final-octava"
    version := "2024-12-22", language := "es"
    quote := "Con efectos para los períodos impositivos que se inicien a partir de 1 de enero de \
      2025, se modifican los apartados 1 y 2 del artículo 29, que quedan redactados de la \
      siguiente forma:" }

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

/-- Law 27/2014, article 29.2, first paragraph, as first worded: protected cooperatives. -/
def a29coopY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Tributarán al 20 por ciento las sociedades cooperativas fiscalmente protegidas, \
      excepto por lo que se refiere a los resultados extracooperativos, que tributarán al tipo \
      general." }

/-- Law 27/2014, article 29.2, first paragraph, from 1 January 2023. -/
def a29coopY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Tributarán al 20 por ciento las sociedades cooperativas fiscalmente protegidas, \
      excepto por lo que se refiere a los resultados extracooperativos, que tributarán al tipo \
      general." }

/-- Law 27/2014, article 29.2, first paragraph, in the wording that the mirror dates 22 December
2024: protected cooperatives. -/
def a29coopY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Las sociedades cooperativas fiscalmente protegidas tributarán a los tipos de \
      gravamen resultantes de minorar en tres puntos porcentuales los tipos de gravamen previstos \
      en el apartado anterior, siempre que el tipo resultante no supere el 20 por ciento, excepto \
      por lo que se refiere a los resultados extracooperativos que tributarán a los tipos \
      previstos en el apartado anterior." }

/-- Law 27/2014, article 29.2, second paragraph, as first worded: credit cooperatives and rural
banks. -/
def a29creditY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Las cooperativas de crédito y cajas rurales tributarán al tipo general, excepto por \
      lo que se refiere a los resultados extracooperativos, que tributarán al tipo del 30 por \
      ciento." }

/-- Law 27/2014, article 29.2, second paragraph, from 1 January 2023. -/
def a29creditY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Las cooperativas de crédito y cajas rurales tributarán al tipo general, excepto por \
      lo que se refiere a los resultados extracooperativos, que tributarán al tipo del 30 por \
      ciento." }

/-- Law 27/2014, article 29.2, second paragraph, in the wording that the mirror dates 22 December
2024: credit cooperatives and rural banks. -/
def a29creditY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Las cooperativas de crédito y cajas rurales tributarán a los tipos de gravamen \
      previstos en el apartado anterior, excepto por lo que se refiere a los resultados \
      extracooperativos, que tributarán al tipo del 30 por ciento." }

/-- Law 27/2014, article 29.3, as first worded: the entities of the Law 49/2002. -/
def a29charityY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Tributarán al 10 por ciento las entidades a las que sea de aplicación el régimen \
      fiscal establecido en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades \
      sin fines lucrativos y de los incentivos fiscales al mecenazgo." }

/-- Law 27/2014, article 29.3, from 1 January 2023. -/
def a29charityY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Tributarán al 10 por ciento las entidades a las que sea de aplicación el régimen \
      fiscal establecido en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades \
      sin fines lucrativos y de los incentivos fiscales al mecenazgo." }

/-- Law 27/2014, article 29.3, in the wording that the mirror dates 22 December 2024. -/
def a29charityY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Tributarán al 10 por ciento las entidades a las que sea de aplicación el régimen \
      fiscal establecido en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades \
      sin fines lucrativos y de los incentivos fiscales al mecenazgo." }

/-- Law 27/2014, article 29.4, letters a) to c), as first worded: investment companies and funds. -/
def a29investY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Tributarán al tipo del 1 por ciento: a) Las sociedades de inversión de capital \
      variable reguladas por la Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión \
      Colectiva, siempre que el número de accionistas requerido sea, como mínimo, el previsto en \
      su artículo 9.4. b) Los fondos de inversión de carácter financiero previstos en la citada \
      Ley, siempre que el número de partícipes requerido sea, como mínimo, el previsto en su \
      artículo 5.4. c) Las sociedades de inversión inmobiliaria y los fondos de inversión \
      inmobiliaria regulados en la citada Ley, distintos de los previstos en la letra d) \
      siguiente, siempre que el número de accionistas o partícipes requerido sea, como mínimo, el \
      previsto en los artículos 5.4 y 9.4 de dicha Ley y que, con el carácter de instituciones de \
      inversión colectiva no financieras, tengan por objeto exclusivo la inversión en cualquier \
      tipo de inmueble de naturaleza urbana para su arrendamiento." }

/-- Law 27/2014, article 29.4 d), as first worded: the property companies and funds that build homes
to let. -/
def a29housingY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Las sociedades de inversión inmobiliaria y los fondos de inversión inmobiliaria \
      regulados en la Ley de Instituciones de Inversión Colectiva que, además de reunir los \
      requisitos previstos en la letra c), desarrollen la actividad de promoción exclusivamente de \
      viviendas para destinarlas a su arrendamiento" }

/-- Law 27/2014, article 29.4 e), as first worded: the mortgage market regulation fund. -/
def a29mortgageY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "El fondo de regulación del mercado hipotecario, establecido en el artículo \
      veinticinco de la Ley 2/1981, de 25 de marzo, de regulación del mercado hipotecario." }

/-- Law 27/2014, article 29.4 a), from 1 January 2023: the investment companies with variable
capital, whose shareholders its next paragraphs say how to count. -/
def a29sicavY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Tributarán al tipo del 1 por ciento: a) Las sociedades de inversión de capital \
      variable reguladas por la Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión \
      Colectiva, siempre que el número de accionistas requerido sea, como mínimo, el previsto en \
      su artículo 9.4." }

/-- Law 27/2014, article 29.4, letters b) and c), from 1 January 2023: investment funds, and
property companies and funds. -/
def a29investY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "b) Los fondos de inversión de carácter financiero previstos en la citada Ley, \
      siempre que el número de partícipes requerido sea, como mínimo, el previsto en su artículo \
      5.4. c) Las sociedades de inversión inmobiliaria y los fondos de inversión inmobiliaria \
      regulados en la citada Ley, distintos de los previstos en la letra d) siguiente, siempre que \
      el número de accionistas o partícipes requerido sea, como mínimo, el previsto en los \
      artículos 5.4 y 9.4 de dicha Ley y que, con el carácter de instituciones de inversión \
      colectiva no financieras, tengan por objeto exclusivo la inversión en cualquier tipo de \
      inmueble de naturaleza urbana para su arrendamiento." }

/-- Law 27/2014, article 29.4 d), from 1 January 2023: the property companies and funds that build
homes to let. -/
def a29housingY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Las sociedades de inversión inmobiliaria y los fondos de inversión inmobiliaria \
      regulados en la Ley de Instituciones de Inversión Colectiva que, además de reunir los \
      requisitos previstos en la letra c), desarrollen la actividad de promoción exclusivamente de \
      viviendas para destinarlas a su arrendamiento" }

/-- Law 27/2014, article 29.4 e), from 1 January 2023: the mortgage market regulation fund. -/
def a29mortgageY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "El fondo de regulación del mercado hipotecario, establecido en el artículo \
      veinticinco de la Ley 2/1981, de 25 de marzo, de regulación del mercado hipotecario." }

/-- Law 27/2014, article 29.4 a), in the wording that the mirror dates 22 December 2024: the
investment companies with variable capital, whose shareholders its next paragraphs say how to count.
-/
def a29sicavY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Tributarán al tipo del 1 por ciento: a) Las sociedades de inversión de capital \
      variable reguladas por la Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión \
      Colectiva, siempre que el número de accionistas requerido sea, como mínimo, el previsto en \
      su artículo 9.4." }

/-- Law 27/2014, article 29.4, letters b) and c), in the wording that the mirror dates 22 December
2024: investment funds, and property companies and funds. -/
def a29investY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "b) Los fondos de inversión de carácter financiero previstos en la citada Ley, \
      siempre que el número de partícipes requerido sea, como mínimo, el previsto en su artículo \
      5.4. c) Las sociedades de inversión inmobiliaria y los fondos de inversión inmobiliaria \
      regulados en la citada Ley, distintos de los previstos en la letra d) siguiente, siempre que \
      el número de accionistas o partícipes requerido sea, como mínimo, el previsto en los \
      artículos 5.4 y 9.4 de dicha Ley y que, con el carácter de instituciones de inversión \
      colectiva no financieras, tengan por objeto exclusivo la inversión en cualquier tipo de \
      inmueble de naturaleza urbana para su arrendamiento." }

/-- Law 27/2014, article 29.4 d), in the wording that the mirror dates 22 December 2024: the
property companies and funds that build homes to let. -/
def a29housingY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Las sociedades de inversión inmobiliaria y los fondos de inversión inmobiliaria \
      regulados en la Ley de Instituciones de Inversión Colectiva que, además de reunir los \
      requisitos previstos en la letra c), desarrollen la actividad de promoción exclusivamente de \
      viviendas para destinarlas a su arrendamiento" }

/-- Law 27/2014, article 29.4 e), in the wording that the mirror dates 22 December 2024: the
mortgage market regulation fund. -/
def a29mortgageY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "El fondo de regulación del mercado hipotecario, establecido en el artículo \
      veinticinco de la Ley 2/1981, de 25 de marzo, de regulación del mercado hipotecario." }

/-- Law 27/2014, forty-first transitional provision, paragraph 2 b): an investment company with
variable capital that agreed in 2022 to wind up. -/
def dt41 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-cuadragesima-primera"
    version := "2021-07-11", language := "es"
    quote := "Durante los períodos impositivos que concluyan hasta la cancelación registral \
      continuará siendo de aplicación a la sociedad en liquidación lo previsto en la letra a) del \
      apartado 4 del artículo 29 de esta Ley en su redacción en vigor a 31 de diciembre de 2021." }

/-- Law 27/2014, article 29.5, as first worded: pension funds. -/
def a29pensionY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "Tributarán al tipo del cero por ciento los fondos de pensiones regulados en el texto \
      refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real \
      Decreto Legislativo 1/2002, de 29 de noviembre." }

/-- Law 27/2014, article 29.5, from 1 January 2023. -/
def a29pensionY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "Tributarán al tipo del cero por ciento los fondos de pensiones regulados en el texto \
      refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real \
      Decreto Legislativo 1/2002, de 29 de noviembre." }

/-- Law 27/2014, article 29.5, in the wording that the mirror dates 22 December 2024. -/
def a29pensionY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "Tributarán al tipo del cero por ciento los fondos de pensiones regulados en el texto \
      refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real \
      Decreto Legislativo 1/2002, de 29 de noviembre." }

/-- Law 27/2014, article 29.6, third paragraph, as first worded: companies that only store the
hydrocarbons of others. -/
def a29storeY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2015-01-01"
    language := "es"
    quote := "A las entidades que desarrollen exclusivamente la actividad de almacenamiento de \
      hidrocarburos propiedad de terceros no les resultará aplicable el régimen especial \
      establecido en el Capítulo IX del Título VII de esta Ley y tributarán al tipo del 25 por \
      ciento." }

/-- Law 27/2014, article 29.6, third paragraph, from 1 January 2023. -/
def a29storeY2023 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2023-01-01"
    language := "es"
    quote := "A las entidades que desarrollen exclusivamente la actividad de almacenamiento de \
      hidrocarburos propiedad de terceros no les resultará aplicable el régimen especial \
      establecido en el Capítulo IX del Título VII de esta Ley y tributarán al tipo del 25 por \
      ciento." }

/-- Law 27/2014, article 29.6, third paragraph, in the wording that the mirror dates 22 December
2024. -/
def a29storeY2024 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-29", version := "2024-12-22"
    language := "es"
    quote := "A las entidades que desarrollen exclusivamente la actividad de almacenamiento de \
      hidrocarburos propiedad de terceros no les resultará aplicable el régimen especial \
      establecido en el Capítulo IX del Título VII de esta Ley y tributarán al tipo del 25 por \
      ciento." }

/-- The thirty-fourth transitional provision, letter i): the kinds that its numbers 1.º to 8.º list,
in 2015. -/
def dt34list : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "No obstante, tributarán al tipo del 25 por ciento: 1.º Las mutuas de seguros \
      generales, las mutualidades de previsión social y las Mutuas Colaboradoras de la Seguridad \
      Social que cumplan los requisitos establecidos por su normativa reguladora. 2.º Las \
      sociedades de garantía recíproca y las sociedades de reafianzamiento reguladas en la Ley \
      1/1994, de 11 de marzo, sobre el Régimen Jurídico de las Sociedades de Garantía Recíproca, \
      inscritas en el registro especial del Banco de España. 3.º Las sociedades cooperativas de \
      crédito y cajas rurales, excepto por lo que se refiere a los resultados extracooperativos, \
      que tributarán al tipo del 30 por ciento. 4.º Los colegios profesionales, las asociaciones \
      empresariales, las cámaras oficiales y los sindicatos de trabajadores. 5.º Las entidades sin \
      fines lucrativos a las que no sea de aplicación el régimen fiscal establecido en la Ley \
      49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de \
      los incentivos fiscales al mecenazgo. 6.º Los fondos de promoción de empleo constituidos al \
      amparo del artículo 22 de la Ley 27/1984, de 26 de julio, sobre reconversión y \
      reindustrialización. 7.º Las uniones, federaciones y confederaciones de cooperativas. 8.º La \
      Entidad de Derecho público Puertos del Estado y las Autoridades Portuarias." }

/-- The thirty-fourth transitional provision, letter i) 3.º: credit cooperatives and rural banks in
2015. -/
def dt34coop : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "Las sociedades cooperativas de crédito y cajas rurales, excepto por lo que se \
      refiere a los resultados extracooperativos, que tributarán al tipo del 30 por ciento." }

/-- The thirty-fourth transitional provision, letter i) 9.º, after the sentence on hydrocarbon
companies: the communities that own common woodland, in 2015. -/
def dt34wood : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-trigesima-cuarta"
    version := "2015-01-01", language := "es"
    quote := "9.º Las comunidades titulares de montes vecinales en mano común." }

/-- Law 27/2014, article 9.1, as first worded: the entities it exempts entirely. -/
def a9Y2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-9", version := "2015-01-01"
    language := "es"
    quote := "Estarán totalmente exentos del Impuesto: a) El Estado, las Comunidades Autónomas y \
      las entidades locales." }

/-- Law 27/2014, article 9.1, from 9 July 2020. -/
def a9Y2020 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-9", version := "2020-07-09"
    language := "es"
    quote := "Estarán totalmente exentos del Impuesto: a) El Estado, las Comunidades Autónomas y \
      las entidades locales." }

/-- Law 27/2014, article 9.4, as first worded: political parties. -/
def a9partyY2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-9", version := "2015-01-01"
    language := "es"
    quote := "Estarán parcialmente exentos del Impuesto los partidos políticos, en los términos \
      establecidos en la Ley Orgánica 8/2007, de 4 de julio, sobre financiación de los partidos \
      políticos." }

/-- Law 27/2014, article 9.4, from 9 July 2020. -/
def a9partyY2020 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-9", version := "2020-07-09"
    language := "es"
    quote := "Estarán parcialmente exentos del Impuesto los partidos políticos, en los términos \
      establecidos en la Ley Orgánica 8/2007, de 4 de julio, sobre financiación de los partidos \
      políticos." }

/-- Law 27/2014, article 6.2, as first worded: the regime of income attribution. -/
def a6Y2015 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-6", version := "2015-01-01"
    language := "es"
    quote := "Las entidades en régimen de atribución de rentas no tributarán por el Impuesto sobre \
      Sociedades" }

/-- Law 27/2014, article 6.2, from 20 October 2022. -/
def a6Y2022 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-6", version := "2022-10-20"
    language := "es"
    quote := "Las entidades en régimen de atribución de rentas no tributarán por el Impuesto sobre \
      Sociedades, a excepción de lo dispuesto en el apartado 12 del artículo 15 bis de esta Ley." }

/-- Law 27/2014, article 43.1 a): Spanish economic interest groupings. -/
def a43 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-43", version := "2015-01-01"
    language := "es"
    quote := "Estarán sujetas a las obligaciones tributarias derivadas de la aplicación de esta \
      Ley, a excepción del pago de la deuda tributaria por la parte de base imponible imputable a \
      los socios residentes en territorio español." }

/-- Law 27/2014, article 44.1 a): European economic interest groupings. -/
def a44 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-44", version := "2015-01-01"
    language := "es"
    quote := "Estarán sujetas a las obligaciones tributarias derivadas de la aplicación de esta \
      Ley, a excepción del pago de la deuda tributaria." }

/-- Law 27/2014, article 45.1: temporary joint ventures. -/
def a45 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-45", version := "2015-01-01"
    language := "es"
    quote := "Las uniones temporales de empresas reguladas en la Ley 18/1982, de 26 de mayo, sobre \
      régimen fiscal de agrupaciones y uniones temporales de Empresas y de Sociedades de \
      desarrollo industrial regional, e inscritas en el registro especial del Ministerio de \
      Hacienda y Administraciones Públicas, así como sus empresas miembros, tributarán con arreglo \
      a lo establecido en el artículo 43 de esta Ley" }

/-- Law 27/2014, article 69: a tax group that holds a credit institution. -/
def a69 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-69", version := "2015-01-01"
    language := "es"
    quote := "No obstante, en el caso de un grupo de consolidación fiscal en el que se integre, al \
      menos, una entidad de crédito, en los términos establecidos en el apartado 5 del artículo 58 \
      de esta Ley, el tipo de gravamen será del 30 por ciento." }

/-- Law 27/2014, article 112.3: the communities that own common woodland. -/
def a112 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-112", version := "2015-01-01"
    language := "es"
    quote := "Las comunidades titulares de montes vecinales en mano común tributarán al tipo \
      general de gravamen." }

/-- Law 27/2014, article 115.1: the shipping companies in the regime of articles 113 to 117. -/
def a115 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-115", version := "2015-01-01"
    language := "es"
    quote := "En todo caso, resultará de aplicación el tipo general de gravamen previsto en el \
      primer párrafo del apartado 1 del artículo 29 de esta Ley." }

/-- Law 27/2014, twenty-second transitional provision, paragraph 1: new companies set up in 2013
or 2014. -/
def dt22 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-vigesima-segunda"
    version := "2015-01-01", language := "es"
    quote := "Las entidades de nueva creación constituidas entre 1 de enero de 2013 y 31 de \
      diciembre de 2014, que realicen actividades económicas, tributarán de acuerdo con lo \
      establecido en la Disposición adicional decimonovena del texto refundido de la Ley del \
      Impuesto sobre Sociedades, aprobado por el Real Decreto Legislativo 4/2004, de 5 de marzo." }

/-- Law 27/2014, twenty-second transitional provision, paragraph 2: the companies that had taken up
the twelfth additional provision of the text of 2004. -/
def dt22jobs : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-transitoria-vigesima-segunda"
    version := "2015-01-01", language := "es"
    quote := "Las entidades acogidas a lo dispuesto en la Disposición adicional duodécima del \
      texto refundido de la Ley del Impuesto sobre Sociedades, según redacción vigente en períodos \
      impositivos iniciados con anterioridad a 1 de enero de 2015, se regularán por lo en ella \
      establecido, aun cuando los requisitos exigidos se produzcan en períodos impositivos \
      iniciados a partir de 1 de enero de 2015." }

/-- Law 27/2014, first final provision, paragraph 1: cooperatives. -/
def fp1 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-final-primera"
    version := "2015-01-01", language := "es"
    quote := "Las cooperativas tributarán de acuerdo con lo establecido en la Ley 20/1990, de 19 \
      de diciembre, sobre Régimen Fiscal de las Cooperativas." }

/-- Law 7/2024, article 17.6: the bonus on the tax that article 34.2 of the Law 20/1990 gives the
especially protected cooperatives. -/
def a17bonus : Cite :=
  { source := "ES", provision := "boe-a-2024-26694/articulo-17", version := "2024-12-22"
    language := "es"
    quote := "la bonificación sobre la cuota íntegra del Impuesto sobre Sociedades recogida en el \
      artículo 34, punto 2, de la Ley 20/1990, de 19 de diciembre, sobre Régimen Fiscal de las \
      Cooperativas, y aplicable a las cooperativas especialmente protegidas" }

/-- Law 27/2014, third final provision: the SOCIMI. -/
def fp3 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-final-tercera"
    version := "2015-01-01", language := "es"
    quote := "Las entidades que reúnan las características y cumplan los requisitos previstos en \
      la Ley 11/2009, de 26 de octubre, por la que se regulan las Sociedades Anónimas Cotizadas de \
      Inversión en el Mercado Inmobiliario, tendrán el régimen fiscal que en ella se establece." }

/-- Law 27/2014, repealing provision, paragraph 2: the provisions of other laws that stay in force
for this tax, the first of those it lists. -/
def kept : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/disposicion-derogatoria", version := "2015-01-01"
    language := "es"
    quote := "No obstante, conservarán su vigencia en lo que se refiere a este Impuesto: a) Las \
      disposiciones legales relativas al régimen tributario de los organismos internacionales de \
      los que España forma parte." }

/-- Law 27/2014, article 3: treaties. -/
def a3 : Cite :=
  { source := "ES", provision := "boe-a-2014-12328/articulo-3", version := "2015-01-01"
    language := "es"
    quote := "Lo establecido en esta Ley se entenderá sin perjuicio de lo dispuesto en los \
      tratados y convenios internacionales que hayan pasado a formar parte del ordenamiento \
      interno, de conformidad con el artículo 96 de la Constitución Española." }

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

/-- 0 per cent, on the whole taxable base. -/
def pct0 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 0, den := 100 } }]
        marginal := false } }

/-- 1 per cent, on the whole taxable base. -/
def pct1 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 1, den := 100 } }]
        marginal := false } }

/-- 10 per cent, on the whole taxable base. -/
def pct10 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 10, den := 100 } }]
        marginal := false } }

/-- 12 per cent, on the whole taxable base: the 15 per cent of a new company less three points. -/
def pct12 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 12, den := 100 } }]
        marginal := false } }

/-- 17 per cent, on the whole taxable base: the 20 per cent of article 101 less three points. -/
def pct17 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 17, den := 100 } }]
        marginal := false } }

/-- A protected cooperative under 1 million euros from 2027: the scale of 17 and 20 per cent less
three points, 14 per cent of the first 50,000 euros and 17 per cent of the rest. -/
def scaleCoop : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 14, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }, rate := { num := 17, den := 100 } }]
        marginal := true } }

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

/-- Whether a new company of a kind to which article 29 gives a rate of its own not lower than 15
per cent pays 15 per cent, as first worded. -/
def newKindY2015 : Blocker :=
  .human a29newY2015 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that is a protected cooperative, a credit cooperative or rural bank, or \
      a company that only stores the hydrocarbons of others pays the 15 per cent of article 29.1 \
      or the rate that article 29.2 or 29.6 sets for its kind: the clause says the 15 per cent \
      yields only to a lower rate under the article, and the rate of the kind is not lower and is \
      set without any reservation."

/-- The same point, from 1 January 2023. -/
def newKindY2023 : Blocker :=
  .human a29newY2023 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that is a protected cooperative, a credit cooperative or rural bank, or \
      a company that only stores the hydrocarbons of others pays the 15 per cent of article 29.1 \
      or the rate that article 29.2 or 29.6 sets for its kind: the clause says the 15 per cent \
      yields only to a lower rate under the article, and the rate of the kind is not lower and is \
      set without any reservation."

/-- The same point for a company that only stores the hydrocarbons of others, in the wording that
the mirror dates 22 December 2024. -/
def newKindY2024 : Blocker :=
  .human a29newY2024 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company that only stores the hydrocarbons of others pays the 15 per cent of \
      article 29.1 or the 25 per cent of article 29.6, third paragraph: the clause says the 15 per \
      cent yields only to a lower rate under the article, and the 25 per cent is not lower and is \
      set without any reservation."

/-- In 2015, whether a company of a kind with a rate of its own under letter k) pays 25 per cent. -/
def kKind : Blocker :=
  .human dt34k "tributarán al tipo de gravamen del 25 por ciento"
    "Whether a protected cooperative, an entity of the Law 49/2002, an investment company or fund \
      of article 29.4 or a pension fund that meets letter k) of the thirty-fourth transitional \
      provision pays the letter's 25 per cent or the rate that article 29.2 to 29.5 sets for its \
      kind: neither says which prevails."

/-- In 2015, whether a company of a kind that letter i) lists and of article 101 pays the scale of
letter j) or 25 per cent. -/
def iScale : Blocker :=
  .human dt34j "excepto si de acuerdo con lo previsto en el artículo 29 de esta Ley deban tributar \
    a un tipo diferente del general"
    "Whether a company of a kind that letter i) of the thirty-fourth transitional provision lists, \
      credit cooperatives, rural banks and communities that own common woodland among them, and \
      that meets article 101, pays the scale of letter j) or the 25 per cent of letter i): letter \
      j) yields only to a rate that article 29 sets, and letter i) sets the 25 per cent in the \
      transitional provision, as it sets the general rate of article 29 for the year."

/-- In 2015, whether a new company of a kind that letter i) lists pays 15 or 25 per cent. -/
def iNew : Blocker :=
  .human a29newY2015 "excepto si, de acuerdo con lo previsto en este artículo, deban tributar a un \
    tipo inferior"
    "Whether a new company of a kind that letter i) of the thirty-fourth transitional provision \
      lists, credit cooperatives, rural banks and communities that own common woodland among \
      them, pays the 15 per cent of article 29.1 or the 25 per cent of letter i): the clause \
      yields only to a lower rate under the article, and letter i) says nothing of new companies."

/-- To 31 December 2022, whether a credit cooperative or rural bank that is fiscally protected pays
the rate of protected cooperatives or that of credit cooperatives. -/
def bothY2015 : Blocker :=
  .human a29coopY2015 "Tributarán al 20 por ciento las sociedades cooperativas fiscalmente \
    protegidas"
    "Whether a credit cooperative or rural bank that is fiscally protected pays the 20 per cent \
      that the first paragraph of article 29.2 gives protected cooperatives, or the general rate \
      that its second paragraph gives credit cooperatives and rural banks, which letter i) 3.º of \
      the thirty-fourth transitional provision sets at 25 per cent for the tax periods that begin \
      in 2015: the words of both reach it, and neither says which prevails."

/-- The same point, from 1 January 2023. -/
def bothY2023 : Blocker :=
  .human a29coopY2023 "Tributarán al 20 por ciento las sociedades cooperativas fiscalmente \
    protegidas"
    "Whether a credit cooperative or rural bank that is fiscally protected pays the 20 per cent \
      that the first paragraph of article 29.2 gives protected cooperatives, or the general rate \
      that its second paragraph gives credit cooperatives and rural banks: the words of both \
      reach it, and neither says which prevails."

/-- The same point, in the wording that the mirror dates 22 December 2024. -/
def bothY2024 : Blocker :=
  .human a29coopY2024 "Las sociedades cooperativas fiscalmente protegidas tributarán"
    "Whether a credit cooperative or rural bank that is fiscally protected pays the rates of \
      article 29.1 less three points, as the first paragraph of article 29.2 gives protected \
      cooperatives, or the rates of article 29.1, as its second paragraph gives credit \
      cooperatives and rural banks: the words of both reach it, and neither says which prevails."

/-- From 2025, whether a small company that only stores the hydrocarbons of others pays 25 per
cent or the rate of its size. -/
def storageSmall : Blocker :=
  .human a29y2024 "deban tributar a un tipo diferente del general"
    "Whether a company that only stores the hydrocarbons of others, and whose turnover was under 1 \
      million euros or that meets article 101, pays the 25 per cent of article 29.6, third \
      paragraph, or the scale or the rate that article 29.1 and, for 2025 to 2028, the \
      forty-fourth transitional provision give a company of its size: those apply unless the \
      company must pay a rate different from the general one, and the rate of its kind is a rate \
      of its own whose figure is that of the general rate."

/-- From 2025, whether a protected cooperative at the general rate pays 20 per cent. -/
def coopCap : Blocker :=
  .human a29coopY2024 "siempre que el tipo resultante no supere el 20 por ciento"
    "Whether a protected cooperative to which article 29.1 gives the general rate of 25 per cent, \
      three points less being 22 per cent, pays 20 per cent, reading the clause as a ceiling, or \
      another rate: the clause is written as a condition of the lower rates, and says nothing of \
      the rate where the result is above 20 per cent."

/-- From 2025 to 2028, whether the rates a protected cooperative pays three points less are those
of article 29.1 or those of the forty-fourth transitional provision. -/
def coopTransition : Blocker :=
  .human a29coopY2024 "los tipos de gravamen previstos en el apartado anterior"
    "Whether, for the tax periods that begin from 2025 to 2028, the rates that a protected \
      cooperative under 1 million euros or of article 101 pays three points less are those that \
      article 29.1 writes, or those that the forty-fourth transitional provision gives for the \
      year, 'a efectos de lo dispuesto en el artículo 29.1 de la LIS'. Read the second way, a \
      cooperative of article 101 in 2025 would have 24 per cent less three, above the 20 per cent \
      of the clause."

/-- From 2016, whether a new community that owns common woodland pays 15 per cent or the general
rate. -/
def woodNew : Blocker :=
  .human a112 "tributarán al tipo general de gravamen"
    "Whether a community that owns common woodland, if it is a new company that carries on an \
      economic activity, in its first tax period with a positive taxable base or the next, pays \
      the 15 per cent that article 29.1 gives such companies, or the general rate that article \
      112.3 gives the communities: article 29.1 yields only to a lower rate under article 29, and \
      article 112.3 names the general rate without any reservation."

/-- From 2025, whether a small community that owns common woodland pays the general rate or the
rate of its size. -/
def woodSmall : Blocker :=
  .human a112 "tributarán al tipo general de gravamen"
    "Whether a community that owns common woodland, whose turnover was under 1 million euros or \
      that meets article 101, pays the general rate of 25 per cent that article 112.3 names, or \
      the scale or the rate that article 29.1 and, for 2025 to 2028, the forty-fourth \
      transitional provision give a company of its size: those apply unless the company must pay \
      a rate different from the general one, and article 112.3 names the general rate itself."

/-- From 2025, whether a shipping company in the tonnage regime under 1 million euros pays the
general rate or the scale. -/
def shipScale : Blocker :=
  .human a115 "el tipo general de gravamen previsto en el primer párrafo del apartado 1 del \
    artículo 29"
    "Whether a shipping company in the tonnage regime whose turnover was under 1 million euros \
      pays the general rate of 25 per cent, or the scale that the first paragraph of article 29.1 \
      gives such companies, which for 2025 and 2026 the forty-fourth transitional provision sets: \
      article 115.1 gives it in every case the general rate that the paragraph sets, and the \
      paragraph sets the scale for such companies apart from the general rate, unless they must \
      pay a rate different from the general one."

/-- A new company set up in 2013 or 2014: its rate rests on a text the mirror does not hold. The
mirror holds the nineteenth additional provision's paragraph 1 only as the eighth final provision
of the Law 14/2013 wrote it, for the tax periods that began from 1 January 2013, and no text read
shows that this wording stood when the twenty-second transitional provision sends to it. -/
def earlyGap : Blocker :=
  .gap "the nineteenth additional provision of the text of the Law on the corporate income tax \
    that the Real Decreto Legislativo 4/2004 of 5 March approved, by which paragraph 1 of the \
    twenty-second transitional provision of the Law 27/2014 says that the new companies set up \
    from 1 January 2013 to 31 December 2014 that carry on an economic activity are taxed, in its \
    wording in force on 31 December 2014, which the text mirror does not hold"

/-- A company that had taken up the reduced rate for jobs of the text of 2004: the rule it keeps
rests on a text the mirror does not hold. -/
def jobsGap : Blocker :=
  .gap "the twelfth additional provision of the text of the Law on the corporate income tax that \
    the Real Decreto Legislativo 4/2004 of 5 March approved, in its wording in force for the tax \
    periods that began before 1 January 2015, by which paragraph 2 of the twenty-second \
    transitional provision of the Law 27/2014 says that the companies that took it up are \
    governed, which the text mirror does not hold"

/-- A cooperative of no kind that article 29.2 names: its rate rests on a law the mirror does not
hold. -/
def coopGap : Blocker :=
  .gap "the Law 20/1990 of 19 December on the tax regime of cooperatives, by which the first final \
    provision of the Law 27/2014 says that cooperatives are taxed, so far as it sets the rate of a \
    cooperative that is neither fiscally protected nor a credit cooperative or rural bank, in its \
    wording in force on each day from 1 January 2015, which the text mirror does not hold"

/-- An especially protected cooperative: the bonus on its tax rests on a law the mirror does not
hold. -/
def bonusGap : Blocker :=
  .gap "the Law 20/1990 of 19 December on the tax regime of cooperatives, so far as its article \
    34.2, which article 17.6 of the Law 7/2024 names, gives the especially protected cooperatives \
    a bonus on the full tax, in its wording in force on each day from 1 January 2015, which the \
    text mirror does not hold"

/-- A SOCIMI: its rate rests on a law the mirror does not hold. The mirror holds article 9.3 of
that law only as the fifteenth final provision of the Law 26/2009 wrote it, for the tax periods
that began from 1 January 2010, and no text read shows that this wording stood in 2015. -/
def socimiGap : Blocker :=
  .gap "the Law 11/2009 of 26 October on the SOCIMI, whose tax regime the third final provision of \
    the Law 27/2014 gives the entities that meet it, in its wording in force on each day from 1 \
    January 2015, which the text mirror does not hold"

/-- A political party: its rate rests on a law the mirror does not hold. -/
def partyGap : Blocker :=
  .gap "the Organic Law 8/2007 of 4 July on the financing of political parties, on whose terms \
    article 9.4 of the Law 27/2014 exempts political parties in part, so far as it says which \
    income of a party is exempt and at what rate the rest is taxed, in its wording in force on \
    each day from 1 January 2015, which the text mirror does not hold"

/-- An entity that another law or a treaty gives a rate or an exemption of its own: it rests on
texts the mirror does not hold. -/
def keptGap : Blocker :=
  .gap "the provisions of other laws that the second paragraph of the repealing provision of the \
    Law 27/2014 keeps in force for this tax, the tenth additional provision of the Law 9/2012, to \
    which its article 7.1 sends the Fondos de Activos Bancarios, and the treaties that its article \
    3 reserves, so far as one gives an entity a rate or an exemption of its own, in their \
    wordings in force on each day from 1 January 2015, which the text mirror does not hold"

/-- To 31 December 2022, an entity that article 9.1 exempts entirely: no rate falls on it. -/
def exemptTo2022 : Exception Local Answer :=
  { name := "exempt"
    summary := "An entity that article 9.1 exempts from the tax entirely, such as the State."
    basis := [a9Y2015]
    applies := fun _ l => l.sector == .exempt
    outcome := fun _ _ =>
      .notApplicable "Article 9.1 exempts the entity from the tax entirely, so that no rate of the \
        tax falls on it." [a9Y2015] }

/-- From 2023, an entity that article 9.1 exempts entirely: no rate falls on it. -/
def exemptFrom2023 : Exception Local Answer :=
  { name := "exempt"
    summary := "An entity that article 9.1 exempts from the tax entirely, such as the State."
    basis := [a9Y2020]
    applies := fun _ l => l.sector == .exempt
    outcome := fun _ _ =>
      .notApplicable "Article 9.1 exempts the entity from the tax entirely, so that no rate of the \
        tax falls on it." [a9Y2020] }

/-- To 31 December 2022, an entity in the regime of income attribution: the tax does not fall on
it. -/
def attributedTo2022 : Exception Local Answer :=
  { name := "income-attribution"
    summary := "An entity in the regime of income attribution of article 6."
    basis := [a6Y2015]
    applies := fun _ l => l.sector == .attributed
    outcome := fun _ _ =>
      .notApplicable "Article 6.2 says that the entities in the regime of income attribution are \
        not taxed by the corporate income tax, so that no rate of the tax falls on them."
        [a6Y2015] }

/-- From 2023, an entity in the regime of income attribution, on the income that article 15
bis.12 does not tax: the tax does not fall on it. -/
def attributedFrom2023 : Exception Local Answer :=
  { name := "income-attribution"
    summary := "An entity in the regime of income attribution of article 6, on the income that \
      article 15 bis.12 does not tax."
    basis := [a6Y2022]
    applies := fun _ l => l.sector == .attributed
    outcome := fun _ _ =>
      .notApplicable "Article 6.2 says that the entities in the regime of income attribution are \
        not taxed by the corporate income tax, save as article 15 bis.12 provides, so that no rate \
        of the tax falls on the income it does not tax." [a6Y2022] }

/-- In every version, an economic interest grouping or a temporary joint venture, on the part of
its taxable base attributable to members resident in Spain: the grouping does not pay the tax on
it. -/
def groupingAll : Exception Local Answer :=
  { name := "grouping"
    summary := "A Spanish or European economic interest grouping, or a temporary joint venture, \
      on the part of its taxable base attributable to members resident in Spain."
    basis := [a43, a44, a45]
    applies := fun _ l => l.sector == .grouping
    outcome := fun _ _ =>
      .notApplicable "Articles 43.1 a), 44.1 a) and 45.1 relieve the grouping of paying the tax \
        on the part of its taxable base attributable to members resident in Spain, so that the \
        grouping pays no tax at any rate on it." [a43, a44, a45] }

/-- In every version, a tax group that holds a credit institution: 30 per cent, by article 69,
whatever the representative entity's rate. -/
def creditGroupAll : Exception Local Answer :=
  { name := "credit-group"
    summary := "A tax group, of which the company is the representative entity, that holds a \
      credit institution on the terms of article 58.5."
    basis := [a69]
    applies := fun _ l => l.sector == .creditGroup
    outcome := fun _ _ => .determined pct30 [a69] }

/-- In every version, a new company set up in 2013 or 2014: its rate rests on a text the mirror
does not hold, and so does the rate of the kinds whose law it does not hold. -/
def earlyAll : Exception Local Answer :=
  { name := "set-up-in-2013-or-2014"
    summary := "A new company set up from 1 January 2013 to 31 December 2014, in its first tax \
      period with a positive taxable base or the next."
    basis := [dt22]
    applies := fun _ l =>
      l.standing == .early && l.sector != .exempt && l.sector != .attributed &&
        l.sector != .grouping && l.sector != .creditGroup && l.sector != .shipping
    outcome := fun _ l =>
      if l.sector == .unprotected then .undetermined [earlyGap, coopGap]
      else if l.sector == .socimi then .undetermined [earlyGap, socimiGap]
      else if l.sector == .party then .undetermined [earlyGap, partyGap]
      else if l.sector == .kept then .undetermined [earlyGap, keptGap]
      else if l.sector == .especiallyProtected then .undetermined [earlyGap, bonusGap]
      else .undetermined [earlyGap] }

/-- In every version, a company that had taken up the reduced rate for jobs of the text of 2004:
the rule it keeps rests on a text the mirror does not hold, and so does the rate of the kinds
whose law it does not hold. -/
def jobsAll : Exception Local Answer :=
  { name := "reduced-rate-for-jobs"
    summary := "A company that had taken up the twelfth additional provision of the text of 2004, \
      on the reduced rate for keeping or creating jobs, for the tax periods that began before 1 \
      January 2015."
    basis := [dt22jobs]
    applies := fun _ l =>
      l.standing == .jobs && l.sector != .exempt && l.sector != .attributed &&
        l.sector != .grouping && l.sector != .creditGroup && l.sector != .shipping
    outcome := fun _ l =>
      if l.sector == .unprotected then .undetermined [jobsGap, coopGap]
      else if l.sector == .socimi then .undetermined [jobsGap, socimiGap]
      else if l.sector == .party then .undetermined [jobsGap, partyGap]
      else if l.sector == .kept then .undetermined [jobsGap, keptGap]
      else if l.sector == .especiallyProtected then .undetermined [jobsGap, bonusGap]
      else .undetermined [jobsGap] }

/-- In every version, a cooperative of no kind that article 29.2 names: the first final provision
sends it to a law the mirror does not hold. -/
def unprotectedAll : Exception Local Answer :=
  { name := "other-cooperative"
    summary := "A cooperative that is neither fiscally protected nor a credit cooperative or a \
      rural bank."
    basis := [fp1]
    applies := fun _ l =>
      l.sector == .unprotected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ _ => .undetermined [coopGap] }

/-- In every version, a SOCIMI: the third final provision sends it to a law the mirror does not
hold. -/
def socimiAll : Exception Local Answer :=
  { name := "socimi"
    summary := "An entity that meets the Law 11/2009 on the SOCIMI."
    basis := [fp3]
    applies := fun _ l =>
      l.sector == .socimi && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ _ => .undetermined [socimiGap] }

/-- In every version, an entity to which a provision that the repealing provision keeps in force,
or a treaty, gives a rate or an exemption of its own: it rests on texts the mirror does not
hold. -/
def keptAll : Exception Local Answer :=
  { name := "other-law"
    summary := "An entity to which a provision of another law that the repealing provision keeps \
      in force for this tax, the provision to which article 7.1 sends the Fondos de Activos \
      Bancarios, or a treaty, gives a rate or an exemption of its own."
    basis := [kept, a3]
    applies := fun _ l =>
      l.sector == .kept && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ _ => .undetermined [keptGap] }

/-- To 31 December 2022, a political party: article 9.4 sends it to a law the mirror does not
hold. -/
def partyTo2022 : Exception Local Answer :=
  { name := "political-party"
    summary := "A political party, which article 9.4 exempts in part."
    basis := [a9partyY2015]
    applies := fun _ l =>
      l.sector == .party && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ _ => .undetermined [partyGap] }

/-- From 2023, a political party: article 9.4 sends it to a law the mirror does not hold. -/
def partyFrom2023 : Exception Local Answer :=
  { name := "political-party"
    summary := "A political party, which article 9.4 exempts in part."
    basis := [a9partyY2020]
    applies := fun _ l =>
      l.sector == .party && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ _ => .undetermined [partyGap] }

/-- In 2015, a credit institution, not new and not under letter k): 30 per cent. -/
def creditIn2015 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company and does not meet letter k)."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .credit && l.standing == .settled && !l.letterK
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- In 2015, a hydrocarbon company, not new and not under letter k): 33 per cent. -/
def hydroIn2015 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company and does not meet letter k)."
    basis := [dt34, dt34hydro]
    applies := fun _ l => l.sector == .hydrocarbons && l.standing == .settled && !l.letterK
    outcome := fun _ _ => .determined pct33 [dt34, dt34hydro] }

/-- In 2015, a new company of no kind with a rate of its own, not under letters i) or k): 15 per
cent. -/
def newIn2015 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      of no kind with a rate of its own, that does not meet letter i) or k)."
    basis := [a29newY2015]
    applies := fun _ l =>
      l.standing == .recent && l.sector == .general && !l.letterK && !l.letterI
    outcome := fun _ _ => .determined pct15 [a29newY2015] }

/-- In 2015, a new company that is a credit institution or a hydrocarbon company, not under
letter k): left to a person. -/
def newSectorIn2015 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company and does not \
      meet letter k)."
    basis := [a29newY2015, a29sixY2015, dt34hydro]
    applies := fun _ l =>
      l.standing == .recent && !l.letterK &&
        (l.sector == .credit || l.sector == .hydrocarbons)
    outcome := fun _ _ => .undetermined [newSectorY2015] }

/-- In 2015, a company of article 101, under the general rate otherwise and not under letters i)
or k): the scale of letter j). -/
def reducedIn2015 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that no rate of article 29 other than the general one \
      reaches, and that does not meet letter i) or k)."
    basis := [dt34, dt34j]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled && !l.letterK &&
        !l.letterI
    outcome := fun _ _ => .determined scale2015 [dt34, dt34j] }

/-- In 2015, a company of letter k) that no other exception reaches: 25 per cent. -/
def letterKIn2015 : Exception Local Answer :=
  { name := "letter-k"
    summary := "A company that meets letter k), is not new, is of no kind with a rate of its own, \
      does not meet letter i) and does not meet article 101."
    basis := [dt34, dt34k]
    applies := fun _ l =>
      l.letterK && l.sector == .general && l.standing == .settled && l.turnover == .large &&
        !l.letterI
    outcome := fun _ _ => .determined pct25 [dt34, dt34k] }

/-- In 2015, a company of both letter k) and article 101: left to a person. -/
def kReducedIn2015 : Exception Local Answer :=
  { name := "letter-k-and-reduced-size"
    summary := "A company that meets letter k) and article 101, is not new, is of no kind with a \
      rate of its own and does not meet letter i)."
    basis := [dt34j, dt34k]
    applies := fun _ l =>
      l.letterK && l.sector == .general && l.standing == .settled && l.turnover != .large &&
        !l.letterI
    outcome := fun _ _ => .undetermined [kScale] }

/-- In 2015, a credit institution under letter k), not new: left to a person. -/
def kCreditIn2015 : Exception Local Answer :=
  { name := "letter-k-and-credit"
    summary := "A credit institution that meets letter k) and is not new."
    basis := [dt34k, a29sixY2015]
    applies := fun _ l => l.letterK && l.sector == .credit && l.standing == .settled
    outcome := fun _ l =>
      if l.turnover == .large then .undetermined [kCredit]
      else .undetermined [kCredit, kScale] }

/-- In 2015, a hydrocarbon company under letter k), not new: left to a person. -/
def kHydroIn2015 : Exception Local Answer :=
  { name := "letter-k-and-hydrocarbons"
    summary := "A hydrocarbon company that meets letter k) and is not new."
    basis := [dt34k, dt34hydro]
    applies := fun _ l => l.letterK && l.sector == .hydrocarbons && l.standing == .settled
    outcome := fun _ l =>
      if l.turnover == .large then .undetermined [kHydro]
      else .undetermined [kHydro, kScale] }

/-- In 2015, a new company under letter k) that is a credit institution, a hydrocarbon company or
of no kind with a rate of its own: left to a person, with every point its sector and turnover
add. -/
def kNewIn2015 : Exception Local Answer :=
  { name := "new-and-letter-k"
    summary := "A new company that meets letter k) and is a credit institution, a hydrocarbon \
      company or of no kind with a rate of its own, and does not meet letter i)."
    basis := [a29newY2015, dt34k]
    applies := fun _ l =>
      l.standing == .recent && l.letterK &&
        (l.sector == .credit || l.sector == .hydrocarbons || (l.sector == .general && !l.letterI))
    outcome := fun _ l =>
      if l.sector == .credit then
        (if l.turnover == .large then .undetermined [kNew, newSectorY2015, kCredit]
          else .undetermined [kNew, newSectorY2015, kCredit, kScale])
      else if l.sector == .hydrocarbons then
        (if l.turnover == .large then .undetermined [kNew, newSectorY2015, kHydro]
          else .undetermined [kNew, newSectorY2015, kHydro, kScale])
      else (if l.turnover == .large then .undetermined [kNew] else .undetermined [kNew, kScale]) }

/-- In 2015, a company of a kind that letter i) lists, a community that owns common woodland among
them: 25 per cent, and its meetings with letters j) and k) and with a new company left to a
person. -/
def letterIIn2015 : Exception Local Answer :=
  { name := "letter-i"
    summary := "A company of a kind that letter i) lists in its numbers 1.º, 2.º and 4.º to 9.º, \
      such as a mutual insurer, a trade union or a community that owns common woodland."
    basis := [dt34, dt34list, dt34wood]
    applies := fun _ l =>
      ((l.letterI && l.sector == .general) || l.sector == .woodland) &&
        (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [iNew, kNew] else .undetermined [iNew])
      else if l.turnover == .large then
        (if l.sector == .woodland then .determined pct25 [dt34, dt34wood]
          else .determined pct25 [dt34, dt34list])
      else if l.letterK then .undetermined [iScale, kScale]
      else .undetermined [iScale] }

/-- In 2015, a company that only stores the hydrocarbons of others: 25 per cent, which letter j)
yields to, and a new one left to a person. -/
def storageIn2015 : Exception Local Answer :=
  { name := "hydrocarbon-storage"
    summary := "A company whose only activity is to store the hydrocarbons of others."
    basis := [a29storeY2015]
    applies := fun _ l =>
      l.sector == .storage && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [newKindY2015, kNew] else .undetermined [newKindY2015])
      else .determined pct25 [a29storeY2015] }

/-- In 2015, a protected cooperative: 20 per cent, which letter j) yields to, and its meetings
with letter k) and with a new company left to a person. -/
def coopIn2015 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2015]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [newKindY2015, kKind, kNew]
          else .undetermined [newKindY2015])
      else if l.letterK then .undetermined [kKind]
      else .determined pct20 [a29coopY2015] }

/-- In 2015, an especially protected cooperative: the rate of a protected cooperative, and a bonus
on its tax that rests on a law the mirror does not hold; its meetings with letter k) and with a
new company left to a person. -/
def specialIn2015 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2015, fp1]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [bonusGap, newKindY2015, kKind, kNew]
          else .undetermined [bonusGap, newKindY2015])
      else if l.letterK then .undetermined [bonusGap, kKind]
      else .undetermined [bonusGap] }

/-- In 2015, a credit cooperative or rural bank: the 25 per cent of letter i) 3.º, and its
meetings with letter j) and with a new company left to a person. -/
def creditCoopIn2015 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [dt34, dt34list, dt34coop]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [iNew, kNew] else .undetermined [iNew])
      else if l.turnover == .large then .determined pct25 [dt34, dt34list, dt34coop]
      else if l.letterK then .undetermined [iScale, kScale]
      else .undetermined [iScale] }

/-- In 2015, a credit cooperative or rural bank that is fiscally protected too: left to a person,
with every point its age, size and letter k) add. -/
def bothIn2015 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2015, dt34list, dt34coop]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        (if l.letterK then .undetermined [bothY2015, newKindY2015, iNew, kNew]
          else .undetermined [bothY2015, newKindY2015, iNew])
      else if l.turnover == .large then
        (if l.letterK then .undetermined [bothY2015, kKind] else .undetermined [bothY2015])
      else if l.letterK then .undetermined [bothY2015, iScale, kScale, kKind]
      else .undetermined [bothY2015, iScale] }

/-- In 2015, an entity of the Law 49/2002: 10 per cent, which the new-company rate yields to, and
its meeting with letter k) left to a person. -/
def charityIn2015 : Exception Local Answer :=
  { name := "law-49-2002"
    summary := "An entity to which the tax regime of the Law 49/2002 applies."
    basis := [a29charityY2015]
    applies := fun _ l =>
      l.sector == .charity && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.letterK then
        (if l.standing == .recent then .undetermined [kKind, kNew] else .undetermined [kKind])
      else if l.standing == .recent then .determined pct10 [a29charityY2015, a29newY2015]
      else .determined pct10 [a29charityY2015] }

/-- In 2015, an investment company or fund of article 29.4: 1 per cent, and its meeting with
letter k) left to a person. -/
def fundIn2015 : Exception Local Answer :=
  { name := "one-per-cent"
    summary := "An investment company or fund of article 29.4 a) to d), or the mortgage market \
      regulation fund of its letter e)."
    basis := [a29investY2015, a29housingY2015, a29mortgageY2015]
    applies := fun _ l =>
      l.sector == .investment && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.letterK then
        (if l.standing == .recent then .undetermined [kKind, kNew] else .undetermined [kKind])
      else if l.standing == .recent then
        .determined pct1 [a29investY2015, a29housingY2015, a29mortgageY2015, a29newY2015]
      else .determined pct1 [a29investY2015, a29housingY2015, a29mortgageY2015] }

/-- In 2015, a pension fund: 0 per cent, and its meeting with letter k) left to a person. -/
def pensionIn2015 : Exception Local Answer :=
  { name := "pension-fund"
    summary := "A pension fund under the text that the Real Decreto Legislativo 1/2002 approved."
    basis := [a29pensionY2015]
    applies := fun _ l =>
      l.sector == .pension && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.letterK then
        (if l.standing == .recent then .undetermined [kKind, kNew] else .undetermined [kKind])
      else if l.standing == .recent then .determined pct0 [a29pensionY2015, a29newY2015]
      else .determined pct0 [a29pensionY2015] }

/-- In 2015, a shipping company in the tonnage regime: the general rate of 28 per cent in every
case, new, of article 101 or of letter k) too. -/
def shipIn2015 : Exception Local Answer :=
  { name := "tonnage-regime"
    summary := "A shipping company in the regime of articles 113 to 117, taxed by the tonnage of \
      its ships."
    basis := [a115, dt34, dt34i]
    applies := fun _ l => l.sector == .shipping
    outcome := fun _ _ => .determined pct28 [a115, dt34, dt34i] }

/-- From 2016 to 2022, a credit institution that is not new: 30 per cent. -/
def creditFrom2016 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .credit && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- From 2016 to 2022, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2016 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2015]
    applies := fun _ l => l.sector == .hydrocarbons && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2015] }

/-- From 2016 to 2022, a new company of no kind with a rate of its own: 15 per cent. -/
def newFrom2016 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      of no kind with a rate of its own."
    basis := [a29newY2015]
    applies := fun _ l => l.standing == .recent && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2015] }

/-- From 2016 to 2022, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2016 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2015, a29sixY2015]
    applies := fun _ l =>
      l.standing == .recent && (l.sector == .credit || l.sector == .hydrocarbons)
    outcome := fun _ _ => .undetermined [newSectorY2015] }

/-- From 2016 to 2022, a company that only stores the hydrocarbons of others: 25 per cent, and a
new one left to a person. -/
def storageFrom2016 : Exception Local Answer :=
  { name := "hydrocarbon-storage"
    summary := "A company whose only activity is to store the hydrocarbons of others."
    basis := [a29storeY2015]
    applies := fun _ l =>
      l.sector == .storage && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2015]
      else .determined pct25 [a29storeY2015] }

/-- From 2016 to 2022, a protected cooperative: 20 per cent, and a new one left to a person. -/
def coopFrom2016 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2015]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2015]
      else .determined pct20 [a29coopY2015] }

/-- From 2016 to 2022, an especially protected cooperative: the rate of a protected cooperative,
and a bonus on its tax that rests on a law the mirror does not hold. -/
def specialFrom2016 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2015, fp1]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bonusGap, newKindY2015]
      else .undetermined [bonusGap] }

/-- From 2016 to 2022, a credit cooperative or rural bank: the general rate, and a new one left to
a person. -/
def creditCoopFrom2016 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2015, a29y2015]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2015]
      else .determined pct25 [a29creditY2015, a29y2015] }

/-- From 2016 to 2022, a credit cooperative or rural bank that is fiscally protected too: left to
a person, and a new one with the point of its age. -/
def bothFrom2016 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2015, a29creditY2015]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bothY2015, newKindY2015]
      else .undetermined [bothY2015] }

/-- From 2016 to 2022, an entity of the Law 49/2002: 10 per cent, which the new-company rate
yields to. -/
def charityFrom2016 : Exception Local Answer :=
  { name := "law-49-2002"
    summary := "An entity to which the tax regime of the Law 49/2002 applies."
    basis := [a29charityY2015]
    applies := fun _ l =>
      l.sector == .charity && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct10 [a29charityY2015, a29newY2015]
      else .determined pct10 [a29charityY2015] }

/-- From 2016 to 2022, an investment company or fund of article 29.4: 1 per cent, and so for an
investment company in liquidation to which the forty-first transitional provision goes on
applying letter a). -/
def fundFrom2016 : Exception Local Answer :=
  { name := "one-per-cent"
    summary := "An investment company or fund of article 29.4 a) to d), or the mortgage market \
      regulation fund of its letter e), or an investment company in liquidation to which the \
      forty-first transitional provision goes on applying letter a)."
    basis := [a29investY2015, a29housingY2015, a29mortgageY2015, dt41]
    applies := fun _ l =>
      l.sector == .investment && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        .determined pct1 [a29investY2015, a29housingY2015, a29mortgageY2015, dt41, a29newY2015]
      else .determined pct1 [a29investY2015, a29housingY2015, a29mortgageY2015, dt41] }

/-- From 2016 to 2022, a pension fund: 0 per cent. -/
def pensionFrom2016 : Exception Local Answer :=
  { name := "pension-fund"
    summary := "A pension fund under the text that the Real Decreto Legislativo 1/2002 approved."
    basis := [a29pensionY2015]
    applies := fun _ l =>
      l.sector == .pension && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct0 [a29pensionY2015, a29newY2015]
      else .determined pct0 [a29pensionY2015] }

/-- From 2016 to 2022, a shipping company in the tonnage regime: the general rate of 25 per cent
in every case, new too. -/
def shipFrom2016 : Exception Local Answer :=
  { name := "tonnage-regime"
    summary := "A shipping company in the regime of articles 113 to 117, taxed by the tonnage of \
      its ships."
    basis := [a115, a29y2015]
    applies := fun _ l => l.sector == .shipping
    outcome := fun _ _ => .determined pct25 [a115, a29y2015] }

/-- From 2016 to 2022, a community that owns common woodland: the general rate of 25 per cent,
and a new one left to a person. -/
def woodFrom2016 : Exception Local Answer :=
  { name := "common-woodland"
    summary := "A community that owns common woodland."
    basis := [a112]
    applies := fun _ l =>
      l.sector == .woodland && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [woodNew]
      else .determined pct25 [a112, a29y2015] }

/-- From 2023, a credit institution that is not new: 30 per cent. -/
def creditFrom2023 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2023]
    applies := fun _ l => l.sector == .credit && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2023] }

/-- From 2023, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2023 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2023]
    applies := fun _ l => l.sector == .hydrocarbons && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2023] }

/-- From 2023, a new company of no kind with a rate of its own: 15 per cent. -/
def newFrom2023 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      of no kind with a rate of its own."
    basis := [a29newY2023]
    applies := fun _ l => l.standing == .recent && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2023] }

/-- From 2023, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2023 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2023, a29sixY2023]
    applies := fun _ l =>
      l.standing == .recent && (l.sector == .credit || l.sector == .hydrocarbons)
    outcome := fun _ _ => .undetermined [newSectorY2023] }

/-- From 2023 to 31 December 2024, a company under 1 million euros, of no kind with a rate of its
own and not new: 23 per cent, as part of the general rate. The 23 per cent is written as the
general rate itself, which the rates that the law sets for kinds of company displace, and the
new-company paragraph follows it with "No obstante"; so it reaches only a company of no such kind
that is not new. A kind whose rate the law writes as the general rate pays the 23 per cent in an
exception of its own. -/
def microFrom2023 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is of no kind with a rate of its own."
    basis := [a29y2023]
    applies := fun _ l =>
      l.turnover == .micro && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct23 [a29y2023] }

/-- From 2023, a company that only stores the hydrocarbons of others: 25 per cent, which displaces
the 23 per cent, and a new one left to a person. -/
def storageFrom2023 : Exception Local Answer :=
  { name := "hydrocarbon-storage"
    summary := "A company whose only activity is to store the hydrocarbons of others."
    basis := [a29storeY2023]
    applies := fun _ l =>
      l.sector == .storage && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2023]
      else .determined pct25 [a29storeY2023] }

/-- From 2023 to 31 December 2024, a protected cooperative: 20 per cent, and a new one left to a
person. -/
def coopFrom2023 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2023]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2023]
      else .determined pct20 [a29coopY2023] }

/-- From 2023 to 31 December 2024, an especially protected cooperative: the rate of a protected
cooperative, and a bonus on its tax that rests on a law the mirror does not hold. -/
def specialFrom2023 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2023, fp1]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bonusGap, newKindY2023]
      else .undetermined [bonusGap] }

/-- From 2023 to 31 December 2024, a credit cooperative or rural bank: the general rate, which is
23 per cent under 1 million euros, and a new one left to a person. -/
def creditCoopFrom2023 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2023, a29y2023]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2023]
      else if l.turnover == .micro then .determined pct23 [a29creditY2023, a29y2023]
      else .determined pct25 [a29creditY2023, a29y2023] }

/-- From 2023 to 31 December 2024, a credit cooperative or rural bank that is fiscally protected
too: left to a person, and a new one with the point of its age. -/
def bothFrom2023 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2023, a29creditY2023]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bothY2023, newKindY2023]
      else .undetermined [bothY2023] }

/-- From 2023 to 31 December 2024, an entity of the Law 49/2002: 10 per cent. -/
def charityFrom2023 : Exception Local Answer :=
  { name := "law-49-2002"
    summary := "An entity to which the tax regime of the Law 49/2002 applies."
    basis := [a29charityY2023]
    applies := fun _ l =>
      l.sector == .charity && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct10 [a29charityY2023, a29newY2023]
      else .determined pct10 [a29charityY2023] }

/-- From 2023 to 31 December 2024, an investment company or fund of article 29.4: 1 per cent, and
so for an investment company in liquidation to which the forty-first transitional provision goes
on applying letter a). -/
def fundFrom2023 : Exception Local Answer :=
  { name := "one-per-cent"
    summary := "An investment company or fund of article 29.4 a) to d), or the mortgage market \
      regulation fund of its letter e), or an investment company in liquidation to which the \
      forty-first transitional provision goes on applying letter a)."
    basis := [a29sicavY2023, a29investY2023, a29housingY2023, a29mortgageY2023, dt41]
    applies := fun _ l =>
      l.sector == .investment && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        .determined pct1
          [a29sicavY2023, a29investY2023, a29housingY2023, a29mortgageY2023, dt41, a29newY2023]
      else
        .determined pct1 [a29sicavY2023, a29investY2023, a29housingY2023, a29mortgageY2023, dt41] }

/-- From 2023 to 31 December 2024, a pension fund: 0 per cent. -/
def pensionFrom2023 : Exception Local Answer :=
  { name := "pension-fund"
    summary := "A pension fund under the text that the Real Decreto Legislativo 1/2002 approved."
    basis := [a29pensionY2023]
    applies := fun _ l =>
      l.sector == .pension && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct0 [a29pensionY2023, a29newY2023]
      else .determined pct0 [a29pensionY2023] }

/-- From 2023 to 31 December 2024, a shipping company in the tonnage regime: the general rate in
every case, which is 23 per cent under 1 million euros. -/
def shipFrom2023 : Exception Local Answer :=
  { name := "tonnage-regime"
    summary := "A shipping company in the regime of articles 113 to 117, taxed by the tonnage of \
      its ships."
    basis := [a115, a29y2023]
    applies := fun _ l => l.sector == .shipping
    outcome := fun _ l =>
      if l.turnover == .micro then .determined pct23 [a115, a29y2023]
      else .determined pct25 [a115, a29y2023] }

/-- From 2023 to 31 December 2024, a community that owns common woodland: the general rate, which
is 23 per cent under 1 million euros, and a new one left to a person. -/
def woodFrom2023 : Exception Local Answer :=
  { name := "common-woodland"
    summary := "A community that owns common woodland."
    basis := [a112]
    applies := fun _ l =>
      l.sector == .woodland && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [woodNew]
      else if l.turnover == .micro then .determined pct23 [a112, a29y2023]
      else .determined pct25 [a112, a29y2023] }

/-- From 2025, a credit institution that is not new: 30 per cent. -/
def creditFrom2025 : Exception Local Answer :=
  { name := "credit-institution"
    summary := "A credit institution that is not a new company."
    basis := [a29sixY2024]
    applies := fun _ l => l.sector == .credit && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2024] }

/-- From 2025, a hydrocarbon company that is not new: 30 per cent. -/
def hydroFrom2025 : Exception Local Answer :=
  { name := "hydrocarbons"
    summary := "A hydrocarbon company that is not a new company."
    basis := [a29sixY2024]
    applies := fun _ l => l.sector == .hydrocarbons && l.standing == .settled
    outcome := fun _ _ => .determined pct30 [a29sixY2024] }

/-- From 2025, a new company of no kind with a rate of its own: 15 per cent. -/
def newFrom2025 : Exception Local Answer :=
  { name := "new-company"
    summary := "A new company in its first tax period with a positive taxable base or the next, \
      of no kind with a rate of its own."
    basis := [a29newY2024]
    applies := fun _ l => l.standing == .recent && l.sector == .general
    outcome := fun _ _ => .determined pct15 [a29newY2024] }

/-- From 2025, a new credit institution or hydrocarbon company: left to a person. -/
def newSectorFrom2025 : Exception Local Answer :=
  { name := "new-in-article-29-6"
    summary := "A new company that is a credit institution or a hydrocarbon company."
    basis := [a29newY2024, a29sixY2024]
    applies := fun _ l =>
      l.standing == .recent && (l.sector == .credit || l.sector == .hydrocarbons)
    outcome := fun _ _ => .undetermined [newSectorY2024] }

/-- In 2025, a company under 1 million euros that no other rate reaches: 21 per cent of the first
50,000 euros and 22 per cent of the rest. -/
def microIn2025 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is of no kind with a rate of its own."
    basis := [dt44y2025, dt44microY2025]
    applies := fun _ l =>
      l.turnover == .micro && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined scale2025 [dt44y2025, dt44microY2025] }

/-- In 2025, a company of article 101 that no other rate reaches: 24 per cent. -/
def reducedIn2025 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is of no kind with a rate of its own."
    basis := [dt44y2025, dt44reducedY2025]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct24 [dt44y2025, dt44reducedY2025] }

/-- In 2026, a company under 1 million euros that no other rate reaches: 19 per cent of the first
50,000 euros and 21 per cent of the rest. -/
def microIn2026 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is of no kind with a rate of its own."
    basis := [dt44y2026, dt44microY2026]
    applies := fun _ l =>
      l.turnover == .micro && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined scale2026 [dt44y2026, dt44microY2026] }

/-- In 2026, a company of article 101 that no other rate reaches: 23 per cent. -/
def reducedIn2026 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is of no kind with a rate of its own."
    basis := [dt44y2026, dt44reducedY2026]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct23 [dt44y2026, dt44reducedY2026] }

/-- From 2027, a company under 1 million euros that no other rate reaches: 17 per cent of the
first 50,000 euros and 20 per cent of the rest. -/
def microFrom2027 : Exception Local Answer :=
  { name := "under-one-million"
    summary := "A company whose turnover in the tax period before was under 1 million euros, that \
      is not new and is of no kind with a rate of its own."
    basis := [a29y2024]
    applies := fun _ l =>
      l.turnover == .micro && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined scale2027 [a29y2024] }

/-- In 2027, a company of article 101 that no other rate reaches: 22 per cent. -/
def reducedIn2027 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is of no kind with a rate of its own."
    basis := [dt44y2027]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct22 [dt44y2027] }

/-- In 2028, a company of article 101 that no other rate reaches: 21 per cent. -/
def reducedIn2028 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is of no kind with a rate of its own."
    basis := [dt44y2028]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct21 [dt44y2028] }

/-- From 2029, a company of article 101 that no other rate reaches: 20 per cent. -/
def reducedFrom2029 : Exception Local Answer :=
  { name := "reduced-size"
    summary := "A company of article 101 that is not new and is of no kind with a rate of its own."
    basis := [a29reducedY2024]
    applies := fun _ l =>
      l.turnover != .large && l.sector == .general && l.standing == .settled
    outcome := fun _ _ => .determined pct20 [a29reducedY2024] }

/-- From 2025, a company that only stores the hydrocarbons of others: 25 per cent above the
thresholds; under them, and a new one, left to a person. -/
def storageFrom2025 : Exception Local Answer :=
  { name := "hydrocarbon-storage"
    summary := "A company whose only activity is to store the hydrocarbons of others."
    basis := [a29storeY2024]
    applies := fun _ l =>
      l.sector == .storage && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [newKindY2024]
      else if l.turnover == .large then .determined pct25 [a29storeY2024]
      else .undetermined [storageSmall] }

/-- In 2025 and 2026, a protected cooperative: the rates of article 29.1 less three points, 12 per
cent for a new one; above the thresholds and under them, left to a person. -/
def coopTo2026 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2024]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct12 [a29coopY2024, a29newY2024]
      else if l.turnover == .large then .undetermined [coopCap]
      else .undetermined [coopTransition] }

/-- In 2025 and 2026, an especially protected cooperative: the rates of a protected cooperative,
and a bonus on its tax that rests on a law the mirror does not hold. -/
def specialTo2026 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2024, fp1, a17bonus]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bonusGap]
      else if l.turnover == .large then .undetermined [bonusGap, coopCap]
      else .undetermined [bonusGap, coopTransition] }

/-- In 2027 and 2028, a protected cooperative: 12 per cent for a new one, and 14 and 17 per cent
under 1 million euros; above the thresholds and of article 101, left to a person. -/
def coopTo2028 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2024]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct12 [a29coopY2024, a29newY2024]
      else if l.turnover == .large then .undetermined [coopCap]
      else if l.turnover == .micro then .determined scaleCoop [a29coopY2024, a29y2024]
      else .undetermined [coopTransition] }

/-- In 2027 and 2028, an especially protected cooperative: the rates of a protected cooperative,
and a bonus on its tax that rests on a law the mirror does not hold. -/
def specialTo2028 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2024, fp1, a17bonus]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bonusGap]
      else if l.turnover == .large then .undetermined [bonusGap, coopCap]
      else if l.turnover == .micro then .undetermined [bonusGap]
      else .undetermined [bonusGap, coopTransition] }

/-- From 2029, a protected cooperative: 12 per cent for a new one, 14 and 17 per cent under 1
million euros, and 17 per cent of article 101; above the thresholds, left to a person. -/
def coopFrom2029 : Exception Local Answer :=
  { name := "protected-cooperative"
    summary := "A protected cooperative that is not a credit cooperative or a rural bank."
    basis := [a29coopY2024]
    applies := fun _ l =>
      l.sector == .cooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct12 [a29coopY2024, a29newY2024]
      else if l.turnover == .large then .undetermined [coopCap]
      else if l.turnover == .micro then .determined scaleCoop [a29coopY2024, a29y2024]
      else .determined pct17 [a29coopY2024, a29reducedY2024] }

/-- From 2029, an especially protected cooperative: the rates of a protected cooperative, and a
bonus on its tax that rests on a law the mirror does not hold. -/
def specialFrom2029 : Exception Local Answer :=
  { name := "especially-protected-cooperative"
    summary := "A cooperative that is especially protected, other than a credit cooperative or a \
      rural bank."
    basis := [a29coopY2024, fp1, a17bonus]
    applies := fun _ l =>
      l.sector == .especiallyProtected && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bonusGap]
      else if l.turnover == .large then .undetermined [bonusGap, coopCap]
      else .undetermined [bonusGap] }

/-- In 2025, a credit cooperative or rural bank: the rates of article 29.1, which the forty-fourth
transitional provision gives for the year, both for the purposes of that article and directly to
a company that need not pay a rate other than the general one. -/
def creditCoopIn2025 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2024]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct15 [a29creditY2024, a29newY2024]
      else if l.turnover == .large then .determined pct25 [a29creditY2024, a29y2024]
      else if l.turnover == .micro then
        .determined scale2025 [a29creditY2024, dt44y2025, dt44microY2025]
      else .determined pct24 [a29creditY2024, dt44y2025, dt44reducedY2025] }

/-- In 2026, a credit cooperative or rural bank: the rates of article 29.1 for the year. -/
def creditCoopIn2026 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2024]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct15 [a29creditY2024, a29newY2024]
      else if l.turnover == .large then .determined pct25 [a29creditY2024, a29y2024]
      else if l.turnover == .micro then
        .determined scale2026 [a29creditY2024, dt44y2026, dt44microY2026]
      else .determined pct23 [a29creditY2024, dt44y2026, dt44reducedY2026] }

/-- In 2027, a credit cooperative or rural bank: the rates of article 29.1 for the year. -/
def creditCoopIn2027 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2024]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct15 [a29creditY2024, a29newY2024]
      else if l.turnover == .large then .determined pct25 [a29creditY2024, a29y2024]
      else if l.turnover == .micro then .determined scale2027 [a29creditY2024, a29y2024]
      else .determined pct22 [a29creditY2024, dt44y2027] }

/-- In 2028, a credit cooperative or rural bank: the rates of article 29.1 for the year. -/
def creditCoopIn2028 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2024]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct15 [a29creditY2024, a29newY2024]
      else if l.turnover == .large then .determined pct25 [a29creditY2024, a29y2024]
      else if l.turnover == .micro then .determined scale2027 [a29creditY2024, a29y2024]
      else .determined pct21 [a29creditY2024, dt44y2028] }

/-- From 2029, a credit cooperative or rural bank: the rates of article 29.1 by its size, and 15
per cent for a new one. -/
def creditCoopFrom2029 : Exception Local Answer :=
  { name := "credit-cooperative"
    summary := "A credit cooperative or a rural bank that is not fiscally protected."
    basis := [a29creditY2024]
    applies := fun _ l =>
      l.sector == .creditCooperative && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct15 [a29creditY2024, a29newY2024]
      else if l.turnover == .large then .determined pct25 [a29creditY2024, a29y2024]
      else if l.turnover == .micro then .determined scale2027 [a29creditY2024, a29y2024]
      else .determined pct20 [a29creditY2024, a29reducedY2024] }

/-- In 2025 and 2026, a credit cooperative or rural bank that is fiscally protected too: left to a
person, with the point of a protected cooperative of its size. -/
def bothTo2026 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2024, a29creditY2024]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bothY2024]
      else if l.turnover == .large then .undetermined [bothY2024, coopCap]
      else .undetermined [bothY2024, coopTransition] }

/-- In 2027 and 2028, a credit cooperative or rural bank that is fiscally protected too: left to a
person, with the point of a protected cooperative of its size. -/
def bothTo2028 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2024, a29creditY2024]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bothY2024]
      else if l.turnover == .large then .undetermined [bothY2024, coopCap]
      else if l.turnover == .micro then .undetermined [bothY2024]
      else .undetermined [bothY2024, coopTransition] }

/-- From 2029, a credit cooperative or rural bank that is fiscally protected too: left to a
person, with the point of a protected cooperative above the thresholds. -/
def bothFrom2029 : Exception Local Answer :=
  { name := "protected-credit-cooperative"
    summary := "A credit cooperative or a rural bank that is fiscally protected too."
    basis := [a29coopY2024, a29creditY2024]
    applies := fun _ l =>
      l.sector == .protectedCredit && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [bothY2024]
      else if l.turnover == .large then .undetermined [bothY2024, coopCap]
      else .undetermined [bothY2024] }

/-- From 2025, an entity of the Law 49/2002: 10 per cent, which the rates for size yield to. -/
def charityFrom2025 : Exception Local Answer :=
  { name := "law-49-2002"
    summary := "An entity to which the tax regime of the Law 49/2002 applies."
    basis := [a29charityY2024]
    applies := fun _ l =>
      l.sector == .charity && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct10 [a29charityY2024, a29newY2024]
      else .determined pct10 [a29charityY2024] }

/-- From 2025, an investment company or fund of article 29.4: 1 per cent. -/
def fundFrom2025 : Exception Local Answer :=
  { name := "one-per-cent"
    summary := "An investment company or fund of article 29.4 a) to d), or the mortgage market \
      regulation fund of its letter e)."
    basis := [a29sicavY2024, a29investY2024, a29housingY2024, a29mortgageY2024]
    applies := fun _ l =>
      l.sector == .investment && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then
        .determined pct1
          [a29sicavY2024, a29investY2024, a29housingY2024, a29mortgageY2024, a29newY2024]
      else .determined pct1 [a29sicavY2024, a29investY2024, a29housingY2024, a29mortgageY2024] }

/-- From 2025, a pension fund: 0 per cent. -/
def pensionFrom2025 : Exception Local Answer :=
  { name := "pension-fund"
    summary := "A pension fund under the text that the Real Decreto Legislativo 1/2002 approved."
    basis := [a29pensionY2024]
    applies := fun _ l =>
      l.sector == .pension && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .determined pct0 [a29pensionY2024, a29newY2024]
      else .determined pct0 [a29pensionY2024] }

/-- From 2025, a shipping company in the tonnage regime: the general rate of 25 per cent in every
case, new or of article 101 too; under 1 million euros, left to a person. -/
def shipFrom2025 : Exception Local Answer :=
  { name := "tonnage-regime"
    summary := "A shipping company in the regime of articles 113 to 117, taxed by the tonnage of \
      its ships."
    basis := [a115, a29y2024]
    applies := fun _ l => l.sector == .shipping
    outcome := fun _ l =>
      if l.turnover == .micro then .undetermined [shipScale]
      else .determined pct25 [a115, a29y2024] }

/-- From 2025, a community that owns common woodland: the general rate of 25 per cent above the
thresholds; under them, and a new one, left to a person. -/
def woodFrom2025 : Exception Local Answer :=
  { name := "common-woodland"
    summary := "A community that owns common woodland."
    basis := [a112]
    applies := fun _ l =>
      l.sector == .woodland && (l.standing == .recent || l.standing == .settled)
    outcome := fun _ l =>
      if l.standing == .recent then .undetermined [woodNew]
      else if l.turnover == .large then .determined pct25 [a112, a29y2024]
      else .undetermined [woodSmall] }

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
        kReducedIn2015, kCreditIn2015, kHydroIn2015, kNewIn2015, letterIIn2015, storageIn2015,
        coopIn2015, specialIn2015, creditCoopIn2015, bothIn2015, charityIn2015, fundIn2015,
        pensionIn2015, partyTo2022, shipIn2015, creditGroupAll, unprotectedAll, socimiAll, keptAll,
        earlyAll, jobsAll, exemptTo2022, attributedTo2022, groupingAll] }

/-- The tax periods that begin from 2016 to 2022: 25 per cent. -/
def from2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 1, day := 1 },
                 stop := some { year := 2022, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2015]
        outcome := fun _ _ => .determined pct25 [a29y2015] }
    exceptions :=
      [creditFrom2016, hydroFrom2016, newFrom2016, newSectorFrom2016, storageFrom2016, coopFrom2016,
        specialFrom2016, creditCoopFrom2016, bothFrom2016, charityFrom2016, fundFrom2016,
        pensionFrom2016, partyTo2022, shipFrom2016, woodFrom2016, creditGroupAll, unprotectedAll,
        socimiAll, keptAll, earlyAll, jobsAll, exemptTo2022, attributedTo2022, groupingAll] }

/-- The tax periods that begin from 1 January 2023 to 31 December 2024: 25 per cent, and 23 per
cent under 1 million euros. The version of 2025 ends it, from the day that paragraph Tres of the
eighth final provision of the Law 7/2024 names, and not the mirror's 21 December 2024. -/
def from2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 1, day := 1 },
                 stop := some { year := 2024, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2023]
        outcome := fun _ _ => .determined pct25 [a29y2023] }
    exceptions :=
      [creditFrom2023, hydroFrom2023, newFrom2023, newSectorFrom2023, microFrom2023,
        storageFrom2023, coopFrom2023, specialFrom2023, creditCoopFrom2023, bothFrom2023,
        charityFrom2023, fundFrom2023, pensionFrom2023, partyFrom2023, shipFrom2023, woodFrom2023,
        creditGroupAll, unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll, exemptFrom2023,
        attributedFrom2023, groupingAll] }

/-- The tax periods that begin in 2025, from the day that paragraph Tres of the eighth final
provision of the Law 7/2024 names. -/
def in2025 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 1, day := 1 },
                 stop := some { year := 2025, month := 12, day := 31 } }
    general :=
      { name := "tipo-general"
        summary := "A company that no exception reaches."
        basis := [a29y2024, effect2025]
        outcome := fun _ _ => .determined pct25 [a29y2024, effect2025] }
    exceptions :=
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microIn2025, reducedIn2025,
        storageFrom2025, coopTo2026, specialTo2026, creditCoopIn2025, bothTo2026, charityFrom2025,
        fundFrom2025, pensionFrom2025, partyFrom2023, shipFrom2025, woodFrom2025, creditGroupAll,
        unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll, exemptFrom2023, attributedFrom2023,
        groupingAll]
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
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microIn2026, reducedIn2026,
        storageFrom2025, coopTo2026, specialTo2026, creditCoopIn2026, bothTo2026, charityFrom2025,
        fundFrom2025, pensionFrom2025, partyFrom2023, shipFrom2025, woodFrom2025, creditGroupAll,
        unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll, exemptFrom2023, attributedFrom2023,
        groupingAll]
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
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microFrom2027, reducedIn2027,
        storageFrom2025, coopTo2028, specialTo2028, creditCoopIn2027, bothTo2028, charityFrom2025,
        fundFrom2025, pensionFrom2025, partyFrom2023, shipFrom2025, woodFrom2025, creditGroupAll,
        unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll, exemptFrom2023, attributedFrom2023,
        groupingAll]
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
      [creditFrom2025, hydroFrom2025, newFrom2025, newSectorFrom2025, microFrom2027, reducedIn2028,
        storageFrom2025, coopTo2028, specialTo2028, creditCoopIn2028, bothTo2028, charityFrom2025,
        fundFrom2025, pensionFrom2025, partyFrom2023, shipFrom2025, woodFrom2025, creditGroupAll,
        unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll, exemptFrom2023, attributedFrom2023,
        groupingAll]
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
        reducedFrom2029, storageFrom2025, coopFrom2029, specialFrom2029, creditCoopFrom2029,
        bothFrom2029, charityFrom2025, fundFrom2025, pensionFrom2025, partyFrom2023, shipFrom2025,
        woodFrom2025, creditGroupAll, unprotectedAll, socimiAll, keptAll, earlyAll, jobsAll,
        exemptFrom2023, attributedFrom2023, groupingAll]
    precedence := [microFirstFrom2029] }

/-- Spain's corporate income tax rate cell. The date is the first day of the company's tax
period, and the standard company is of no kind that an exception names. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { sector := .general, standing := .settled, turnover := .large, letterK := false
        letterI := false }
    versions := [in2015, from2016, from2023, in2025, in2026, in2027, in2028, from2029] }

end OWL.World.ES.Cells.TaxCorporateIncomeRate
