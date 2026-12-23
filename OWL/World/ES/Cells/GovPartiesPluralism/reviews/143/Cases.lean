import OWL.World.ES.Cells.GovPartiesPluralism.Encoding

/-!
# Spain's party pluralism: the cases of review 143

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 6, 22, 55 and 116; the Organic Law 6/2002 on Political Parties, in its wordings of
29 June 2002 and 1 April 2015; the Organic Law 4/1981 on the states of alarm, exception and
siege; and the Penal Code of 1995, article 515, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- Whether a statement holds for the answer on a day. -/
def r143on : Date → (Answer → Bool) → Bool := fun d p =>
  (cell.standard d).2.value?.map p == some true

/-- Whether a statement holds for the answer on a day, or the cell gives no answer that day:
the form for a day on which a law in force is not in the mirror. -/
def r143unless : Date → (Answer → Bool) → Bool := fun d p =>
  !((cell.standard d).2.value?.map p == some false)

/-- Whether the headline of an answer is that several parties are allowed. -/
def r143headline : Answer → Bool := fun a => a.headline.value? == some .several

/-- Whether the effective answer is that several parties are allowed. -/
def r143several : Answer → Bool := fun a => a.effective.value? == some .several

/-- Whether the effective answer, where it is determined, is that several parties are allowed:
it is not a leading party, a single party or none. -/
def r143free : Answer → Bool := fun a =>
  !(a.effective.value? == some .leading) && !(a.effective.value? == some .single) &&
    !(a.effective.value? == some .banned)

/-- Whether provisions of a kind were found. -/
def r143found : Kind → Answer → Bool := fun k a => (a.conditions k).isFound

/-- Whether no provision of a kind was found. -/
def r143none : Kind → Answer → Bool := fun k a => !(a.conditions k).isFound

/-- Whether the answer on a day holds a gap, in any of its parts. -/
def r143gap : Date → Bool := fun d => (gapsOf (cell.standard d).2).any (fun _ => true)

/-- Whether the kinds found are the same on two days. -/
def r143alike : Date → Date → Bool := fun d e =>
  (cell.standard d).2.value?.map (·.found) == (cell.standard e).2.value?.map (·.found)

/-- The day before the Constitution was published, 28 December 1978. -/
def r143eve : Date := { year := 1978, month := 12, day := 28 }

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r143first : Date := { year := 1978, month := 12, day := 29 }

/-- The day the Organic Law 4/1981 came into force, 6 June 1981. -/
def r143siege : Date := { year := 1981, month := 6, day := 6 }

/-- The day the Penal Code of 1995 came into force, 24 May 1996. -/
def r143code : Date := { year := 1996, month := 5, day := 24 }

/-- The day the Organic Law 6/2002 was published, 28 June 2002, the day before it came into
force. -/
def r143old : Date := { year := 2002, month := 6, day := 28 }

/-- The day the Organic Law 6/2002 came into force, 29 June 2002. -/
def r143law : Date := { year := 2002, month := 6, day := 29 }

/-- The day before the mirror dates the second wording of the Organic Law 6/2002, 31 March
2015. -/
def r143before2015 : Date := { year := 2015, month := 3, day := 31 }

/-- The day the mirror dates the second wording of the Organic Law 6/2002, 1 April 2015. -/
def r143y2015 : Date := { year := 2015, month := 4, day := 1 }

/-- A day in 2026. -/
def r143late : Date := { year := 2026, month := 12, day := 1 }

/-- The Constitution was published on 29 December 1978; the day before is outside the cell. -/
theorem r143_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r143eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day the Constitution was published is inside the cell. -/
theorem r143_day_of_the_constitution_is_inside_the_cell :
    ((cell.standard r143first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 6 of the Constitution, on the parties: «Su creación y el ejercicio de su actividad son
libres dentro del respeto a la Constitución y a la ley.» Where the cell answers on the first
day, its headline is several parties. -/
theorem r143_headline_is_several_on_29_december_1978_where_answered :
    r143unless r143first r143headline = true := by
  and_intros <;> rfl

/-- Article 6 of the Constitution has one wording. Where the cell answers on 28 June 2002, its
headline is several parties. -/
theorem r143_headline_is_several_on_28_june_2002_where_answered :
    r143unless r143old r143headline = true := by
  and_intros <;> rfl

/-- No text of the mirror names a leading party, allows a single party or bans the parties. On
the first day the effective answer is several parties, or it is not determined. -/
theorem r143_effective_is_not_fewer_than_several_on_29_december_1978 :
    r143unless r143first r143free = true := by
  and_intros <;> rfl

/-- The Penal Code of 1995 punishes unlawful associations and names no party. On its first day
the effective answer is several parties, or it is not determined. -/
theorem r143_effective_is_not_fewer_than_several_on_24_may_1996 :
    r143unless r143code r143free = true := by
  and_intros <;> rfl

/-- On 28 June 2002 the effective answer is several parties, or it is not determined. -/
theorem r143_effective_is_not_fewer_than_several_on_28_june_2002 :
    r143unless r143old r143free = true := by
  and_intros <;> rfl

/-- The Constitution names no party. Where the cell answers on the first day, it finds no party
named as leading. -/
theorem r143_no_leading_party_on_29_december_1978_where_answered :
    r143unless r143first (r143none .leadingParty) = true := by
  and_intros <;> rfl

/-- No text of the mirror in force on 28 June 2002 has the parties belong to a front. Where the
cell answers, it finds none. -/
theorem r143_no_compulsory_front_on_28_june_2002_where_answered :
    r143unless r143old (r143none .compulsoryFront) = true := by
  and_intros <;> rfl

/-- Article 13.2 a) of the Organic Law 4/1981 lets a state of exception suspend only rights
«que no podrán ser otros que los enumerados en el apartado uno del artículo cincuenta y cinco de
la Constitución», and that list has neither article 6 nor article 22. Where the cell answers on
6 June 1981, it finds no suspension of parties under emergency law. -/
theorem r143_no_emergency_suspension_on_6_june_1981_where_answered :
    r143unless r143siege (r143none .emergencySuspension) = true := by
  and_intros <;> rfl

/-- The repealing provision of the Organic Law 6/2002 names «la Ley 54/1978, de 4 de diciembre, de
Partidos Políticos, y los artículos vigentes de la Ley 21/1976, de 14 de junio», in force until
that law replaced them. The mirror holds neither. On 24 May 1996 the answer holds a gap. -/
theorem r143_older_parties_law_is_a_gap_on_24_may_1996 :
    r143gap r143code = true := by
  and_intros <;> rfl

/-- The Organic Law 6/2002 came into force «el día siguiente al de su publicación», 29 June 2002.
On 28 June 2002 the older laws that it repeals are still in force, and the answer holds a gap. -/
theorem r143_older_parties_law_is_a_gap_on_28_june_2002 :
    r143gap r143old = true := by
  and_intros <;> rfl

/-- Article 6 of the Constitution is the highest rule on the parties: on 29 June 2002 the headline
is several parties. -/
theorem r143_headline_is_several_on_29_june_2002 :
    r143on r143law r143headline = true := by
  and_intros <;> rfl

/-- On 1 April 2015 the headline is several parties. -/
theorem r143_headline_is_several_on_1_april_2015 :
    r143on r143y2015 r143headline = true := by
  and_intros <;> rfl

/-- In 2026 the headline is several parties. -/
theorem r143_headline_is_several_in_2026 :
    r143on r143late r143headline = true := by
  and_intros <;> rfl

/-- Article 1.1 of the Organic Law 6/2002: «Los españoles podrán crear libremente partidos
políticos». Its conditions dissolve one party and leave the others: on 29 June 2002 the effective
answer is several parties. -/
theorem r143_effective_is_several_on_29_june_2002 :
    r143on r143law r143several = true := by
  and_intros <;> rfl

/-- On the last day of the first wording the effective answer is several parties. -/
theorem r143_effective_is_several_on_31_march_2015 :
    r143on r143before2015 r143several = true := by
  and_intros <;> rfl

/-- Article 1.1 in the wording of 1 April 2015: «Los ciudadanos de la Unión Europea podrán crear
libremente partidos políticos». The effective answer is several parties. -/
theorem r143_effective_is_several_on_1_april_2015 :
    r143on r143y2015 r143several = true := by
  and_intros <;> rfl

/-- In 2026 the effective answer is several parties. -/
theorem r143_effective_is_several_in_2026 :
    r143on r143late r143several = true := by
  and_intros <;> rfl

/-- Article 10.2 of the Organic Law 6/2002: «La disolución judicial de un partido político será
acordada por el órgano jurisdiccional competente en los casos siguientes», and three cases
follow. On 29 June 2002 grounds for dissolution are found. -/
theorem r143_dissolution_grounds_are_found_on_29_june_2002 :
    r143on r143law (r143found .dissolutionGrounds) = true := by
  and_intros <;> rfl

/-- Article 10.2 keeps its three cases in the wording of 1 April 2015, and article 12 bis adds the
«Declaración judicial de extinción de un partido político». Grounds for dissolution are found. -/
theorem r143_dissolution_grounds_are_found_on_1_april_2015 :
    r143on r143y2015 (r143found .dissolutionGrounds) = true := by
  and_intros <;> rfl

/-- In 2026 grounds for dissolution are found. -/
theorem r143_dissolution_grounds_are_found_in_2026 :
    r143on r143late (r143found .dissolutionGrounds) = true := by
  and_intros <;> rfl

/-- Article 3.2 of the Organic Law 6/2002: «Los partidos políticos adquieren personalidad jurídica
por la inscripción en el Registro de Partidos Políticos», on the founding act that the promoters
sign and the documents that go with it. The topic's kind is what a party needs to be registered:
on 29 June 2002 it is found. -/
theorem r143_registration_is_found_on_29_june_2002 :
    r143on r143law (r143found .registrationThreshold) = true := by
  and_intros <;> rfl

/-- Article 3.4 in the wording of 1 April 2015 keeps the registration on the founding act, and
article 3.2 lists what the statutes must hold. What a party needs to be registered is found. -/
theorem r143_registration_is_found_on_1_april_2015 :
    r143on r143y2015 (r143found .registrationThreshold) = true := by
  and_intros <;> rfl

/-- Neither the Constitution nor the Organic Law 6/2002 names a party: on 29 June 2002 no party
named as leading is found. -/
theorem r143_no_leading_party_on_29_june_2002 :
    r143on r143law (r143none .leadingParty) = true := by
  and_intros <;> rfl

/-- On 1 April 2015 no party named as leading is found. -/
theorem r143_no_leading_party_on_1_april_2015 :
    r143on r143y2015 (r143none .leadingParty) = true := by
  and_intros <;> rfl

/-- Article 1.2 of the Organic Law 6/2002: «Nadie puede ser obligado a constituir un partido o a
integrarse o a permanecer en el mismo.» Article 1.3 lets the parties form federations and does
not make them. On 29 June 2002 no compulsory front is found. -/
theorem r143_no_compulsory_front_on_29_june_2002 :
    r143on r143law (r143none .compulsoryFront) = true := by
  and_intros <;> rfl

/-- On 1 April 2015 no compulsory front is found. -/
theorem r143_no_compulsory_front_on_1_april_2015 :
    r143on r143y2015 (r143none .compulsoryFront) = true := by
  and_intros <;> rfl

/-- Article 55.1 of the Constitution lists the rights that a state of exception or of siege may
suspend, and neither article 6 nor article 22 is among them. Article 22.3 of the Organic Law
4/1981 keeps the parties' meetings: they «no podrán ser prohibidas, disueltas ni sometidas a
autorización previa». Article 10.3 of the Organic Law 6/2002 has a party suspended only by a
judge. On 29 June 2002 no suspension under emergency law is found. -/
theorem r143_no_emergency_suspension_on_29_june_2002 :
    r143on r143law (r143none .emergencySuspension) = true := by
  and_intros <;> rfl

/-- On 1 April 2015 no suspension under emergency law is found. -/
theorem r143_no_emergency_suspension_on_1_april_2015 :
    r143on r143y2015 (r143none .emergencySuspension) = true := by
  and_intros <;> rfl

/-- In 2026 no suspension under emergency law is found. -/
theorem r143_no_emergency_suspension_in_2026 :
    r143on r143late (r143none .emergencySuspension) = true := by
  and_intros <;> rfl

/-- The grounds for dissolution and the registration both limit what article 6 grants, and neither
suspends it or sets it aside: on 29 June 2002 the two kinds are found with the same effect. -/
theorem r143_dissolution_and_registration_are_accounted_alike_on_29_june_2002 :
    r143on r143law (fun a =>
      (a.conditions .dissolutionGrounds).equal (a.conditions .registrationThreshold)) = true := by
  and_intros <;> rfl

/-- The wording of 1 April 2015 adds no kind of the checklist and takes none away: the kinds found
are the same the day before it and on its first day. -/
theorem r143_same_kinds_are_found_on_31_march_and_1_april_2015 :
    r143alike r143before2015 r143y2015 = true := by
  and_intros <;> rfl

/-- The kinds found are the same on 29 June 2002 and in 2026. -/
theorem r143_same_kinds_are_found_on_29_june_2002_and_in_2026 :
    r143alike r143law r143late = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPartiesPluralism
