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
before that is an exception on a local fact, with every part a gap.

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

/-- Until 23 December 2000: a candidate applies to sit the open examination. -/
def entry1985 : Outcome Nomination :=
  .determined .application [j301y1985, j302y1985]

/-- Until 23 December 2000: the Consejo names the examining board, and appoints. -/
def appointment1985 : Outcome (List Step) :=
  .determined [.examination .judicialCouncil, .decision .judicialCouncil]
    [j301y1985, j305, j307y1985]

/-- Until 23 December 2000: no other body confirms the appointment. -/
def confirmation1985 : Outcome (List Step) :=
  .determined [] [j307y1985]

/-- Article 388: the report of the Ministerio Fiscal on the file, a consultation. -/
def fiscal : Step := .consultation (.other "Ministerio Fiscal")

/-- Article 388: the report of the court's Sala de Gobierno on the file, a consultation. -/
def sala : Step := .consultation (.other "Sala de Gobierno")

/-- Until 23 December 2000: separation for a cause the law sets, after the two reports, on the
Consejo's decision. -/
def removal1985 : Outcome (List Removal) :=
  .determined [.forCause [fiscal, sala, .decision .judicialCouncil]]
    [c117causes, j379y1985, j388]

/-- From 24 December 2000: separation for a cause the law sets, after the two reports, on the
Consejo's decision. -/
def removal1994 : Outcome (List Removal) :=
  .determined [.forCause [fiscal, sala, .decision .judicialCouncil]]
    [c117causes, j379y1994, j388]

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
    exceptions := [beforeCouncil] }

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
              c117causes, j379y1985, j388] } }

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
              j379y1985, j388] } }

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
              j379y1985, j388] } }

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
            [j301y1985, j302y1985, j305, j307y1985, c117, j378, c117causes, j379y1985, j388] } }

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
              j379y1985, j388] } }

/-- Seventy from 22 November 1992. -/
def since1992 : Rule Local Answer :=
  { inForce := { start := { year := 1992, month := 11, day := 22 },
                 stop := some { year := 2000, month := 12, day := 23 } }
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
              j379y1985, j388] } }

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
              j379y1994, j388] } }

/-- Seventy-one in 2004. -/
def since2004 : Rule Local Answer :=
  { inForce := { start := { year := 2004, month := 1, day := 1 },
                 stop := some { year := 2004, month := 12, day := 31 } }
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
              j379y1994, j388] } }

/-- Article 386's seventy again from 1 January 2005. -/
def since2005 : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 1, day := 1 },
                 stop := some { year := 2015, month := 9, day := 30 } }
    general :=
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
            [j301y2003, j302y2004, j306y2004, j307y2004, c117, j378, j386y1992, c117causes,
              j379y1994, j388] } }

/-- Seventy-two from 1 October 2015, since a judge's request to stay binds the Consejo. -/
def since2015 : Rule Local Answer :=
  { inForce := { start := { year := 2015, month := 10, day := 1 } }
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
              j386extend, c117causes, j379y1994, j388] } }

/-- Spain's judge-selection cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { unconstituted := false }
    versions := [since1978, since1980, since1985, since1987, since1988, since1989, sinceMarch1989,
      since1992, since2000, since2004, since2005, since2015] }

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
