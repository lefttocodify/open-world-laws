import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Groups

One list of the groups of people that topics name, so that cells name them alike: those excluded
from voting, those exempt from a duty to vote or to serve, and those an office is closed to. A
group the list does not name is `other`, with its name as the text gives it. The list grows by
proposal.

A group is who the text names, not why: a condition the text adds, such as a sentence of more
than a year for a prisoner, belongs to the topic's answer or its checklist. Ages are not groups;
a topic that excludes or exempts by age says so with an `Age`.

What a later lint relies on: a group in a cell is one of the constructors, written out, with a
string literal for a name.
-/

namespace OWL

/-- A group of people that the launch topics refer to. -/
inductive Group where
  /-- People serving a custodial sentence. -/
  | prisoners
  /-- People convicted of an offence the text names, whether or not in custody. -/
  | convicted
  /-- People under guardianship, or whom a court has declared without legal capacity. -/
  | underGuardianship
  /-- Citizens who live abroad. -/
  | abroad
  /-- Members of the armed forces. -/
  | military
  /-- Members of the police. -/
  | police
  /-- Citizens by naturalisation. -/
  | naturalised
  /-- Ministers of religion. -/
  | clergy
  /-- People who cannot read and write. -/
  | illiterate
  /-- Conscientious objectors. -/
  | objectors
  /-- Any other group, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- A group holds no blocker. -/
instance : HasBlockers Group := HasBlockers.plain Group

/-- Groups mean the same when they are equal. -/
instance : Same Group := Same.byEq Group

end OWL
