import OWL.Core.Actor
import OWL.Core.Count
import OWL.Core.Duration

/-!
# Procedure steps

A procedure is a list of `Step`s, in order: what an amendment must pass, how a head of state is
removed, how a veto is overridden, how an emergency is declared and approved, how a holder is
appointed. The steps are shared so that procedures in different topics and different
jurisdictions line up.

- `initiative`: who may start the procedure, any one of several, such as the Government, fifty
  deputies, or 500,000 voters.
- `vote`: a vote in one body. Every threshold in `pass` must be met by the votes in favour, as in
  "two thirds of those present and a majority of all members"; every threshold in `quorum` by those
  who take part, as a turnout of half the registered voters. A vote in each of two chambers is two
  steps, one per chamber.
- `elect`: the members of a body elect a holder from among candidates, by the electoral rule the
  law sets, as voters electing a judge. A vote has a threshold to pass; an election has none.
- `decision`: an actor decides alone: appoints, declares, signs or approves.
- `consultation`: an actor must be consulted, and its opinion does not bind.
- `examination`: candidates sit a competitive examination that the actor holds, and the best
  placed are chosen.
- `lot`: a holder is drawn by lot, by the actor that holds the draw.
- `wait`: a period that must pass before the next step.
- `deadline`: the next step must come within a period. Its `Lapse` says what the text makes
  follow when the period passes without it: the procedure fails, it goes on without that step,
  or the text states no consequence.
- `generalElection`: a general election of the legislature before the next step.

A `Mover` is who may take an initiative: an actor, or a `Count` of the members of a body. The
members of the electorate are the registered voters, so 500,000 voters are
`.members .electorate (.number 500000)`.

Steps that list something carry a proof that the list is not empty, found by `simp`. Two
procedures mean the same when their steps do, in order. Within one step the movers, and the
thresholds, are compared as sets, and thresholds, counts and periods by value.

What a later lint relies on: a step in a cell is a literal constructor application whose actors
are written out, whose thresholds and counts are literal or named, and whose periods are literal
durations.
-/

namespace OWL

/-- Who may take an initiative. -/
inductive Mover where
  /-- An actor. -/
  | actor (actor : Actor)
  /-- Enough members of a body; the members of the electorate are the registered voters. -/
  | members (body : Actor) (count : Count)
  deriving DecidableEq, Repr

/-- What the text makes follow when a deadline passes without the next step. -/
inductive Lapse where
  /-- The procedure fails: what it was to make lapses or is lost. -/
  | fails
  /-- The procedure goes on without the next step: a chamber that stays silent is passed over, and
  an opinion not given in time is done without. -/
  | proceeds
  /-- The text puts a duty to take the next step in time and states no consequence. -/
  | unstated
  deriving DecidableEq, Repr

/-- One step of a procedure. -/
inductive Step where
  /-- Any one of these may start the procedure: propose, move or refer. -/
  | initiative (movers : List Mover) (listed : movers ≠ [] := by simp)
  /-- A vote in a body: every threshold in `pass` must be met by the votes in favour, and every
  threshold in `quorum` by those who take part. -/
  | vote (body : Actor) (pass : List VoteThreshold) (quorum : List VoteThreshold := [])
      (listed : pass ≠ [] := by simp)
  /-- The members of a body elect a holder from among candidates, by the electoral rule the law
  sets. -/
  | elect (body : Actor)
  /-- An actor decides alone: appoints, declares, signs or approves. -/
  | decision (actor : Actor)
  /-- An actor must be consulted; its opinion does not bind. -/
  | consultation (actor : Actor)
  /-- Candidates sit a competitive examination that the actor holds; the best placed are chosen. -/
  | examination (actor : Actor)
  /-- The holder is drawn by lot, by the actor that holds the draw. -/
  | lot (actor : Actor)
  /-- A period that must pass before the next step. -/
  | wait (period : Duration)
  /-- The next step must come within this period; `lapse` is what follows when it does not. -/
  | deadline (period : Duration) (lapse : Lapse)
  /-- A general election of the legislature before the next step. -/
  | generalElection
  deriving DecidableEq, Repr

/-- Whether two movers are the same: the same actor, or the same count of the same body's
members. -/
def Mover.equal : Mover → Mover → Bool
  | .actor a, .actor b => a == b
  | .members a m, .members b n => a == b && m.equal n
  | _, _ => false

/-- A mover holds no blocker. -/
instance : HasBlockers Mover := HasBlockers.plain Mover
/-- Movers mean the same as `Mover.equal` says. -/
instance : Same Mover := ⟨Mover.equal⟩

/-- Whether two steps mean the same: movers and thresholds compared as sets, thresholds, counts
and periods by value, and a deadline with what follows it. -/
def Step.equal : Step → Step → Bool
  | .initiative ms _, .initiative ns _ => Same.sets ms ns
  | .vote b p q _, .vote c r t _ => b == c && Same.sets p r && Same.sets q t
  | .elect a, .elect b => a == b
  | .decision a, .decision b => a == b
  | .consultation a, .consultation b => a == b
  | .examination a, .examination b => a == b
  | .lot a, .lot b => a == b
  | .wait p, .wait q => p.equal q
  | .deadline p a, .deadline q b => p.equal q && a == b
  | .generalElection, .generalElection => true
  | _, _ => false

/-- A step holds no blocker. -/
instance : HasBlockers Step := HasBlockers.plain Step
/-- Steps mean the same as `Step.equal` says. -/
instance : Same Step := ⟨Step.equal⟩

namespace Step

/-- Two thresholds that must hold together mean the same in either order, and four sixths of all
members is the same threshold as two thirds. -/
theorem thresholds_are_a_set :
    Same.same
      (Step.vote .legislature
        [ { share := { num := 2, den := 3 }, base := .membersPresent, bound := .atLeast },
          { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan } ])
      (Step.vote .legislature
        [ { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan },
          { share := { num := 4, den := 6 }, base := .membersPresent, bound := .atLeast } ]) =
      true := by
  decide

/-- A referendum that needs half the registered voters to take part is not the same step as one
that needs no turnout. -/
theorem a_quorum_matters :
    Same.same
      (Step.vote .electorate
        [ { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan } ]
        [ { share := { num := 1, den := 2 }, base := .registeredVoters, bound := .moreThan } ])
      (Step.vote .electorate
        [ { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan } ]) =
      false := by
  decide

/-- Six months to vote, after which the proposal fails, is not the same step as six months whose
text states no consequence; a week is the same deadline as seven days. -/
theorem what_follows_a_deadline_matters :
    Same.same (Step.deadline { count := 6, unit := .month } .fails)
      (Step.deadline { count := 6, unit := .month } .unstated) = false ∧
    Same.same (Step.deadline { count := 1, unit := .week } .proceeds)
      (Step.deadline { count := 7, unit := .day } .proceeds) = true := by
  decide

end Step

end OWL
