import OWL.Topics.Gov.Constitution.Amendment.V1

/-!
# Spain's constitutional amendment: local facts

Article 168 of the Constitution sets a harder procedure for a total revision, and for an amendment
that touches the preliminary title, the first section of the second chapter of title I, or title
II. Under article 167 the steps also turn on which way the chambers went, and on whether a
referendum was asked for.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

/-- What an amendment touches. -/
inductive Part where
  /-- A part that article 168 does not name. -/
  | ordinary
  /-- A total revision of the Constitution. -/
  | revision
  /-- The preliminary title. -/
  | preliminary
  /-- The first section of the second chapter of title I: fundamental rights and public
  freedoms. -/
  | fundamental
  /-- Title II: the Crown. -/
  | crown
  deriving DecidableEq, Repr

/-- Which way the chambers went under article 167. -/
inductive Passage where
  /-- Each chamber passed the text by three fifths. -/
  | agreed
  /-- The chambers did not agree, and each passed by three fifths the text of a joint
  committee. -/
  | committee
  /-- Under article 167.2: the Senate passed the text by an absolute majority, and the Congress
  by two thirds. -/
  | override
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- What the amendment touches. -/
  part : Part
  /-- Which way the chambers went. -/
  passage : Passage
  /-- Whether a tenth of the members of either chamber asked for a referendum within fifteen days
  of the approval. -/
  referendum : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovConstitutionAmendment
