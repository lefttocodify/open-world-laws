import OWL.Core

/-!
# Selection of the head of state, version 1

The topic `gov.head-of-state.selection`.

- Question: how is the head of state chosen, who may put a candidate forward, and must any body
  approve the candidates?
- Standard facts: none, `NoFacts`. The head of state is the office the constitution names as
  such; where a body holds the office together, the topic asks about its members.
- Answer: three outcomes. `method` is how the holder is chosen, as Core's `Selection`: by the
  voters, by a body, by appointment, by birth, or by holding another office. `nominate` is who may
  put a candidate forward, as Core's `Nomination`, such as a number of voters who sign, or the
  members of the legislature. `vetting` lists the bodies that must approve a candidate before the
  vote, beyond checking that the conditions of eligibility and nomination are met; it is empty
  where the body that receives the nominations must accept every valid one, and compares as a
  set.
- Silence: where the office passes by birth or goes with another office, `nominate` and `vetting`
  are `notApplicable`, citing the text that settles the succession or the office. Where a text
  leaves the nomination of candidates to an act, `nominate` and `vetting` are `delegated` to the
  legislature until the act is in force. Where no text says who may put a candidate forward,
  `nominate` is `noRule`.
- Checklist: none. Nomination and vetting limit who may stand, not how the holder is chosen, so
  they are outcomes of their own rather than conditions that narrow `method`.

Tested against four kinds of state. A presidential republic whose president is elected by the
voters, on the nomination of parties or of a number of voters, answers `direct` with the movers
and no vetting. A parliamentary monarchy whose crown passes by birth answers `hereditary`, with
`nominate` and `vetting` not applicable. A one-party state whose president is elected by the
national congress on the nomination of its presidium answers `indirect .legislature`, with the
presidium among the movers. A federation whose president is elected by a federal convention, on
the proposal of any of its members, answers `indirect .electoralCollege`. A republic whose
council of guardians approves the candidates for president answers with that council in
`vetting`.

Left out of version 1: the conditions of eligibility, such as age, which
`gov.office.eligibility-age` asks about; the electoral rule of a direct election, such as a
second round; the term, which `gov.head-of-state.term-limit` asks about; and the order of
succession to a crown.
-/

namespace OWL.Topics.Gov.HeadOfState.Selection.V1

open OWL

/-- How the head of state is chosen, nominated and vetted. -/
structure Answer where
  /-- How the holder is chosen. -/
  method : Outcome Selection
  /-- Who may put a candidate forward. -/
  nominate : Outcome Nomination
  /-- The bodies that must approve a candidate before the vote. -/
  vetting : Outcome (List Actor)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.method ++ blockersOf a.nominate ++ blockersOf a.vetting⟩

/-- Two answers mean the same when their methods and nominations do, and the same bodies vet the
candidates, in any order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.method b.method && Same.same a.nominate b.nominate &&
      Same.outcomesBy Same.sets a.vetting b.vetting⟩

/-- The topic `gov.head-of-state.selection`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.head-of-state.selection"
    version := 1
    title := "Selection of the head of state"
    question := "How is the head of state chosen, who may put a candidate forward, and must any \
      body approve the candidates?"
    silence := "An office by birth or by another office makes nomination and vetting \
      notApplicable. Nomination left to an act is delegated. No text on who may put a candidate \
      forward is noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.HeadOfState.Selection.V1
