import OWL.Core

/-!
# Electoral system, version 1

The topic `gov.elections.electoral-system`.

- Question: by what electoral system is the lower or only chamber of the legislature elected?
- Standard facts: none, `NoFacts`. The election is a general election of the lower or only chamber
  of this tier's legislature.
- Answer: `parts`, the parts of the chamber that are elected one way, compared as a set; a chamber
  elected all one way has one part. A `Part` gives how many seats it fills, as an outcome of
  Core's `Size`; its `Formula`; the number of seats each district elects, its `magnitude`, as an
  outcome of a `Size`; and the `threshold` a list must reach to take part in sharing out the
  seats, as a share of the votes counted in the nation or in each district, or `none`.
- Formulas: `plurality`, where the candidates with the most votes win; `twoRound`, where a
  majority wins, or else a second round decides; `preferential`, where ranked votes are
  transferred until a candidate has a majority; `proportional`, where seats are shared among lists
  in proportion to their votes, by an `Allocation` such as the d'Hondt method; and `transferable`,
  the single transferable vote.
- Silence: where no text says how the chamber is elected, `parts` is `noRule`. Where a part's
  formula is not proportional, or the text sets no threshold, `threshold` is `none`, citing the
  provision that sets the formula. Where the text leaves the threshold to a body, `threshold` is
  `delegated` to it, and the bounds the text sets, if any, are left out of version 1.
- Checklist: none.

Tested against four kinds of state. A presidential republic that elects its lower chamber by
plurality in single-member districts answers with one part, a magnitude of one and no threshold.
A parliamentary monarchy that elects its lower chamber by the d'Hondt method in provinces, with a
threshold of 3 per cent of the valid votes in each province, answers with one proportional part
and a district threshold. A one-party state whose deputies are elected in single-member districts
by a majority, with a second round, answers with one part, `twoRound`. A federation that elects
half its lower chamber by plurality in single-member districts and the other half from lists by
the Sainte-Laguë method, with a national threshold of 5 per cent, answers with two parts.

Left out of version 1: how the parts of a mixed system are linked, as where list seats make up
for district seats; district boundaries and the apportionment of seats among districts; the
ballot, such as open or closed lists; ways around a threshold, such as winning a number of
districts; the bounds within which a body fixes a threshold; and the election of an upper
chamber or of the head of state.
-/

namespace OWL.Topics.Gov.Elections.ElectoralSystem.V1

open OWL

/-- How seats are shared out among lists in proportion to their votes. -/
inductive Allocation where
  /-- The d'Hondt method: divisors one, two, three and on. -/
  | dHondt
  /-- The Sainte-Laguë method: divisors one, three, five and on. -/
  | sainteLague
  /-- A quota of the votes per seat, the remaining seats to the largest remainders. -/
  | largestRemainder
  /-- Any other method, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- How a part of the chamber is elected. -/
inductive Formula where
  /-- The candidates with the most votes win. -/
  | plurality
  /-- A candidate with a majority wins, or else a second round decides. -/
  | twoRound
  /-- Ranked votes are transferred until a candidate has a majority. -/
  | preferential
  /-- Seats are shared among lists in proportion to their votes. -/
  | proportional (allocation : Allocation)
  /-- The single transferable vote. -/
  | transferable
  deriving DecidableEq, Repr

/-- Where the votes for a threshold are counted. -/
inductive Scope where
  /-- In the nation, or the tier, as a whole. -/
  | nation
  /-- In each district. -/
  | district
  deriving DecidableEq, Repr

/-- The share of the votes a list must reach to take part in sharing out the seats. -/
structure Threshold where
  /-- The share, of which votes, reached or passed. -/
  level : VoteThreshold
  /-- Where the votes are counted. -/
  scope : Scope
  deriving DecidableEq, Repr

/-- Seats of the chamber elected one way. -/
structure Part where
  /-- How many seats this part fills. -/
  seats : Outcome Size
  /-- How they are elected. -/
  formula : Formula
  /-- How many seats each district elects. -/
  magnitude : Outcome Size
  /-- The threshold a list must reach; `none` where there is none. -/
  threshold : Outcome (Option Threshold)
  deriving DecidableEq, Repr

/-- A formula holds no blocker. -/
instance : HasBlockers Formula := HasBlockers.plain Formula

/-- Formulas mean the same when they are equal. -/
instance : Same Formula := Same.byEq Formula

/-- A threshold holds no blocker. -/
instance : HasBlockers Threshold := HasBlockers.plain Threshold

/-- Thresholds mean the same when their levels are the same threshold and their scopes are
equal. -/
instance : Same Threshold := ⟨fun a b => a.level.equal b.level && a.scope == b.scope⟩

/-- The blockers of a part are those of its outcomes. -/
instance : HasBlockers Part :=
  ⟨fun p => blockersOf p.seats ++ blockersOf p.magnitude ++ blockersOf p.threshold⟩

/-- Two parts mean the same when their seats, formulas, magnitudes and thresholds do. -/
instance : Same Part :=
  ⟨fun a b =>
    Same.same a.seats b.seats && Same.same a.formula b.formula &&
      Same.same a.magnitude b.magnitude && Same.same a.threshold b.threshold⟩

/-- The parts of the chamber, by how they are elected. -/
structure Answer where
  /-- Each part of the chamber elected one way. -/
  parts : Outcome (List Part)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its parts. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.parts⟩

/-- Two answers mean the same when their parts do, in any order. -/
instance : Same Answer := ⟨fun a b => Same.outcomesBy Same.sets a.parts b.parts⟩

/-- Five per cent of the valid votes in the nation is the same threshold as one twentieth, and not
the same as five per cent in each district. -/
theorem thresholds_by_meaning :
    Same.same
      ({ level := { share := { num := 5, den := 100 }, base := .validVotes, bound := .atLeast }
         scope := .nation } : Threshold)
      { level := { share := { num := 1, den := 20 }, base := .validVotes, bound := .atLeast }
        scope := .nation } = true ∧
    Same.same
      ({ level := { share := { num := 5, den := 100 }, base := .validVotes, bound := .atLeast }
         scope := .nation } : Threshold)
      { level := { share := { num := 5, den := 100 }, base := .validVotes, bound := .atLeast }
        scope := .district } = false := by
  decide

/-- The topic `gov.elections.electoral-system`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.elections.electoral-system"
    version := 1
    title := "Electoral system"
    question := "By what electoral system is the lower or only chamber of the legislature \
      elected?"
    silence := "No text on how the chamber is elected is noRule. No threshold, or a formula that \
      is not proportional, is none for the threshold. A threshold left to a body is delegated."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Elections.ElectoralSystem.V1
