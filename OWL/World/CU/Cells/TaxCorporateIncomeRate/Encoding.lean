import OWL.World.CU.Cells.TaxCorporateIncomeRate.Local

/-!
# Cuba's corporate income tax rate: the encoding

Ley 113/2012, on the tax system, in force from 1 January 2013, charges the tax on profits, the
Impuesto sobre Utilidades. Its article 97 sets a rate of up to 35 per cent, and its first final
provision lets only the budget law of the year change the rates, the bases and the payers. The
budget laws for 2024, 2025 and 2026 set the general rate at 35 per cent. The text mirror holds no
other budget law, so the rate of every other year is a gap, for each class too, but for the
agricultural cooperatives of 2023, whose tax Ley 164/2023 settles by Ley 113/2012.

The cell's date is a day of the year in which the company makes the profit. The exceptions are the
kinds of company to which Ley 113/2012 gives a rate of its own, or none; the joint ventures and the
parties to contracts of association of Ley 118/2014, on foreign investment, and the companies that
keep the benefits of the law before it; the new small companies exonerated until 2023; and the
cooperative units that a budget law exonerates for the operations of the year before it.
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

/-- Ley 164/2023, third special provision: the exoneration of new companies ends with 2023. -/
def newFree : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/disposicion-especial-tercera"
    version := "2024-01-01", language := "es"
    quote := "Dejar sin efecto a partir del 2024, la exoneración del pago de tributos por el \
      término de seis meses y un año a las micro, pequeñas y medianas empresas y a las \
      cooperativas no agropecuarias, que surjan como resultado de una reconversión de otros \
      actores económicos y a las de nueva creación, respectivamente." }

/-- The budget laws of 2013 and 2014. -/
def budgets2013 : Blocker :=
  .gap "the annual budget law of the year, which the text mirror does not hold: Ley 114/2012 for \
    2013 and Ley 117/2013 for 2014, asked for in lefttocodify/open-world-texts#185. By the first \
    final provision of Ley 113/2012 only that law may change the rates, the bases and the payers \
    of the tax, and article 97 sets the general rate at up to 35 per cent, with no figure for the \
    year"

/-- The budget laws of 2014 to 2022. -/
def budgets2014 : Blocker :=
  .gap "the annual budget law of the year, which the text mirror does not hold: Ley 117/2013 for \
    2014, Ley 119/2014 for 2015, Ley 120/2015 for 2016, Ley 122/2016 for 2017, Ley 125/2017 for \
    2018, Ley 126/2018 for 2019, Ley 130/2019 for 2020, Ley 137/2020 for 2021 and Ley 144/2021 \
    for 2022, asked for in lefttocodify/open-world-texts#185. By the first final provision of Ley \
    113/2012 only that law may change the rates, the bases and the payers of the tax, and article \
    97 sets the general rate at up to 35 per cent, with no figure for the year"

/-- The budget law of 2023. -/
def budget2023 : Blocker :=
  .gap "the annual budget law for 2023, Ley 157/2022, which the text mirror does not hold, asked \
    for in lefttocodify/open-world-texts#185. By the first final provision of Ley 113/2012 only \
    that law may change the rates, the bases and the payers of the tax, and article 97 sets the \
    general rate at up to 35 per cent, with no figure for the year"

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

/-- The laws on foreign investment before Ley 118. -/
def kept : Blocker :=
  .gap "the benefits granted to the company under Decreto-Ley 50 of 15 February 1982 or Ley 77 of \
    5 September 1995, so far as they give it a rate or an exemption of its own from the tax on \
    profits: the first transitional provision of Ley 118/2014 keeps them for the whole term of \
    the association or company, and the text mirror holds neither law"

/-- What the Council of Ministers decided for joint ventures that exploit natural resources. -/
def raisedJoint : Blocker :=
  .gap "the decisions by which the Council of Ministers raised, for the exploitation of natural \
    resources, the rate of 15 per cent of joint ventures and of parties to contracts of \
    international economic association, under article 36.4 of Ley 118/2014, if it made any, which \
    the text mirror does not hold"

/-- The exoneration of new small companies. -/
def newCompanies : Blocker :=
  .gap "the provision that exonerated from taxes, until the end of 2023, new micro, small and \
    medium companies and new cooperatives outside agriculture, for one year, and those that come \
    from the conversion of another business, for six months: the third special provision of Ley \
    164/2023 ends it from 2024, and the text mirror does not hold the provision that granted it, \
    nor its first day"

/-- The law on foreign investment before Ley 118. -/
def investBefore : Blocker :=
  .gap "the law on foreign investment in force from 1 January 2013 to 27 June 2014, so far as it \
    gave a company a rate or an exemption of its own from the tax on profits, which the text \
    mirror does not hold: Ley 77 of 5 September 1995, which Ley 118/2014 repeals"

/-- The scale of cooperatives outside agriculture, which the cell cannot write. -/
def coopForm : Blocker :=
  .human coopScale "la siguiente escala progresiva"
    "Article 108 gives the answer: 10 per cent of the profit for each member up to 10,000 pesos, \
    15 per cent from there to 20,000, 25 to 30,000, 35 to 50,000 and 45 above, times the number \
    of members. The bands are of the profit for each member, so they start at another profit of \
    the company for each number of members, and the topic's schedule goes by the profit of the \
    company."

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

/-- 17.5 per cent of the whole taxable profit. -/
def pct175 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
        marginal := false } }

/-- From 1 January 2013 to 27 June 2014, the bodies that article 101 exempts: the budget law of the
year is not held. -/
def exemptTo2014 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, onlyBudget]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .undetermined [budgets2013] }

/-- From 1 January 2013 to 27 June 2014, foreign investment with benefits of the earlier law: the
budget law of the year is not held. -/
def earlierTo2014 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, onlyBudget]
    applies := fun _ l => l.kind == .earlierForeign || l.kind == .association
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2013, investBefore, council]
      else .undetermined [budgets2013, investBefore] }

/-- From 1 January 2013 to 27 June 2014, foreign companies with no establishment: the budget law of
the year is not held. -/
def nonresTo2014 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, onlyBudget]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .undetermined [budgets2013] }

/-- From 1 January 2013 to 27 June 2014, companies that pay on gross income: the budget law of the
year is not held. -/
def grossTo2014 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, onlyBudget]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [budgets2013, grossForm] }

/-- From 1 January 2013 to 27 June 2014, new small companies: the budget law of the year is not
held. -/
def smallTo2014 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it was exonerated."
    basis := [newFree, onlyBudget]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [budgets2013, newCompanies] }

/-- From 1 January 2013 to 27 June 2014, cooperatives outside agriculture: the budget law of the
year is not held. -/
def coopTo2014 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, onlyBudget]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [budgets2013, coopForm] }

/-- From 1 January 2013 to 27 June 2014, agricultural cooperatives, by the scale: the budget law of
the year is not held. -/
def farmTo2014 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .farmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2013, farmForm] }

/-- From 1 January 2013 to 27 June 2014, agricultural cooperatives with other income: the budget
law of the year is not held. -/
def mixedTo2014 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .mixedFarmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2013] }

/-- From 1 January 2013 to 27 June 2014, cooperativas de créditos y servicios: the budget law of
the year is not held. -/
def creditTo2014 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, onlyBudget]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .undetermined [budgets2013] }

/-- From 1 January 2013 to 27 June 2014, state farms: the budget law of the year is not held. -/
def stateTo2014 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, onlyBudget]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .undetermined [budgets2013] }

/-- From 1 January 2013 to 27 June 2014, natural resources: the budget law of the year is not held.
-/
def resTo2014 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, onlyBudget]
    applies := fun _ l => l.resources && l.kind == .ordinary
    outcome := fun _ _ =>
      .undetermined [budgets2013, council] }

/-- From 28 June 2014 to 2022, the bodies that article 101 exempts: the budget law of the year is
not held. -/
def exemptTo2022 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, onlyBudget]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, foreign investment with benefits of the earlier law: the budget law
of the year is not held. -/
def earlierTo2022 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, onlyBudget]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2014, kept, council]
      else .undetermined [budgets2014, kept] }

/-- From 28 June 2014 to 2022, joint ventures and contracts of association in their years of
exemption: the budget law of the year is not held. -/
def freshTo2022 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, onlyBudget]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, joint ventures and contracts of association: the budget law of the
year is not held. -/
def jointTo2022 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, contractsOut, jointRaised, force118, onlyBudget]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2014, raisedJoint]
      else .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, foreign companies with no establishment: the budget law of the year
is not held. -/
def nonresTo2022 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, onlyBudget]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, companies that pay on gross income: the budget law of the year is
not held. -/
def grossTo2022 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, onlyBudget]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [budgets2014, grossForm] }

/-- From 28 June 2014 to 2022, new small companies: the budget law of the year is not held. -/
def smallTo2022 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it was exonerated."
    basis := [newFree, onlyBudget]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [budgets2014, newCompanies] }

/-- From 28 June 2014 to 2022, cooperatives outside agriculture: the budget law of the year is not
held. -/
def coopTo2022 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, onlyBudget]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [budgets2014, coopForm] }

/-- From 28 June 2014 to 2022, agricultural cooperatives, by the scale: the budget law of the year
is not held. -/
def farmTo2022 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .farmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2014, farmForm] }

/-- From 28 June 2014 to 2022, agricultural cooperatives with other income: the budget law of the
year is not held. -/
def mixedTo2022 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, onlyBudget]
    applies := fun _ l => l.kind == .mixedFarmCoop
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, cooperativas de créditos y servicios: the budget law of the year is
not held. -/
def creditTo2022 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, onlyBudget]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, state farms: the budget law of the year is not held. -/
def stateTo2022 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, onlyBudget]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .undetermined [budgets2014] }

/-- From 28 June 2014 to 2022, natural resources: the budget law of the year is not held. -/
def resTo2022 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, onlyBudget]
    applies := fun _ l => l.resources && l.kind == .ordinary
    outcome := fun _ _ =>
      .undetermined [budgets2014, council] }

/-- In 2023, the bodies that article 101 exempts: the budget law of the year is not held. -/
def exemptY2023 : Exception Local Answer :=
  { name := "exempt"
    summary := "A body that article 101 of Ley 113/2012 exempts from the tax, such as a religious \
      institution."
    basis := [exempted, exemptBank, exemptFaith, exemptWorld, onlyBudget]
    applies := fun _ l => l.kind == .exemptBody
    outcome := fun _ _ =>
      .undetermined [budget2023] }

/-- In 2023, foreign investment with benefits of the earlier law: the budget law of the year is not
held. -/
def earlierY2023 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, onlyBudget]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [budget2023, kept, council]
      else .undetermined [budget2023, kept] }

/-- In 2023, joint ventures and contracts of association in their years of exemption: the budget
law of the year is not held. -/
def freshY2023 : Exception Local Answer :=
  { name := "new-international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      in its first eight years or a longer time that the Council of Ministers approved."
    basis := [jointFree, contractsOut, onlyBudget]
    applies := fun _ l => l.kind == .association && l.exemptYears
    outcome := fun _ _ =>
      .undetermined [budget2023] }

/-- In 2023, joint ventures and contracts of association: the budget law of the year is not held.
-/
def jointY2023 : Exception Local Answer :=
  { name := "international-association"
    summary := "A joint venture, or a party to a contract of international economic association, \
      after its years of exemption."
    basis := [jointRate, contractsOut, jointRaised, onlyBudget]
    applies := fun _ l => l.kind == .association && !l.exemptYears
    outcome := fun _ l =>
      if l.resources then .undetermined [budget2023, raisedJoint]
      else .undetermined [budget2023] }

/-- In 2023, foreign companies with no establishment: the budget law of the year is not held. -/
def nonresY2023 : Exception Local Answer :=
  { name := "no-establishment"
    summary := "A foreign company with income in Cuba and no permanent establishment there."
    basis := [foreignRate, grossBase, onlyBudget]
    applies := fun _ l => l.kind == .nonresident
    outcome := fun _ _ =>
      .undetermined [budget2023] }

/-- In 2023, companies that pay on gross income: the budget law of the year is not held. -/
def grossY2023 : Exception Local Answer :=
  { name := "gross-income"
    summary := "A company whose taxable profit cannot be reliably determined, and which pays on \
      its gross income."
    basis := [grossWho, grossIs, grossRates, grossTop, onlyBudget]
    applies := fun _ l => l.kind == .grossIncome
    outcome := fun _ _ =>
      .undetermined [budget2023, grossForm] }

/-- In 2023, new small companies: the budget law of the year is not held. -/
def smallY2023 : Exception Local Answer :=
  { name := "new-small-company"
    summary := "A new micro, small or medium company or cooperative outside agriculture, in the \
      time for which it was exonerated."
    basis := [newFree, onlyBudget]
    applies := fun _ l => l.kind == .newSmall
    outcome := fun _ _ =>
      .undetermined [budget2023, newCompanies] }

/-- In 2023, cooperatives outside agriculture: the budget law of the year is not held. -/
def coopY2023 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, onlyBudget]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [budget2023, coopForm] }

/-- In 2023, state farms: the budget law of the year is not held. -/
def stateY2023 : Exception Local Answer :=
  { name := "state-farm"
    summary := "A state entity of agricultural production with more than half of its income from \
      selling its farm products."
    basis := [farmWho, stateRate, onlyBudget]
    applies := fun _ l => l.kind == .stateFarm
    outcome := fun _ _ =>
      .undetermined [budget2023] }

/-- In 2023, natural resources: the budget law of the year is not held. -/
def resY2023 : Exception Local Answer :=
  { name := "natural-resources"
    summary := "A company that exploits natural resources, renewable or not."
    basis := [raised, onlyBudget]
    applies := fun _ l => l.resources && l.kind == .ordinary
    outcome := fun _ _ =>
      .undetermined [budget2023, council] }

/-- In 2023, agricultural cooperatives, by the scale, but those that Ley 164/2023 exonerates. -/
def farmY2023 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, settled2023, onlyBudget]
    applies := fun _ l => l.kind == .farmCoop && !(l.crop == .noncane)
    outcome := fun _ l =>
      if l.crop == .cane then .undetermined [budget2023, farmForm] else .undetermined [farmForm] }

/-- In 2023, agricultural cooperatives with other income, but those that Ley 164/2023 exonerates.
-/
def mixedY2023 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, settled2023, onlyBudget]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.crop == .noncane)
    outcome := fun _ l =>
      if l.crop == .cane then .undetermined [budget2023]
      else .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, settled2023] }

/-- In 2023, cooperativas de créditos y servicios. -/
def creditY2023 : Exception Local Answer :=
  { name := "credit-and-services-cooperative"
    summary := "A CCS with more than half of its income from farm products or services tied to \
      the sector."
    basis := [farmWho, creditRate, settled2023]
    applies := fun _ l => l.kind == .creditCoop
    outcome := fun _ _ =>
      .determined pct175 [farmWho, creditRate, settled2023] }

/-- In 2023, the cooperative units that Ley 164/2023 exonerates for the operations of that year. -/
def unit2023 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2023]
    applies := fun _ l => l.crop == .noncane && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
    outcome := fun _ _ =>
      .notApplicable "Article 72 of Ley 164/2023 exonerates the unit from the yearly settlement \
        of the tax for the operations of 2023, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2023] }

/-- In 2024, the cooperative units that Ley 174/2024 exonerates for the operations of that year. -/
def unit2024 : Exception Local Answer :=
  { name := "exonerated-cooperative-unit"
    summary := "A UBPC outside the sugar-cane sector with more than half of its income from its \
      farm products or services tied to them."
    basis := [exonerated2024]
    applies := fun _ l => l.crop == .noncane && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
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
    applies := fun _ l => l.crop == .noncane && (l.kind == .farmCoop || l.kind == .mixedFarmCoop)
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
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, general2024]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, council] else .undetermined [kept] }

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
    basis := [jointRate, contractsOut, general2024]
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

/-- In 2024, cooperatives outside agriculture. -/
def coopY2024 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2024]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2024, agricultural cooperatives, by the scale. -/
def farmY2024 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2024, settled2024]
    applies := fun _ l => l.kind == .farmCoop && !(l.crop == .noncane)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2024, agricultural cooperatives with other income. -/
def mixedY2024 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2024, settled2024]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.crop == .noncane)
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
    applies := fun _ l => l.resources && l.kind == .ordinary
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
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, general2025]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, council] else .undetermined [kept] }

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
    basis := [jointRate, contractsOut, general2025]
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

/-- In 2025, cooperatives outside agriculture. -/
def coopY2025 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2025]
    applies := fun _ l => l.kind == .workerCoop
    outcome := fun _ _ =>
      .undetermined [coopForm] }

/-- In 2025, agricultural cooperatives, by the scale. -/
def farmY2025 : Exception Local Answer :=
  { name := "agricultural-cooperative"
    summary := "A CPA or UBPC with at least half of its income from selling its farm products."
    basis := [farmWho, farmBase, farmTotal, general2025, settled2025]
    applies := fun _ l => l.kind == .farmCoop && !(l.crop == .noncane)
    outcome := fun _ _ =>
      .undetermined [farmForm] }

/-- In 2025, agricultural cooperatives with other income. -/
def mixedY2025 : Exception Local Answer :=
  { name := "cooperative-with-other-income"
    summary := "A CPA or UBPC with more than half of its income from elsewhere than the sale of \
      its farm products."
    basis := [farmWho, farmTop, farmFixed, farmTotal, general2025, settled2025]
    applies := fun _ l => l.kind == .mixedFarmCoop && !(l.crop == .noncane)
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
    applies := fun _ l => l.resources && l.kind == .ordinary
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
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, general2026]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [kept, council] else .undetermined [kept] }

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
    basis := [jointRate, contractsOut, general2026]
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

/-- In 2026, cooperatives outside agriculture. -/
def coopY2026 : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, general2026]
    applies := fun _ l => l.kind == .workerCoop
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
    applies := fun _ l => l.resources && l.kind == .ordinary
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
    summary := "A company with foreign investment to which the law before Ley 118/2014 gave a \
      rate, an exemption or another benefit of its own."
    basis := [special, keptBenefits, onlyBudget]
    applies := fun _ l => l.kind == .earlierForeign
    outcome := fun _ l =>
      if l.resources then .undetermined [budgets2027, kept, council]
      else .undetermined [budgets2027, kept] }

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
    basis := [jointRate, contractsOut, jointRaised, onlyBudget]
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

/-- From 2027, cooperatives outside agriculture: the budget law of the year is not held. -/
def coopLater : Exception Local Answer :=
  { name := "non-agricultural-cooperative"
    summary := "A cooperative outside agriculture."
    basis := [coopBase, coopScale, coopTotal, onlyBudget]
    applies := fun _ l => l.kind == .workerCoop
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
    applies := fun _ l => l.resources && l.kind == .ordinary
    outcome := fun _ _ =>
      .undetermined [budgets2027, council] }

/-- From 1 January 2013 to 27 June 2014: article 97 gives a ceiling, and the budget laws are not
held. -/
def to2014 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2013, month := 1, day := 1 }
        stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "year-without-budget-law"
        summary := "A company of no kind that the law treats apart, in a year whose budget law is \
          not held."
        basis := [ceiling, payers, onlyBudget, force2013]
        outcome := fun _ _ => .undetermined [budgets2013] }
    exceptions :=
      [exemptTo2014, earlierTo2014, nonresTo2014, grossTo2014, smallTo2014, coopTo2014,
       farmTo2014, mixedTo2014, creditTo2014, stateTo2014, resTo2014] }

/-- From 28 June 2014 to 2022: the same, and Ley 118/2014 is in force. -/
def to2022 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2014, month := 6, day := 28 }
        stop := some { year := 2022, month := 12, day := 31 } }
    general :=
      { name := "year-without-budget-law"
        summary := "A company of no kind that the law treats apart, in a year whose budget law is \
          not held."
        basis := [ceiling, payers, onlyBudget]
        outcome := fun _ _ => .undetermined [budgets2014] }
    exceptions :=
      [exemptTo2022, earlierTo2022, freshTo2022, jointTo2022, nonresTo2022, grossTo2022,
       smallTo2022, coopTo2022, farmTo2022, mixedTo2022, creditTo2022, stateTo2022,
       resTo2022] }

/-- In 2023: the same, but Ley 164/2023 settles the tax of agricultural cooperatives for that year.
-/
def in2023 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2023, month := 1, day := 1 }
        stop := some { year := 2023, month := 12, day := 31 } }
    general :=
      { name := "year-without-budget-law"
        summary := "A company of no kind that the law treats apart, in a year whose budget law is \
          not held."
        basis := [ceiling, payers, onlyBudget]
        outcome := fun _ _ => .undetermined [budget2023] }
    exceptions :=
      [exemptY2023, earlierY2023, freshY2023, jointY2023, nonresY2023, grossY2023, smallY2023,
       coopY2023, farmY2023, unit2023, mixedY2023, creditY2023, stateY2023, resY2023] }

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
      [exemptY2024, earlierY2024, freshY2024, jointY2024, nonresY2024, grossY2024, coopY2024,
       farmY2024, unit2024, mixedY2024, creditY2024, stateY2024, resY2024] }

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
      [exemptY2025, earlierY2025, freshY2025, jointY2025, nonresY2025, grossY2025, coopY2025,
       farmY2025, unit2025, mixedY2025, creditY2025, stateY2025, resY2025] }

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
      [exemptY2026, earlierY2026, freshY2026, jointY2026, nonresY2026, grossY2026, coopY2026,
       farmY2026, mixedY2026, creditY2026, stateY2026, resY2026] }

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
      [exemptLater, earlierLater, freshLater, jointLater, nonresLater, grossLater, coopLater,
       farmLater, mixedLater, creditLater, stateLater, resLater] }

/-- Cuba's corporate income tax rate cell. The standard company is of no kind apart. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2013, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { kind := .ordinary, resources := false, exemptYears := false, crop := .other }
    versions := [to2014, to2022, in2023, in2024, in2025, in2026, from2027] }

end OWL.World.CU.Cells.TaxCorporateIncomeRate
