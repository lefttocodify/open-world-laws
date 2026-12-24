import OWL.World.CU.Cells.GovPowersJudicialReview.Encoding

/-!
# Cuba's judicial review: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- A day in 2026, after the newest wording of each text that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today the answer is open: whether the courts' duty reaches laws is a person's to settle. No text
is missing. -/
theorem open_today :
    (cell.standard day2026).1 = "courts-and-laws-since-amparo" ∧
    (cell.standard day2026).2 = .undetermined [stillOpen] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- The one point left to a person is whether the words of article 13.1 a) of the law on the
courts reach a law, and the law on the amparo does not settle it. -/
theorem the_point_is_the_courts_duty_to_abstain :
    humanPoints (cell.standard day2026).2 =
      [.human j13 "se abstienen de observar las disposiciones normativas que se le opongan"
        "Whether the «disposiciones normativas» that the courts abstain from observing include a \
        law of the National Assembly. If they do, every court sets a law contrary to the \
        Constitution aside in the case before it, beside the Assembly's control. If they do not, \
        a court applies the law until the Assembly declares it unconstitutional, and no court \
        reviews laws. Article 7 of the Ley 153/2022 has courts decide the case even where they \
        see a «disposición normativa» contrary to the Constitution, and lets them report it to \
        the Consejo de Gobierno, but does not say whether they apply it or set it aside. Article \
        6 b) keeps the declaration that a law is unconstitutional out of the amparo, and does \
        not say what a court does with the law in its case. Article 165 of the Constitution \
        calls a law a «disposición normativa»; article 108 e) gives the control of laws to the \
        Assembly, article 150 has judges obey only the law, and for laws article 13.1 a) has the \
        Consejo de Gobierno promote the declaration of unconstitutionality."] := by
  and_intros <;> rfl

/-- In 2019 no court reviews laws: the Constitution gives their control to the Assembly. -/
theorem the_assembly_reviews_laws_in_2019 :
    (cell.standard { year := 2019, month := 6, day := 1 }) =
      ("assembly-reviews-laws",
        .notApplicable
          "No court reviews laws: the National Assembly controls their constitutionality."
          [a108, a108control]) := by
  and_intros <;> rfl

/-- In 2021 the same holds, and the answer cites the law on the Assembly too. -/
theorem the_assembly_reviews_laws_in_2021 :
    (cell.standard { year := 2021, month := 6, day := 1 }) =
      ("assembly-reviews-laws-since-ley-131",
        .notApplicable
          "No court reviews laws: the National Assembly controls their constitutionality."
          [a108, a108control, n152, n164]) := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "assembly-reviews-laws" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 10 }).2 = false := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The law on the National Assembly starts the second version on 16 January 2020, and not a day
before. -/
theorem the_law_on_the_assembly_starts_the_second_version :
    (cell.standard { year := 2020, month := 1, day := 15 }).1 = "assembly-reviews-laws" ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).1 =
      "assembly-reviews-laws-since-ley-131" := by
  and_intros <;> rfl

/-- The law on the courts opens the question on 1 January 2022, and not a day before. No text is
missing on that day. -/
theorem the_law_on_the_courts_opens_the_question :
    (cell.standard { year := 2021, month := 12, day := 31 }).1 =
      "assembly-reviews-laws-since-ley-131" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).1 = "courts-and-laws-since-ley-140" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2 = .undetermined [reachesLaws] ∧
    isPartial (cell.standard { year := 2022, month := 1, day := 1 }).2 = false := by
  and_intros <;> rfl

/-- The law on the amparo starts the fourth version on 15 July 2022, and not a day before. The point
stays open, and no text is missing on either day. -/
theorem the_law_on_the_amparo_leaves_the_point_open :
    (cell.standard { year := 2022, month := 7, day := 14 }).1 = "courts-and-laws-since-ley-140" ∧
    (cell.standard { year := 2022, month := 7, day := 14 }).2 = .undetermined [reachesLaws] ∧
    (cell.standard { year := 2022, month := 7, day := 15 }).1 = "courts-and-laws-since-amparo" ∧
    (cell.standard { year := 2022, month := 7, day := 15 }).2 = .undetermined [stillOpen] ∧
    isPartial (cell.standard { year := 2022, month := 7, day := 15 }).2 = false := by
  and_intros <;> rfl

/-- The reform of article 127, from 18 July 2025, changes nothing here. -/
theorem the_reform_of_2025_changes_nothing :
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersJudicialReview
