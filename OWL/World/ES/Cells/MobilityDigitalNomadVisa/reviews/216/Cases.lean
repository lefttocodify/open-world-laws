import OWL.World.ES.Cells.MobilityDigitalNomadVisa.Encoding

/-!
# Spain's remote work visa: the cases of review 216

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Ley 14/2013, articles 61,
62, 74 bis to 74 quinquies and 76 and the twentieth additional provision, as the text mirror
holds it.
-/

namespace OWL.World.ES.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- 22 December 2022, the day before the visa existed. -/
def r216eve : Date := { year := 2022, month := 12, day := 22 }

/-- 23 December 2022, the first day of articles 74 bis to 74 quinquies. -/
def r216first : Date := { year := 2022, month := 12, day := 23 }

/-- 9 May 2023, the last day of the first wording of articles 61 and 62. -/
def r216last : Date := { year := 2023, month := 5, day := 9 }

/-- 10 May 2023, the first day of their new wording. -/
def r216change : Date := { year := 2023, month := 5, day := 10 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r216late : Date := { year := 2026, month := 12, day := 1 }

/-- The standard applicant, who asks for the visa from abroad. -/
def r216usual : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- The standard applicant, regularly in Spain, who asks for the authorisation. -/
def r216here : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- Three years of experience and no title. -/
def r216skilled : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 3, hasDegree := false, meetsIncome :=
    true, training := false, inSpain := false, unmet := false, threat := false, citizen :=
    false, beneficiary := false, agreement := false }

/-- Two years of experience and no title. -/
def r216unskilled : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 2, hasDegree := false, meetsIncome :=
    true, training := false, inSpain := false, unmet := false, threat := false, citizen :=
    false, beneficiary := false, agreement := false }

/-- A degree and no experience. -/
def r216graduate : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 0, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- A vocational or business school title and no experience. -/
def r216trained : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 0, hasDegree := false, meetsIncome :=
    true, training := true, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- An applicant aged 17. -/
def r216minor : Local :=
  { age := 17, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- An applicant aged 19. -/
def r216adult : Local :=
  { age := 19, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- Three months of remote work for the employer. -/
def r216settled : Local :=
  { age := 35, monthsRemote := 3, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- An income under the minimum. -/
def r216poor : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome :=
    false, training := false, inSpain := false, unmet := false, threat := false, citizen :=
    false, beneficiary := false, agreement := false }

/-- An applicant who fails another requirement, such as a clean record. -/
def r216failing : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := true, threat := false, citizen := false,
    beneficiary := false, agreement := false }

/-- An applicant whom a report calls a possible threat. -/
def r216danger : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := true, citizen := false,
    beneficiary := false, agreement := false }

/-- A citizen of the European Union. -/
def r216european : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := true,
    beneficiary := false, agreement := false }

/-- A foreigner with free movement under the law of the Union, and under no agreement. -/
def r216relative : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := true, agreement := false }

/-- A foreigner with free movement under an agreement of the Union, and no other right. -/
def r216partner : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false, citizen := false,
    beneficiary := false, agreement := true }

/-- Whether, on a day and for an applicant, a statement holds of the answer. -/
def r216says : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether the applicant may apply. -/
def r216open : Answer → Bool := fun a =>
  a.mayApply.value? == some true

/-- Whether the permit is refused. -/
def r216refused : Answer → Bool := fun a =>
  a.granted.value? == some false

/-- Whether the grant is left without a yes or a no. -/
def r216unsettled : Answer → Bool := fun a =>
  a.granted.value? == none

/-- The mirror dates articles 74 bis to 74 quinquies from 23 December 2022; the day before is
outside the cell. -/
theorem r216_eve_of_the_visa_is_before_the_cell :
    (cell.standard r216eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Articles 74 bis and 74 quater: a foreigner who works at a distance for a company outside Spain
may ask for the visa, with three years of experience. -/
theorem r216_a_remote_worker_may_apply_from_the_first_day :
    r216says r216first r216usual r216open = true := by
  and_intros <;> rfl

/-- The standard applicant meets every requirement of articles 62.3 and 74 ter that the facts
give. -/
theorem r216_the_standard_applicant_is_not_refused :
    r216says r216first r216usual r216refused = false := by
  and_intros <;> rfl

/-- Article 62.3 f) asks for sufficient means, and the twentieth additional provision leaves the
thresholds to instructions, tied to the minimum wage. -/
theorem r216_no_text_held_gives_the_income :
    r216says r216first r216usual (fun a => a.income.value? == none) = true := by
  and_intros <;> rfl

/-- Article 74 quinquies.1: foreigners who are in Spain regularly may ask for the authorisation.
-/
theorem r216_a_foreigner_in_spain_may_apply :
    r216says r216first r216here r216open = true := by
  and_intros <;> rfl

/-- Article 74 bis.2: «o bien con una experiencia profesional mínima de tres años». -/
theorem r216_three_years_of_experience_are_enough :
    r216says r216first r216skilled r216open = true := by
  and_intros <;> rfl

/-- Article 74 bis.2: neither a title nor three years. -/
theorem r216_two_years_without_a_title_are_not_enough :
    r216says r216first r216unskilled r216open = false := by
  and_intros <;> rfl

/-- Article 74 bis.2: «universidades de reconocido prestigio», where the degree is all the
applicant has. -/
theorem r216_the_standing_of_a_university_is_a_judgment :
    r216says r216first r216graduate r216unsettled = true := by
  and_intros <;> rfl

/-- Article 74 bis.2: «escuelas de negocios de reconocido prestigio», where that title is all the
applicant has. -/
theorem r216_the_standing_of_a_school_is_a_judgment :
    r216says r216first r216trained r216unsettled = true := by
  and_intros <;> rfl

/-- Article 62.3 b): «Ser mayor de 18 años». -/
theorem r216_an_applicant_of_17_is_refused :
    r216says r216first r216minor r216refused = true := by
  and_intros <;> rfl

/-- Article 62.3 b) sets no other age. -/
theorem r216_an_applicant_of_19_is_not_refused :
    r216says r216first r216adult r216refused = false := by
  and_intros <;> rfl

/-- Article 74 ter c) and d): «al menos, los últimos tres meses». -/
theorem r216_three_months_of_the_relation_are_enough :
    r216says r216first r216settled r216refused = false := by
  and_intros <;> rfl

/-- Article 62.3 f): «Contar con recursos económicos suficientes». -/
theorem r216_an_income_under_the_minimum_is_refused :
    r216says r216first r216poor r216refused = true := by
  and_intros <;> rfl

/-- Article 62.3 and article 74 ter: the requirements must be shown. -/
theorem r216_another_requirement_unmet_is_refused :
    r216says r216first r216failing r216refused = true := by
  and_intros <;> rfl

/-- Article 61.2: the section does not apply to citizens of the European Union. -/
theorem r216_a_citizen_of_the_union_is_outside_the_section :
    r216says r216first r216european r216open = false := by
  and_intros <;> rfl

/-- Article 61.2, first wording: nor to those the law of the Union gives free movement and
residence. -/
theorem r216_a_beneficiary_is_outside_the_section_until_9_may_2023 :
    r216says r216last r216relative r216open = false := by
  and_intros <;> rfl

/-- Article 61.2, new wording: only citizens, and foreigners with equivalent rights under an
agreement, are left out. -/
theorem r216_a_beneficiary_may_apply_from_10_may_2023 :
    r216says r216change r216relative r216open = true := by
  and_intros <;> rfl

/-- Article 61.2, new wording: «con base en acuerdos entre la Unión Europea y los Estados
miembros, por una parte, y terceros países, por otra». -/
theorem r216_the_new_wording_leaves_out_those_under_an_agreement :
    r216says r216change r216partner r216open = false := by
  and_intros <;> rfl

/-- Article 61.2 keeps the citizens of the Union out. -/
theorem r216_a_citizen_of_the_union_is_still_outside_in_2026 :
    r216says r216late r216european r216open = false := by
  and_intros <;> rfl

/-- Article 62.7: the permit is refused where the body finds, on a report, that the person may be
a threat. -/
theorem r216_a_possible_threat_has_no_sure_grant_from_10_may_2023 :
    r216says r216change r216danger (fun a => a.granted.value? == some true) = false := by
  and_intros <;> rfl

/-- No later wording in the mirror closes the visa. -/
theorem r216_a_remote_worker_may_apply_in_2026 :
    r216says r216late r216usual r216open = true := by
  and_intros <;> rfl

/-- No later wording adds a requirement that the standard applicant fails. -/
theorem r216_the_standard_applicant_is_not_refused_in_2026 :
    r216says r216late r216usual r216refused = false := by
  and_intros <;> rfl

/-- The twentieth additional provision, in its wording of 10 May 2023, still ties the thresholds
to the minimum wage and gives no figure. -/
theorem r216_no_text_held_gives_the_income_in_2026 :
    r216says r216late r216usual (fun a => a.income.value? == none) = true := by
  and_intros <;> rfl

/-! ## Cases written after the encoding was read

These cover the grant that pull request 334 leaves to the instructions of the twentieth additional
provision, in each version and on both sides of 10 May 2023. They name the cell's own blockers. -/

/-- Regularly in Spain, and a report calls the applicant a possible threat. -/
def r216hereDanger : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := false, threat := true,
    citizen := false, beneficiary := false, agreement := false }

/-- Regularly in Spain, with two months of remote work. -/
def r216hereRecent : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := false, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- Abroad, with two months of remote work. -/
def r216recent : Local :=
  { age := 35, monthsRemote := 2, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := false, unmet := false, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- Regularly in Spain, with a degree and no experience. -/
def r216hereGraduate : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 0, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := false, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- Regularly in Spain, aged 17. -/
def r216hereMinor : Local :=
  { age := 17, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := false, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- Regularly in Spain, with an income under the minimum. -/
def r216herePoor : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := false,
    training := false, inSpain := true, unmet := false, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- Regularly in Spain, failing another requirement. -/
def r216hereFailing : Local :=
  { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true, meetsIncome := true,
    training := false, inSpain := true, unmet := true, threat := false,
    citizen := false, beneficiary := false, agreement := false }

/-- The points in the way of the grant, on a day and for an applicant. -/
def r216waits : Date → Local → Option (List Blocker) := fun d l =>
  (cell.fire d l).2.value?.map (·.granted.stops)

/-- The twentieth additional provision: the instructions hold the requirements that applicants for
the authorisation must meet, and the mirror does not hold them. -/
theorem r216_the_authorisation_waits_for_the_instructions :
    (cell.fire r216first r216here).1 = "authorisation" ∧
    r216waits r216first r216here = some [instructions] ∧
    r216waits r216last r216here = some [instructions] ∧
    r216waits r216change r216here = some [instructions] ∧
    r216waits r216late r216here = some [instructions] := by
  and_intros <;> rfl

/-- The same provision speaks of the visas. -/
theorem r216_the_visa_waits_for_the_instructions_too :
    r216waits r216first r216usual = some [visa, instructions] ∧
    r216waits r216last r216usual = some [visa, instructions] ∧
    r216waits r216change r216usual = some [visa, instructions] ∧
    r216waits r216late r216usual = some [visa, instructions] := by
  and_intros <;> rfl

/-- Article 74 ter c) and d) and the same provision, for two months of remote work. -/
theorem r216_a_short_relation_waits_for_the_instructions_too :
    r216waits r216last r216hereRecent = some [relationship, instructions] ∧
    r216waits r216last r216recent = some [relationship, visa, instructions] ∧
    r216waits r216change r216hereRecent = some [relationship, instructions] ∧
    r216waits r216change r216recent = some [relationship, visa, instructions] := by
  and_intros <;> rfl

/-- Article 74 bis.2 and the same provision, for a degree alone. -/
theorem r216_a_graduate_waits_for_the_instructions_too :
    r216waits r216last r216hereGraduate = some [standing, instructions] ∧
    r216waits r216last r216graduate = some [standing, visa, instructions] ∧
    r216waits r216change r216hereGraduate = some [standing, instructions] ∧
    r216waits r216change r216graduate = some [standing, visa, instructions] := by
  and_intros <;> rfl

/-- Article 62.7 adds the body's judgment on its first day, and not the day before. -/
theorem r216_a_threat_is_judged_from_10_may_2023 :
    r216waits r216last r216hereDanger = some [instructions] ∧
    r216waits r216change r216hereDanger = some [judgment, instructions] ∧
    r216waits r216last r216danger = some [visa, instructions] ∧
    r216waits r216change r216danger = some [judgment, visa, instructions] := by
  and_intros <;> rfl

/-- Articles 62.3 and 74 ter: an applicant in Spain who fails a requirement of the Act is refused,
whatever the instructions add. -/
theorem r216_a_failed_requirement_waits_for_no_instruction :
    r216says r216last r216hereMinor r216refused = true ∧
    r216says r216last r216herePoor r216refused = true ∧
    r216says r216last r216hereFailing r216refused = true ∧
    r216says r216change r216hereMinor r216refused = true ∧
    r216says r216change r216herePoor r216refused = true ∧
    r216says r216change r216hereFailing r216refused = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.MobilityDigitalNomadVisa
