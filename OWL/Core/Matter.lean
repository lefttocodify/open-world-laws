import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Matters

One list of the matters a law may deal with, so that cells name them alike: the matters an
executive may not regulate by decree, and those citizens may not put to a referendum. A matter the
list does not name is `other`, with its name as the text gives it. The list grows by proposal.

A text that names a kind of law rather than its matters, such as the laws that need a special
majority, is read through to the matters that kind of law covers, each cited.

The constitution as a matter says how much of it with an `Extent`, since texts treat its parts
apart: `anyPart`, any change to it, whatever part it touches, as where a decree may not deal with
the constitution at all or every amendment goes to the voters; `whole`, a revision of the whole at
once, which some texts set apart from a change to a part, as a total revision; or `part`, a change
that touches a part the text names, with the part's name in the text's own words, such as "Part 1"
or "Title II".

What a later lint relies on: a matter in a cell is one of the constructors, written out, with a
string literal for a name and for the name of a part.
-/

namespace OWL

/-- How much of the constitution a matter covers. -/
inductive Extent where
  /-- Any change to the constitution, whatever part it touches. -/
  | anyPart
  /-- A revision of the whole constitution at once, which some texts set apart from a change to a
  part, as a total revision. -/
  | whole
  /-- A change that touches the part the text names, in its own words, such as "Part 1". -/
  | part (name : String)
  deriving DecidableEq, Repr

/-- A matter that a law may deal with. -/
inductive Matter where
  /-- The constitution and its amendment, as far as `extent` says. -/
  | constitution (extent : Extent)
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

/-- A change to any part of the constitution, a revision of the whole and a change to Part 1 are
three matters, and two parts are the same part when the text names them alike. -/
theorem Matter.how_much_of_the_constitution :
    Same.same (Matter.constitution .anyPart) (.constitution .whole) = false ∧
    Same.same (Matter.constitution .anyPart) (.constitution (.part "Part 1")) = false ∧
    Same.same (Matter.constitution (.part "Part 1")) (.constitution (.part "Part 1")) = true ∧
    Same.same (Matter.constitution (.part "Part 1")) (.constitution (.part "Part 2")) = false := by
  decide

end OWL
