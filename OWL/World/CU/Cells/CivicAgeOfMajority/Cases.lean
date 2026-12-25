import OWL.World.CU.Cells.CivicAgeOfMajority.Encoding

/-!
# Cuba's age of majority: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- The first day of the Civil Code, and of the cell. -/
def firstDay : Date := { year := 1988, month := 4, day := 12 }

/-- The last day before the mirror holds the Constitution of 1976. -/
def beforeReform : Date := { year := 1992, month := 7, day := 12 }

/-- The first day on which the mirror holds the Constitution of 1976. -/
def reformDay : Date := { year := 1992, month := 7, day := 13 }

/-- The last day of the Constitution of 1976. -/
def lastOfEarlierConstitution : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def constitutionDay : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Código de Procesos came into force. -/
def beforeProcess : Date := { year := 2021, month := 12, day := 31 }

/-- The first day of the Código de Procesos. -/
def processDay : Date := { year := 2022, month := 1, day := 1 }

/-- The last day of the first wording of article 29 of the Civil Code. -/
def beforeFamilyCode : Date := { year := 2022, month := 9, day := 26 }

/-- The first day of the Código de las Familias. -/
def familyCodeDay : Date := { year := 2022, month := 9, day := 27 }

/-- The day before the Ley de Ciudadanía came into force. -/
def beforeCitizenshipLaw : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of the Ley de Ciudadanía. -/
def citizenshipLawDay : Date := { year := 2026, month := 11, day := 1 }

/-- A day in December 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard question: a Cuban citizen comes of age at eighteen, under article 29.3 of the
Civil Code. -/
theorem standard_question_is_eighteen :
    (cell.standard day2026).1 = "eighteen" ∧
    (cell.standard day2026).2 = .determined { age := { years := 18 } } [cc29full] := by
  and_intros <;> rfl

/-- The first day the cell covers already has eighteen, under article 29.1 a). -/
theorem first_day_is_eighteen :
    (cell.standard firstDay).1 = "eighteen" ∧
    (cell.standard firstDay).2 =
      .determined { age := { years := 18 } } [cc29first, cc29age] := by
  and_intros <;> rfl

/-- The day before is outside the cell: the mirror does not hold the law before the Civil Code. -/
theorem day_before_is_outside :
    (cell.standard { year := 1988, month := 4, day := 11 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1988, month := 4, day := 11 }).2 = true := by
  and_intros <;> rfl

/-- Eighteen on the last and first days of the versions, each with the words then in force. -/
theorem eighteen_across_the_versions :
    (cell.standard beforeReform).1 = "eighteen" ∧
    (cell.standard beforeReform).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard reformDay).1 = "eighteen" ∧
    (cell.standard reformDay).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard lastOfEarlierConstitution).1 = "eighteen" ∧
    (cell.standard lastOfEarlierConstitution).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard constitutionDay).1 = "eighteen" ∧
    (cell.standard constitutionDay).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard beforeProcess).1 = "eighteen" ∧
    (cell.standard beforeProcess).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard processDay).1 = "eighteen" ∧
    (cell.standard processDay).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard beforeFamilyCode).1 = "eighteen" ∧
    (cell.standard beforeFamilyCode).2 = .determined eighteen [cc29first, cc29age] ∧
    (cell.standard familyCodeDay).1 = "eighteen" ∧
    (cell.standard familyCodeDay).2 = .determined eighteen [cc29full] ∧
    (cell.standard beforeCitizenshipLaw).1 = "eighteen" ∧
    (cell.standard beforeCitizenshipLaw).2 = .determined eighteen [cc29full] ∧
    (cell.standard citizenshipLawDay).1 = "eighteen" ∧
    (cell.standard citizenshipLawDay).2 = .determined eighteen [cc29full] := by
  and_intros <;> rfl

/-- Nothing stands in the way of the standard answer. -/
theorem standard_answer_is_whole :
    blockersOf (cell.standard firstDay).2 = [] ∧
    blockersOf (cell.standard familyCodeDay).2 = [] ∧
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- A citizen of another State: article 12.1 gives the law of that State, in every version. -/
theorem foreigner_waits_for_their_own_law :
    (cell.fire firstDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire firstDay { standing := .notCitizen }).2 =
      .undetermined [citizenship] ∧
    (cell.fire constitutionDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire constitutionDay { standing := .notCitizen }).2 =
      .undetermined [citizenship] ∧
    (cell.fire processDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire processDay { standing := .notCitizen }).2 =
      .undetermined [citizenship] ∧
    (cell.fire familyCodeDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire familyCodeDay { standing := .notCitizen }).2 =
      .undetermined [citizenship] ∧
    (cell.fire citizenshipLawDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire citizenshipLawDay { standing := .notCitizen }).2 =
      .undetermined [citizenship] := by
  and_intros <;> rfl

/-- A citizen of two other States: the text does not say which of them counts. -/
theorem several_citizenships_are_undetermined :
    (cell.fire firstDay { standing := .several }).1 = "several-citizenships" ∧
    (cell.fire firstDay { standing := .several }).2 =
      .undetermined [severalStates, citizenship] ∧
    (cell.fire constitutionDay { standing := .several }).1 = "several-citizenships" ∧
    (cell.fire constitutionDay { standing := .several }).2 =
      .undetermined [severalStates, citizenship] ∧
    (cell.fire processDay { standing := .several }).1 = "several-citizenships" ∧
    (cell.fire processDay { standing := .several }).2 =
      .undetermined [severalStates, citizenship] ∧
    (cell.fire familyCodeDay { standing := .several }).1 = "several-citizenships" ∧
    (cell.fire familyCodeDay { standing := .several }).2 =
      .undetermined [severalStates, citizenship] ∧
    (cell.fire citizenshipLawDay { standing := .several }).1 = "several-citizenships" ∧
    (cell.fire citizenshipLawDay { standing := .several }).2 =
      .undetermined [severalStates, citizenship] := by
  and_intros <;> rfl

/-- A person with no citizenship who does not live in Cuba: the text names no law. -/
theorem stateless_abroad_is_undetermined :
    (cell.fire firstDay { standing := .statelessAbroad }).1 = "stateless-abroad" ∧
    (cell.fire firstDay { standing := .statelessAbroad }).2 =
      .undetermined [statelessElsewhere] ∧
    (cell.fire constitutionDay { standing := .statelessAbroad }).1 = "stateless-abroad" ∧
    (cell.fire constitutionDay { standing := .statelessAbroad }).2 =
      .undetermined [statelessElsewhere] ∧
    (cell.fire processDay { standing := .statelessAbroad }).1 = "stateless-abroad" ∧
    (cell.fire processDay { standing := .statelessAbroad }).2 =
      .undetermined [statelessElsewhere] ∧
    (cell.fire familyCodeDay { standing := .statelessAbroad }).1 = "stateless-abroad" ∧
    (cell.fire familyCodeDay { standing := .statelessAbroad }).2 =
      .undetermined [statelessElsewhere] ∧
    (cell.fire citizenshipLawDay { standing := .statelessAbroad }).1 = "stateless-abroad" ∧
    (cell.fire citizenshipLawDay { standing := .statelessAbroad }).2 =
      .undetermined [statelessElsewhere] := by
  and_intros <;> rfl

/-- A person with no citizenship who lives in Cuba: Cuban law, and so eighteen. -/
theorem stateless_resident_is_eighteen :
    (cell.fire firstDay { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire firstDay { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29first, cc29age] ∧
    (cell.fire constitutionDay { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire constitutionDay { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29first, cc29age] ∧
    (cell.fire processDay { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire processDay { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29first, cc29age] ∧
    (cell.fire beforeFamilyCode { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire beforeFamilyCode { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29first, cc29age] ∧
    (cell.fire familyCodeDay { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire familyCodeDay { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29full] ∧
    (cell.fire citizenshipLawDay { standing := .statelessResident }).1 = "stateless-resident" ∧
    (cell.fire citizenshipLawDay { standing := .statelessResident }).2 =
      .determined { age := { years := 18 } } [cc12stateless, cc29full] := by
  and_intros <;> rfl

/-- A Cuban citizen with another citizenship: the Constitution of 2019 and the Ley de Ciudadanía
each change what is open. -/
theorem dual_citizen_changes_with_the_law :
    (cell.fire firstDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire firstDay { standing := .dual }).2 =
      .undetermined [severalStates, earlierConstitution, citizenship] ∧
    (cell.fire beforeReform { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire beforeReform { standing := .dual }).2 =
      .undetermined [severalStates, earlierConstitution, citizenship] ∧
    (cell.fire reformDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire reformDay { standing := .dual }).2 = .undetermined [notAdmitted, citizenship] ∧
    (cell.fire lastOfEarlierConstitution { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire lastOfEarlierConstitution { standing := .dual }).2 =
      .undetermined [notAdmitted, citizenship] ∧
    (cell.fire constitutionDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire constitutionDay { standing := .dual }).2 =
      .undetermined [cubanAbroad, citizenship] ∧
    (cell.fire processDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire processDay { standing := .dual }).2 =
      .undetermined [cubanAbroad, citizenship] ∧
    (cell.fire familyCodeDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire familyCodeDay { standing := .dual }).2 =
      .undetermined [cubanAbroad, citizenship] ∧
    (cell.fire beforeCitizenshipLaw { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire beforeCitizenshipLaw { standing := .dual }).2 =
      .undetermined [cubanAbroad, citizenship] ∧
    (cell.fire citizenshipLawDay { standing := .dual }).1 = "dual-citizen" ∧
    (cell.fire citizenshipLawDay { standing := .dual }).2 =
      .undetermined [cubanAbroad, citizenship] := by
  and_intros <;> rfl

/-- From 13 July 1992 only the class of a Cuban citizen with another citizenship changes. -/
theorem other_classes_on_the_day_of_1992 :
    cell.fire reformDay { standing := .notCitizen } =
      ("not-a-citizen", .undetermined [citizenship]) ∧
    cell.fire reformDay { standing := .several } =
      ("several-citizenships", .undetermined [severalStates, citizenship]) ∧
    cell.fire reformDay { standing := .statelessAbroad } =
      ("stateless-abroad", .undetermined [statelessElsewhere]) ∧
    cell.fire reformDay { standing := .early } =
      ("full-capacity-before-eighteen", .undetermined [marriage]) ∧
    cell.fire reformDay { standing := .declared } =
      ("declared-incapable-before", .undetermined [incapable]) ∧
    cell.fire reformDay { standing := .restricted } =
      ("restricted-capacity", .undetermined [restriction]) ∧
    cell.fire reformDay { standing := .statelessResident } =
      ("stateless-resident", .determined eighteen [cc12stateless, cc29first, cc29age]) := by
  and_intros <;> rfl

/-- A person who married before eighteen had full capacity from then on, until 26 September 2022:
the age is that of the marriage. -/
theorem marriage_before_eighteen_waits_for_its_day :
    (cell.fire firstDay { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire firstDay { standing := .early }).2 =
      .undetermined [marriage] ∧
    (cell.fire constitutionDay { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire constitutionDay { standing := .early }).2 =
      .undetermined [marriage] ∧
    (cell.fire processDay { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire processDay { standing := .early }).2 =
      .undetermined [marriage] ∧
    (cell.fire beforeFamilyCode { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire beforeFamilyCode { standing := .early }).2 =
      .undetermined [marriage] := by
  and_intros <;> rfl

/-- After the repeal, whether they kept that capacity is left to a person. -/
theorem capacity_by_marriage_after_the_repeal :
    (cell.fire familyCodeDay { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire familyCodeDay { standing := .early }).2 =
      .undetermined [acquiredCapacity, marriage] ∧
    (cell.fire day2026 { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire day2026 { standing := .early }).2 =
      .undetermined [acquiredCapacity, marriage] := by
  and_intros <;> rfl

/-- A person whom a court provides with supports: open from the first day of the Código de
Procesos. Before it no such judgment existed. -/
theorem supports_under_the_process_code :
    (cell.fire beforeProcess { standing := .limited }).1 = "eighteen" ∧
    (cell.fire processDay { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire processDay { standing := .limited }).2 =
      .undetermined [processSupports] ∧
    (cell.fire beforeFamilyCode { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire beforeFamilyCode { standing := .limited }).2 =
      .undetermined [processSupports] := by
  and_intros <;> rfl

/-- A person whose acts a judgment limits: whether full capacity comes at eighteen is left to a
person. -/
theorem limited_by_judgment_is_undetermined :
    (cell.fire familyCodeDay { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire familyCodeDay { standing := .limited }).2 =
      .undetermined [limitedActs] ∧
    (cell.fire day2026 { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire day2026 { standing := .limited }).2 =
      .undetermined [limitedActs] := by
  and_intros <;> rfl

/-- A person declared incapable until 26 September 2022: no age gives them full capacity. -/
theorem declared_incapable_has_no_capacity :
    (cell.fire firstDay { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire firstDay { standing := .declared }).2 =
      .undetermined [incapable] ∧
    (cell.fire constitutionDay { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire constitutionDay { standing := .declared }).2 =
      .undetermined [incapable] ∧
    (cell.fire processDay { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire processDay { standing := .declared }).2 =
      .undetermined [incapable] ∧
    (cell.fire beforeFamilyCode { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire beforeFamilyCode { standing := .declared }).2 =
      .undetermined [incapable] := by
  and_intros <;> rfl

/-- The same person, not yet reviewed, since then: the same answer within the two years set for
the review and after them. -/
theorem declared_incapable_before_is_undetermined :
    (cell.fire familyCodeDay { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire familyCodeDay { standing := .declared }).2 =
      .undetermined [earlierDeclaration, review] ∧
    (cell.fire day2026 { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire day2026 { standing := .declared }).2 =
      .undetermined [earlierDeclaration, review] := by
  and_intros <;> rfl

/-- A person whose capacity article 30 restricted: no age holds the answer until 26 September
2022, and eighteen since. -/
theorem restricted_until_the_family_code :
    (cell.fire firstDay { standing := .restricted }).1 = "restricted-capacity" ∧
    (cell.fire firstDay { standing := .restricted }).2 =
      .undetermined [restriction] ∧
    (cell.fire constitutionDay { standing := .restricted }).1 = "restricted-capacity" ∧
    (cell.fire constitutionDay { standing := .restricted }).2 =
      .undetermined [restriction] ∧
    (cell.fire processDay { standing := .restricted }).1 = "restricted-capacity" ∧
    (cell.fire processDay { standing := .restricted }).2 =
      .undetermined [restriction] ∧
    (cell.fire beforeFamilyCode { standing := .restricted }).1 = "restricted-capacity" ∧
    (cell.fire beforeFamilyCode { standing := .restricted }).2 =
      .undetermined [restriction] ∧
    (cell.fire familyCodeDay { standing := .restricted }).1 = "eighteen" ∧
    (cell.fire familyCodeDay { standing := .restricted }).2.value? =
      some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The standard person is the citizen in no other class. -/
theorem citizen_is_the_standard_person :
    (cell.fire day2026 { standing := .citizen }).1 = "eighteen" ∧
    (cell.fire day2026 { standing := .citizen }).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfMajority
