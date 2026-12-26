import OWL.World.CU.Cells.TaxVatStandardRate.Local

/-!
# Cuba's standard rate of consumption tax: the encoding

Ley 113/2012, on the tax system, in force from 1 January 2013, charges a tax on sales and a tax on
services. Its first final provision lets only the budget law of the year change the rates, the
bases and the payers, and the text mirror holds the budget law of every year from 2013 to 2026.
Those for 2021 to 2026 charge both taxes at 10 per cent on retail goods and on services to the
population. Those for 2013 to 2020 leave the rates of retail in Cuban pesos to the minister of
finance. The six yearly resolutions that are known to set them were not found in the Gazette and the
mirror does not hold them, so the standard rate of those years is a gap. From 2027 no budget law is
held.

The exceptions are the sales to which the budget law of the year or Ley 113/2012 itself gives a
rate, those until 2020 to which no text gives one, those on which the tax is not applied in 2013 or
2014, those through digital channels in 2022 and 2023, those in foreign currency in 2025 and 2026,
those not made to the population, farm products and the sales of state suppliers to those who
provide catering, for which the minister has rules that are held, and the self-employed under the
simplified regime. Reduced rates
and exemptions are left out by the topic, those of Ley 118/2014, on foreign investment, among them.
The cell's date is the day of the sale.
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

/-- Ley 114/2012, the budget law for 2013, second final provision: its first day. -/
def term2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/disposicion-final-segunda"
    version := "2013-01-01", language := "es"
    quote := "La presente Ley comienza a regir a partir del primero de enero del año 2013." }

/-- Ley 117/2013, the budget law for 2014, article 1: its first and last day. -/
def term2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-1"
    version := "2014-01-01", language := "es"
    quote := "El Presupuesto del Estado para el ejercicio fiscal 2014, rige a partir del primero \
      de enero del año 2014 hasta el treinta y uno de diciembre del propio año." }

/-- Ley 119/2014, the budget law for 2015, third final provision: its first day. -/
def term2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/disposicion-final-tercera"
    version := "2015-01-01", language := "es"
    quote := "La presente Ley comienza a regir a partir del primero de enero del año 2015." }

/-- Ley 120/2015, the budget law for 2016, third final provision: its first day. -/
def term2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/disposicion-final-tercera"
    version := "2016-01-01", language := "es"
    quote := "La presente Ley comienza a regir a partir del primero de enero del año 2016." }

/-- Ley 122/2016, the budget law for 2017, third final provision: its first day. -/
def term2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/disposicion-final-tercera"
    version := "2017-01-01", language := "es"
    quote := "La presente Ley comienza a regir a partir del primero de enero del año 2017." }

/-- Ley 125/2017, the budget law for 2018, second final provision: its first and last day. -/
def term2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/disposicion-final-segunda"
    version := "2018-01-01", language := "es"
    quote := "La presente Ley rige a partir del primero de enero del año 2018 hasta el treinta y \
      uno de diciembre del propio año." }

/-- Ley 126/2018, the budget law for 2019, second final provision: its first and last day. -/
def term2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/disposicion-final-segunda"
    version := "2019-01-01", language := "es"
    quote := "La presente ley rige a partir del primero de enero del año 2019 hasta el treinta y \
      uno de diciembre del propio año." }

/-- Ley 130/2019, the budget law for 2020, seventh final provision: its first and last day. -/
def term2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/disposicion-final-septima"
    version := "2020-01-01", language := "es"
    quote := "La presente ley rige a partir del primero de enero y hasta el treinta y uno de \
      diciembre de 2020." }

/-- Ley 137/2020, the budget law for 2021, seventh final provision: its first and last day. -/
def term2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/disposicion-final-septima"
    version := "2021-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1.º de enero y hasta el 31 de diciembre de 2021." }

/-- Ley 144/2021, the budget law for 2022, eighth final provision: its first and last day. -/
def term2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/disposicion-final-octava"
    version := "2022-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2022." }

/-- Ley 157/2022, the budget law for 2023, seventh final provision: its first and last day. -/
def term2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/disposicion-final-septima"
    version := "2023-01-01", language := "es"
    quote := "La presente Ley rige a partir del 1ro. de enero y hasta el 31 de diciembre de 2023." }

/-- Ley 114/2012, the budget law for 2013, article 55: the tax on sales replaces the tax on
circulation for the retail of some products. -/
def sold2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-55"
    version := "2013-01-01", language := "es"
    quote := "De conformidad con lo establecido en las Disposiciones Transitorias Segunda y \
      Tercera de la Ley No. 113 “Del Sistema Tributario”, se sustituye el Impuesto de Circulación \
      por el Impuesto sobre las Ventas, para la comercialización minorista de los productos \
      alimenticios, cigarros, tabacos, fósforos y productos industriales que circulan las \
      empresas mayoristas de Productos Alimenticios y Universales del Sistema del Comercio \
      Interior." }

/-- Ley 114/2012, the budget law for 2013, article 56: the minister regulates the rates for those
products. -/
def minister2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-56"
    version := "2013-01-01", language := "es"
    quote := "Se faculta al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      del Impuesto sobre las Ventas a aplicar a los productos referidos en el artículo anterior, \
      durante el año 2013." }

/-- Ley 114/2012, the budget law for 2013, article 58: earlier rules of the ministry stay in force.
-/
def minrules2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-58"
    version := "2013-01-01", language := "es"
    quote := "Mantienen su vigencia durante el año 2013 las disposiciones del Ministerio de \
      Finanzas y Precios que no se opongan a la Ley No. 113 “Del Sistema Tributario”, sobre:" }

/-- Ley 114/2012, the budget law for 2013, article 59: 10 per cent on the sales of cooperatives
outside agriculture. -/
def coop2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-59"
    version := "2013-01-01", language := "es"
    quote := "Aplicar durante el año 2013 el Impuesto sobre las Ventas a las cooperativas no \
      agropecuarias con un tipo impositivo del diez por ciento (10 %)." }

/-- Ley 114/2012, the budget law for 2013, first special provision: what is not applied in the year.
-/
def suspended2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/disposicion-especial-primera"
    version := "2013-01-01", language := "es"
    quote := "Tomando en cuenta la gradualidad en la implementación de la Ley No. 113 “Del \
      Sistema Tributario”, no serán de aplicación en el año 2013 los siguientes tributos:" }

/-- Ley 114/2012, the budget law for 2013, first special provision: the sales to which the taxes are
not applied. -/
def suspendedGoods2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/disposicion-especial-primera"
    version := "2013-01-01", language := "es"
    quote := "Los impuestos sobre las Ventas, sobre los Servicios y Especial a Productos y \
      Servicios, en lo concerniente a la comercialización de bienes, por entidades en la red de \
      comercio minorista en pesos convertibles (CUC) y en la comercialización mayorista de bienes" }

/-- Ley 117/2013, the budget law for 2014, article 63: 10 per cent on retail and on services to the
population in convertible pesos, for the entities of four bodies. -/
def group2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-63"
    version := "2014-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en los artículos 139 y 150 de la Ley No. \
      113 “Del Sistema Tributario”, los impuestos sobre las Ventas minoristas y Servicios a la \
      población en pesos convertibles (CUC), según corresponda, con excepción de las \
      instalaciones hoteleras, a las entidades pertenecientes al Ministerio de Turismo, a la \
      Oficina del Historiador de La Habana, al Grupo de Administración Empresarial del Ministerio \
      de las Fuerzas Armadas Revolucionarias y al Grupo Empresarial PALCO, con un tipo impositivo \
      general del diez por ciento (10 %)." }

/-- Ley 117/2013, the budget law for 2014, article 65: the minister regulates the rates for the
products he names. -/
def minister2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-65"
    version := "2014-01-01", language := "es"
    quote := "De conformidad con lo establecido en las Disposiciones Transitorias Segunda y \
      Tercera de la Ley No. 113 “Del Sistema Tributario”, se continúa sustituyendo el Impuesto de \
      Circulación y se aplica el Impuesto sobre las Ventas, para la comercialización minorista en \
      un grupo de productos, según lo que disponga a estos efectos el Ministro de Finanzas y \
      Precios, quien queda facultado para reglamentar los tipos impositivos del Impuesto sobre \
      las Ventas a aplicar a dichos productos." }

/-- Ley 117/2013, the budget law for 2014, article 66: 10 per cent for cooperatives outside
agriculture. -/
def coop2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/articulo-66"
    version := "2014-01-01", language := "es"
    quote := "Aplicar durante el año 2014 los impuestos sobre las Ventas y los Servicios a las \
      cooperativas no agropecuarias con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 117/2013, the budget law for 2014, first special provision: what is not applied in the year.
-/
def suspended2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/disposicion-especial-primera"
    version := "2014-01-01", language := "es"
    quote := "Tomando en cuenta la gradualidad en la implementación de la Ley No. 113 “Del \
      Sistema Tributario”, no serán de aplicación en el año 2014 los siguientes tributos:" }

/-- Ley 117/2013, the budget law for 2014, first special provision: the tax on wholesale is not
applied. -/
def suspendedGoods2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/disposicion-especial-primera"
    version := "2014-01-01", language := "es"
    quote := "Los impuestos sobre las Ventas mayoristas de bienes" }

/-- Ley 117/2013, the budget law for 2014, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/disposicion-especial-tercera"
    version := "2014-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor, sobre:" }

/-- Ley 119/2014, the budget law for 2015, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/disposicion-especial-tercera"
    version := "2015-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor, sobre:" }

/-- Ley 120/2015, the budget law for 2016, fourth special provision: earlier rules of the ministry
stay in force. -/
def minrules2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/disposicion-especial-cuarta"
    version := "2016-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor, referentes a:" }

/-- Ley 122/2016, the budget law for 2017, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/disposicion-especial-tercera"
    version := "2017-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor referentes a:" }

/-- Ley 125/2017, the budget law for 2018, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/disposicion-especial-tercera"
    version := "2018-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario” mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor referentes a:" }

/-- Ley 126/2018, the budget law for 2019, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/disposicion-especial-tercera"
    version := "2019-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley No. 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor referentes a:" }

/-- Ley 130/2019, the budget law for 2020, third special provision: earlier rules of the ministry
stay in force. -/
def minrules2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/disposicion-especial-tercera"
    version := "2020-01-01", language := "es"
    quote := "De conformidad con la implementación gradual de la Ley 113 “Del Sistema \
      Tributario”, mantienen su vigencia las disposiciones tributarias del Ministerio de Finanzas \
      y Precios aprobadas con anterioridad a su entrada en vigor referentes a:" }

/-- Ley 119/2014, the budget law for 2015, article 77: retail in Cuban pesos is taxed. -/
def sold2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-77"
    version := "2015-01-01", language := "es"
    quote := "Gravar con el Impuesto sobre las ventas la comercialización minorista de bienes en \
      pesos (CUP)." }

/-- Ley 119/2014, the budget law for 2015, article 77: the minister regulates the rates. -/
def minister2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-77"
    version := "2015-01-01", language := "es"
    quote := "Se faculta al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de este Impuesto y disponer las adecuaciones que se requieran para la mejor gestión y \
      control en el pago de este tributo." }

/-- Ley 119/2014, the budget law for 2015, article 78: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-78"
    version := "2015-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en los artículos 139 y 151 de la Ley No. \
      113 “Del Sistema Tributario”, los impuestos sobre las ventas minoristas y servicios a la \
      población en pesos convertibles (CUC), según corresponda, en las empresas pertenecientes o \
      atendidas por el Ministerio de Turismo, la Oficina del Historiador de La Habana, al grupo \
      de administración empresarial del Ministerio de las Fuerzas Armadas Revolucionarias y al \
      grupo empresarial PALCO, con un tipo impositivo general del diez por ciento (10 %). Se \
      exceptúa de la aplicación de estos tributos a la actividad hotelera." }

/-- Ley 119/2014, the budget law for 2015, article 80: 2 per cent on wholesale. -/
def bulk2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-80"
    version := "2015-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en el artículo 137 de la Ley No. 113 “Del \
      Sistema Tributario”, el Impuesto sobre las Ventas por la comercialización de bienes de \
      forma mayorista, con un tipo impositivo general del dos por ciento (2 %)." }

/-- Ley 119/2014, the budget law for 2015, article 81: 10 per cent for cooperatives outside
agriculture. -/
def coop2015 : Cite :=
  { source := "CU", provision := "go-2015-ex1-ley-119/articulo-81"
    version := "2015-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2015 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 120/2015, the budget law for 2016, article 85: retail in Cuban pesos is taxed. -/
def sold2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-85"
    version := "2016-01-01", language := "es"
    quote := "Gravar con el Impuesto sobre las Ventas la comercialización minorista de bienes en \
      pesos cubanos (CUP)." }

/-- Ley 120/2015, the budget law for 2016, article 85: the minister regulates the rates. -/
def minister2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-85"
    version := "2016-01-01", language := "es"
    quote := "Se faculta al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de este Impuesto y disponer las adecuaciones que se requieran para la mejor gestión y \
      control en el pago de este tributo." }

/-- Ley 120/2015, the budget law for 2016, article 86: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-86"
    version := "2016-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en los artículos 139 y 151 de la Ley No. \
      113 “Del Sistema Tributario”, los impuestos sobre las ventas minoristas y servicios a la \
      población que realicen en pesos convertibles (CUC), según corresponda, en las empresas \
      pertenecientes o atendidas por el Ministerio de Turismo, la Oficina del Historiador de La \
      Habana, al grupo de administración empresarial del Ministerio de las Fuerzas Armadas \
      Revolucionarias y al grupo empresarial PALCO, con un tipo impositivo general del diez por \
      ciento (10 %). Se exceptúa de la aplicación de estos tributos a la actividad hotelera." }

/-- Ley 120/2015, the budget law for 2016, article 92: 2 per cent on wholesale. -/
def bulk2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-92"
    version := "2016-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en los artículos 132 al 137 de la Ley No. \
      113 “Del Sistema Tributario”, el Impuesto sobre las Ventas por la comercialización de \
      bienes de forma mayorista con un tipo impositivo general del dos por ciento (2 %), a las \
      empresas y sociedades mercantiles cubanas, que realizan comercio mayorista de bienes con \
      destino inmediato al consumo final de las mercancías. Se faculta al Ministro de Finanzas y \
      Precios para reglamentar y disponer el pago de este tributo." }

/-- Ley 120/2015, the budget law for 2016, article 94: 10 per cent for cooperatives outside
agriculture. -/
def coop2016 : Cite :=
  { source := "CU", provision := "goc-2016-18-ex1/articulo-94"
    version := "2016-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2016 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 122/2016, the budget law for 2017, article 87: retail and services in Cuban pesos are taxed.
-/
def sold2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-87"
    version := "2017-01-01", language := "es"
    quote := "Gravar con los Impuestos sobre las ventas y los servicios, la comercialización \
      minorista de bienes y prestación de servicios en pesos cubanos (CUP)." }

/-- Ley 122/2016, the budget law for 2017, article 87: the minister regulates the rates. -/
def minister2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-87"
    version := "2017-01-01", language := "es"
    quote := "Facultar al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de estos tributos y disponer las adecuaciones que se requieran para su gestión y control." }

/-- Ley 122/2016, the budget law for 2017, article 89: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-89"
    version := "2017-01-01", language := "es"
    quote := "Aplicar de conformidad con lo establecido en los artículos 139 y 151 de la Ley No. \
      113 “Del Sistema Tributario”, los impuestos sobre las ventas minoristas y servicios a la \
      población que realicen en pesos convertibles (CUC), las empresas pertenecientes o atendidas \
      por el Ministerio de Turismo, la Oficina del Historiador de La Habana, el Grupo de \
      Administración Empresarial (GAE) y el Grupo Empresarial PALCO, con un tipo impositivo \
      general del diez por ciento (10 %). Se exceptúa de la aplicación de estos tributos a la \
      actividad hotelera." }

/-- Ley 122/2016, the budget law for 2017, article 88: 25 per cent on catering by the companies of
the commerce and catering groups. -/
def gastronomy2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-88"
    version := "2017-01-01", language := "es"
    quote := "Las empresas subordinadas a los grupos empresariales de comercio y gastronomía \
      aplican un tipo impositivo del veinticinco por ciento (25 %) para el pago del Impuesto \
      sobre los servicios gastronómicos." }

/-- Ley 122/2016, the budget law for 2017, article 95: 2 per cent on wholesale. -/
def bulk2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-95"
    version := "2017-01-01", language := "es"
    quote := "Aplicar el Impuesto sobre las ventas por la comercialización de bienes de forma \
      mayorista con un tipo impositivo general del dos por ciento (2 %) a las empresas y \
      sociedades mercantiles cubanas que realizan comercio mayorista de bienes con destino \
      inmediato al consumo final de las mercancías. Se faculta al Ministro de Finanzas y Precios \
      para reglamentar y disponer el pago de este tributo." }

/-- Ley 122/2016, the budget law for 2017, article 97: 10 per cent for cooperatives outside
agriculture. -/
def coop2017 : Cite :=
  { source := "CU", provision := "goc-2016-1058-ex47/articulo-97"
    version := "2017-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2017 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 125/2017, the budget law for 2018, article 85: retail and services in Cuban pesos are taxed.
-/
def sold2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-85"
    version := "2018-01-01", language := "es"
    quote := "Gravar con los Impuestos sobre las ventas y los servicios la comercialización \
      minorista de bienes y la prestación de servicios en pesos cubanos (CUP)." }

/-- Ley 125/2017, the budget law for 2018, article 85: the minister regulates the rates. -/
def minister2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-85"
    version := "2018-01-01", language := "es"
    quote := "Facultar al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de estos tributos y disponer las adecuaciones que se requieran para su gestión y control." }

/-- Ley 125/2017, the budget law for 2018, article 87: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-87"
    version := "2018-01-01", language := "es"
    quote := "Aplicar, de conformidad con lo establecido en los artículos 139 y 151 de la Ley No. \
      113 “Del Sistema Tributario”, los impuestos sobre las ventas minoristas y servicios a la \
      población que realicen en pesos convertibles (CUC) las empresas pertenecientes o atendidas \
      por el Ministerio de Turismo, la Oficina del Historiador de La Habana, el Grupo de \
      Administración Empresarial (GAE) y el Grupo Empresarial PALCO, con un tipo impositivo \
      general del diez por ciento (10 %). Se exceptúa de la aplicación de estos tributos a la \
      actividad hotelera." }

/-- Ley 125/2017, the budget law for 2018, article 86: 25 per cent on catering by the companies of
the commerce and catering groups. -/
def gastronomy2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-86"
    version := "2018-01-01", language := "es"
    quote := "Las empresas subordinadas a los grupos empresariales de comercio y gastronomía \
      aplican un tipo impositivo del veinticinco por ciento (25 %) para el pago del Impuesto \
      sobre los servicios gastronómicos." }

/-- Ley 125/2017, the budget law for 2018, article 94: 2 per cent on wholesale. -/
def bulk2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-94"
    version := "2018-01-01", language := "es"
    quote := "Aplicar el Impuesto sobre las ventas por la comercialización de bienes de forma \
      mayorista, con un tipo impositivo general del dos por ciento (2 %), a las empresas y \
      sociedades mercantiles cubanas que realizan comercio mayorista de bienes con destino \
      inmediato al consumo final de las mercancías. Se faculta al Ministro de Finanzas y Precios \
      para reglamentar y disponer el pago de este tributo." }

/-- Ley 125/2017, the budget law for 2018, article 96: 10 per cent for cooperatives outside
agriculture. -/
def coop2018 : Cite :=
  { source := "CU", provision := "goc-2017-901-o48/articulo-96"
    version := "2018-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2018 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 126/2018, the budget law for 2019, article 87: retail and services in Cuban pesos are taxed.
-/
def sold2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-87"
    version := "2019-01-01", language := "es"
    quote := "Gravar con los Impuestos sobre las ventas y los servicios la comercialización \
      minorista de bienes y la prestación de servicios en pesos cubanos (CUP)." }

/-- Ley 126/2018, the budget law for 2019, article 87: the minister regulates the rates. -/
def minister2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-87"
    version := "2019-01-01", language := "es"
    quote := "Facultar al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de estos tributos y disponer las adecuaciones que se requieran para su gestión y control." }

/-- Ley 126/2018, the budget law for 2019, article 89: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-89"
    version := "2019-01-01", language := "es"
    quote := "Aplicar con un tipo impositivo general del diez por ciento (10 %), de conformidad \
      con lo establecido en los artículos 139 y 151 de la Ley No. 113 “Del Sistema Tributario”, \
      los impuestos sobre las ventas minoristas y servicios a la población que realicen en pesos \
      convertibles (CUC) las empresas pertenecientes o atendidas por el Ministerio de Turismo, la \
      Oficina del Historiador de La Habana, el Grupo de Administración Empresarial (GAE) y el \
      Grupo Empresarial PALCO. Se exceptúa de la aplicación de estos tributos a la actividad \
      hotelera." }

/-- Ley 126/2018, the budget law for 2019, article 88: 25 per cent on catering by the companies of
the commerce and catering groups. -/
def gastronomy2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-88"
    version := "2019-01-01", language := "es"
    quote := "Las empresas subordinadas a los grupos empresariales de comercio y gastronomía \
      aplican un tipo impositivo del veinticinco por ciento (25 %) para el pago del Impuesto \
      sobre los servicios gastronómicos." }

/-- Ley 126/2018, the budget law for 2019, article 96: 2 per cent on wholesale. -/
def bulk2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-96"
    version := "2019-01-01", language := "es"
    quote := "Aplicar con un tipo impositivo general del dos por ciento (2 %) el Impuesto sobre \
      las ventas por la comercialización de bienes de forma mayorista, a las empresas y \
      sociedades mercantiles cubanas que realizan comercio mayorista de bienes con destino \
      inmediato al consumo final de las mercancías. Se faculta al Ministro de Finanzas y Precios \
      para reglamentar y disponer el pago de este tributo." }

/-- Ley 126/2018, the budget law for 2019, article 98: 10 per cent for cooperatives outside
agriculture. -/
def coop2019 : Cite :=
  { source := "CU", provision := "goc-2019-01-ex1/articulo-98"
    version := "2019-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2019 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 130/2019, the budget law for 2020, article 88: retail and services in Cuban pesos are taxed.
-/
def sold2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-88"
    version := "2020-01-01", language := "es"
    quote := "Gravar con los Impuestos sobre las ventas y los servicios la comercialización \
      minorista de bienes y la prestación de servicios en pesos cubanos." }

/-- Ley 130/2019, the budget law for 2020, article 88: the minister regulates the rates. -/
def minister2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-88"
    version := "2020-01-01", language := "es"
    quote := "Facultar al Ministro de Finanzas y Precios para reglamentar los tipos impositivos \
      de estos tributos y disponer las adecuaciones que se requieran para su gestión y control." }

/-- Ley 130/2019, the budget law for 2020, article 90: 10 per cent on retail and on services to the
population in convertible pesos, for the companies of four bodies. -/
def group2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-90"
    version := "2020-01-01", language := "es"
    quote := "Aplicar con un tipo impositivo general del diez por ciento (10%), de conformidad \
      con lo establecido en los artículos 139 y 151 de la Ley 113 “Del Sistema Tributario”, los \
      impuestos sobre las ventas minoristas y servicios a la población que realicen en pesos \
      convertibles las empresas pertenecientes o atendidas por el Ministerio de Turismo, la \
      Oficina del Historiador de La Habana, el Grupo de Administración Empresarial y el Grupo \
      Empresarial PALCO; se exceptúa de la aplicación de estos tributos a la actividad hotelera." }

/-- Ley 130/2019, the budget law for 2020, article 89: 25 per cent on catering by the companies of
the commerce and catering groups. -/
def gastronomy2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-89"
    version := "2020-01-01", language := "es"
    quote := "Las empresas subordinadas a los grupos empresariales de comercio y gastronomía \
      aplican un tipo impositivo del veinticinco por ciento (25%) para el pago del Impuesto sobre \
      los servicios gastronómicos." }

/-- Ley 130/2019, the budget law for 2020, article 97: 2 per cent on wholesale. -/
def bulk2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-97"
    version := "2020-01-01", language := "es"
    quote := "Aplicar con un tipo impositivo general del dos por ciento (2%) el Impuesto sobre \
      las ventas por la comercialización de bienes de forma mayorista, a las empresas y \
      sociedades mercantiles cubanas que realizan comercio mayorista de bienes con destino \
      inmediato al consumo final de las mercancías; se faculta al Ministro de Finanzas y Precios \
      para reglamentar y disponer el pago de este tributo." }

/-- Ley 130/2019, the budget law for 2020, article 99: 10 per cent for cooperatives outside
agriculture. -/
def coop2020 : Cite :=
  { source := "CU", provision := "goc-2020-15-ex4/articulo-99"
    version := "2020-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2020 los impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10%), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 137/2020, the budget law for 2021, article 78: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-78"
    version := "2021-01-01", language := "es"
    quote := "Gravar en el año 2021 con los Impuestos sobre las ventas y los servicios a las \
      personas jurídicas, por la comercialización minorista de bienes y la prestación de \
      servicios a la población, aplicando un tipo impositivo del diez por ciento (10 %), salvo \
      las excepciones establecidas en la legislación vigente y en correspondencia con lo que a \
      tales efectos disponga el Ministro de Finanzas y Precios." }

/-- Ley 137/2020, the budget law for 2021, article 79: 10 per cent for cooperatives outside
agriculture. -/
def total2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-79"
    version := "2021-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2021 los Impuestos sobre las \
      ventas y los servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 137/2020, the budget law for 2021, article 80: 10 per cent for natural persons. -/
def person2021 : Cite :=
  { source := "CU", provision := "goc-2021-09-ex2/articulo-80"
    version := "2021-01-01", language := "es"
    quote := "Las personas naturales gravadas con los Impuestos sobre las ventas y los servicios, \
      aplican durante el año 2021 un tipo impositivo del diez por ciento (10 %) para su pago." }

/-- Ley 144/2021, the budget law for 2022, article 78: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-78"
    version := "2022-01-01", language := "es"
    quote := "Gravar en el año 2022 con los impuestos sobre las Ventas y los Servicios a las \
      personas jurídicas, incluidas las micro, pequeñas y medianas empresas, por la \
      comercialización minorista de bienes y la prestación de servicios a la población, aplicando \
      un tipo impositivo del diez por ciento (10 %), salvo las excepciones establecidas en la \
      legislación vigente y en correspondencia con lo que a tales efectos disponga el Ministro de \
      Finanzas y Precios." }

/-- Ley 144/2021, the budget law for 2022, article 79: 10 per cent for cooperatives outside
agriculture. -/
def total2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias pagan en el año 2022 los impuestos sobre las \
      Ventas y los Servicios, con un tipo impositivo del diez por ciento (10 %), salvo las \
      excepciones que disponga el Ministro de Finanzas y Precios, en correspondencia con la \
      política aprobada para esta forma de gestión no estatal." }

/-- Ley 144/2021, the budget law for 2022, article 80: 10 per cent for natural persons. -/
def person2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-80"
    version := "2022-01-01", language := "es"
    quote := "Las personas naturales gravadas con los impuestos sobre las Ventas y los Servicios, \
      aplican durante el año 2022 un tipo impositivo del diez por ciento (10 %) para su pago." }

/-- Ley 157/2022, the budget law for 2023, article 76: 10 per cent on legal persons, for retail
goods and for services to the population. -/
def general2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-76"
    version := "2023-01-01", language := "es"
    quote := "Gravar en el año 2023 con los impuestos sobre las Ventas y sobre los Servicios a \
      las personas jurídicas, por la comercialización minorista de bienes y la prestación de \
      servicios a la población, aplicando un tipo impositivo del diez por ciento (10 %), salvo \
      las excepciones establecidas en la legislación vigente y en correspondencia con lo que a \
      tales efectos disponga el Ministro de Finanzas y Precios." }

/-- Ley 157/2022, the budget law for 2023, article 77: 10 per cent on all the sales of cooperatives
and small companies. -/
def total2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-77"
    version := "2023-01-01", language := "es"
    quote := "Las cooperativas no agropecuarias y las micro, pequeñas y medianas empresas pagan \
      en el año 2023 los impuestos sobre las Ventas y los Servicios, con un tipo impositivo del \
      diez por ciento (10 %), por el total de sus ventas y servicios." }

/-- Ley 157/2022, the budget law for 2023, article 78: 10 per cent for natural persons. -/
def person2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-78"
    version := "2023-01-01", language := "es"
    quote := "Las personas naturales gravadas con los impuestos sobre las Ventas y los Servicios, \
      aplican durante el año 2023 un tipo impositivo del diez por ciento (10 %), para su pago." }

/-- Ley 144/2021, the budget law for 2022, article 81: 10 per cent for associations, on what they
sell to the population. -/
def associative2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-81"
    version := "2022-01-01", language := "es"
    quote := "Aplicar los impuestos sobre las Ventas y los Servicios que se comercialicen y \
      presten a la población, aplicando un tipo impositivo del diez por ciento (10 %), a las \
      asociaciones, fundaciones y otras formas asociativas, en correspondencia con lo que a tales \
      efectos disponga el Ministro de Finanzas y Precios." }

/-- Ley 157/2022, the budget law for 2023, article 79: 10 per cent for associations, on what they
sell to the population. -/
def associative2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-79"
    version := "2023-01-01", language := "es"
    quote := "Aplicar los impuestos sobre las Ventas y los Servicios que se comercialicen y \
      presten a la población, con un tipo impositivo del diez por ciento (10 %), a las \
      asociaciones, fundaciones y otras formas asociativas, en correspondencia con lo que a tales \
      efectos disponga el Ministro de Finanzas y Precios." }

/-- Ley 144/2021, the budget law for 2022, article 82: sales through digital channels are taxed. -/
def digital2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-82"
    version := "2022-01-01", language := "es"
    quote := "Gravar en el transcurso del año 2022 con los impuestos sobre las Ventas y los \
      Servicios, las ventas realizadas mediante canales y plataformas digitales, incluyendo los \
      que se realizan en moneda libremente convertible." }

/-- Ley 144/2021, the budget law for 2022, article 82: the minister sets the rate for them, up to 10
per cent. -/
def digitalRate2022 : Cite :=
  { source := "CU", provision := "goc-2022-14-ex1/articulo-82"
    version := "2022-01-01", language := "es"
    quote := "Se faculta al Ministro de Finanzas y Precios para regular la aplicación de este \
      tributo y el tipo impositivo para su cálculo y pago, hasta el límite del diez por ciento \
      (10 %), definido con carácter general en esta ley." }

/-- Ley 157/2022, the budget law for 2023, article 80: sales through digital channels are taxed. -/
def digital2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-80"
    version := "2023-01-01", language := "es"
    quote := "Gravar en el transcurso del año 2023 con los impuestos sobre las Ventas y los \
      Servicios, las ventas realizadas mediante canales y plataformas digitales, de conformidad \
      con lo que a tales efectos se disponga para la comercialización por canales electrónicos." }

/-- Ley 157/2022, the budget law for 2023, article 80: the minister sets the rate for them, up to 10
per cent. -/
def digitalRate2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-80"
    version := "2023-01-01", language := "es"
    quote := "Se faculta al Ministro de Finanzas y Precios para regular la aplicación de este \
      tributo y el tipo impositivo para su cálculo y pago, hasta el límite del diez por ciento \
      (10 %), definido con carácter general en esta ley." }

/-- Ley 157/2022, the budget law for 2023, article 65: the self-employed under the simplified regime
pass to the general one. -/
def regime2023 : Cite :=
  { source := "CU", provision := "goc-2022-1172-ex88/articulo-65"
    version := "2023-01-01", language := "es"
    quote := "Los trabajadores por cuenta propia acogidos al Régimen Simplificado de Tributación, \
      comienzan a aportar los tributos de conformidad con lo establecido para el Régimen General, \
      a partir de los ingresos que obtengan en el 2023, y liquidan el Impuesto sobre los Ingresos \
      Personales mediante la Declaración Jurada que presentan en el año 2024, todo ello de \
      conformidad con lo establecido en la Ley 113 “Del Sistema Tributario” y lo que a tales \
      efectos se emita por el Ministro de Finanzas y Precios." }

/-- Ley 113/2012, article 133, until 2020: the tax on sales reaches wholesale and retail. -/
def scope2013 : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-133"
    version := "2013-01-01", language := "es"
    quote := "Se aplica a los bienes que se comercialicen en la red mayorista y minorista, sin \
      perjuicio de la moneda en que se opere, en los términos y condiciones que en esta Ley y \
      demás disposiciones complementarias se establezcan." }

/-- Ley 113/2012, first transitional provision: the taxes on retail in convertible pesos and on
wholesale apply gradually over five years. -/
def stages : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/disposicion-transitoria-primera"
    version := "2013-01-01", language := "es"
    quote := "Los impuestos sobre las Ventas, sobre los Servicios y Especial a Productos y \
      Servicios, que se establecen en la presente Ley, en lo concerniente a la comercialización \
      de bienes por entidades en la red de comercio minorista en pesos convertibles (CUC), y en \
      la comercialización mayorista de bienes, tendrá una aplicación gradual en los cinco (5) \
      años posteriores a la fecha de entrada en vigor de esta Ley." }

/-- Ley 113/2012, article 375: the budget law of the year regulates the tax on sales of farm
products. -/
def farmLaw : Cite :=
  { source := "CU", provision := "go-2012-o53-ley-113/articulo-375"
    version := "2013-01-01", language := "es"
    quote := "La reglamentación de los tipos impositivos y los sujetos obligados al pago de los \
      impuestos sobre las Ventas por la comercialización de productos agropecuarios, se realiza \
      a través de la Ley del Presupuesto del Estado del año que corresponda." }

/-- Ley 114/2012, the budget law for 2013, article 58 a): the earlier rules kept in force, those on
farm products among them. -/
def farmKept2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/articulo-58"
    version := "2013-01-01", language := "es"
    quote := "de los productos que se comercializan en la red minorista estatal en pesos cubanos \
      (CUP), incluyendo la comercialización de productos agropecuarios" }

/-- Resolución 41/1997, item Cuarto a): 25 per cent on industrial goods that are not food, sold at
free prices. -/
def freeGoods : Cite :=
  { source := "CU", provision := "go-1997-o33-resolucion-41/cuarto"
    version := "1997-10-01", language := "es"
    quote := "Veinte y cinco por ciento (25 %), en los casos de ventas liberadas de productos \
      industriales no alimenticios." }

/-- Resolución 41/1997, item Cuarto b): 20 per cent on food sold at free prices. -/
def freeFood : Cite :=
  { source := "CU", provision := "go-1997-o33-resolucion-41/cuarto"
    version := "1997-10-01", language := "es"
    quote := "Veinte por ciento (20 %), en los casos de ventas liberadas de productos \
      alimenticios en su estado natural o elaborados." }

/-- Resolución 41/1997, item Segundo: the sales that it taxes. -/
def freeSales : Cite :=
  { source := "CU", provision := "go-1997-o33-resolucion-41/segundo"
    version := "1997-10-01", language := "es"
    quote := "El hecho imponible del impuesto a que se contrae la presente Resolución, está \
      constituido por las ventas liberadas, en pesos cubanos, que realicen los sujetos de éste \
      en la red de comercio minorista, así como a otras entidades, siempre que en todos los \
      casos los bienes estén destinados al uso y consumo final." }

/-- Resolución 345/2015, item Primero: in 2015 the tax on wholesale is for legal persons whose
wholesale goes at once to final consumption. -/
def bulkScope2015 : Cite :=
  { source := "CU", provision := "go-2015-o34-resolucion-345/primero"
    version := "2015-08-06", language := "es"
    quote := "El Impuesto sobre las Ventas por la comercialización de bienes de forma mayorista \
      durante el año 2015 se aplica, de conformidad con lo establecido en los artículos 132 al \
      137 de la Ley No. 113 “Del Sistema Tributario”, a las personas jurídicas, que realizan \
      comercio mayorista de bienes con destino inmediato al consumo final de las mercancías." }

/-- Resolución 345/2015, item Primero, second paragraph: in 2015 the others do not pay it. -/
def bulkFree2015 : Cite :=
  { source := "CU", provision := "go-2015-o34-resolucion-345/primero"
    version := "2015-08-06", language := "es"
    quote := "Se exonera del pago de este Impuesto durante el año 2015, a las personas jurídicas \
      que no realicen la comercialización mayorista con destino inmediato al consumo final de \
      las mercancías." }

/-- Resolución 345/2015, item Cuarto: in the rules on wholesale, cooperatives outside agriculture
have the 10 per cent of the budget law. -/
def coopBulk2015 : Cite :=
  { source := "CU", provision := "go-2015-o34-resolucion-345/cuarto"
    version := "2015-08-06", language := "es"
    quote := "Las cooperativas no agropecuarias aplican el Impuesto sobre las Ventas de \
      conformidad con lo establecido en el artículo 81 de la Ley No. 119, con un tipo impositivo \
      del diez por ciento (10 %)." }

/-- Resolución 345/2015, item Décimo: it applies to operations from 1 January 2015. -/
def since2015 : Cite :=
  { source := "CU", provision := "go-2015-o34-resolucion-345/decimo"
    version := "2015-08-06", language := "es"
    quote := "La presente Resolución se aplica con carácter general a las operaciones realizadas \
      a partir del 1ro. de enero de 2015." }

/-- Resolución 434/2017, item Primero: 35 per cent on what state suppliers sell to self-employed
caterers. -/
def caterer35 : Cite :=
  { source := "CU", provision := "goc-2017-516-o24/primero"
    version := "2017-07-10", language := "es"
    quote := "Los proveedores estatales de bienes destinados al uso y consumo de los \
      trabajadores por cuenta propia autorizados a ejercer la actividad de servicios \
      gastronómicos, para el cálculo del Impuesto sobre las Ventas, aplican un tipo impositivo \
      del treinta y cinco por ciento (35 %) por las ventas a estas formas de gestión no \
      estatal." }

/-- Resolución 434/2017, item Segundo: 50 per cent on what the provincial food company sells to
them. -/
def caterer50 : Cite :=
  { source := "CU", provision := "goc-2017-516-o24/segundo"
    version := "2017-07-10", language := "es"
    quote := "Las ventas de bienes que realice la Empresa Provincial de la Industria Alimentaria \
      a los trabajadores por cuenta propia autorizados a ejercer la actividad de servicios \
      gastronómicos, están gravadas con el Impuesto sobre las Ventas del cincuenta por ciento \
      (50 %) por la comercialización con estas formas de gestión no estatal." }

/-- Resolución 434/2017, item Sexto: its first day, and the operations from 1 January 2017. -/
def catererSince : Cite :=
  { source := "CU", provision := "goc-2017-516-o24/sexto"
    version := "2017-07-10", language := "es"
    quote := "La presente Resolución entra en vigor a los siete (7) días hábiles posteriores a \
      la fecha de su firma y se aplica a las operaciones realizadas a partir del 1ro. de enero \
      de 2017, para los proveedores estatales de bienes destinados al uso y consumo de los \
      trabajadores por cuenta propia autorizados a ejercer la actividad de servicios \
      gastronómicos." }

/-- Resolución 434/2017, item Quinto: the rules on the same sales before it. -/
def catererEarlier : Cite :=
  { source := "CU", provision := "goc-2017-516-o24/quinto"
    version := "2017-07-10", language := "es"
    quote := "Derogar la Resolución No. 159, de 25 de marzo de 2014, y dejar sin aplicación el \
      último párrafo del Anexo No. 4, de la Resolución No. 20, de 12 de enero de 2016, tal y \
      como quedó modificada mediante la Resolución No. 135, de 30 de marzo de 2016, todas \
      dictadas por quien resuelve." }

/-- Resolución 124/2016, item Trigésimo Tercero: the resolution on cooperatives outside agriculture
before it. -/
def coopEarlier : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/trigesimotercero"
    version := "2016-05-02", language := "es"
    quote := "Derogar la Resolución No. 427, de 4 de diciembre de 2012, dictada por quien \
      resuelve." }

/-- Resolución 3/2021: it repeals Resolución 41/1997 and two more, on 15 January 2021. -/
def freeEnd : Cite :=
  { source := "CU", provision := "goc-2021-74-ex4/unico"
    version := "2021-01-15", language := "es"
    quote := "Derogar las resoluciones 41, 442 y 237, dictadas por la Ministra de Finanzas y \
      Precios, de 21 de agosto de 1997, de 24 de octubre de 2013 y de 20 de abril de 2017, \
      respectivamente." }

/-- Resolución 124/2016, item Decimoséptimo: state sellers to catering cooperatives pay the tax as
the ministry provides. -/
def coopSeller2016 : Cite :=
  { source := "CU", provision := "goc-2016-408-ex12/decimoseptimo"
    version := "2016-05-02", language := "es"
    quote := "Se exceptúan de lo dispuesto en el Apartado anterior los vendedores estatales de \
      insumos, materias primas, medios de trabajo, partes, piezas y equipos de trabajo o \
      tecnológicos a las cooperativas no agropecuarias de servicios gastronómicos, los que \
      aportan el Impuesto sobre las Ventas, de conformidad con lo que a tales efectos disponga \
      este Ministerio." }

/-- Resolución 361/2019, item Sexto: the same. -/
def coopSeller2019 : Cite :=
  { source := "CU", provision := "goc-2019-748-o63/sexto"
    version := "2019-10-29", language := "es"
    quote := "Se exceptúan de lo dispuesto en el párrafo anterior las entidades estatales que \
      venden a las cooperativas no agropecuarias de servicios gastronómicos; dichas entidades \
      aportan el Impuesto sobre las Ventas, de conformidad con lo dispuesto por este \
      Ministerio." }

/-- Resolución 86/2018, item Primero: 5 per cent on the retail of farm products in Artemisa and
Mayabeque. -/
def west5 : Cite :=
  { source := "CU", provision := "goc-2018-625-o32/primero"
    version := "2018-10-03", language := "es"
    quote := "Aplicar el Impuesto sobre las Ventas a las formas de comercialización minorista de \
      productos agropecuarios en las provincias de Artemisa y de Mayabeque con un tipo \
      impositivo del cinco por ciento, con excepción de las cooperativas no agropecuarias y los \
      trabajadores por cuenta propia que pagan este tributo de conformidad con lo dispuesto en \
      la legislación tributaria para estos contribuyentes." }

/-- Resolución 86/2018, item Cuarto: the same rate for who sells in the farm markets. -/
def west5Market : Cite :=
  { source := "CU", provision := "goc-2018-625-o32/cuarto"
    version := "2018-10-03", language := "es"
    quote := "calculado al aplicar un tipo impositivo del cinco por ciento (5 %) sobre el total \
      de las ventas realizadas cada día" }

/-- Resolución 86/2018, item Segundo: 70 per cent on some goods of the Acopio companies. -/
def acopio70 : Cite :=
  { source := "CU", provision := "goc-2018-625-o32/segundo"
    version := "2018-10-03", language := "es"
    quote := "La comercialización minorista de estos está gravada con un tipo impositivo del \
      setenta por ciento (70 %) a los adquiridos de forma mayoristas a las empresas de los \
      grupos empresariales Comercializador de Alimentos y Comercializador de Productos \
      Industriales, por las entidades de la Unión de Empresas Combinado Avícola Nacional, así \
      como las producciones de las industrias nacionales y locales." }

/-- Resolución 86/2018, item Segundo: the companies to which that rate applies. -/
def acopioSeller : Cite :=
  { source := "CU", provision := "goc-2018-625-o32/segundo"
    version := "2018-10-03", language := "es"
    quote := "Las empresas subordinadas a la Unión Nacional de Acopio, sin perjuicio de lo que \
      por la presente Resolución se dispone, aplican para el pago del Impuesto sobre las Ventas \
      lo regulado por este ministerio para determinadas nomenclaturas de productos, con carácter \
      específico." }

/-- Resolución 21/2021, item Primero: 10 per cent on the retail of farm products. -/
def farm2021 : Cite :=
  { source := "CU", provision := "goc-2021-195-o19/primero"
    version := "2021-02-19", language := "es"
    quote := "Aplicar el Impuesto sobre las Ventas minoristas con un tipo impositivo del diez \
      por ciento (10%) a las personas naturales y jurídicas que comercialicen productos \
      agropecuarios de forma minorista en mercados agropecuarios" }

/-- Resolución 16/2022, item Primero: 10 per cent on the retail of farm products. -/
def farm2022 : Cite :=
  { source := "CU", provision := "goc-2022-123-o13/primero"
    version := "2022-02-07", language := "es"
    quote := "Aplicar el Impuesto sobre las ventas minoristas con un tipo impositivo del diez \
      por ciento (10 %) a las personas naturales y jurídicas que comercialicen productos \
      agropecuarios de forma minorista en mercados agropecuarios" }

/-- Resolución 305/2023, item Primero: 10 per cent on the retail of farm products. -/
def farm2024 : Cite :=
  { source := "CU", provision := "goc-2024-14-o5/primero"
    version := "2024-01-16", language := "es"
    quote := "Aplicar el Impuesto sobre las Ventas minoristas con un tipo impositivo del diez \
      por ciento (10 %) a las personas naturales y jurídicas que comercialicen productos \
      agropecuarios de forma minorista en mercados agropecuarios" }

/-- Resolución 18/2025, item Primero: 10 per cent on the retail of farm products. -/
def farm2025 : Cite :=
  { source := "CU", provision := "goc-2025-31-o8/primero"
    version := "2025-02-05", language := "es"
    quote := "Aplicar el Impuesto sobre las Ventas minoristas con un tipo impositivo del diez \
      por ciento (10 %) a las personas naturales y jurídicas que comercialicen productos \
      agropecuarios de forma minorista en mercados agropecuarios" }

/-- Resolución 348/2025, item Primero: 10 per cent on the retail of farm products. -/
def farm2026 : Cite :=
  { source := "CU", provision := "goc-2025-596-o99/primero"
    version := "2026-01-01", language := "es"
    quote := "Aplicar el Impuesto sobre las Ventas minoristas con un tipo impositivo del diez \
      por ciento (10 %) a las personas naturales y jurídicas que comercialicen productos \
      agropecuarios de forma minorista en mercados agropecuarios" }

/-- Resolución 16/2022, its only final provision: it takes effect for the operations of 2022. -/
def farmSince2022 : Cite :=
  { source := "CU", provision := "goc-2022-123-o13/disposicion-final-unica"
    version := "2022-02-07", language := "es"
    quote := "La presente Resolución entra en vigor a los cinco días posteriores a la fecha de \
      su firma y surte efecto para las operaciones realizadas en el año fiscal 2022." }

/-- Resolución 18/2025, its only final provision: it applies to operations from 1 January 2025. -/
def farmSince2025 : Cite :=
  { source := "CU", provision := "goc-2025-31-o8/disposicion-final-unica"
    version := "2025-02-05", language := "es"
    quote := "se aplica a las operaciones realizadas a partir del 1 de enero de 2025" }

/-- Ley 77/1995, article 38: the taxes that joint ventures and the parties to contracts of
international economic association pay. -/
def ventureTaxes : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-38"
    version := "1995-09-06", language := "es"
    quote := "Las empresas mixtas, los inversionistas extranjeros y los inversionistas \
      nacionales partes en contratos de asociación económica internacional, están sujetos al \
      pago de las obligaciones fiscales siguientes:" }

/-- Ley 77/1995, article 9: they pay the taxes of its special regime until their authorised term
ends. -/
def ventureTerm : Cite :=
  { source := "CU", provision := "go-1995-ex3-ley-77/articulo-9"
    version := "1995-09-06", language := "es"
    quote := "Las empresas mixtas y las partes en los contratos de asociación económica \
      internacional, pagan los impuestos que figuran en el régimen especial que dispone esta \
      Ley, hasta el vencimiento del término por el que fueron autorizadas." }

/-- Ley 118/2014, first transitional provision: the benefits of the earlier laws go on. -/
def ventureKeep : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-transitoria-primera"
    version := "2014-06-28", language := "es"
    quote := "Los beneficios concedidos al amparo del Decreto-Ley No. 50 “Sobre asociación \
      económica entre entidades cubanas y extranjeras”, de 15 de febrero de 1982 y de la Ley No. \
      77 “Ley de la Inversión Extranjera”, de 5 de septiembre de 1995, se mantienen durante todo \
      el plazo de vigencia de la asociación económica internacional o de la empresa de capital \
      totalmente extranjero." }

/-- Ley 118/2014, first transitional provision: it applies from then on to those that exist. -/
def ventureNext : Cite :=
  { source := "CU", provision := "go-2014-ex20-ley-118/disposicion-transitoria-primera"
    version := "2014-06-28", language := "es"
    quote := "Esta Ley es de aplicación en lo sucesivo a las asociaciones económicas \
      internacionales, a las empresas de capital totalmente extranjero existentes y a las que \
      están en operaciones a la fecha de su entrada en vigor." }

/-- Ley 114/2012, the budget law for 2013, second special provision: the special regime of Ley
77/1995 is ratified. -/
def ventureRegime2013 : Cite :=
  { source := "CU", provision := "go-2012-ex56-ley-114/disposicion-especial-segunda"
    version := "2013-01-01", language := "es"
    quote := "Se ratifica el Régimen Especial Tributario previsto en la Ley No. 77 “De la \
      Inversión Extranjera”, de fecha 5 de septiembre de 1995." }

/-- Ley 117/2013, the budget law for 2014, second special provision: the special regimes of foreign
investment apply. -/
def ventureRegime2014 : Cite :=
  { source := "CU", provision := "go-2014-ex5-ley-117/disposicion-especial-segunda"
    version := "2014-01-01", language := "es"
    quote := "Para la inversión extranjera y los negocios que se desarrollen en la Zona Especial \
      de Desarrollo del Mariel se aplican los regímenes especiales de tributación previstos en \
      la legislación vigente a tales efectos." }

/-- Resolución 350/2021, item Segundo b): the tax on sales or services of micro, small and medium
companies. -/
def smallTen : Cite :=
  { source := "CU", provision := "goc-2021-793-o94/segundo"
    version := "2021-09-18", language := "es"
    quote := "Impuesto sobre las ventas minoristas o los servicios a la población, aplicando un \
      tipo impositivo del 10 %, sobre el total de los ingresos mensuales obtenidos por el \
      desarrollo de su actividad." }

/-- Whether the sale is of goods, of any kind. -/
def wares : Local → Bool := fun l => !(l.supply == .service || l.supply == .catering)

/-- Whether the seller is a legal person of the State. -/
def state : Local → Bool := fun l =>
  l.seller == .company || l.seller == .tourism || l.seller == .attended || l.seller == .commerce

/-- Whether the sale is of farm products, retail and in Cuban pesos, by a seller that is no
cooperative outside agriculture and pays no single quota. -/
def farmed : Local → Bool := fun l =>
  (l.supply == .farm || l.supply == .farmWest) && l.money == .pesos && !l.wholesale &&
    !(l.seller == .cooperative) && !l.simplified

/-- The rules of the minister on the rates, until 2020. -/
def ministerial : Blocker :=
  .gap "the rules of the Ministro de Finanzas y Precios on the rates of the taxes on sales and \
    on services, for each day from 1 January 2013 to 31 December 2020, which the text mirror \
    does not hold: those that the budget law of each year, from Ley 114/2012 to Ley 130/2019, \
    has the minister make for retail in Cuban pesos, and from 2017 for services in Cuban pesos. \
    Six are known, Resoluciones 17/2015 for 2015, 104/2016 for 2016, 10/2017, of 11 January \
    2017, for 2017, 19/2018, of 24 January 2018, for 2018, 35/2019 for 2019 and 31/2020, of 13 \
    January 2020, for 2020. For 2013 and 2014 none was found. Nor does the mirror hold \
    Resoluciones 442 of 24 October 2013 and 237 of 20 April 2017, which Resolución 3/2021 \
    repeals together with Resolución 41/1997, or the other earlier rules that each of those laws \
    keeps in force"

/-- Until 2020, whether the rates of Resolución 41/1997 still govern the sale. -/
def freePrices : Blocker :=
  .human freeSales "ventas liberadas, en pesos cubanos"
    "For goods, Resolución 41/1997 gives 25 per cent for industrial products that are not food \
    and 20 per cent for food, where legal persons sell them at free prices. It stands until 14 \
    January 2021, and the law of each year keeps earlier rules in force, from 2014 for products \
    whose tax was not regulated under Ley 113/2012. Either those rates govern the sale, or a \
    rule made under that law has taken their place for the product."

/-- In 2013, whether any of the rates that the minister sets is a standard one. -/
def oneRate2013 : Blocker :=
  .human minister2013 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2014, whether any of the rates that the minister sets is a standard one. -/
def oneRate2014 : Blocker :=
  .human minister2014 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2015, whether any of the rates that the minister sets is a standard one. -/
def oneRate2015 : Blocker :=
  .human minister2015 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2016, whether any of the rates that the minister sets is a standard one. -/
def oneRate2016 : Blocker :=
  .human minister2016 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2017, whether any of the rates that the minister sets is a standard one. -/
def oneRate2017 : Blocker :=
  .human minister2017 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2018, whether any of the rates that the minister sets is a standard one. -/
def oneRate2018 : Blocker :=
  .human minister2018 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2019, whether any of the rates that the minister sets is a standard one. -/
def oneRate2019 : Blocker :=
  .human minister2019 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- In 2020, whether any of the rates that the minister sets is a standard one. -/
def oneRate2020 : Blocker :=
  .human minister2020 "los tipos impositivos"
    "The law lets the minister set rates, in the plural, and the earlier rule of the minister \
    that is held gives each kind of goods its own. Where the rates differ by goods or by seller, \
    no text held says which is the standard one, or that one is."

/-- Whether the minister set another rate than that of Ley 113/2012 for sales in Cuban pesos. -/
def overTen : Blocker :=
  .gap "the rules, if any, by which the Ministro de Finanzas y Precios set for sales in Cuban \
    pesos another rate than the 10 per cent of articles 138, 149 and 151 of Ley 113/2012, which \
    the text mirror does not hold: for goods sold retail, for each day from 1 January 2015 to 31 \
    December 2020, and for services, for each day from 1 January 2017 to 31 December 2020. The \
    budget laws of those years let the minister regulate the rates, and none of the resolutions \
    known to do so is held: Resoluciones 17/2015 for 2015, 104/2016 for 2016, 10/2017, of 11 \
    January 2017, for 2017, 19/2018, of 24 January 2018, for 2018, 35/2019 for 2019 and 31/2020, \
    of 13 January 2020, for 2020"

/-- Until 27 June 2014, whether joint ventures and the parties to contracts of association pay these
taxes. -/
def ventureList : Blocker :=
  .human ventureTaxes "están sujetos al pago de las obligaciones fiscales siguientes"
    "Article 9 of Ley 77/1995 has these sellers pay the taxes of its special regime, and article \
    38 lists them. Neither the tax on sales nor that on services is among them. The budget law \
    of the year keeps their special regime. Either the list is closed and they pay neither tax, \
    or Ley 113/2012, which is later and charges sales and services in general, reaches them as \
    it does other companies."

/-- From 28 June 2014, whether the special regime of Ley 77/1995 goes on for these sellers. -/
def ventureAfter : Blocker :=
  .human ventureKeep "Los beneficios concedidos al amparo"
    "Article 9 of Ley 77/1995 had these sellers pay the taxes of its special regime until their \
    authorised term ends, and its list names neither the tax on sales nor that on services. Ley \
    118/2014, which replaces that law, applies to them from then on and keeps the benefits \
    already granted. Either that regime is such a benefit and they pay neither tax, or the tax \
    law now reaches them, with the reductions of articles 37 and 38 of Ley 118/2014 where they \
    apply."

/-- The rules on farm products until Resolución 21/2021. -/
def farmRules : Blocker :=
  .gap "Resoluciones 22 of 28 September 1994, 244 of 21 May 2002 and 166 of 15 June 2006 of the \
    Ministerio de Finanzas y Precios, which Resolución 21/2021, on the tax on sales of farm \
    products, repeals and the text mirror does not hold, and any other rule of that ministry on \
    the rate for farm products, for each day from 1 January 2013 to 18 February 2021"

/-- Whether a natural person who sells farm products is self-employed. -/
def farmSeller : Blocker :=
  .fact "whether the natural person who sells the farm products is a self-employed worker, whom \
    item Primero of Resolución 86/2018 leaves out of its 5 per cent"

/-- From 1 January to 18 February 2021, farm products and the rate of the budget law. -/
def exceptFarm : Blocker :=
  .human general2021 "salvo las excepciones establecidas en la legislación vigente"
    "The budget law gives legal persons 10 per cent on retail, save for the exceptions in the \
    legislation in force, and the earlier rules on farm products stood until 18 February 2021. \
    Either their rates were such exceptions, or the 10 per cent took their place."

/-- From 1 January to 18 February 2021, the rates of Resolución 86/2018 and the rate of the budget
law. -/
def exceptWest : Blocker :=
  .human general2021 "salvo las excepciones establecidas en la legislación vigente"
    "The budget law gives legal persons 10 per cent on retail, save for the exceptions in the \
    legislation in force, and Resolución 86/2018 stood until 18 February 2021, with 5 per cent \
    for farm products in the two provinces and 70 per cent for the goods of the Acopio companies \
    that it names. Either its rates were such exceptions, or the 10 per cent took their place."

/-- From 1 to 14 January 2021, goods sold at free prices and the rate of the budget law. -/
def exceptFree : Blocker :=
  .human general2021 "salvo las excepciones establecidas en la legislación vigente"
    "The budget law gives legal persons 10 per cent on retail, save for the exceptions in the \
    legislation in force, and Resolución 41/1997 stood until 14 January 2021, with 25 per cent \
    for industrial goods that are not food and 20 per cent for food, where legal persons sell \
    them at free prices in Cuban pesos. Either its rates were such exceptions, or the 10 per \
    cent took their place."

/-- On the same days, the resolutions that ended with it. -/
def endedRules : Blocker :=
  .gap "Resoluciones 442 of 24 October 2013 and 237 of 20 April 2017 of the Ministerio de Finanzas \
    y Precios, which Resolución 3/2021 repeals on 15 January 2021 together with Resolución \
    41/1997, and which the text mirror does not hold: whether they set, for days from 1 to 14 \
    January 2021, a rate for goods that legal persons sell retail in Cuban pesos, and which"

/-- From 25 March 2014 to 9 July 2017, the rules on sales to self-employed caterers before
Resolución 434/2017. -/
def catererRules : Blocker :=
  .gap "Resolución 159 of 25 March 2014 of the Ministerio de Finanzas y Precios, from that day, \
    and the last paragraph of Anexo 4 of its Resolución 20 of 12 January 2016, from that day, as \
    Resolución 135 of 30 March 2016 changed it, which item Quinto of Resolución 434/2017 repeals \
    or leaves without application and the text mirror does not hold: whether they set the rate of \
    the tax on sales for what state suppliers, the Empresa Provincial de la Industria \
    Alimentaria among them, sell to self-employed workers who provide catering, and which"

/-- Until 1 May 2016, what state entities pay on their sales to catering cooperatives. -/
def coopSupplierBefore : Blocker :=
  .gap "Resolución 427 of 4 December 2012 of the Ministerio de Finanzas y Precios, which item \
    Trigésimo Tercero of Resolución 124/2016, on cooperatives outside agriculture, repeals, and \
    any rule of that ministry that it refers to, for each day from 1 January 2013 to 1 May 2016, \
    which the text mirror does not hold: whether they set the rate of the tax on sales for what \
    state entities sell to the cooperatives that provide catering, and which"

/-- From 1 January to 9 July 2017, the sales of the provincial food company to self-employed
caterers. -/
def foodBefore : Blocker :=
  .human catererSince "para los proveedores estatales de bienes"
    "Resolución 434/2017 is in force from 10 July 2017 and applies to the operations of state \
    suppliers from 1 January 2017. It gives those suppliers 35 per cent in item Primero and this \
    company 50 per cent in item Segundo. Either the company is one of the suppliers of the \
    clause, with 50 or with 35 per cent from 1 January, or its rate starts on 10 July and the \
    earlier rules, which are not held, govern until then."

/-- What the ministry provides on the sales of state entities to catering cooperatives. -/
def coopSupplier : Blocker :=
  .gap "the rule of the Ministerio de Finanzas y Precios on the rate that state entities pay for \
    what they sell to cooperatives outside agriculture that provide catering, for each day from \
    2 May 2016 to 17 September 2021, to which Resoluciones 124/2016 and 361/2019 refer and which \
    the text mirror does not hold"

/-- From 18 September 2021 to 31 December 2022, the other sales of small companies. -/
def smallOther : Blocker :=
  .human smallTen "sobre el total de los ingresos mensuales"
    "Resolución 350/2021 names the tax of these companies as that on retail sales or services to \
    the population, and takes the 10 per cent on the whole of their monthly income. Either their \
    wholesale, and their services not provided to the population, bear the 10 per cent as part \
    of that income, or the tax does not reach them."

/-- In 2021, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2021 : Blocker :=
  .human general2021 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2022, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2022 : Blocker :=
  .human general2022 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2023, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2023 : Blocker :=
  .human general2023 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2024, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2024 : Blocker :=
  .human general2024 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2025, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2025 : Blocker :=
  .human general2025 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2026, the rates of Resolución 434/2017 and the rate of the budget law. -/
def catererAfter2026 : Blocker :=
  .human general2026 "salvo las excepciones establecidas en la legislación vigente"
    "Resolución 434/2017 gives state suppliers 35 per cent, and the provincial food company 50 \
    per cent, on what they sell to self-employed caterers, and no text held repeals it. Its \
    rates rest on the budget laws of 2017 to 2020, which let the minister set them. Either they \
    are exceptions in the legislation in force, or the budget law of the year has taken their \
    place, with 10 per cent for retail."

/-- In 2013, cooperatives outside agriculture and the sales to which the tax is not applied. -/
def coopTwo2013 : Blocker :=
  .human coop2013 "a las cooperativas no agropecuarias"
    "Article 59 names no kind of sale, and the first special provision says that the tax is not \
    applied in the year to wholesale, or to retail by entities in convertible pesos. By one \
    reading the cooperative pays the 10 per cent that the law gives it in an article of its own; \
    by the other, it pays none on these sales."

/-- In 2014, cooperatives outside agriculture and wholesale. -/
def coopTwo2014 : Blocker :=
  .human coop2014 "a las cooperativas no agropecuarias"
    "Article 66 names no kind of sale, and the first special provision says that the tax on \
    wholesale is not applied in the year. By one reading the cooperative pays the 10 per cent \
    that the law gives it in an article of its own; by the other, it pays none on wholesale."

/-- Until 2020, whether sales to which no text gives a rate are taxed, and at what rate. -/
def unrated : Blocker :=
  .human scope2013 "en los términos y condiciones que en esta Ley y demás disposiciones \
    complementarias se establezcan"
    "Ley 113/2012 has the tax on sales reach wholesale and retail in any money, and in article \
    146 has the tax on services reach other services in the country, but neither it nor the \
    budget law of the year gives a rate for these sales. Either they bear no tax in the year, or \
    they are taxed and their rate is not stated."

/-- What the minister may have set for those sales, until 2020. -/
def unratedRules : Blocker :=
  .gap "the rules of the Ministro de Finanzas y Precios that set, if any does, a rate for sales \
    to which neither Ley 113/2012 nor the budget law of the year gives one, which the text mirror \
    does not hold: for each day from 1 January 2013 to 31 December 2016, services in Cuban pesos \
    by entities, among them those on which the budget laws keep earlier rules in force; for each \
    day from 1 January 2013 to 31 December 2020, services in convertible pesos not provided to \
    the population, and retail goods and services in freely convertible currency, by entities; \
    and for each day from 1 January 2015 to 31 December 2020, goods sold wholesale by natural \
    persons"

/-- In 2014, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2014 : Blocker :=
  .human group2014 "a las entidades pertenecientes al Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    150 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2015, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2015 : Blocker :=
  .human group2015 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2016, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2016 : Blocker :=
  .human group2016 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2017, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2017 : Blocker :=
  .human group2017 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2018, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2018 : Blocker :=
  .human group2018 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2019, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2019 : Blocker :=
  .human group2019 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2020, sales in convertible pesos by an entity of none of the four bodies. -/
def otherSeller2020 : Blocker :=
  .human group2020 "empresas pertenecientes o atendidas por el Ministerio de Turismo"
    "Ley 113/2012 gives 10 per cent to every entity that sells retail or serves the population in \
    convertible pesos, in articles 139, 150 and 151, and the budget law applies articles 139 and \
    151 to those of four bodies. Either the others bear no tax on these sales in the year, or \
    they pay the 10 per cent of Ley 113/2012."

/-- In 2016, wholesale that the article of the budget law does not describe. -/
def otherBulk2016 : Blocker :=
  .human bulk2016 "con destino inmediato al consumo final de las mercancías"
    "Article 137 of Ley 113/2012 gives 2 per cent to every legal person that sells wholesale, and \
    the budget law applies it to Cuban companies whose wholesale goes at once to final \
    consumption. Either other wholesale bears no tax in the year, or it pays the 2 per cent of \
    Ley 113/2012."

/-- In 2017, wholesale that the article of the budget law does not describe. -/
def otherBulk2017 : Blocker :=
  .human bulk2017 "con destino inmediato al consumo final de las mercancías"
    "Article 137 of Ley 113/2012 gives 2 per cent to every legal person that sells wholesale, and \
    the budget law applies it to Cuban companies whose wholesale goes at once to final \
    consumption. Either other wholesale bears no tax in the year, or it pays the 2 per cent of \
    Ley 113/2012."

/-- In 2018, wholesale that the article of the budget law does not describe. -/
def otherBulk2018 : Blocker :=
  .human bulk2018 "con destino inmediato al consumo final de las mercancías"
    "Article 137 of Ley 113/2012 gives 2 per cent to every legal person that sells wholesale, and \
    the budget law applies it to Cuban companies whose wholesale goes at once to final \
    consumption. Either other wholesale bears no tax in the year, or it pays the 2 per cent of \
    Ley 113/2012."

/-- In 2019, wholesale that the article of the budget law does not describe. -/
def otherBulk2019 : Blocker :=
  .human bulk2019 "con destino inmediato al consumo final de las mercancías"
    "Article 137 of Ley 113/2012 gives 2 per cent to every legal person that sells wholesale, and \
    the budget law applies it to Cuban companies whose wholesale goes at once to final \
    consumption. Either other wholesale bears no tax in the year, or it pays the 2 per cent of \
    Ley 113/2012."

/-- In 2020, wholesale that the article of the budget law does not describe. -/
def otherBulk2020 : Blocker :=
  .human bulk2020 "con destino inmediato al consumo final de las mercancías"
    "Article 137 of Ley 113/2012 gives 2 per cent to every legal person that sells wholesale, and \
    the budget law applies it to Cuban companies whose wholesale goes at once to final \
    consumption. Either other wholesale bears no tax in the year, or it pays the 2 per cent of \
    Ley 113/2012."

/-- The budget laws from 2027. -/
def budgets2027 : Blocker :=
  .gap "the annual budget law of each year from 2027, which the text mirror does not hold: Ley \
    181/2025 rules until 31 December 2026. By the first final provision of Ley 113/2012 only that \
    law may change the rates, the bases and the payers of the taxes on sales and on services"

/-- What the minister may have set for sales other than to the population. -/
def beyondRules : Blocker :=
  .gap "the rules of the Ministro de Finanzas y Precios that set, if any does, a rate for goods \
    sold wholesale and for services not provided to the population, for each day from 1 January \
    2021 to 31 December 2026, by legal persons whose whole sales the budget law does not tax, \
    which the text mirror does not hold"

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

/-- From 1 January 2013 to 17 September 2021, the simplified regime. -/
def quotaEarly : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place \
      of the taxes on sales or services and on personal income."
    basis := [quota, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [quotaForm] }

/-- From 18 September 2021 to 31 December 2022, the simplified regime. -/
def quotaLate : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place \
      of the taxes on sales or services and on personal income."
    basis := [quota2021, onlyBudget]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [quotaForm2021] }

/-- In 2023, the simplified regime, for whoever the budget law leaves outside the general one. -/
def quota2023 : Exception Local Answer :=
  { name := "simplified-regime"
    summary := "A self-employed worker under the simplified regime, who pays one quota in place \
      of the taxes on sales or services and on personal income."
    basis := [quota2021, onlyBudget, regime2023]
    applies := fun _ l =>
      l.simplified
    outcome := fun _ _ =>
      .undetermined [quotaForm2021] }

/-- In 2013, wholesale of goods, and retail of goods in convertible pesos by entities. -/
def suspend2013 : Exception Local Answer :=
  { name := "not-applied-in-the-year"
    summary := "Goods sold wholesale, or sold retail in convertible pesos by an entity, on which \
      the budget law says that the tax is not applied in the year."
    basis := [suspended2013, suspendedGoods2013, term2013, salesTax, stages]
    applies := fun _ l =>
      !l.simplified && wares l && !(l.seller == .cooperative) && (l.wholesale ||
        (l.money == .convertible && !(l.seller == .person)))
    outcome := fun _ _ =>
      .notApplicable "The first special provision of Ley 114/2012 says that the tax on sales is \
        not applied in 2013 to wholesale of goods, or to goods sold retail in convertible pesos \
        by entities."
        [suspended2013, suspendedGoods2013, term2013] }

/-- In 2014, wholesale of goods. -/
def suspend2014 : Exception Local Answer :=
  { name := "not-applied-in-the-year"
    summary := "Goods sold wholesale, on which the budget law says that the tax is not applied in \
      the year."
    basis := [suspended2014, suspendedGoods2014, term2014, salesTax, stages]
    applies := fun _ l =>
      !l.simplified && wares l && !(l.seller == .cooperative) && l.wholesale
    outcome := fun _ _ =>
      .notApplicable "The first special provision of Ley 117/2013 says that the tax on wholesale \
        of goods is not applied in 2014."
        [suspended2014, suspendedGoods2014, term2014] }

/-- In 2013, sales of cooperatives outside agriculture on which two rules speak. -/
def coopTwoRules2013 : Exception Local Answer :=
  { name := "cooperative-two-rules"
    summary := "Goods sold by a cooperative outside agriculture, wholesale or in convertible \
      pesos."
    basis := [coop2013, suspended2013, suspendedGoods2013, term2013]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative && wares l && (l.wholesale ||
        l.money == .convertible)
    outcome := fun _ _ =>
      .undetermined [coopTwo2013] }

/-- In 2014, wholesale by cooperatives outside agriculture. -/
def coopTwoRules2014 : Exception Local Answer :=
  { name := "cooperative-two-rules"
    summary := "Goods sold wholesale by a cooperative outside agriculture."
    basis := [coop2014, suspended2014, suspendedGoods2014, term2014]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative && wares l && l.wholesale
    outcome := fun _ _ =>
      .undetermined [coopTwo2014] }

/-- In 2013, cooperatives outside agriculture: 10 per cent. -/
def coopTen2013 : Exception Local Answer :=
  { name := "cooperative"
    summary := "Goods sold retail by a cooperative outside agriculture, in other money than \
      convertible pesos."
    basis := [coop2013, term2013, salesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative && wares l && !l.wholesale &&
        !(l.money == .convertible)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2013, term2013, salesTax] }

/-- In 2014, cooperatives outside agriculture: 10 per cent. -/
def coopTen2014 : Exception Local Answer :=
  { name := "cooperative"
    summary := "Goods sold retail, or a service, by a cooperative outside agriculture."
    basis := [coop2014, term2014, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative && !(wares l && l.wholesale)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2014, term2014, salesTax, servicesTax] }

/-- In 2015, cooperatives outside agriculture: 10 per cent. -/
def coopTen2015 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2015, coopBulk2015, since2015, term2015, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2015, coopBulk2015, since2015, term2015, salesTax, servicesTax] }

/-- In 2016, cooperatives outside agriculture: 10 per cent. -/
def coopTen2016 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2016, term2016, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2016, term2016, salesTax, servicesTax] }

/-- In 2017, cooperatives outside agriculture: 10 per cent. -/
def coopTen2017 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2017, term2017, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2017, term2017, salesTax, servicesTax] }

/-- In 2018, cooperatives outside agriculture: 10 per cent. -/
def coopTen2018 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2018, term2018, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2018, term2018, salesTax, servicesTax] }

/-- In 2019, cooperatives outside agriculture: 10 per cent. -/
def coopTen2019 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2019, term2019, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2019, term2019, salesTax, servicesTax] }

/-- In 2020, cooperatives outside agriculture: 10 per cent. -/
def coopTen2020 : Exception Local Answer :=
  { name := "cooperative"
    summary := "A sale or a service of a cooperative outside agriculture."
    basis := [coop2020, term2020, salesTax, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .cooperative
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [coop2020, term2020, salesTax, servicesTax] }

/-- In 2014, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2014 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group."
    basis := [group2014, term2014, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && l.seller == .tourism
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2014, term2014] }

/-- In 2014, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2014 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names."
    basis := [group2014, term2014, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism) &&
        !(l.seller == .person) && !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .undetermined [otherSeller2014] }

/-- In 2015, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2015 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2015, term2015, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2015, term2015] }

/-- In 2015, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2015 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names."
    basis := [group2015, term2015, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .undetermined [otherSeller2015] }

/-- In 2016, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2016 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2016, term2016, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2016, term2016] }

/-- In 2016, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2016 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names."
    basis := [group2016, term2016, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .undetermined [otherSeller2016] }

/-- In 2017, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2017 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2017, term2017, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2017, term2017] }

/-- In 2017, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2017 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names, save catering by a company of the \
      commerce and catering groups."
    basis := [group2017, term2017, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce && l.supply == .catering)
    outcome := fun _ _ =>
      .undetermined [otherSeller2017] }

/-- In 2018, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2018 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2018, term2018, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2018, term2018] }

/-- In 2018, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2018 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names, save catering by a company of the \
      commerce and catering groups."
    basis := [group2018, term2018, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce && l.supply == .catering)
    outcome := fun _ _ =>
      .undetermined [otherSeller2018] }

/-- In 2019, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2019 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2019, term2019, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2019, term2019] }

/-- In 2019, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2019 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names, save catering by a company of the \
      commerce and catering groups."
    basis := [group2019, term2019, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce && l.supply == .catering)
    outcome := fun _ _ =>
      .undetermined [otherSeller2019] }

/-- In 2020, retail and services to the population in convertible pesos, by the companies of four
bodies. -/
def convertible2020 : Exception Local Answer :=
  { name := "convertible-pesos"
    summary := "Retail goods, or a service to the population, in convertible pesos, by a company \
      of the ministry of tourism, of the office of the historian of Havana, of the business group \
      of the armed forces or of the PALCO group, or by one that they attend to."
    basis := [group2020, term2020, convertibleGoods, convertibleServices, cateringRate]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && (l.seller == .tourism ||
        l.seller == .attended)
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [group2020, term2020] }

/-- In 2020, retail and services to the population in convertible pesos, by any other entity. -/
def convertibleOther2020 : Exception Local Answer :=
  { name := "convertible-pesos-other-seller"
    summary := "Retail goods, or a service to the population, in convertible pesos, by an entity \
      that is of none of the four bodies the budget law names, save catering by a company of the \
      commerce and catering groups."
    basis := [group2020, term2020, convertibleGoods, convertibleServices, cateringRate, stages]
    applies := fun _ l =>
      !l.simplified && l.money == .convertible && !l.wholesale && !(l.seller == .tourism ||
        l.seller == .attended) && !(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce && l.supply == .catering)
    outcome := fun _ _ =>
      .undetermined [otherSeller2020] }

/-- In 2015, wholesale of goods: 2 per cent. -/
def wholesale2015 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale, for immediate final consumption, by a legal person other \
      than a cooperative outside agriculture."
    basis := [bulk2015, bulkScope2015, since2015, term2015, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && !(l.seller == .person) &&
        !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2015, bulkScope2015, since2015, term2015, wholesaleRate] }

/-- In 2015, wholesale that does not go at once to final consumption. -/
def wholesaleOther2015 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person other than a cooperative outside \
      agriculture, where they do not go at once to final consumption."
    basis := [bulkFree2015, bulkScope2015, since2015, bulk2015, term2015]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !l.direct && !(l.seller == .person) &&
        !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .notApplicable "Resolución 345/2015 applies the tax on wholesale in 2015 only where the \
        goods go at once to final consumption, and says that other legal persons do not pay it."
        [bulkFree2015, bulkScope2015, since2015] }

/-- In 2016, wholesale of goods: 2 per cent. -/
def wholesale2016 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a company, for immediate final consumption."
    basis := [bulk2016, term2016, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && (l.seller == .company ||
        l.seller == .tourism || l.seller == .attended || l.seller == .commerce ||
        l.seller == .small)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2016, term2016, wholesaleRate] }

/-- In 2016, wholesale that the article of the budget law does not describe. -/
def wholesaleOther2016 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person that is no company, such as an \
      association, or by a company where they do not go at once to final consumption."
    basis := [bulk2016, term2016, wholesaleRate, stages]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.direct && (l.seller == .company || l.seller == .tourism
        || l.seller == .attended || l.seller == .commerce || l.seller == .small))
    outcome := fun _ _ =>
      .undetermined [otherBulk2016] }

/-- In 2017, wholesale of goods: 2 per cent. -/
def wholesale2017 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a company, for immediate final consumption."
    basis := [bulk2017, term2017, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && (l.seller == .company ||
        l.seller == .tourism || l.seller == .attended || l.seller == .commerce ||
        l.seller == .small)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2017, term2017, wholesaleRate] }

/-- In 2017, wholesale that the article of the budget law does not describe. -/
def wholesaleOther2017 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person that is no company, such as an \
      association, or by a company where they do not go at once to final consumption."
    basis := [bulk2017, term2017, wholesaleRate, stages]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.direct && (l.seller == .company || l.seller == .tourism
        || l.seller == .attended || l.seller == .commerce || l.seller == .small))
    outcome := fun _ _ =>
      .undetermined [otherBulk2017] }

/-- In 2018, wholesale of goods: 2 per cent. -/
def wholesale2018 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a company, for immediate final consumption."
    basis := [bulk2018, term2018, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && (l.seller == .company ||
        l.seller == .tourism || l.seller == .attended || l.seller == .commerce ||
        l.seller == .small)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2018, term2018, wholesaleRate] }

/-- In 2018, wholesale that the article of the budget law does not describe. -/
def wholesaleOther2018 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person that is no company, such as an \
      association, or by a company where they do not go at once to final consumption."
    basis := [bulk2018, term2018, wholesaleRate, stages]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.direct && (l.seller == .company || l.seller == .tourism
        || l.seller == .attended || l.seller == .commerce || l.seller == .small))
    outcome := fun _ _ =>
      .undetermined [otherBulk2018] }

/-- In 2019, wholesale of goods: 2 per cent. -/
def wholesale2019 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a company, for immediate final consumption."
    basis := [bulk2019, term2019, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && (l.seller == .company ||
        l.seller == .tourism || l.seller == .attended || l.seller == .commerce ||
        l.seller == .small)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2019, term2019, wholesaleRate] }

/-- In 2019, wholesale that the article of the budget law does not describe. -/
def wholesaleOther2019 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person that is no company, such as an \
      association, or by a company where they do not go at once to final consumption."
    basis := [bulk2019, term2019, wholesaleRate, stages]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.direct && (l.seller == .company || l.seller == .tourism
        || l.seller == .attended || l.seller == .commerce || l.seller == .small))
    outcome := fun _ _ =>
      .undetermined [otherBulk2019] }

/-- In 2020, wholesale of goods: 2 per cent. -/
def wholesale2020 : Exception Local Answer :=
  { name := "wholesale"
    summary := "Goods sold wholesale by a company, for immediate final consumption."
    basis := [bulk2020, term2020, wholesaleRate, salesTax]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && l.direct && (l.seller == .company ||
        l.seller == .tourism || l.seller == .attended || l.seller == .commerce ||
        l.seller == .small)
    outcome := fun _ _ =>
      .determined { rate := { num := 2, den := 100 } }
        [bulk2020, term2020, wholesaleRate] }

/-- In 2020, wholesale that the article of the budget law does not describe. -/
def wholesaleOther2020 : Exception Local Answer :=
  { name := "wholesale-other-sale"
    summary := "Goods sold wholesale by a legal person that is no company, such as an \
      association, or by a company where they do not go at once to final consumption."
    basis := [bulk2020, term2020, wholesaleRate, stages]
    applies := fun _ l =>
      !l.simplified && wares l && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.direct && (l.seller == .company || l.seller == .tourism
        || l.seller == .attended || l.seller == .commerce || l.seller == .small))
    outcome := fun _ _ =>
      .undetermined [otherBulk2020] }

/-- In 2017, catering by the companies of the commerce and catering groups: 25 per cent. -/
def gastronomic2017 : Exception Local Answer :=
  { name := "catering-of-commerce-groups"
    summary := "Catering by a company subordinate to the business groups of commerce and \
      catering."
    basis := [gastronomy2017, term2017, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .commerce && l.supply == .catering
    outcome := fun _ _ =>
      .determined { rate := { num := 25, den := 100 } }
        [gastronomy2017, term2017, servicesTax] }

/-- In 2018, catering by the companies of the commerce and catering groups: 25 per cent. -/
def gastronomic2018 : Exception Local Answer :=
  { name := "catering-of-commerce-groups"
    summary := "Catering by a company subordinate to the business groups of commerce and \
      catering."
    basis := [gastronomy2018, term2018, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .commerce && l.supply == .catering
    outcome := fun _ _ =>
      .determined { rate := { num := 25, den := 100 } }
        [gastronomy2018, term2018, servicesTax] }

/-- In 2019, catering by the companies of the commerce and catering groups: 25 per cent. -/
def gastronomic2019 : Exception Local Answer :=
  { name := "catering-of-commerce-groups"
    summary := "Catering by a company subordinate to the business groups of commerce and \
      catering."
    basis := [gastronomy2019, term2019, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .commerce && l.supply == .catering
    outcome := fun _ _ =>
      .determined { rate := { num := 25, den := 100 } }
        [gastronomy2019, term2019, servicesTax] }

/-- In 2020, catering by the companies of the commerce and catering groups: 25 per cent. -/
def gastronomic2020 : Exception Local Answer :=
  { name := "catering-of-commerce-groups"
    summary := "Catering by a company subordinate to the business groups of commerce and \
      catering."
    basis := [gastronomy2020, term2020, servicesTax]
    applies := fun _ l =>
      !l.simplified && l.seller == .commerce && l.supply == .catering
    outcome := fun _ _ =>
      .determined { rate := { num := 25, den := 100 } }
        [gastronomy2020, term2020, servicesTax] }

/-- In 2013, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2013 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail or a service by a natural person, a service to the population in \
      convertible pesos, or catering."
    basis := [personGoods, personServices, cateringRate, convertibleServices, onlyBudget, term2013]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale)) ||
        (!(l.seller == .person) && (l.supply == .catering || (l.supply == .service &&
        l.money == .convertible && !l.wholesale))))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, convertibleServices, onlyBudget,
            term2013] }

/-- In 2014, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2014 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail or a service by a natural person, or catering."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2014]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale)) ||
        (!(l.seller == .person) && !(l.seller == .cooperative) && l.supply == .catering &&
        !(l.money == .convertible && !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2014] }

/-- In 2015, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2015 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: a service by a natural person, retail by one in other money than Cuban pesos, \
      or catering."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2015]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(wares l && l.money == .pesos)) || (!(l.seller == .person) &&
        !(l.seller == .cooperative) && l.supply == .catering && !(l.money == .convertible &&
        !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2015] }

/-- In 2015, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2015 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Goods sold retail in Cuban pesos by a natural person: Ley 113/2012 gives 10 per \
      cent, and the budget law lets the minister regulate the rates."
    basis := [personGoods, sold2015, minister2015, term2015, onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && l.seller == .person && wares l &&
        !l.wholesale
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2016, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2016 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: a service by a natural person, retail by one in other money than Cuban pesos, \
      or catering."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2016]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(wares l && l.money == .pesos)) || (!(l.seller == .person) &&
        !(l.seller == .cooperative) && l.supply == .catering && !(l.money == .convertible &&
        !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2016] }

/-- In 2016, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2016 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Goods sold retail in Cuban pesos by a natural person: Ley 113/2012 gives 10 per \
      cent, and the budget law lets the minister regulate the rates."
    basis := [personGoods, sold2016, minister2016, term2016, onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && l.seller == .person && wares l &&
        !l.wholesale
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2017, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2017 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail, a service or catering in other money than Cuban pesos, by a natural \
      person, or catering in such money by an entity with no other rule."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2017]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(l.money == .pesos)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering && !(l.money == .pesos) &&
        !(l.money == .convertible && !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2017] }

/-- In 2017, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2017 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Retail or a service in Cuban pesos by a natural person, or catering in Cuban \
      pesos: Ley 113/2012 gives 10 per cent, and the budget law lets the minister regulate the \
      rates."
    basis := [personGoods, personServices, cateringRate, sold2017, minister2017, term2017,
        onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && ((l.seller == .person && !(wares l &&
        l.wholesale)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering))
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2018, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2018 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail, a service or catering in other money than Cuban pesos, by a natural \
      person, or catering in such money by an entity with no other rule."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2018]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(l.money == .pesos)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering && !(l.money == .pesos) &&
        !(l.money == .convertible && !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2018] }

/-- In 2018, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2018 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Retail or a service in Cuban pesos by a natural person, or catering in Cuban \
      pesos: Ley 113/2012 gives 10 per cent, and the budget law lets the minister regulate the \
      rates."
    basis := [personGoods, personServices, cateringRate, sold2018, minister2018, term2018,
        onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && ((l.seller == .person && !(wares l &&
        l.wholesale)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering))
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2019, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2019 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail, a service or catering in other money than Cuban pesos, by a natural \
      person, or catering in such money by an entity with no other rule."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2019]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(l.money == .pesos)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering && !(l.money == .pesos) &&
        !(l.money == .convertible && !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2019] }

/-- In 2019, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2019 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Retail or a service in Cuban pesos by a natural person, or catering in Cuban \
      pesos: Ley 113/2012 gives 10 per cent, and the budget law lets the minister regulate the \
      rates."
    basis := [personGoods, personServices, cateringRate, sold2019, minister2019, term2019,
        onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && ((l.seller == .person && !(wares l &&
        l.wholesale)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering))
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2020, the sales to which Ley 113/2012 itself gives 10 per cent. -/
def lawTen2020 : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives 10 per cent, and the budget law no \
      other rate: retail, a service or catering in other money than Cuban pesos, by a natural \
      person, or catering in such money by an entity with no other rule."
    basis := [personGoods, personServices, cateringRate, onlyBudget, term2020]
    applies := fun _ l =>
      !l.simplified && ((l.seller == .person && !(wares l && l.wholesale) &&
        !(l.money == .pesos)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering && !(l.money == .pesos) &&
        !(l.money == .convertible && !l.wholesale)))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [personGoods, personServices, cateringRate, onlyBudget, term2020] }

/-- In 2020, sales in Cuban pesos to which Ley 113/2012 gives 10 per cent and the minister may give
another rate. -/
def lawOrMinister2020 : Exception Local Answer :=
  { name := "rate-in-ley-113-or-of-the-minister"
    summary := "Retail or a service in Cuban pesos by a natural person, or catering in Cuban \
      pesos: Ley 113/2012 gives 10 per cent, and the budget law lets the minister regulate the \
      rates."
    basis := [personGoods, personServices, cateringRate, sold2020, minister2020, term2020,
        onlyBudget]
    applies := fun _ l =>
      !l.simplified && l.money == .pesos && ((l.seller == .person && !(wares l &&
        l.wholesale)) || (!(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .commerce) && l.supply == .catering))
    outcome := fun _ _ =>
      .undetermined [overTen] }

/-- In 2013, the sales to which no text gives a rate. -/
def noRate2013 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in Cuban pesos by an entity, or one in convertible pesos not \
      provided to the population; a service in freely convertible currency by an entity; or \
      retail in that currency by an entity other than a cooperative."
    basis := [scope2013, salesTax, servicesTax, minrules2013, term2013, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && (!(l.seller == .person) && ((l.supply == .service &&
        !(l.money == .convertible && !l.wholesale)) || (wares l && !l.wholesale &&
        l.money == .foreign && !(l.seller == .cooperative))))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2014, the sales to which no text gives a rate. -/
def noRate2014 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in Cuban pesos by an entity, or one in convertible pesos not \
      provided to the population; a sale in freely convertible currency by an entity."
    basis := [scope2013, salesTax, servicesTax, minrules2014, term2014, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && (!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .convertible && !l.wholesale)) ||
        (wares l && !l.wholesale && l.money == .foreign)))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2015, the sales to which no text gives a rate. -/
def noRate2015 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in Cuban pesos by an entity, or one in convertible pesos not \
      provided to the population; a sale in freely convertible currency by an entity; or \
      wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2015, term2015, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .convertible && !l.wholesale)) ||
        (wares l && !l.wholesale && l.money == .foreign))) || (l.seller == .person &&
        wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2016, the sales to which no text gives a rate. -/
def noRate2016 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in Cuban pesos by an entity, or one in convertible pesos not \
      provided to the population; a sale in freely convertible currency by an entity; or \
      wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2016, term2016, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .convertible && !l.wholesale)) ||
        (wares l && !l.wholesale && l.money == .foreign))) || (l.seller == .person &&
        wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2017, the sales to which no text gives a rate. -/
def noRate2017 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in convertible pesos by an entity, not provided to the population; \
      a sale in freely convertible currency by an entity; or wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2017, term2017, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .pesos) && !(l.money == .convertible &&
        !l.wholesale)) || (wares l && !l.wholesale && l.money == .foreign))) ||
        (l.seller == .person && wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2018, the sales to which no text gives a rate. -/
def noRate2018 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in convertible pesos by an entity, not provided to the population; \
      a sale in freely convertible currency by an entity; or wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2018, term2018, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .pesos) && !(l.money == .convertible &&
        !l.wholesale)) || (wares l && !l.wholesale && l.money == .foreign))) ||
        (l.seller == .person && wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2019, the sales to which no text gives a rate. -/
def noRate2019 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in convertible pesos by an entity, not provided to the population; \
      a sale in freely convertible currency by an entity; or wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2019, term2019, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .pesos) && !(l.money == .convertible &&
        !l.wholesale)) || (wares l && !l.wholesale && l.money == .foreign))) ||
        (l.seller == .person && wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2020, the sales to which no text gives a rate. -/
def noRate2020 : Exception Local Answer :=
  { name := "no-rate-in-the-text"
    summary := "A sale to which neither the budget law nor Ley 113/2012 gives a rate, or sends to \
      the minister: a service in convertible pesos by an entity, not provided to the population; \
      a sale in freely convertible currency by an entity; or wholesale by a natural person."
    basis := [scope2013, salesTax, servicesTax, minrules2020, term2020, gradual, onlyBudget]
    applies := fun _ l =>
      !l.simplified && ((!(l.seller == .person) && !(l.seller == .cooperative) &&
        ((l.supply == .service && !(l.money == .pesos) && !(l.money == .convertible &&
        !l.wholesale)) || (wares l && !l.wholesale && l.money == .foreign))) ||
        (l.seller == .person && wares l && l.wholesale))
    outcome := fun _ _ =>
      .undetermined [unrated, unratedRules] }

/-- In 2022, sales through digital channels: the budget law leaves the rate to the minister, up to
10 per cent. -/
def digitalIn2022 : Exception Local Answer :=
  { name := "digital-channels"
    summary := "A sale or a service through digital channels or platforms, by any seller, in any \
      money."
    basis := [digital2022, digitalRate2022, term2022]
    applies := fun _ l =>
      !l.simplified && l.digital
    outcome := fun _ _ =>
      .delegated (.body .minister) [digitalRate2022, digital2022] }

/-- In 2023, sales through digital channels: the budget law leaves the rate to the minister, up to
10 per cent. -/
def digitalIn2023 : Exception Local Answer :=
  { name := "digital-channels"
    summary := "A sale or a service through digital channels or platforms, by any seller, in any \
      money."
    basis := [digital2023, digitalRate2023, term2023]
    applies := fun _ l =>
      !l.simplified && l.digital
    outcome := fun _ _ =>
      .delegated (.body .minister) [digitalRate2023, digital2023] }

/-- From 1 January to 17 September 2021, sales that are neither retail nor to the population, by
legal persons whose whole sales are not taxed. -/
def beyond2021 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2021, term2021]
    applies := fun _ l =>
      !l.simplified && l.wholesale && !(l.seller == .person) && !(l.seller == .cooperative)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- From 18 September to 31 December 2021, sales that are neither retail nor to the population, by
legal persons whose whole sales are not taxed. -/
def beyondLate2021 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2021, term2021]
    applies := fun _ l =>
      !l.simplified && l.wholesale && !(l.seller == .person) && !(l.seller == .cooperative) &&
        !(l.seller == .small)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- In 2022, sales that are neither retail nor to the population, by legal persons whose whole sales
are not taxed. -/
def beyond2022 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2022, associative2022, term2022]
    applies := fun _ l =>
      !l.simplified && !l.digital && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.seller == .small)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- In 2023, sales that are neither retail nor to the population, by legal persons whose whole sales
are not taxed. -/
def beyond2023 : Exception Local Answer :=
  { name := "not-to-the-population"
    summary := "Goods sold wholesale, or a service not provided to the population, by a legal \
      person whose whole sales the budget law does not tax."
    basis := [scope2021, servicesTax, general2023, associative2023, term2023]
    applies := fun _ l =>
      !l.simplified && !l.digital && l.wholesale && !(l.seller == .person) &&
        !(l.seller == .cooperative) && !(l.seller == .small)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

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

/-- From 2027, the sales to which Ley 113/2012 itself gives 10 per cent; the budget law of the year
is not held. -/
def tenAfter : Exception Local Answer :=
  { name := "rate-in-ley-113"
    summary := "A sale to which Ley 113/2012 itself gives a rate of 10 per cent: by a natural \
      person, or of a service by an entity to the population."
    basis := [personGoods2021, personServices2021, entityServices2021, onlyBudget]
    applies := fun _ l =>
      ((l.seller == .person && (!(wares l) || !l.wholesale)) ||
          (!(l.seller == .person) && !(wares l) && !l.wholesale))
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
        !(l.seller == .cooperative || l.seller == .small || l.seller == .person)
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
        !(l.seller == .cooperative || l.seller == .small || l.seller == .person)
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
      l.money == .foreign && (!(wares l) || !l.wholesale) &&
        !(l.seller == .cooperative || l.seller == .small || l.seller == .person ||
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
      l.money == .foreign && (!(wares l) || !l.wholesale) &&
        (l.seller == .cooperative || l.seller == .small || l.seller == .person ||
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
      l.wholesale && !(l.money == .foreign && (!(wares l) || !l.wholesale)) &&
        !(l.seller == .cooperative || l.seller == .small || l.seller == .person)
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
      l.money == .foreign && (!(wares l) || !l.wholesale) &&
        !(l.seller == .cooperative || l.seller == .small || l.seller == .project ||
          l.seller == .person ||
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
      l.money == .foreign && (!(wares l) || !l.wholesale) &&
        (l.seller == .cooperative || l.seller == .small || l.seller == .project ||
          l.seller == .person ||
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
      l.wholesale && !(l.money == .foreign && (!(wares l) || !l.wholesale)) &&
        !(l.seller == .cooperative || l.seller == .small || l.seller == .project ||
          l.seller == .person)
    outcome := fun _ _ =>
      .undetermined [beyondPublic, beyondRules] }

/-- In 2013, farm products: the rules of the ministry are not held. -/
def farm2013Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farmLaw, farmKept2013, minister2013, minrules2013, term2013]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2014, farm products: the rules of the ministry are not held. -/
def farm2014Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farmLaw, minister2014, minrules2014, term2014]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2015, farm products: the rules of the ministry are not held. -/
def farm2015Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farmLaw, minister2015, minrules2015, term2015]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2016, farm products: the rules of the ministry are not held. -/
def farm2016Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farmLaw, minister2016, minrules2016, term2016]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2017, farm products: the rules of the ministry are not held. -/
def farm2017Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farmLaw, minister2017, minrules2017, term2017]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2018, farm products: the rules of the ministry are not held. -/
def farm2018Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture, outside the rule on Artemisa and Mayabeque where that \
      rule stands."
    basis := [farmLaw, minister2018, minrules2018, term2018]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2019, farm products: the rules of the ministry are not held. -/
def farm2019Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture, outside the rule on Artemisa and Mayabeque where that \
      rule stands."
    basis := [farmLaw, minister2019, minrules2019, term2019]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- In 2020, farm products: the rules of the ministry are not held. -/
def farm2020Open : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture, outside the rule on Artemisa and Mayabeque where that \
      rule stands."
    basis := [farmLaw, minister2020, minrules2020, term2020]
    applies := fun _ l => farmed l
    outcome := fun _ _ => .undetermined [farmRules] }

/-- From 3 October 2018 to 31 December 2020, farm products in Artemisa and Mayabeque: 5 per cent. -/
def farmLaterWest : Exception Local Answer :=
  { name := "farm-products-artemisa-mayabeque"
    summary := "Farm products sold retail in Cuban pesos in the provinces of Artemisa and \
      Mayabeque by a legal person other than a cooperative outside agriculture."
    basis := [west5, west5Market, farmLaw, salesTax]
    applies := fun _ l => farmed l && l.supply == .farmWest && !(l.seller == .person)
    outcome := fun _ _ =>
      .determined { rate := { num := 5, den := 100 } }
        [west5, west5Market, salesTax] }

/-- From 3 October 2018 to 31 December 2020, farm products sold by natural persons in Artemisa and
Mayabeque. -/
def farmPersonWest : Exception Local Answer :=
  { name := "farm-products-of-a-natural-person"
    summary := "Farm products sold retail in Cuban pesos in the provinces of Artemisa and \
      Mayabeque by a natural person: 5 per cent, or, for a self-employed worker, the rate of the \
      tax law for these workers."
    basis := [west5, west5Market, farmLaw, personGoods]
    applies := fun _ l => farmed l && l.supply == .farmWest && l.seller == .person
    outcome := fun _ _ => .undetermined [farmSeller, overTen] }

/-- From 3 October 2018 to 31 December 2020, some goods of the Acopio companies: 70 per cent. -/
def acopioSale : Exception Local Answer :=
  { name := "acopio-companies"
    summary := "Goods that a company subordinate to the Unión Nacional de Acopio sells retail in \
      Cuban pesos and that item Segundo of Resolución 86/2018 names."
    basis := [acopio70, acopioSeller, salesTax]
    applies := fun _ l => l.supply == .acopio && state l && l.money == .pesos && !l.wholesale
    outcome := fun _ _ =>
      .determined { rate := { num := 70, den := 100 } }
        [acopio70, acopioSeller, salesTax] }

/-- From 1 January to 18 February 2021, farm products sold by legal persons. -/
def farmStart2021 : Exception Local Answer :=
  { name := "farm-products"
    summary := "Farm products sold retail in Cuban pesos by a legal person other than a \
      cooperative outside agriculture, outside the provinces of Artemisa and Mayabeque."
    basis := [farmLaw, general2021, term2021]
    applies := fun _ l => farmed l && l.supply == .farm && !(l.seller == .person)
    outcome := fun _ _ => .undetermined [exceptFarm, farmRules] }

/-- From 1 to 14 January 2021, the sales that Resolución 41/1997 does not reach: 10 per cent. -/
def tenStart2021 : Exception Local Answer :=
  { name := "general-rate"
    summary := "A service to the population, or retail goods in convertible or freely convertible \
      currency, by a legal person; and every sale of a natural person or of a cooperative outside \
      agriculture."
    basis := [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase, total2021,
      person2021, freeSales]
    applies := fun _ l =>
      !l.simplified && (l.seller == .person || l.seller == .cooperative ||
        (!l.wholesale && (!(wares l) || !(l.money == .pesos))))
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [general2021, total2021, person2021, term2021, salesTax, servicesTax, salesBase,
          servicesBase] }

/-- From 1 January to 18 February 2021, farm products sold by legal persons in Artemisa and
Mayabeque. -/
def westStart2021 : Exception Local Answer :=
  { name := "farm-products-artemisa-mayabeque"
    summary := "Farm products sold retail in Cuban pesos in the provinces of Artemisa and \
      Mayabeque by a legal person other than a cooperative outside agriculture."
    basis := [west5, farmLaw, general2021, term2021]
    applies := fun _ l => farmed l && l.supply == .farmWest && !(l.seller == .person)
    outcome := fun _ _ => .undetermined [exceptWest] }

/-- From 1 January to 18 February 2021, some goods of the Acopio companies. -/
def acopioStart2021 : Exception Local Answer :=
  { name := "acopio-companies"
    summary := "Goods that a company subordinate to the Unión Nacional de Acopio sells retail in \
      Cuban pesos and that item Segundo of Resolución 86/2018 names."
    basis := [acopio70, acopioSeller, general2021, term2021]
    applies := fun _ l => l.supply == .acopio && state l && l.money == .pesos && !l.wholesale
    outcome := fun _ _ => .undetermined [exceptWest] }

/-- From 19 February to 31 December 2021, farm products: 10 per cent. -/
def farmTen2021 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2021, general2021, person2021, term2021]
    applies := fun _ l => farmed l
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2021, general2021, person2021, term2021] }

/-- In 2022, farm products: 10 per cent. -/
def farmTen2022 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2022, farmSince2022, general2022, person2022, term2022]
    applies := fun _ l => farmed l && !l.digital
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2022, farmSince2022, general2022, person2022, term2022] }

/-- In 2023, farm products: 10 per cent. -/
def farmTen2023 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2021, general2023, person2023, term2023]
    applies := fun _ l => farmed l && !l.digital
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2021, general2023, person2023, term2023] }

/-- From 1 January to 17 September 2024, farm products: 10 per cent. -/
def farmTenEarly2024 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2021, general2024, person2024, term2024]
    applies := fun _ l => farmed l
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2021, general2024, person2024, term2024] }

/-- From 18 September to 31 December 2024, farm products: 10 per cent. -/
def farmTenLate2024 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2024, general2024, person2024, term2024]
    applies := fun _ l => farmed l
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2024, general2024, person2024, term2024] }

/-- In 2025, farm products: 10 per cent. -/
def farmTen2025 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2025, farmSince2025, general2025, person2025, term2025]
    applies := fun _ l => farmed l
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2025, farmSince2025, general2025, person2025, term2025] }

/-- In 2026, farm products: 10 per cent. -/
def farmTen2026 : Exception Local Answer :=
  { name := "farm-products"
    summary := "A sale of farm products, retail and in Cuban pesos, by a seller other than a \
      cooperative outside agriculture."
    basis := [farm2026, general2026, person2026, term2026]
    applies := fun _ l => farmed l
    outcome := fun _ _ =>
      .determined { rate := { num := 10, den := 100 } }
        [farm2026, general2026, person2026, term2026] }

/-- From 25 March to 31 December 2014, retail of state suppliers to self-employed caterers. -/
def catererSale2014 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells retail in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [catererEarlier, minister2014, term2014, salesTax]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos &&
        !l.wholesale
    outcome := fun _ _ => .undetermined [catererRules] }

/-- In 2015 and 2016, sales of state suppliers to self-employed caterers, wholesale or not. -/
def catererSale2015 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [catererEarlier, salesTax]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [catererRules] }

/-- From 2017 to 2020, sales of state suppliers to self-employed caterers: 35 per cent. -/
def catererSale : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier sells in Cuban pesos, for their use and consumption, \
      to a self-employed worker authorised to provide catering."
    basis := [caterer35, catererSince, salesTax]
    applies := fun _ l => l.supply == .caterer && state l && l.money == .pesos
    outcome := fun _ _ =>
      .determined { rate := { num := 35, den := 100 } }
        [caterer35, catererSince, salesTax] }

/-- From 1 January to 9 July 2017, sales of the provincial food company to self-employed caterers.
-/
def foodSaleOpen : Exception Local Answer :=
  { name := "food-company-sale-to-caterer"
    summary := "Goods that the Empresa Provincial de la Industria Alimentaria sells in Cuban \
      pesos to a self-employed worker authorised to provide catering."
    basis := [caterer50, caterer35, catererSince, catererEarlier, salesTax]
    applies := fun _ l => l.supply == .foodCompany && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [foodBefore, catererRules] }

/-- From 10 July 2017 to 31 December 2020, sales of the provincial food company to self-employed
caterers: 50 per cent. -/
def foodSale : Exception Local Answer :=
  { name := "food-company-sale-to-caterer"
    summary := "Goods that the Empresa Provincial de la Industria Alimentaria sells in Cuban \
      pesos to a self-employed worker authorised to provide catering."
    basis := [caterer50, salesTax]
    applies := fun _ l => l.supply == .foodCompany && state l && l.money == .pesos
    outcome := fun _ _ =>
      .determined { rate := { num := 50, den := 100 } }
        [caterer50, salesTax] }

/-- In 2021, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2021 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2021, term2021]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [catererAfter2021] }

/-- In 2022, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2022 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2022, term2022]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos &&
        !l.digital
    outcome := fun _ _ => .undetermined [catererAfter2022] }

/-- In 2023, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2023 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2023, term2023]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos &&
        !l.digital
    outcome := fun _ _ => .undetermined [catererAfter2023] }

/-- In 2024, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2024 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2024, term2024]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [catererAfter2024] }

/-- In 2025, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2025 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2025, term2025]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [catererAfter2025] }

/-- In 2026, sales of state suppliers and of the provincial food company to self-employed caterers.
-/
def catererSale2026 : Exception Local Answer :=
  { name := "sale-to-self-employed-caterer"
    summary := "Goods that a state supplier, or the Empresa Provincial de la Industria \
      Alimentaria, sells in Cuban pesos to a self-employed worker authorised to provide \
      catering."
    basis := [caterer35, caterer50, general2026, term2026]
    applies := fun _ l =>
      (l.supply == .caterer || l.supply == .foodCompany) && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [catererAfter2026] }

/-- In 2013 and 2014, retail of state entities to catering cooperatives. -/
def coopSale2013 : Exception Local Answer :=
  { name := "sale-to-catering-cooperative"
    summary := "Supplies, raw materials, parts or equipment that a state entity sells retail in \
      Cuban pesos to a cooperative outside agriculture that provides catering."
    basis := [coopEarlier, coopSeller2016, salesTax]
    applies := fun _ l =>
      l.supply == .coopCaterer && state l && l.money == .pesos && !l.wholesale
    outcome := fun _ _ => .undetermined [coopSupplierBefore] }

/-- From 1 January 2015 to 1 May 2016, sales of state entities to catering cooperatives, wholesale
or not. -/
def coopSale2015 : Exception Local Answer :=
  { name := "sale-to-catering-cooperative"
    summary := "Supplies, raw materials, parts or equipment that a state entity sells in Cuban \
      pesos to a cooperative outside agriculture that provides catering."
    basis := [coopEarlier, coopSeller2016, salesTax]
    applies := fun _ l => l.supply == .coopCaterer && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [coopSupplierBefore] }

/-- From 2 May 2016 to 28 October 2019, sales of state entities to catering cooperatives. -/
def coopSale2016 : Exception Local Answer :=
  { name := "sale-to-catering-cooperative"
    summary := "Supplies, raw materials, parts or equipment that a state entity sells in Cuban \
      pesos to a cooperative outside agriculture that provides catering."
    basis := [coopSeller2016, salesTax]
    applies := fun _ l => l.supply == .coopCaterer && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [coopSupplier] }

/-- From 29 October 2019 to 17 September 2021, sales of state entities to catering cooperatives. -/
def coopSale2019 : Exception Local Answer :=
  { name := "sale-to-catering-cooperative"
    summary := "Supplies, raw materials, parts or equipment that a state entity sells in Cuban \
      pesos to a cooperative outside agriculture that provides catering."
    basis := [coopSeller2019, salesTax]
    applies := fun _ l => l.supply == .coopCaterer && state l && l.money == .pesos
    outcome := fun _ _ => .undetermined [coopSupplier] }

/-- From 18 September to 31 December 2021, the wholesale and other services of small companies. -/
def smallLate2021 : Exception Local Answer :=
  { name := "small-company-other-sale"
    summary := "Goods sold wholesale, or a service not provided to the population, by a micro, \
      small or medium company."
    basis := [smallTen, general2021, scope2021, term2021]
    applies := fun _ l => !l.simplified && l.wholesale && l.seller == .small
    outcome := fun _ _ => .undetermined [smallOther] }

/-- In 2022, the wholesale and other services of small companies. -/
def small2022 : Exception Local Answer :=
  { name := "small-company-other-sale"
    summary := "Goods sold wholesale, or a service not provided to the population, by a micro, \
      small or medium company."
    basis := [smallTen, general2022, scope2021, term2022]
    applies := fun _ l => !l.simplified && !l.digital && l.wholesale && l.seller == .small
    outcome := fun _ _ => .undetermined [smallOther] }

/-- In 2013, joint ventures and the parties to contracts of association. -/
def venture2013 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A sale or a service of a joint venture, or of a party to a contract of \
      international economic association."
    basis := [ventureTaxes, ventureTerm, ventureRegime2013, salesTax, servicesTax, term2013]
    applies := fun _ l => l.seller == .venture
    outcome := fun _ _ => .undetermined [ventureList] }

/-- From 1 January to 27 June 2014, joint ventures and the parties to contracts of association. -/
def venture2014 : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A sale or a service of a joint venture, or of a party to a contract of \
      international economic association."
    basis := [ventureTaxes, ventureTerm, ventureRegime2014, salesTax, servicesTax, term2014]
    applies := fun _ l => l.seller == .venture
    outcome := fun _ _ => .undetermined [ventureList] }

/-- From 28 June 2014, joint ventures and the parties to contracts of association from before that
day. -/
def ventureLater : Exception Local Answer :=
  { name := "earlier-foreign-investment"
    summary := "A sale or a service of a joint venture, or of a party to a contract of \
      international economic association, from before 28 June 2014."
    basis := [ventureKeep, ventureNext, salesTax, servicesTax]
    applies := fun _ l => l.seller == .venture
    outcome := fun _ _ => .undetermined [ventureAfter] }

/-- Farm products have a rule of their own, by article 375. -/
def farmOverLaw : Precedence :=
  { prevails := "farm-products", over := "rate-in-ley-113", basis := [farmLaw] }

/-- Farm products have a rule of their own, by article 375. -/
def farmOverMinister : Precedence :=
  { prevails := "farm-products", over := "rate-in-ley-113-or-of-the-minister", basis := [farmLaw] }

/-- The rule on two provinces comes before the one on farm products in general. -/
def westOverFarm : Precedence :=
  { prevails := "farm-products-artemisa-mayabeque", over := "farm-products", basis := [west5] }

/-- The same, for natural persons. -/
def westPersonOverFarm : Precedence :=
  { prevails := "farm-products-of-a-natural-person", over := "farm-products", basis := [west5] }

/-- The same, over the rate of the tax law for natural persons. -/
def westPersonOverMinister : Precedence :=
  { prevails := "farm-products-of-a-natural-person", over := "rate-in-ley-113-or-of-the-minister",
    basis := [west5] }

/-- What state suppliers sell to self-employed caterers has a rule of its own. -/
def catererOverBulk : Precedence :=
  { prevails := "sale-to-self-employed-caterer", over := "wholesale", basis := [caterer35] }

/-- What state suppliers sell to self-employed caterers has a rule of its own. -/
def catererOverOther : Precedence :=
  { prevails := "sale-to-self-employed-caterer", over := "wholesale-other-sale",
    basis := [caterer35] }

/-- The rules before that one were on the same sales, so they come first too. -/
def catererEarlyOverBulk : Precedence :=
  { prevails := "sale-to-self-employed-caterer", over := "wholesale", basis := [catererEarlier] }

/-- The rules before that one were on the same sales, so they come first too. -/
def catererEarlyOverOther : Precedence :=
  { prevails := "sale-to-self-employed-caterer", over := "wholesale-other-sale",
    basis := [catererEarlier] }

/-- What the provincial food company sells to them has a rule of its own. -/
def foodOverBulk : Precedence :=
  { prevails := "food-company-sale-to-caterer", over := "wholesale", basis := [caterer50] }

/-- What the provincial food company sells to them has a rule of its own. -/
def foodOverOther : Precedence :=
  { prevails := "food-company-sale-to-caterer", over := "wholesale-other-sale",
    basis := [caterer50] }

/-- The resolution on cooperatives before that of 2016 comes first too, if it had such a rule. -/
def coopEarlyOverBulk : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale", basis := [coopEarlier] }

/-- The resolution on cooperatives before that of 2016 comes first too, if it had such a rule. -/
def coopEarlyOverOther : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale-other-sale",
    basis := [coopEarlier] }

/-- What state entities sell to catering cooperatives has a rule of its own. -/
def coopCatererOverBulk : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale", basis := [coopSeller2016] }

/-- What state entities sell to catering cooperatives has a rule of its own. -/
def coopCatererOverOther : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale-other-sale",
    basis := [coopSeller2016] }

/-- What state entities sell to catering cooperatives has a rule of its own. -/
def coopCatererLateOverBulk : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale", basis := [coopSeller2019] }

/-- What state entities sell to catering cooperatives has a rule of its own. -/
def coopCatererLateOverOther : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "wholesale-other-sale",
    basis := [coopSeller2019] }

/-- What state suppliers sell to self-employed caterers has a rule of its own. -/
def catererOverPublic : Precedence :=
  { prevails := "sale-to-self-employed-caterer", over := "not-to-the-population",
    basis := [caterer35] }

/-- What state entities sell to catering cooperatives has a rule of its own. -/
def coopCatererOverPublic : Precedence :=
  { prevails := "sale-to-catering-cooperative", over := "not-to-the-population",
    basis := [coopSeller2019] }

/-- The budget law applies the tax to nobody on these sales. -/
def suspendedOverVenture2013 : Precedence :=
  { prevails := "not-applied-in-the-year", over := "earlier-foreign-investment",
    basis := [suspended2013] }

/-- The budget law applies the tax to nobody on these sales. -/
def suspendedOverVenture2014 : Precedence :=
  { prevails := "not-applied-in-the-year", over := "earlier-foreign-investment",
    basis := [suspended2014] }

/-- The special regime of foreign investment comes before the rules for sellers in general. -/
def ventureOverLaw : Precedence :=
  { prevails := "earlier-foreign-investment", over := "rate-in-ley-113", basis := [ventureTaxes] }

/-- The special regime of foreign investment comes before the rules for sellers in general. -/
def ventureOverNone : Precedence :=
  { prevails := "earlier-foreign-investment", over := "no-rate-in-the-text",
    basis := [ventureTaxes] }

/-- The special regime of foreign investment comes before the rules for sellers in general. -/
def ventureOverFarm : Precedence :=
  { prevails := "earlier-foreign-investment", over := "farm-products", basis := [ventureTaxes] }

/-- The special regime of foreign investment comes before the rules for sellers in general. -/
def ventureOverConvertible : Precedence :=
  { prevails := "earlier-foreign-investment", over := "convertible-pesos-other-seller",
    basis := [ventureTaxes] }

/-- Resolución 345/2015 has nobody pay the tax on these sales. -/
def exemptOverVenture2015 : Precedence :=
  { prevails := "wholesale-other-sale", over := "earlier-foreign-investment",
    basis := [bulkFree2015] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverConvertible : Precedence :=
  { prevails := "earlier-foreign-investment", over := "convertible-pesos-other-seller",
    basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverLaw : Precedence :=
  { prevails := "earlier-foreign-investment", over := "rate-in-ley-113", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverMinister : Precedence :=
  { prevails := "earlier-foreign-investment", over := "rate-in-ley-113-or-of-the-minister",
    basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverNone : Precedence :=
  { prevails := "earlier-foreign-investment", over := "no-rate-in-the-text",
    basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverFarm : Precedence :=
  { prevails := "earlier-foreign-investment", over := "farm-products", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverWest : Precedence :=
  { prevails := "earlier-foreign-investment", over := "farm-products-artemisa-mayabeque",
    basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverBulk : Precedence :=
  { prevails := "earlier-foreign-investment", over := "wholesale", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverOther : Precedence :=
  { prevails := "earlier-foreign-investment", over := "wholesale-other-sale",
    basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverDigital : Precedence :=
  { prevails := "earlier-foreign-investment", over := "digital-channels", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverForeign : Precedence :=
  { prevails := "earlier-foreign-investment", over := "foreign-currency", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverGeneral : Precedence :=
  { prevails := "earlier-foreign-investment", over := "general-rate", basis := [ventureKeep] }

/-- What Ley 118/2014 keeps for these sellers comes before the rules for sellers in general. -/
def laterOverPublic : Precedence :=
  { prevails := "earlier-foreign-investment", over := "not-to-the-population",
    basis := [ventureKeep] }

/-- In 2013, the year of Ley 114/2012: the rates in Cuban pesos are the minister's. -/
def in2013 : Rule Local Answer :=
  { inForce := { start := { year := 2013, month := 1, day := 1 },
                 stop := some { year := 2013, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, force2013, kept, sold2013, minister2013, minrules2013,
            term2013, gradual, onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2013] }
    exceptions := [quotaEarly, suspend2013, coopTwoRules2013, coopTen2013, lawTen2013, noRate2013,
      farm2013Open, coopSale2013, venture2013]
    precedence := [farmOverLaw, suspendedOverVenture2013, ventureOverLaw, ventureOverNone,
      ventureOverFarm] }

/-- From 1 January to 24 March 2014, in the year of Ley 117/2013 and with Ley 77/1995 in force: the
rates in Cuban pesos are the minister's. -/
def early2014 : Rule Local Answer :=
  { inForce := { start := { year := 2014, month := 1, day := 1 },
                 stop := some { year := 2014, month := 3, day := 24 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, minister2014, minrules2014, term2014, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2014] }
    exceptions := [quotaEarly, suspend2014, coopTwoRules2014, coopTen2014, convertible2014,
      convertibleOther2014, lawTen2014, noRate2014, farm2014Open, coopSale2013, venture2014]
    precedence := [farmOverLaw, suspendedOverVenture2014, ventureOverLaw, ventureOverNone,
      ventureOverFarm, ventureOverConvertible] }

/-- From 25 March to 27 June 2014, with Resolución 159/2014 made and Ley 77/1995 in force: the rates
in Cuban pesos are the minister's. -/
def spring2014 : Rule Local Answer :=
  { inForce := { start := { year := 2014, month := 3, day := 25 },
                 stop := some { year := 2014, month := 6, day := 27 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, minister2014, minrules2014, term2014, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2014] }
    exceptions := [quotaEarly, suspend2014, coopTwoRules2014, coopTen2014, convertible2014,
      convertibleOther2014, lawTen2014, noRate2014, farm2014Open, catererSale2014,
      coopSale2013, venture2014]
    precedence := [farmOverLaw, suspendedOverVenture2014, ventureOverLaw, ventureOverNone,
      ventureOverFarm, ventureOverConvertible] }

/-- From 28 June to 31 December 2014, with Ley 118/2014 in force: the rates in Cuban pesos are the
minister's. -/
def late2014 : Rule Local Answer :=
  { inForce := { start := { year := 2014, month := 6, day := 28 },
                 stop := some { year := 2014, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, minister2014, minrules2014, term2014, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2014] }
    exceptions := [quotaEarly, suspend2014, coopTwoRules2014, coopTen2014, convertible2014,
      convertibleOther2014, lawTen2014, noRate2014, farm2014Open, catererSale2014,
      coopSale2013, ventureLater]
    precedence := [farmOverLaw, suspendedOverVenture2014, laterOverConvertible, laterOverLaw,
      laterOverNone, laterOverFarm] }

/-- In 2015, the year of Ley 119/2014: the rates in Cuban pesos are the minister's. -/
def in2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 1, day := 1 },
                 stop := some { year := 2015, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, sold2015, minister2015, minrules2015, term2015, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2015] }
    exceptions := [quotaEarly, coopTen2015, convertible2015, convertibleOther2015, wholesale2015,
      lawTen2015, lawOrMinister2015, noRate2015, wholesaleOther2015, farm2015Open, catererSale2015,
      coopSale2015, ventureLater]
    precedence := [farmOverMinister, catererEarlyOverBulk, catererEarlyOverOther,
      coopEarlyOverBulk, coopEarlyOverOther, exemptOverVenture2015, laterOverConvertible,
      laterOverLaw, laterOverMinister, laterOverNone, laterOverFarm, laterOverBulk] }

/-- From 1 January to 1 May 2016, in the year of Ley 120/2015: the rates in Cuban pesos are the
minister's. -/
def early2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 1, day := 1 },
                 stop := some { year := 2016, month := 5, day := 1 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, sold2016, minister2016, minrules2016, term2016, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2016] }
    exceptions := [quotaEarly, coopTen2016, convertible2016, convertibleOther2016, wholesale2016,
      wholesaleOther2016, lawTen2016, lawOrMinister2016, noRate2016, farm2016Open, catererSale2015,
      coopSale2015, ventureLater]
    precedence := [farmOverMinister, catererEarlyOverBulk, catererEarlyOverOther,
      coopEarlyOverBulk, coopEarlyOverOther, laterOverConvertible, laterOverLaw, laterOverMinister,
      laterOverNone, laterOverFarm, laterOverBulk, laterOverOther] }

/-- From 2 May to 31 December 2016, with Resolución 124/2016 in force: the rates in Cuban pesos are
the minister's. -/
def late2016 : Rule Local Answer :=
  { inForce := { start := { year := 2016, month := 5, day := 2 },
                 stop := some { year := 2016, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person."
        basis := [salesTax, servicesTax, sold2016, minister2016, minrules2016, term2016, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2016] }
    exceptions := [quotaEarly, coopTen2016, convertible2016, convertibleOther2016, wholesale2016,
      wholesaleOther2016, lawTen2016, lawOrMinister2016, noRate2016, farm2016Open, catererSale2015,
      coopSale2016, ventureLater]
    precedence := [farmOverMinister, catererEarlyOverBulk, catererEarlyOverOther,
      coopCatererOverBulk, coopCatererOverOther,
      laterOverConvertible, laterOverLaw, laterOverMinister, laterOverNone, laterOverFarm,
      laterOverBulk, laterOverOther] }

/-- From 1 January to 9 July 2017, in the year of Ley 122/2016: the rates in Cuban pesos are the
minister's. -/
def early2017 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 1, day := 1 },
                 stop := some { year := 2017, month := 7, day := 9 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2017, minister2017, minrules2017, term2017, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2017] }
    exceptions := [quotaEarly, coopTen2017, convertible2017, convertibleOther2017, wholesale2017,
      wholesaleOther2017, gastronomic2017, lawTen2017, lawOrMinister2017, noRate2017, farm2017Open,
      coopSale2016, catererSale, foodSaleOpen, ventureLater]
    precedence := [farmOverMinister, coopCatererOverBulk, coopCatererOverOther, catererOverBulk,
      catererOverOther, foodOverBulk, foodOverOther, laterOverConvertible, laterOverLaw,
      laterOverMinister, laterOverNone, laterOverFarm, laterOverBulk, laterOverOther] }

/-- From 10 July to 31 December 2017, with Resolución 434/2017 in force: the rates in Cuban pesos
are the minister's. -/
def late2017 : Rule Local Answer :=
  { inForce := { start := { year := 2017, month := 7, day := 10 },
                 stop := some { year := 2017, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2017, minister2017, minrules2017, term2017, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2017] }
    exceptions := [quotaEarly, coopTen2017, convertible2017, convertibleOther2017, wholesale2017,
      wholesaleOther2017, gastronomic2017, lawTen2017, lawOrMinister2017, noRate2017, farm2017Open,
      coopSale2016, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, coopCatererOverBulk, coopCatererOverOther, catererOverBulk,
      catererOverOther, foodOverBulk, foodOverOther, laterOverConvertible, laterOverLaw,
      laterOverMinister, laterOverNone, laterOverFarm, laterOverBulk, laterOverOther] }

/-- From 1 January to 2 October 2018, in the year of Ley 125/2017: the rates in Cuban pesos are the
minister's. -/
def early2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 1, day := 1 },
                 stop := some { year := 2018, month := 10, day := 2 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2018, minister2018, minrules2018, term2018, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2018] }
    exceptions := [quotaEarly, coopTen2018, convertible2018, convertibleOther2018, wholesale2018,
      wholesaleOther2018, gastronomic2018, lawTen2018, lawOrMinister2018, noRate2018, farm2018Open,
      coopSale2016, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, coopCatererOverBulk, coopCatererOverOther, catererOverBulk,
      catererOverOther, foodOverBulk, foodOverOther, laterOverConvertible, laterOverLaw,
      laterOverMinister, laterOverNone, laterOverFarm, laterOverBulk, laterOverOther] }

/-- From 3 October to 31 December 2018, with Resolución 86/2018 in force: the rates in Cuban pesos
are the minister's. -/
def late2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 10, day := 3 },
                 stop := some { year := 2018, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2018, minister2018, minrules2018, term2018, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2018] }
    exceptions := [quotaEarly, coopTen2018, convertible2018, convertibleOther2018, wholesale2018,
      wholesaleOther2018, gastronomic2018, lawTen2018, lawOrMinister2018, noRate2018, farm2018Open,
      farmLaterWest, farmPersonWest, acopioSale, coopSale2016, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, westOverFarm, westPersonOverFarm, westPersonOverMinister,
      coopCatererOverBulk, coopCatererOverOther, catererOverBulk, catererOverOther, foodOverBulk,
      foodOverOther, laterOverConvertible, laterOverLaw, laterOverMinister, laterOverNone,
      laterOverFarm, laterOverWest, laterOverBulk, laterOverOther] }

/-- From 1 January to 28 October 2019, in the year of Ley 126/2018: the rates in Cuban pesos are the
minister's. -/
def early2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 1, day := 1 },
                 stop := some { year := 2019, month := 10, day := 28 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2019, minister2019, minrules2019, term2019, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2019] }
    exceptions := [quotaEarly, coopTen2019, convertible2019, convertibleOther2019, wholesale2019,
      wholesaleOther2019, gastronomic2019, lawTen2019, lawOrMinister2019, noRate2019, farm2019Open,
      farmLaterWest, farmPersonWest, acopioSale, coopSale2016, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, westOverFarm, westPersonOverFarm, westPersonOverMinister,
      coopCatererOverBulk, coopCatererOverOther, catererOverBulk, catererOverOther, foodOverBulk,
      foodOverOther, laterOverConvertible, laterOverLaw, laterOverMinister, laterOverNone,
      laterOverFarm, laterOverWest, laterOverBulk, laterOverOther] }

/-- From 29 October to 31 December 2019, with Resolución 361/2019 in force: the rates in Cuban pesos
are the minister's. -/
def late2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 10, day := 29 },
                 stop := some { year := 2019, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2019, minister2019, minrules2019, term2019, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2019] }
    exceptions := [quotaEarly, coopTen2019, convertible2019, convertibleOther2019, wholesale2019,
      wholesaleOther2019, gastronomic2019, lawTen2019, lawOrMinister2019, noRate2019, farm2019Open,
      farmLaterWest, farmPersonWest, acopioSale, coopSale2019, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, westOverFarm, westPersonOverFarm, westPersonOverMinister,
      coopCatererLateOverBulk, coopCatererLateOverOther, catererOverBulk, catererOverOther,
      foodOverBulk, foodOverOther, laterOverConvertible, laterOverLaw, laterOverMinister,
      laterOverNone, laterOverFarm, laterOverWest, laterOverBulk, laterOverOther] }

/-- In 2020, the year of Ley 130/2019: the rates in Cuban pesos are the minister's. -/
def in2020 : Rule Local Answer :=
  { inForce := { start := { year := 2020, month := 1, day := 1 },
                 stop := some { year := 2020, month := 12, day := 31 } }
    general :=
      { name := "rate-of-the-minister"
        summary := "Goods sold retail in Cuban pesos by a legal person, or a service of one in \
          Cuban pesos."
        basis := [salesTax, servicesTax, sold2020, minister2020, minrules2020, term2020, gradual,
            onlyBudget, freeSales, freeGoods, freeFood]
        outcome := fun _ _ =>
          .undetermined [ministerial, freePrices, oneRate2020] }
    exceptions := [quotaEarly, coopTen2020, convertible2020, convertibleOther2020, wholesale2020,
      wholesaleOther2020, gastronomic2020, lawTen2020, lawOrMinister2020, noRate2020, farm2020Open,
      farmLaterWest, farmPersonWest, acopioSale, coopSale2019, catererSale, foodSale, ventureLater]
    precedence := [farmOverMinister, westOverFarm, westPersonOverFarm, westPersonOverMinister,
      coopCatererLateOverBulk, coopCatererLateOverOther, catererOverBulk, catererOverOther,
      foodOverBulk, foodOverOther, laterOverConvertible, laterOverLaw, laterOverMinister,
      laterOverNone, laterOverFarm, laterOverWest, laterOverBulk, laterOverOther] }

/-- From 1 to 14 January 2021, with Resolución 41/1997 still in force: whether its rates stand
beside the 10 per cent is open. -/
def start2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 1, day := 1 },
                 stop := some { year := 2021, month := 1, day := 14 } }
    general :=
      { name := "general-rate-or-earlier-rules"
        summary := "Goods sold retail in Cuban pesos by a legal person other than a cooperative \
          outside agriculture."
        basis := [general2021, term2021, freeSales, freeGoods, freeFood, freeEnd, salesTax,
            salesBase]
        outcome := fun _ _ =>
          .undetermined [exceptFree, endedRules] }
    exceptions := [quotaEarly, tenStart2021, beyond2021, farmStart2021, westStart2021,
      acopioStart2021, catererSale2021, coopSale2019, ventureLater]
    precedence := [catererOverPublic, coopCatererOverPublic, laterOverFarm, laterOverWest,
      laterOverGeneral, laterOverPublic] }

/-- From 15 January to 18 February 2021, in the year of Ley 137/2020: 10 per cent. -/
def early2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 1, day := 15 },
                 stop := some { year := 2021, month := 2, day := 18 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever the \
          currency; and every sale to which the budget law gives the same rate."
        basis := [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase,
            total2021, person2021]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quotaEarly, beyond2021, farmStart2021, westStart2021, acopioStart2021,
      catererSale2021, coopSale2019, ventureLater]
    precedence := [catererOverPublic, coopCatererOverPublic, laterOverFarm, laterOverWest,
      laterOverPublic] }

/-- From 19 February to 17 September 2021, with Resolución 21/2021 in force: 10 per cent. -/
def middle2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 2, day := 19 },
                 stop := some { year := 2021, month := 9, day := 17 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever the \
          currency; and every sale to which the budget law gives the same rate."
        basis := [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase,
            total2021, person2021]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quotaEarly, beyond2021, farmTen2021, catererSale2021, coopSale2019, ventureLater]
    precedence := [catererOverPublic, coopCatererOverPublic, laterOverFarm, laterOverPublic] }

/-- From 18 September to 31 December 2021, with article 60 of Ley 113/2012 in its second wording: 10
per cent. -/
def late2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 9, day := 18 },
                 stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever the \
          currency; and every sale to which the budget law gives the same rate."
        basis := [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase,
            total2021, person2021]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quotaLate, beyondLate2021, smallLate2021, farmTen2021, catererSale2021,
      ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverPublic] }

/-- In 2022, the year of Ley 144/2021: 10 per cent. -/
def in2022 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 1, day := 1 },
                 stop := some { year := 2022, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever the \
          currency; and every sale to which the budget law gives the same rate."
        basis := [general2022, term2022, salesTax, servicesTax, salesBase, servicesBase,
            total2022, person2022, associative2022]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2022, term2022, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quotaLate, digitalIn2022, beyond2022, small2022, farmTen2022, catererSale2022,
      ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverDigital, laterOverPublic] }

/-- In 2023, the year of Ley 157/2022: 10 per cent. -/
def in2023 : Rule Local Answer :=
  { inForce := { start := { year := 2023, month := 1, day := 1 },
                 stop := some { year := 2023, month := 12, day := 31 } }
    general :=
      { name := "general-rate"
        summary := "Retail goods, or a service to the population, by a legal person, whatever the \
          currency; and every sale to which the budget law gives the same rate."
        basis := [general2023, term2023, salesTax, servicesTax, salesBase, servicesBase,
            total2023, person2023, associative2023]
        outcome := fun _ _ =>
          .determined { rate := { num := 10, den := 100 } }
            [general2023, term2023, salesTax, servicesTax, salesBase, servicesBase] }
    exceptions := [quota2023, digitalIn2023, beyond2023, farmTen2023, catererSale2023, ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverDigital, laterOverPublic] }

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
    exceptions := [quota2024, beyondEarly2024, farmTenEarly2024, catererSale2024, ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverPublic] }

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
    exceptions := [beyondLate2024, farmTenLate2024, catererSale2024, ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverPublic] }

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
    exceptions := [foreignIn2025, foreignOwn2025, beyond2025, farmTen2025, catererSale2025,
      ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverForeign, laterOverPublic] }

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
    exceptions := [foreignIn2026, foreignOwn2026, beyond2026, farmTen2026, catererSale2026,
      ventureLater]
    precedence := [catererOverPublic, laterOverFarm, laterOverForeign, laterOverPublic] }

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
    exceptions := [tenAfter, ventureLater]
    precedence := [laterOverLaw] }

/-- Cuba's standard rate of consumption tax cell. The standard sale is of goods, retail, in Cuban
pesos, by a legal person. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2013, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { seller := .company, supply := .goods, money := .pesos, wholesale := false,
        direct := false, digital := false, simplified := false }
    versions := [in2013, early2014, spring2014, late2014, in2015, early2016, late2016, early2017,
      late2017, early2018, late2018, early2019, late2019, in2020, start2021, early2021, middle2021,
      late2021, in2022, in2023, early2024, late2024, in2025, in2026, from2027] }

end OWL.World.CU.Cells.TaxVatStandardRate
