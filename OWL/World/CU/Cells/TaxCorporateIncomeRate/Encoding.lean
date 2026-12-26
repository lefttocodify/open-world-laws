import OWL.World.CU.Cells.TaxCorporateIncomeRate.Local

/-!
# Cuba's corporate income tax rate: the encoding

Ley 113/2012, on the tax system, in force from 1 January 2013, charges the tax on profits, the
Impuesto sobre Utilidades. Its article 97 sets a rate of up to 35 per cent, and its first final
provision lets only the budget law of the year change the rates, the bases and the payers. The
budget law of each year from 2013 to 2026 sets the general rate at 35 per cent and keeps the
exceptions of Ley 113/2012. The text mirror holds no budget law from 2027, so the rate of every
later year is a gap, for each class too.

The cell's date is a day of the year in which the company makes the profit. The exceptions are the
kinds of company to which Ley 113/2012 gives a rate of its own, or none; the joint ventures and the
parties to contracts of association, by Ley 77/1995, on foreign investment, until 27 June 2014 and
by Ley 118/2014 from the next day, and the companies that keep the benefits of the law before it;
the new cooperatives outside agriculture that Resoluciones 124/2016, 361/2019 and 348/2021 exempt in
their first months, from 2 May 2016 to 2023, and the new small companies that Resolución 350/2021
exempts from 18 September 2021; the cooperatives with capped prices whose tax the ministry of
finance could reduce, from 2 May 2016 to 17 September 2021; the small companies in the month of
their registration, by Resolución 306/2023, from 2024; and the agricultural cooperatives that a
budget law exonerates for a year.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- Ley 113/2012, seventh final provision: in force on 1 January 2013. -/
def force2013 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/disposicion-final-septima"
    version := "2013-01-01", language := "es"
    quote := "La presente Ley entra en vigor de conjunto con el Decreto del Consejo de Ministros \
      que la complementa el día primero del mes de enero del año 2013." }

/-- Ley 113/2012, first final provision: only the budget law of the year changes the rates. -/
def onlyBudget : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/disposicion-final-primera"
    version := "2013-01-01", language := "es"
    quote := "Los tipos impositivos, las bases imponibles y los sujetos de los tributos que se \
      establecen en la presente Ley; solo pueden ser modificados por la Ley Anual del Presupuesto \
      del año que corresponda." }

/-- Ley 113/2012, article 68: who owes the tax on profits. -/
def payers : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-68"
    version := "2013-01-01", language := "es"
    quote := "Se establece un Impuesto sobre Utilidades al que están obligadas las personas \
      jurídicas, cubanas y extranjeras que obtengan utilidades imponibles, con independencia a su \
      forma de organización o régimen de propiedad." }

/-- Ley 113/2012, article 97, first paragraph: a rate of up to 35 per cent. -/
def ceiling : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-97"
    version := "2013-01-01", language := "es"
    quote := "El Impuesto sobre Utilidades se paga aplicando un tipo impositivo de hasta el \
      treinta y cinco por ciento (35 %) sobre la utilidad imponible." }

/-- Ley 113/2012, article 97, second paragraph: the exploitation of natural resources. -/
def raised : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-97"
    version := "2013-01-01", language := "es"
    quote := "cuando concurra la explotación de recursos naturales, renovables o no, el Consejo \
      de Ministros puede aumentar el tipo impositivo del Impuesto hasta el cincuenta por ciento \
      (50 %), según el recurso natural de que se trate." }

/-- Ley 113/2012, article 73, second paragraph: the taxable profit of a foreign company with no
permanent establishment is all its income. -/
def grossBase : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-73"
    version := "2013-01-01", language := "es"
    quote := "La utilidad imponible que las personas jurídicas extranjeras obtengan sin mediación \
      de establecimiento permanente y procedan de actividades económicas realizadas en el país, \
      está constituida por el total de los ingresos sin deducción alguna." }

/-- Ley 113/2012, article 98: 4 per cent for a foreign company with no permanent establishment. -/
def foreignRate : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-98"
    version := "2013-01-01", language := "es"
    quote := "a los ingresos que las personas jurídicas extranjeras obtengan en el país, sin \
      mediación de establecimiento permanente, se les aplica un tipo impositivo del cuatro por \
      ciento (4 %)." }

/-- Ley 113/2012, article 100: the rate of those who have a special regime. -/
def special : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-100"
    version := "2013-01-01", language := "es"
    quote := "Los sujetos del Impuesto sobre Utilidades que disfruten de un Régimen Especial, \
      aplican el tipo impositivo que se establezca en la presente Ley y otras normas que se \
      dicten a tales efectos." }

/-- Ley 113/2012, article 101: those exempt from the tax. -/
def exempted : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-101"
    version := "2013-01-01", language := "es"
    quote := "Están exentos del Impuesto sobre Utilidades:" }

/-- Ley 113/2012, article 101 a): the central bank. -/
def exemptBank : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-101"
    version := "2013-01-01", language := "es"
    quote := "el Banco Central de Cuba;" }

/-- Ley 113/2012, article 101 b): religious and fraternal institutions. -/
def exemptFaith : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-101"
    version := "2013-01-01", language := "es"
    quote := "las instituciones religiosas y fraternales, reconocidas legalmente en el Registro \
      de Asociaciones;" }

/-- Ley 113/2012, article 101 c): international non-profit institutions. -/
def exemptWorld : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-101"
    version := "2013-01-01", language := "es"
    quote := "las instituciones internacionales sin fines de lucro con personalidad jurídica y \
      sede central en el territorio nacional." }

/-- Ley 113/2012, article 106: cooperatives outside agriculture. -/
def coopBase : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-106"
    version := "2013-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan el Impuesto sobre Utilidades con base en la \
      utilidad fiscal percápita, en los términos que se establecen en los artículos siguientes." }

/-- Ley 113/2012, article 108: the profit for each member, to which a scale applies. -/
def coopScale : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-108"
    version := "2013-01-01", language := "es"
    quote := "El resultado se divide entre la cantidad de miembros de la cooperativa, \
      obteniéndose la utilidad fiscal percápita, a la que se le aplica la siguiente escala \
      progresiva expresada en CUP:" }

/-- Ley 113/2012, article 108, last paragraph: the tax of the whole cooperative. -/
def coopTotal : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-108"
    version := "2013-01-01", language := "es"
    quote := "El resultado obtenido a partir de aplicar esta escala progresiva, se multiplica por \
      la cantidad de miembros de la cooperativa, determinándose el monto a pagar." }

/-- Ley 113/2012, article 109: who pays on gross income. -/
def grossWho : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-109"
    version := "2013-01-01", language := "es"
    quote := "Utilizan la modalidad de Ingresos Brutos para el pago del Impuesto sobre Utilidades \
      las personas jurídicas cubanas y las extranjeras con establecimiento permanente en el \
      territorio nacional, cuando por las características que revista su forma de organización, \
      no sea posible la determinación, de manera fehaciente, de su utilidad imponible" }

/-- Ley 113/2012, article 110: the base is all the income. -/
def grossIs : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-110"
    version := "2013-01-01", language := "es"
    quote := "La base imponible del Impuesto sobre Utilidades en la modalidad de Ingresos Brutos, \
      lo constituye la cuantía íntegra de los ingresos devengados en el período impositivo \
      correspondiente" }

/-- Ley 113/2012, article 111: the rates of annex 1, by activity. -/
def grossRates : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-111"
    version := "2013-01-01", language := "es"
    quote := "Los sujetos a que se contrae el artículo precedente aplican sobre la base \
      imponible, los tipos impositivos que se consignan en el Anexo No. 1 de la presente Ley, de \
      acuerdo con las actividades económicas que desarrollen." }

/-- Ley 113/2012, annex 1: the highest of its rates. -/
def grossTop : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/anexo-1"
    version := "2013-01-01", language := "es"
    quote := "1020 Actividades de servicios relacionadas con la extracción de petróleo y gas, \
      excepto la prospección.\t9.0 %" }

/-- Ley 113/2012, article 366: the special regime of agriculture. -/
def farmWho : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-366"
    version := "2013-01-01", language := "es"
    quote := "Pagan el Impuesto sobre Utilidades con sujeción al régimen especial a que contraen \
      los artículos siguientes, las cooperativas de Producción Agropecuaria, en lo adelante CPA, \
      las unidades Básicas de Producción Cooperativa, en lo adelante UBPC, las Cooperativas de \
      Créditos y Servicios, en lo adelante CCS, dedicadas a la actividad agropecuaria, las \
      unidades estatales de producción agropecuaria, en lo adelante granjas estatales, las \
      empresas y cualesquiera otras entidades estatales de producción agropecuaria, \
      independientemente a su forma de organización." }

/-- Ley 113/2012, article 369: the net income for each member, to which a scale applies. -/
def farmBase : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-369"
    version := "2013-01-01", language := "es"
    quote := "Al resultado de esta operación se le adicionan los ingresos pagados como anticipos \
      a sus miembros, dividiéndose entre la cantidad de miembros, y obteniendo el ingreso neto \
      percápita que constituye la base imponible sobre la que se aplica la siguiente escala \
      progresiva, expresada en pesos cubanos (CUP):" }

/-- Ley 113/2012, article 369: the last band of the scale. -/
def farmTop : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-369"
    version := "2013-01-01", language := "es"
    quote := "El exceso de 46 500.00\t17,5 %" }

/-- Ley 113/2012, article 369, last paragraph: more than half of the income from elsewhere. -/
def farmFixed : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-369"
    version := "2013-01-01", language := "es"
    quote := "Cuando más del cincuenta por ciento (50 %) de sus ingresos no provengan de la venta \
      de sus producciones agropecuarias aplican como tipo impositivo fijo el último tramo de la \
      escala anterior." }

/-- Ley 113/2012, article 370: the tax of the whole cooperative. -/
def farmTotal : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-370"
    version := "2013-01-01", language := "es"
    quote := "Para el cálculo a que se refiere el artículo precedente, el importe determinado a \
      partir de la aplicación de los tipos impositivos anteriores, se multiplica por la cantidad \
      de miembros de la Cooperativa." }

/-- Ley 113/2012, article 371: cooperativas de créditos y servicios. -/
def creditRate : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-371"
    version := "2013-01-01", language := "es"
    quote := "Las CCS pagan este Impuesto aplicando un tipo impositivo de diecisiete punto cinco \
      por ciento (17.5 %) sobre la utilidad neta imponible, siempre que más del cincuenta por \
      ciento (50 %) de sus ingresos provengan de la comercialización de producciones \
      agropecuarias y/o de la prestación de servicios vinculados a este sector;" }

/-- Ley 113/2012, article 372: state entities of agricultural production. -/
def stateRate : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-372"
    version := "2013-01-01", language := "es"
    quote := "Las unidades estatales de producción agropecuaria (granjas estatales), las empresas \
      y cualesquiera otras entidades estatales de producción agropecuaria, independientemente a \
      su forma de organización, que no estén constituidas como CCS, CPA o UBPC, pagan el Impuesto \
      sobre Utilidades aplicando un tipo impositivo de diecisiete punto cinco por ciento (17.5 %) \
      sobre la utilidad neta imponible, siempre que más del cincuenta por ciento (50 %) de sus \
      ingresos provengan de la venta de sus producciones agropecuarias." }

/-- Ley 174/2024, the budget law for 2025, article 69: the general rate and its exceptions. -/
def general2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-69"
    version := "2025-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” y en el \
      Decreto No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 174/2024, seventh final provision: its first and last day. -/
def term2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/disposicion-final-septima"
    version := "2025-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2025." }

/-- Ley 174/2024, article 70: cooperative units exonerated for the operations of 2024. -/
def exonerated2024 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-70"
    version := "2025-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2024 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones," }

/-- Ley 181/2025, the budget law for 2026, article 53.1: the general rate and its exceptions. -/
def general2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-53"
    version := "2026-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” de 29 \
      de marzo de 2014 y en el Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de \
      Desarrollo Mariel” de 19 de septiembre de 2013." }

/-- Ley 181/2025, sixth final provision: its first and last day. -/
def term2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/disposicion-final-sexta"
    version := "2026-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2026." }

/-- Ley 181/2025, article 54: cooperative units exonerated for the operations of 2025. -/
def exonerated2025 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-54"
    version := "2026-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2025 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones," }

/-- Ley 174/2024, article 72: agricultural cooperatives pay on their income of 2024 by Ley 113. -/
def settled2024 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-72"
    version := "2025-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa que no están comprendidas en lo dispuesto en el \
      Artículo 70 de esta Ley, liquidan y pagan este impuesto por los ingresos obtenidos en el \
      año 2024, mediante declaración jurada que presentan en el año 2025, de conformidad con lo \
      establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 181/2025, article 56: agricultural cooperatives pay on their income of 2025 by Ley 113. -/
def settled2025 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-56"
    version := "2026-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa que no están comprendidas en lo dispuesto en el \
      Artículo 54 de esta Ley, liquidan y pagan este impuesto por los ingresos obtenidos en el \
      año 2025, mediante declaración jurada que presentan en el año 2026, de conformidad con lo \
      establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 77/1995, article 38: joint ventures and the parties to contracts of association owe the tax
on profits. -/
def payers77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-38"
    version := "1995-09-06", language := "es"
    quote := "Las empresas mixtas, los inversionistas extranjeros y los inversionistas nacionales \
      partes en contratos de asociación económica internacional, están sujetos al pago de las \
      obligaciones fiscales siguientes:" }

/-- Ley 77/1995, article 9: joint ventures and the parties to contracts of association pay by the
law's own regime until their term ends. -/
def regime77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-9"
    version := "1995-09-06", language := "es"
    quote := "Las empresas mixtas y las partes en los contratos de asociación económica \
      internacional, pagan los impuestos que figuran en el régimen especial que dispone esta Ley, \
      hasta el vencimiento del término por el que fueron autorizadas." }

/-- Ley 77/1995, article 39 a): 30 per cent for joint ventures and the parties to contracts of
association. -/
def rate77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-39"
    version := "1995-09-06", language := "es"
    quote := "El Impuesto sobre Utilidades, se paga aplicando un tipo impositivo del treinta por \
      ciento (30%) sobre la utilidad neta imponible." }

/-- Ley 77/1995, article 39: the rate stands in a list of benefits. -/
def benefits77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-39"
    version := "1995-09-06", language := "es"
    quote := "A los fines de esta Ley, el pago de los impuestos por las personas naturales y \
      jurídicas mencionadas en el Artículo anterior, tiene los beneficios siguientes:" }

/-- Ley 77/1995, article 39 a): the Executive Committee may exonerate profit reinvested in the
country. -/
def reinvested77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-39"
    version := "1995-09-06", language := "es"
    quote := "En los casos que por interés de la nación se considere conveniente, el Comité \
      Ejecutivo del Consejo de Ministros podrá exonerar en parte o en su totalidad, el pago de \
      impuesto sobre utilidades netas que se reinvierta en el país." }

/-- Ley 77/1995, article 39 b): the exploitation of natural resources. -/
def raised77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-39"
    version := "1995-09-06", language := "es"
    quote := "Cuando concurre la explotación de recursos naturales, renovables o no, puede \
      aumentarse el tipo impositivo del Impuesto sobre Utilidades por decisión del del Comité \
      Ejecutivo del Consejo de Ministros. En este caso, el tipo impositivo puede elevarse hasta \
      un cincuenta por ciento (50%)." }

/-- Ley 77/1995, article 43: the ministry of finance may grant exemptions and other benefits. -/
def granted77 : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-43"
    version := "1995-09-06", language := "es"
    quote := "puede conceder exenciones totales o parciales, de manera temporal, u otorgar los \
      beneficios que correspondan, con relación al sistema tributario especial." }

/-- Ley 118/2014, first transitional provision: the law applies from then on to what exists already.
-/
def onward118 : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-transitoria-primera"
    version := "2014-06-28", language := "es"
    quote := "Esta Ley es de aplicación en lo sucesivo a las asociaciones económicas \
      internacionales, a las empresas de capital totalmente extranjero existentes y a las que \
      están en operaciones a la fecha de su entrada en vigor." }

/-- Ley 118/2014, third final provision: in force ninety days after its approval. -/
def force118 : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-final-tercera"
    version := "2014-06-28", language := "es"
    quote := "La presente Ley entra en vigor a los noventa días siguientes de su aprobación." }

/-- Ley 118/2014, article 36.1: 15 per cent for joint ventures and parties to association
contracts. -/
def jointRate : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-36"
    version := "2014-06-28", language := "es"
    quote := "El impuesto sobre utilidades, se paga por las empresas mixtas, los inversionistas \
      nacionales y extranjeros partes en contratos de asociación económica internacional \
      aplicando un tipo impositivo del quince por ciento sobre la utilidad neta imponible." }

/-- Ley 118/2014, article 36.2: exempt for eight years, or longer. -/
def jointFree : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-36"
    version := "2014-06-28", language := "es"
    quote := "Se exime del pago del impuesto sobre utilidades a las empresas mixtas y partes en \
      los contratos de asociación económica internacional por un período de ocho años a partir de \
      su constitución. El Consejo de Ministros podrá extender el período de exención aprobado." }

/-- Ley 118/2014, article 36.4: the exploitation of natural resources. -/
def jointRaised : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-36"
    version := "2014-06-28", language := "es"
    quote := "Cuando concurra la explotación de recursos naturales, renovables o no, puede \
      aumentarse el tipo impositivo del impuesto sobre utilidades por decisión del Consejo de \
      Ministros. En este caso puede elevarse hasta en un cincuenta por ciento." }

/-- Ley 118/2014, article 43.1: the contracts that keep the general rules. -/
def contractsOut : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/articulo-43"
    version := "2014-06-28", language := "es"
    quote := "Se excluyen de lo establecido en los artículos precedentes a los inversionistas \
      nacionales y extranjeros partes en contratos de asociación económica internacional que \
      tengan por objeto la administración hotelera, productiva o de servicios y la prestación de \
      servicios profesionales, que tributan con arreglo a lo dispuesto en la Ley del Sistema \
      Tributario y las normas que la complementan." }

/-- Ley 118/2014, first transitional provision: the benefits of the earlier laws go on. -/
def keptBenefits : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-transitoria-primera"
    version := "2014-06-28", language := "es"
    quote := "Los beneficios concedidos al amparo del Decreto-Ley No. 50 “Sobre asociación \
      económica entre entidades cubanas y extranjeras”, de 15 de febrero de 1982 y de la Ley No. \
      77 “Ley de la Inversión Extranjera”, de 5 de septiembre de 1995, se mantienen durante todo \
      el plazo de vigencia de la asociación económica internacional o de la empresa de capital \
      totalmente extranjero." }

/-- Ley 164/2023, the budget law for 2024, article 71: the general rate and its exceptions. -/
def general2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-71"
    version := "2024-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” y en el \
      Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 164/2023, seventh final provision: its first and last day. -/
def term2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/disposicion-final-septima"
    version := "2024-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2024." }

/-- Ley 164/2023, article 72: cooperative units exonerated for the operations of 2023. -/
def exonerated2023 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-72"
    version := "2024-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2023 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones," }

/-- Ley 164/2023, article 74: agricultural cooperatives pay on their income of 2023 by Ley 113. -/
def settled2023 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-74"
    version := "2024-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa del sector no cañero que no están comprendidas \
      en lo dispuesto en el Artículo 72 de esta Ley, liquidan y pagan este impuesto por los \
      ingresos obtenidos en el año 2023, mediante declaración jurada que presentan en el año \
      2024, de conformidad con lo establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 114/2012, the budget law for 2013, article 52: the general rate and its exceptions. -/
def general2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-52"
    version := "2013-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley No. 113 “Del Sistema Tributario”, en la Ley No. 77 “Sobre la Inversión Extranjera” y \
      las normas que en materia tributaria establecen, conforme a esta última Ley, tipos \
      impositivos específicos u otras adecuaciones." }

/-- Ley 114/2012, article 46: the taxes it applies in 2013, the tax on profits among them. -/
def term2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-46"
    version := "2013-01-01", language := "es"
    quote := "Se aplican en el año 2013 a tenor de lo establecido en la Ley No. 113 “Del Sistema \
      Tributario”, los tributos que se detallan a continuación" }

/-- Ley 114/2012, article 53: agricultural cooperatives exonerated for 2013. -/
def exonerated2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-53"
    version := "2013-01-01", language := "es"
    quote := "Exonerar de la Liquidación Anual del Impuesto sobre las Utilidades correspondiente \
      al año 2013, a las cooperativas de producción agropecuaria y a las unidades básicas de \
      producción cooperativa del sector no cañero; así como del pago de este Impuesto a todas las \
      cooperativas de créditos y servicios" }

/-- Ley 114/2012, second special provision: the tax regime of Ley 77 goes on. -/
def ratified2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/disposicion-especial-segunda"
    version := "2013-01-01", language := "es"
    quote := "Se ratifica el Régimen Especial Tributario previsto en la Ley No. 77 “De la \
      Inversión Extranjera”, de fecha 5 de septiembre de 1995." }

/-- Ley 117/2013, the budget law for 2014, article 59: the general rate and its exceptions. -/
def general2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-59"
    version := "2014-01-01", language := "es"
    quote := "Para el cálculo de este impuesto se aplica con carácter general el tipo impositivo \
      del treinta y cinco por ciento (35 %) salvo las excepciones previstas en la Ley No. 113 \
      “Del Sistema Tributario”, en la legislación vigente sobre inversión extranjera y en el \
      Decreto No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 117/2013, article 52: the taxes it applies in 2014, the tax on profits among them. -/
def term2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-52"
    version := "2014-01-01", language := "es"
    quote := "Aplicar en el año 2014 conforme a lo establecido en la Ley No.113 “Del Sistema \
      Tributario”, de fecha 23 de julio de 2012, los tributos que se detallan a continuación" }

/-- Ley 117/2013, article 61: agricultural cooperatives exonerated for 2014. -/
def exonerated2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-61"
    version := "2014-01-01", language := "es"
    quote := "Exonerar de la Liquidación Anual del Impuesto sobre las Utilidades correspondientes \
      al año 2014, a las cooperativas de producción agropecuaria y a las unidades básicas de \
      producción cooperativa del sector no cañero, así como del pago de este Impuesto a todas las \
      cooperativas de créditos y servicios, siempre que más del cincuenta por ciento (50 %) de \
      sus ingresos provengan de la comercialización de producciones agropecuarias o de la \
      prestación de servicios vinculados a este sector" }

/-- Ley 117/2013, article 60: cooperatives outside agriculture pay by Ley 113. -/
def coop2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-60"
    version := "2014-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias liquidan y pagan este impuesto de conformidad con \
      lo establecido en la Ley No. 113 “Del Sistema Tributario” y en las disposiciones \
      complementarias establecidas por el Ministro de Finanzas y Precios a estos efectos." }

/-- Ley 119/2014, the budget law for 2015, article 72: the general rate and its exceptions. -/
def general2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-72"
    version := "2015-01-01", language := "es"
    quote := "Para el cálculo de este Impuesto se aplica con carácter general el tipo impositivo \
      del treinta y cinco por ciento (35 %) salvo las excepciones previstas en la Ley No. 113 \
      “Del Sistema Tributario”, en la Ley No.118 “Ley de la Inversión Extranjera” y en el Decreto \
      No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 119/2014, article 64: the taxes it applies in 2015, the tax on profits among them. -/
def term2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-64"
    version := "2015-01-01", language := "es"
    quote := "Aplicar en el año 2015 conforme a lo establecido en la Ley No. 113 “Del Sistema \
      Tributario”, de fecha 23 de julio de 2012, los tributos que se detallan a continuación" }

/-- Ley 119/2014, article 74: agricultural cooperatives exonerated for 2015. -/
def exonerated2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-74"
    version := "2015-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre las utilidades por las \
      operaciones correspondientes al año 2015, a las unidades básicas de producción cooperativa \
      del sector no cañero, así como a las cooperativas de créditos y servicios, siempre que más \
      del cincuenta por ciento (50 %) de sus ingresos provengan de la comercialización de \
      producciones agropecuarias o de la prestación de servicios vinculados a estas producciones" }

/-- Ley 119/2014, article 76: CPA pay on their income of 2015 by Ley 113. -/
def pays2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-76"
    version := "2015-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria liquidan y pagan este Impuesto, por los \
      ingresos obtenidos en el año 2015, mediante declaración jurada que presentan en el 2016, de \
      conformidad con lo establecido en la Ley No. 113 “Del Sistema Tributario”." }

/-- Ley 119/2014, article 73: cooperatives outside agriculture pay by Ley 113. -/
def coop2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-73"
    version := "2015-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias liquidan y pagan este Impuesto de conformidad con \
      lo establecido en la Ley No. 113 “Del Sistema Tributario” y en las disposiciones \
      complementarias establecidas por el Ministerio de Finanzas y Precios a estos efectos." }

/-- Ley 120/2015, the budget law for 2016, article 78: the general rate and its exceptions. -/
def general2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-78"
    version := "2016-01-01", language := "es"
    quote := "Para el cálculo de este Impuesto se aplica con carácter general el tipo impositivo \
      del treinta y cinco por ciento (35 %) salvo las excepciones previstas en la Ley No. 113 \
      “Del Sistema Tributario”, en la Ley No.118 “Ley de la Inversión Extranjera” y en el Decreto \
      No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 120/2015, article 71: the taxes it applies in 2016, the tax on profits among them. -/
def term2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-71"
    version := "2016-01-01", language := "es"
    quote := "Aplicar en el año 2016 conforme a lo establecido en la Ley No. 113 “Del Sistema \
      Tributario”, de fecha 23 de julio de 2012, los tributos que se detallan a continuación" }

/-- Ley 120/2015, article 80: agricultural cooperatives exonerated for 2016. -/
def exonerated2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-80"
    version := "2016-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2016, a las unidades básicas de producción cooperativa del sector \
      no cañero, así como a las cooperativas de créditos y servicios, siempre que más del \
      cincuenta por ciento (50 %) de sus ingresos provengan de la comercialización de sus \
      producciones agropecuarias o de la prestación de servicios vinculados a estas producciones" }

/-- Ley 120/2015, article 82: CPA pay on their income of 2016. -/
def pays2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-82"
    version := "2016-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria liquidan y pagan este Impuesto, por los \
      ingresos obtenidos en el año 2016, mediante declaración jurada que presentan en el 2017." }

/-- Ley 120/2015, article 79: cooperatives outside agriculture pay by Ley 113. -/
def coop2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-79"
    version := "2016-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias liquidan y pagan este Impuesto de conformidad con \
      lo establecido en la Ley No. 113 “Del Sistema Tributario” y en las disposiciones \
      complementarias establecidas por el Ministerio de Finanzas y Precios a estos efectos." }

/-- Ley 122/2016, the budget law for 2017, article 81: the general rate and its exceptions. -/
def general2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-81"
    version := "2017-01-01", language := "es"
    quote := "Para el cálculo de este impuesto se aplica con carácter general el tipo impositivo \
      del treinta y cinco por ciento (35 %), salvo las excepciones previstas en la Ley No. 113 \
      “Del Sistema Tributario”, en la Ley No.118 “Ley de la Inversión Extranjera” y en el Decreto \
      No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 122/2016, article 75: the taxes it applies in 2017, the tax on profits among them. -/
def term2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-75"
    version := "2017-01-01", language := "es"
    quote := "Aplicar en el año 2017, conforme a lo establecido en la Ley No. 113 “Del Sistema \
      Tributario”, de 23 de julio de 2012, los tributos que se detallan a continuación" }

/-- Ley 122/2016, article 82: agricultural cooperatives exonerated for 2017. -/
def exonerated2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-82"
    version := "2017-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre utilidades por las operaciones \
      correspondientes al año 2017 a las unidades básicas de producción cooperativa del sector no \
      cañero, así como a las cooperativas de créditos y servicios, siempre que más del cincuenta \
      por ciento (50 %) de sus ingresos provengan de la comercialización de sus producciones \
      agropecuarias o de la prestación de servicios vinculados a estas producciones" }

/-- Ley 122/2016, article 84: CPA pay on their income of 2017. -/
def pays2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-84"
    version := "2017-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria liquidan y pagan este impuesto, por los \
      ingresos obtenidos en el año 2017, mediante declaración jurada que presentan en el año \
      2018." }

/-- Ley 125/2017, the budget law for 2018, article 79: the general rate and its exceptions. -/
def general2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-79"
    version := "2018-01-01", language := "es"
    quote := "Para el cálculo de este impuesto se aplica con carácter general el tipo impositivo \
      del treinta y cinco por ciento (35 %), salvo las excepciones previstas en la Ley No. 113 \
      “Del Sistema Tributario”; en la Ley No. 118 “Ley de la Inversión Extranjera” y en el \
      Decreto No. 316 “Reglamento del Decreto Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 125/2017, second final provision: its first and last day. -/
def term2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/disposicion-final-segunda"
    version := "2018-01-01", language := "es"
    quote := "La presente Ley rige a partir del primero de enero del año 2018 hasta el treinta y \
      uno de diciembre del propio año." }

/-- Ley 125/2017, article 80: cooperative units exonerated for 2018. -/
def exonerated2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-80"
    version := "2018-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre utilidades por las operaciones \
      correspondientes al año 2018 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 125/2017, article 82: CPA and CCS pay on their income of 2018 by Ley 113. -/
def pays2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-82"
    version := "2018-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria y las de créditos y servicios liquidan \
      y pagan este impuesto por los ingresos obtenidos en el año 2018, mediante declaración \
      jurada que presentan en el año 2019, de conformidad con lo establecido en la Ley No. 113 \
      “Del Sistema Tributario”." }

/-- Ley 126/2018, the budget law for 2019, article 81: the general rate and its exceptions. -/
def general2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-81"
    version := "2019-01-01", language := "es"
    quote := "Para el cálculo del impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley No. 113 “Del Sistema Tributario”; en la Ley No. 118 “Ley de la Inversión Extranjera” \
      y en el Decreto No. 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo \
      Mariel”." }

/-- Ley 126/2018, second final provision: its first and last day. -/
def term2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/disposicion-final-segunda"
    version := "2019-01-01", language := "es"
    quote := "La presente ley rige a partir del primero de enero del año 2019 hasta el treinta y \
      uno de diciembre del propio año." }

/-- Ley 126/2018, article 82: cooperative units exonerated for 2019. -/
def exonerated2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-82"
    version := "2019-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre utilidades por las operaciones \
      correspondientes al año 2019 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 126/2018, article 84: CPA and CCS pay on their income of 2019 by Ley 113. -/
def pays2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-84"
    version := "2019-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria y las de créditos y servicios liquidan \
      y pagan este impuesto por los ingresos obtenidos en el año 2019, mediante declaración \
      jurada que presentan en el año 2020, de conformidad con lo establecido en la Ley No. 113 \
      “Del Sistema Tributario”." }

/-- Ley 130/2019, the budget law for 2020, article 82: the general rate and its exceptions. -/
def general2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-82"
    version := "2020-01-01", language := "es"
    quote := "Para el cálculo del impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35%), salvo las excepciones previstas en la \
      Ley 113 “Del Sistema Tributario”; en la Ley No. 118 “Ley de la Inversión Extranjera” y en \
      el Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 130/2019, seventh final provision: its first and last day. -/
def term2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/disposicion-final-septima"
    version := "2020-01-01", language := "es"
    quote := "La presente ley rige a partir del primero de enero y hasta el treinta y uno de \
      diciembre de 2020." }

/-- Ley 130/2019, article 83: cooperative units exonerated for 2020. -/
def exonerated2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-83"
    version := "2020-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre utilidades por las operaciones \
      correspondientes al año 2020 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50%) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 130/2019, article 85: agricultural cooperatives pay on their income of 2020 by Ley 113. -/
def pays2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-85"
    version := "2020-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa del sector no cañero, que no están comprendidas \
      en la circunstancia prevista en el Artículo 83, liquidan y pagan este impuesto por los \
      ingresos obtenidos en el año 2020, mediante declaración jurada que presentan en el año \
      2021, de conformidad con lo establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 137/2020, the budget law for 2021, article 73: the general rate and its exceptions. -/
def general2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-73"
    version := "2021-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” y en el \
      Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 137/2020, seventh final provision: its first and last day. -/
def term2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/disposicion-final-septima"
    version := "2021-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1.º de enero y hasta el 31 de diciembre de 2021." }

/-- Ley 137/2020, article 74: cooperative units exonerated for 2021. -/
def exonerated2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-74"
    version := "2021-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre utilidades por las operaciones \
      correspondientes al año 2021 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 137/2020, article 76: agricultural cooperatives pay on their income of 2021 by Ley 113. -/
def pays2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-76"
    version := "2021-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa del sector no cañero que no están comprendidas \
      en la circunstancia prevista en el Artículo 74 de esta Ley, liquidan y pagan este impuesto \
      por los ingresos obtenidos en el año 2021, mediante declaración jurada que presentan en el \
      año 2022, de conformidad con lo establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 144/2021, the budget law for 2022, article 73: the general rate and its exceptions. -/
def general2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-73"
    version := "2022-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” y en el \
      Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 144/2021, eighth final provision: its first and last day. -/
def term2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/disposicion-final-octava"
    version := "2022-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2022." }

/-- Ley 144/2021, article 76: agricultural cooperatives pay on their income of 2022 by Ley 113. -/
def pays2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-76"
    version := "2022-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa del sector no cañero que no están comprendidas \
      en la circunstancia prevista en el Artículo 74 de esta Ley, liquidan y pagan este impuesto \
      por los ingresos obtenidos en el año 2022, mediante declaración jurada que presentan en el \
      año 2023, de conformidad con lo establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 144/2021, article 74: cooperative units exonerated for the operations of 2021, once more. -/
def again2021 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-74"
    version := "2022-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2021 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 157/2022, the budget law for 2023, article 71: the general rate and its exceptions. -/
def general2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-71"
    version := "2023-01-01", language := "es"
    quote := "Para el cálculo del Impuesto sobre Utilidades se aplica con carácter general el \
      tipo impositivo del treinta y cinco por ciento (35 %), salvo las excepciones previstas en \
      la Ley 113 “Del Sistema Tributario”; en la Ley 118 “Ley de la Inversión Extranjera” y en el \
      Decreto 316 “Reglamento del Decreto-Ley de la Zona Especial de Desarrollo Mariel”." }

/-- Ley 157/2022, seventh final provision: its first and last day. -/
def term2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/disposicion-final-septima"
    version := "2023-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2023." }

/-- Ley 157/2022, article 74: agricultural cooperatives pay on their income of 2023 by Ley 113. -/
def pays2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-74"
    version := "2023-01-01", language := "es"
    quote := "Las cooperativas de producción agropecuaria, las de créditos y servicios y las \
      unidades básicas de producción cooperativa del sector no cañero que no están comprendidas \
      en la circunstancia prevista en el Artículo 72 de esta Ley, liquidan y pagan este impuesto \
      por los ingresos obtenidos en el año 2023, mediante declaración jurada que presentan en el \
      año 2024, de conformidad con lo establecido en la Ley 113 “Del Sistema Tributario”." }

/-- Ley 157/2022, article 72: cooperative units exonerated for the operations of 2022. -/
def exonerated2022 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-72"
    version := "2023-01-01", language := "es"
    quote := "Exonerar de la liquidación anual del Impuesto sobre Utilidades por las operaciones \
      correspondientes al año 2022 a las unidades básicas de producción cooperativa del sector no \
      cañero, siempre que más del cincuenta por ciento (50 %) de sus ingresos provengan de la \
      comercialización de sus producciones agropecuarias o de la prestación de servicios \
      vinculados a estas producciones" }

/-- Ley 157/2022, third special provision: the exoneration of new small companies from the tax on
profits, among others, is given no more from 2023. -/
def newFree : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/disposicion-especial-tercera"
    version := "2023-01-01", language := "es"
    quote := "Dejar sin efecto a partir del 2023, la exoneración de seis meses y un año a las \
      micro, pequeñas y medianas empresas y a las cooperativas no agropecuarias, que surjan como \
      resultado de una reconversión de otros actores económicos y a las de nueva creación, \
      respectivamente, del pago de los tributos: Impuesto sobre Utilidades" }

/-- Ley 157/2022, third special provision, last paragraph: those that had it keep it to its end. -/
def newKept : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/disposicion-especial-tercera"
    version := "2023-01-01", language := "es"
    quote := "Las micro, pequeñas y medianas empresas y las cooperativas no agropecuarias que se \
      constituyeron al amparo de estos beneficios, continúan en su disfrute hasta que se agote el \
      plazo en que fueron concedidos." }

/-- Resolución 124/2016, item Undécimo: cooperatives that start are exempt for the month of their
registration and the next six. -/
def firstCoop2016 : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/decimoprimero"
    version := "2016-05-02", language := "es"
    quote := "Se eximen del pago de las obligaciones tributarias por concepto de impuestos sobre \
      Utilidades, sobre las Ventas, sobre los Servicios, por la Utilización de la Fuerza de \
      Trabajo y la Contribución Territorial para el Desarrollo Local, correspondientes al mes en \
      que formalizan su inscripción en el Registro de Contribuyentes de la Oficina Nacional de \
      Administración Tributaria, y a los seis (6) meses siguientes a ese período, a las \
      cooperativas no agropecuarias que se inicien en el ejercicio de la actividad." }

/-- Resolución 124/2016, item Trigésimo Cuarto: in force from 2 May 2016. -/
def firstCoopDay2016 : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/trigesimocuarto"
    version := "2016-05-02", language := "es"
    quote := "Esta Resolución entra en vigor el 2 de mayo de 2016." }

/-- Resolución 124/2016, item Trigésimo Tercero: it repeals the resolution of 2012 before it. -/
def beforeCoop2016 : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/trigesimotercero"
    version := "2016-05-02", language := "es"
    quote := "Derogar la Resolución No. 427, de 4 de diciembre de 2012, dictada por quien \
      resuelve." }

