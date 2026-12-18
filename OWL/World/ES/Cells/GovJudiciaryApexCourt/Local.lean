import OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-!
# Spain's apex court: local facts

The seat a member fills, whether the member has held the office for three years or less, and
whether the council is in office past its term: the classes to which the texts give an answer of
their own. The standard question asks about a seat of the renewal by thirds, for a member who is
not in the class of three years or less, with the council in its term.
-/

namespace OWL.World.ES.Cells.GovJudiciaryApexCourt

/-- The seat a member fills, as the texts tell the classes apart. -/
inductive Seat where
  /-- A seat of the renewal by thirds of article 159.3 of the Constitution: "se renovarán por
  terceras partes cada tres". The standard question asks about this seat. -/
  | renewal
  /-- A seat of the first bench, filled on the day of the first designation, that neither lot of
  the Constitution's ninth transitional provision picks: one of "los dos grupos no afectados por el
  sorteo anterior" that the second lot leaves. -/
  | founding
  /-- A seat of the first bench that the first lot picks: "A los tres años de la elección por vez
  primera de los miembros del Tribunal Constitucional se procederá por sorteo". -/
  | firstLot
  /-- A seat of the first bench that the second lot picks: "Del mismo modo se procederá
  transcurridos otros tres años entre los dos grupos no afectados por el sorteo anterior". -/
  | secondLot
  /-- A seat of the first bench filled after the first designation, as the Organic Law of the
  Constitutional Court lets the Court be constituted "cualquiera que sea la razón que motive la
  falta de nombramiento de la totalidad de los Magistrados". -/
  | foundingLater
  /-- A vacancy that a cause other than the end of the term leaves: "Las vacantes producidas por
  causas distintas a la de la expiración del periodo para el que se hicieron los nombramientos". -/
  | vacancy
  /-- A seat of a renewal by thirds that comes late: "Si hubiese retraso en la renovación por
  tercios de los Magistrados". -/
  | delayed
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The seat the member fills. The standard question leaves it `renewal`. -/
  seat : Seat
  /-- Whether the member has held the office for three years or less, whom article 16 of the
  Organic Law of the Constitutional Court lets be proposed for another period straight after:
  "salvo que hubiera ocupado el cargo por un plazo no superior a tres años". The standard question
  leaves it false. -/
  brief : Bool
  /-- Whether the council is in office past its term, from 31 March 2021, in the words of article
  570 bis.1 of the Organic Law of the Judiciary: "por no haberse producido su renovación en el
  plazo legalmente previsto, el Consejo General del Poder Judicial entre en funciones". The
  standard question leaves it false. -/
  lapsed : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovJudiciaryApexCourt
