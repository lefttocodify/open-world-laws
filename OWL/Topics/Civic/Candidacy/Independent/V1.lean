import OWL.Core

/-!
# Independent candidacy, version 1

The topic `civic.candidacy.independent`.

- Question: can a citizen stand for election without a party, and what does it take?
- Standard facts: none, `NoFacts`. The candidate is a citizen who meets every condition of age,
  residence and conduct to stand, and belongs to no party. A group of voters formed only to
  nominate candidates, as some laws allow, is not a party, and a candidate on a list it puts
  forward stands without one.
- Answer: three outcomes, one per office, as in `gov.office.eligibility-age`: the head of state
  where the voters elect them, the lower chamber of a legislature with two or the only chamber of
  one, and the upper chamber. Each is a `Standing`:
  - `independent`: a person may stand without a party. `nominate` is who must put the name
    forward, any one of them, as Core's `Mover`s, such as 200 voters of the constituency, 20
    members of the legislature, or the candidate alone, Core's `person` acting for themselves;
    `deposit` is the sum the candidate must pay; and `vetting` lists the bodies that check
    nominations, each either bound to accept one that meets the written requirements or free to
    refuse a candidate on its own judgment.
  - `partyOnly`: only a party, or parties together, may put a candidate forward.
- Silence: where the voters do not elect the office, such as a head of state who is a monarch or
  is chosen by the legislature, or a chamber that is appointed or does not exist, that field is
  `notApplicable`, citing the text that sets up what exists instead. A rule on nominations that
  names only parties as those who may nominate is `partyOnly`, citing it. Within `independent`, a
  rule that lets the candidate put forward their own name gives `.actor .person` among the movers
  of `nominate`, citing it; no written deposit is `noRule` for `deposit`; and a rule on
  nominations that names no body to check them makes `vetting` an empty list, citing it. Where no
  written rule says who may stand at all, the field is `noRule`.
- Checklist: none.
- Left out of version 1: the rules for a candidate a party nominates; where a chamber is filled
  partly in seats a person stands for alone and partly from party lists, the list seats, which only
  parties fill; when a deposit is returned; the voters' own conditions for signing, such as living
  in the constituency, which cells give in their notes; the time allowed to gather signatures; and
  how a vetting body uses its judgment in practice, which is not written law.
-/

namespace OWL.Topics.Civic.Candidacy.Independent.V1

open OWL

/-- A body that checks nominations, and how far it may go. -/
inductive Vetting where
  /-- The body checks that a nomination meets the written requirements, and must accept one that
  does. -/
  | formal (body : Actor)
  /-- The body may refuse a candidate on its own judgment of their fitness, beyond the written
  requirements. -/
  | judgment (body : Actor)
  deriving DecidableEq, Repr

/-- A vetting body holds no blocker. -/
instance : HasBlockers Vetting := HasBlockers.plain Vetting

/-- Vetting bodies mean the same when they are equal. -/
instance : Same Vetting := Same.byEq Vetting

/-- Whether a person may stand for an office without a party, and what it takes where they may. -/
inductive Standing where
  /-- A person may stand without a party: who must put the name forward, any one of them; the
  deposit; and the bodies that check the nomination. -/
  | independent (nominate : Outcome (List Mover)) (deposit : Outcome Money)
      (vetting : Outcome (List Vetting))
  /-- Only a party, or parties together, may put a candidate forward. -/
  | partyOnly
  deriving DecidableEq, Repr

/-- The blockers of a standing are those of its three outcomes, where a person may stand alone. -/
instance : HasBlockers Standing :=
  ⟨fun
    | .independent nominate deposit vetting =>
      blockersOf nominate ++ blockersOf deposit ++ blockersOf vetting
    | .partyOnly => []⟩

/-- Whether two standings mean the same: both open to a person without a party, with the same
movers and bodies in any order and deposits that mean the same, or both closed to them. -/
def Standing.same : Standing → Standing → Bool
  | .independent n d v, .independent n' d' v' =>
    Same.outcomesBy Same.sets n n' && Same.same d d' && Same.outcomesBy Same.sets v v'
  | .partyOnly, .partyOnly => true
  | _, _ => false

/-- Standings mean the same as `Standing.same` says. -/
instance : Same Standing := ⟨Standing.same⟩

/-- Whether a person may stand without a party, office by office. -/
structure Answer where
  /-- To be elected head of state by the voters. -/
  headOfState : Outcome Standing
  /-- To be elected to the lower chamber, or to the only chamber. -/
  lowerChamber : Outcome Standing
  /-- To be elected to the upper chamber. -/
  upperChamber : Outcome Standing
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.headOfState ++ blockersOf a.lowerChamber ++ blockersOf a.upperChamber⟩

/-- Two answers mean the same when each of their three outcomes does. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.headOfState b.headOfState && Same.same a.lowerChamber b.lowerChamber &&
      Same.same a.upperChamber b.upperChamber⟩

/-- The topic `civic.candidacy.independent`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.candidacy.independent"
    version := 1
    title := "Independent candidacy"
    question := "Can a citizen stand for election without a party, and what does it take?"
    silence := "An office the voters do not elect is notApplicable. A nomination rule naming only \
      parties is partyOnly. A candidate who may put forward their own name is the mover \
      person. No written deposit is noRule for it."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.Candidacy.Independent.V1
