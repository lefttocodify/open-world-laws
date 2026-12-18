import OWL.World.ES.Cells.GovJudiciaryJudgeSelection.Local

/-!
# Spain's judge selection: the encoding

Article 117 of the Constitution makes judges irremovable, and lets them be separated, suspended,
transferred or retired only for a cause the law sets. Article 122 leaves their status, and the
powers of the Consejo General del Poder Judicial over appointments and discipline, to the organic
law of the judiciary. Until 31 January 1980 the earlier laws on the judiciary, which the text
mirror does not hold, governed how a judge was chosen and served.

From 1 February 1980 the Organic Law 1/1980 has the Consejo appoint Jueces by Real Orden, with
immediate effect, and keeps the earlier laws for the rest of the regime of appointments. So until
2 July 1985 no other body confirms the appointment, and the other four parts stay a gap. Until the
first Consejo was constituted, the earlier bodies kept their powers under the earlier laws: a day
before that is an exception on a local fact, with every part a gap. A Magistrado's appointment is
an agreement of the Consejo that the King signs by Real Despacho, and the plenary appoints the
Magistrados of the Tribunal Supremo from those who applied or accept: two exceptions more.

From 3 July 1985 the Organic Law 6/1985 has a Juez enter the Carrera Judicial by an open
competitive examination. The Consejo names its board until 23 December 2000, and the Comisión de
Selección calls it from 24 December 2000. The Consejo appoints by order those who pass the
selection course that follows. A judge loses the post only for a cause the law sets, on the
Consejo's decision, after the Ministerio Fiscal and the court's Sala de Gobierno have reported.

A judge serves to a retirement age. A transitional provision sets seventy until the end of 1986,
sixty-nine in 1987 and sixty-eight in 1988. The Organic Law 7/1988 replaced that schedule from 1
January 1989, with sixty-eight, and the text mirror holds its provision only from 1 March 1989: so
the age is a gap in January and February 1989, and sixty-eight from 1 March 1989 until article
386 sets seventy from 22 November 1992. Another transitional provision sets seventy-two until the
end of 2003 and seventy-one in 2004, and article 386's seventy applies again from 2005. From 1
October 2015 a judge may stay to seventy-two, on a request that binds the Consejo.

From 3 July 1985 the Act also sets other routes to the post, each an exception on a local fact: a
Juez promoted to Magistrado by seniority or by tests; a jurist who enters as Magistrado by
competition; from 9 December 1994, a member of the Carrera Fiscal who enters by the tests; a
Magistrado of the Tribunal Supremo; a jurist named to a Tribunal Superior de Justicia from a list
of three that the regional assembly presents; a former judge who asks to be rehabilitated; and a
candidate in tests or a competition called before the Act, which the earlier laws decide. The King
appoints each Magistrado by Real Decreto on the Consejo's proposal, and each class retires and is
removed as any judge is. From 31 March 2021 a Consejo in office past its term may not propose a
Magistrado of the Tribunal Supremo; whether it may propose a jurist from an assembly's list, or
grant a rehabilitation, is left to a person.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- Constitution, article 117.1: judges are irremovable. -/
def c117 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-117", version := "1978-12-29"
    language := "es"
    quote := "La justicia emana del pueblo y se administra en nombre del Rey por Jueces y \
      Magistrados integrantes del poder judicial, independientes, inamovibles, responsables y \
      sometidos únicamente al imperio de la ley." }

/-- Constitution, article 117.2: separation and retirement only for the causes the law sets. -/
def c117causes : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-117", version := "1978-12-29"
    language := "es"
    quote := "Los Jueces y Magistrados no podrán ser separados, suspendidos, trasladados ni \
      jubilados, sino por alguna de las causas y con las garantías previstas en la ley." }

/-- Constitution, article 122.1: the judges' status, left to the organic law. -/
def c122 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-122", version := "1978-12-29"
    language := "es"
    quote := "La ley orgánica del poder judicial determinará la constitución, funcionamiento y \
      gobierno de los Juzgados y Tribunales, así como el estatuto jurídico de los Jueces y \
      Magistrados de carrera, que formarán un Cuerpo único, y del personal al servicio de la \
      Administración de Justicia." }

/-- Constitution, article 122.2: the Consejo's functions over appointments, left to the organic
law. -/
def c122council : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-122", version := "1978-12-29"
    language := "es"
    quote := "El Consejo General del Poder Judicial es el órgano de gobierno del mismo. La ley \
      orgánica establecerá su estatuto y el régimen de incompatibilidades de sus miembros y sus \
      funciones, en particular en materia de nombramientos, ascensos, inspección y régimen \
      disciplinario." }

/-- Organic Law 1/1980, article 43: the Consejo appoints Jueces by Real Orden. -/
def council43 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-43", version := "1980-02-01"
    language := "es"
    quote := "Los nombramientos de Jueces se efectuarán por el Consejo, de Real Orden." }

/-- Organic Law 1/1980, article 44: the acts of the Consejo's organs take effect at once. -/
def council44 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-44", version := "1980-02-01"
    language := "es"
    quote := "Los actos de los distintos órganos que integran el Consejo General del Poder \
      Judicial serán inmediatamente ejecutivos sin perjuicio del régimen de impugnación previsto \
      en esta Ley." }

/-- Organic Law 1/1980, second transitional provision: the earlier laws keep the regime of
appointments, with the changes the provision lists. -/
def regime1980 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/disposicion-transitoria-segunda"
    version := "1980-02-01", language := "es"
    quote := "Sin perjuicio de su definitiva regulación en la Ley Orgánica del Poder Judicial, el \
      régimen de nombramientos, provisión de cargos y destinos y promoción de categoría de los \
      Jueces y Magistrados se regulará por las disposiciones contenidas en la vigente legislación \
      orgánica con las modificaciones siguientes:" }

/-- Organic Law 1/1980, sixth transitional provision: until the Consejo is constituted, the
earlier bodies act under the earlier laws. -/
def bodies1980 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/disposicion-transitoria-sexta"
    version := "1980-02-01", language := "es"
    quote := "Hasta la fecha de constitución del Consejo General del Poder Judicial continuarán \
      desempeñando sus funciones los actuales órganos, tanto de la Administración del Estado como \
      de gobierno de los Tribunales, competentes en las materias a que se refiere la presente Ley, \
      con arreglo a la legislación anterior." }

/-- Organic Law 1/1980, seventh transitional provision: the Consejo's organs take up their powers
on the day it is constituted. -/
def takeover1980 : Cite :=
  { source := "ES", provision := "boe-a-1980-720/disposicion-transitoria-septima"
    version := "1980-02-01", language := "es"
    quote := "Los órganos del Consejo General asumirán desde dicha fecha las competencias \
      establecidas en la presente Ley." }

/-- Organic Law 6/1985, article 301.1, in the wording of 3 July 1985: entry as Juez by open
examination. -/
def j301y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosuno", version := "1985-07-03"
    language := "es"
    quote := "se producirá mediante la superación de oposición libre" }

/-- Organic Law 6/1985, article 301.1, in the wording of 24 December 2000. -/
def j301y2000 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosuno", version := "2000-12-24"
    language := "es"
    quote := "se producirá mediante la superación de oposición libre" }

/-- Organic Law 6/1985, article 301.3, in the wording of 15 January 2003. -/
def j301y2003 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosuno", version := "2003-01-15"
    language := "es"
    quote := "se producirá mediante la superación de oposición libre" }

/-- Organic Law 6/1985, article 301.3, in the wording of 1 October 2015. -/
def j301y2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosuno", version := "2015-10-01"
    language := "es"
    quote := "se producirá mediante la superación de oposición libre" }

/-- Organic Law 6/1985, article 302.1, in the wording of 3 July 1985: who may sit the
examination. -/
def j302y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosdos", version := "1985-07-03"
    language := "es"
    quote := "Para concurrir a la oposición libre de acceso a" }

/-- Organic Law 6/1985, article 302.1, in the wording of 9 December 1994. -/
def j302y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosdos", version := "1994-12-09"
    language := "es"
    quote := "Para concurrir a la oposición libre de acceso a" }

/-- Organic Law 6/1985, article 302, in the wording of 15 January 2004. -/
def j302y2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosdos", version := "2004-01-15"
    language := "es"
    quote := "Para concurrir a la oposición libre de acceso a" }

/-- Organic Law 6/1985, article 305, in the wording of 3 July 1985: the Consejo names the
examining board. -/
def j305 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscinco", version := "1985-07-03"
    language := "es"
    quote := "El Tribunal será nombrado por el Consejo General del Poder Judicial." }

/-- Organic Law 6/1985, article 306.2, in the wording of 24 December 2000: the Comisión de
Selección calls the examination. -/
def j306y2000 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosseis", version := "2000-12-24"
    language := "es"
    quote := "realizándose la convocatoria por la Comisión de Selección prevista en el \
      apartado 1 del artículo 305, previa propuesta del Consejo General del Poder Judicial y del \
      Ministerio de Justicia" }

/-- Organic Law 6/1985, article 306.1, in the wording of 15 January 2004. -/
def j306y2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosseis", version := "2004-01-15"
    language := "es"
    quote := "realizándose la convocatoria por la Comisión de Selección prevista en el \
      apartado 1 del artículo 305, previa propuesta del Consejo General del Poder Judicial y del \
      Ministerio de Justicia" }

/-- Organic Law 6/1985, article 307.3, in the wording of 3 July 1985: the Consejo appoints by
order. -/
def j307y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossiete", version := "1985-07-03"
    language := "es"
    quote := "El nombramiento se extenderá por el Consejo General del Poder Judicial, \
      mediante orden" }

/-- Organic Law 6/1985, article 307.4, in the wording of 9 December 1994. -/
def j307y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossiete", version := "1994-12-09"
    language := "es"
    quote := "El nombramiento se extenderá por el Consejo General del Poder Judicial, \
      mediante orden" }

/-- Organic Law 6/1985, article 307.4, in the wording of 15 January 2004. -/
def j307y2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossiete", version := "2004-01-15"
    language := "es"
    quote := "El nombramiento se extenderá por el Consejo General del Poder Judicial, \
      mediante orden" }

/-- Organic Law 6/1985, article 307.7, in the wording of 29 December 2012. -/
def j307y2012 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossiete", version := "2012-12-29"
    language := "es"
    quote := "El nombramiento se extenderá por el Consejo General del Poder Judicial, \
      mediante orden" }

/-- Organic Law 6/1985, article 634.2, in the wording of 30 June 2013: the Consejo appoints judges
by order. -/
def j634 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreintaycuatro"
    version := "2013-06-30", language := "es"
    quote := "Los nombramientos de Jueces se efectuarán por el Consejo General del Poder Judicial \
      mediante Orden." }

/-- Organic Law 6/1985, article 378.1: judges are irremovable. -/
def j378 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentayocho"
    version := "1985-07-03", language := "es"
    quote := "Gozarán de inamovilidad los Jueces y Magistrados que desempeñen cargos judiciales." }

/-- Organic Law 6/1985, article 379.2, in the wording of 3 July 1985: separation after a file,
with the Ministerio Fiscal. -/
def j379y1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaynueve"
    version := "1985-07-03", language := "es"
    quote := "La separación en los casos previstos en las letras b), c), d) y e) del apartado \
      anterior se acordará previo expediente, con intervención del Ministerio Fiscal." }

/-- Organic Law 6/1985, article 379.2, in the wording of 9 December 1994. -/
def j379y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaynueve"
    version := "1994-12-09", language := "es"
    quote := "La separación en los casos previstos en las letras b), c), d) y e) del apartado \
      anterior se acordará previo expediente, con intervención del Ministerio Fiscal." }

/-- Organic Law 6/1985, article 388: the file of separation has the reports of the Ministerio
Fiscal and the Sala de Gobierno, and the Consejo resolves it. -/
def j388 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentayocho"
    version := "1985-07-03", language := "es"
    quote := "Los procedimientos de separación, traslado, jubilación por incapacidad permanente y \
      rehabilitación se formarán con audiencia del interesado e informe del Ministerio Fiscal y de \
      la Sala de Gobierno respectiva, sin perjuicio de las demás justificaciones que procedan, y \
      se resolverán por el Consejo General del Poder Judicial." }

/-- Organic Law 6/1985, article 386.1, in the wording of 22 November 1992: retirement at
seventy. -/
def j386y1992 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentayseis"
    version := "1992-11-22", language := "es"
    quote := "La jubilación por edad de los Jueces y Magistrados es forzosa y se decretará con la \
      antelación suficiente para que el cese en la función se produzca efectivamente al cumplir \
      la edad de setenta años." }

/-- Organic Law 6/1985, article 386.1, first paragraph, in the wording of 1 October 2015. -/
def j386y2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentayseis"
    version := "2015-10-01", language := "es"
    quote := "La jubilación por edad de los Jueces y Magistrados es forzosa y se decretará con la \
      antelación suficiente para que el cese en la función se produzca efectivamente al cumplir \
      la edad de setenta años." }

/-- Organic Law 6/1985, article 386.1, second paragraph, in the wording of 1 October 2015: a
judge's request to stay to seventy-two binds the Consejo. -/
def j386extend : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentayseis"
    version := "2015-10-01", language := "es"
    quote := "No obstante, podrán solicitar con dos meses de antelación a dicho momento la \
      prolongación de la permanencia en el servicio activo hasta que cumplan como máximo setenta \
      y dos años de edad. Dicha solicitud vinculará al Consejo General del Poder Judicial quien \
      solo podrá denegarla cuando el solicitante no cumpla el requisito de edad o cuando \
      presentase la solicitud fuera del plazo indicado." }

/-- Organic Law 6/1985, transitional provision 28.1, in the wording of 3 July 1985: judges retire
by a transitional schedule. -/
def t28 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-vigesima-octava"
    version := "1985-07-03", language := "es"
    quote := "Los Magistrados del Tribunal Supremo, Magistrados, Jueces y Fiscales se jubilarán de \
      acuerdo con el siguiente régimen transitorio:" }

/-- Transitional provision 28.1: the first retirements, on 1 January 1986. -/
def t28first : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-vigesima-octava"
    version := "1985-07-03", language := "es"
    quote := "El 1 de enero de 1986, los que hayan cumplido setenta años." }

/-- Transitional provision 28.1: seventy during 1986. -/
def t28y1986 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-vigesima-octava"
    version := "1985-07-03", language := "es"
    quote := "Durante 1986, los que vayan cumpliendo setenta años." }

/-- Transitional provision 28.1: sixty-nine during 1987. -/
def t28y1987 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-vigesima-octava"
    version := "1985-07-03", language := "es"
    quote := "Durante 1987, los que vayan cumpliendo sesenta y nueve años." }

/-- Transitional provision 28.1: sixty-eight during 1988. -/
def t28y1988 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-vigesima-octava"
    version := "1985-07-03", language := "es"
    quote := "Durante 1988, los que vayan cumpliendo sesenta y ocho años." }

/-- Organic Law 7/1988, first additional provision, in the wording of 1 March 1989: the schedule
of transitional provision 28.1 from 1 January 1989. -/
def l88 : Cite :=
  { source := "ES", provision := "boe-a-1988-29621/disposicion-adicional-primera"
    version := "1989-03-01", language := "es"
    quote := "El régimen transitorio de jubilación forzosa por edad de los Magistrados del \
      Tribunal Supremo, Magistrados, Jueces y Fiscales establecido en la disposición transitoria \
      28.1 de la Ley Orgánica 6/1985, de 1 de julio, del Poder Judicial, aplicable a partir del 1 \
      de enero de 1989, será el siguiente:" }

/-- The first additional provision: sixty-eight from 1 January 1989. -/
def l88y68 : Cite :=
  { source := "ES", provision := "boe-a-1988-29621/disposicion-adicional-primera"
    version := "1989-03-01", language := "es"
    quote := "A partir de dicha fecha el personal mencionado se irá jubilando a medida que vaya \
      cumpliendo sesenta y ocho años de edad." }

/-- Organic Law 6/1985, transitional provision 36, in the wording of 24 December 2000:
seventy-two until the end of 2003. -/
def t36y2003 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-trigesima-sexta"
    version := "2000-12-24", language := "es"
    quote := "Hasta el 31 de diciembre de 2003, la jubilación por edad de los Jueces y \
      Magistrados prevista en el artículo 386.1 se fija en los setenta y dos años." }

/-- Transitional provision 36: seventy-one until the end of 2004. -/
def t36y2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-trigesima-sexta"
    version := "2000-12-24", language := "es"
    quote := "Hasta el 31 de diciembre de 2004, la jubilación por edad de los Jueces y \
      Magistrados se fija en los setenta y un años." }

/-- Organic Law 1/1980, article 43, first sentence: the King signs, by Real Despacho, the Consejo's
agreements appointing Presidents and Magistrados. -/
def council43m : Cite :=
  { source := "ES", provision := "boe-a-1980-720/articulo-43", version := "1980-02-01"
    language := "es"
    quote := "Adoptarán la forma del Real Despacho firmado por el Rey y que deberá refrendar el \
      Ministro de Justicia, los acuerdos del Consejo General sobre nombramiento de Presidentes y \
      Magistrados." }

/-- Organic Law 1/1980, second transitional provision, paragraph Uno: the plenary appoints the
Magistrados of the Tribunal Supremo from those who applied or accept. -/
def regimeUno : Cite :=
  { source := "ES", provision := "boe-a-1980-720/disposicion-transitoria-segunda"
    version := "1980-02-01", language := "es"
    quote := "Los nombramientos de los Presidentes de Sala y Magistrados del Tribunal Supremo o de \
      quienes ostenten estas mismas categorías orgánicas, así como los de Presidentes de Audiencia \
      Territorial, serán acordados por el Pleno del Consejo General entre quienes, reuniendo los \
      requisitos legalmente establecidos, tuvieren dirigida petición a la Sección de Calificación \
      o, en caso contrario, aceptasen previamente dichos nombramientos." }

/-- Organic Law 6/1985, article 301.1, in the wording of 9 December 1994. -/
def j301y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosuno", version := "1994-12-09"
    language := "es"
    quote := "se producirá mediante la superación de oposición libre" }

/-- Organic Law 6/1985, article 305, in the wording of 9 December 1994. -/
def j305y1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscinco", version := "1994-12-09"
    language := "es"
    quote := "El Tribunal será nombrado por el Consejo General del Poder Judicial." }

/-- Organic Law 6/1985, article 304.2, in the wording of 24 December 2000: the Comisión de
Selección names the board of the open examination. -/
def commission2000 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscuatro", version := "2000-12-24"
    language := "es"
    quote := "El nombramiento de los miembros del Tribunal, a que se refiere el número anterior, \
      será realizado por la Comisión de Selección" }

/-- Organic Law 6/1985, article 307.7, in the wording of 18 January 2019. -/
def j307y2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossiete", version := "2019-01-18"
    language := "es"
    quote := "El nombramiento se extenderá por el Consejo General del Poder Judicial, \
      mediante orden" }

/-- Organic Law 6/1985, article 316.2, in its one wording: the King appoints Magistrados by Real
Decreto, on the Consejo's proposal. -/
def j316 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosdieciseis", version := "1985-07-03"
    language := "es"
    quote := "Los Magistrados y los Presidentes serán nombrados por Real Decreto, a propuesta de \
      dicho Consejo." }

/-- Organic Law 6/1985, article 311.1, in the wording of 3 July 1985: two of every four vacancies
of Magistrado go to the Jueces first on the list. -/
def promotion1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1985-07-03"
    language := "es"
    quote := "dos se proveerán con los Jueces que ocuparen el primer lugar en el escalafón dentro \
      de esta categoría" }

/-- Article 311.1, in the wording of 9 December 1994: the same, by promotion. -/
def promotion1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1994-12-09"
    language := "es"
    quote := "dos se proveerán mediante ascenso con los Jueces que ocuparan el primer lugar en el \
      escalafón dentro de esta categoría" }

/-- Article 311.1, in the wording of 15 January 2004. -/
def promotion2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2004-01-15"
    language := "es"
    quote := "dos se proveerán mediante ascenso con los jueces que ocuparan el primer lugar en el \
      escalafón dentro de esta categoría" }

/-- Article 311.1, in the wording of 5 November 2009. -/
def promotion2009 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2009-11-05"
    language := "es"
    quote := "dos darán lugar al ascenso de los Jueces que ocupen el primer lugar en el escalafón \
      dentro de esta categoría" }

/-- Article 311.1, in the wording of 1 October 2015. -/
def promotion2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2015-10-01"
    language := "es"
    quote := "dos darán lugar al ascenso de los Jueces que ocupen el primer lugar en el escalafón \
      dentro de esta categoría" }

/-- Article 311.1, in the wording of 18 January 2019. -/
def promotion2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2019-01-18"
    language := "es"
    quote := "dos darán lugar al ascenso de los Jueces que ocupen el primer lugar en el escalafón \
      dentro de esta categoría" }

/-- Article 311.1, in the wording of 3 July 1985: the third vacancy, by tests among Jueces. -/
def third1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1985-07-03"
    language := "es"
    quote := "la tercera, por medio de pruebas selectivas en los ordenes jurisdiccionales civil y \
      penal, y de especialización en los ordenes contencioso-administrativo y social entre Jueces" }

/-- Article 311.1, in the wording of 9 December 1994. -/
def third1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1994-12-09"
    language := "es"
    quote := "La tercera vacante se proveerá por medio de pruebas selectivas en los órdenes \
      jurisdiccionales civil y penal, y de especialización en los órdenes \
      contencioso-administrativo y social entre Jueces." }

/-- Article 311.1, in the wording of 15 January 2004. -/
def third2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2004-01-15"
    language := "es"
    quote := "La tercera vacante se proveerá, entre jueces, por medio de pruebas selectivas en los \
      órdenes jurisdiccionales civil y penal, y de especialización en los órdenes \
      contencioso-administrativo y social." }

/-- Article 311.1, in the wording of 5 November 2009: the specialisation tests add commercial law.
-/
def third2009 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2009-11-05"
    language := "es"
    quote := "La tercera vacante se proveerá, entre Jueces, por medio de pruebas selectivas en los \
      órdenes jurisdiccionales civil y penal, y de especialización en los órdenes \
      contencioso-administrativo, social y mercantil." }

/-- Article 311.1, in the wording of 1 October 2015. -/
def third2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2015-10-01"
    language := "es"
    quote := "La tercera vacante se proveerá, entre Jueces, por medio de pruebas selectivas en los \
      órdenes jurisdiccionales civil y penal, y de especialización en los órdenes \
      contencioso-administrativo, social y mercantil." }

/-- Article 311.1, in the wording of 18 January 2019: the specialisation tests add violence
against women. -/
def third2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2019-01-18"
    language := "es"
    quote := "La tercera vacante se proveerá, entre jueces, por medio de pruebas selectivas en los \
      órdenes jurisdiccionales civil y penal, y de especialización en los órdenes \
      contencioso-administrativo y social, y en materia mercantil y de violencia sobre la mujer." }

/-- Article 311.1, in the wording of 3 July 1985: the fourth vacancy, by competition among jurists.
-/
def fourth1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1985-07-03"
    language := "es"
    quote := "y la cuarta, por concurso, entre juristas de reconocida competencia y con mas de \
      diez años de ejercicio profesional" }

/-- Article 311.1, in the wording of 9 December 1994. -/
def fourth1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1994-12-09"
    language := "es"
    quote := "La cuarta vacante se proveerá por concurso, entre juristas de reconocida competencia \
      y con más de diez años de ejercicio profesional." }

/-- Article 311.1, in the wording of 15 January 2004. -/
def fourth2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2004-01-15"
    language := "es"
    quote := "La cuarta vacante se proveerá por concurso, entre juristas de reconocida competencia \
      y con más de 10 años de ejercicio profesional" }

/-- Article 311.1, in the wording of 5 November 2009. -/
def fourth2009 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2009-11-05"
    language := "es"
    quote := "La cuarta vacante se proveerá por concurso entre juristas de reconocida competencia \
      y con más de diez años de ejercicio profesional" }

/-- Article 311.1, in the wording of 1 October 2015. -/
def fourth2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2015-10-01"
    language := "es"
    quote := "La cuarta vacante se proveerá por concurso entre juristas de reconocida competencia \
      y con más de diez años de ejercicio profesional" }

/-- Article 311.1, in the wording of 18 January 2019. -/
def fourth2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2019-01-18"
    language := "es"
    quote := "La cuarta vacante se proveerá por concurso entre juristas de reconocida competencia \
      y con más de diez años de ejercicio profesional" }

/-- Article 311.2, in the wording of 9 December 1994: members of the Carrera Fiscal enter by the
specialisation tests. -/
def fiscales1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "1994-12-09"
    language := "es"
    quote := "Podrán presentarse también a las pruebas de especialización en los órdenes \
      contencioso-administrativo y social los miembros de la Carrera Judicial con categoría de \
      Magistrado y, como forma de acceso a la Carrera Judicial, los de la Carrera Fiscal con al \
      menos un año de servicios efectivos." }

/-- Article 311.2, in the wording of 15 January 2004. -/
def fiscales2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2004-01-15"
    language := "es"
    quote := "Podrán presentarse también a las pruebas de especialización en los órdenes \
      contencioso-administrativo y social, los miembros de la Carrera Judicial con categoría de \
      magistrado y, como forma de acceso a la Carrera Judicial, los de la Carrera Fiscal" }

/-- Article 311.2, in the wording of 5 November 2009. -/
def fiscales2009 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2009-11-05"
    language := "es"
    quote := "Podrán presentarse también a las pruebas de especialización en los órdenes \
      contencioso-administrativo y social, los miembros de la Carrera Judicial con categoría de \
      magistrado y, como forma de acceso a la Carrera Judicial, los de la Carrera Fiscal" }

/-- Article 311.2, in the wording of 1 October 2015. -/
def fiscales2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2015-10-01"
    language := "es"
    quote := "Podrán presentarse también a las pruebas de especialización en los órdenes \
      contencioso-administrativo y social, los miembros de la Carrera Judicial con categoría de \
      magistrado y, como forma de acceso a la Carrera Judicial, los de la Carrera Fiscal" }

/-- Article 311.2, in the wording of 18 January 2019: the selective tests and the other
specialisation tests too. -/
def fiscales2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosonce", version := "2019-01-18"
    language := "es"
    quote := "Podrán presentarse también a las pruebas selectivas o de especialización en los \
      órdenes contencioso-administrativo, social, civil y penal y en las materias mercantil y de \
      violencia sobre la mujer, los miembros de la Carrera Judicial con categoría de magistrado y, \
      como forma de acceso a la Carrera Judicial, los de la Carrera Fiscal" }

/-- Article 313.6, in the wording of 3 July 1985: the board of the open examination decides the
competition among jurists. -/
def contest1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostrece", version := "1985-07-03"
    language := "es"
    quote := "El concurso será resuelto por el mismo Tribunal que haya de juzgar la oposición \
      libre." }

/-- Article 313, in the wording of 9 December 1994: the Consejo calls the competition, and the same
board decides it. -/
def contest1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostrece", version := "1994-12-09"
    language := "es"
    quote := "El concurso será resuelto por el mismo Tribunal que haya de juzgar la oposición \
      libre." }

/-- Article 313.1, in the wording of 9 December 1994: the Consejo calls the competition. -/
def call1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostrece", version := "1994-12-09"
    language := "es"
    quote := "La convocatoria, ajustada a las bases aprobadas, será efectuada al menos una vez \
      cada dos años por el Consejo General del Poder Judicial." }

/-- Article 313.1, in the wording of 15 January 2004: the Consejo calls the competitions and
approves their rules. -/
def contest2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostrece", version := "2004-01-15"
    language := "es"
    quote := "El Consejo General del Poder Judicial, al tiempo de convocar los concursos de \
      méritos a que se refiere el artículo 311, aprobará las bases a que deba sujetarse la \
      celebración de los mismos" }

/-- Article 313.1, in the wording of 1 October 2015. -/
def contest2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostrece", version := "2015-10-01"
    language := "es"
    quote := "El Consejo General del Poder Judicial, al tiempo de convocar los concursos de \
      méritos a que se refiere el artículo 311, aprobará las bases a que deba sujetarse la \
      celebración de los mismos" }

/-- Article 314, in the wording of 3 July 1985: the Consejo names the board of the tests. -/
def board1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscatorce", version := "1985-07-03"
    language := "es"
    quote := "El Tribunal de las pruebas selectivas, previstas en el artículo 312, será nombrado \
      por el Consejo General del Poder Judicial" }

/-- Article 314, in the wording of 9 December 1994. -/
def board1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscatorce", version := "1994-12-09"
    language := "es"
    quote := "El Tribunal de las pruebas selectivas previstas en el artículo 312 de esta Ley será \
      nombrado por el Consejo General del Poder Judicial" }

/-- Article 314, in the wording of 24 December 2000. -/
def board2000 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscatorce", version := "2000-12-24"
    language := "es"
    quote := "El Tribunal de las pruebas selectivas previstas en el artículo 312 de esta Ley será \
      nombrado por el Consejo General del Poder Judicial" }

/-- Article 314, in the wording of 1 October 2015. -/
def board2015 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscatorce", version := "2015-10-01"
    language := "es"
    quote := "El Tribunal de las pruebas selectivas previstas en el artículo 312 de esta Ley será \
      nombrado por el Consejo General del Poder Judicial" }

/-- Article 343, in the wording of 3 July 1985: four of every five Magistrados of the Tribunal
Supremo come from the Carrera, and the fifth from among lawyers and other jurists. -/
def seats1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscuarentaytres"
    version := "1985-07-03", language := "es"
    quote := "de cada cinco plazas de sus Magistrados, cuatro se proveerán entre miembros de la \
      Carrera Judicial con diez años, al menos, de servicios en la categoría de Magistrado y no \
      menos de veinte en la Carrera, y la quinta entre Abogados y otros juristas, todos ellos de \
      reconocida competencia." }

/-- Article 343, in the wording of 9 December 1994: four of every five from the Carrera; the
words stay in the wording of 6 August 2024. -/
def seats1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscuarentaytres"
    version := "1994-12-09", language := "es"
    quote := "de cada cinco plazas de sus Magistrados, cuatro se proveerán entre miembros de la \
      Carrera Judicial" }

/-- Article 345, in the wording of 3 July 1985: the jurists the Consejo finds of enough merit. -/
def merit1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscuarentaycinco"
    version := "1985-07-03", language := "es"
    quote := "Podrán ser nombrados Magistrados del Tribunal Supremo los abogados y juristas de \
      prestigio que, cumpliendo los requisitos exigidos para ello, reúnan méritos suficientes a \
      juicio del Consejo General del Poder Judicial" }

/-- Article 345, in the wording of 9 December 1994. -/
def merit1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientoscuarentaycinco"
    version := "1994-12-09", language := "es"
    quote := "Podrán ser nombrados Magistrados del Tribunal Supremo los Abogados y juristas de \
      prestigio que, cumpliendo los requisitos establecidos para ello, reúnan méritos suficientes \
      a juicio del Consejo General del Poder Judicial" }

/-- Article 127.3, in the wording of 3 July 1985: the plenary proposes the Magistrados of the
Tribunal Supremo. -/
def plenary1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "1985-07-03"
    language := "es"
    quote := "La propuesta de nombramiento de Presidentes de Sala y Magistrados del Tribunal \
      Supremo y cualesquiera otros discrecionales." }

/-- Article 127.3, in the wording of 9 December 1994. -/
def plenary1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "1994-12-09"
    language := "es"
    quote := "La propuesta de nombramiento de Presidentes de Sala y Magistrados del Tribunal \
      Supremo y cualesquiera otros discrecionales." }

/-- Article 127.3, in the wording of 7 May 2002. -/
def plenary2002 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2002-05-07"
    language := "es"
    quote := "La propuesta de nombramiento de Presidentes de Sala y Magistrados del Tribunal \
      Supremo y cualesquiera otros discrecionales." }

/-- Article 127.1, in the wording of 30 December 2004: the plenary proposes by three fifths of its
members. -/
def fifths2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "La propuesta de nombramiento por mayoría de tres quintos de sus miembros de:" }

/-- Article 127.1 c), in the wording of 30 December 2004: the Magistrados of the Tribunal Supremo
among them. -/
def supremeList2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "c) Los Presidentes de Sala y Magistrados del Tribunal Supremo, así como los \
      Presidentes de los Tribunales Superiores de Justicia de las Comunidades Autónomas." }

/-- Article 127.1, in the wording of 30 December 2004: the three fifths are of all twenty-one
members. -/
def base2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/acientoveintisiete", version := "2004-12-30"
    language := "es"
    quote := "Para el cómputo de la mayoría cualificada exigida en este apartado se tomará siempre \
      como base la totalidad de los veintiún miembros integrantes del Consejo General del Poder \
      Judicial, conforme a lo previsto en el artículo 111 de esta Ley." }

/-- Article 599.1.4.ª, in the wording of 30 June 2013: the plenary makes every appointment with a
margin of discretion. -/
def plenary2013 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosnoventaynueve"
    version := "2013-06-30", language := "es"
    quote := "Todos los nombramientos o propuestas de nombramientos y promociones que impliquen \
      algún margen de discrecionalidad o apreciación de méritos." }

/-- Article 326.2, in the wording of 18 January 2019: an open call for the Magistrados of the
Tribunal Supremo. -/
def call2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosveintiseis", version := "2019-01-18"
    language := "es"
    quote := "La provisión de Presidentes de las Audiencias, Tribunales Superiores de Justicia y \
      Audiencia Nacional y Presidentes de Sala y Magistrados del Tribunal Supremo se basará en una \
      convocatoria abierta" }

/-- Article 630.1, in the wording of 18 January 2019: the appointment of the Magistrados of the
Tribunal Supremo is one of the exceptions to the general majority. -/
def present2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2019-01-18"
    language := "es"
    quote := "cuando se trate del nombramiento de Presidentes de Sala y Magistrados del Tribunal \
      Supremo" }

/-- Article 630.1, in the wording of 18 January 2019: for those, three fifths of the members
present. -/
def fifths2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aseiscientostreinta", version := "2019-01-18"
    language := "es"
    quote := "en cuyo caso se requerirá una mayoría de tres quintos de los miembros presentes" }

/-- Article 330.3, in the wording of 3 July 1985: a jurist from the regional assembly's list of
three in the civil and criminal chamber of a Tribunal Superior de Justicia. -/
def seat1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "1985-07-03"
    language := "es"
    quote := "una de cada tres plazas se cubrirá con un jurista de reconocido prestigio con más de \
      diez años de ejercicio profesional en la Comunidad Autónoma, nombrados a propuesta del \
      Consejo General del Poder Judicial sobre una terna presentada por la asamblea legislativa" }

/-- Article 330.3, in the wording of 9 December 1994. -/
def seat1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "1994-12-09"
    language := "es"
    quote := "una de cada tres plazas se cubrirá con un jurista de reconocido prestigio con más de \
      diez años de ejercicio profesional en la Comunidad Autónoma, nombrados a propuesta del \
      Consejo General del Poder Judicial sobre una terna presentada por la asamblea legislativa" }

/-- Article 330.3, in the wording of 24 December 2000. -/
def seat2000 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "2000-12-24"
    language := "es"
    quote := "una de cada tres plazas se cubrirá con un jurista de reconocido prestigio con más de \
      diez años de ejercicio profesional en la Comunidad Autónoma, nombrados a propuesta del \
      Consejo General del Poder Judicial sobre una terna presentada por la asamblea legislativa" }

/-- Article 330.3, in the wording of 11 July 2003. -/
def seat2003 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "2003-07-11"
    language := "es"
    quote := "una de cada tres plazas se cubrirá con un jurista de reconocido prestigio con más de \
      diez años de ejercicio profesional en la Comunidad Autónoma, nombrados a propuesta del \
      Consejo General del Poder Judicial sobre una terna presentada por la asamblea legislativa" }

/-- Article 330.4, in the wording of 15 January 2004. -/
def seat2004 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "2004-01-15"
    language := "es"
    quote := "una de cada tres plazas se cubrirá por un jurista de reconocido prestigio con más de \
      10 años de ejercicio profesional en la comunidad autónoma, nombrado a propuesta del Consejo \
      General del Poder Judicial sobre una terna presentada por la Asamblea legislativa" }

/-- Article 330.4, in the wording of 5 November 2009. -/
def seat2009 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "2009-11-05"
    language := "es"
    quote := "una de cada tres plazas se cubrirá por un jurista de reconocido prestigio con más de \
      10 años de ejercicio profesional en la comunidad autónoma, nombrado a propuesta del Consejo \
      General del Poder Judicial sobre una terna presentada por la Asamblea legislativa" }

/-- Article 330.4, in the wording of 18 January 2019. -/
def seat2019 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreinta", version := "2019-01-18"
    language := "es"
    quote := "una de cada tres plazas se cubrirá por un jurista de reconocido prestigio con más de \
      10 años de ejercicio profesional en la comunidad autónoma, nombrado a propuesta del Consejo \
      General del Poder Judicial sobre una terna presentada por la Asamblea legislativa" }

/-- Article 331.2, in its one wording: such a jurist is a member of the Carrera Judicial for every
other purpose. -/
def member1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientostreintayuno", version := "1985-07-03"
    language := "es"
    quote := "A todos los demás efectos serán considerados miembros de la Carrera Judicial." }

/-- Article 380, in the wording of 3 July 1985: who lost the condition of judge for the first
three causes may ask the Consejo to be rehabilitated. -/
def rehabilitate1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochenta", version := "1985-07-03"
    language := "es"
    quote := "Los que hubieren perdido la condición de Juez o Magistrado por alguna de las causas \
      previstas en los apartados a), b) y c) del artículo 379 de esta ley, podrán solicitar del \
      Consejo General del Poder Judicial su rehabilitación." }

/-- Article 380, in the wording of 9 December 1994: and who lost it for a criminal sentence. -/
def rehabilitate1994 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochenta", version := "1994-12-09"
    language := "es"
    quote := "Quienes hubieren perdido la condición de Juez o Magistrado por cualquiera de las \
      causas previstas en los apartados a), b), c) y d) del artículo anterior, podrán solicitar \
      del Consejo General del Poder Judicial su rehabilitación, una vez obtenida la establecida en \
      el Código Penal, si procediere." }

/-- Article 381.1, in its one wording: the Consejo grants the rehabilitation. -/
def grant1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentayuno", version := "1985-07-03"
    language := "es"
    quote := "La rehabilitación se concederá por el Consejo General del Poder Judicial cuando se \
      acredite el cese definitivo o la inexistencia, en su caso, de la causa que dio lugar a la \
      separación, valorando las circunstancias de todo orden." }

/-- Article 323.1, in its one wording: one deemed to have renounced for not taking office may be
rehabilitated, at their request. -/
def request1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosveintitres", version := "1985-07-03"
    language := "es"
    quote := "La rehabilitación se acordará por el Consejo General, a solicitud del interesado." }

/-- Article 387.3, in its one wording: one retired for permanent incapacity may be rehabilitated.
-/
def incapacity1985 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientosochentaysiete"
    version := "1985-07-03", language := "es"
    quote := "Los jubilados por incapacidad permanente podrán ser rehabilitados y volver al \
      servicio activo si acreditaren haber desaparecido la causa que hubiere motivado la \
      jubilación." }

/-- Transitional provision 33, in its one wording: tests and competitions called before the
Judiciary Act are decided under the earlier laws. -/
def t33 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/disposicion-transitoria-trigesima-tercera"
    version := "1985-07-03", language := "es"
    quote := "Las pruebas selectivas y los concursos para ingresar en los Cuerpos a que se refiere \
      esta ley, para promoción interna o para provisión de vacantes, que estén convocadas a la \
      fecha de su entrada en vigor, serán resueltos por el órgano a quien correspondía la \
      resolución conforme a la legislación anterior." }

/-- Article 570 bis.1, in the wording of 31 March 2021: a Consejo in office past its term does only
what the article lists. -/
def limits2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Cuando, por no haberse producido su renovación en el plazo legalmente previsto, el \
      Consejo General del Poder Judicial entre en funciones según lo previsto en el apartado 2 del \
      artículo 570, la actividad del mismo se limitará a la realización de las siguientes \
      atribuciones:" }

/-- Article 570 bis.2, in the wording of 31 March 2021: and what the Consejo's own ordinary working
needs. -/
def ordinary2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Sin perjuicio de lo dispuesto en el apartado anterior, el Consejo en funciones podrá \
      realizar aquellas otras actuaciones que sean indispensables para garantizar el \
      funcionamiento ordinario del órgano." }

/-- Article 570 bis.1, in the wording of 31 March 2021: it takes part in the selection of judges.
-/
def selection2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Participar, en los términos legalmente previstos, en la selección de Jueces y \
      Magistrados." }

/-- Article 570 bis.1, in the wording of 31 March 2021: it decides regulated promotions,
administrative situations and discipline. -/
def matters2021 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aq", version := "2021-03-31", language := "es"
    quote := "Resolver lo que proceda en materia de formación y perfeccionamiento, provisión de \
      destinos, ascensos reglados, situaciones administrativas y régimen disciplinario de Jueces y \
      Magistrados." }

/-- The earlier laws on the judiciary, which the mirror does not hold. -/
def earlier : Blocker :=
  .gap "the Ley Provisional sobre Organización del Poder Judicial of 15 September 1870 and the Ley \
    Adicional a la Orgánica del Poder Judicial of 14 October 1882, with the other laws and \
    provisions that the repealing provision of the Organic Law 6/1985 names other than the \
    Organic Law 1/1980, so far as each was in force, which the text mirror does not hold"

/-- The provision that set the schedule of retirement for age from 1 January 1989, which the
mirror holds only from 1 March 1989. -/
def law1988 : Blocker :=
  .gap "the first additional provision of the Organic Law 7/1988, which that law's own final \
    provision brings into force on 1 January 1989 and which the mirror holds only from 1 March \
    1989, the day the publisher dates it"

/-- The laws before the Organic Law 1/1980 that set how a Magistrado was chosen, which the mirror
does not hold. -/
def magistrates1980 : Blocker :=
  .gap "the Ley Provisional sobre Organización del Poder Judicial of 15 September 1870 and the Ley \
    Adicional a la Orgánica del Poder Judicial of 14 October 1882, with the other laws and \
    provisions that the repealing provision of the Organic Law 6/1985 names other than the \
    Organic Law 1/1980, which set how a Magistrado was chosen before the Consejo's agreement that \
    article 43 of the Organic Law 1/1980 has the King sign by Real Despacho, and which the text \
    mirror does not hold"

/-- Who puts before the plenary the name of one who did not apply, from 1 February 1980. -/
def accepted1980 : Blocker :=
  .human regimeUno "o, en caso contrario, aceptasen previamente dichos nombramientos"
    "Who puts before the plenary the name of one who did not apply to the Sección de \
      Calificación: the second transitional provision of the Organic Law 1/1980 lets the plenary \
      appoint, besides those who applied, those who accept the appointment beforehand, and does \
      not say who proposes them, so a person would have to decide who the movers are."

/-- The Consejo's regulation on posts of discretionary appointment, which the mirror does not
hold. -/
def rules2010 : Blocker :=
  .gap "the Reglamento 1/2010 of the Consejo General del Poder Judicial, on filling the posts of \
    discretionary appointment in the courts, published as the gazette entry BOE-A-2010-3608, which \
    the pinned manifest gives as in force from 6 March 2010 to 25 December 2025, and which the \
    text mirror does not hold"

/-- Whether a Consejo past its term may propose a jurist from an assembly's list. -/
def listPastTerm : Blocker :=
  .human selection2021 "en la selección de Jueces y Magistrados"
    "Whether a Consejo in office past its term may propose a jurist from a regional assembly's \
      list of three: article 570 bis.1 limits it to the powers it lists, among them taking part in \
      the selection of Jueces and Magistrados, and a person would have to decide whether that \
      proposal is part of the selection."

/-- Whether a Consejo past its term may grant a rehabilitation. -/
def rehabilitationPastTerm : Blocker :=
  .human matters2021 "situaciones administrativas y régimen disciplinario"
    "Whether a Consejo in office past its term may grant a rehabilitation: article 570 bis.1 \
      limits it to the powers it lists, among them deciding on the administrative situations and \
      discipline of Jueces and Magistrados, and a person would have to decide whether a \
      rehabilitation is among them."

/-- The searches for who puts the names of Magistrados of the Tribunal Supremo before the
Consejo, from 30 December 2004 to 5 March 2010. -/
abbrev searches : List String :=
  ["text mirror, ES at 73bd99d, boe-a-1985-12666, every provision in the wordings in force on 30 \
    December 2004 and on 5 March 2010: candidat, solicit, convocatoria, petición, aspirante and \
    terna, in a paragraph that names the Tribunal Supremo",
   "text mirror, ES at 73bd99d, boe-a-1985-12666, the same wordings: Magistrados del Tribunal \
    Supremo, in a paragraph with propuesta or nombra"]

/-- Until 8 December 1994: a candidate applies to sit the open examination. -/
def entry1985 : Outcome Nomination :=
  .determined .application [j301y1985, j302y1985]

/-- Until 8 December 1994: the Consejo names the examining board, and appoints. -/
def appointment1985 : Outcome (List Step) :=
  .determined [.examination .judicialCouncil, .decision .judicialCouncil]
    [j301y1985, j305, j307y1985]

/-- Until 8 December 1994: no other body confirms the appointment. -/
def confirmation1985 : Outcome (List Step) :=
  .determined [] [j307y1985]

/-- Article 388: the report of the Ministerio Fiscal on the file, a consultation. -/
def fiscal : Step := .consultation (.other "Ministerio Fiscal")

/-- Article 388: the report of the court's Sala de Gobierno on the file, a consultation. -/
def sala : Step := .consultation (.other "Sala de Gobierno")

/-- Until 8 December 1994: separation for a cause the law sets, after the two reports, on the
Consejo's decision. -/
def removal1985 : Outcome (List Removal) :=
  .determined [.forCause [fiscal, sala, .decision .judicialCouncil]]
    [c117causes, j379y1985, j388]

/-- From 9 December 1994: separation for a cause the law sets, after the two reports, on the
Consejo's decision. -/
def removal1994 : Outcome (List Removal) :=
  .determined [.forCause [fiscal, sala, .decision .judicialCouncil]]
    [c117causes, j379y1994, j388]

/-- The King's decision, by Real Decreto on the Consejo's proposal (article 316.2). -/
def king : Step := .decision .headOfState

/-- At least three fifths of all the Consejo's members (article 127.1, from 30 December 2004). -/
def allFifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- At least three fifths of the members present (article 630.1, from 18 January 2019). -/
def presentFifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .membersPresent, bound := .atLeast }

/-- The term of every class from 3 July 1985: the age at which any judge must leave, on each day,
as the general branch of the version that holds the day gives it. -/
def serves : Date → Outcome Tenure := fun d =>
  if d.lt { year := 1987, month := 1, day := 1 } then
    .determined { retirement := some { years := 70 } } [c117, j378, t28, t28first, t28y1986]
  else if d.lt { year := 1988, month := 1, day := 1 } then
    .determined { retirement := some { years := 69 } } [c117, j378, t28, t28y1987]
  else if d.lt { year := 1989, month := 1, day := 1 } then
    .determined { retirement := some { years := 68 } } [c117, j378, t28, t28y1988]
  else if d.lt { year := 1989, month := 3, day := 1 } then
    .undetermined [law1988]
  else if d.lt { year := 1992, month := 11, day := 22 } then
    .determined { retirement := some { years := 68 } } [c117, j378, l88, l88y68]
  else if d.lt { year := 2000, month := 12, day := 24 } then
    .determined { retirement := some { years := 70 } } [c117, j378, j386y1992]
  else if d.lt { year := 2004, month := 1, day := 1 } then
    .determined { retirement := some { years := 72 } } [c117, j378, t36y2003]
  else if d.lt { year := 2005, month := 1, day := 1 } then
    .determined { retirement := some { years := 71 } } [c117, j378, t36y2004]
  else if d.lt { year := 2015, month := 10, day := 1 } then
    .determined { retirement := some { years := 70 } } [c117, j378, j386y1992]
  else
    .determined { retirement := some { years := 72 } } [c117, j378, j386y2015, j386extend]

/-- The removal of every class from 3 July 1985: any judge's, on each day. -/
def removes : Date → Outcome (List Removal) := fun d =>
  if d.lt { year := 1994, month := 12, day := 9 } then removal1985 else removal1994

/-- Before the Organic Law 1/1980. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1980, month := 1, day := 31 } }
    general :=
      { name := "juez"
        summary := "A Juez, before the Organic Law 1/1980."
        basis := [c117causes, c122, c122council]
        outcome := fun _ _ =>
          .determined
            { nominate := .undetermined [earlier]
              appoint := .undetermined [earlier]
              confirm := .undetermined [earlier]
              term := .undetermined [earlier]
              remove := .undetermined [earlier] }
            [c117causes, c122, c122council] } }

/-- A day before the first Consejo was constituted: the earlier bodies act under the earlier
laws. -/
def beforeCouncil : Exception Local Answer :=
  { name := "before-the-council"
    summary := "A Juez, before the first Consejo General del Poder Judicial is constituted."
    basis := [bodies1980, takeover1980, c117causes, c122, c122council]
    applies := fun _ l => l.unconstituted
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [earlier]
          appoint := .undetermined [earlier]
          confirm := .undetermined [earlier]
          term := .undetermined [earlier]
          remove := .undetermined [earlier] }
        [bodies1980, takeover1980, c117causes, c122, c122council] }

/-- From 1 February 1980: a Magistrado other than of the Tribunal Supremo, whose appointment is the
Consejo's agreement that the King signs by Real Despacho (article 43); the earlier laws say how one
is chosen. -/
def magistrate1980 : Exception Local Answer :=
  { name := "magistrate"
    summary := "A Magistrado, other than of the Tribunal Supremo, once the Consejo is constituted."
    basis := [council43m, council44, regime1980, takeover1980]
    applies := fun _ l => !l.unconstituted &&
      (l.access == .seniority || l.access == .tests || l.access == .jurist)
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [earlier]
          appoint := .undetermined [magistrates1980]
          confirm := .determined [] [council43m, council44]
          term := .undetermined [earlier]
          remove := .undetermined [earlier] }
        [council43m, council44, regime1980, takeover1980] }

/-- From 1 February 1980: the plenary appoints a Magistrado of the Tribunal Supremo from those who
applied or accept, and the King signs (second transitional provision, paragraph Uno; article 43). -/
def supreme1980 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo, once the Consejo is constituted."
    basis := [regimeUno, council43m, council44, takeover1980]
    applies := fun _ l => !l.unconstituted && l.access == .supreme
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [accepted1980]
          appoint := .determined [.decision .judicialCouncil, king] [regimeUno, council43m]
          confirm := .determined [] [council43m, council44]
          term := .undetermined [earlier]
          remove := .undetermined [earlier] }
        [regimeUno, council43m, council44, takeover1980] }

/-- The Organic Law 1/1980: the Consejo appoints by Real Orden, with immediate effect, and the
earlier laws keep the rest of the regime of appointments. -/
def since1980 : Rule Local Answer :=
  { inForce := { start := { year := 1980, month := 2, day := 1 },
                 stop := some { year := 1985, month := 7, day := 2 } }
    general :=
      { name := "juez"
        summary := "A Juez, under the Organic Law 1/1980, once the Consejo is constituted."
        basis := [council43, council44, regime1980, takeover1980, c117causes, c122, c122council]
        outcome := fun _ _ =>
          .determined
            { nominate := .undetermined [earlier]
              appoint := .undetermined [earlier]
              confirm := .determined [] [council43, council44]
              term := .undetermined [earlier]
              remove := .undetermined [earlier] }
            [council43, council44, regime1980, takeover1980, c117causes, c122, c122council] }
    exceptions := [beforeCouncil, magistrate1980, supreme1980] }

/-- Article 311.1, in the wording of 3 July 1985: the Consejo proposes the Juez first on the list,
and the King appoints by Real Decreto (article 316.2). -/
def seniority1985 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion1985, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion1985, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion1985, j316] }

/-- Article 311.1, in the wording of 9 December 1994: the Consejo proposes the Juez first on the
list, and the King appoints by Real Decreto (article 316.2). -/
def seniority1994 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion1994, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion1994, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion1994, j316] }

/-- Article 311.1, in the wording of 15 January 2004: the Consejo proposes the Juez first on the
list, and the King appoints by Real Decreto (article 316.2). -/
def seniority2004 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion2004, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion2004, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion2004, j316] }

/-- Article 311.1, in the wording of 5 November 2009: the Consejo proposes the Juez first on the
list, and the King appoints by Real Decreto (article 316.2). -/
def seniority2009 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion2009, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion2009, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion2009, j316] }

/-- Article 311.1, in the wording of 1 October 2015: the Consejo proposes the Juez first on the
list, and the King appoints by Real Decreto (article 316.2). -/
def seniority2015 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion2015, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion2015, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion2015, j316] }

/-- Article 311.1, in the wording of 18 January 2019: the Consejo proposes the Juez first on the
list, and the King appoints by Real Decreto (article 316.2). -/
def seniority2019 : Exception Local Answer :=
  { name := "seniority"
    summary := "A Juez promoted to Magistrado by seniority."
    basis := [promotion2019, j316]
    applies := fun _ l => l.access == .seniority
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [promotion2019, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [promotion2019, j316] }

/-- Article 311.1, in the wording of 3 July 1985: a Juez sits the tests, whose board the Consejo
names (article 314), and the King appoints. -/
def tests1985 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third1985, board1985, j316]
    applies := fun _ l => (l.access == .tests && !l.called)
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third1985]
          appoint := .determined [.examination .judicialCouncil, king] [third1985, board1985, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third1985, board1985, j316] }

/-- Article 311.1, in the wording of 9 December 1994: a Juez sits the tests, whose board the Consejo
names (article 314), and the King appoints. -/
def tests1994 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third1994, board1994, j316]
    applies := fun _ l => (l.access == .tests && !l.called)
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third1994]
          appoint := .determined [.examination .judicialCouncil, king] [third1994, board1994, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third1994, board1994, j316] }

/-- Article 311.1, in the wording of 9 December 1994, with article 314 in that of 24 December 2000:
a Juez sits the tests, whose board the Consejo names (article 314), and the King appoints. -/
def tests2000 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third1994, board2000, j316]
    applies := fun _ l => (l.access == .tests && !l.called)
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third1994]
          appoint := .determined [.examination .judicialCouncil, king] [third1994, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third1994, board2000, j316] }

/-- Article 311.1, in the wording of 15 January 2004: a Juez sits the tests, whose board the Consejo
names (article 314), and the King appoints. -/
def tests2004 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third2004, board2000, j316]
    applies := fun _ l => (l.access == .tests && !l.called)
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third2004]
          appoint := .determined [.examination .judicialCouncil, king] [third2004, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third2004, board2000, j316] }

/-- Article 311.1, in the wording of 5 November 2009, which adds commercial law: a Juez sits the
tests, whose board the Consejo names (article 314), and the King appoints. -/
def tests2009 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third2009, board2000, j316]
    applies := fun _ l => (l.access == .tests && !l.called) || l.access == .commercial
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third2009]
          appoint := .determined [.examination .judicialCouncil, king] [third2009, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third2009, board2000, j316] }

/-- Article 311.1, in the wording of 1 October 2015: a Juez sits the tests, whose board the Consejo
names (article 314), and the King appoints. -/
def tests2015 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third2015, board2015, j316]
    applies := fun _ l => (l.access == .tests && !l.called) || l.access == .commercial
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third2015]
          appoint := .determined [.examination .judicialCouncil, king] [third2015, board2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third2015, board2015, j316] }

/-- Article 311.1, in the wording of 18 January 2019, which adds violence against women: a Juez sits
the tests, whose board the Consejo names (article 314), and the King appoints. -/
def tests2019 : Exception Local Answer :=
  { name := "tests"
    summary := "A Juez who becomes Magistrado by the selective or specialisation tests."
    basis := [third2019, board2015, j316]
    applies := fun _ l => (l.access == .tests && !l.called) || l.access == .commercial ||
      l.access == .violence
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [third2019]
          appoint := .determined [.examination .judicialCouncil, king] [third2019, board2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [third2019, board2015, j316] }

/-- Article 311.1, in the wording of 3 July 1985: the board of the open examination, which the
Consejo names, decides the competition (articles 305 and 313.6), and the King appoints. -/
def jurists1985 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth1985, contest1985, j305, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth1985]
          appoint := .determined [.examination .judicialCouncil, king] [contest1985, j305, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth1985, contest1985, j305, j316] }

/-- Article 311.1, in the wording of 9 December 1994: the Consejo calls the competition, and the
board of the open examination, which it names, decides it (articles 305 and 313); the King appoints.
-/
def jurists1994 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth1994, contest1994, call1994, j305y1994, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth1994]
          appoint := .determined [.examination .judicialCouncil, king]
            [contest1994, call1994, j305y1994, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth1994, contest1994, call1994, j305y1994, j316] }

/-- From 24 December 2000 to 14 January 2004: the board of the open examination, which the Comisión
de Selección names, decides the competition (articles 304.2 and 313.3); the King appoints. -/
def jurists2000 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth1994, contest1994, commission2000, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth1994]
          appoint := .determined [.examination (.other "Comisión de Selección"), king]
            [contest1994, commission2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth1994, contest1994, commission2000, j316] }

/-- Article 311.1, in the wording of 15 January 2004: the Consejo calls the competition and approves
its rules (article 313.1); the King appoints. -/
def jurists2004 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth2004, contest2004, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth2004]
          appoint := .determined [.examination .judicialCouncil, king] [contest2004, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth2004, contest2004, j316] }

/-- Article 311.1, in the wording of 5 November 2009, with article 313 in that of 15 January 2004;
the King appoints. -/
def jurists2009 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth2009, contest2004, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth2009]
          appoint := .determined [.examination .judicialCouncil, king] [contest2004, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth2009, contest2004, j316] }

/-- Article 311.1, in the wording of 1 October 2015; the King appoints. -/
def jurists2015 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth2015, contest2015, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth2015]
          appoint := .determined [.examination .judicialCouncil, king] [contest2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth2015, contest2015, j316] }

/-- Article 311.1, in the wording of 18 January 2019, with article 313 in that of 1 October 2015;
the King appoints. -/
def jurists2019 : Exception Local Answer :=
  { name := "jurists"
    summary := "A jurist who enters the Carrera as Magistrado by competition."
    basis := [fourth2019, contest2015, j316]
    applies := fun _ l => l.access == .jurist && !l.called
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fourth2019]
          appoint := .determined [.examination .judicialCouncil, king] [contest2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fourth2019, contest2015, j316] }

/-- Article 311.2, in the wording of 9 December 1994: a member of the Carrera Fiscal sits the tests,
whose board the Consejo names (article 314), and the King appoints. -/
def prosecutors1994 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales1994, board1994, j316]
    applies := fun _ l => l.access == .prosecutor
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales1994]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales1994, board1994, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales1994, board1994, j316] }

/-- Article 311.2, in the wording of 9 December 1994, with article 314 in that of 24 December 2000:
a member of the Carrera Fiscal sits the tests, whose board the Consejo names (article 314), and the
King appoints. -/
def prosecutors2000 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales1994, board2000, j316]
    applies := fun _ l => l.access == .prosecutor
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales1994]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales1994, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales1994, board2000, j316] }

/-- Article 311.2, in the wording of 15 January 2004: a member of the Carrera Fiscal sits the tests,
whose board the Consejo names (article 314), and the King appoints. -/
def prosecutors2004 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales2004, board2000, j316]
    applies := fun _ l => l.access == .prosecutor
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales2004]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales2004, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales2004, board2000, j316] }

/-- Article 311.2, in the wording of 5 November 2009: a member of the Carrera Fiscal sits the tests,
whose board the Consejo names (article 314), and the King appoints. -/
def prosecutors2009 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales2009, board2000, j316]
    applies := fun _ l => l.access == .prosecutor
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales2009]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales2009, board2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales2009, board2000, j316] }

/-- Article 311.2, in the wording of 1 October 2015: a member of the Carrera Fiscal sits the tests,
whose board the Consejo names (article 314), and the King appoints. -/
def prosecutors2015 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales2015, board2015, j316]
    applies := fun _ l => l.access == .prosecutor
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales2015]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales2015, board2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales2015, board2015, j316] }

/-- Article 311.2, in the wording of 18 January 2019, which adds the selective tests and the other
specialisation tests: a member of the Carrera Fiscal sits the tests, whose board the Consejo names
(article 314), and the King appoints. -/
def prosecutors2019 : Exception Local Answer :=
  { name := "prosecutors"
    summary := "A member of the Carrera Fiscal who enters as Magistrado by the tests."
    basis := [fiscales2019, board2015, j316]
    applies := fun _ l => l.access == .prosecutor || l.access == .prosecutorWide
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [fiscales2019]
          appoint := .determined [.examination .judicialCouncil, king]
            [fiscales2019, board2015, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [fiscales2019, board2015, j316] }

/-- Articles 343 and 345, with article 127.3 in the wording of 3 July 1985: the Consejo proposes,
and the King appoints by Real Decreto (article 316.2). -/
def supreme1985 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1985, merit1985, plenary1985, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [plenary1985, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1985, merit1985, plenary1985, j316] }

/-- Articles 343 and 345, with article 127.3 in the wording of 9 December 1994: the Consejo
proposes, and the King appoints by Real Decreto (article 316.2). -/
def supreme1994 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, plenary1994, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [plenary1994, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, plenary1994, j316] }

/-- Articles 343 and 345, with article 127.3 in the wording of 7 May 2002: the Consejo proposes, and
the King appoints by Real Decreto (article 316.2). -/
def supreme2002 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, plenary2002, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [plenary2002, j316]
          appoint := .determined [king] [j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, plenary2002, j316] }

/-- From 30 December 2004, article 127.1: the plenary proposes by three fifths of all its members,
and the King appoints; no text says who puts the names before it. -/
def supremeVote2004 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, fifths2004, supremeList2004, base2004, j316]
    searched := searches
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .noRule searches [fifths2004, supremeList2004]
          appoint := .determined [.vote .judicialCouncil [allFifths], king]
            [fifths2004, supremeList2004, base2004, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, fifths2004, supremeList2004, base2004, j316] }

/-- From 6 March 2010: the Consejo's regulation on posts of discretionary appointment, which the
mirror does not hold, may say who puts the names before the plenary. -/
def supremeRules2010 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, fifths2004, supremeList2004, base2004, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .undetermined [rules2010]
          appoint := .determined [.vote .judicialCouncil [allFifths], king]
            [fifths2004, supremeList2004, base2004, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, fifths2004, supremeList2004, base2004, j316] }

/-- From 30 June 2013, article 599.1.4.ª: the plenary proposes, with no majority of its own, and the
regulation the mirror does not hold may say who puts the names before it. -/
def supreme2013 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, plenary2013, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .undetermined [rules2010]
          appoint := .undetermined [rules2010]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, plenary2013, j316] }

/-- From 18 January 2019: candidates answer an open call (article 326.2), the plenary proposes by
three fifths of the members present (article 630.1), and the King appoints. -/
def supreme2019 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, call2019, present2019, fifths2019, j316]
    applies := fun _ l => l.access == .supreme
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [call2019]
          appoint := .determined [.vote .judicialCouncil [presentFifths], king]
            [present2019, fifths2019, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, call2019, present2019, fifths2019, j316] }

/-- From 31 March 2021, while the Consejo is not past its term: as from 18 January 2019. -/
def supreme2021 : Exception Local Answer :=
  { name := "supreme-court"
    summary := "A Magistrado of the Tribunal Supremo."
    basis := [seats1994, merit1994, call2019, present2019, fifths2019, j316]
    applies := fun _ l => l.access == .supreme && !l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [call2019]
          appoint := .determined [.vote .judicialCouncil [presentFifths], king]
            [present2019, fifths2019, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seats1994, merit1994, call2019, present2019, fifths2019, j316] }

/-- From 31 March 2021, article 570 bis: a Consejo past its term may not propose a Magistrado of the
Tribunal Supremo. -/
def lapsedSupreme : Exception Local Answer :=
  { name := "lapsed-supreme-court"
    summary := "A Magistrado of the Tribunal Supremo, while the Consejo is past its term."
    basis := [limits2021, ordinary2021]
    applies := fun _ l => l.access == .supreme && l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .notApplicable
            "A Consejo in office past its term may not propose a Magistrado of the \
              Tribunal Supremo: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [limits2021, ordinary2021]
          appoint := .notApplicable
            "A Consejo in office past its term may not propose a Magistrado of the \
              Tribunal Supremo: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [limits2021, ordinary2021]
          confirm := .notApplicable
            "A Consejo in office past its term may not propose a Magistrado of the \
              Tribunal Supremo: article 570 bis limits it to the powers it lists and to \
              what its own ordinary working needs, and that proposal is neither."
            [limits2021, ordinary2021]
          term := serves d
          remove := removes d }
        [limits2021, ordinary2021] }

/-- Article 330, in the wording of 3 July 1985: the regional assembly presents a list of three, the
Consejo proposes one, and the King appoints. -/
def assembly1985 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat1985, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat1985]
          appoint := .determined [.decision .judicialCouncil, king] [seat1985, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat1985, member1985, j316] }

/-- Article 330, in the wording of 9 December 1994: the regional assembly presents a list of three,
the Consejo proposes one, and the King appoints. -/
def assembly1994 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat1994, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat1994]
          appoint := .determined [.decision .judicialCouncil, king] [seat1994, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat1994, member1985, j316] }

/-- Article 330, in the wording of 24 December 2000: the regional assembly presents a list of three,
the Consejo proposes one, and the King appoints. -/
def assembly2000 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2000, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2000]
          appoint := .determined [.decision .judicialCouncil, king] [seat2000, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2000, member1985, j316] }

/-- Article 330, in the wording of 11 July 2003: the regional assembly presents a list of three, the
Consejo proposes one, and the King appoints. -/
def assembly2003 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2003, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2003]
          appoint := .determined [.decision .judicialCouncil, king] [seat2003, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2003, member1985, j316] }

/-- Article 330, in the wording of 15 January 2004: the regional assembly presents a list of three,
the Consejo proposes one, and the King appoints. -/
def assembly2004 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2004, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2004]
          appoint := .determined [.decision .judicialCouncil, king] [seat2004, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2004, member1985, j316] }

/-- Article 330, in the wording of 5 November 2009: the regional assembly presents a list of three,
the Consejo proposes one, and the King appoints. -/
def assembly2009 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2009, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2009]
          appoint := .determined [.decision .judicialCouncil, king] [seat2009, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2009, member1985, j316] }

/-- Article 330, in the wording of 18 January 2019: the regional assembly presents a list of three,
the Consejo proposes one, and the King appoints. -/
def assembly2019 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2019, member1985, j316]
    applies := fun _ l => l.access == .assembly
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2019]
          appoint := .determined [.decision .judicialCouncil, king] [seat2019, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2019, member1985, j316] }

/-- From 31 March 2021, while the Consejo is not past its term: as from 18 January 2019. -/
def assembly2021 : Exception Local Answer :=
  { name := "assembly-list"
    summary := "A jurist named to a Tribunal Superior de Justicia from an assembly's list."
    basis := [seat2019, member1985, j316]
    applies := fun _ l => l.access == .assembly && !l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2019]
          appoint := .determined [.decision .judicialCouncil, king] [seat2019, j316]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2019, member1985, j316] }

/-- From 31 March 2021: whether a Consejo past its term may propose a jurist from an assembly's list
is left to a person. -/
def lapsedAssembly : Exception Local Answer :=
  { name := "lapsed-assembly-list"
    summary := "A jurist from an assembly's list, while the Consejo is past its term."
    basis := [seat2019, member1985, limits2021, selection2021, j316]
    applies := fun _ l => l.access == .assembly && l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .determined (.only [.actor .regions]) [seat2019]
          appoint := .undetermined [listPastTerm]
          confirm := .determined [] [j316]
          term := serves d
          remove := removes d }
        [seat2019, member1985, limits2021, selection2021, j316] }

/-- Articles 380 and 387.3, in the wording of 3 July 1985: the former judge asks, and the Consejo
decides after the reports of the Ministerio Fiscal and the Sala de Gobierno (articles 381 and 388).
-/
def rehabilitation1985 : Exception Local Answer :=
  { name := "rehabilitation"
    summary := "A former judge, or one retired for incapacity, who asks to come back."
    basis := [rehabilitate1985, incapacity1985, request1985, grant1985, j388]
    applies := fun _ l => l.access == .rehabilitation
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [rehabilitate1985, incapacity1985]
          appoint := .determined [fiscal, sala, .decision .judicialCouncil] [grant1985, j388]
          confirm := .determined [] [j388]
          term := serves d
          remove := removes d }
        [rehabilitate1985, incapacity1985, request1985, grant1985, j388] }

/-- From 9 December 1994, article 380: one who lost the condition of judge for a criminal sentence
may ask too. -/
def rehabilitation1994 : Exception Local Answer :=
  { name := "rehabilitation"
    summary := "A former judge, or one retired for incapacity, who asks to come back."
    basis := [rehabilitate1994, incapacity1985, request1985, grant1985, j388]
    applies := fun _ l => l.access == .rehabilitation || l.access == .sentenced
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [rehabilitate1994, incapacity1985]
          appoint := .determined [fiscal, sala, .decision .judicialCouncil] [grant1985, j388]
          confirm := .determined [] [j388]
          term := serves d
          remove := removes d }
        [rehabilitate1994, incapacity1985, request1985, grant1985, j388] }

/-- From 31 March 2021, while the Consejo is not past its term: as from 9 December 1994. -/
def rehabilitation2021 : Exception Local Answer :=
  { name := "rehabilitation"
    summary := "A former judge, or one retired for incapacity, who asks to come back."
    basis := [rehabilitate1994, incapacity1985, request1985, grant1985, j388]
    applies := fun _ l => (l.access == .rehabilitation || l.access == .sentenced) && !l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [rehabilitate1994, incapacity1985]
          appoint := .determined [fiscal, sala, .decision .judicialCouncil] [grant1985, j388]
          confirm := .determined [] [j388]
          term := serves d
          remove := removes d }
        [rehabilitate1994, incapacity1985, request1985, grant1985, j388] }

/-- From 31 March 2021: whether a Consejo past its term may grant a rehabilitation is left to a
person. -/
def lapsedRehabilitation : Exception Local Answer :=
  { name := "lapsed-rehabilitation"
    summary := "A former judge who asks to come back, while the Consejo is past its term."
    basis := [rehabilitate1994, incapacity1985, request1985, limits2021, matters2021, j388]
    applies := fun _ l => (l.access == .rehabilitation || l.access == .sentenced) && l.lapsed
    outcome := fun d _ =>
      .determined
        { nominate := .determined .application [rehabilitate1994, incapacity1985]
          appoint := .undetermined [rehabilitationPastTerm]
          confirm := .determined [] [j388]
          term := serves d
          remove := removes d }
        [rehabilitate1994, incapacity1985, request1985, limits2021, matters2021, j388] }

/-- Transitional provision 33: tests and competitions called before 3 July 1985 are decided by the
body the earlier laws named. -/
def calledEarlier : Exception Local Answer :=
  { name := "called-before-1985"
    summary := "A candidate in tests or a competition called before the Judiciary Act."
    basis := [t33]
    applies := fun _ l => l.called &&
      (l.access == .entry || l.access == .tests || l.access == .jurist)
    outcome := fun d _ =>
      .determined
        { nominate := .undetermined [earlier]
          appoint := .undetermined [earlier]
          confirm := .undetermined [earlier]
          term := serves d
          remove := removes d }
        [t33] }

/-- The Organic Law 6/1985, with seventy as the age until the end of 1986. -/
def since1985 : Rule Local Answer :=
  { inForce := { start := { year := 1985, month := 7, day := 3 },
                 stop := some { year := 1986, month := 12, day := 31 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28first, t28y1986,
          c117causes, j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .determined { retirement := some { years := 70 } }
                [c117, j378, t28, t28first, t28y1986]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28first, t28y1986,
              c117causes, j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- Sixty-nine during 1987. -/
def since1987 : Rule Local Answer :=
  { inForce := { start := { year := 1987, month := 1, day := 1 },
                 stop := some { year := 1987, month := 12, day := 31 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28y1987, c117causes,
          j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .determined { retirement := some { years := 69 } }
                [c117, j378, t28, t28y1987]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28y1987, c117causes,
              j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- Sixty-eight during 1988. -/
def since1988 : Rule Local Answer :=
  { inForce := { start := { year := 1988, month := 1, day := 1 },
                 stop := some { year := 1988, month := 12, day := 31 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28y1988, c117causes,
          j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .determined { retirement := some { years := 68 } }
                [c117, j378, t28, t28y1988]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, t28, t28y1988, c117causes,
              j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- January and February 1989: the provision that set the schedule of retirement for age from 1
January 1989 is in the mirror only from 1 March 1989. -/
def since1989 : Rule Local Answer :=
  { inForce := { start := { year := 1989, month := 1, day := 1 },
                 stop := some { year := 1989, month := 2, day := 28 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, c117causes, j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .undetermined [law1988]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, c117causes, j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- Sixty-eight from 1 March 1989 to 21 November 1992, under the Organic Law 7/1988. -/
def sinceMarch1989 : Rule Local Answer :=
  { inForce := { start := { year := 1989, month := 3, day := 1 },
                 stop := some { year := 1992, month := 11, day := 21 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, l88, l88y68, c117causes,
          j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .determined { retirement := some { years := 68 } }
                [c117, j378, l88, l88y68]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, l88, l88y68, c117causes,
              j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- Seventy from 22 November 1992. -/
def since1992 : Rule Local Answer :=
  { inForce := { start := { year := 1992, month := 11, day := 22 },
                 stop := some { year := 1994, month := 12, day := 8 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1985, j302y1985, j305, j307y1985, c117, j378, j386y1992, c117causes,
          j379y1985, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := entry1985
              appoint := appointment1985
              confirm := confirmation1985
              term := .determined { retirement := some { years := 70 } }
                [c117, j378, j386y1992]
              remove := removal1985 }
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, j386y1992, c117causes,
              j379y1985, j388] }
    exceptions := [seniority1985, tests1985, jurists1985, supreme1985, assembly1985,
      rehabilitation1985, calledEarlier] }

/-- From 9 December 1994: the wordings of that day, with the same answer for a Juez. -/
def since1994 : Rule Local Answer :=
  { inForce := { start := { year := 1994, month := 12, day := 9 },
                 stop := some { year := 2000, month := 12, day := 23 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y1994, j302y1994, j305y1994, j307y1994, c117, j378, j386y1992, c117causes,
          j379y1994, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j301y1994, j302y1994]
              appoint := .determined [.examination .judicialCouncil, .decision .judicialCouncil]
                [j301y1994, j305y1994, j307y1994]
              confirm := .determined [] [j307y1994]
              term := .determined { retirement := some { years := 70 } }
                [c117, j378, j386y1992]
              remove := removal1994 }
            [j301y1994, j302y1994, j305y1994, j307y1994, c117, j378, j386y1992, c117causes,
              j379y1994, j388] }
    exceptions := [seniority1994, tests1994, jurists1994, prosecutors1994, supreme1994,
      assembly1994, rehabilitation1994, calledEarlier] }

/-- The Comisión de Selección calls the examination, and seventy-two until the end of 2003. -/
def since2000 : Rule Local Answer :=
  { inForce := { start := { year := 2000, month := 12, day := 24 },
                 stop := some { year := 2003, month := 12, day := 31 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y2000, j302y1994, j306y2000, j307y1994, c117, j378, t36y2003, c117causes,
          j379y1994, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j301y2000, j302y1994]
              appoint := .determined
                [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
                [j301y2000, j306y2000, j307y1994]
              confirm := .determined [] [j307y1994]
              term := .determined { retirement := some { years := 72 } }
                [c117, j378, t36y2003]
              remove := removal1994 }
            [j301y2000, j302y1994, j306y2000, j307y1994, c117, j378, t36y2003, c117causes,
              j379y1994, j388] }
    exceptions := [seniority1994, tests2000, jurists2000, prosecutors2000, supreme1994,
      assembly2000, rehabilitation1994, calledEarlier] }

/-- Seventy-one from 1 January 2004, in the wordings of that day. -/
def since2004 : Rule Local Answer :=
  { inForce := { start := { year := 2004, month := 1, day := 1 },
                 stop := some { year := 2004, month := 1, day := 14 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y2003, j302y1994, j306y2000, j307y1994, c117, j378, t36y2004, c117causes,
          j379y1994, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j301y2003, j302y1994]
              appoint := .determined
                [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
                [j301y2003, j306y2000, j307y1994]
              confirm := .determined [] [j307y1994]
              term := .determined { retirement := some { years := 71 } }
                [c117, j378, t36y2004]
              remove := removal1994 }
            [j301y2003, j302y1994, j306y2000, j307y1994, c117, j378, t36y2004, c117causes,
              j379y1994, j388] }
    exceptions := [seniority1994, tests2000, jurists2000, prosecutors2000, supreme2002,
      assembly2003, rehabilitation1994, calledEarlier] }

/-- The Juez from 15 January to 31 December 2004, with seventy-one as the age. -/
def juez2004 : Branch Local Answer :=
  { name := "juez"
    summary := "A Juez, the first category of the Carrera Judicial, in a first post."
    basis := [j301y2003, j302y2004, j306y2004, j307y2004, c117, j378, t36y2004, c117causes,
      j379y1994, j388]
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j301y2003, j302y2004]
          appoint := .determined
            [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
            [j301y2003, j306y2004, j307y2004]
          confirm := .determined [] [j307y2004]
          term := .determined { retirement := some { years := 71 } }
            [c117, j378, t36y2004]
          remove := removal1994 }
        [j301y2003, j302y2004, j306y2004, j307y2004, c117, j378, t36y2004, c117causes, j379y1994,
          j388] }

/-- From 15 January 2004: the wordings of that day. -/
def sinceJanuary2004 : Rule Local Answer :=
  { inForce := { start := { year := 2004, month := 1, day := 15 },
                 stop := some { year := 2004, month := 12, day := 29 } }
    general := juez2004
    exceptions := [seniority2004, tests2004, jurists2004, prosecutors2004, supreme2002,
      assembly2004, rehabilitation1994, calledEarlier] }

/-- From 30 December 2004: the plenary proposes a Magistrado of the Tribunal Supremo by three
fifths of all its members. -/
def sinceDecember2004 : Rule Local Answer :=
  { inForce := { start := { year := 2004, month := 12, day := 30 },
                 stop := some { year := 2004, month := 12, day := 31 } }
    general := juez2004
    exceptions := [seniority2004, tests2004, jurists2004, prosecutors2004, supremeVote2004,
      assembly2004, rehabilitation1994, calledEarlier] }

/-- The Juez from 1 January 2005 to 29 June 2013, with article 386's seventy. -/
def juez2005 : Branch Local Answer :=
  { name := "juez"
    summary := "A Juez, the first category of the Carrera Judicial, in a first post."
    basis := [j301y2003, j302y2004, j306y2004, j307y2004, c117, j378, j386y1992, c117causes,
      j379y1994, j388]
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j301y2003, j302y2004]
          appoint := .determined
            [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
            [j301y2003, j306y2004, j307y2004]
          confirm := .determined [] [j307y2004]
          term := .determined { retirement := some { years := 70 } }
            [c117, j378, j386y1992]
          remove := removal1994 }
        [j301y2003, j302y2004, j306y2004, j307y2004, c117, j378, j386y1992, c117causes, j379y1994,
          j388] }

/-- Article 386's seventy again from 1 January 2005. -/
def since2005 : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 1, day := 1 },
                 stop := some { year := 2009, month := 11, day := 4 } }
    general := juez2005
    exceptions := [seniority2004, tests2004, jurists2004, prosecutors2004, supremeVote2004,
      assembly2004, rehabilitation1994, calledEarlier] }

/-- From 5 November 2009: the wordings of articles 311 and 330 of that day. -/
def sinceNovember2009 : Rule Local Answer :=
  { inForce := { start := { year := 2009, month := 11, day := 5 },
                 stop := some { year := 2010, month := 3, day := 5 } }
    general := juez2005
    exceptions := [seniority2009, tests2009, jurists2009, prosecutors2009, supremeVote2004,
      assembly2009, rehabilitation1994, calledEarlier] }

/-- From 6 March 2010: the Consejo's regulation on posts of discretionary appointment, which the
mirror does not hold. -/
def sinceMarch2010 : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 3, day := 6 },
                 stop := some { year := 2013, month := 6, day := 29 } }
    general := juez2005
    exceptions := [seniority2009, tests2009, jurists2009, prosecutors2009, supremeRules2010,
      assembly2009, rehabilitation1994, calledEarlier] }

/-- From 30 June 2013: article 599 gives the plenary every appointment with a margin of
discretion, and article 634.2 the appointment of Jueces. -/
def sinceJune2013 : Rule Local Answer :=
  { inForce := { start := { year := 2013, month := 6, day := 30 },
                 stop := some { year := 2015, month := 9, day := 30 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y2003, j302y2004, j306y2004, j307y2012, j634, c117, j378, j386y1992,
          c117causes, j379y1994, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j301y2003, j302y2004]
              appoint := .determined
                [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
                [j301y2003, j306y2004, j307y2012, j634]
              confirm := .determined [] [j307y2012, j634]
              term := .determined { retirement := some { years := 70 } }
                [c117, j378, j386y1992]
              remove := removal1994 }
            [j301y2003, j302y2004, j306y2004, j307y2012, j634, c117, j378, j386y1992, c117causes,
              j379y1994, j388] }
    exceptions := [seniority2009, tests2009, jurists2009, prosecutors2009, supreme2013,
      assembly2009, rehabilitation1994, calledEarlier] }

/-- Seventy-two from 1 October 2015, since a judge's request to stay binds the Consejo. -/
def since2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 10, day := 1 },
                 stop := some { year := 2019, month := 1, day := 17 } }
    general :=
      { name := "juez"
        summary := "A Juez, the first category of the Carrera Judicial, in a first post."
        basis := [j301y2015, j302y2004, j306y2004, j307y2012, j634, c117, j378, j386y2015,
          j386extend, c117causes, j379y1994, j388]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j301y2015, j302y2004]
              appoint := .determined
                [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
                [j301y2015, j306y2004, j307y2012, j634]
              confirm := .determined [] [j307y2012, j634]
              term := .determined { retirement := some { years := 72 } }
                [c117, j378, j386y2015, j386extend]
              remove := removal1994 }
            [j301y2015, j302y2004, j306y2004, j307y2012, j634, c117, j378, j386y2015,
              j386extend, c117causes, j379y1994, j388] }
    exceptions := [seniority2015, tests2015, jurists2015, prosecutors2015, supreme2013,
      assembly2009, rehabilitation1994, calledEarlier] }

/-- The Juez from 18 January 2019, with seventy-two as the age. -/
def juez2019 : Branch Local Answer :=
  { name := "juez"
    summary := "A Juez, the first category of the Carrera Judicial, in a first post."
    basis := [j301y2015, j302y2004, j306y2004, j307y2019, j634, c117, j378, j386y2015, j386extend,
      c117causes, j379y1994, j388]
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j301y2015, j302y2004]
          appoint := .determined
            [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]
            [j301y2015, j306y2004, j307y2019, j634]
          confirm := .determined [] [j307y2019, j634]
          term := .determined { retirement := some { years := 72 } }
            [c117, j378, j386y2015, j386extend]
          remove := removal1994 }
        [j301y2015, j302y2004, j306y2004, j307y2019, j634, c117, j378, j386y2015, j386extend,
          c117causes, j379y1994, j388] }

/-- From 18 January 2019: an open call, and three fifths of the members present, for a Magistrado
of the Tribunal Supremo. -/
def since2019 : Rule Local Answer :=
  { inForce := { start := { year := 2019, month := 1, day := 18 },
                 stop := some { year := 2021, month := 3, day := 30 } }
    general := juez2019
    exceptions := [seniority2019, tests2019, jurists2019, prosecutors2019, supreme2019,
      assembly2019, rehabilitation1994, calledEarlier] }

/-- From 31 March 2021: a Consejo in office past its term does only what article 570 bis lists. -/
def since2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 3, day := 31 } }
    general := juez2019
    exceptions := [seniority2019, tests2019, jurists2019, prosecutors2019, supreme2021,
      lapsedSupreme, assembly2021, lapsedAssembly, rehabilitation2021, lapsedRehabilitation,
      calledEarlier] }

/-- Spain's judge-selection cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ =>
      { access := .entry, unconstituted := false, called := false, lapsed := false }
    versions := [since1978, since1980, since1985, since1987, since1988, since1989, sinceMarch1989,
      since1992, since1994, since2000, since2004, sinceJanuary2004, sinceDecember2004, since2005,
      sinceNovember2009, sinceMarch2010, sinceJune2013, since2015, since2019, since2021] }

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
