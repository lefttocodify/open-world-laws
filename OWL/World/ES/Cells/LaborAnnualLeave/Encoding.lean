import OWL.World.ES.Cells.LaborAnnualLeave.Local

/-!
# Spain's annual leave: the encoding

Article 38.1 of the Workers' Statute leaves the paid annual leave to collective agreements and
individual contracts, and says that it is never shorter than thirty calendar days. The Statute
sets no other length for an age or for longer service. It leaves out the public staff under
administrative or statutory rules, and gives the special employment relationships rules of their
own; the mirror holds neither. Article 371.1 of the Organic Law of the Judiciary gives judges and
magistrates twenty-two working days, Saturdays not counted, and from 30 December 2018 up to
twenty-six by years of service; from that day article 373.7 gives them at least every right of
the members of the General State Administration that improves them, and the text leaves open
whether that reaches the annual leave.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Workers' Statute, article 38.1: never less than thirty calendar days. -/
def a38 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-38", version := "2015-11-13"
    language := "es"
    quote := "El periodo de vacaciones anuales retribuidas, no sustituible por compensación \
      económica, será el pactado en convenio colectivo o contrato individual. En ningún caso la \
      duración será inferior a treinta días naturales." }

/-- Workers' Statute, article 1.3 a): public staff under administrative or statutory rules are
outside it. -/
def staff : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-1", version := "2015-11-13"
    language := "es"
    quote := "Se excluyen del ámbito regulado por esta ley: a) La relación de servicio de los \
      funcionarios públicos, que se regirá por las correspondientes normas legales y \
      reglamentarias, así como la del personal al servicio de las Administraciones Públicas y \
      demás entes, organismos y entidades del sector público, cuando, al amparo de una ley, dicha \
      relación se regule por normas administrativas o estatutarias." }

/-- Workers' Statute, article 2.1 (2015): the special employment relationships. -/
def special2015 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2015-11-13"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Workers' Statute, article 2.1 (May 2017): the special employment relationships. -/
def special2017 : Cite :=
  { source := "ES", provision := "boe-a-2015-11430/articulo-2", version := "2017-05-14"
    language := "es", quote := "Se considerarán relaciones laborales de carácter especial:" }

/-- Organic Statute of the Public Prosecutor's Office, article 52: prosecutors' leave, by
regulation. -/
def prosecutors : Cite :=
  { source := "ES", provision := "boe-a-1982-837/articulo-52", version := "1982-02-02"
    language := "es"
    quote := "Los miembros del Ministerio Fiscal gozarán de los permisos y licencias, y del \
      régimen de recompensas, que reglamentariamente se establezcan, inspirados unos y otros en lo \
      dispuesto para Jueces y Magistrados por la Ley Orgánica del Poder Judicial." }

/-- Organic Law of the Judiciary, article 502.1 (2015): the court officials have the leave of the
officials of the General State Administration. -/
def courtStaff : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/aquinientosdos", version := "2015-10-01"
    language := "es"
    quote := "Los funcionarios tendrán derecho a disfrutar, durante cada año natural, de unas \
      vacaciones retribuidas en las mismas condiciones que las previstas a los funcionarios de la \
      Administración General del Estado en su normativa." }

/-- Organic Law of the Judiciary, article 371.1 (2012): twenty-two working days for judges. -/
def judges2012 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentayuno"
    version := "2012-12-29", language := "es"
    quote := "Los jueces y magistrados tendrán derecho a disfrutar, durante cada año natural, de \
      unas vacaciones retribuidas de veintidós días hábiles, o de los días que correspondan \
      proporcionalmente si el tiempo de servicio durante el año fue menor." }

/-- Organic Law of the Judiciary, article 371.1 (2012), second paragraph: Saturdays are not
working days. -/
def saturdays : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentayuno"
    version := "2012-12-29", language := "es"
    quote := "A los efectos de lo previsto en el presente artículo, no se considerarán como días \
      hábiles los sábados." }

/-- Organic Law of the Judiciary, article 371.1 (2018): twenty-two working days, and one more at
fifteen, twenty, twenty-five and thirty years of service. -/
def judges2018 : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentayuno"
    version := "2018-12-30", language := "es"
    quote := "Los jueces y magistrados tendrán derecho a disfrutar, durante cada año natural, de \
      unas vacaciones retribuidas de veintidós días hábiles, o de los días que correspondan \
      proporcionalmente si el tiempo de servicio durante el año fue menor. A los efectos previstos \
      en este artículo no se considerarán como hábiles los sábados. Asimismo, tendrán derecho a un \
      día hábil adicional al cumplir quince años de servicio, añadiéndose un día hábil más al \
      cumplir los veinte, veinticinco y treinta años de servicio, respectivamente, hasta un total \
      de veintiséis días hábiles por año natural." }

/-- Organic Law of the Judiciary, article 373.7 (2018): judges have at least every right of the
members of the General State Administration that improves them. -/
def atLeast : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2018-12-30", language := "es"
    quote := "Los jueces y magistrados dispondrán, al menos, de todos los derechos establecidos \
      para los miembros de la Administración General del Estado y que supongan una mejora en \
      materia de conciliación, permisos, licencias y cualquier otro derecho reconocido en dicho \
      ámbito." }

/-- Organic Law of the Judiciary, article 373.7 (2018), last sentence: without prejudice to the
judges' own statute. -/
def ownStatute : Cite :=
  { source := "ES", provision := "boe-a-1985-12666/atrescientossetentaytres"
    version := "2018-12-30", language := "es"
    quote := "Todo ello, sin perjuicio e independientemente de las particularidades propias del \
      estatuto profesional de jueces y magistrados, así como de la promoción de mejoras propias \
      por los cauces correspondientes." }

/-- The regulation of a special employment relationship, which the mirror does not hold. -/
def relationship : Blocker :=
  .gap "the regulation of the special relationship of employment, which article 2.1 of the \
    Workers' Statute lists and whose regulation article 2.2 makes respect the basic rights the \
    Constitution recognises: whether and how it gives a worker the annual leave of article 38 is \
    for it to say, and the text mirror holds none of the decrees that regulate those \
    relationships"

/-- The rules on the leave of public staff, which the mirror does not hold. -/
def servant : Blocker :=
  .gap "the rules on the leave of the public staff whose relationship administrative or \
    statutory rules govern, which article 1.3 a) of the Workers' Statute leaves out of it, such \
    as the texto refundido de la Ley del Estatuto Básico del Empleado Público; for prosecutors, \
    the regulation that article 52 of their Organic Statute names; and the rules for the \
    officials of the General State Administration, whose annual leave article 502.1 of the \
    Organic Law of the Judiciary gives the officials at the service of the courts: the text \
    mirror holds none of them"

/-- Whether article 373.7 reaches the annual leave that article 371.1 rules. -/
def reach : Blocker :=
  .human atLeast "cualquier otro derecho reconocido en dicho ámbito"
    "Whether the rights of the members of the General State Administration that article 373.7 \
    gives judges at least reach the annual leave, which article 371.1 rules in a provision of \
    its own and article 373.7 leaves without prejudice to the particularities of the judges' own \
    statute. Under one reading the twenty-two to twenty-six working days of article 371.1 are \
    the whole answer; under the other they are a floor that the State officials' leave may \
    raise."

/-- The rules on the annual leave of the State's officials, which the mirror does not hold. -/
def judiciary : Blocker :=
  .gap "the rules on a judge's annual leave: from 30 December 2018 article 373.7 of the Organic \
    Law of the Judiciary gives judges at least every right of the members of the General State \
    Administration that improves them; the text mirror does not hold those rules"

/-- The standard worker: thirty calendar days, under article 38.1. -/
def statute : Branch Local Answer :=
  { name := "statute"
    summary := "Any worker under an ordinary contract of the Workers' Statute."
    basis := [a38]
    outcome := fun _ _ => .determined { leave := { count := 30, unit := .day } } [a38] }

/-- A special employment relationship, until 29 December 2018: its own regulation. -/
def specialIn2015 : Exception Local Answer :=
  { name := "special-relationship"
    summary := "A worker under a special employment relationship that article 2.1 of the \
      Statute lists."
    basis := [a38, special2015]
    applies := fun _ l => l.work == .special
    outcome := fun _ _ => .undetermined [relationship] }

/-- The public staff, until 29 December 2018: their own rules. -/
def staffIn2015 : Exception Local Answer :=
  { name := "public-staff"
    summary := "A civil servant, a prosecutor, an official at the service of the courts, or other \
      public staff under administrative or statutory rules."
    basis := [staff, prosecutors, courtStaff]
    applies := fun _ l => l.work == .statutory
    outcome := fun _ _ => .undetermined [servant] }

/-- A judge or a magistrate, until 29 December 2018: twenty-two working days of a five-day
week. -/
def judgeIn2015 : Exception Local Answer :=
  { name := "judge"
    summary := "A judge or a magistrate of the judicial career."
    basis := [judges2012, saturdays]
    applies := fun _ l => l.work == .judge
    outcome := fun _ _ =>
      .determined { leave := { count := 22, unit := .workingDay 5 } } [judges2012, saturdays] }

/-- From 13 November 2015, the first day of the Workers' Statute in the mirror, to 29 December
2018. -/
def sinceStatute : Rule Local Answer :=
  { inForce :=
      { start := { year := 2015, month := 11, day := 13 }
        stop := some { year := 2018, month := 12, day := 29 } }
    general := statute
    exceptions := [specialIn2015, staffIn2015, judgeIn2015] }

/-- A special employment relationship, from 30 December 2018: its own regulation. -/
def specialIn2018 : Exception Local Answer :=
  { name := "special-relationship"
    summary := "A worker under a special employment relationship that article 2.1 of the \
      Statute lists."
    basis := [a38, special2017]
    applies := fun _ l => l.work == .special
    outcome := fun _ _ => .undetermined [relationship] }

/-- The public staff, from 30 December 2018: their own rules. -/
def staffIn2018 : Exception Local Answer :=
  { name := "public-staff"
    summary := "A civil servant, a prosecutor, an official at the service of the courts, or other \
      public staff under administrative or statutory rules."
    basis := [staff, prosecutors, courtStaff]
    applies := fun _ l => l.work == .statutory
    outcome := fun _ _ => .undetermined [servant] }

/-- A judge or a magistrate, from 30 December 2018: twenty-two to twenty-six working days by
years of service, and whether article 373.7 raises them is left to a person. -/
def judgeIn2018 : Exception Local Answer :=
  { name := "judge"
    summary := "A judge or a magistrate of the judicial career."
    basis := [judges2018, atLeast, ownStatute]
    applies := fun _ l => l.work == .judge
    outcome := fun _ _ => .undetermined [reach, judiciary] }

/-- From 30 December 2018, when article 371.1 gives judges more days by years of service and
article 373.7 gives them at least the rights of the State's officials. -/
def from2018 : Rule Local Answer :=
  { inForce := { start := { year := 2018, month := 12, day := 30 } }
    general := statute
    exceptions := [specialIn2018, staffIn2018, judgeIn2018] }

/-- Spain's annual-leave cell. The standard worker is under an ordinary contract. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 2015, month := 11, day := 13 } }
    Local := Local
    fromStandard := fun _ _ => { work := .ordinary }
    versions := [sinceStatute, from2018] }

end OWL.World.ES.Cells.LaborAnnualLeave
