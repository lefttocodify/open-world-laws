import OWL.World.CU.Cells.GovElectionsManagementBody.Encoding

/-!
# Cuba's election management body: the cases of review 489

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is Ley 72/1992, articles 19 to
21; the Constitution of 2019, articles 109, 122, 211, 213 and 218; Ley 127/2019, article 36 and
its first transitional provision; and Ley 131/2019, articles 236 and 308, as the text mirror holds
them.
-/

namespace OWL.World.CU.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- An ordinary day while the National Assembly sits. -/
def r489session : Local := { setting := .session }

/-- A day between two sessions of the Assembly. -/
def r489recess : Local := { setting := .recess }

/-- The election of the first Consejo Electoral Nacional. -/
def r489founding : Local := { setting := .founding }

/-- A day of an exceptional or disaster situation. -/
def r489exceptional : Local := { setting := .exceptional }

/-- Whether a statement holds for the answer on a day, on the facts given. -/
def r489on : Date → Local → (Answer → Bool) → Bool := fun d f p =>
  (cell.fire d f).2.value?.map p == some true

/-- Whether the body that runs the elections is a body set up for them. -/
def r489body : Answer → Bool := fun a => a.body.value? == some .electionBody

/-- Whether a statement holds for the routes, which the cell lists. -/
def r489routes : (List Route → Bool) → Answer → Bool := fun p a =>
  a.routes.value?.map p == some true

/-- Whether a statement holds for the routes, or the cell lists none: the form for a point that
the reader leaves open. -/
def r489open : (List Route → Bool) → Answer → Bool := fun p a =>
  !(a.routes.value?.map p == some false)

/-- The ways a text may have the whole Assembly choose: an election, a decision or a vote by a
simple majority. -/
def r489assembly : List Step :=
  [ .elect .legislature,
    .decision .legislature,
      .vote .legislature
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }],
      .vote .legislature
        [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }],
      .vote .legislature
        [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }],
      .vote .legislature
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]

/-- Whether the whole Assembly takes a step in choosing the holders of a route. -/
def r489byassembly : Route → Bool := fun r =>
  r.appointment.appoint.value?.map (fun l => l.any (fun s => r489assembly.any (Same.same s)))
    == some true

/-- Whether a route's seats are the seventeen of Ley 72, article 20. -/
def r489seventeen : Route → Bool := fun r => r.seats.value? == some (.exactly 17)

/-- Whether a route's seats are the eighteen members of Ley 127, article 36. -/
def r489eighteen : Route → Bool := fun r => r.seats.value? == some (.exactly 18)

/-- Whether the head of state alone proposes the holders of a route. -/
def r489president : Route → Bool := fun r =>
  r.appointment.nominate.value?.map (fun m => Same.same m (.only [.actor .headOfState]))
    == some true

/-- Whether no other body must approve the choice. -/
def r489unconfirmed : Route → Bool := fun r =>
  !(r.appointment.confirm.value?.map (fun l => l.any (fun _ => true)) == some true)

/-- Whether the cell does not say that the law rules removal out. -/
def r489removable : Route → Bool := fun r =>
  !(r.appointment.remove.value?.map (fun l => l.all (fun _ => false)) == some true)

/-- The first day of Ley 72. -/
def r489_first : Date := { year := 1992, month := 11, day := 2 }

/-- A day under Ley 72. -/
def r489_then : Date := { year := 1995, month := 6, day := 1 }

/-- The last day of the Constitution of 1976. -/
def r489_eve : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def r489_new : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Ley 72. -/
def r489_last : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127. -/
def r489_law : Date := { year := 2019, month := 7, day := 13 }

/-- A day of 2019 under Ley 127. -/
def r489_autumn : Date := { year := 2019, month := 12, day := 1 }

/-- A day under Ley 127 and Ley 131. -/
def r489_later : Date := { year := 2021, month := 6, day := 1 }

/-- A day under Ley 127 and Ley 131. -/
def r489_now : Date := { year := 2026, month := 12, day := 24 }

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_first : r489on r489_first r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_then : r489on r489_then r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_eve : r489on r489_eve r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_new : r489on r489_new r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_last : r489on r489_last r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_law : r489on r489_law r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_later : r489on r489_later r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_now : r489on r489_now r489session r489body = true := by
  and_intros <;> rfl

/-- Ley 72 sets up electoral commissions; from 2019 the Constitution has a Council. -/
theorem r489_body_recess : r489on r489_later r489recess r489body = true := by
  and_intros <;> rfl

/-- Ley 72, article 20: a president, a vice president, a secretary and 14 members. -/
theorem r489_seventeen_first :
    r489on r489_first r489session (r489routes (fun l => l.any r489seventeen)) = true := by
  and_intros <;> rfl

/-- Ley 72, article 20: seventeen members. -/
theorem r489_seventeen_1995 :
    r489on r489_then r489session (r489routes (fun l => l.any r489seventeen)) = true := by
  and_intros <;> rfl

/-- Ley 72, article 20: seventeen members. -/
theorem r489_seventeen_eve :
    r489on r489_eve r489session (r489routes (fun l => l.any r489seventeen)) = true := by
  and_intros <;> rfl

/-- The Council of State designates the commission whether or not the Assembly sits. -/
theorem r489_seventeen_recess :
    r489on r489_then r489recess (r489routes (fun l => l.any r489seventeen)) = true := by
  and_intros <;> rfl

/-- Ley 72, article 21: the Council of State designates, not the Assembly. -/
theorem r489_state_1995 :
    r489on r489_then r489session (r489routes (fun l => l.all
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- Ley 72, article 21, asks no approval. -/
theorem r489_unconfirmed_1995 :
    r489on r489_then r489session (r489routes (fun l => l.all r489unconfirmed)) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.1: eighteen members besides the three officers. -/
theorem r489_eighteen_law :
    r489on r489_law r489session (r489routes (fun l => l.any r489eighteen)) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.1: eighteen members besides the three officers. -/
theorem r489_eighteen_now :
    r489on r489_now r489session (r489routes (fun l => l.any r489eighteen)) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.2: the Assembly elects the officers on the President's proposal. -/
theorem r489_officers_law :
    r489on r489_law r489session (r489routes (fun l => l.any
      (fun r => r489president r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.2: the Assembly elects the officers on the President's proposal. -/
theorem r489_officers_now :
    r489on r489_now r489session (r489routes (fun l => l.any
      (fun r => r489president r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.2: the Assembly elects the members on the proposal of the Council's
president. -/
theorem r489_members_later :
    r489on r489_later r489session (r489routes (fun l => l.any
      (fun r => r489eighteen r && r489byassembly r && !(r489president r)))) = true := by
  and_intros <;> rfl

/-- No text asks another body to approve the election. -/
theorem r489_unconfirmed_later :
    r489on r489_later r489session (r489routes (fun l => l.all r489unconfirmed)) = true := by
  and_intros <;> rfl

/-- Constitution, article 213: the members are elected and recalled. -/
theorem r489_removable_later :
    r489on r489_later r489session (r489routes (fun l => l.all r489removable)) = true := by
  and_intros <;> rfl

/-- Ley 127, article 36.2: the Council of State may elect the members. -/
theorem r489_recess_law :
    r489on r489_law r489recess (r489open (fun l => l.any
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- Ley 131, article 308.2: between sessions the Council of State elects members. -/
theorem r489_recess_later :
    r489on r489_later r489recess (r489open (fun l => l.any
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- No text asks another body to approve the election. -/
theorem r489_founding_unconfirmed :
    r489on r489_law r489founding (r489routes (fun l => l.all r489unconfirmed)) = true := by
  and_intros <;> rfl

/-- Constitution, article 218: the Defence Council takes on the powers of the organs of the
State. -/
theorem r489_exceptional_law :
    r489on r489_law r489exceptional (r489open (fun l => l.all
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- Ley 131, article 236.1: the Assembly ceases and the Defence Council takes its functions. -/
theorem r489_exceptional_later :
    r489on r489_later r489exceptional (r489open (fun l => l.all
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- Ley 131, article 236.1: the Assembly ceases and the Defence Council takes its functions. -/
theorem r489_exceptional_now :
    r489on r489_now r489exceptional (r489open (fun l => l.all
      (fun r => !(r489byassembly r)))) = true := by
  and_intros <;> rfl

/-- Whether the holder of the office that the first transitional provision of Ley 127 names, the
President of the Councils of State and of Ministers, alone proposes the holders of a route. -/
def r489named : Route → Bool := fun r =>
  r.appointment.nominate.value?.map (fun m => Same.same m
    (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")])) == some true

/-- Whether the holders of a route serve five years. -/
def r489five : Route → Bool := fun r =>
  r.appointment.term.value?.map (fun t => t.term == some { count := 5, unit := .year })
    == some true

/-- Whether the Council of State elects the holders of a route. -/
def r489council : Route → Bool := fun r =>
  r.appointment.appoint.value?.map (fun l =>
    l.any (Same.same (.elect (.other "Consejo de Estado")))) == some true

/-- The last day before the Constitution of 2019. -/
def r489_after_old : Date := { year := 2019, month := 4, day := 9 }

/-- The last day before Ley 131. -/
def r489_dayeve131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of Ley 131. -/
def r489_day131 : Date := { year := 2020, month := 1, day := 16 }

/-- Written after reading: the first Council is proposed under the old title of the office and
elected by the Assembly. -/
theorem r489_after_founding_law :
    r489on r489_law r489founding (r489routes (fun l => l.all
      (fun r => r489named r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Written after reading: the first Council, later in 2019. -/
theorem r489_after_founding_autumn :
    r489on r489_autumn r489founding (r489routes (fun l => l.all
      (fun r => r489named r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Written after reading: the first Council's own class, on a day under the later laws. -/
theorem r489_after_founding_now :
    r489on r489_now r489founding (r489routes (fun l => l.all
      (fun r => r489named r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Written after reading: Ley 127, article 27.1, gives the members five years. -/
theorem r489_after_term_law :
    r489on r489_law r489session (r489routes (fun l => l.all r489five)) = true := by
  and_intros <;> rfl

/-- Written after reading: Ley 127, article 27.1, gives the members five years. -/
theorem r489_after_term_now :
    r489on r489_now r489session (r489routes (fun l => l.all r489five)) = true := by
  and_intros <;> rfl

/-- Written after reading: between sessions the Council of State elects a route. -/
theorem r489_after_council_law :
    r489on r489_law r489recess (r489routes (fun l => l.any r489council)) = true := by
  and_intros <;> rfl

/-- Written after reading: between sessions the Council of State elects a route. -/
theorem r489_after_council_later :
    r489on r489_later r489recess (r489routes (fun l => l.any r489council)) = true := by
  and_intros <;> rfl

/-- Written after reading: whether an election between sessions needs ratification is left open. -/
theorem r489_after_ratify_new :
    r489on r489_new r489recess (r489routes (fun l => l.any
      (fun r => r.appointment.confirm.value? == none))) = true := by
  and_intros <;> rfl

/-- Written after reading: whether an election between sessions needs ratification is left open. -/
theorem r489_after_ratify_later :
    r489on r489_later r489recess (r489routes (fun l => l.any
      (fun r => r.appointment.confirm.value? == none))) = true := by
  and_intros <;> rfl

/-- Written after reading: no ratification before the Constitution of 2019. -/
theorem r489_after_ratify_old :
    r489on r489_after_old r489recess (r489routes (fun l => l.all
      (fun r => r.appointment.confirm.value? == some []))) = true := by
  and_intros <;> rfl

/-- Written after reading: the eighteen members on the last day before Ley 131. -/
theorem r489_after_eve131 :
    r489on r489_dayeve131 r489session (r489routes (fun l => l.any
      (fun r => r489eighteen r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Written after reading: the eighteen members on the first day of Ley 131. -/
theorem r489_after_131 :
    r489on r489_day131 r489session (r489routes (fun l => l.any
      (fun r => r489eighteen r && r489byassembly r))) = true := by
  and_intros <;> rfl

/-- Written after reading: the commission of an exceptional situation still has its seventeen
seats. -/
theorem r489_after_situation_old :
    r489on r489_then r489exceptional (r489routes (fun l => l.all r489seventeen)) = true := by
  and_intros <;> rfl

/-- Written after reading: the Council of an exceptional situation still has its eighteen
members. -/
theorem r489_after_situation_later :
    r489on r489_later r489exceptional (r489routes (fun l => l.any r489eighteen)) = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovElectionsManagementBody
