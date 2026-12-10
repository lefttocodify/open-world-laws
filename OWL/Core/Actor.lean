import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Actors

One list of the actors the launch topics refer to, so that comparisons can line them up. Without
it, every appointment and powers topic would invent its own names for the same bodies, and a
comparison of the separation of powers could not be computed.

The list names the branches of government and the bodies the appointment topics ask about: the
chief prosecutor, the ombudsman, the audit body and the body that runs elections. It also names
who else takes part in procedures: a single minister, the regions of a federal or regional state,
a body that meets only to elect, the ordinary courts, political parties and any person acting for
themselves, such as a candidate who puts forward their own name. A body that is none of the named
ones is an `independentBody`, such as a judicial appointments commission, or `other`, with its name
as the text gives it. The list grows by proposal.

What a later lint relies on: an actor in a cell is one of the constructors, written out, with a
string literal for a name.
-/

namespace OWL

/-- An actor that the launch topics refer to. -/
inductive Actor where
  /-- The head of state. -/
  | headOfState
  /-- The head of government. -/
  | headOfGovernment
  /-- The cabinet or council of ministers. -/
  | cabinet
  /-- A minister acting alone, such as the minister of justice; the citation says which. -/
  | minister
  /-- The lower chamber of a legislature with two. -/
  | lowerChamber
  /-- The upper chamber of a legislature with two. -/
  | upperChamber
  /-- The legislature as a whole, or its only chamber. -/
  | legislature
  /-- The jurisdictions one tier below, such as states, provinces or regions, acting through their
  own legislatures or governments. -/
  | regions
  /-- A body that meets only to elect, such as an electoral college or a federal convention. -/
  | electoralCollege
  /-- The highest court, or the constitutional court. -/
  | apexCourt
  /-- The ordinary courts: any court other than the apex court. -/
  | courts
  /-- The council that governs the judiciary. -/
  | judicialCouncil
  /-- The chief prosecutor, who heads the public prosecution service. -/
  | chiefProsecutor
  /-- The ombudsman, or the office that does its work under another name. -/
  | ombudsman
  /-- The supreme audit body, which audits the public accounts. -/
  | auditBody
  /-- The body that runs national elections. -/
  | electionBody
  /-- The voters. -/
  | electorate
  /-- Political parties, or those the text names, such as the parties in the legislature. -/
  | parties
  /-- Any person acting for themselves, such as one who brings a case to a court, or a candidate
  who puts forward their own name. -/
  | person
  /-- A body independent of the others, such as a judicial appointments commission, as the text
  names it. -/
  | independentBody (name : String)
  /-- Any other actor, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- An actor holds no blocker. -/
instance : HasBlockers Actor := HasBlockers.plain Actor
/-- Actors mean the same when they are equal. -/
instance : Same Actor := Same.byEq Actor

end OWL
