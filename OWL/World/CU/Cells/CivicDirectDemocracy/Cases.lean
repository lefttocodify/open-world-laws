import OWL.World.CU.Cells.CivicDirectDemocracy.Encoding

/-!
# Cuba's direct democracy: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- The Constitution's first day. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 127/2019. -/
def lastBeforeElectoral : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of Ley 127/2019. -/
def electoralLaw : Date := { year := 2019, month := 7, day := 13 }

/-- The last day before Ley 131/2019. -/
def lastBeforeAssembly : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of Ley 131/2019. -/
def assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- The last day before the family code was in force. -/
def lastBeforeFamily : Date := { year := 2022, month := 9, day := 26 }

/-- The first day of the family code. -/
def familyCode : Date := { year := 2022, month := 9, day := 27 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- Voters who propose a reform of the Constitution. -/
def reformers : Local := { reform := true, rejectedBefore := false, exceptional := false }

/-- Voters who propose a reform that the Assembly already rejected. -/
def again : Local := { reform := true, rejectedBefore := true, exceptional := false }

/-- Voters who propose a law with the aims of a reform that the Assembly rejected. -/
def lawAfter : Local := { reform := false, rejectedBefore := true, exceptional := false }

/-- Voters who propose a law during an exceptional or disaster situation. -/
def lawInEmergency : Local := { reform := false, rejectedBefore := false, exceptional := true }

/-- Voters who propose a reform during an exceptional or disaster situation. -/
def reformInEmergency : Local := { reform := true, rejectedBefore := false, exceptional := true }

/-- Voters who propose, during such a situation, a reform that the Assembly already rejected. -/
def againInEmergency : Local := { reform := true, rejectedBefore := true, exceptional := true }

/-- The reforms of article 228 of the Constitution. -/
def three : List Matter :=
  [.constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución")]

/-- The reforms of article 228 and the project of a family code. -/
def four : List Matter :=
  [.constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución"),
    .other "el proyecto de Código de Familia"]

/-- What goes to the voters under article 80 of the Reglamento of 1996 too: a total reform, the
reforms of article 228 and the project of a family code. -/
def five : List Matter :=
  [.constitution .whole,
    .constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución"),
    .other "el proyecto de Código de Familia"]

/-- The day before the Constitution is outside the cell. -/
theorem day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- From the Constitution's first day at least ten thousand voters may propose a law, with no time
to gather the signatures, on any matter but a reform of the Constitution. Until Ley 131/2019
whether the Assembly must vote on it is left to a person, with a gap for the rules of its
sessions. -/
theorem ten_thousand_voters_until_2020 :
    (cell.standard firstDay).1 = "bill" ∧
    ((cell.standard firstDay).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, r62]
            period := .noRule searches [c164, r62]
            steps := .undetermined [inclusion, sessions]
            excluded := .determined [.constitution .anyPart] [c164, r62, c226, c227] }
          [c164, c164law, r62, r71, r77]) ∧
    (cell.standard lastBeforeElectoral).1 = "bill" ∧
    ((cell.standard lastBeforeElectoral).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, r62]
            period := .noRule searches [c164, r62]
            steps := .undetermined [inclusion, sessions]
            excluded := .determined [.constitution .anyPart] [c164, r62, c226, c227] }
          [c164, c164law, r62, r71, r77]) ∧
    (cell.standard electoralLaw).1 = "bill" ∧
    ((cell.standard electoralLaw).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, r62]
            period := .noRule searches [c164, r62]
            steps := .undetermined [inclusion, sessions]
            excluded := .determined [.constitution .anyPart] [c164, r62, c226, c227] }
          [c164, c164law, r62, r71, r77]) ∧
    (cell.standard lastBeforeAssembly).1 = "bill" ∧
    ((cell.standard lastBeforeAssembly).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, r62]
            period := .noRule searches [c164, r62]
            steps := .undetermined [inclusion, sessions]
            excluded := .determined [.constitution .anyPart] [c164, r62, c226, c227] }
          [c164, c164law, r62, r71, r77]) := by
  and_intros <;> rfl

/-- Until 12 July 2019 no rule lets voters force a vote of the voters: under the electoral law of
1992 and the Assembly's rules of 1996 the Assembly decides what goes to a referendum. -/
theorem no_vote_of_the_voters_until_july_2019 :
    ((cell.standard firstDay).2.map (·.initiative)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.standard firstDay).2.map (·.referendum)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.standard lastBeforeElectoral).2.map (·.initiative)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.standard lastBeforeElectoral).2.map (·.referendum)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.fire lastBeforeElectoral reformers).2.map (·.initiative)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.fire lastBeforeElectoral lawInEmergency).2.map (·.initiative)).value? =
      some (.noRule searches [c108, e162, r110]) ∧
    ((cell.fire lastBeforeElectoral reformInEmergency).2.map (·.initiative)).value? =
      some (.noRule searches [c108, e162, r110]) := by
  and_intros <;> rfl

/-- From 13 July 2019 to 15 January 2020 no rule does either, under Ley 127/2019 and the same rules
of the Assembly. -/
theorem no_vote_of_the_voters_until_2020 :
    ((cell.standard electoralLaw).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.standard electoralLaw).2.map (·.referendum)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.standard lastBeforeAssembly).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.standard lastBeforeAssembly).2.map (·.referendum)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.fire lastBeforeAssembly reformers).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.fire lastBeforeAssembly lawInEmergency).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, r110]) ∧
    ((cell.fire lastBeforeAssembly reformInEmergency).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, r110]) := by
  and_intros <;> rfl

/-- From 16 January 2020 no rule lets voters force a vote of the voters: the Assembly calls a
referendum, and the citizens are not among those who may ask for one. -/
theorem no_vote_of_the_voters_from_2020 :
    ((cell.standard assemblyLaw).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.standard assemblyLaw).2.map (·.referendum)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.standard familyCode).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.standard familyCode).2.map (·.referendum)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.fire day2026 reformers).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.fire day2026 again).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, l213, l214]) ∧
    ((cell.fire day2026 lawInEmergency).2.map (·.initiative)).value? =
      some (.noRule searches [c108, l256, l213, l214]) := by
  and_intros <;> rfl

/-- From 16 January 2020 at least ten thousand voters may propose a law, with no time to gather the
signatures, on any matter but a reform of the Constitution and an amnesty. Whether the Assembly must
vote on it is left to a person. -/
theorem ten_thousand_voters_from_2020 :
    (cell.standard assemblyLaw).1 = "bill" ∧
    ((cell.standard assemblyLaw).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, l117]
            period := .noRule searches [c164, l117]
            steps := .undetermined [relevance, suitability]
            excluded :=
              .determined [.constitution .anyPart, .amnesty] [c164, c226, c227, l244, l239, l241] }
          [c164, l117, l124, l134, l146]) ∧
    (cell.standard lastBeforeFamily).1 = "bill" ∧
    ((cell.standard lastBeforeFamily).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, l117]
            period := .noRule searches [c164, l117]
            steps := .undetermined [relevance, suitability]
            excluded :=
              .determined [.constitution .anyPart, .amnesty] [c164, c226, c227, l244, l239, l241] }
          [c164, l117, l124, l134, l146]) ∧
    (cell.standard familyCode).1 = "bill" ∧
    ((cell.standard familyCode).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, l117]
            period := .noRule searches [c164, l117]
            steps := .undetermined [relevance, suitability]
            excluded :=
              .determined [.constitution .anyPart, .amnesty] [c164, c226, c227, l244, l239, l241] }
          [c164, l117, l124, l134, l146]) ∧
    (cell.standard day2026).1 = "bill" ∧
    ((cell.standard day2026).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 10000) [c164, l117]
            period := .noRule searches [c164, l117]
            steps := .undetermined [relevance, suitability]
            excluded :=
              .determined [.constitution .anyPart, .amnesty] [c164, c226, c227, l244, l239, l241] }
          [c164, l117, l124, l134, l146]) := by
  and_intros <;> rfl

/-- The blockers of the steps name the two acts that may keep a bill from the vote. -/
theorem the_steps_of_a_bill_are_left_to_a_person :
    (cell.standard day2026).2.value?.map (fun a => a.agenda.value?.map (·.steps.isDetermined)) =
      some (some false) ∧
    blockersOf (cell.standard day2026).2 = [relevance, suitability] := by
  and_intros <;> rfl

/-- Until Ley 131/2019 at least fifty thousand voters may propose a reform of the Constitution, on
anything but the two pronouncements of article 229. Whether the Assembly must vote on it is left to
a person, with a gap for the rules of its sessions. -/
theorem fifty_thousand_for_a_reform_until_2020 :
    (cell.fire firstDay reformers).1 = "constitutional-reform" ∧
    ((cell.fire firstDay reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227]
            period := .noRule searches [c227, c227law]
            steps := .undetermined [possible, sessions]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, c227law, r80order, r80]) ∧
    (cell.fire lastBeforeElectoral reformers).1 = "constitutional-reform" ∧
    ((cell.fire lastBeforeElectoral reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227]
            period := .noRule searches [c227, c227law]
            steps := .undetermined [possible, sessions]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, c227law, r80order, r80]) ∧
    (cell.fire electoralLaw reformers).1 = "constitutional-reform" ∧
    ((cell.fire electoralLaw reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227]
            period := .noRule searches [c227, c227law]
            steps := .undetermined [possible, sessions]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, c227law, r80order, r80]) ∧
    (cell.fire lastBeforeAssembly reformers).1 = "constitutional-reform" ∧
    ((cell.fire lastBeforeAssembly reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227]
            period := .noRule searches [c227, c227law]
            steps := .undetermined [possible, sessions]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, c227law, r80order, r80]) := by
  and_intros <;> rfl

/-- From 16 January 2020 at least fifty thousand voters may propose a reform of the Constitution, on
anything but the two pronouncements of article 229. -/
theorem fifty_thousand_for_a_reform_from_2020 :
    (cell.fire assemblyLaw reformers).1 = "constitutional-reform" ∧
    ((cell.fire assemblyLaw reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227, l244]
            period := .noRule searches [c227, l244]
            steps := .undetermined [pertinent]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, l244, l247, l248]) ∧
    (cell.fire lastBeforeFamily reformers).1 = "constitutional-reform" ∧
    ((cell.fire lastBeforeFamily reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227, l244]
            period := .noRule searches [c227, l244]
            steps := .undetermined [pertinent]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, l244, l247, l248]) ∧
    (cell.fire familyCode reformers).1 = "constitutional-reform" ∧
    ((cell.fire familyCode reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227, l244]
            period := .noRule searches [c227, l244]
            steps := .undetermined [pertinent]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, l244, l247, l248]) ∧
    (cell.fire day2026 reformers).1 = "constitutional-reform" ∧
    ((cell.fire day2026 reformers).2.map (·.agenda)).value? =
      some
        (.determined
          { signatures := .determined (.number 50000) [c227, l244]
            period := .noRule searches [c227, l244]
            steps := .undetermined [pertinent]
            excluded :=
              .determined
                [.constitution
                    (.part "la irrevocabilidad del sistema socialista establecido en el Artículo \
                      4"),
                  .constitution
                    (.part "la prohibición de negociar bajo las circunstancias previstas en el \
                      inciso a) del Artículo 16")]
                [c229] }
          [c227, l244, l247, l248]) := by
  and_intros <;> rfl

/-- From 16 January 2020 a reform that the Assembly rejected is not taken up again, however many
voters ask. Before that day no text read says so. -/
theorem a_rejected_reform_is_not_taken_up_again :
    (cell.fire lastBeforeAssembly again).1 = "constitutional-reform" ∧
    (cell.fire assemblyLaw again).1 = "rejected-before" ∧
    ((cell.fire assemblyLaw again).2.map (·.agenda)).value? =
      some (.undetermined [refused]) ∧
    (cell.fire lastBeforeFamily again).1 = "rejected-before" ∧
    ((cell.fire lastBeforeFamily again).2.map (·.agenda)).value? =
      some (.undetermined [refused]) ∧
    (cell.fire familyCode again).1 = "rejected-before" ∧
    ((cell.fire familyCode again).2.map (·.agenda)).value? =
      some (.undetermined [refused]) ∧
    (cell.fire day2026 again).1 = "rejected-before" ∧
    ((cell.fire day2026 again).2.map (·.agenda)).value? =
      some (.undetermined [refused]) := by
  and_intros <;> rfl

/-- Article 248.2 speaks of a request of reform, so a bill of the voters is not barred by it. -/
theorem a_rejected_reform_does_not_bar_a_bill :
    (cell.fire assemblyLaw lawAfter).1 = "bill" ∧
    (cell.fire day2026 lawAfter).1 = "bill" ∧
    (cell.fire day2026 lawAfter).2.value?.map (fun a => a.agenda.value?.map (·.signatures)) =
      some (some (.determined (.number 10000) [c164, l117])) := by
  and_intros <;> rfl

/-- Until Ley 131/2019 the effect of an exceptional or disaster situation is left to a person, on
one point for a bill and on another for a reform, with a gap for the laws that the mirror lacks. -/
theorem an_exceptional_situation_until_2020 :
    (cell.fire firstDay lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire firstDay lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [assumed, situations]) ∧
    (cell.fire firstDay reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire firstDay reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [meanwhile, situations]) ∧
    (cell.fire lastBeforeElectoral lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeElectoral lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [assumed, situations]) ∧
    (cell.fire lastBeforeElectoral reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeElectoral reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [meanwhile, situations]) ∧
    (cell.fire electoralLaw lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire electoralLaw lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [assumed, situations]) ∧
    (cell.fire electoralLaw reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire electoralLaw reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [meanwhile, situations]) ∧
    (cell.fire lastBeforeAssembly lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeAssembly lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [assumed, situations]) ∧
    (cell.fire lastBeforeAssembly reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeAssembly reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [meanwhile, situations]) := by
  and_intros <;> rfl

/-- From 16 January 2020 the Assembly ceases in its functions during such a situation, and whether a
bill of the voters goes to the Consejo de Defensa Nacional is left to a person. -/
theorem a_bill_during_an_exceptional_situation :
    (cell.fire assemblyLaw lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire assemblyLaw lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [replaced]) ∧
    (cell.fire lastBeforeFamily lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeFamily lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [replaced]) ∧
    (cell.fire familyCode lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire familyCode lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [replaced]) ∧
    (cell.fire day2026 lawInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire day2026 lawInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [replaced]) := by
  and_intros <;> rfl

/-- From 16 January 2020 no reform can be voted on during such a situation, a new one or one
rejected before: the exceptional situation decides the branch. -/
theorem a_reform_during_an_exceptional_situation :
    (cell.fire assemblyLaw reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire assemblyLaw reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire assemblyLaw againInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire assemblyLaw againInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire lastBeforeFamily reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeFamily reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire lastBeforeFamily againInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire lastBeforeFamily againInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire familyCode reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire familyCode reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire familyCode againInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire familyCode againInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire day2026 reformInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire day2026 reformInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) ∧
    (cell.fire day2026 againInEmergency).1 = "exceptional-situation" ∧
    ((cell.fire day2026 againInEmergency).2.map (·.agenda)).value? =
      some (.undetermined [suspended]) := by
  and_intros <;> rfl

/-- The reforms of article 228, a total reform until Ley 131/2019, and the project of a family code
until the voters ratified it, go to the voters whoever proposes them. -/
theorem what_goes_to_the_voters :
    ((cell.standard firstDay).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.standard electoralLaw).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.standard lastBeforeAssembly).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.standard assemblyLaw).2.map (·.mandatory)).value? =
      some (.determined four [c228, l249, cfamily]) ∧
    ((cell.standard lastBeforeFamily).2.map (·.mandatory)).value? =
      some (.determined four [c228, l249, cfamily]) ∧
    ((cell.standard familyCode).2.map (·.mandatory)).value? =
      some (.determined three [c228, l249]) ∧
    ((cell.standard day2026).2.map (·.mandatory)).value? =
      some (.determined three [c228, l249]) := by
  and_intros <;> rfl

/-- What goes to the voters does not turn on what the voters who act propose, or on when. -/
theorem what_goes_to_the_voters_is_the_same_in_every_branch :
    ((cell.fire firstDay reformers).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.fire lastBeforeAssembly reformers).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.fire lastBeforeAssembly lawInEmergency).2.map (·.mandatory)).value? =
      some (.determined five [c228, r80, cfamily]) ∧
    ((cell.fire lastBeforeFamily reformers).2.map (·.mandatory)).value? =
      some (.determined four [c228, l249, cfamily]) ∧
    ((cell.fire lastBeforeFamily again).2.map (·.mandatory)).value? =
      some (.determined four [c228, l249, cfamily]) ∧
    ((cell.fire lastBeforeFamily lawInEmergency).2.map (·.mandatory)).value? =
      some (.determined four [c228, l249, cfamily]) ∧
    ((cell.fire familyCode reformers).2.map (·.mandatory)).value? =
      some (.determined three [c228, l249]) ∧
    ((cell.fire familyCode again).2.map (·.mandatory)).value? =
      some (.determined three [c228, l249]) ∧
    ((cell.fire familyCode lawInEmergency).2.map (·.mandatory)).value? =
      some (.determined three [c228, l249]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicDirectDemocracy
