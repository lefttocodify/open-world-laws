import OWL.Topics.Gov.Legislature.Structure.V1

/-!
# Cuba's structure of the legislature: local facts

The classes that the Constitution's texts treat apart: the deputies of the IX Legislatura, who were
in office when the Constitution came into force; an Assembly whose period has been extended; and a
deputy elected to a seat left unfilled or vacant.
The standard question asks about the Assembly that articles 104 and 105 set up, in its ordinary
period, and about a deputy who is in none of these classes.
-/

namespace OWL.World.CU.Cells.GovLegislatureStructure

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the question is about the IX Legislatura, whose deputies the first special provision
  of the Constitution keeps in office: "Los diputados a la Asamblea Nacional del Poder Popular de la
  IX Legislatura se mantienen en sus cargos hasta tanto concluya su mandato." It changes the answer
  from 13 July 2019, when Ley 127/2019 counts the deputies in another way. The standard question
  leaves it false. -/
  ninth : Bool
  /-- Whether the Assembly has extended its own period under the second paragraph of article 105,
  for exceptional circumstances that prevent the normal holding of the elections. The standard
  question leaves it false. -/
  extended : Bool
  /-- Whether the deputy asked about was elected to a seat that the general election left unfilled,
  since no candidate had more than half of the valid votes, or that fell vacant, for which article
  210 leaves the procedure to the law: articles 125 and 153 of Ley 72/1992 until 12 July 2019, and
  articles 211 and 232 of Ley 127/2019 from 13 July 2019. The standard question leaves it false. -/
  vacancy : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovLegislatureStructure
