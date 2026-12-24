import OWL.World.CU.Cells.TaxVatStandardRate.Local

/-!
# Cuba's standard rate of consumption tax: the encoding

Ley 113/2012, on the tax system, in force from 1 January 2013, charges a tax on sales and a tax on
services. Its first final provision lets only the budget law of the year change the rates, the
bases and the payers. The budget laws for 2024, 2025 and 2026 charge both taxes at 10 per cent on
retail goods and on services to the population. The text mirror holds no other budget law, so the
rate of every other year is a gap.

The exceptions are the sales in foreign currency in 2025 and 2026, those not made to the
population, those to which Ley 113/2012 itself gives a rate in the years with no budget law held,
and the self-employed under the simplified regime. Reduced rates and exemptions are left out by
the topic, those of Ley 118/2014, on foreign investment, among them. The cell's date is the day of
the sale.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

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

/-- Ley 113/2012, article 132: the tax on sales. -/
def salesTax : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-132"
    version := "2013-01-01", language := "es"
    quote := "Se establece un Impuesto sobre las ventas de los bienes destinados al uso y consumo \
      que sean objeto de compraventa, importados o producidos, total o parcialmente en Cuba." }

/-- Ley 113/2012, article 146: the tax on services. -/
def servicesTax : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-146"
    version := "2013-01-01", language := "es"
    quote := "Quedan gravados por este Impuesto los servicios telefónicos, de comunicaciones, de \
      transmisión de energía eléctrica, agua, gas, alcantarillado, transporte de carga y \
      pasajeros, gastronómicos, de alojamiento, arrendamiento y recreación, así como otros \
      servicios que se presten en el territorio nacional, con independencia de la moneda en que \
      se ofrezcan." }

/-- Ley 113/2012, article 135: the base of the tax on sales. -/
def salesBase : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-135"
    version := "2013-01-01", language := "es"
    quote := "Se fija como base imponible el importe total de las ventas de los bienes gravados \
      con este Impuesto." }

/-- Ley 113/2012, article 148: the base of the tax on services. -/
def servicesBase : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-148"
    version := "2013-01-01", language := "es"
    quote := "Se fija como base imponible el total de los ingresos que generen los servicios \
      prestados." }

/-- Ley 113/2012, third transitional provision: the budget laws and the minister regulate the
rates. -/
def gradual : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/disposicion-transitoria-tercera"
    version := "2013-01-01", language := "es"
    quote := "La reglamentación de los tipos impositivos, las bases imponibles y los sujetos \
      obligados al pago de los impuestos sobre las Ventas, sobre los Servicios, Especial a \
      Productos y Servicios se realizará en el término de cinco (5) años posteriores a la fecha \
      de entrada en vigor de la presente Ley a través de la Ley del Presupuesto y en lo que \
      corresponda por el Ministro de Finanzas y Precios." }

/-- Ley 113/2012, second transitional provision: the earlier rules of the minister stay in force.
-/
def kept : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/disposicion-transitoria-segunda"
    version := "2013-01-01", language := "es"
    quote := "Se mantienen vigentes, a la entrada en vigor de la presente Ley en lo que no se \
      oponga a esta y hasta tanto se aplique gradualmente lo dispuesto para los impuestos sobre \
      las Ventas y Especial a Productos y Servicios; las disposiciones del Ministro de Finanzas y \
      Precios sobre:" }

/-- Ley 113/2012, article 137, until 2020: 2 per cent for wholesale. -/
def wholesaleRate : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-137"
    version := "2013-01-01", language := "es"
    quote := "Las personas jurídicas autorizadas a comercializar bienes de forma mayorista, \
      aplican sobre el importe total de las ventas, el tipo impositivo del dos por ciento (2 %)." }

/-- Ley 113/2012, article 138, until 2020: goods sold retail by natural persons. -/
def personGoods : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-138"
    version := "2013-01-01", language := "es"
    quote := "Las personas naturales autorizadas legalmente a comercializar productos de forma \
      minorista, aplican sobre el valor total de las ventas efectuadas, el tipo impositivo del \
      diez por ciento (10 %)." }

/-- Ley 113/2012, article 139, until 2020: goods sold retail in convertible pesos. -/
def convertibleGoods : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-139"
    version := "2013-01-01", language := "es"
    quote := "Las entidades que comercialicen en la red de comercio minorista bienes en pesos \
      convertibles (CUC), pagarán este Impuesto aplicando al total de las ventas el tipo \
      impositivo del diez por ciento (10 %)." }

/-- Ley 113/2012, article 149, until 2020: services of natural persons. -/
def personServices : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-149"
    version := "2013-01-01", language := "es"
    quote := "Las personas naturales pagan el Impuesto aplicando un tipo impositivo del diez por \
      ciento (10 %) sobre el valor total de los ingresos que obtengan de los servicios prestados." }

/-- Ley 113/2012, article 150, until 2020: services in convertible pesos. -/
def convertibleServices : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-150"
    version := "2013-01-01", language := "es"
    quote := "Las entidades que presten servicios a la población en pesos convertibles (CUC), \
      pagan este Impuesto aplicando al total de los ingresos el tipo impositivo del diez por \
      ciento (10 %)." }

/-- Ley 113/2012, article 151, until 2020: catering. -/
def cateringRate : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-151"
    version := "2013-01-01", language := "es"
    quote := "Establecer como tipo impositivo por la prestación de los servicios gastronómicos el \
      diez por ciento (10 %) que se aplica a la totalidad de los ingresos obtenidos por este \
      concepto, independientemente del tipo de moneda en que se opere, de los sujetos obligados a \
      su pago y a la categoría del establecimiento." }

/-- Ley 113/2012, article 60, second paragraph, until 17 September 2021: one quota in place of the
taxes. -/
def quota : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-60"
    version := "2013-01-01", language := "es"
    quote := "Este régimen consiste en el pago unificado de los impuestos sobre las Ventas o \
      sobre los Servicios y sobre los Ingresos Personales, a los que están obligados estos \
      trabajadores, a través del aporte mensual de cuotas consolidadas, cuyas cuantías mínimas \
      por actividades se establecen por el Ministro de Finanzas y Precios." }

/-- Ley 113/2012, article 60, second paragraph, from 18 September 2021 to 17 September 2024. -/
def quota2021 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-60"
    version := "2021-09-18", language := "es"
    quote := "Este régimen consiste en el pago unificado de los impuestos sobre las Ventas o \
      sobre los Servicios y sobre los Ingresos Personales, a los que están obligados estos \
      trabajadores, a través del aporte trimestral de cuotas consolidadas mensuales, según \
      establece el Ministro de Finanzas y Precios." }

/-- Ley 113/2012, article 133, from 2021: the tax on sales reaches wholesale and retail. -/
def scope2021 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-133"
    version := "2021-01-01", language := "es"
    quote := "Se aplica a los bienes que se comercialicen en la red mayorista y minorista, en los \
      términos y condiciones que en esta Ley y otras disposiciones se establezcan." }

/-- Ley 113/2012, article 138, from 2021: goods sold retail by natural persons. -/
def personGoods2021 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-138"
    version := "2021-01-01", language := "es"
    quote := "Las personas naturales autorizadas legalmente a comercializar productos de forma \
      minorista, aplican sobre el valor total de las ventas efectuadas, el tipo impositivo del \
      diez por ciento (10%)." }

/-- Ley 113/2012, article 149, from 2021: services of natural persons. -/
def personServices2021 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-149"
    version := "2021-01-01", language := "es"
    quote := "Las personas naturales pagan el Impuesto aplicando un tipo impositivo del diez por \
      ciento (10%) sobre el valor total de los ingresos que obtengan de los servicios prestados." }

/-- Ley 113/2012, article 150, from 2021: services of entities to the population. -/
def entityServices2021 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-150"
    version := "2021-01-01", language := "es"
    quote := "Las entidades que presten servicios a la población, pagan este Impuesto, aplicando \
      un tipo impositivo del diez por ciento (10%) sobre el valor total de los ingresos que \
      obtengan de los servicios prestados." }

/-- Ley 174/2024, the budget law for 2025, article 74: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-74"
    version := "2025-01-01", language := "es"
    quote := "Se grava en el año 2025 con los impuestos sobre las Ventas y los Servicios a las \
      personas jurídicas, por la comercialización minorista de bienes y la prestación de \
      servicios a la población, aplicando un tipo impositivo del diez por ciento (10 %), salvo \
      las excepciones establecidas en la legislación vigente." }

/-- Ley 174/2024, the budget law for 2025, article 75: sales in freely convertible currency, as the
minister provides. -/
def foreign2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-75"
    version := "2025-01-01", language := "es"
    quote := "Se grava en el año 2025 con los impuestos sobre las Ventas y los Servicios, la \
      comercialización minorista de bienes y la prestación de servicios que se autoricen realizar \
      en moneda libremente convertible, de conformidad con lo que a tales efectos disponga el \
      ministro de Finanzas y Precios." }

/-- Ley 174/2024, the budget law for 2025, article 76: 10 per cent on all the sales of cooperatives
and small companies. -/
def total2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-76"
    version := "2025-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias y las micro, pequeñas y medianas empresas pagan \
      en el año 2025 los impuestos sobre las Ventas y los Servicios, con un tipo impositivo del \
      diez por ciento (10 %), por el total de sus ventas y servicios." }

/-- Ley 174/2024, the budget law for 2025, article 77: 10 per cent for natural persons. -/
def person2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-77"
    version := "2025-01-01", language := "es"
    quote := "Las personas naturales gravadas con los impuestos sobre las Ventas y los Servicios, \
      aplican durante el año 2025 un tipo impositivo del diez por ciento (10 %), para su pago." }

/-- Ley 174/2024, the budget law for 2025, article 78: 10 per cent for associations, on what they
sell to the population. -/
def associative2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/articulo-78"
    version := "2025-01-01", language := "es"
    quote := "Se aplican los impuestos sobre las Ventas y los Servicios que se comercialicen y \
      presten a la población, con un tipo impositivo del diez por ciento (10 %) a las \
      asociaciones, fundaciones y otras formas asociativas." }

/-- Ley 174/2024, its first and last day. -/
def term2025 : Cite :=
  { source := "CU", provision := "goc-2024-713-o127/disposicion-final-septima"
    version := "2025-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2025." }

/-- Ley 181/2025, the budget law for 2026, article 58: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-58"
    version := "2026-01-01", language := "es"
    quote := "Se grava, con los impuestos sobre las ventas y los servicios, a las personas \
      jurídicas, por la comercialización minorista de bienes y la prestación de servicios a la \
      población, aplicando un tipo impositivo del diez por ciento (10 %), salvo las excepciones \
      establecidas en la legislación vigente." }

/-- Ley 181/2025, the budget law for 2026, article 59: sales in freely convertible currency, as the
minister provides. -/
def foreign2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-59"
    version := "2026-01-01", language := "es"
    quote := "Se grava, con los impuestos sobre las ventas y los servicios, la comercialización \
      minorista de bienes y la prestación de servicios que se autoricen realizar en moneda \
      libremente convertible, de conformidad con lo que a tales efectos disponga el ministro de \
      Finanzas y Precios." }

/-- Ley 181/2025, the budget law for 2026, article 60: 10 per cent on all the sales of cooperatives
and small companies. -/
def total2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-60"
    version := "2026-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias, las micro, pequeñas y medianas empresas y los \
      proyectos de Desarrollo Local, pagan los impuestos sobre las ventas y los servicios, con un \
      tipo impositivo del diez por ciento (10 %), por el total de sus ventas y servicios." }

/-- Ley 181/2025, the budget law for 2026, article 61: 10 per cent for natural persons. -/
def person2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-61"
    version := "2026-01-01", language := "es"
    quote := "Las personas naturales gravadas con los impuestos sobre las ventas y los servicios, \
      aplican un tipo impositivo del diez por ciento (10 %), para su pago." }

/-- Ley 181/2025, the budget law for 2026, article 62: 10 per cent for associations, on what they
sell to the population. -/
def associative2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/articulo-62"
    version := "2026-01-01", language := "es"
    quote := "Se aplican los impuestos sobre las ventas y los servicios que se comercialicen y \
      presten a la población, con un tipo impositivo del diez por ciento (10 %) a las \
      asociaciones, fundaciones y otras formas asociativas." }

/-- Ley 181/2025, its first and last day. -/
def term2026 : Cite :=
  { source := "CU", provision := "goc-2025-594-o99/disposicion-final-sexta"
    version := "2026-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2026." }

/-- Ley 164/2023, the budget law for 2024, article 76: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-76"
    version := "2024-01-01", language := "es"
    quote := "Gravar en el año 2024 con los impuestos sobre las Ventas y sobre los Servicios a \
      las personas jurídicas, por la comercialización minorista de bienes y la prestación de \
      servicios a la población, aplicando un tipo impositivo del diez por ciento (10 %), salvo \
      las excepciones establecidas en la legislación vigente." }

/-- Ley 164/2023, the budget law for 2024, article 77: 10 per cent on all the sales of cooperatives
and small companies. -/
def total2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-77"
    version := "2024-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias y las micro, pequeñas y medianas empresas pagan \
      en el año 2024 los impuestos sobre las Ventas y los Servicios, con un tipo impositivo del \
      diez por ciento (10 %), por el total de sus ventas y servicios." }

/-- Ley 164/2023, the budget law for 2024, article 78: 10 per cent for natural persons. -/
def person2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-78"
    version := "2024-01-01", language := "es"
    quote := "Las personas naturales gravadas con los impuestos sobre las Ventas y los Servicios, \
      aplican durante el año 2024 un tipo impositivo del diez por ciento (10 %), para su pago." }

/-- Ley 164/2023, the budget law for 2024, article 79: 10 per cent for associations, on what they
sell to the population. -/
def associative2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/articulo-79"
    version := "2024-01-01", language := "es"
    quote := "Aplicar los impuestos sobre las Ventas y los Servicios que se comercialicen y \
      presten a la población, con un tipo impositivo del diez por ciento (10 %), a las \
      asociaciones, fundaciones y otras formas asociativas." }

/-- Ley 164/2023, its first and last day. -/
def term2024 : Cite :=
  { source := "CU", provision := "goc-2023-1056-o126/disposicion-final-septima"
    version := "2024-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2024." }

/-- The budget laws of 2013 to 2020. -/
def budgets2013 : Blocker :=
  .gap "the annual budget law of the year, which the text mirror does not hold: Ley 114/2012 for \
    2013, Ley 117/2013 for 2014, Ley 119/2014 for 2015, Ley 120/2015 for 2016, Ley 122/2016 for \
    2017, Ley 125/2017 for 2018, Ley 126/2018 for 2019 and Ley 130/2019 for 2020, asked for in \
    lefttocodify/open-world-texts#185. By the first final provision of Ley 113/2012 only that law \
    may change the rates, the bases and the payers of the taxes on sales and on services"

/-- The rules of the minister on the rates, until 2020. -/
def ministerial : Blocker :=
  .gap "the rules of the Ministro de Finanzas y Precios on the rates of the taxes on sales and on \
    services, for each day from 1 January 2013 to 31 December 2020, which the text mirror does \
    not hold: those that the second transitional provision of Ley 113/2012 kept in force, such as \
    the ones on products sold in Cuban pesos in the state retail network, and those that its \
    third transitional provision has the minister make"

/-- The budget laws of 2021 to 2023. -/
def budgets2021 : Blocker :=
  .gap "the annual budget law of the year, which the text mirror does not hold: Ley 137/2020 for \
    2021, Ley 144/2021 for 2022 and Ley 157/2022 for 2023, asked for in \
    lefttocodify/open-world-texts#185. By the first final provision of Ley 113/2012 only that law \
    may change the rates, the bases and the payers of the taxes on sales and on services"

/-- The budget laws from 2027. -/
def budgets2027 : Blocker :=
  .gap "the annual budget law of each year from 2027, which the text mirror does not hold: Ley \
    181/2025 rules until 31 December 2026. By the first final provision of Ley 113/2012 only that \
    law may change the rates, the bases and the payers of the taxes on sales and on services"

/-- What the minister may have set for sales other than to the population. -/
def beyondRules : Blocker :=
  .gap "the rules of the Ministro de Finanzas y Precios that set, if any does, a rate for goods \
    sold wholesale and for services not provided to the population, in 2024, 2025 and 2026, by \
    legal persons whose whole sales the budget law does not tax, which the text mirror does not \
    hold"

/-- One quota, which the cell cannot write as a rate. -/
def quotaForm : Blocker :=
  .human quota "pago unificado"
    "Article 60 gives the answer: the worker pays one fixed quota, which covers the tax on sales \
    or on services and the tax on personal income, with amounts that the minister sets for each \
    activity. It is no rate on the price, and the topic asks for a rate."

/-- One quota, which the cell cannot write as a rate, from 18 September 2021. -/
def quotaForm2021 : Blocker :=
  .human quota2021 "pago unificado"
    "Article 60 gives the answer: the worker pays one fixed quota, which covers the tax on sales \
    or on services and the tax on personal income, with amounts that the minister sets for each \
    activity. It is no rate on the price, and the topic asks for a rate."

/-- Whether sales other than to the population are taxed, and at what rate. -/
def beyondPublic : Blocker :=
  .human scope2021 "en los términos y condiciones que en esta Ley y otras disposiciones se \
    establezcan"
    "Ley 113/2012 still has the tax on sales reach wholesale, and the tax on services reach other \
    services in the country, but gives no rate for them since 2021. The budget law gives its 10 \
    per cent to retail goods and to services to the population. Either these sales bear no tax in \
    the year, or they are taxed and their rate is not stated."

/-- In 2025, sales in foreign currency by a seller with an article of its own. -/
def twoRules2025 : Blocker :=
  .human foreign2025 "de conformidad con lo que a tales efectos disponga el ministro de \
    Finanzas y Precios"
    "The budget law gives this seller 10 per cent in an article of its own that names no \
    currency, and sends every authorised sale in freely convertible currency to what the minister \
    provides. It does not say which of the two articles prevails."

/-- In 2026, sales in foreign currency by a seller with an article of its own. -/
def twoRules2026 : Blocker :=
  .human foreign2026 "de conformidad con lo que a tales efectos disponga el ministro de \
    Finanzas y Precios"
    "The budget law gives this seller 10 per cent in an article of its own that names no \
    currency, and sends every authorised sale in freely convertible currency to what the minister \
    provides. It does not say which of the two articles prevails."

/-- From 2013 to 2020, the simplified regime. -/
def quotaEarly : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place of \
      the taxes on sales or services and on personal income."
    basis := [quota, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [budgets2013, ministerial, quotaForm] }

/-- From 1 January to 17 September 2021, the simplified regime. -/
def quotaIn2021 : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place of \
      the taxes on sales or services and on personal income."
    basis := [quota, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [budgets2021, quotaForm] }

/-- From 18 September 2021 to 31 December 2023, the simplified regime. -/
def quotaLate : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place of \
      the taxes on sales or services and on personal income."
    basis := [quota2021, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [budgets2021, quotaForm2021] }

/-- From 1 January to 17 September 2024, the simplified regime. -/
def quota2024 : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place of \
      the taxes on sales or services and on personal income."
    basis := [quota2021, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [quotaForm2021] }

/-- From 2013 to 2020, goods sold wholesale by legal persons: 2 per cent in Ley 113/2012, but the
budget law of the year is not held. -/
def wholesaleEarly : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a legal person."
    basis := [wholesaleRate, onlyBudget, gradual]
    applies := fun _ l =>
      !l.simplified && l.wholesale && l.supply == .goods && !(l.seller == .person)
    outcome := fun _ _ =>
      .undetermined [budgets2013, ministerial] }

/-- From 2013 to 2020, the sales to which Ley 113/2012 itself gives 10 per cent; the budget law of
the year is not held. -/
def tenEarly : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives a rate of 10 per cent: by a natural \
      person, by an entity in convertible pesos, or of catering."
    basis := [personGoods, convertibleGoods, personServices, convertibleServices, cateringRate,
          onlyBudget, gradual]
    applies := fun _ l =>
      !l.simplified &&
        ((l.seller == .person && (!(l.supply == .goods) || !l.wholesale)) ||
          (!(l.seller == .person) &&
            (l.supply == .catering || (l.money == .convertible && !l.wholesale))))
    outcome := fun _ _ =>
      .undetermined [budgets2013, ministerial] }

/-- From 1 January 2021 to 31 December 2023, the sales to which Ley 113/2012 itself gives 10 per
cent; the budget law of the year is not held. -/
def tenRegime : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives a rate of 10 per cent: by a natural \
      person, or of a service by an entity to the population."
    basis := [personGoods2021, personServices2021, entityServices2021, onlyBudget]
    applies := fun _ l =>
      !l.simplified &&
        ((l.seller == .person && (!(l.supply == .goods) || !l.wholesale)) ||
          (!(l.seller == .person) && !(l.supply == .goods) && !l.wholesale))
    outcome := fun _ _ =>
      .undetermined [budgets2021] }

/-- From 2027, the sales to which Ley 113/2012 itself gives 10 per cent; the budget law of the year
is not held. -/
def tenAfter : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives a rate of 10 per cent: by a natural \
      person, or of a service by an entity to the population."
    basis := [personGoods2021, personServices2021, entityServices2021, onlyBudget]
    applies := fun _ l =>
      ((l.seller == .person && (!(l.supply == .goods) || !l.wholesale)) ||
          (!(l.seller == .person) && !(l.supply == .goods) && !l.wholesale))
    outcome := fun _ _ =>
      .undetermined [budgets2027] }

/-- From 1 January to 17 September 2024, sales that are neither retail nor to the population, by
legal persons whose whole sales are not taxed. -/
def beyondEarly2024 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2024, associative2024, term2024]
    applies := fun _ l =>
      !l.simplified && l.wholesale &&
        (l.seller == .company || l.seller == .association || l.seller == .project)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- From 18 September to 31 December 2024, sales that are neither retail nor to the population, by
legal persons whose whole sales are not taxed. -/
def beyondLate2024 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2024, associative2024, term2024]
    applies := fun _ l =>
      l.wholesale &&
        (l.seller == .company || l.seller == .association || l.seller == .project)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- In 2025, retail goods and services in freely convertible currency: the budget law leaves the
rate to the minister. -/
def foreignIn2025 : Exception Local Answer :=
  { name := "foreign-currency"
    summary := "Retail goods or a service in freely convertible currency, by a legal person with \
      no article of its own for the sale."
    basis := [foreign2025, term2025]
    applies := fun _ l =>
      l.money == .foreign && (!(l.supply == .goods) || !l.wholesale) &&
        !(l.seller == .cooperative || l.seller == .person ||
          (l.seller == .association && !l.wholesale))
    outcome := fun _ _ =>
      .delegated (.body .minister) [foreign2025] }

/-- In 2025, sales in freely convertible currency by a seller to which another article gives 10 per
cent: the law does not say which article prevails. -/
def foreignOwn2025 : Exception Local Answer :=
  { name := "foreign-currency-two-rules"
    summary := "Retail goods or a service in freely convertible currency, by a cooperative outside \
      agriculture, a micro, small or medium company, a natural person or an association."
    basis := [foreign2025, total2025, person2025, associative2025, term2025]
    applies := fun _ l =>
      l.money == .foreign && (!(l.supply == .goods) || !l.wholesale) &&
        (l.seller == .cooperative || l.seller == .person ||
          (l.seller == .association && !l.wholesale))
    outcome := fun _ _ =>
      .undetermined [twoRules2025] }

/-- In 2025, sales that are neither retail nor to the population, by legal persons whose whole
sales are not taxed. -/
def beyond2025 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2025, associative2025, term2025]
    applies := fun _ l =>
      l.wholesale && !(l.money == .foreign && (!(l.supply == .goods) || !l.wholesale)) &&
        (l.seller == .company || l.seller == .association || l.seller == .project)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- In 2026, retail goods and services in freely convertible currency: the budget law leaves the
rate to the minister. -/
def foreignIn2026 : Exception Local Answer :=
  { name := "foreign-currency"
    summary := "Retail goods or a service in freely convertible currency, by a legal person with \
      no article of its own for the sale."
    basis := [foreign2026, term2026]
    applies := fun _ l =>
      l.money == .foreign && (!(l.supply == .goods) || !l.wholesale) &&
        !(l.seller == .cooperative || l.seller == .project || l.seller == .person ||
          (l.seller == .association && !l.wholesale))
    outcome := fun _ _ =>
      .delegated (.body .minister) [foreign2026] }

/-- In 2026, sales in freely convertible currency by a seller to which another article gives 10 per
cent: the law does not say which article prevails. -/
def foreignOwn2026 : Exception Local Answer :=
  { name := "foreign-currency-two-rules"
    summary := "Retail goods or a service in freely convertible currency, by a cooperative outside \
      agriculture, a micro, small or medium company, a local development project, a natural \
      person or an association."
    basis := [foreign2026, total2026, person2026, associative2026, term2026]
    applies := fun _ l =>
      l.money == .foreign && (!(l.supply == .goods) || !l.wholesale) &&
        (l.seller == .cooperative || l.seller == .project || l.seller == .person ||
          (l.seller == .association && !l.wholesale))
    outcome := fun _ _ =>
      .undetermined [twoRules2026] }

/-- In 2026, sales that are neither retail nor to the population, by legal persons whose whole
sales are not taxed. -/
def beyond2026 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2026, associative2026, term2026]
    applies := fun _ l =>
      l.wholesale && !(l.money == .foreign && (!(l.supply == .goods) || !l.wholesale)) &&
        (l.seller == .company || l.seller == .association)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- From 1 January 2013 to 31 December 2020: no budget law is held. -/
def to2020 : Rule Local Answer :=
  { inForce := { start := { year := 2013, month := 1, day := 1 },
                 stop := some { year := 2020, month := 12, day := 31 } }
    general :=
      { name := "year-without-budget-law"
        summary := "Goods sold retail in Cuban pesos by a legal person, and any other sale to \
          which Ley 113/2012 gives no rate, in a year whose budget law is not held."
        basis := [salesTax, servicesTax, force2013, onlyBudget, kept, gradual]
        outcome := fun _ _ =>
          .undetermined [budgets2013, ministerial] }
    exceptions := [quotaEarly, wholesaleEarly, tenEarly] }

/-- From 1 January to 17 September 2021: Ley 113/2012 as Decreto-Ley 21/2020 words it, and no
budget law held. -/
def in2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 1, day := 1 },
                 stop := some { year := 2021, month := 9, day := 17 } }
    general :=
      { name := "year-without-budget-law"
        summary := "Goods sold retail in Cuban pesos by a legal person, and any other sale to \
          which Ley 113/2012 gives no rate, in a year whose budget law is not held."
        basis := [salesTax, servicesTax, scope2021, onlyBudget]
        outcome := fun _ _ =>
          .undetermined [budgets2021] }
    exceptions := [quotaIn2021, tenRegime] }

/-- From 18 September 2021 to 31 December 2023: article 60 in its second wording, and no budget law
held. -/
def to2023 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 9, day := 18 },
                 stop := some { year := 2023, month := 12, day := 31 } }
    general :=
      { name := "year-without-budget-law"
        summary := "Goods sold retail in Cuban pesos by a legal person, and any other sale to \
          which Ley 113/2012 gives no rate, in a year whose budget law is not held."
        basis := [salesTax, servicesTax, scope2021, onlyBudget]
        outcome := fun _ _ =>
          .undetermined [budgets2021] }
    exceptions := [quotaLate, tenRegime] }

/-- From 1 January to 17 September 2024, in the year of its budget law: 10 per cent, with the
simplified regime still in force. -/
def early2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 1, day := 1 },
                 stop := some { year := 2024, month := 9, day := 17 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever \
          the currency; and every sale to which the budget law gives the same rate."
        basis := [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase, total2024,
          person2024, associative2024]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quota2024, beyondEarly2024] }

/-- From 18 September to 31 December 2024, in the year of its budget law: 10 per cent, with the
simplified regime over. -/
def late2024 : Rule Local Answer :=
  { inForce := { start := { year := 2024, month := 9, day := 18 },
                 stop := some { year := 2024, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever \
          the currency; and every sale to which the budget law gives the same rate."
        basis := [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase, total2024,
          person2024, associative2024]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [beyondLate2024] }

/-- In 2025, the year of its budget law: 10 per cent. -/
def in2025 : Rule Local Answer :=
  { inForce := { start := { year := 2025, month := 1, day := 1 },
                 stop := some { year := 2025, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, in Cuban pesos, by a legal \
          person; and every sale to which the budget law gives the same rate."
        basis := [general2025, term2025, salesTax, servicesTax, salesBase, servicesBase, total2025,
          person2025, associative2025]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2025, term2025, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [foreignIn2025, foreignOwn2025, beyond2025] }

/-- In 2026, the year of its budget law: 10 per cent. -/
def in2026 : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 },
                 stop := some { year := 2026, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, in Cuban pesos, by a legal \
          person; and every sale to which the budget law gives the same rate."
        basis := [general2026, term2026, salesTax, servicesTax, salesBase, servicesBase, total2026,
          person2026, associative2026]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2026, term2026, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [foreignIn2026, foreignOwn2026, beyond2026] }

/-- From 1 January 2027: no budget law is held. -/
def from2027 : Rule Local Answer :=
  { inForce := { start := { year := 2027, month := 1, day := 1 } }
    general :=
      { name := "year-without-budget-law"
        summary := "Goods sold retail in Cuban pesos by a legal person, and any other sale to \
          which Ley 113/2012 gives no rate, in a year whose budget law is not held."
        basis := [salesTax, servicesTax, scope2021, onlyBudget]
        outcome := fun _ _ =>
          .undetermined [budgets2027] }
    exceptions := [tenAfter] }

/-- Cuba's standard rate of consumption tax cell. The standard sale is of goods, retail, in Cuban
pesos, by a legal person. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2013, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { seller := .company, supply := .goods, money := .pesos, wholesale := false,
        simplified := false }
    versions := [to2020, in2021, to2023, early2024, late2024, in2025, in2026, from2027] }

end OWL.World.CU.Cells.TaxVatStandardRate
