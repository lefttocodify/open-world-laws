import OWL.World.ES.Cells.CivicVotingExclusions.Encoding

/-!
# Spain's exclusion from voting: the cases of review 170

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 23 and 68 and its eighth transitional provision, and the Organic Law 5/1985 on the
general electoral regime, articles 2, 3 and 137 and its eighth additional provision, as the text
mirror holds them.
-/

namespace OWL.World.ES.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- Whether a statement holds for the answer on a day. -/
def r170on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether a statement holds for the answer on a day, or the cell gives no answer that day:
the form for a day on which a law in force is not in the mirror. -/
def r170unless : Date → (Answer → Bool) → Bool := fun d p =>
  !((cell.standard d).2.value?.map p == some false)

/-- Whether the cell found a provision that leaves a kind of citizen out of the vote. -/
def r170found : Kind → Answer → Bool := fun k a =>
  (a.conditions k).isFound

/-- Whether the list of those left out has a group. -/
def r170lists : Group → Answer → Bool := fun g a =>
  a.effective.value?.map (fun e => e.groups.any (fun x => x.group == g)) == some true

/-- Whether the list of those left out, where the cell gives one, lacks a group. -/
def r170lacks : Group → Answer → Bool := fun g a =>
  !(a.effective.value?.map (fun e => e.groups.any (fun x => x.group == g)) == some true)

/-- Whether the list of those left out, where the cell gives one, has no group but the
convicted and, if the cell names them apart, prisoners. -/
def r170alone : Answer → Bool := fun a =>
  !(a.effective.value?.map (fun e =>
    e.groups.all (fun x => x.group == .convicted || x.group == .prisoners)) == some false)

/-- Whether, where the list has people under guardianship and gives their condition, it is
that a court deprives them of the vote in their own case. -/
def r170judged : Answer → Bool := fun a =>
  !(a.effective.value?.map (fun e => e.groups.all (fun x =>
    !(x.group == .underGuardianship) ||
      !(x.condition.value?.map (fun k => k == .byCourt) == some false))) == some false)

/-- The day before the Constitution: 28 December 1978. -/
def r170eve : Date := { year := 1978, month := 12, day := 28 }

/-- The first day of the Constitution: 29 December 1978. -/
def r170first : Date := { year := 1978, month := 12, day := 29 }

/-- The last day before the Organic Law 5/1985: 20 June 1985. -/
def r170old : Date := { year := 1985, month := 6, day := 20 }

/-- The first day of the Organic Law 5/1985: 21 June 1985. -/
def r170law : Date := { year := 1985, month := 6, day := 21 }

/-- The day of the second wording of article 2 of the Organic Law 5/1985: 30 January 2011. -/
def r170y2011 : Date := { year := 2011, month := 1, day := 30 }

/-- The last day of the first wording of article 3 of the Organic Law 5/1985: 6 December 2018. -/
def r170before : Date := { year := 2018, month := 12, day := 6 }

/-- The day of the second wording of article 3 of the Organic Law 5/1985: 7 December 2018. -/
def r170y2018 : Date := { year := 2018, month := 12, day := 7 }

/-- The day of the second wording of article 137 of the Organic Law 5/1985: 7 July 2021. -/
def r170y2021 : Date := { year := 2021, month := 7, day := 7 }

/-- The last day of 2026. -/
def r170last : Date := { year := 2026, month := 12, day := 31 }

/-- The Constitution is in force from 29 December 1978, and the cell covers from that day. The
day before is outside it. -/
theorem r170_day_before_the_constitution_is_outside :
    (cell.standard r170eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The first day is inside the cell. -/
theorem r170_first_day_of_the_constitution_is_inside :
    ((cell.standard r170first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 68.5 of the Constitution: «Son electores y elegibles todos los españoles que estén
en pleno uso de sus derechos políticos.» A written rule gives the vote, so the headline is
an answer where the cell answers on the first day. The case does not say whether the cell
calls the rule universal or qualified. -/
theorem r170_constitution_gives_the_vote_on_the_first_day :
    r170unless r170first (fun a => a.headline.isDetermined) = true := by
  and_intros <;> rfl

/-- The headline is an answer at the end of 2026. -/
theorem r170_constitution_gives_the_vote_at_the_end_of_2026 :
    r170on r170last (fun a => a.headline.isDetermined) = true := by
  and_intros <;> rfl

/-- On the last day before the Organic Law 5/1985 the electoral rules of 1977 were in force,
which the mirror does not hold. Where the cell answers that day, the headline is an answer. -/
theorem r170_headline_is_an_answer_on_20_june_1985_where_the_cell_answers :
    r170unless r170old (fun a => a.headline.isDetermined) = true := by
  and_intros <;> rfl

/-- Article 68.5 of the Constitution: «La ley reconocerá y el Estado facilitará el ejercicio del
derecho de sufragio a los españoles que se encuentren fuera del territorio de España.»
Article 75 of the Organic Law 5/1985 says how the absent residents who live abroad vote. No
provision leaves citizens abroad out of the vote. -/
theorem r170_citizens_abroad_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .abroad) = false := by
  and_intros <;> rfl

/-- Members of the armed forces. Article 6 of the Organic Law 5/1985 keeps professional soldiers
in active service from standing, which leaves the vote intact, and article 74 has the
Government secure the vote of those doing military service. The search of the Constitution
and of the Organic Law 5/1985 found no provision that leaves them out of the vote. -/
theorem r170_soldiers_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .military) = false := by
  and_intros <;> rfl

/-- Members of the police. Article 6 keeps them from standing, which leaves the vote intact. The
search of the Constitution and of the Organic Law 5/1985 found no provision that leaves them
out of the vote. -/
theorem r170_police_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .police) = false := by
  and_intros <;> rfl

/-- Citizens by naturalisation. The search of the Constitution and of the Organic Law 5/1985
found no provision that leaves them out of the vote. -/
theorem r170_naturalised_citizens_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .naturalised) = false := by
  and_intros <;> rfl

/-- Ministers of religion. The search of the Constitution and of the Organic Law 5/1985 found no
provision that leaves them out of the vote. -/
theorem r170_ministers_of_religion_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .clergy) = false := by
  and_intros <;> rfl

/-- People who cannot read and write. Article 87 of the Organic Law 5/1985 lets voters who
cannot read be helped by a person they trust. The search of the Constitution and of the
Organic Law 5/1985 found no provision that leaves them out of the vote. -/
theorem r170_people_who_cannot_read_are_not_found_on_21_june_1985 :
    r170on r170law (r170found .illiterate) = false := by
  and_intros <;> rfl

/-- Paragraph 3 of article 2 of the Organic Law 5/1985, added in the wording of 30 January 2011,
asks for an entry in the census of Spaniards resident in Spain in municipal elections alone.
The question is of a general election: citizens abroad are not in the list of those left
out. -/
theorem r170_citizens_abroad_are_not_left_out_on_30_january_2011 :
    r170on r170y2011 (r170lacks .abroad) = true := by
  and_intros <;> rfl

/-- On the last day of the first wording of article 3, a provision still leaves people declared
without legal capacity out of the vote. -/
theorem r170_people_declared_incapable_are_still_found_on_6_december_2018 :
    r170on r170before (r170found .underGuardianship) = true := by
  and_intros <;> rfl

/-- On that day they are still in the list of those left out. -/
theorem r170_people_declared_incapable_are_still_left_out_on_6_december_2018 :
    r170on r170before (r170lists .underGuardianship) = true := by
  and_intros <;> rfl

/-- The wording of 7 December 2018 of article 3.1 of the Organic Law 5/1985 has letters b) and
c) as «(Suprimida)», and the eighth additional provision says of the people whose vote was
limited for a disability that they «quedan reintegradas plenamente en el mismo por
ministerio de la ley». No provision leaves people declared without legal capacity out of the
vote. -/
theorem r170_people_declared_incapable_are_not_found_from_7_december_2018 :
    r170on r170y2018 (r170found .underGuardianship) = false := by
  and_intros <;> rfl

/-- They are not in the list of those left out. -/
theorem r170_people_declared_incapable_are_not_left_out_from_7_december_2018 :
    r170on r170y2018 (r170lacks .underGuardianship) = true := by
  and_intros <;> rfl

/-- Letter a) of article 3.1 stands in the wording of 7 December 2018: a provision leaves
convicted people out of the vote. -/
theorem r170_convicted_are_found_on_7_december_2018 :
    r170on r170y2018 (r170found .convicted) = true := by
  and_intros <;> rfl

/-- The convicted are in the list of those left out on 7 December 2018. -/
theorem r170_convicted_are_left_out_on_7_december_2018 :
    r170on r170y2018 (r170lists .convicted) = true := by
  and_intros <;> rfl

/-- With letters b) and c) gone, the list of those left out has the convicted and, if the cell
names them apart, prisoners, and no other group. -/
theorem r170_no_one_else_is_left_out_from_7_december_2018 :
    r170on r170y2018 r170alone = true := by
  and_intros <;> rfl

/-- The wording of 7 July 2021 of article 137 no longer adds the loss of the vote to the
penalties of the electoral offences. Letter a) of article 3.1 stands: a provision leaves out
of the vote those sentenced to lose it. -/
theorem r170_convicted_are_found_on_7_july_2021 :
    r170on r170y2021 (r170found .convicted) = true := by
  and_intros <;> rfl

/-- At the end of 2026 letter a) of article 3.1 still stands. -/
theorem r170_convicted_are_found_at_the_end_of_2026 :
    r170on r170last (r170found .convicted) = true := by
  and_intros <;> rfl

/-- At the end of 2026 no provision leaves people declared without legal capacity out of the
vote. -/
theorem r170_people_declared_incapable_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .underGuardianship) = false := by
  and_intros <;> rfl

/-- At the end of 2026 they are not in the list of those left out. -/
theorem r170_people_declared_incapable_are_not_left_out_at_the_end_of_2026 :
    r170on r170last (r170lacks .underGuardianship) = true := by
  and_intros <;> rfl

/-- At the end of 2026 citizens abroad are not in the list of those left out. -/
theorem r170_citizens_abroad_are_not_left_out_at_the_end_of_2026 :
    r170on r170last (r170lacks .abroad) = true := by
  and_intros <;> rfl

/-- At the end of 2026 the list of those left out, where the cell gives one, has no group but
the convicted and, if the cell names them apart, prisoners. -/
theorem r170_no_one_else_is_left_out_at_the_end_of_2026 :
    r170on r170last r170alone = true := by
  and_intros <;> rfl

/-- At the end of 2026 the search still finds no provision that leaves this kind of citizen out
of the vote. -/
theorem r170_soldiers_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .military) = false := by
  and_intros <;> rfl

/-- At the end of 2026 the search still finds no provision that leaves this kind of citizen out
of the vote. -/
theorem r170_police_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .police) = false := by
  and_intros <;> rfl

/-- At the end of 2026 the search still finds no provision that leaves this kind of citizen out
of the vote. -/
theorem r170_naturalised_citizens_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .naturalised) = false := by
  and_intros <;> rfl

/-- At the end of 2026 the search still finds no provision that leaves this kind of citizen out
of the vote. -/
theorem r170_ministers_of_religion_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .clergy) = false := by
  and_intros <;> rfl

/-- At the end of 2026 the search still finds no provision that leaves this kind of citizen out
of the vote. -/
theorem r170_people_who_cannot_read_are_not_found_at_the_end_of_2026 :
    r170on r170last (r170found .illiterate) = false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicVotingExclusions
