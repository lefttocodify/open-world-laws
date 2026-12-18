import OWL.Topics.Gov.Legislature.Structure.V1

/-!
# Spain's structure of the legislature: local facts

The classes to which the texts give an answer of their own: a Senator that an Autonomous
Community designates, a member of a chamber's Diputación Permanente, and the chambers that
approved the Constitution while they held the functions of the Congress and the Senate. The
standard question asks about the chambers that articles 66, 68 and 69 of the Constitution set up,
and about a member whom the voters elect and who does not sit on a Diputación Permanente.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the Senator asked about is one that an Autonomous Community designates, under
  article 69.5 of the Constitution: "Las Comunidades Autónomas designarán además un Senador y otro
  más por cada millón de habitantes de su respectivo territorio." The standard question leaves it
  false. -/
  designated : Bool
  /-- Whether the member asked about sits on their chamber's Diputación Permanente, as a member or
  as a substitute, which article 78.3 of the Constitution keeps at work after the mandate:
  "Expirado el mandato o en caso de disolución, las Diputaciones Permanentes seguirán ejerciendo sus
  funciones hasta la constitución de las nuevas Cortes Generales." The standard question leaves it
  false. -/
  deputation : Bool
  /-- Whether the chambers asked about are those that approved the Constitution, which its eighth
  transitional provision lets hold the functions of the Congress and the Senate: "Las Cámaras que
  han aprobado la presente Constitución asumirán, tras la entrada en vigor de la misma, las
  funciones y competencias que en ella se señalan, respectivamente, para el Congreso y el Senado".
  The standard question leaves it false. Only the version until 15 June 1981 reads it, since the
  provision bars their mandate from running past that day. -/
  constituent : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovLegislatureStructure
