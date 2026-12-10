import OWL.Core

/-!
# Gender quota in the legislature, version 1

The topic `gov.legislature.gender-quota`.

- Question: must a list of candidates for the legislature include a share of women, or of each
  sex, and are seats reserved for women?
- Standard facts: none, `NoFacts`. The election is a general election of the lower or only chamber
  of this tier's legislature, and the list is a full list of candidates for one district.
- Answer: two outcomes. `candidates` lists the quotas a list must meet, compared as a set: a
  `share` of the whole list, or a `placement` of at least so many in so many places, each
  protecting `women` or `eachSex`. A placement's `Window` says how the places are taken: every
  run of consecutive places, starting at any place, or each block of places counted from the top
  of the list. It is empty where a text exempts the list. `reserved` is the number of seats
  reserved for women, as Core's `Size`, or `none` where a text rules reservation out.
- Silence: where no text sets a quota on lists, `candidates` is `noRule`, resting on the searches
  made; where no text reserves seats, `reserved` is `noRule`. Where neither is in any text, the
  whole answer is `noRule`. A statement that the legislature should be balanced, with no quota,
  sets none.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose law sets no quota answers
`noRule`. A parliamentary monarchy whose lists must have at least 40 per cent of each sex, and at
least two of each in each block of five places from the top, answers with a `share` and a
`placement` by `eachBlock`. A one-party state whose electoral law reserves a number of the
national congress's seats for women answers with `reserved`. A federation whose lists must
alternate women and men answers with a `placement` of one in every run of two places for each
sex.

Left out of version 1: quotas for an upper chamber and for regional and local councils; the
penalties for a list that does not comply; quotas that parties set for themselves; and quotas for
candidates in single-member districts.
-/

namespace OWL.Topics.Gov.Legislature.GenderQuota.V1

open OWL

/-- Whom a quota protects. -/
inductive Protected where
  /-- Women. -/
  | women
  /-- Each sex alike. -/
  | eachSex
  deriving DecidableEq, Repr

/-- How the places of a placement quota are taken. -/
inductive Window where
  /-- Every run of so many consecutive places, starting at any place. -/
  | everyRun
  /-- Each block of so many places, counted from the top of the list. -/
  | eachBlock
  deriving DecidableEq, Repr

/-- A quota that a list of candidates must meet. -/
inductive Quota where
  /-- At least this share of the whole list, for each group protected. -/
  | share (least : Ratio) (protects : Protected)
  /-- At least `least` in `places` places, taken as `window` says, for each group protected. -/
  | placement (least places : Nat) (window : Window) (protects : Protected)
  deriving DecidableEq, Repr

/-- A quota holds no blocker. -/
instance : HasBlockers Quota := HasBlockers.plain Quota

/-- Whether two quotas mean the same: shares compared by value, placements by their numbers and
windows. -/
def Quota.equal : Quota → Quota → Bool
  | .share r p, .share s q => r.equal s && p == q
  | .placement l n w p, .placement m k v q => l == m && n == k && w == v && p == q
  | _, _ => false

/-- Quotas mean the same as `Quota.equal` says. -/
instance : Same Quota := ⟨Quota.equal⟩

/-- The quotas on lists, and the seats reserved. -/
structure Answer where
  /-- The quotas a list must meet; empty where a text exempts the list. -/
  candidates : Outcome (List Quota)
  /-- The seats reserved for women; `none` where a text rules reservation out. -/
  reserved : Outcome (Option Size)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.candidates ++ blockersOf a.reserved⟩

/-- Two answers mean the same when their quotas do, in any order, and their reserved seats do. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.outcomesBy Same.sets a.candidates b.candidates && Same.same a.reserved b.reserved⟩

/-- Forty per cent of each sex is the same share as two fifths, and not the same quota as two in
every five places; two in every run of five places is not two in each block of five. -/
theorem shares_and_placements :
    Same.same (Quota.share { num := 40, den := 100 } .eachSex)
      (Quota.share { num := 2, den := 5 } .eachSex) = true ∧
    Same.same (Quota.share { num := 2, den := 5 } .eachSex)
      (Quota.placement 2 5 .everyRun .eachSex) = false ∧
    Same.same (Quota.placement 2 5 .everyRun .eachSex)
      (Quota.placement 2 5 .eachBlock .eachSex) = false := by
  decide

/-- The topic `gov.legislature.gender-quota`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.legislature.gender-quota"
    version := 1
    title := "Gender quota in the legislature"
    question := "Must a list of candidates for the legislature include a share of women, or of \
      each sex, and are seats reserved for women?"
    silence := "No quota on lists is noRule for candidates, and no seats reserved is noRule for \
      reserved; neither in any text is noRule for the whole answer."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Legislature.GenderQuota.V1
