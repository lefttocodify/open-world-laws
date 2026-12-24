import OWL.Topics.Gov.Legislature.Selection.V1

/-!
# Cuba's selection of the legislature: local facts

The texts treat three cases apart from an Assembly that the voters have just elected under the
electoral law in force: the deputies who were in office when Ley 72/1992 came into force; the
deputies of the IX Legislatura, who were in office when the Constitution of 2019 did; and an
Assembly in which the municipal delegates have filled a vacant seat.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

/-- The Assembly asked about, by the law under which its deputies were elected. -/
inductive Assembly where
  /-- An Assembly elected under the electoral law in force on the day of the question. -/
  | ordinary
  /-- The Assembly in office on 2 November 1992, whose deputies the second transitional provision of
  Ley 72/1992 keeps in office until those of the first elections under that law take their seats. -/
  | sitting
  /-- The IX Legislatura, whose deputies the first special provision of the Constitution of 2019
  keeps in office until their mandate ends. -/
  | ninth
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Which Assembly the question is about. The standard question asks about an ordinary one. -/
  assembly : Assembly
  /-- Whether the Consejo de Estado has had the municipal assembly or its delegates, constituted as
  an electoral college, fill a seat that the election left vacant or that fell vacant during the
  mandate. The standard question leaves it false. -/
  college : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovLegislatureSelection
