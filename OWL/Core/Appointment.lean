import OWL.Core.Step
import OWL.Core.Tenure

/-!
# Appointments

Every appointment topic asks the same five questions of an office: who may put a name forward,
who appoints, who must confirm, how long the holder serves, and how a holder may be removed.
Core answers them in one shape, so that a comparison can line up the apex court, the chief
prosecutor, the audit body and the ombudsman: which actors take part in choosing another
branch's holders, and whether one branch alone can remove them.

- `Nomination`: who may put a name forward: only certain movers, any eligible person who applies,
  or anyone, for their own name or another's. The candidate alone is `application`, and a proof in
  `only` refuses `[.actor .person]`, so that answer has one spelling.
- `Appointment`: one outcome per question, so that each can be settled on its own. `appoint` is
  the procedure that chooses and appoints the holder, in order. `confirm` is the procedure by
  which another body must approve the choice, such as a vote in the upper chamber; it is empty
  where none must. `term` is a `Tenure`. `remove` lists the ways a holder may be removed before
  the term ends: each is a procedure, open to any reason or only to a cause the law states, and
  the list is empty where the law rules removal out.
- `Route`: the seats on a body filled one way, for a court or an election body whose members
  come by different routes. How many seats a route fills is an outcome of a `Size`, because a law
  may set only a maximum, as for a court of a chief justice and at most so many other judges,
  leave the number to another body, or set none.

The steps of a procedure compare in order; the ways to remove a holder, like the movers of a
nomination, compare as sets.

What a later lint relies on: an appointment in a cell is a literal `Appointment` instance whose
fields are outcomes of literal nominations, steps, tenures and removals, and a route is a literal
`Route` instance whose `seats` is an outcome of a literal size.
-/

namespace OWL

/-- Who may put a name forward for an office. -/
inductive Nomination where
  /-- Only these may put a name forward: a body, or any one of several. The candidate alone is
  `application`, so `movers` is never `[.actor .person]`. -/
  | only (movers : List Mover) (listed : movers ≠ [] := by simp)
      (notAlone : movers ≠ [.actor .person] := by simp)
  /-- Any eligible person may apply for the post. -/
  | application
  /-- Anyone may put a name forward, their own or another's. -/
  | anyone
  deriving DecidableEq, Repr

/-- Whether two nominations mean the same: the same kind, with the same movers in any order. -/
def Nomination.equal : Nomination → Nomination → Bool
  | .only ms _ _, .only ns _ _ => Same.sets ms ns
  | .application, .application => true
  | .anyone, .anyone => true
  | _, _ => false

/-- A nomination holds no blocker. -/
instance : HasBlockers Nomination := HasBlockers.plain Nomination

/-- Nominations mean the same as `Nomination.equal` says. -/
instance : Same Nomination := ⟨Nomination.equal⟩

/-- One way a holder may be removed before the term ends. -/
inductive Removal where
  /-- By these steps, for any reason. -/
  | atWill (steps : List Step) (listed : steps ≠ [] := by simp)
  /-- By these steps, and only for a cause the law states, such as misconduct or incapacity. -/
  | forCause (steps : List Step) (listed : steps ≠ [] := by simp)
  deriving DecidableEq, Repr

/-- Whether two ways to remove a holder mean the same: the same kind, with the same steps in
order. -/
def Removal.equal : Removal → Removal → Bool
  | .atWill s _, .atWill t _ => Same.lists s t
  | .forCause s _, .forCause t _ => Same.lists s t
  | _, _ => false

/-- A removal holds no blocker. -/
instance : HasBlockers Removal := HasBlockers.plain Removal

/-- Removals mean the same as `Removal.equal` says. -/
instance : Same Removal := ⟨Removal.equal⟩

/-- How the holder of an office is chosen, serves and leaves. -/
structure Appointment where
  /-- Who may put a name forward. -/
  nominate : Outcome Nomination
  /-- The steps that choose and appoint the holder, in order. -/
  appoint : Outcome (List Step)
  /-- The steps by which another body must approve the choice, in order; empty where none must. -/
  confirm : Outcome (List Step)
  /-- How long the holder serves. -/
  term : Outcome Tenure
  /-- The ways a holder may be removed before the term ends; empty where the law rules removal
  out. -/
  remove : Outcome (List Removal)
  deriving DecidableEq, Repr

/-- The blockers of an appointment are those of its five outcomes. -/
instance : HasBlockers Appointment :=
  ⟨fun a =>
    blockersOf a.nominate ++ blockersOf a.appoint ++ blockersOf a.confirm ++ blockersOf a.term ++
      blockersOf a.remove⟩

/-- Two appointments mean the same when their five outcomes do, the ways to remove a holder
compared as a set. -/
instance : Same Appointment :=
  ⟨fun a b =>
    Same.same a.nominate b.nominate && Same.same a.appoint b.appoint &&
      Same.same a.confirm b.confirm && Same.same a.term b.term &&
      Same.outcomesBy Same.sets a.remove b.remove⟩

/-- Seats on a body filled one way. -/
structure Route where
  /-- How many seats are filled this way: a size, or why the law does not fix one here. -/
  seats : Outcome Size
  /-- How the holders of these seats are chosen, serve and leave. -/
  appointment : Appointment
  deriving DecidableEq, Repr

/-- The blockers of a route are those of its seats and of its appointment. -/
instance : HasBlockers Route := ⟨fun r => blockersOf r.seats ++ blockersOf r.appointment⟩

/-- Two routes mean the same when their seats and their appointments do. -/
instance : Same Route :=
  ⟨fun a b => Same.same a.seats b.seats && Same.same a.appointment b.appointment⟩

namespace Removal

/-- Removal for cause by a vote of the legislature, or at will by the head of state, are the same
two ways in either order. -/
theorem ways_are_a_set :
    Same.sets
      [ Removal.forCause
          [.vote .legislature
            [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]],
        Removal.atWill [.decision .headOfState] ]
      [ Removal.atWill [.decision .headOfState],
        Removal.forCause
          [.vote .legislature
            [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]] ] =
      true := by
  decide

/-- Removal only for a stated cause is not removal at will, by the same steps. -/
theorem cause_matters :
    Same.same (Removal.forCause [.decision .headOfState])
      (Removal.atWill [.decision .headOfState]) = false := by
  decide

end Removal

end OWL
