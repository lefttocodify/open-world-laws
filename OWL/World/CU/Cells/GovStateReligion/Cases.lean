import OWL.World.CU.Cells.GovStateReligion.Encoding

/-!
# Cuba's state religion: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- A day in 2026, after the newest wording of each text that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in May 2019, before the electoral law of that year. -/
def may2019 : Date := { year := 2019, month := 5, day := 1 }

/-- The State is secular, so it has no religion, and the answer cites article 15. -/
theorem no_state_religion :
    (cell.standard day2026).1 = "secular-state-since-ley-140" ∧
    (cell.standard day2026).2.value?.map (·.religion) = some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The State had no religion before the electoral law of 2019 either. -/
theorem no_state_religion_in_may_2019 :
    (cell.standard may2019).1 = "secular-state" ∧
    (cell.standard may2019).2.value?.map (·.religion) = some (.determined none [a15]) := by
  and_intros <;> rfl

/-- Whether an office may require a belief is open: what articles 42, 57 and 80 h) forbid is left to
a person, and since 2022 nothing else stands in the way. -/
theorem a_belief_for_an_office_is_open :
    (cell.standard day2026).2.value?.map (·.tests) =
      some (.undetermined
        [.human a42 "sin ninguna discriminación por razones de"
          "Whether article 42, with articles 57 and 80 h), forbids an office to require its \
            holder to profess a religion: no article requires a belief for any office, and none \
            forbids such a requirement in so many words."]) := by
  and_intros <;> rfl

/-- In May 2019 three sets of earlier laws on offices are missing too: on elections, on the
municipal assemblies and on the courts. -/
theorem the_earlier_laws_are_missing_in_may_2019 :
    (cell.standard may2019).2.value?.map (·.tests) =
      some (.undetermined
        [forbidden,
          .gap "the Ley No. 72, Ley Electoral, of 29 October 1992, which was in force until the \
            first final provision of the Ley 127/2019 repealed it, and which the text mirror does \
            not hold",
          .gap "the requirements for the Secretary of a municipal assembly, which article 188 of \
            the Constitution leaves to the law, before 16 January 2020: the Reglamento of the \
            municipal assemblies of 13 September 1995, the one for the provinces of Artemisa and \
            Mayabeque of 4 October 2013, and the Ley No. 91 of 13 July 2000, De los Consejos \
            Populares, which the first final provision of the Ley 132/2019 repealed, and which \
            the text mirror does not hold",
          .gap "the requirements for the magistrates and judges, which article 147 of the \
            Constitution leaves to the law, before 1 January 2022: the Ley No. 82 of 11 July \
            1997, De los Tribunales Populares, and the Decreto-Ley No. 195 of 23 August 1999, on \
            the selection and election of lay judges, which the fifth final provision of the Ley \
            140/2021 repealed, and which the text mirror does not hold"]) := by
  and_intros <;> rfl

/-- The religion is determined on every day, and the tests are not. A gap in the texts makes the
answer partial until the end of 2021, and none does since. -/
theorem no_text_is_missing_since_2022 :
    isPartial (cell.standard { year := 2021, month := 12, day := 31 }).2 = true ∧
    isPartial (cell.standard { year := 2022, month := 1, day := 1 }).2 = false ∧
    isPartial (cell.standard day2026).2 = false ∧
    (cell.standard day2026).2.value?.map (·.religion.value?) = some (some none) ∧
    (cell.standard day2026).2.value?.map (·.tests.value?) = some none := by
  and_intros <;> rfl

/-- The electoral law of 2019 starts the second version on 13 July 2019, and not a day before. -/
theorem the_electoral_law_starts_the_second_version :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "secular-state" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, electoral1992, assemblies1995, courts1997]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, assemblies1995, courts1997]) := by
  and_intros <;> rfl

/-- The law on the municipal assemblies starts the third version on 16 January 2020, and takes the
earlier rules on those assemblies out of what is missing. -/
theorem the_law_on_assemblies_starts_the_third_version :
    (cell.standard { year := 2020, month := 1, day := 15 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, assemblies1995, courts1997]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, courts1997]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The law on the courts starts the fourth version on 1 January 2022, and leaves no law missing. -/
theorem the_law_on_courts_starts_the_fourth_version :
    (cell.standard { year := 2021, month := 12, day := 31 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2021, month := 12, day := 31 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, courts1997]) ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden]) := by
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
