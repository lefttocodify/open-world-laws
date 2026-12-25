import OWL.World.CU.Cells.CivicVotingExclusions.Encoding

/-!
# Cuba's exclusion from voting: the cases of review 584

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The code a sentence falls under is that of
the cell's `Local.lean`, which the reading allows.

The cases say which groups are left out, and on what condition only where the text leaves no
second reading.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

def r584_answer : Date → Code → Option Answer :=
  fun d c => (cell.fire d { code := c }).2.value?

def r584_has : Date → Code → Group → Bool :=
  fun d c g => (r584_answer d c).any (fun n => n.effective.value?.any (fun e =>
    e.groups.any (fun x => Same.same x.group g)))

def r584_on : Date → Code → Group → Condition → Bool :=
  fun d c g k => (r584_answer d c).any (fun n => n.effective.value?.any (fun e =>
    e.groups.any (fun x =>
      Same.same x.group g && x.condition.value?.any (fun y => Same.same y k))))

def r584_found : Date → Code → Kind → Bool :=
  fun d c k => (r584_answer d c).any (fun n => (n.conditions k).isFound)

def r584_none : Date → Code → Kind → Bool :=
  fun d c k => (r584_answer d c).any (fun n => !(n.conditions k).isFound)

def r584_qualified : Date → Bool :=
  fun d => (r584_answer d .current).any (fun n =>
    n.headline.value?.any (fun h => Same.same h .qualified))

def r584_constitution : Date := { year := 2019, month := 4, day := 10 }
def r584_last_of_ley72 : Date := { year := 2019, month := 7, day := 12 }
def r584_ley127 : Date := { year := 2019, month := 7, day := 13 }
def r584_last_of_ley62 : Date := { year := 2022, month := 11, day := 28 }
def r584_code2022 : Date := { year := 2022, month := 11, day := 29 }
def r584_migration : Date := { year := 2026, month := 11, day := 1 }

/-- Constitution article 205 itself leaves citizens of voting age out. -/
theorem r584_headline_at_the_constitution : r584_qualified r584_constitution = true := by
  and_intros <;> rfl

theorem r584_headline_at_the_last_version : r584_qualified r584_migration = true := by
  and_intros <;> rfl

/-- Ley 72 article 7 b): all who are sentenced to prison. -/
theorem r584_prisoners_under_ley_72 :
    r584_on r584_constitution .current .prisoners .all = true ∧
      r584_on r584_last_of_ley72 .current .prisoners .all = true := by
  and_intros <;> rfl

/-- Ley 62 article 37.2: the loss comes with every sentence of prison. -/
theorem r584_prisoners_under_ley_127 :
    r584_on r584_ley127 .current .prisoners .all = true ∧
      r584_on r584_last_of_ley62 .current .prisoners .all = true := by
  and_intros <;> rfl

/-- Ley 151 article 42.3: always with prison; a power to suspend it does not undo that. -/
theorem r584_prisoners_under_ley_151 :
    r584_on r584_code2022 .current .prisoners .all = true ∧
      r584_on r584_migration .current .prisoners .all = true := by
  and_intros <;> rfl

/-- An offence kept under Ley 62 or Ley 21 loses the vote with prison too. -/
theorem r584_prisoners_under_the_old_code_of_1987 :
    r584_on r584_code2022 .of1987 .prisoners .all = true := by
  and_intros <;> rfl

theorem r584_prisoners_under_the_code_of_1979 :
    r584_on r584_ley127 .of1979 .prisoners .all = true ∧
      r584_on r584_code2022 .of1979 .prisoners .all = true := by
  and_intros <;> rfl

/-- The Código de Defensa Social is not held: nothing held says what its sentences take. -/
theorem r584_defensa_social_is_not_settled :
    r584_on r584_ley127 .of1936 .prisoners .all = false ∧
      r584_on r584_code2022 .of1936 .prisoners .all = false := by
  and_intros <;> rfl

/-- Ley 62 article 37.3: a court may carry the loss beyond the prison term. -/
theorem r584_convicted_by_court_under_ley_62 :
    r584_on r584_ley127 .current .convicted .byCourt = true := by
  and_intros <;> rfl

/-- Ley 151 article 42.2: a court may impose the loss with a sanction served at liberty. -/
theorem r584_convicted_by_court_under_ley_151 :
    r584_on r584_code2022 .current .convicted .byCourt = true := by
  and_intros <;> rfl

/-- Constitution article 205 a) and the electoral laws: capacity restricted by a court. -/
theorem r584_guardianship_at_the_constitution :
    r584_has r584_constitution .current .underGuardianship = true ∧
      r584_has r584_ley127 .current .underGuardianship = true := by
  and_intros <;> rfl

theorem r584_guardianship_is_still_written :
    r584_found r584_migration .current .underGuardianship = true := by
  and_intros <;> rfl

/-- Constitution article 205 c): those who do not meet the residence the law asks. -/
theorem r584_abroad_at_the_constitution :
    r584_has r584_constitution .current .abroad = true := by
  and_intros <;> rfl

theorem r584_abroad_under_ley_127 :
    r584_has r584_ley127 .current .abroad = true ∧
      r584_has r584_migration .current .abroad = true := by
  and_intros <;> rfl

theorem r584_members_of_the_forces_keep_the_vote :
    r584_none r584_constitution .current .military = true ∧
      r584_none r584_ley127 .current .military = true ∧
      r584_none r584_migration .current .police = true := by
  and_intros <;> rfl

theorem r584_no_text_on_naturalised_clergy_or_illiterate :
    r584_none r584_ley127 .current .naturalised = true ∧
      r584_none r584_ley127 .current .clergy = true ∧
      r584_none r584_ley127 .current .illiterate = true := by
  and_intros <;> rfl

/-- The checklist group of the forces and police is not in the effective list. -/
theorem r584_forces_are_not_left_out :
    r584_has r584_constitution .current .military = false ∧
      r584_has r584_ley127 .current .police = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicVotingExclusions
