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
2026 forbid is left to a person, and the rules that could add requirements for cuadros and
designated officials are missing. -/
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
          .gap "the rules that could add a requirement for a post to those of article 18 of the \
            Decreto-Ley 13/2020, on cuadros, and article 7 of the Decreto-Ley 67/2022, on \
            officials and other designated workers, from 27 March 2023: the internal regulations \
            on cuadros of organs, national entities and local organs, under article 19 of the \
            13; the code of ethics that articles 27 and 28 of the 13 have every cuadro follow, \
            and the Decreto Presidencial 711/2023, which renamed it from 15 January 2024; the \
            resolutions of the heads of the organs of the State, under article 7.3 of the 67; \
            the specific legislation on designated posts in the courts, the Fiscalía, the \
            Contraloría, the customs and any other body that the law sets apart, under the \
            second special provision of the 67, beyond the laws and regulations on the first \
            three that the text mirror holds, and with it, from 19 October 2023, the provision \
            of the Fiscal General that articles 78.1 and 119.2 of the Decreto Presidencial \
            679/2023 name; the rules of the ministries of the armed forces and the interior, \
            under the third final provision of the 13 and the first of the 67; and, until 29 May \
            2023, the Reglamento of the Ley 107/2009, to which its article 41.1 e) leaves \
            further requirements for contralores; none of which the text mirror holds"]) := by
  and_intros <;> rfl

/-- In May 2019 the laws on elections and on the courts and the general rules on the municipal
assemblies are read. The Reglamento of 2013 for those of two provinces is missing, with the rules
that could add requirements for cuadros and designated officials. -/
theorem a_reglamento_on_assemblies_is_missing_in_may_2019 :
    (cell.standard may2019).2.value?.map (·.tests) =
      some (.undetermined
        [forbidden,
          .human w5 "en lo que no se opongan a lo establecido en su legislación específica"
            "Whether the principle of article 2 b) of the Labour Code of 2013, Ley 116/2013, \
              that a job is obtained with no discrimination for religious beliefs, forbids every \
              public office to require a belief: article 5 leaves how designated and elected \
              posts are taken up to their specific legislation, and applies the Code to them \
              only where it is not opposed to that.",
          .gap "the requirements for the Secretary of a municipal assembly in the provinces of \
            Artemisa and Mayabeque, which article 188 of the Constitution leaves to the law, \
            from 10 April 2019 to 15 January 2020: the Reglamento of the municipal assemblies of \
            those two provinces of 4 October 2013, which the first final provision of the Ley \
            132/2019 repealed, and which the text mirror does not hold",
          .gap "the rules that could add a requirement for a post to those of article 12 of the \
            Decreto-Ley 196/1999, on cuadros, and article 7 of the Decreto-Ley 197/1999, on \
            designated officials, from 10 April 2019 to 16 June 2021: the regulations of organs, \
            bodies and national entities to which both articles leave further requirements; the \
            Código de Ética de los Cuadros del Estado, which article 2 of the 196 has every \
            cuadro commit to; the Acuerdo 3670 of 29 March 2000 and the Acuerdo of the Consejo \
            de Estado of 22 July 2010, which the fourth final provision of the Decreto-Ley \
            13/2020 repealed; the rules of the ministries of the armed forces and the interior, \
            under the sixth special provision of the 196 and the second of the 197; the \
            complementary provisions of the Ministry of Labour, under the second final provision \
            of the 197; and the Reglamento of the Ley 107/2009, to which its article 41.1 e) \
            leaves further requirements for contralores; none of which the text mirror \
            holds"]) := by
  and_intros <;> rfl

/-- The religion is determined on every day, and the tests are not: two points are left to a person,
and rules are missing. -/
theorem the_answer_is_partial :
    isPartial (cell.standard day2026).2 = true ∧
    humanPoints (cell.standard day2026).2 = [forbidden, labour2026] ∧
    (cell.standard day2026).2.value?.map (·.religion.value?) = some (some none) ∧
    (cell.standard day2026).2.value?.map (·.tests.value?) = some none := by
  and_intros <;> rfl

/-- The electoral law of 2019 starts a version on 13 July 2019, and not a day before. What
is open stays the same, because the law before it is read too. -/
theorem the_electoral_law_starts_a_version :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "secular-state" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies2013, added1999]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies2013, added1999]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The law on the municipal assemblies starts a version on 16 January 2020, and takes the
Reglamento of 2013 out of what is missing. -/
theorem the_law_on_assemblies_starts_a_version :
    (cell.standard { year := 2020, month := 1, day := 15 }).1 = "secular-state-since-ley-127" ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies2013, added1999]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added1999]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The decree-law on cuadros starts a version on 17 June 2021, and the rules that are
missing are then those that it leaves to others. Its requirement on the ideology of the Revolution
is not a test of religion, and the list of tests stays open. -/
theorem the_decree_on_cuadros_starts_a_version :
    (cell.standard { year := 2021, month := 6, day := 16 }).1 = "secular-state-since-ley-132" ∧
    (cell.standard { year := 2021, month := 6, day := 17 }).1 =
      "secular-state-since-decreto-ley-13" ∧
    (cell.standard { year := 2021, month := 6, day := 16 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added1999]) ∧
    (cell.standard { year := 2021, month := 6, day := 17 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2021, month := 6, day := 17 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The law on the courts starts a version on 1 January 2022. What is open stays the same,
because the law before it is read too. -/
theorem the_law_on_courts_starts_a_version :
    (cell.standard { year := 2021, month := 12, day := 31 }).1 =
      "secular-state-since-decreto-ley-13" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).1 =
      "secular-state-since-ley-140" ∧
    (cell.standard { year := 2021, month := 12, day := 31 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The new wording of the requirements for cuadros starts a version on 22 January 2022. It
keeps the words on the ideology of the Revolution, and what is open stays the same. -/
theorem the_new_wording_starts_a_version :
    (cell.standard { year := 2022, month := 1, day := 21 }).1 = "secular-state-since-ley-140" ∧
    (cell.standard { year := 2022, month := 1, day := 22 }).1 =
      "secular-state-since-decreto-ley-58" ∧
    (cell.standard { year := 2022, month := 1, day := 21 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2022, month := 1, day := 22 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2022, month := 1, day := 22 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- In 2022 the rules on cuadros and designated officials are read, and those that could add a
requirement to them are missing. -/
theorem the_added_requirements_are_missing_in_2022 :
    (cell.standard { year := 2022, month := 6, day := 1 }).2.value?.map (·.tests) =
      some (.undetermined
        [forbidden, labour2013,
          .gap "the rules that could add a requirement for a post to those of article 18 of the \
            Decreto-Ley 13/2020, on cuadros, and article 7 of the Decreto-Ley 197/1999, on \
            designated officials, from 17 June 2021 to 26 March 2023: the internal regulations \
            on cuadros of organs, national entities and local organs, under article 19 of the \
            13; the Código de Ética de los Cuadros del Estado Cubano, which articles 27 and 28 \
            of the 13 have every cuadro follow; the regulations of organs, bodies and national \
            entities, under article 7 of the 197; the rules of the ministries of the armed \
            forces and the interior, under the third final provision of the 13 and the second \
            special provision of the 197; the complementary provisions of the Ministry of \
            Labour, under the second final provision of the 197; and the Reglamento of the Ley \
            107/2009, to which its article 41.1 e) leaves further requirements for contralores; \
            none of which the text mirror holds"]) := by
  and_intros <;> rfl

/-- The decree-law on designated officials starts a version on 27 March 2023, and the
rules that are missing are then those that it leaves to others. -/
theorem the_decree_on_officials_starts_a_version :
    (cell.standard { year := 2023, month := 3, day := 26 }).1 =
      "secular-state-since-decreto-ley-58" ∧
    (cell.standard { year := 2023, month := 3, day := 27 }).1 =
      "secular-state-since-decreto-ley-67" ∧
    (cell.standard { year := 2023, month := 3, day := 26 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2021]) ∧
    (cell.standard { year := 2023, month := 3, day := 27 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2023]) ∧
    (cell.standard { year := 2023, month := 3, day := 27 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The Labour Code of 2026 starts a version on 25 September 2026, and the point on labour
law is then about that Code. -/
theorem the_labour_code_starts_a_version :
    (cell.standard { year := 2026, month := 9, day := 24 }).1 =
      "secular-state-since-decreto-ley-67" ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).1 =
      "secular-state-since-ley-189" ∧
    (cell.standard { year := 2026, month := 9, day := 24 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, added2023]) ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2026, added2023]) ∧
    (cell.standard { year := 2026, month := 9, day := 25 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The cell starts on 13 July 1992, the day of the reform of the Constitution of 1976. It separates
religious institutions from the State and opens every office to citizens without distinction of
belief, so the State has no religion and no office may require one. -/
theorem no_office_may_require_a_belief_from_1992 :
    (cell.standard { year := 1992, month := 7, day := 13 }).1 = "separate-state" ∧
    (cell.standard { year := 1992, month := 7, day := 13 }).2.value? =
      some
        { religion := .determined none [p8]
          tests := .determined [] [p43, p43offices, p42] } := by
  and_intros <;> rfl

/-- The Constitution of 2019 starts a version on 10 April 2019. On the day before, its predecessor
still forbids a requirement of a belief. From that day the point is open, because the new text no
longer says it of offices in so many words. -/
theorem the_constitution_of_2019_starts_a_version :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "separate-state" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "secular-state" ∧
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map (·.tests) =
      some (.determined [] [p43, p43offices, p42]) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.tests) =
      some (.undetermined [forbidden, labour2013, assemblies2013, added1999]) ∧
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map (·.religion) =
      some (.determined none [p8]) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.religion) =
      some (.determined none [a15]) := by
  and_intros <;> rfl

/-- The day before the reform of 1992 is a gap. -/
theorem day_before_the_reform_of_1992_is_a_gap :
    (cell.standard { year := 1992, month := 7, day := 12 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 7, day := 12 }).2 = true := by
  and_intros <;> rfl

/-- The reform of article 127, from 18 July 2025, changes nothing here: the answer is the same on
the day before it and on its first day. -/
theorem the_reform_of_2025_changes_nothing :
    (cell.standard { year := 2025, month := 7, day := 17 }).1 =
      "secular-state-since-decreto-ley-67" ∧
    (cell.standard { year := 2025, month := 7, day := 18 }).1 =
      "secular-state-since-decreto-ley-67" ∧
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovStateReligion
