import OWL.Topics.Gov.Constitution.Amendment.V1

/-!
# Spain's constitutional amendment: local facts

Article 168 of the Constitution sets a harder procedure for a total revision, and for an amendment
that touches the preliminary title, the first section of the second chapter of title I, or title
II. Under article 167 the steps also turn on which way the chambers went, and on whether a
referendum was asked for. A proposal goes by the chambers' Standing Orders, which article 89
leaves it to, and is first taken into consideration by the chamber it is put to, which a bill of
the Government is not; before 24 February 1982 those rules are not in the mirror. Article 134.6
has a proposal that would raise the budget's credits or lower its revenue need the Government's
consent. Article 169 lets no amendment begin in time of war or while a state of alarm, exception
or siege is in force.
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

/-- How the amendment is brought. -/
inductive Origin where
  /-- A bill of the Government. -/
  | bill
  /-- A proposal put to the Congress: one of Deputies, or one of the assembly of an Autonomous
  Community. -/
  | congress
  /-- A proposal of Senators, put to the Senate. -/
  | senate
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
  /-- How the amendment is brought: a bill of the Government, or a proposal put to one chamber. -/
  brought : Origin
  /-- Whether the amendment would be started in time of war, or while a state of alarm, exception
  or siege of article 116 is in force. -/
  emergency : Bool
  /-- Whether the proposal would raise the budget's credits or lower its revenue, in the terms of
  article 134.6 of the Constitution. -/
  budgetary : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovConstitutionAmendment
