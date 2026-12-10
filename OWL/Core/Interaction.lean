import OWL.Core.InForce
import OWL.Core.Outcome

/-!
# Interaction between tiers

Core assumes no hierarchy between jurisdictions. A higher tier's rule binds a lower tier only
where an `Interaction` record in the higher tier's `Interactions.lean` says so, citing the
provision that makes it so.

- `displaces`: the higher rule replaces the lower one, as when the higher tier alone may
  legislate on the topic.
- `floor`: lower tiers may only go above the higher rule; `ceiling`: only below it.
- `exclusive`: only the lower tier the record names may legislate on the topic, or every tier
  below the higher one when `lower` is `"*"`.
- `concurrent`: both apply, and the record cites the rule for a conflict.

A record names its topic, the higher tier, and the lower tier or `"*"` for every tier below the
higher one by id: a tier is below another when its id continues the other's with `/` or `-`, as
`ZZ/harbour` continues `ZZ` and `US-WA` continues `US`. Membership of a union is not read from
ids, so a union's records name each member. A record cites at least one provision, and has its
own period in force.

When two tiers both answer a topic and no record connects them, a place's effective answer is a
gap. `Mode.allows` says whether a lower tier's value is allowed beside the higher tier's, so a
query can prove that a city stays above a national floor, or show where it does not.

An answer `delegated` to `.below` leaves a rule to every tier below by the same reading of ids,
each for itself; `Target.reaches` says whether a delegated answer's target is a given
jurisdiction.

What a later lint relies on: `Interactions.lean` defines `interactions` as a literal list of
records with string literals for the topic and the tiers, and citations written out or named.
-/

namespace OWL

/-- How a higher tier's rule binds a lower tier. -/
inductive Mode where
  /-- The higher rule replaces the lower one, as when the higher tier alone may legislate on the
  topic. -/
  | displaces
  /-- Lower tiers may only go above the higher rule. -/
  | floor
  /-- Lower tiers may only go below the higher rule. -/
  | ceiling
  /-- Only the lower tier the record names may legislate on the topic, or every tier below the
  higher one when the record's `lower` is `"*"`. A higher tier that alone may legislate is
  `displaces`. -/
  | exclusive
  /-- Both apply; the record cites the rule for a conflict. -/
  | concurrent
  deriving DecidableEq, Repr

/-- A record of how a higher tier's rule on a topic binds a lower tier. -/
structure Interaction where
  /-- The topic id. -/
  topic : String
  /-- The higher tier's jurisdiction id. -/
  upper : String
  /-- The lower tier's jurisdiction id, or `"*"` for every tier below the higher one. -/
  lower : String
  /-- How the higher rule binds the lower tier. -/
  mode : Mode
  /-- The provisions that establish the mode. -/
  basis : List Cite
  /-- The proof that the record cites something. -/
  cited : basis ≠ [] := by simp
  /-- When the record is in force. -/
  inForce : InForce
  deriving DecidableEq, Repr

namespace Interaction

/-- Whether the jurisdiction `lower` is below `upper` by id. -/
def below (upper lower : String) : Bool :=
  (upper ++ "/").toList.isPrefixOf lower.toList || (upper ++ "-").toList.isPrefixOf lower.toList

/-- Whether the record reaches the jurisdiction `lower`. -/
def reaches (i : Interaction) (lower : String) : Bool :=
  i.lower == lower || (i.lower == "*" && below i.upper lower)

/-- Whether the record governs a topic between two tiers on a date. -/
def governs (i : Interaction) (topic upper lower : String) (d : Date) : Bool :=
  i.topic == topic && i.upper == upper && i.reaches lower && i.inForce.contains d

end Interaction

/-- Whether a rule that the jurisdiction `upper` leaves to `t` is set by the jurisdiction `place`:
the tier named, or, for `below`, any jurisdiction below `upper` by id, read as `Interaction.below`
reads them. A body is not a jurisdiction, so it reaches none. -/
def Target.reaches (t : Target) (upper place : String) : Bool :=
  match t with
  | .tier jurisdiction => jurisdiction == place
  | .body _ => false
  | .below => Interaction.below upper place

/-- A rule Zedland leaves to every tier below reaches Harbour City, and not Zedland itself. -/
theorem below_reaches_harbour_city :
    Target.below.reaches "ZZ" "ZZ/harbour" = true ∧ Target.below.reaches "ZZ" "ZZ" = false ∧
    Target.below.reaches "ZZ" "ZZX" = false := by
  decide

/-- Whether a mode allows a lower tier's value that compares with the higher tier's as given. -/
def Mode.allows : Mode → Ordering → Bool
  | .floor, o => o != .lt
  | .ceiling, o => o != .gt
  | _, _ => true

end OWL
