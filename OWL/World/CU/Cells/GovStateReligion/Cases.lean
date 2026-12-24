import OWL.World.CU.Cells.GovStateReligion.Encoding

/-!
# Cuba's state religion: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- A day in 2026, under the Labour Code of that year. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- A day in May 2019, before the electoral law of that year. -/
def may2019 : Date := { year := 2019, month := 5, day := 1 }

/-- The State is secular, so it has no religion, and the answer cites article 15. -/
theorem no_state_religion :
    (cell.standard day2026).1 = "secular-state-since-ley-189" ∧
    (cell.standard day2026).2.value?.map (·.religion) = some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The State had no religion before the electoral law of 2019 either. -/
theorem no_state_religion_in_may_2019 :
    (cell.standard may2019).1 = "secular-state" ∧
    (cell.standard may2019).2.value?.map (·.religion) = some (.determined none [a15]) := by
  and_intros <;> rfl

/-- Whether an office may require a belief is open: what the Constitution and the Labour Code of
2026 forbid is left to a person, and the specific legislation on designated officials is missing. -/
theorem a_belief_for_an_office_is_open :
    (cell.standard day2026).2.value?.map (·.tests) =
      some (.undetermined
        [.human a42 "sin ninguna discriminación por razones de"
          "Whether article 42, with articles 57 and 80 h), forbids an office to require its \
            holder to profess a religion: no article of the Constitution requires a belief for \
            any office, and none forbids such a requirement in so many words.",
          .human n5 "en lo que no se opongan a lo establecido en su legislación específica"
            "Whether articles 11 g), 13 and 316 a) of the Labour Code of 2026, Ley 189/2026, \
              which bar discrimination for religious belief in employment and count \
              discriminatory requirements in a call for a vacant post as such, reach every \
              public office: article 5 leaves how designated and elected posts are taken up to \
              their specific legislation, and applies the Code to them only where it is not \
              opposed to that.",
          .gap "the specific legislation to which article 5 of each Labour Code, Ley 116/2013 \
            and Ley 189/2026, leaves how designated officials take up their posts, for each day \
            from 10 April 2019: among it the general requirements for cuadros that article 45.2 \
            of the Ley 158/2022 names, and the Decreto-Ley 67 of 22 November 2022, on the \
            employment of officials and other designated workers, that the fifth final provision \
            of the Ley 189/2026 names, and which the text mirror does not hold"]) := by
  and_intros <;> rfl

/-- In May 2019 the laws on elections and on the courts are read, and the earlier rules on the
municipal assemblies are still missing. -/
theorem the_earlier_rules_on_assemblies_are_missing_in_may_2019 :
    (cell.standard may2019).2.value?.map (·.tests) =
      some (.undetermined
        [forbidden,
          .human w5 "en lo que no se opongan a lo establecido en su legislación específica"
            "Whether the principle of article 2 b) of the Labour Code of 2013, Ley 116/2013, \
              that a job is obtained with no discrimination for religious beliefs, forbids every \
              public office to require a belief: article 5 leaves how designated and elected \
              posts are taken up to their specific legislation, and applies the Code to them \
              only where it is not opposed to that.",
          .gap "the requirements for the Secretary of a municipal assembly, which article 188 of \
            the Constitution leaves to the law, before 16 January 2020: the Reglamento of the \
            municipal assemblies of 13 September 1995, the one for the provinces of Artemisa and \
            Mayabeque of 4 October 2013, and the Ley No. 91 of 13 July 2000, De los Consejos \
            Populares, which the first final provision of the Ley 132/2019 repealed, and which \
            the text mirror does not hold",
          officials]) := by
  and_intros <;> rfl

/-- The religion is determined on every day, and the tests are not: two points are left to a person,
and a law is missing. -/
theorem the_answer_is_partial :
    isPartial (cell.standard day2026).2 = true ∧
    humanPoints (cell.standard day2026).2 = [forbidden, labour2026] ∧
    (cell.standard day2026).2.value?.map (·.religion.value?) = some (some none) ∧
    (cell.standard day2026).2.value?.map (·.tests.value?) = some none := by
  and_intros <;> rfl

/-- The electoral law of 2019 starts the second version on 13 July 2019, and not a day before. What
is open stays the same, because the law before it is read too. -/
theorem the_electoral_law_starts_the_second_version :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "secular-state" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies1995, officials]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies1995, officials]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The law on the municipal assemblies starts the third version on 16 January 2020, and takes the
earlier rules on those assemblies out of what is missing. -/
theorem the_law_on_assemblies_starts_the_third_version :
    (cell.standard { year := 2020, month := 1, day := 15 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies1995, officials]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, officials]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The law on the courts starts the fourth version on 1 January 2022. What is open stays the same,
because the law before it is read too. -/
theorem the_law_on_courts_starts_the_fourth_version :
    (cell.standard { year := 2021, month := 12, day := 31 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2021, month := 12, day := 31 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, officials]) ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, officials]) ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The Labour Code of 2026 starts the fifth version on 25 September 2026, and the point on labour
law is then about that Code. -/
theorem the_labour_code_starts_the_fifth_version :
    (cell.standard { year := 2026, month := 9, day := 24 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).1 = "secular-state-since-ley-189" ∧
    (cell.standard { year := 2026, month := 9, day := 24 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, officials]) ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2026, officials]) ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "secular-state" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.religion.value?) =
      some (some none) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The reform of article 127, from 18 July 2025, changes nothing here: the answer is the same on
the day before it and on its first day. -/
theorem the_reform_of_2025_changes_nothing :
    (cell.standard { year := 2025, month := 7, day := 17 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2025, month := 7, day := 18 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovStateReligion
