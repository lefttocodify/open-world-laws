import OWL.World.ES.Cells.GovPartiesPluralism.Encoding

/-!
# Spain's party pluralism: the cases of review 315

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are the Constitution of 1978,
articles 6, 22 and 55, the Law 54/1978 and the Organic Law 6/2002 on political parties, the
Penal Code of 1995 and the Organic Law 4/1981, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r315eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution came into force. -/
def r315first : Date := { year := 1978, month := 12, day := 29 }

/-- 6 June 1981, the first day of the organic law on the states of alarm, exception and siege. -/
def r315siege : Date := { year := 1981, month := 6, day := 6 }

/-- 28 June 2002, the last day of the parties law of 1978. -/
def r315oldLast : Date := { year := 2002, month := 6, day := 28 }

/-- 29 June 2002, the first day of the parties law of 2002. -/
def r315act : Date := { year := 2002, month := 6, day := 29 }

/-- 1 April 2015, the first day of its reform. -/
def r315reform : Date := { year := 2015, month := 4, day := 1 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r315late : Date := { year := 2026, month := 12, day := 1 }

/-- Whether, on a day, a statement holds of the answer. -/
def r315says : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether provisions of this kind are found on a day. -/
def r315found : Date → Kind → Bool := fun d k =>
  r315says d (fun a => (a.conditions k).isFound)

/-- Article 10.2 of the Organic Law 6/2002, for the citation that a found condition carries. -/
def r315ground : Cite :=
  { source := "ES", provision := "boe-a-2002-12756/articulo-10", version := "2002-06-29"
    language := "es"
    quote := "a) Cuando incurra en supuestos tipificados como asociación ilícita en el Código \
      Penal" }

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r315_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r315eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- No text in force names a party that leads the state or society. -/
theorem r315_no_party_leads_in_1978 :
    r315found r315first .leadingParty = false := by
  and_intros <;> rfl

/-- No text in force has a front that a party must join. -/
theorem r315_no_front_in_1978 :
    r315found r315first .compulsoryFront = false := by
  and_intros <;> rfl

/-- The Organic Law 4/1981 suspends no party, and article 55.1 of the Constitution does not list the
right of association. -/
theorem r315_emergency_law_does_not_suspend_parties_in_1981 :
    r315found r315siege .emergencySuspension = false := by
  and_intros <;> rfl

/-- The last day of the law of 1978 still allows several parties. -/
theorem r315_several_parties_on_28_june_2002 :
    r315says r315oldLast (fun a => a.effective.value? == some .several) = true := by
  and_intros <;> rfl

/-- Article 5 of the Law 54/1978 is in force until the new law repeals it. -/
theorem r315_dissolution_has_grounds_on_28_june_2002 :
    r315found r315oldLast .dissolutionGrounds = true := by
  and_intros <;> rfl

/-- Article 6 of the Constitution is still the highest rule. -/
theorem r315_several_parties_from_29_june_2002 :
    r315says r315act (fun a => a.headline.value? == some .several) = true := by
  and_intros <;> rfl

/-- Article 1 of the Organic Law 6/2002: parties are created freely, under the Constitution and that
law. -/
theorem r315_the_law_of_2002_leaves_several_parties :
    r315says r315act (fun a => a.effective.value? == some .several) = true := by
  and_intros <;> rfl

/-- Article 10.2 of the Organic Law 6/2002: three cases in which a court dissolves a party. -/
theorem r315_dissolution_has_grounds_in_2002 :
    r315found r315act .dissolutionGrounds = true := by
  and_intros <;> rfl

/-- Articles 3 and 4 of the Organic Law 6/2002: a founding act in a public document, and the
register. -/
theorem r315_a_party_is_registered_in_2002 :
    r315found r315act .registrationThreshold = true := by
  and_intros <;> rfl

/-- Article 22.5 of the Constitution, article 515 of the Penal Code and article 12.1 b) of the
Organic Law 6/2002, on a party that carries on a dissolved one. -/
theorem r315_some_kinds_are_banned_in_2002 :
    r315found r315act .bannedKinds = true := by
  and_intros <;> rfl

/-- Article 10 of the Organic Law 6/2002 limits what article 6 of the Constitution grants, and
leaves the rule standing. -/
theorem r315_the_grounds_narrow_and_do_not_set_aside :
    r315says r315act (fun a => (a.conditions .dissolutionGrounds).equal
      (.found .narrows [r315ground])) = true := by
  and_intros <;> rfl

/-- The reform of 2015 opens the creation of parties to the citizens of the European Union, and
allows several still. -/
theorem r315_several_parties_after_the_reform :
    r315says r315reform (fun a => a.effective.value? == some .several) = true := by
  and_intros <;> rfl

/-- Article 10.2 of the Organic Law 6/2002 keeps its three cases. -/
theorem r315_dissolution_has_grounds_after_the_reform :
    r315found r315reform .dissolutionGrounds = true := by
  and_intros <;> rfl

/-- No later wording changes the headline. -/
theorem r315_several_parties_in_2026 :
    r315says r315late (fun a => a.headline.value? == some .several) = true := by
  and_intros <;> rfl

/-- No later wording changes the effective answer. -/
theorem r315_the_law_leaves_several_parties_in_2026 :
    r315says r315late (fun a => a.effective.value? == some .several) = true := by
  and_intros <;> rfl

/-- No text in force names a party that leads the state or society. -/
theorem r315_no_party_leads_in_2026 :
    r315found r315late .leadingParty = false := by
  and_intros <;> rfl

/-- No text in force has a front that a party must join. -/
theorem r315_no_front_in_2026 :
    r315found r315late .compulsoryFront = false := by
  and_intros <;> rfl

/-- The Organic Law 4/1981 is as it was. -/
theorem r315_emergency_law_does_not_suspend_parties_in_2026 :
    r315found r315late .emergencySuspension = false := by
  and_intros <;> rfl

/-! ## Cases written after the encoding was read

These cover the versions that pull request 336 added, on both sides of each day where one
starts. Two of them name the cell's own citations and gap. -/

/-- 5 June 1981, the last day before the organic law on the states of alarm, exception and
siege. -/
def r315siegeEve : Date := { year := 1981, month := 6, day := 5 }

/-- 23 May 1996, the last day before the Penal Code of 1995. -/
def r315penalEve : Date := { year := 1996, month := 5, day := 23 }

/-- 24 May 1996, the first day of the Penal Code of 1995. -/
def r315penal : Date := { year := 1996, month := 5, day := 24 }

/-- On 5 June 1981 the one thing in the way is the law of 1959 on public order. -/
theorem r315_public_order_is_the_only_gap_on_5_june_1981 :
    (cell.standard r315siegeEve).2.stops = [publicOrder] ∧
    (cell.standard r315siege).2.stops = [] := by
  and_intros <;> rfl

/-- Article 6 of the Constitution and article 1 of the Law 54/1978, from 6 June 1981. -/
theorem r315_several_parties_from_6_june_1981 :
    r315says r315siegeEve (fun a => a.headline.value? == some .several) = false ∧
    r315says r315siege (fun a => a.headline.value? == some .several) = true ∧
    r315says r315siege (fun a => a.effective.value? == some .several) = true := by
  and_intros <;> rfl

/-- Articles 2, 3 and 5 of the Law 54/1978 and article 22 of the Constitution: three kinds are
found, and the other four are not. -/
theorem r315_three_kinds_from_6_june_1981 :
    (cell.standard r315siege).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] := by
  and_intros <;> rfl

/-- The Penal Code of 1995 changes neither the effective answer nor the kinds found. -/
theorem r315_the_penal_code_of_1995_leaves_several_parties :
    r315says r315penalEve (fun a => a.effective.value? == some .several) = true ∧
    r315says r315penal (fun a => a.effective.value? == some .several) = true ∧
    (cell.standard r315penalEve).2.value?.map (·.found) =
      (cell.standard r315penal).2.value?.map (·.found) := by
  and_intros <;> rfl

/-- Article 515 of the Penal Code of 1995 bears on the banned kinds from its first day, and not
the day before. -/
theorem r315_article_515_from_24_may_1996 :
    (cell.standard r315penalEve).2.value?.map (·.conditions .bannedKinds) =
      some (.found .narrows [l1, c22crime, c22secret, l5illicit]) ∧
    (cell.standard r315penal).2.value?.map (·.conditions .bannedKinds) =
      some (.found .narrows [l1, c22crime, c22secret, l5illicit, penal1996]) := by
  and_intros <;> rfl

/-- The law of 1978 to its last day, and the law of 2002 from its first: the same three kinds. -/
theorem r315_three_kinds_on_both_sides_of_29_june_2002 :
    (cell.standard r315oldLast).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] ∧
    (cell.standard r315act).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] := by
  and_intros <;> rfl

/-- A party registers under article 2 of the Law 54/1978 to 28 June 2002, and under the Organic Law
6/2002 from the next day. -/
theorem r315_the_register_changes_its_law_on_29_june_2002 :
    (cell.standard r315oldLast).2.value?.map (·.conditions .registrationThreshold) =
      some (.found .narrows [l2, l3]) ∧
    (cell.standard r315act).2.value?.map (·.conditions .registrationThreshold) =
      some (.found .narrows [act2002, registry2002, promoters]) := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPartiesPluralism
