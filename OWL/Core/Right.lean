import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Rights

One list of the rights that topics name, so that cells name them alike: the rights an emergency
cannot suspend, and the rights it can. The list starts from the rights the international covenants
protect from suspension, so a constitution that copies one of them can be read straight across,
and adds the rights constitutions most often let an emergency suspend. A right the list does not
name is `other`, with its name as the text gives it. The list grows by proposal.

Each value is one right as the text names it; a cell that finds two rights in one clause, such as
"thought, conscience and religion", names the value the list gives them together.

What a later lint relies on: a right in a cell is one of the constructors, written out, with a
string literal for a name.
-/

namespace OWL

/-- A right that the launch topics refer to. -/
inductive Right where
  /-- The right to life. -/
  | life
  /-- Freedom from torture and from cruel, inhuman or degrading treatment. -/
  | torture
  /-- Freedom from slavery and servitude. -/
  | slavery
  /-- Freedom from imprisonment for failing to fulfil a contract. -/
  | debt
  /-- No punishment without a law in force at the time of the act. -/
  | legality
  /-- Recognition as a person before the law. -/
  | personhood
  /-- Freedom of thought, conscience and religion. -/
  | conscience
  /-- The protection of the family. -/
  | family
  /-- The right to a name. -/
  | name
  /-- The rights of the child. -/
  | child
  /-- The right to a nationality. -/
  | nationality
  /-- The right to take part in government: to vote and to stand for election. -/
  | participation
  /-- Habeas corpus and the other judicial remedies that protect rights. -/
  | habeasCorpus
  /-- A fair trial, and the rights of the defence. -/
  | fairTrial
  /-- Personal liberty, and the limits on arrest and detention. -/
  | liberty
  /-- The inviolability of the home. -/
  | home
  /-- Privacy, and the secrecy of communications. -/
  | privacy
  /-- Freedom of movement and of residence. -/
  | movement
  /-- Freedom of expression and of information, and of the press. -/
  | expression
  /-- Freedom of peaceful assembly. -/
  | assembly
  /-- Freedom of association. -/
  | association
  /-- The right to strike, and to take collective action at work. -/
  | strike
  /-- The right to property. -/
  | property
  /-- Equality before the law, and freedom from discrimination. -/
  | equality
  /-- Any other right, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- A right holds no blocker. -/
instance : HasBlockers Right := HasBlockers.plain Right

/-- Rights mean the same when they are equal. -/
instance : Same Right := Same.byEq Right

end OWL