/-- Resolución 361/2019, item Trigésimo: cooperatives that start are exempt for the month of their
registration and the next six. -/
def firstCoop2019 : Cite :=
  { source := "CU", provision := "goc-2019-748-o63/trigesimo"
    version := "2019-10-29", language := "es"
    quote := "A las cooperativas no agropecuarias que se inicien en el ejercicio de la actividad \
      se les eximen del pago de las obligaciones tributarias por concepto de impuestos sobre \
      Utilidades, sobre las Ventas, sobre los Servicios, por la Utilización de la Fuerza de \
      Trabajo y la Contribución Territorial para el Desarrollo Local, correspondientes al mes en \
      que formalizan su inscripción en el Registro de Contribuyentes de la Oficina Nacional de \
      Administración Tributaria, y los seis (6) meses siguientes a ese período." }

/-- Resolución 361/2019, first final provision: in force 60 days from its publication. -/
def firstCoopDay2019 : Cite :=
  { source := "CU", provision := "goc-2019-748-o63/disposicion-final-primera"
    version := "2019-10-29", language := "es"
    quote := "Lo dispuesto en la presente Resolución entra en vigor a los sesenta (60) días \
      contados a partir de la fecha de su publicación en la Gaceta Oficial de la República." }

/-- Resolución 124/2016, item Octavo: a reduction for cooperatives with capped prices. -/
def capped2016 : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/octavo"
    version := "2016-05-02", language := "es"
    quote := "A las cooperativas no agropecuarias de servicios gastronómicos personales y \
      técnicos de uso doméstico, para cuyos productos o servicios se aprueben precios máximos, \
      por participar en programas priorizados o en los que resulte de interés estatal, en el \
      pago del Impuesto sobre las Utilidades, este Organismo les aplica una bonificación de \
      hasta el diez (10) por ciento." }

/-- Resolución 361/2019, item Vigésimo Octavo: a reduction for cooperatives with capped prices. -/
def capped2019 : Cite :=
  { source := "CU", provision := "goc-2019-748-o63/vigesimoctavo"
    version := "2019-10-29", language := "es"
    quote := "Las cooperativas no agropecuarias de servicios gastronómicos personales y \
      técnicos de uso doméstico, para cuyos productos o servicios se aprueben precios máximos, \
      por participar en programas priorizados o en los que resulte de interés estatal, el \
      Ministerio de Finanzas y Precios en el pago del Impuesto sobre las Utilidades, les aplica \
      una bonificación de hasta el diez (10) por ciento." }

/-- Resolución 350/2021, item Undécimo: small companies are exempt in their first six months. -/
def firstCompany : Cite :=
  { source := "CU", provision := "goc-2021-793-o94/decimoprimero"
    version := "2021-09-18", language := "es"
    quote := "Las MIPYMES están exenta del pago de todos los tributos, en los primeros seis meses \
      a partir de su constitución; con excepción de la Contribución a la Seguridad Social y la \
      Contribución Especial a la Seguridad Social a la que están obligados los empleados y \
      socios." }

/-- Resolución 350/2021, item Undécimo: a small company of new creation is exempt for a year. -/
def firstCompanyYear : Cite :=
  { source := "CU", provision := "goc-2021-793-o94/decimoprimero"
    version := "2021-09-18", language := "es"
    quote := "Para las MIPYMES de nueva creación, que no deriven de la restructuración de otras \
      formas organizativas, la exención de pago referida en el apartado precedente se extiende \
      por el período de un año." }

/-- Resolución 350/2021, final provision: in force 30 days from its publication. -/
def firstCompanyDay : Cite :=
  { source := "CU", provision := "goc-2021-793-o94/disposicion-final-unica"
    version := "2021-09-18", language := "es"
    quote := "la presente Resolución entra en vigor a los 30 días contados a partir de la fecha \
      de su publicación en la Gaceta Oficial de la República de Cuba." }

/-- Resolución 348/2021, item Vigesimoctavo: cooperatives that start are exempt for the month of
their registration and the next six. -/
def firstCoop : Cite :=
  { source := "CU", provision := "goc-2021-791-o94/vigesimoctavo"
    version := "2021-09-18", language := "es"
    quote := "A las cooperativas no agropecuarias que se inicien en el ejercicio de la actividad \
      se les eximen del pago de las obligaciones tributarias por concepto de impuestos sobre \
      Utilidades, sobre las Ventas, sobre los Servicios, por la Utilización de la Fuerza de \
      Trabajo y la Contribución Territorial para el Desarrollo Local, correspondientes al mes en \
      que formalizan su inscripción en el Registro de Contribuyentes de la Oficina Nacional de \
      Administración Tributaria, y los seis meses siguientes a ese período." }

/-- Resolución 348/2021, item Vigesimoctavo: a cooperative of new creation is exempt for a year. -/
def firstCoopYear : Cite :=
  { source := "CU", provision := "goc-2021-791-o94/vigesimoctavo"
    version := "2021-09-18", language := "es"
    quote := "Para las cooperativas no agropecuarias de nueva creación, que no deriven de la \
      restructuración de otras formas organizativas, la exención de pago referida en el apartado \
      precedente se extiende por el período de un año." }

/-- Resolución 348/2021, second final provision: in force 30 days from its publication. -/
def firstCoopDay : Cite :=
  { source := "CU", provision := "goc-2021-791-o94/disposicion-final-segunda"
    version := "2021-09-18", language := "es"
    quote := "La presente Resolución entra en vigor a los 30 días contados a partir de la fecha \
      de su publicación en la Gaceta Oficial de la República de Cuba." }

/-- Resolución 306/2023, item Duodécimo: small companies that start are exempt for the month of
their registration. -/
def firstMonth : Cite :=
  { source := "CU", provision := "goc-2024-15-o5/decimosegundo"
    version := "2024-01-16", language := "es"
    quote := "Las MIPYMES que se inicien en el ejercicio de la actividad se les eximen del pago \
      de las obligaciones tributarias por concepto de impuestos sobre Utilidades, sobre las \
      Ventas, sobre los Servicios, por la utilización de la Fuerza de Trabajo y la Contribución \
      Territorial para el Desarrollo Local, correspondientes al mes en que formalizan su \
      inscripción en el Registro de Contribuyentes de la Oficina Nacional de Administración \
      Tributaria." }

/-- Resolución 306/2023, second final provision: it applies to the operations carried out from 1
January 2024. -/
def firstMonthDay : Cite :=
  { source := "CU", provision := "goc-2024-15-o5/disposicion-final-segunda"
    version := "2024-01-16", language := "es"
    quote := "La presente Resolución se aplica a las operaciones realizadas a partir de 1ro. de \
      enero de 2024." }

/-- The budget laws from 2027. -/
def budgets2027 : Blocker :=
  .gap "the annual budget law of each year from 2027, which the text mirror does not hold: Ley \
    181/2025 rules until 31 December 2026, by the first final provision of Ley 113/2012 only the \
    budget law may change the rates, the bases and the payers of the tax, and article 97 sets the \
    general rate at up to 35 per cent, with no figure for the year"

/-- What the Council of Ministers decided for natural resources. -/
def council : Blocker :=
  .gap "the decisions by which the Council of Ministers raised the rate of the tax on profits \
    above the general one, up to 50 per cent, for the exploitation of each natural resource, \
    under article 97 of Ley 113/2012, if it made any, which the text mirror does not hold"

/-- What was granted to the company by itself before Ley 118. -/
def kept : Blocker :=
  .gap "the rules and decisions that gave the company an exemption, a rate or another benefit of \
    its own in the tax on profits, under Decreto-Ley 50 of 15 February 1982 or under articles 39 \
    a) and 43 of Ley 77/1995: the first transitional provision of Ley 118/2014 keeps them for the \
    whole term of the association or company, and the text mirror holds none of them, nor \
    Decreto-Ley 50"

/-- What the Council of Ministers decided for joint ventures that exploit natural resources. -/
def raisedJoint : Blocker :=
  .gap "the decisions by which the Council of Ministers raised, for the exploitation of natural \
    resources, the rate of 15 per cent of joint ventures and of parties to contracts of \
    international economic association, under article 36.4 of Ley 118/2014, if it made any, which \
    the text mirror does not hold"

/-- What was decided for the natural resources that companies of the earlier law exploit. -/
def raisedEarlier : Blocker :=
  .gap "the decisions that raised the rate of the tax on profits, up to 50 per cent, for the \
    exploitation of natural resources by a company with foreign investment set up before 28 June \
    2014: those of the Executive Committee of the Council of Ministers under article 39 b) of Ley \
    77/1995, until 27 June 2014, and those of the Council of Ministers under article 36.4 of Ley \
    118/2014, from the next day, or under article 97 of Ley 113/2012, if either made any, which \
    the text mirror does not hold"

/-- Whether the 30 per cent of Ley 77 is a benefit that Ley 118 keeps. -/
def keptRate : Blocker :=
  .human keptBenefits "Los beneficios concedidos al amparo"
    "Article 39 of Ley 77/1995 sets the rate of 30 per cent in a list of “beneficios”, and the \
    first transitional provision of Ley 118/2014 keeps “los beneficios concedidos al amparo” of \
    Ley 77 and applies Ley 118 “en lo sucesivo” to the associations that exist. If the 30 per \
    cent is one of the benefits kept, the company goes on paying it, as article 9 of Ley 77 had \
    it do until its authorised term ends. If only what a decision granted to the company is, the \
    company pays by Ley 118: 15 per cent, by article 36.1, after the eight years of exemption of \
    article 36.2, or the general rate, where article 43.1 takes its contract out."

/-- What came before Resolución 124/2016 for new cooperatives. -/
def newCompanies : Blocker :=
  .gap "Resolución 427 of 4 December 2012 of the Ministerio de Finanzas y Precios, which item \
    Trigésimo Tercero of Resolución 124/2016, on cooperatives outside agriculture, repeals, and \
    any other rule that exempted new ones from the tax on profits for days from 1 January 2013 to \
    1 May 2016: the text mirror does not hold it, nor a text that says what it set"

/-- What came before Resolución 124/2016 for cooperatives with capped prices. -/
def reductionBefore : Blocker :=
  .gap "Resolución 427 of 4 December 2012 of the Ministerio de Finanzas y Precios, which item \
    Trigésimo Tercero of Resolución 124/2016, on cooperatives outside agriculture, repeals, and \
    any other rule before the latter, for days from 1 January 2013 to 1 May 2016: whether it let \
    the ministry reduce the tax on profits of those with capped prices, and by how much. The text \
    mirror does not hold it, nor a text that says what it set"

/-- What was granted to the company by itself, while Ley 77 was in force. -/
def investBefore : Blocker :=
  .gap "the rules and decisions that gave the company, for days from 1 January 2013 to 27 June \
    2014, an exemption, a rate or another benefit of its own in the tax on profits, under \
    articles 39 a) and 43 of Ley 77/1995, or under Decreto-Ley 50 of 15 February 1982, whose \
    benefits the first transitional provision of Ley 77 keeps: the text mirror holds none of \
    them, nor Decreto-Ley 50"

/-- The scale of cooperatives outside agriculture, which the cell cannot write. -/
def coopForm : Blocker :=
  .human coopScale "la siguiente escala progresiva"
    "Article 108 gives the answer: 10 per cent of the profit for each member up to 10,000 pesos, \
    15 per cent from there to 20,000, 25 to 30,000, 35 to 50,000 and 45 above, times the number \
    of members. The bands are of the profit for each member, so they start at another profit of \
    the company for each number of members, and the topic's schedule goes by the profit of the \
    company."

/-- What the ministry took off the tax of a cooperative with capped prices. -/
def reduction : Blocker :=
  .gap "the decision by which the Ministerio de Finanzas y Precios applied to the cooperative, for \
    days from 2 May 2016 to 17 September 2021, a reduction of up to 10 per cent in the tax on \
    profits, by item Octavo of Resolución 124/2016 or item Vigésimo Octavo of Resolución \
    361/2019: neither gives a figure but that ceiling, and the text mirror holds no such decision"

/-- The scale of agricultural cooperatives, which the cell cannot write. -/
def farmForm : Blocker :=
  .human farmBase "la siguiente escala progresiva"
    "Article 369 gives the answer: 5 per cent of the net income for each member up to 10,500 \
    pesos, 10 per cent from there to 23,500, 12 to 46,500 and 17.5 above, times the number of \
    members. The bands are of the income for each member, so they start at another profit of the \
    company for each number of members, and the topic's schedule goes by the profit of the \
    company."

/-- The rates on gross income, which the cell cannot write. -/
def grossForm : Blocker :=
  .human grossRates "los tipos impositivos que se consignan en el Anexo No. 1"
    "Annex 1 gives the answer: a rate for each economic activity, from 1 to 9 per cent, and some \
    activities excluded. It is a rate on the gross income and not on the profit, and the topic's \
    schedule goes by the profit of the company."

/-- Whether the exoneration of 2013 reaches the CPA of the sugar-cane sector. -/
def sector2013 : Blocker :=
  .human exonerated2013 "del sector no cañero"
    "Article 53 of Ley 114/2012 exonerates “las cooperativas de producción agropecuaria” and “las \
    unidades básicas de producción cooperativa del sector no cañero”. If the last words go with \
    both, a CPA of the sugar-cane sector pays by article 369 of Ley 113/2012. If they go with the \
    units alone, it is exonerated."

/-- Whether the exoneration of 2014 reaches the CPA of the sugar-cane sector. -/
def sector2014 : Blocker :=
  .human exonerated2014 "del sector no cañero"
    "Article 61 of Ley 117/2013 exonerates “las cooperativas de producción agropecuaria” and “las \
    unidades básicas de producción cooperativa del sector no cañero”. If the last words go with \
    both, a CPA of the sugar-cane sector pays by article 369 of Ley 113/2012. If they go with the \
    units alone, it is exonerated."

/-- Whether the condition of the exoneration of 2014 goes with the CPA and the UBPC too. -/
def condition2014 : Blocker :=
  .human exonerated2014 "siempre que más del cincuenta por ciento (50 %) de sus ingresos"
    "Article 61 of Ley 117/2013 exonerates the CPA and the UBPC from the yearly settlement, “así \
    como del pago de este Impuesto a todas las cooperativas de créditos y servicios, siempre que” \
    more than half of their income is from farm products or services tied to the sector. If the \
    condition goes with them all, a CPA or UBPC that does not meet it pays by article 369 of Ley \
    113/2012. If it goes with the CCS alone, that CPA or UBPC is exonerated."

/-- 35 per cent of the whole taxable profit. -/
def pct35 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
        marginal := false } }

/-- 4 per cent of the whole taxable profit. -/
def pct4 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 4, den := 100 } }]
        marginal := false } }

/-- 15 per cent of the whole taxable profit. -/
def pct15 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 15, den := 100 } }]
        marginal := false } }

/-- 30 per cent of the whole taxable profit. -/
def pct30 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 30, den := 100 } }]
        marginal := false } }

/-- 17.5 per cent of the whole taxable profit. -/
def pct175 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
        marginal := false } }

/-- In 2013, the bodies that article 101 exempts. -/
def exemptY2013 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2013]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2013] }

/-- In 2013, foreign investment with benefits of its own, by acts that are not held. -/
def earlierY2013 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, reinvested77, granted77, general2013, ratified2013]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [investBefore, raisedEarlier]
      else .undetermined [investBefore] }

/-- In 2013, joint ventures and contracts of association, by Ley 77. -/
def beforeY2013 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      with no benefit of its own but the rate of Ley 77/1995."
    basis := [payers77, regime77, rate77, raised77, special, general2013, ratified2013]
    applies := fun _ l => l.kind == .earlierAssociation || l.kind == .association
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedEarlier]
      else .determined pct30 [payers77, regime77, rate77, special, general2013, ratified2013] }

/-- In 2013, foreign companies with no establishment. -/
def nonresY2013 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2013]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2013] }

/-- In 2013, companies that pay on gross income. -/
def grossY2013 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2013]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2013, new small companies, by a provision that is not held. -/
def smallY2013 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the time for which it was exempt, if any."
    basis := [beforeCoop2016, general2013]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [newCompanies] }

/-- In 2013, cooperatives outside agriculture. -/
def coopY2013 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2013]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2013, cooperatives outside agriculture with capped prices. -/
def cappedY2013 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, whose tax the ministry reduced, if it did."
    basis := [beforeCoop2016, coopBase, coopScale, coopTotal, general2013]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reductionBefore] }

/-- In 2013, agricultural cooperatives, by the scale. -/
def farmY2013 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2013, exonerated2013]
    applies := fun _ l => l.kind == .farmCoop && l.cane
    outcome := fun _ l =>
      if l.unit then .undetermined [farmForm]
      else .undetermined [sector2013, farmForm] }

/-- In 2013, the agricultural cooperatives that Ley 114/2012 exonerates for that year. -/
def unitY2013 : Exception Local Answer :=
  { name := "exonerated-agricultural-cooperative"
    summary := "A CPA or UBPC outside the sugar-cane sector."
    basis := [exonerated2013, general2013]
    applies := fun _ l => !l.cane && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 53 of Ley 114/2012 exonerates the cooperative from the yearly \
        settlement of the tax for 2013, so that no rate of the tax falls on its profit of that \
        year."
        [exonerated2013, general2013] }

/-- In 2013, agricultural cooperatives with other income. -/
def mixedY2013 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2013, exonerated2013]
    applies := fun _ l => l.kind == .mixedFarmCoop && l.cane
    outcome := fun _ l =>
      if l.unit then .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2013]
      else .undetermined [sector2013] }

/-- In 2013, cooperativas de créditos y servicios, which Ley 114/2012 exonerates. -/
def creditY2013 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS in agriculture, whatever its income comes from."
    basis := [exonerated2013, general2013]
    applies := fun _ l => l.kind == .creditCoop || l.kind == .otherCreditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 53 of Ley 114/2012 exonerates the cooperative from the tax for \
        2013, so that no rate of the tax falls on its profit of that year."
        [exonerated2013, general2013] }

/-- In 2013, state farms. -/
def stateY2013 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2013]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2013] }

/-- In 2013, natural resources. -/
def resY2013 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2013]
    applies := fun _ l => l.resources && l.kind == .ordinary
    outcome := fun _ _ =>
      .undetermined [council] }

/-- From 1 January to 27 June 2014, the bodies that article 101 exempts. -/
def exemptH2014 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2014]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2014] }

/-- From 1 January to 27 June 2014, foreign investment with benefits of its own, by acts that are
not held. -/
def earlierH2014 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, reinvested77, granted77, general2014]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [investBefore, raisedEarlier]
      else .undetermined [investBefore] }

/-- From 1 January to 27 June 2014, joint ventures and contracts of association, by Ley 77. -/
def beforeH2014 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      with no benefit of its own but the rate of Ley 77/1995."
    basis := [payers77, regime77, rate77, raised77, special, general2014]
    applies := fun _ l => l.kind == .earlierAssociation || l.kind == .association
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedEarlier]
      else .determined pct30 [payers77, regime77, rate77, special, general2014] }

/-- From 1 January to 27 June 2014, foreign companies with no establishment. -/
def nonresH2014 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2014]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2014] }

/-- From 1 January to 27 June 2014, companies that pay on gross income. -/
def grossH2014 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2014]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- From 1 January to 27 June 2014, new small companies, by a provision that is not held. -/
def smallH2014 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the time for which it was exempt, if any."
    basis := [beforeCoop2016, general2014]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [newCompanies] }

/-- From 1 January to 27 June 2014, cooperatives outside agriculture. -/
def coopH2014 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2014, coop2014]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- From 1 January to 27 June 2014, cooperatives outside agriculture with capped prices. -/
def cappedH2014 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, whose tax the ministry reduced, if it did."
    basis := [beforeCoop2016, coopBase, coopScale, coopTotal, general2014, coop2014]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reductionBefore] }

/-- From 1 January to 27 June 2014, agricultural cooperatives, by the scale. -/
def farmH2014 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2014, exonerated2014]
    applies := fun _ l => l.kind == .farmCoop && !(!l.cane && l.tied)
    outcome := fun _ l =>
      if l.cane && l.unit then
        .undetermined [farmForm]
      else if l.cane && l.tied then .undetermined [sector2014, farmForm]
      else if l.cane then .undetermined [sector2014, condition2014, farmForm]
      else .undetermined [condition2014, farmForm] }

/-- From 1 January to 27 June 2014, the agricultural cooperatives that Ley 117/2013 exonerates for
that year. -/
def unitH2014 : Exception Local Answer :=
  { name := "exonerated-agricultural-cooperative"
    summary := "A CPA or UBPC outside the sugar-cane sector, with more than half of its income \
      from farm products or services tied to the sector."
    basis := [exonerated2014, general2014]
    applies := fun _ l => !l.cane && l.tied && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 61 of Ley 117/2013 exonerates the cooperative from the yearly \
        settlement of the tax for 2014, so that no rate of the tax falls on its profit of that \
        year."
        [exonerated2014, general2014] }

/-- From 1 January to 27 June 2014, agricultural cooperatives with other income. -/
def mixedH2014 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2014, exonerated2014]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(!l.cane && l.tied)
    outcome := fun _ l =>
      if l.cane && l.unit then
        .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2014]
      else if l.cane && l.tied then .undetermined [sector2014]
      else if l.cane then .undetermined [sector2014, condition2014]
      else .undetermined [condition2014] }

/-- From 1 January to 27 June 2014, cooperativas de créditos y servicios, which Ley 117/2013
exonerates. -/
def creditH2014 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [exonerated2014, general2014]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 61 of Ley 117/2013 exonerates the cooperative from the tax for \
        2014, so that no rate of the tax falls on its profit of that year."
        [exonerated2014, general2014] }

/-- From 1 January to 27 June 2014, state farms. -/
def stateH2014 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2014]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2014] }

/-- From 1 January to 27 June 2014, natural resources. -/
def resH2014 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2014]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- From 28 June to 31 December 2014, the bodies that article 101 exempts. -/
def exemptY2014 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2014]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2014] }

/-- From 28 June to 31 December 2014, foreign investment with benefits of the earlier law. -/
def earlierY2014 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2014]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- From 28 June to 31 December 2014, joint ventures and contracts of association from before Ley
118. -/
def beforeY2014 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2014]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- From 28 June to 31 December 2014, joint ventures and contracts of association in their years of
exemption. -/
def freshY2014 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2014]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2014] }

/-- From 28 June to 31 December 2014, joint ventures and contracts of association. -/
def jointY2014 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2014]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2014] }

/-- From 28 June to 31 December 2014, foreign companies with no establishment. -/
def nonresY2014 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2014]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2014] }

/-- From 28 June to 31 December 2014, companies that pay on gross income. -/
def grossY2014 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2014]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- From 28 June to 31 December 2014, new small companies, by a provision that is not held. -/
def smallY2014 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the time for which it was exempt, if any."
    basis := [beforeCoop2016, general2014]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [newCompanies] }

/-- From 28 June to 31 December 2014, cooperatives outside agriculture. -/
def coopY2014 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2014, coop2014]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- From 28 June to 31 December 2014, cooperatives outside agriculture with capped prices. -/
def cappedY2014 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, whose tax the ministry reduced, if it did."
    basis := [beforeCoop2016, coopBase, coopScale, coopTotal, general2014, coop2014]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reductionBefore] }

/-- From 28 June to 31 December 2014, agricultural cooperatives, by the scale. -/
def farmY2014 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2014, exonerated2014]
    applies := fun _ l => l.kind == .farmCoop && !(!l.cane && l.tied)
    outcome := fun _ l =>
      if l.cane && l.unit then
        .undetermined [farmForm]
      else if l.cane && l.tied then .undetermined [sector2014, farmForm]
      else if l.cane then .undetermined [sector2014, condition2014, farmForm]
      else .undetermined [condition2014, farmForm] }

/-- From 28 June to 31 December 2014, the agricultural cooperatives that Ley 117/2013 exonerates for
that year. -/
def unitY2014 : Exception Local Answer :=
  { name := "exonerated-agricultural-cooperative"
    summary := "A CPA or UBPC outside the sugar-cane sector, with more than half of its income \
      from farm products or services tied to the sector."
    basis := [exonerated2014, general2014]
    applies := fun _ l => !l.cane && l.tied && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 61 of Ley 117/2013 exonerates the cooperative from the yearly \
        settlement of the tax for 2014, so that no rate of the tax falls on its profit of that \
        year."
        [exonerated2014, general2014] }

/-- From 28 June to 31 December 2014, agricultural cooperatives with other income. -/
def mixedY2014 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2014, exonerated2014]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(!l.cane && l.tied)
    outcome := fun _ l =>
      if l.cane && l.unit then
        .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2014]
      else if l.cane && l.tied then .undetermined [sector2014]
      else if l.cane then .undetermined [sector2014, condition2014]
      else .undetermined [condition2014] }

/-- From 28 June to 31 December 2014, cooperativas de créditos y servicios, which Ley 117/2013
exonerates. -/
def creditY2014 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [exonerated2014, general2014]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 61 of Ley 117/2013 exonerates the cooperative from the tax for \
        2014, so that no rate of the tax falls on its profit of that year."
        [exonerated2014, general2014] }

/-- From 28 June to 31 December 2014, state farms. -/
def stateY2014 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2014]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2014] }

/-- From 28 June to 31 December 2014, natural resources. -/
def resY2014 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2014]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2015, the bodies that article 101 exempts. -/
def exemptY2015 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2015]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2015] }

/-- In 2015, foreign investment with benefits of the earlier law. -/
def earlierY2015 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2015]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2015, joint ventures and contracts of association from before Ley 118. -/
def beforeY2015 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2015]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2015, joint ventures and contracts of association in their years of exemption. -/
def freshY2015 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2015]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2015] }

/-- In 2015, joint ventures and contracts of association. -/
def jointY2015 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2015]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2015] }

/-- In 2015, foreign companies with no establishment. -/
def nonresY2015 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2015]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2015] }

/-- In 2015, companies that pay on gross income. -/
def grossY2015 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2015]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2015, new small companies, by a provision that is not held. -/
def smallY2015 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the time for which it was exempt, if any."
    basis := [beforeCoop2016, general2015]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [newCompanies] }

/-- In 2015, cooperatives outside agriculture. -/
def coopY2015 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2015, coop2015]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2015, cooperatives outside agriculture with capped prices. -/
def cappedY2015 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, whose tax the ministry reduced, if it did."
    basis := [beforeCoop2016, coopBase, coopScale, coopTotal, general2015, coop2015]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reductionBefore] }

/-- In 2015, agricultural cooperatives, by the scale. -/
def farmY2015 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2015, pays2015]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2015, the cooperative units that Ley 119/2014 exonerates for the operations of that year. -/
def unitY2015 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2015, general2015]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 74 of Ley 119/2014 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2015, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2015, general2015] }

/-- In 2015, agricultural cooperatives with other income. -/
def mixedY2015 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2015, pays2015]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2015, pays2015] }

/-- In 2015, cooperativas de créditos y servicios, which Ley 119/2014 exonerates. -/
def creditY2015 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [exonerated2015, general2015]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 74 of Ley 119/2014 exonerates the cooperative from the tax for \
        2015, so that no rate of the tax falls on its profit of that year."
        [exonerated2015, general2015] }

/-- In 2015, state farms. -/
def stateY2015 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2015]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2015] }

/-- In 2015, natural resources. -/
def resY2015 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2015]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2016, the bodies that article 101 exempts. -/
def exemptY2016 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2016]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2016] }

/-- In 2016, foreign investment with benefits of the earlier law. -/
def earlierY2016 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2016]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2016, joint ventures and contracts of association from before Ley 118. -/
def beforeY2016 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2016]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2016, joint ventures and contracts of association in their years of exemption. -/
def freshY2016 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2016]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2016] }

/-- In 2016, joint ventures and contracts of association. -/
def jointY2016 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2016]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2016] }

/-- In 2016, foreign companies with no establishment. -/
def nonresY2016 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2016]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2016] }

/-- In 2016, companies that pay on gross income. -/
def grossY2016 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2016]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2016, new small companies, by a provision that is not held. -/
def smallY2016 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the time for which it was exempt, if any."
    basis := [beforeCoop2016, general2016]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [newCompanies] }

/-- From 2 May 2016, new cooperatives outside agriculture in their first months. -/
def smallLate2016 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2016, firstCoopDay2016, general2016]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from the tax on profits for \
        the month in which it registers as a taxpayer and the next six, so that no rate of the \
        tax falls on it."
        [firstCoop2016, general2016] }

/-- In 2016, cooperatives outside agriculture. -/
def coopY2016 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2016, coop2016]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2016, until 1 May, cooperatives outside agriculture with capped prices. -/
def cappedEarly2016 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, whose tax the ministry reduced, if it did."
    basis := [beforeCoop2016, coopBase, coopScale, coopTotal, general2016, coop2016]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reductionBefore] }

/-- In 2016, from 2 May, cooperatives outside agriculture with capped prices. -/
def cappedY2016 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2016, coopBase, coopScale, coopTotal, general2016, coop2016]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2016, agricultural cooperatives, by the scale. -/
def farmY2016 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2016, pays2016]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2016, the cooperative units that Ley 120/2015 exonerates for the operations of that year. -/
def unitY2016 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2016, general2016]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 80 of Ley 120/2015 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2016, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2016, general2016] }

/-- In 2016, agricultural cooperatives with other income. -/
def mixedY2016 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2016, pays2016]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2016, pays2016] }

/-- In 2016, cooperativas de créditos y servicios, which Ley 120/2015 exonerates. -/
def creditY2016 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [exonerated2016, general2016]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 80 of Ley 120/2015 exonerates the cooperative from the tax for \
        2016, so that no rate of the tax falls on its profit of that year."
        [exonerated2016, general2016] }

/-- In 2016, state farms. -/
def stateY2016 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2016]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2016] }

/-- In 2016, natural resources. -/
def resY2016 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2016]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2017, the bodies that article 101 exempts. -/
def exemptY2017 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2017]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2017] }

/-- In 2017, foreign investment with benefits of the earlier law. -/
def earlierY2017 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2017]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2017, joint ventures and contracts of association from before Ley 118. -/
def beforeY2017 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2017]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2017, joint ventures and contracts of association in their years of exemption. -/
def freshY2017 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2017]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2017] }

/-- In 2017, joint ventures and contracts of association. -/
def jointY2017 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2017]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2017] }

/-- In 2017, foreign companies with no establishment. -/
def nonresY2017 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2017]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2017] }

/-- In 2017, companies that pay on gross income. -/
def grossY2017 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2017]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2017, new cooperatives outside agriculture in their first months. -/
def smallY2017 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2016, firstCoopDay2016, general2017]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from the tax on profits for \
        the month in which it registers as a taxpayer and the next six, so that no rate of the \
        tax falls on it."
        [firstCoop2016, general2017] }

/-- In 2017, cooperatives outside agriculture. -/
def coopY2017 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2017]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2017, cooperatives outside agriculture with capped prices. -/
def cappedY2017 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2016, coopBase, coopScale, coopTotal, general2017]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2017, agricultural cooperatives, by the scale. -/
def farmY2017 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2017, pays2017]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2017, the cooperative units that Ley 122/2016 exonerates for the operations of that year. -/
def unitY2017 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2017, general2017]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 82 of Ley 122/2016 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2017, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2017, general2017] }

/-- In 2017, agricultural cooperatives with other income. -/
def mixedY2017 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2017, pays2017]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2017, pays2017] }

/-- In 2017, cooperativas de créditos y servicios, which Ley 122/2016 exonerates. -/
def creditY2017 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [exonerated2017, general2017]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .notApplicable "Article 82 of Ley 122/2016 exonerates the cooperative from the tax for \
        2017, so that no rate of the tax falls on its profit of that year."
        [exonerated2017, general2017] }

/-- In 2017, state farms. -/
def stateY2017 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2017]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2017] }

/-- In 2017, natural resources. -/
def resY2017 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2017]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2018, the bodies that article 101 exempts. -/
def exemptY2018 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2018]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2018] }

/-- In 2018, foreign investment with benefits of the earlier law. -/
def earlierY2018 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2018]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2018, joint ventures and contracts of association from before Ley 118. -/
def beforeY2018 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2018]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2018, joint ventures and contracts of association in their years of exemption. -/
def freshY2018 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2018]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2018] }

/-- In 2018, joint ventures and contracts of association. -/
def jointY2018 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2018]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2018] }

/-- In 2018, foreign companies with no establishment. -/
def nonresY2018 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2018]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2018] }

/-- In 2018, companies that pay on gross income. -/
def grossY2018 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2018]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2018, new cooperatives outside agriculture in their first months. -/
def smallY2018 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2016, firstCoopDay2016, general2018]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from the tax on profits for \
        the month in which it registers as a taxpayer and the next six, so that no rate of the \
        tax falls on it."
        [firstCoop2016, general2018] }

/-- In 2018, cooperatives outside agriculture. -/
def coopY2018 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2018]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2018, cooperatives outside agriculture with capped prices. -/
def cappedY2018 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2016, coopBase, coopScale, coopTotal, general2018]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2018, agricultural cooperatives, by the scale. -/
def farmY2018 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2018, pays2018]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2018, the cooperative units that Ley 125/2017 exonerates for the operations of that year. -/
def unitY2018 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2018, general2018]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 80 of Ley 125/2017 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2018, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2018, general2018] }

/-- In 2018, agricultural cooperatives with other income. -/
def mixedY2018 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2018, pays2018]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2018, pays2018] }

/-- In 2018, cooperativas de créditos y servicios. -/
def creditY2018 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2018, pays2018]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2018, pays2018] }

/-- In 2018, state farms. -/
def stateY2018 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2018]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2018] }

/-- In 2018, natural resources. -/
def resY2018 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2018]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2019, the bodies that article 101 exempts. -/
def exemptY2019 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2019]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2019] }

/-- In 2019, foreign investment with benefits of the earlier law. -/
def earlierY2019 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2019]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2019, joint ventures and contracts of association from before Ley 118. -/
def beforeY2019 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2019]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2019, joint ventures and contracts of association in their years of exemption. -/
def freshY2019 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2019]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2019] }

/-- In 2019, joint ventures and contracts of association. -/
def jointY2019 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2019]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2019] }

/-- In 2019, foreign companies with no establishment. -/
def nonresY2019 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2019]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2019] }

/-- In 2019, companies that pay on gross income. -/
def grossY2019 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2019]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2019, until 28 October, new cooperatives outside agriculture in their first months. -/
def smallY2019 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2016, firstCoopDay2016, general2019]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from the tax on profits for \
        the month in which it registers as a taxpayer and the next six, so that no rate of the \
        tax falls on it."
        [firstCoop2016, general2019] }

/-- From 29 October 2019, new cooperatives outside agriculture in their first months. -/
def smallLate2019 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2019, firstCoopDay2019, general2019]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from the tax on profits \
        for the month in which it registers as a taxpayer and the next six, so that no rate of \
        the tax falls on it."
        [firstCoop2019, general2019] }

/-- In 2019, cooperatives outside agriculture. -/
def coopY2019 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2019]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2019, until 28 October, cooperatives outside agriculture with capped prices. -/
def cappedY2019 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2016, coopBase, coopScale, coopTotal, general2019]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2019, from 29 October, cooperatives outside agriculture with capped prices. -/
def cappedLate2019 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2019, coopBase, coopScale, coopTotal, general2019]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2019, agricultural cooperatives, by the scale. -/
def farmY2019 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2019, pays2019]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2019, the cooperative units that Ley 126/2018 exonerates for the operations of that year. -/
def unitY2019 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2019, general2019]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 82 of Ley 126/2018 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2019, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2019, general2019] }

/-- In 2019, agricultural cooperatives with other income. -/
def mixedY2019 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2019, pays2019]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2019, pays2019] }

/-- In 2019, cooperativas de créditos y servicios. -/
def creditY2019 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2019, pays2019]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2019, pays2019] }

/-- In 2019, state farms. -/
def stateY2019 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2019]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2019] }

/-- In 2019, natural resources. -/
def resY2019 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2019]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2020, the bodies that article 101 exempts. -/
def exemptY2020 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2020]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2020] }

/-- In 2020, foreign investment with benefits of the earlier law. -/
def earlierY2020 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2020]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2020, joint ventures and contracts of association from before Ley 118. -/
def beforeY2020 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2020]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2020, joint ventures and contracts of association in their years of exemption. -/
def freshY2020 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2020]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2020] }

/-- In 2020, joint ventures and contracts of association. -/
def jointY2020 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2020]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2020] }

/-- In 2020, foreign companies with no establishment. -/
def nonresY2020 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2020]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2020] }

/-- In 2020, companies that pay on gross income. -/
def grossY2020 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2020]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2020, new cooperatives outside agriculture in their first months. -/
def smallY2020 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2019, firstCoopDay2019, general2020]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from the tax on profits \
        for the month in which it registers as a taxpayer and the next six, so that no rate of \
        the tax falls on it."
        [firstCoop2019, general2020] }

/-- In 2020, cooperatives outside agriculture. -/
def coopY2020 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2020]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2020, cooperatives outside agriculture with capped prices. -/
def cappedY2020 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2019, coopBase, coopScale, coopTotal, general2020]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2020, agricultural cooperatives, by the scale. -/
def farmY2020 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2020, pays2020]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2020, the cooperative units that Ley 130/2019 exonerates for the operations of that year. -/
def unitY2020 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2020, general2020]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 83 of Ley 130/2019 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2020, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2020, general2020] }

/-- In 2020, agricultural cooperatives with other income. -/
def mixedY2020 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2020, pays2020]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2020, pays2020] }

/-- In 2020, cooperativas de créditos y servicios. -/
def creditY2020 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2020, pays2020]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2020, pays2020] }

/-- In 2020, state farms. -/
def stateY2020 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2020]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2020] }

/-- In 2020, natural resources. -/
def resY2020 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2020]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2021, the bodies that article 101 exempts. -/
def exemptY2021 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2021]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2021] }

/-- In 2021, foreign investment with benefits of the earlier law. -/
def earlierY2021 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2021]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2021, joint ventures and contracts of association from before Ley 118. -/
def beforeY2021 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2021]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2021, joint ventures and contracts of association in their years of exemption. -/
def freshY2021 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2021]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2021] }

/-- In 2021, joint ventures and contracts of association. -/
def jointY2021 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2021]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2021] }

/-- In 2021, foreign companies with no establishment. -/
def nonresY2021 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2021]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2021] }

/-- In 2021, companies that pay on gross income. -/
def grossY2021 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2021]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2021, until 17 September, new cooperatives outside agriculture in their first months. -/
def smallY2021 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new cooperative outside agriculture, in the months for which it is exempt."
    basis := [firstCoop2019, firstCoopDay2019, general2021]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from the tax on profits \
        for the month in which it registers as a taxpayer and the next six, so that no rate of \
        the tax falls on it."
        [firstCoop2019, general2021] }

/-- From 18 September 2021, new small companies and cooperatives in their first months. -/
def smallLate2021 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it is exempt."
    basis := [firstCompany, firstCompanyYear, firstCompanyDay, firstCoop, firstCoopYear,
      firstCoopDay, general2021]
    applies := fun _ l => l.kind == .newSmall || l.kind == .registering
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 350/2021, for companies, and item Vigesimoctavo \
        of Resolución 348/2021, for cooperatives, exempt it from the tax on profits in its first \
        months, so that no rate of the tax falls on it."
        [firstCompany, firstCompanyYear, firstCoop, firstCoopYear, general2021] }

/-- In 2021, cooperatives outside agriculture. -/
def coopY2021 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2021]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2021, from 18 September, cooperatives outside agriculture. -/
def coopLate2021 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2021]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2021, until 17 September, cooperatives outside agriculture with capped prices. -/
def cappedY2021 : Exception Local Answer :=
  { name := "cooperative-with-capped-prices"
    summary := "A cooperative outside agriculture of catering or of personal or technical services \
      for the home, with capped prices, to which the ministry applied a reduction."
    basis := [capped2019, coopBase, coopScale, coopTotal, general2021]
    applies := fun _ l => l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm, reduction] }

/-- In 2021, agricultural cooperatives, by the scale. -/
def farmY2021 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2021, pays2021]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2021, the cooperative units that Ley 137/2020 exonerates for the operations of that year. -/
def unitY2021 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2021, again2021, general2021]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 74 of Ley 137/2020 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2021, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2021, again2021, general2021] }

/-- In 2021, agricultural cooperatives with other income. -/
def mixedY2021 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2021, pays2021]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2021, pays2021] }

/-- In 2021, cooperativas de créditos y servicios. -/
def creditY2021 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2021, pays2021]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2021, pays2021] }

/-- In 2021, state farms. -/
def stateY2021 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2021]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2021] }

/-- In 2021, natural resources. -/
def resY2021 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2021]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2022, the bodies that article 101 exempts. -/
def exemptY2022 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2022]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2022] }

/-- In 2022, foreign investment with benefits of the earlier law. -/
def earlierY2022 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2022]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2022, joint ventures and contracts of association from before Ley 118. -/
def beforeY2022 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2022]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2022, joint ventures and contracts of association in their years of exemption. -/
def freshY2022 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2022]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2022] }

/-- In 2022, joint ventures and contracts of association. -/
def jointY2022 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2022]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2022] }

/-- In 2022, foreign companies with no establishment. -/
def nonresY2022 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2022]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2022] }

/-- In 2022, companies that pay on gross income. -/
def grossY2022 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2022]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2022, new small companies and cooperatives in their first months. -/
def smallY2022 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it is exempt."
    basis := [firstCompany, firstCompanyYear, firstCompanyDay, firstCoop, firstCoopYear,
      firstCoopDay, general2022]
    applies := fun _ l => l.kind == .newSmall || l.kind == .registering
    outcome := fun _ _ =>
      .notApplicable "Item Undécimo of Resolución 350/2021, for companies, and item Vigesimoctavo \
        of Resolución 348/2021, for cooperatives, exempt it from the tax on profits in its first \
        months, so that no rate of the tax falls on it."
        [firstCompany, firstCompanyYear, firstCoop, firstCoopYear, general2022] }

/-- In 2022, cooperatives outside agriculture. -/
def coopY2022 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2022]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2022, agricultural cooperatives, by the scale. -/
def farmY2022 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2022, pays2022]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2022, the cooperative units that Ley 157/2022 exonerates for the operations of that year. -/
def unitY2022 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2022, general2022]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 72 of Ley 157/2022 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2022, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2022, general2022] }

/-- In 2022, agricultural cooperatives with other income. -/
def mixedY2022 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2022, pays2022]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2022, pays2022] }

/-- In 2022, cooperativas de créditos y servicios. -/
def creditY2022 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2022, pays2022]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2022, pays2022] }

/-- In 2022, state farms. -/
def stateY2022 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2022]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2022] }

/-- In 2022, natural resources. -/
def resY2022 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2022]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2023, the bodies that article 101 exempts. -/
def exemptY2023 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2023]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2023] }

/-- In 2023, foreign investment with benefits of the earlier law. -/
def earlierY2023 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2023]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2023, joint ventures and contracts of association from before Ley 118. -/
def beforeY2023 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2023]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2023, joint ventures and contracts of association in their years of exemption. -/
def freshY2023 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2023]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2023] }

/-- In 2023, joint ventures and contracts of association. -/
def jointY2023 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2023]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2023] }

/-- In 2023, foreign companies with no establishment. -/
def nonresY2023 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2023]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2023] }

/-- In 2023, companies that pay on gross income. -/
def grossY2023 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2023]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2023, new small companies that keep their exoneration. -/
def smallY2023 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it was exonerated."
    basis := [newFree, newKept, firstCompany, firstCompanyYear, firstCoop, firstCoopYear,
      general2023]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .notApplicable "The third special provision of Ley 157/2022 has the company keep, until its \
        time runs out, its exoneration from the tax on profits, so that no rate of the tax falls \
        on it."
        [newFree, newKept, general2023] }

/-- In 2023, cooperatives outside agriculture. -/
def coopY2023 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2023]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2023, agricultural cooperatives, by the scale. -/
def farmY2023 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2023, pays2023, settled2023]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2023, the cooperative units that Ley 164/2023 exonerates for the operations of that year. -/
def unitY2023 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2023, general2023]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 72 of Ley 164/2023 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2023, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2023, general2023] }

/-- In 2023, agricultural cooperatives with other income. -/
def mixedY2023 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2023, pays2023, settled2023]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2023, pays2023,
        settled2023] }

/-- In 2023, cooperativas de créditos y servicios. -/
def creditY2023 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2023, pays2023, settled2023]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2023, pays2023, settled2023] }

/-- In 2023, state farms. -/
def stateY2023 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2023]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2023] }

/-- In 2023, natural resources. -/
def resY2023 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2023]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2024, the cooperative units that Ley 174/2024 exonerates for the operations of that year. -/
def unit2024 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2024]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 70 of Ley 174/2024 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2024, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2024] }

/-- In 2025, the cooperative units that Ley 181/2025 exonerates for the operations of that year. -/
def unit2025 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2025]
    applies := fun _ l => l.unit && !l.cane && l.tied &&
      (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 54 of Ley 181/2025 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2025, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2025] }

/-- In 2024, the bodies that article 101 exempts. -/
def exemptY2024 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2024]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2024] }

/-- In 2024, foreign investment with benefits of the earlier law. -/
def earlierY2024 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2024]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2024, joint ventures and contracts of association from before Ley 118. -/
def beforeY2024 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2024]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2024, joint ventures and contracts of association in their years of exemption. -/
def freshY2024 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2024]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2024] }

/-- In 2024, joint ventures and contracts of association. -/
def jointY2024 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2024]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2024] }

/-- In 2024, foreign companies with no establishment. -/
def nonresY2024 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2024]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2024] }

/-- In 2024, companies that pay on gross income. -/
def grossY2024 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2024]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2024, small companies in the month of their registration. -/
def registerY2024 : Exception Local Answer :=
  { name := "company-in-its-first-month"
    summary := "A micro, small or medium company in the month in which it registers as a taxpayer."
    basis := [firstMonth, firstMonthDay, general2024]
    applies := fun _ l => l.kind == .registering
    outcome := fun _ _ =>
      .notApplicable "Item Duodécimo of Resolución 306/2023 exempts the company from the tax on \
        profits for that month, so that no rate of the tax falls on it."
        [firstMonth, firstMonthDay, general2024] }

/-- In 2024, cooperatives outside agriculture. -/
def coopY2024 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2024]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2024, agricultural cooperatives, by the scale. -/
def farmY2024 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2024, settled2024]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2024, agricultural cooperatives with other income. -/
def mixedY2024 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2024, settled2024]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2024, settled2024] }

/-- In 2024, cooperativas de créditos y servicios. -/
def creditY2024 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2024, settled2024]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2024, settled2024] }

/-- In 2024, state farms. -/
def stateY2024 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2024]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2024] }

/-- In 2024, natural resources. -/
def resY2024 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2024]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2025, the bodies that article 101 exempts. -/
def exemptY2025 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2025]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2025] }

/-- In 2025, foreign investment with benefits of the earlier law. -/
def earlierY2025 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2025]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2025, joint ventures and contracts of association from before Ley 118. -/
def beforeY2025 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2025]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2025, joint ventures and contracts of association in their years of exemption. -/
def freshY2025 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2025]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2025] }

/-- In 2025, joint ventures and contracts of association. -/
def jointY2025 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2025]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2025] }

/-- In 2025, foreign companies with no establishment. -/
def nonresY2025 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2025]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2025] }

/-- In 2025, companies that pay on gross income. -/
def grossY2025 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2025]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2025, small companies in the month of their registration. -/
def registerY2025 : Exception Local Answer :=
  { name := "company-in-its-first-month"
    summary := "A micro, small or medium company in the month in which it registers as a taxpayer."
    basis := [firstMonth, firstMonthDay, general2025]
    applies := fun _ l => l.kind == .registering
    outcome := fun _ _ =>
      .notApplicable "Item Duodécimo of Resolución 306/2023 exempts the company from the tax on \
        profits for that month, so that no rate of the tax falls on it."
        [firstMonth, firstMonthDay, general2025] }

/-- In 2025, cooperatives outside agriculture. -/
def coopY2025 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2025]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2025, agricultural cooperatives, by the scale. -/
def farmY2025 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2025, settled2025]
    applies := fun _ l => l.kind == .farmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2025, agricultural cooperatives with other income. -/
def mixedY2025 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2025, settled2025]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.unit && !l.cane && l.tied)
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2025, settled2025] }

/-- In 2025, cooperativas de créditos y servicios. -/
def creditY2025 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2025, settled2025]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2025, settled2025] }

/-- In 2025, state farms. -/
def stateY2025 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2025]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2025] }

/-- In 2025, natural resources. -/
def resY2025 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2025]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- In 2026, the bodies that article 101 exempts. -/
def exemptY2026 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, general2026]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, so that no rate \
        of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2026] }

/-- In 2026, foreign investment with benefits of the earlier law. -/
def earlierY2026 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, general2026]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, raisedEarlier] else .undetermined [kept] }

/-- In 2026, joint ventures and contracts of association from before Ley 118. -/
def beforeY2026 : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, general2026]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [keptRate, raisedEarlier]
      else .undetermined [keptRate] }

/-- In 2026, joint ventures and contracts of association in their years of exemption. -/
def freshY2026 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, general2026]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .notApplicable "Article 36.2 of Ley 118/2014 exempts the company from the tax in these \
        years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2026] }

/-- In 2026, joint ventures and contracts of association. -/
def jointY2026 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, general2026]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [raisedJoint]
      else .determined pct15 [jointRate, contractsOut, general2026] }

/-- In 2026, foreign companies with no establishment. -/
def nonresY2026 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, general2026]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .determined pct4 [foreignRate, grossBase, general2026] }

/-- In 2026, companies that pay on gross income. -/
def grossY2026 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, general2026]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [grossForm] }

/-- In 2026, small companies in the month of their registration. -/
def registerY2026 : Exception Local Answer :=
  { name := "company-in-its-first-month"
    summary := "A micro, small or medium company in the month in which it registers as a taxpayer."
    basis := [firstMonth, firstMonthDay, general2026]
    applies := fun _ l => l.kind == .registering
    outcome := fun _ _ =>
      .notApplicable "Item Duodécimo of Resolución 306/2023 exempts the company from the tax on \
        profits for that month, so that no rate of the tax falls on it."
        [firstMonth, firstMonthDay, general2026] }

/-- In 2026, cooperatives outside agriculture. -/
def coopY2026 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2026]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2026, agricultural cooperatives, by the scale. -/
def farmY2026 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2026]
    applies := fun _ l => l.kind == .farmCoop
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2026, agricultural cooperatives with other income. -/
def mixedY2026 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2026]
    applies := fun _ l => l.kind == .mixedFarmCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, general2026] }

/-- In 2026, cooperativas de créditos y servicios. -/
def creditY2026 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, general2026]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, general2026] }

/-- In 2026, state farms. -/
def stateY2026 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, general2026]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .determined pct175 [farmWho, stateRate, general2026] }

/-- In 2026, natural resources. -/
def resY2026 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, general2026]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [council] }

/-- From 2027, the bodies that article 101 exempts: the budget law of the year is not held. -/
def exemptLater : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, onlyBudget]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, foreign investment with benefits of the earlier law: the budget law of the year is
not held. -/
def earlierLater : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which a rule or decision under the law before \
      Ley 118/2014 gave an exemption, a rate or another benefit of its own."
    basis := [special, keptBenefits, onlyBudget]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2027, kept, raisedEarlier]
      else .undetermined [budgets2027, kept] }

/-- From 2027, joint ventures and contracts of association from before Ley 118: the budget law of
the year is not held. -/
def beforeLater : Exception Local Answer :=
  { name := "earlier-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      set up before 28 June 2014, with no benefit of its own but the rate of Ley 77/1995."
    basis := [benefits77, rate77, regime77, keptBenefits, onward118, jointRate, jointFree,
      contractsOut, onlyBudget]
    applies := fun _ l => l.kind == .earlierAssociation
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2027, keptRate, raisedEarlier]
      else .undetermined [budgets2027, keptRate] }

/-- From 2027, joint ventures and contracts of association in their years of exemption: the budget
law of the year is not held. -/
def freshLater : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, onlyBudget]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, joint ventures and contracts of association: the budget law of the year is not held.
-/
def jointLater : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, jointRaised, contractsOut, jointRaised, onlyBudget]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2027, raisedJoint]
      else .undetermined [budgets2027] }

/-- From 2027, foreign companies with no establishment: the budget law of the year is not held. -/
def nonresLater : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, onlyBudget]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, companies that pay on gross income: the budget law of the year is not held. -/
def grossLater : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, onlyBudget]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [budgets2027, grossForm] }

/-- From 2027, small companies in the month of their registration: the budget law of the year is not
held. -/
def registerLater : Exception Local Answer :=
  { name := "company-in-its-first-month"
    summary := "A micro, small or medium company in the month in which it registers as a taxpayer."
    basis := [firstMonth, firstMonthDay, onlyBudget]
    applies := fun _ l => l.kind == .registering
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, cooperatives outside agriculture: the budget law of the year is not held. -/
def coopLater : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, onlyBudget]
    applies := fun _ l => l.kind == .workerCoop || l.kind == .cappedCoop
    outcome := fun _ _ =>
      .undetermined [budgets2027, coopForm] }

/-- From 2027, agricultural cooperatives, by the scale: the budget law of the year is not held. -/
def farmLater : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .farmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2027, farmForm] }

/-- From 2027, agricultural cooperatives with other income: the budget law of the year is not held.
-/
def mixedLater : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .mixedFarmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, cooperativas de créditos y servicios: the budget law of the year is not held. -/
def creditLater : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, onlyBudget]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, state farms: the budget law of the year is not held. -/
def stateLater : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, onlyBudget]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 2027, natural resources: the budget law of the year is not held. -/
def resLater : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, onlyBudget]
    applies := fun _ l => l.resources && (l.kind == .ordinary || l.kind == .otherCreditCoop)
    outcome := fun _ _ =>
      .undetermined [budgets2027, council] }

/-- In 2013: 35 per cent, by Ley 114/2012. -/
def in2013 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2013, month := 1, day := 1 }
        stop := some { year := 2013, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2013, term2013, ceiling, payers, force2013]
        outcome := fun _ _ =>
          .determined pct35 [general2013, term2013, ceiling, payers, force2013] }
    exceptions :=
      [exemptY2013, earlierY2013, beforeY2013, nonresY2013, grossY2013, smallY2013, coopY2013,
       cappedY2013, farmY2013, unitY2013, mixedY2013, creditY2013, stateY2013, resY2013] }

/-- From 1 January to 27 June 2014: 35 per cent, by Ley 117/2013, before Ley 118/2014. -/
def early2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 1, day := 1 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2014, term2014, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2014, term2014, ceiling, payers] }
    exceptions :=
      [exemptH2014, earlierH2014, beforeH2014, nonresH2014, grossH2014, smallH2014, coopH2014,
       cappedH2014, farmH2014, unitH2014, mixedH2014, creditH2014, stateH2014, resH2014] }

/-- From 28 June to 31 December 2014: 35 per cent, by Ley 117/2013, and Ley 118/2014 is in force. -/
def late2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2014, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2014, term2014, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2014, term2014, ceiling, payers] }
    exceptions :=
      [exemptY2014, earlierY2014, beforeY2014, freshY2014, jointY2014, nonresY2014, grossY2014,
       smallY2014, coopY2014, cappedY2014, farmY2014, unitY2014, mixedY2014, creditY2014,
       stateY2014, resY2014] }

/-- In 2015: 35 per cent, by Ley 119/2014. -/
def in2015 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2015, month := 1, day := 1 }
        stop := some { year := 2015, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2015, term2015, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2015, term2015, ceiling, payers] }
    exceptions :=
      [exemptY2015, earlierY2015, beforeY2015, freshY2015, jointY2015, nonresY2015, grossY2015,
       smallY2015, coopY2015, cappedY2015, farmY2015, unitY2015, mixedY2015, creditY2015,
       stateY2015, resY2015] }

/-- In 2016, until 1 May: 35 per cent, by Ley 120/2015. -/
def early2016 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2016, month := 1, day := 1 }
        stop := some { year := 2016, month := 5, day := 1 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2016, term2016, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2016, term2016, ceiling, payers] }
    exceptions :=
      [exemptY2016, earlierY2016, beforeY2016, freshY2016, jointY2016, nonresY2016, grossY2016,
       smallY2016, coopY2016, cappedEarly2016, farmY2016, unitY2016, mixedY2016, creditY2016,
       stateY2016, resY2016] }

/-- In 2016, from 2 May: 35 per cent, by Ley 120/2015. -/
def late2016 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2016, month := 5, day := 2 }
        stop := some { year := 2016, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2016, term2016, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2016, term2016, ceiling, payers] }
    exceptions :=
      [exemptY2016, earlierY2016, beforeY2016, freshY2016, jointY2016, nonresY2016, grossY2016,
       smallLate2016, coopY2016, cappedY2016, farmY2016, unitY2016, mixedY2016, creditY2016,
       stateY2016, resY2016] }

/-- In 2017: 35 per cent, by Ley 122/2016. -/
def in2017 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2017, month := 1, day := 1 }
        stop := some { year := 2017, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2017, term2017, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2017, term2017, ceiling, payers] }
    exceptions :=
      [exemptY2017, earlierY2017, beforeY2017, freshY2017, jointY2017, nonresY2017, grossY2017,
       smallY2017, coopY2017, cappedY2017, farmY2017, unitY2017, mixedY2017, creditY2017,
       stateY2017, resY2017] }

/-- In 2018: 35 per cent, by Ley 125/2017. -/
def in2018 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2018, month := 1, day := 1 }
        stop := some { year := 2018, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2018, term2018, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2018, term2018, ceiling, payers] }
    exceptions :=
      [exemptY2018, earlierY2018, beforeY2018, freshY2018, jointY2018, nonresY2018, grossY2018,
       smallY2018, coopY2018, cappedY2018, farmY2018, unitY2018, mixedY2018, creditY2018,
       stateY2018, resY2018] }

/-- In 2019, until 28 October: 35 per cent, by Ley 126/2018. -/
def early2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 1, day := 1 }
        stop := some { year := 2019, month := 10, day := 28 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2019, term2019, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2019, term2019, ceiling, payers] }
    exceptions :=
      [exemptY2019, earlierY2019, beforeY2019, freshY2019, jointY2019, nonresY2019, grossY2019,
       smallY2019, coopY2019, cappedY2019, farmY2019, unitY2019, mixedY2019, creditY2019,
       stateY2019, resY2019] }

/-- In 2019, from 29 October: 35 per cent, by Ley 126/2018. -/
def late2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 10, day := 29 }
        stop := some { year := 2019, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2019, term2019, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2019, term2019, ceiling, payers] }
    exceptions :=
      [exemptY2019, earlierY2019, beforeY2019, freshY2019, jointY2019, nonresY2019, grossY2019,
       smallLate2019, coopY2019, cappedLate2019, farmY2019, unitY2019, mixedY2019, creditY2019,
       stateY2019, resY2019] }

/-- In 2020: 35 per cent, by Ley 130/2019. -/
def in2020 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 1 }
        stop := some { year := 2020, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2020, term2020, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2020, term2020, ceiling, payers] }
    exceptions :=
      [exemptY2020, earlierY2020, beforeY2020, freshY2020, jointY2020, nonresY2020, grossY2020,
       smallY2020, coopY2020, cappedY2020, farmY2020, unitY2020, mixedY2020, creditY2020,
       stateY2020, resY2020] }

/-- In 2021, until 17 September: 35 per cent, by Ley 137/2020. -/
def early2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 1, day := 1 }
        stop := some { year := 2021, month := 9, day := 17 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2021, term2021, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2021, term2021, ceiling, payers] }
    exceptions :=
      [exemptY2021, earlierY2021, beforeY2021, freshY2021, jointY2021, nonresY2021, grossY2021,
       smallY2021, coopY2021, cappedY2021, farmY2021, unitY2021, mixedY2021, creditY2021,
       stateY2021, resY2021] }

/-- In 2021, from 18 September: 35 per cent, by Ley 137/2020. -/
def late2021 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2021, month := 9, day := 18 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2021, term2021, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2021, term2021, ceiling, payers] }
    exceptions :=
      [exemptY2021, earlierY2021, beforeY2021, freshY2021, jointY2021, nonresY2021, grossY2021,
       smallLate2021, coopLate2021, farmY2021, unitY2021, mixedY2021, creditY2021, stateY2021,
       resY2021] }

/-- In 2022: 35 per cent, by Ley 144/2021. -/
def in2022 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2022, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2022, term2022, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2022, term2022, ceiling, payers] }
    exceptions :=
      [exemptY2022, earlierY2022, beforeY2022, freshY2022, jointY2022, nonresY2022, grossY2022,
       smallY2022, coopY2022, farmY2022, unitY2022, mixedY2022, creditY2022, stateY2022, resY2022] }

/-- In 2023: 35 per cent, by Ley 157/2022. -/
def in2023 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 1, day := 1 }
        stop := some { year := 2023, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2023, term2023, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2023, term2023, ceiling, payers] }
    exceptions :=
      [exemptY2023, earlierY2023, beforeY2023, freshY2023, jointY2023, nonresY2023, grossY2023,
       smallY2023, coopY2023, farmY2023, unitY2023, mixedY2023, creditY2023, stateY2023, resY2023] }

/-- In 2024: 35 per cent, by Ley 164/2023. -/
def in2024 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2024, month := 1, day := 1 }
        stop := some { year := 2024, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2024, term2024, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2024, term2024, ceiling, payers] }
    exceptions :=
      [exemptY2024, earlierY2024, beforeY2024, freshY2024, jointY2024, nonresY2024, grossY2024,
       registerY2024, coopY2024, farmY2024, unit2024, mixedY2024, creditY2024, stateY2024,
       resY2024] }

/-- In 2025: 35 per cent, by Ley 174/2024. -/
def in2025 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2025, month := 1, day := 1 }
        stop := some { year := 2025, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2025, term2025, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2025, term2025, ceiling, payers] }
    exceptions :=
      [exemptY2025, earlierY2025, beforeY2025, freshY2025, jointY2025, nonresY2025, grossY2025,
       registerY2025, coopY2025, farmY2025, unit2025, mixedY2025, creditY2025, stateY2025,
       resY2025] }

/-- In 2026: 35 per cent, by Ley 181/2025. -/
def in2026 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "A company of no kind that the law treats apart."
        basis := [general2026, term2026, ceiling, payers]
        outcome := fun _ _ =>
          .determined pct35 [general2026, term2026, ceiling, payers] }
    exceptions :=
      [exemptY2026, earlierY2026, beforeY2026, freshY2026, jointY2026, nonresY2026, grossY2026,
       registerY2026, coopY2026, farmY2026, mixedY2026, creditY2026, stateY2026, resY2026] }

/-- From 2027: Ley 181/2025 has ended, and no later budget law is held. -/
def from2027 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2027, month := 1, day := 1 } }
    general :=
      { name := "year-without-budget-law"
        summary := "A company of no kind that the law treats apart, in a year whose budget law is \
          not held."
        basis := [ceiling, payers, onlyBudget]
        outcome := fun _ _ => .undetermined [budgets2027] }
    exceptions :=
      [exemptLater, earlierLater, beforeLater, freshLater, jointLater, nonresLater, grossLater,
       registerLater, coopLater, farmLater, mixedLater, creditLater, stateLater, resLater] }

/-- Cuba's corporate income tax rate cell. The standard company is of no kind apart. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2013, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { kind := .ordinary, resources := false, exemptYears := false, unit := false
        cane := false, tied := false }
    versions :=
      [in2013, early2014, late2014, in2015, early2016, late2016, in2017, in2018, early2019,
       late2019, in2020, early2021, late2021, in2022, in2023, in2024, in2025, in2026, from2027] }

end OWL.World.CU.Cells.TaxCorporateIncomeRate
