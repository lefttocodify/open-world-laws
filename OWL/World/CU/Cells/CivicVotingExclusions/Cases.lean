import OWL.World.CU.Cells.CivicVotingExclusions.Encoding

/-!
# Cuba's exclusion from voting: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- On the Constitution's first day the vote is qualified, and the law leaves out prisoners, the
convicted, those whose capacity a court restricted and citizens abroad. -/
theorem the_vote_is_qualified_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.headline) =
      some (.determined .qualified [c205]) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.found) =
      some [.prisoners, .convicted, .underGuardianship, .abroad] := by
  and_intros <;> rfl

/-- Until 12 July 2019 everyone sentenced to imprisonment is left out, in prison or out of it, since
the Penal Code of 1987 joins the loss of the vote to the sentence. Whether a sentence in its place
does the same is left open. Whoever has emigrated is left out, and whether any other citizen abroad
is still a permanent resident is for a person to say. -/
theorem eight_groups_until_12_july_2019 :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, l7b, k37loss, k37always] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition := .determined .all [c205b, l7b, k37loss, k37always] },
             { group := .other "los que se encuentren cumpliendo una sanción subsidiaria de la \
                 privación de libertad",
               condition := .undetermined [disqualified, replaced] },
             { group := .convicted,
               condition := .determined .byCourt [c205b, l7ch, k37loss, k37extend] },
             { group := .underGuardianship, condition := .determined .all [c205a, l7a] },
             { group := .other "los ciudadanos cubanos emigrados",
               condition := .determined .all [c205c, l6b, l6r, m9out, d48, r7, v28] },
             { group := .abroad, condition := .undetermined [permanent] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, l6b] }] }) := by
  and_intros <;> rfl

/-- What is left open for the standard citizen until 12 July 2019 is three points, each for a
person, and the last is the permanent residence of a citizen abroad. -/
theorem three_points_are_open_until_12_july_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map blockersOf =
      some [disqualified, replaced, permanent] ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map blockersOf =
      some [disqualified, replaced, permanent] ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map blockersOf =
      some [replaced, residence] := by
  and_intros <;> rfl

/-- From 13 July 2019, under the electoral law of 2019 and the Penal Code of 1987, the residence is
told by article 9.2 of the new law, and the emigrated are no longer a group of their own. -/
theorem seven_groups_from_13_july_2019 :
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.headline) =
      some (.determined .qualified [c205]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.found) =
      some [.prisoners, .convicted, .underGuardianship, .abroad] ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, e8b, k37loss, k37always] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition := .determined .all [c205b, e8b, k37loss, k37always] },
             { group := .other "los sancionados a trabajo correccional con internamiento, a \
                 trabajo correccional sin internamiento o a limitación de libertad",
               condition := .undetermined [replaced] },
             { group := .convicted,
               condition := .determined .byCourt [c205b, e8b, k37loss, k37extend] },
             { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
             { group := .abroad, condition := .undetermined [residence] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, e7c, e8c] }] }) := by
  and_intros <;> rfl

/-- That answer holds until 28 November 2022, the last day of the Penal Code of 1987. -/
theorem the_same_answer_until_28_november_2022 :
    (cell.standard { year := 2022, month := 11, day := 28 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2022, month := 11, day := 28 }).2 =
      (cell.standard { year := 2019, month := 7, day := 13 }).2 ∧
    (cell.standard { year := 2022, month := 11, day := 28 }).2.value?.map blockersOf =
      some [replaced, residence] := by
  and_intros <;> rfl

/-- From 29 November 2022 every prisoner is left out, and everyone sentenced to imprisonment who is
at liberty, since the loss comes with the sentence; the other convicted only by a court, everyone
whose capacity a court restricted, and everyone without the residence. A citizen who lives abroad is
left out unless a person finds effective residence. -/
theorem six_groups_from_29_november_2022 :
    (cell.standard { year := 2022, month := 11, day := 29 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.headline) =
      some (.determined .qualified [c205]) ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.found) =
      some [.prisoners, .convicted, .underGuardianship, .abroad] ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, e8b, p42loss, p42always, p42lift, x64] },
             { group := .other "los sancionados a privación de libertad o trabajo correccional con \
                 internamiento que estén en libertad",
               condition :=
                 .determined .all
                   [c205b, e8b, p42loss, p42always, p42lift, x64, x160, x161] },
             { group := .convicted,
               condition :=
                 .determined .byCourt [c205b, e8b, p42loss, p42may, p42lift, x160, x161] },
             { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
             { group := .abroad, condition := .undetermined [residence] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, e7c, e8c] }] }) := by
  and_intros <;> rfl

/-- The same answer holds in 2026, before and after the migration laws of 1 November 2026, which
change nothing in it. -/
theorem the_migration_laws_of_2026_change_nothing :
    (cell.standard { year := 2026, month := 10, day := 31 }).1 = "citizens-over-sixteen" ∧
    (cell.standard { year := 2026, month := 10, day := 31 }).2 =
      (cell.standard { year := 2022, month := 11, day := 29 }).2 ∧
    (cell.standard { year := 2026, month := 11, day := 1 }).2 =
      (cell.standard { year := 2022, month := 11, day := 29 }).2 := by
  and_intros <;> rfl

/-- What is left open today is one point, for a person: the residence of a citizen who lives
abroad. -/
theorem only_residence_abroad_is_open_today :
    (cell.standard day2026).2.value?.map blockersOf = some [residence] := by
  and_intros <;> rfl

/-- From 29 November 2022 a sentence for an offence to which the Penal Code of 1987 still applies
takes the vote by that code: with every prison sentence, in prison or out of it, a suspended one
too. -/
theorem the_code_of_1987_still_takes_the_vote_after_2022 :
    (cell.fire { year := 2022, month := 11, day := 29 } { code := .of1987 }).1 = "code-of-1987" ∧
    (cell.fire day2026 { code := .of1987 }).1 = "code-of-1987" ∧
    (cell.fire day2026 { code := .of1987 }).2.value?.map (·.found) =
      some [.prisoners, .convicted, .underGuardianship, .abroad] ∧
    (cell.fire day2026 { code := .of1987 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, e8b, p3, k37loss, k37always, x64] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition :=
                 .determined .all [c205b, e8b, p3, k37loss, k37always, x64, x160, x161] },
             { group := .other "los sancionados a trabajo correccional con internamiento, a \
                 trabajo correccional sin internamiento o a limitación de libertad",
               condition := .undetermined [replaced] },
             { group := .convicted,
               condition :=
                 .determined .byCourt [c205b, e8b, p3, k37loss, k37extend, x160, x161] },
             { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
             { group := .abroad, condition := .undetermined [residence] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, e7c, e8c] }] }) := by
  and_intros <;> rfl

/-- While that code was in force, whoever was sentenced under it has the general answer. -/
theorem a_sentence_under_the_code_of_1987_has_the_general_answer_before :
    cell.fire { year := 2022, month := 11, day := 28 } { code := .of1987 } =
      cell.standard { year := 2022, month := 11, day := 28 } ∧
    cell.fire { year := 2019, month := 7, day := 12 } { code := .of1987 } =
      cell.standard { year := 2019, month := 7, day := 12 } := by
  and_intros <;> rfl

/-- Until 12 July 2019 a sentence for an offence to which the Penal Code of 1979 still applies takes
the vote by that code: with every prison sentence, in prison or out of it, and for longer where a
court extends the loss. Whether limited liberty does the same is left open. -/
theorem the_code_of_1979_takes_the_vote_until_12_july_2019 :
    (cell.fire { year := 2019, month := 4, day := 10 } { code := .of1979 }).1 = "code-of-1979" ∧
    (cell.fire { year := 2019, month := 7, day := 12 } { code := .of1979 }).1 = "code-of-1979" ∧
    (cell.fire { year := 2019, month := 7, day := 12 } { code := .of1979 }).2.value?.map
        (·.found) =
      some [.prisoners, .convicted, .underGuardianship, .abroad] ∧
    (cell.fire { year := 2019, month := 7, day := 12 } { code := .of1979 }).2.value?.map
        (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, l7b, k3, q37loss, q37always] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition := .determined .all [c205b, l7b, k3, q37loss, q37always] },
             { group := .other "los que se encuentren cumpliendo una sanción subsidiaria de la \
                 privación de libertad",
               condition := .undetermined [disqualified, replaced1979] },
             { group := .convicted,
               condition := .determined .byCourt [c205b, l7ch, k3, q37loss, q37extend] },
             { group := .underGuardianship, condition := .determined .all [c205a, l7a] },
             { group := .other "los ciudadanos cubanos emigrados",
               condition := .determined .all [c205c, l6b, l6r, m9out, d48, r7, v28] },
             { group := .abroad, condition := .undetermined [permanent] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, l6b] }] }) := by
  and_intros <;> rfl

/-- From 13 July 2019 to 28 November 2022 it takes the vote in the same way, and the group whose
case is left open has the name of the one penalty that code puts in place of imprisonment. -/
theorem the_code_of_1979_takes_the_vote_from_13_july_2019 :
    (cell.fire { year := 2019, month := 7, day := 13 } { code := .of1979 }).1 = "code-of-1979" ∧
    (cell.fire { year := 2022, month := 11, day := 28 } { code := .of1979 }) =
      cell.fire { year := 2019, month := 7, day := 13 } { code := .of1979 } ∧
    (cell.fire { year := 2019, month := 7, day := 13 } { code := .of1979 }).2.value?.map
        (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, e8b, k3, q37loss, q37always] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition := .determined .all [c205b, e8b, k3, q37loss, q37always] },
             { group := .other "los sancionados a limitación de libertad",
               condition := .undetermined [replaced1979] },
             { group := .convicted,
               condition := .determined .byCourt [c205b, e8b, k3, q37loss, q37extend] },
             { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
             { group := .abroad, condition := .undetermined [residence] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, e7c, e8c] }] }) := by
  and_intros <;> rfl

/-- From 29 November 2022 it still does, and the Ley 152/2022 lets a court suspend the loss. -/
theorem the_code_of_1979_still_takes_the_vote_after_2022 :
    (cell.fire { year := 2022, month := 11, day := 29 } { code := .of1979 }).1 = "code-of-1979" ∧
    (cell.fire day2026 { code := .of1979 }).1 = "code-of-1979" ∧
    (cell.fire day2026 { code := .of1979 }).2.value?.map blockersOf =
      some [replaced1979, residence] ∧
    (cell.fire day2026 { code := .of1979 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .prisoners,
               condition := .determined .all [c205b, e8b, p3, q37loss, q37always, x64] },
             { group := .other "los sancionados a privación de libertad que no estén recluidos en \
                 establecimientos penitenciarios",
               condition :=
                 .determined .all [c205b, e8b, p3, q37loss, q37always, x64, x160, x161] },
             { group := .other "los sancionados a limitación de libertad",
               condition := .undetermined [replaced1979] },
             { group := .convicted,
               condition :=
                 .determined .byCourt [c205b, e8b, p3, q37loss, q37extend, x160, x161] },
             { group := .underGuardianship, condition := .determined .all [c205a, e8a] },
             { group := .abroad, condition := .undetermined [residence] },
             { group := .other "los que no cumplan con los requisitos de residencia en el país \
                 previstos en la ley",
               condition := .determined .all [c205c, e7c, e8c] }] }) := by
  and_intros <;> rfl

/-- A sentence for an offence to which the Código de Defensa Social of 1936 still applies is a gap
for that code, in every version. -/
theorem a_sentence_under_the_code_of_1936_is_a_gap :
    cell.fire { year := 2019, month := 4, day := 10 } { code := .of1936 } =
      ("code-of-1936", .undetermined [code1936]) ∧
    cell.fire { year := 2019, month := 7, day := 13 } { code := .of1936 } =
      ("code-of-1936", .undetermined [code1936]) ∧
    cell.fire day2026 { code := .of1936 } = ("code-of-1936", .undetermined [code1936]) := by
  and_intros <;> rfl

/-- What each kind found rests on, today. -/
theorem four_kinds_are_found_today :
    (cell.standard day2026).2.value?.map (·.conditions .prisoners) =
      some (.found .narrows [c205b, e8b, p42loss, p42always]) ∧
    (cell.standard day2026).2.value?.map (·.conditions .convicted) =
      some (.found .narrows [c205b, e8b, p42loss, p42may, p42always]) ∧
    (cell.standard day2026).2.value?.map (·.conditions .underGuardianship) =
      some (.found .narrows [c205a, e8a]) ∧
    (cell.standard day2026).2.value?.map (·.conditions .abroad) =
      some (.found .narrows [c205c, e7c, e8c]) := by
  and_intros <;> rfl

/-- No text leaves the armed forces, the police, naturalised citizens, ministers of religion or
those who cannot read out of the vote: those kinds rest on the searches, in 2019 and today. -/
theorem five_kinds_rest_on_the_searches :
    (cell.standard day2026).2.value?.map (·.conditions .military) =
      some (.searched forcesSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .police) =
      some (.searched forcesSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .naturalised) =
      some (.searched naturalisedSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .clergy) =
      some (.searched clergySearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .illiterate) =
      some (.searched readSearches) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.conditions .military) =
      some (.searched forcesSearches) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicVotingExclusions
