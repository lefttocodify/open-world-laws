import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Matters

One list of the matters a law may deal with, so that cells name them alike: the matters an
executive may not regulate by decree, and those citizens may not put to a referendum. A matter the
list does not name is `other`, with its name as the text gives it. The list grows by proposal.

A text that names a kind of law rather than its matters, such as the laws that need a special
majority, is read through to the matters that kind of law covers, each cited.

What a later lint relies on: a matter in a cell is one of the constructors, written out, with a
string literal for a name.
-/

namespace OWL

/-- A matter that a law may deal with. -/
inductive Matter where
  /-- The constitution and its amendment. -/
  | constitution
  /-- Fundamental rights and freedoms. -/
  | rights
  /-- Elections and electoral law. -/
  | elections
  /-- Political parties. -/
  | parties
  /-- Nationality and citizenship. -/
  | nationality
  /-- The organisation of the state's basic institutions. -/
  | institutions
  /-- The courts and their organisation. -/
  | courts
  /-- The territorial organisation of the state, and the powers of its regions. -/
  | regions
  /-- Criminal law and penalties. -/
  | criminal
  /-- Taxation. -/
  | tax
  /-- The budget and public spending. -/
  | budget
  /-- International treaties. -/
  | treaties
  /-- Amnesty and pardon. -/
  | amnesty
  /-- Defence, war and the armed forces. -/
  | defence
  /-- Any other matter, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- A matter holds no blocker. -/
instance : HasBlockers Matter := HasBlockers.plain Matter

/-- Matters mean the same when they are equal. -/
instance : Same Matter := Same.byEq Matter

end OWL
